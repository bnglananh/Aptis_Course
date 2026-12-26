package vn.aptisstudy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

import java.util.UUID;

import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class WritingSpeakingAndAiGuardrailsTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    private String login(String email, String password) throws Exception {
        MvcResult res = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + email + "\",\"password\":\"" + password + "\"}"))
                .andExpect(status().isOk())
                .andReturn();
        return objectMapper.readTree(res.getResponse().getContentAsString()).path("accessToken").asText();
    }

    private String createFreshLearnerAndLogin(String adminToken) throws Exception {
        String email = "quota-" + UUID.randomUUID().toString().substring(0, 8) + "@aptisstudy.local";
        mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + email + "\",\"fullName\":\"Quota Tester\",\"password\":\"QuotaPass123!\",\"targetLevel\":\"B2\",\"admin\":false}"))
                .andExpect(status().isOk());
        return login(email, "QuotaPass123!");
    }

    @Test
    void writingDraftNoOverwritePrivacyAndDailyQuotaEnforcement() throws Exception {
        String adminToken = login("admin@aptisstudy.local", "TestAdminPassword123!");
        String userToken = createFreshLearnerAndLogin(adminToken);
        String otherToken = login("minh@aptisstudy.local", "TestLearnerPassword123!");

        // Save draft -> update draft -> submit
        MvcResult draft = mockMvc.perform(post("/api/v1/writing/submissions")
                        .header("Authorization", "Bearer " + userToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"questionId\":13,\"content\":\"Draft version one.\",\"submit\":false}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status", is("DRAFT")))
                .andReturn();
        long subId = objectMapper.readTree(draft.getResponse().getContentAsString()).path("id").asLong();

        mockMvc.perform(put("/api/v1/writing/submissions/" + subId)
                        .header("Authorization", "Bearer " + userToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"questionId\":13,\"content\":\"Final submitted essay with more details about English club activities.\",\"submit\":true}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status", is("SUBMITTED")));

        // Updating a SUBMITTED essay returns 409 Conflict
        mockMvc.perform(put("/api/v1/writing/submissions/" + subId)
                        .header("Authorization", "Bearer " + userToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"questionId\":13,\"content\":\"Attempt overwrite\",\"submit\":true}"))
                .andExpect(status().isConflict());

        // Cross-user privacy: another learner and admin cannot read this submission
        mockMvc.perform(get("/api/v1/writing/submissions/" + subId)
                        .header("Authorization", "Bearer " + otherToken))
                .andExpect(status().isForbidden());
        mockMvc.perform(get("/api/v1/writing/submissions/" + subId)
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isForbidden());

        // AI consent required before grading
        mockMvc.perform(post("/api/v1/submissions/" + subId + "/grade")
                        .header("Authorization", "Bearer " + userToken)
                        .header("Idempotency-Key", "quota-key-1"))
                .andExpect(status().isForbidden());

        mockMvc.perform(put("/api/v1/me/ai-consent")
                        .header("Authorization", "Bearer " + userToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"accepted\":true}"))
                .andExpect(status().isOk());

        // Daily writing quota in application-test.yml is 5 -> 5 distinct gradings succeed, 6th returns 429
        for (int i = 1; i <= 5; i++) {
            mockMvc.perform(post("/api/v1/submissions/" + subId + "/grade")
                            .header("Authorization", "Bearer " + userToken)
                            .header("Idempotency-Key", "quota-key-" + i))
                    .andExpect(status().isAccepted())
                    .andExpect(jsonPath("$.status", is("SUCCEEDED")));
        }

        // 6th grading exceeds daily quota -> 429 Too Many Requests
        mockMvc.perform(post("/api/v1/submissions/" + subId + "/grade")
                        .header("Authorization", "Bearer " + userToken)
                        .header("Idempotency-Key", "quota-key-6"))
                .andExpect(status().isTooManyRequests());

        // Report feedback as inaccurate works
        MvcResult fbList = mockMvc.perform(get("/api/v1/submissions/" + subId + "/feedback")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isOk())
                .andReturn();
        long feedbackId = objectMapper.readTree(fbList.getResponse().getContentAsString()).get(0).path("id").asLong();

        mockMvc.perform(post("/api/v1/ai-feedback/" + feedbackId + "/report")
                        .header("Authorization", "Bearer " + userToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"note\":\"Gợi ý từ vựng chưa sát ngữ cảnh\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.userReportedInaccurate", is(true)));
    }

    @Test
    void speakingAudioValidationPrivateStreamTranscriptEditAndGlobalAiKillSwitch() throws Exception {
        String adminToken = login("admin@aptisstudy.local", "TestAdminPassword123!");
        String userToken = createFreshLearnerAndLogin(adminToken);
        String otherToken = login("minh@aptisstudy.local", "TestLearnerPassword123!");

        mockMvc.perform(put("/api/v1/me/ai-consent")
                        .header("Authorization", "Bearer " + userToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"accepted\":true}"))
                .andExpect(status().isOk());

        // Empty audio rejected with 400
        MockMultipartFile emptyAudio = new MockMultipartFile("file", "empty.webm", "audio/webm", new byte[0]);
        mockMvc.perform(multipart("/api/v1/speaking/audio")
                        .file(emptyAudio)
                        .param("questionId", "15")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isBadRequest());

        // Valid audio upload
        MockMultipartFile validAudio = new MockMultipartFile("file", "answer.webm", "audio/webm", new byte[512]);
        MvcResult uploaded = mockMvc.perform(multipart("/api/v1/speaking/audio")
                        .file(validAudio)
                        .param("questionId", "15")
                        .param("durationSeconds", "20")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isOk())
                .andReturn();
        JsonNode spNode = objectMapper.readTree(uploaded.getResponse().getContentAsString());
        long speakingId = spNode.path("id").asLong();
        long assetId = spNode.path("audioAssetId").asLong();

        // Owner can stream audio; other learner & admin get 403
        mockMvc.perform(get("/api/v1/media/" + assetId + "/stream")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isOk())
                .andExpect(header().string("Cache-Control", containsString("private")));

        mockMvc.perform(get("/api/v1/media/" + assetId + "/stream")
                        .header("Authorization", "Bearer " + otherToken))
                .andExpect(status().isForbidden());
        mockMvc.perform(get("/api/v1/media/" + assetId + "/stream")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isForbidden());

        // Transcribe and edit transcript -> preserves originalTranscript & increments transcriptVersion
        MvcResult transcribed = mockMvc.perform(post("/api/v1/speaking/" + speakingId + "/transcribe")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isOk())
                .andReturn();
        String original = objectMapper.readTree(transcribed.getResponse().getContentAsString()).path("originalTranscript").asText();
        assertFalse(original.isBlank());

        mockMvc.perform(put("/api/v1/speaking/" + speakingId + "/transcript")
                        .header("Authorization", "Bearer " + userToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"editedTranscript\":\"My edited speaking answer for Aptis Part 1.\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.originalTranscript", is(original)))
                .andExpect(jsonPath("$.editedTranscript", is("My edited speaking answer for Aptis Part 1.")))
                .andExpect(jsonPath("$.transcriptVersion", greaterThanOrEqualTo(2)));

        // Global AI kill-switch blocks grading (409) while core lessons & exams keep working (200)
        try {
            mockMvc.perform(post("/api/v1/admin/ai-config/toggle")
                            .header("Authorization", "Bearer " + adminToken)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content("{\"enabled\":false}"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.globalAiEnabled", is(false)));

            mockMvc.perform(post("/api/v1/speaking/" + speakingId + "/grade")
                            .header("Authorization", "Bearer " + userToken)
                            .header("Idempotency-Key", "kill-switch-test"))
                    .andExpect(status().isConflict());

            mockMvc.perform(get("/api/v1/lessons")
                            .header("Authorization", "Bearer " + userToken))
                    .andExpect(status().isOk());
            mockMvc.perform(get("/api/v1/exams")
                            .header("Authorization", "Bearer " + userToken))
                    .andExpect(status().isOk());
        } finally {
            mockMvc.perform(post("/api/v1/admin/ai-config/toggle")
                            .header("Authorization", "Bearer " + adminToken)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content("{\"enabled\":true}"))
                    .andExpect(status().isOk());
        }

        // Delete audio -> streaming afterwards is rejected
        mockMvc.perform(delete("/api/v1/speaking/" + speakingId + "/audio")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isOk());

        mockMvc.perform(get("/api/v1/media/" + assetId + "/stream")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().is4xxClientError());
    }
}
