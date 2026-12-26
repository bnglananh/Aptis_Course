#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
End-to-End Business Logic & Security Test Suite for Aptis Study
Runs directly against the live stack (default: http://localhost:4200).
Uses Python standard library only (zero external dependencies).
"""

import argparse
import json
import sys
import time
import unittest
import urllib.error
import urllib.request
import uuid

BASE_URL = "http://localhost:4200/api/v1"
INCLUDE_LIVE_AI = False


def api_call(method, path, token=None, body=None, headers=None):
    url = BASE_URL + path
    req_headers = {}
    if token:
        req_headers["Authorization"] = f"Bearer {token}"
    if headers:
        req_headers.update(headers)

    data = None
    if body is not None:
        if isinstance(body, (dict, list)):
            data = json.dumps(body).encode("utf-8")
            req_headers.setdefault("Content-Type", "application/json")
        elif isinstance(body, bytes):
            data = body
        else:
            data = str(body).encode("utf-8")

    req = urllib.request.Request(url, data=data, headers=req_headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            raw = resp.read().decode("utf-8", errors="replace")
            parsed = json.loads(raw) if raw.strip().startswith(("{", "[")) else raw
            return resp.status, parsed
    except urllib.error.HTTPError as e:
        try:
            raw = e.read().decode("utf-8", errors="replace")
        finally:
            e.close()
        try:
            parsed = json.loads(raw)
        except Exception:
            parsed = raw
        return e.code, parsed


def multipart_upload(path, token, fields, file_field, filename, content_type, file_bytes):
    boundary = f"----AptisTestBoundary{uuid.uuid4().hex}"
    chunks = []
    for k, v in fields.items():
        chunks.append(f"--{boundary}\r\n".encode())
        chunks.append(f'Content-Disposition: form-data; name="{k}"\r\n\r\n'.encode())
        chunks.append(f"{v}\r\n".encode())
    chunks.append(f"--{boundary}\r\n".encode())
    chunks.append(
        f'Content-Disposition: form-data; name="{file_field}"; filename="{filename}"\r\n'.encode()
    )
    chunks.append(f"Content-Type: {content_type}\r\n\r\n".encode())
    chunks.append(file_bytes + b"\r\n")
    chunks.append(f"--{boundary}--\r\n".encode())
    body = b"".join(chunks)
    return api_call(
        "POST",
        path,
        token=token,
        body=body,
        headers={"Content-Type": f"multipart/form-data; boundary={boundary}"},
    )


class AptisE2EBusinessTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        st, r = api_call("POST", "/auth/login", body={"email": "admin@aptisstudy.local", "password": "Admin@123456"})
        assert st == 200, f"Admin login failed: {st} {r}"
        cls.admin_token = r["accessToken"]

        st, r = api_call("POST", "/auth/login", body={"email": "lananh@aptisstudy.local", "password": "Learner@123456"})
        assert st == 200, f"Lan Anh login failed: {st} {r}"
        cls.lananh_token = r["accessToken"]

        st, r = api_call("POST", "/auth/login", body={"email": "minh@aptisstudy.local", "password": "Learner@123456"})
        assert st == 200, f"Minh login failed: {st} {r}"
        cls.minh_token = r["accessToken"]

    def test_01_auth_and_rbac_boundaries(self):
        st, _ = api_call("POST", "/auth/login", body={"email": "lananh@aptisstudy.local", "password": "WrongPassword"})
        self.assertEqual(st, 401)

        st, _ = api_call("GET", "/me")
        self.assertEqual(st, 401)

        # Learner cannot access Admin APIs
        st, _ = api_call("GET", "/admin/users", token=self.lananh_token)
        self.assertEqual(st, 403)

        # Admin can list users
        st, users = api_call("GET", "/admin/users", token=self.admin_token)
        self.assertEqual(st, 200)
        self.assertGreaterEqual(len(users), 3)

    def test_02_lessons_templates_and_draft_visibility(self):
        # Create a DRAFT lesson as Admin -> hidden from Learner
        draft_title = f"E2E Draft Lesson {uuid.uuid4().hex[:6]}"
        st, created = api_call(
            "POST",
            "/admin/lessons",
            token=self.admin_token,
            body={
                "skill": "READING",
                "partNumber": 2,
                "topic": "education",
                "title": draft_title,
                "estimatedLevel": "B1",
                "status": "DRAFT",
                "summary": "Draft test summary",
                "sections": [],
            },
        )
        self.assertEqual(st, 200)
        lesson_id = created["id"]

        # Learner cannot read DRAFT lesson
        st, _ = api_call("GET", f"/lessons/{lesson_id}", token=self.lananh_token)
        self.assertEqual(st, 404)

        # Admin archives it immediately to keep catalog clean
        st, updated = api_call("PATCH", f"/admin/lessons/{lesson_id}/status", token=self.admin_token, body={"status": "ARCHIVED"})
        self.assertEqual(st, 200)
        self.assertEqual(updated["status"], "ARCHIVED")

        # Published lessons & templates load properly
        st, lessons = api_call("GET", "/lessons", token=self.lananh_token)
        self.assertEqual(st, 200)
        self.assertGreaterEqual(len(lessons), 19)

        st, templates = api_call("GET", "/templates?skill=WRITING", token=self.lananh_token)
        self.assertEqual(st, 200)
        self.assertGreaterEqual(len(templates), 4)

    def test_03_vocabulary_12_topics_and_per_user_isolation(self):
        st, topics = api_call("GET", "/vocabulary/topics", token=self.lananh_token)
        self.assertEqual(st, 200)
        self.assertEqual(len(topics), 12)

        st, vocab = api_call("GET", "/vocabulary?topic=education", token=self.lananh_token)
        self.assertEqual(st, 200)
        self.assertGreaterEqual(len(vocab), 5)

        # Multi-sense check for 'bank' (id=2)
        st, uv_lan = api_call("POST", "/me/vocabulary/2", token=self.lananh_token)
        self.assertEqual(st, 200)
        self.assertEqual(len(uv_lan["entry"]["senses"]), 2)

        # Minh CANNOT submit review on Lan Anh's user_vocabulary ID
        st, _ = api_call("POST", f"/me/reviews/{uv_lan['id']}/answer", token=self.minh_token, body={"correct": True})
        self.assertEqual(st, 404)

    def test_04_exam_privacy_no_key_leak_idempotency_and_objective_grading(self):
        idem = f"e2e-exam-{uuid.uuid4().hex}"
        st, att1 = api_call("POST", "/exams/201/attempts", token=self.lananh_token, body={"mode": "EXAM", "idempotencyKey": idem})
        self.assertEqual(st, 200)
        self.assertNotIn("correctPayloadJson", json.dumps(att1))
        self.assertIsNotNone(att1["serverDeadline"])

        # Same idempotency key returns same attempt
        st, att2 = api_call("POST", "/exams/201/attempts", token=self.lananh_token, body={"mode": "EXAM", "idempotencyKey": idem})
        self.assertEqual(st, 200)
        self.assertEqual(att1["id"], att2["id"])

        # Cross-user & Admin privacy checks
        st, _ = api_call("GET", f"/attempts/{att1['id']}", token=self.minh_token)
        self.assertEqual(st, 403)
        st, _ = api_call("GET", f"/attempts/{att1['id']}", token=self.admin_token)
        self.assertEqual(st, 403)

        # Result forbidden before submit
        st, _ = api_call("GET", f"/attempts/{att1['id']}/result", token=self.lananh_token)
        self.assertEqual(st, 403)

        # Answer Q201 (A) and Q202 (C) correctly, then submit
        st, _ = api_call("PUT", f"/attempts/{att1['id']}/answers/201", token=self.lananh_token, body={"answerPayloadJson": '{"optionKey":"A"}'})
        self.assertEqual(st, 200)
        st, _ = api_call("PUT", f"/attempts/{att1['id']}/answers/202", token=self.lananh_token, body={"answerPayloadJson": '{"optionKey":"C"}'})
        self.assertEqual(st, 200)

        st, res = api_call("POST", f"/attempts/{att1['id']}/submit", token=self.lananh_token)
        self.assertEqual(st, 200)
        self.assertEqual(res["correctCount"], 2)
        self.assertEqual(res["totalObjectiveCount"], 10)
        self.assertIn("British Council", res["disclaimer"])

        # Cannot modify answers after submit
        st, _ = api_call("PUT", f"/attempts/{att1['id']}/answers/203", token=self.lananh_token, body={"answerPayloadJson": '{"optionKey":"B"}'})
        self.assertEqual(st, 409)

    def test_05_reading_ordering_and_matching(self):
        # Reading Part 2 Ordering (exam 206)
        st, att = api_call("POST", "/exams/206/attempts", token=self.minh_token, body={"mode": "STUDY"})
        self.assertEqual(st, 200)
        st, _ = api_call(
            "PUT",
            f"/attempts/{att['id']}/answers/253",
            token=self.minh_token,
            body={"answerPayloadJson": json.dumps({"order": ["E", "B", "D", "A", "C"]})},
        )
        self.assertEqual(st, 200)
        st, res = api_call("POST", f"/attempts/{att['id']}/submit", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertEqual(res["correctCount"], 1)
        self.assertEqual(res["totalObjectiveCount"], 4)

        # Reading Part 4 Heading Matching (exam 208)
        st, att4 = api_call("POST", "/exams/208/attempts", token=self.minh_token, body={"mode": "STUDY"})
        self.assertEqual(st, 200)
        st, _ = api_call(
            "PUT",
            f"/attempts/{att4['id']}/answers/259",
            token=self.minh_token,
            body={"answerPayloadJson": json.dumps({"pairs": {"P1": "F", "P2": "B", "P3": "G", "P4": "A", "P5": "C", "P6": "D", "P7": "E"}})},
        )
        self.assertEqual(st, 200)
        st, res4 = api_call("POST", f"/attempts/{att4['id']}/submit", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertEqual(res4["correctCount"], 1)
        self.assertEqual(res4["totalObjectiveCount"], 2)

    def test_06_listening_per_question_audio_and_exam_play_limit(self):
        st, att = api_call("POST", "/exams/209/attempts", token=self.minh_token, body={"mode": "EXAM"})
        self.assertEqual(st, 200)
        # Transcript must NOT be present before submit
        for q in att["questions"]:
            if q.get("group"):
                self.assertIsNone(q["group"].get("audioTranscript"))

        st, p1 = api_call("POST", f"/attempts/{att['id']}/questions/261/play", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertIn("0161 482 7753", p1["speechText"])
        self.assertEqual(p1["remainingPlays"], 1)

        st, p2 = api_call("POST", f"/attempts/{att['id']}/questions/261/play", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertEqual(p2["remainingPlays"], 0)

        # 3rd play blocked in EXAM mode
        st, _ = api_call("POST", f"/attempts/{att['id']}/questions/261/play", token=self.minh_token)
        self.assertEqual(st, 400)

        # Q262 plays Q2's distinct dialogue
        st, q2 = api_call("POST", f"/attempts/{att['id']}/questions/262/play", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertIn("4958", q2["speechText"])

        # After submit, transcript IS revealed in result
        st, res = api_call("POST", f"/attempts/{att['id']}/submit", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertTrue(any(item.get("audioTranscript") for item in res["items"]))

    def test_07_writing_no_overwrite_and_privacy(self):
        st, draft = api_call(
            "POST",
            "/writing/submissions",
            token=self.minh_token,
            body={"questionId": 290, "content": "I run every morning before university.", "submit": False},
        )
        self.assertEqual(st, 200)
        self.assertEqual(draft["status"], "DRAFT")
        self.assertEqual(draft["wordCount"], 6)

        # Submit draft
        st, sub = api_call(
            "PUT",
            f"/writing/submissions/{draft['id']}",
            token=self.minh_token,
            body={"questionId": 290, "content": "I run three times a week to stay healthy and meet new friends.", "submit": True},
        )
        self.assertEqual(st, 200)
        self.assertEqual(sub["status"], "SUBMITTED")

        # Cannot overwrite submitted writing
        st, _ = api_call(
            "PUT",
            f"/writing/submissions/{draft['id']}",
            token=self.minh_token,
            body={"questionId": 290, "content": "Overwrite attempt", "submit": True},
        )
        self.assertEqual(st, 409)

        # Lan Anh and Admin CANNOT read Minh's writing
        st, _ = api_call("GET", f"/writing/submissions/{draft['id']}", token=self.lananh_token)
        self.assertEqual(st, 403)
        st, _ = api_call("GET", f"/writing/submissions/{draft['id']}", token=self.admin_token)
        self.assertEqual(st, 403)

    def test_08_speaking_audio_validation_privacy_and_deletion(self):
        st, tasks = api_call("GET", "/speaking/tasks", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertGreater(len(tasks), 0)
        speaking_q_id = str(tasks[0]["questionId"])

        # Reject invalid MIME
        st, _ = multipart_upload(
            "/speaking/audio",
            self.minh_token,
            {"questionId": speaking_q_id, "mode": "STUDY", "durationSeconds": "10"},
            "file",
            "bad.txt",
            "text/plain",
            b"not-audio",
        )
        self.assertEqual(st, 400)

        # Upload valid private audio
        st, sp = multipart_upload(
            "/speaking/audio",
            self.minh_token,
            {"questionId": speaking_q_id, "mode": "STUDY", "durationSeconds": "15"},
            "file",
            "sample.webm",
            "audio/webm",
            b"\x1a\x45\xdf\xa3" + b"\x00" * 512,
        )
        self.assertEqual(st, 200, f"Speaking upload failed: {sp}")
        asset_id = sp["audioAssetId"]
        self.assertIsNotNone(asset_id)

        # Owner can stream; other learner & admin get 403
        st, _ = api_call("GET", f"/media/{asset_id}/stream", token=self.minh_token)
        self.assertEqual(st, 200)
        st, _ = api_call("GET", f"/media/{asset_id}/stream", token=self.lananh_token)
        self.assertEqual(st, 403)
        st, _ = api_call("GET", f"/media/{asset_id}/stream", token=self.admin_token)
        self.assertEqual(st, 403)

        # Owner deletes audio cleanly
        st, _ = api_call("DELETE", f"/speaking/{sp['id']}/audio", token=self.minh_token)
        self.assertEqual(st, 200)
        st, _ = api_call("GET", f"/media/{asset_id}/stream", token=self.minh_token)
        self.assertEqual(st, 403)

    def test_09_admin_ai_kill_switch_preserves_objective_learning(self):
        try:
            st, res = api_call("POST", "/admin/ai-config/toggle", token=self.admin_token, body={"enabled": False})
            self.assertEqual(st, 200)
            self.assertFalse(res["globalAiEnabled"])

            # Objective learning & exams still work normally while AI is disabled
            st, lessons = api_call("GET", "/lessons", token=self.lananh_token)
            self.assertEqual(st, 200)
            self.assertGreater(len(lessons), 0)

            st, exams = api_call("GET", "/exams", token=self.lananh_token)
            self.assertEqual(st, 200)
            self.assertGreater(len(exams), 0)
        finally:
            api_call("POST", "/admin/ai-config/toggle", token=self.admin_token, body={"enabled": True})

    def test_10_progress_dashboard_consistency(self):
        st, prog = api_call("GET", "/me/progress", token=self.minh_token)
        self.assertEqual(st, 200)
        self.assertIn("objectiveCorrectTotal", prog)
        self.assertIn("aiEstimatedFeedbackCount", prog)
        self.assertIn("aiStatsNote", prog)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--base-url", default=BASE_URL)
    parser.add_argument("--include-live-ai", action="store_true")
    args, remaining = parser.parse_known_args()
    BASE_URL = args.base_url.rstrip("/")
    INCLUDE_LIVE_AI = args.include_live_ai
    sys.argv = [sys.argv[0]] + remaining
    unittest.main(verbosity=2)
