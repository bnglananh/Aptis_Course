package vn.aptisstudy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;
import vn.aptisstudy.exams.AnswerKey;
import vn.aptisstudy.exams.AnswerKeyRepository;

import java.util.UUID;

import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class ExamAndSnapshotBusinessTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private AnswerKeyRepository answerKeyRepository;

    private String login(String email, String password) throws Exception {
        MvcResult res = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + email + "\",\"password\":\"" + password + "\"}"))
                .andExpect(status().isOk())
                .andReturn();
        return objectMapper.readTree(res.getResponse().getContentAsString()).path("accessToken").asText();
    }

    @Test
    void attemptIdempotencySnapshotIsolationAndClosedAttemptLock() throws Exception {
        String token = login("lananh@aptisstudy.local", "TestLearnerPassword123!");
        String idemKey = "exam1-idem-" + UUID.randomUUID();

        // Start attempt with idempotency key
        MvcResult firstStart = mockMvc.perform(post("/api/v1/exams/1/attempts")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mode\":\"EXAM\",\"idempotencyKey\":\"" + idemKey + "\"}"))
                .andExpect(status().isOk())
                .andReturn();
        long attemptId = objectMapper.readTree(firstStart.getResponse().getContentAsString()).path("id").asLong();

        // Repeat with same idempotency key -> returns SAME attempt ID
        MvcResult secondStart = mockMvc.perform(post("/api/v1/exams/1/attempts")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mode\":\"EXAM\",\"idempotencyKey\":\"" + idemKey + "\"}"))
                .andExpect(status().isOk())
                .andReturn();
        assertEquals(attemptId, objectMapper.readTree(secondStart.getResponse().getContentAsString()).path("id").asLong());

        // Mutate Q1 answer key in DB AFTER attempt started (to verify snapshot isolation)
        AnswerKey q1Key = answerKeyRepository.findByQuestionId(1L).orElseThrow();
        String originalPayload = q1Key.getCorrectPayloadJson();
        try {
            q1Key.setCorrectPayloadJson("{\"optionKey\":\"C\"}");
            answerKeyRepository.saveAndFlush(q1Key);

            // Answer Q1 with ORIGINAL correct key "B" and Q6 with case/whitespace variant "  DEADLINE  "
            mockMvc.perform(put("/api/v1/attempts/" + attemptId + "/answers/1")
                            .header("Authorization", "Bearer " + token)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content("{\"answerPayloadJson\":\"{\\\"optionKey\\\":\\\"B\\\"}\"}"))
                    .andExpect(status().isOk());

            mockMvc.perform(put("/api/v1/attempts/" + attemptId + "/answers/6")
                            .header("Authorization", "Bearer " + token)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content("{\"answerPayloadJson\":\"{\\\"text\\\":\\\"  DEADLINE  \\\"}\"}"))
                    .andExpect(status().isOk());

            // Submit -> must grade against snapshot (both Q1 and Q6 correct = 2/6)
            mockMvc.perform(post("/api/v1/attempts/" + attemptId + "/submit")
                            .header("Authorization", "Bearer " + token))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.correctCount", is(2)))
                    .andExpect(jsonPath("$.totalObjectiveCount", is(6)));

            // Attempting to edit answer after submit returns 409 Conflict
            mockMvc.perform(put("/api/v1/attempts/" + attemptId + "/answers/1")
                            .header("Authorization", "Bearer " + token)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content("{\"answerPayloadJson\":\"{\\\"optionKey\\\":\\\"A\\\"}\"}"))
                    .andExpect(status().isConflict());
        } finally {
            q1Key.setCorrectPayloadJson(originalPayload);
            answerKeyRepository.saveAndFlush(q1Key);
        }
    }

    @Test
    void readingOrderingAndMatchingQuestionsGradeAccurately() throws Exception {
        String token = login("minh@aptisstudy.local", "TestLearnerPassword123!");

        // Exam 206 = Reading Part 2 Ordering (Q253..Q256)
        MvcResult startOrd = mockMvc.perform(post("/api/v1/exams/206/attempts")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mode\":\"STUDY\"}"))
                .andExpect(status().isOk())
                .andReturn();
        long ordAttemptId = objectMapper.readTree(startOrd.getResponse().getContentAsString()).path("id").asLong();

        mockMvc.perform(put("/api/v1/attempts/" + ordAttemptId + "/answers/253")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"answerPayloadJson\":\"{\\\"order\\\":[\\\"E\\\",\\\"B\\\",\\\"D\\\",\\\"A\\\",\\\"C\\\"]}\"}"))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/v1/attempts/" + ordAttemptId + "/submit")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.correctCount", is(1)))
                .andExpect(jsonPath("$.totalObjectiveCount", is(4)));

        // Exam 208 = Reading Part 4 Matching Headings (Q259, Q260)
        MvcResult startMatch = mockMvc.perform(post("/api/v1/exams/208/attempts")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mode\":\"STUDY\"}"))
                .andExpect(status().isOk())
                .andReturn();
        long matchAttemptId = objectMapper.readTree(startMatch.getResponse().getContentAsString()).path("id").asLong();

        mockMvc.perform(put("/api/v1/attempts/" + matchAttemptId + "/answers/259")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"answerPayloadJson\":\"{\\\"pairs\\\":{\\\"P1\\\":\\\"F\\\",\\\"P2\\\":\\\"B\\\",\\\"P3\\\":\\\"G\\\",\\\"P4\\\":\\\"A\\\",\\\"P5\\\":\\\"C\\\",\\\"P6\\\":\\\"D\\\",\\\"P7\\\":\\\"E\\\"}}\"}"))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/v1/attempts/" + matchAttemptId + "/submit")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.correctCount", is(1)))
                .andExpect(jsonPath("$.totalObjectiveCount", is(2)));
    }

    @Test
    void listeningPerQuestionAudioAndMaxPlaysEnforcedInExamModeOnly() throws Exception {
        String token = login("lananh@aptisstudy.local", "TestLearnerPassword123!");

        // Exam 209 = Listening Part 1 (Q261 & Q262, max_audio_plays = 2)
        MvcResult examStart = mockMvc.perform(post("/api/v1/exams/209/attempts")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mode\":\"EXAM\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.questions[0].group.audioTranscript").value(nullValue()))
                .andReturn();
        long examAttemptId = objectMapper.readTree(examStart.getResponse().getContentAsString()).path("id").asLong();

        // Play 1 on Q261 -> succeeds, remainingPlays = 1
        MvcResult p1 = mockMvc.perform(post("/api/v1/attempts/" + examAttemptId + "/questions/261/play")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.playCount", is(1)))
                .andExpect(jsonPath("$.remainingPlays", is(1)))
                .andReturn();
        String q261Text = objectMapper.readTree(p1.getResponse().getContentAsString()).path("speechText").asText();
        assertFalse(q261Text.isBlank());

        // Play 2 on Q261 -> succeeds, remainingPlays = 0
        mockMvc.perform(post("/api/v1/attempts/" + examAttemptId + "/questions/261/play")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.playCount", is(2)))
                .andExpect(jsonPath("$.remainingPlays", is(0)));

        // Play 3 on Q261 in EXAM mode -> blocked with 400
        mockMvc.perform(post("/api/v1/attempts/" + examAttemptId + "/questions/261/play")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isBadRequest());

        // Play 1 on Q262 -> distinct per-question audio and independent play counter
        MvcResult q262Play = mockMvc.perform(post("/api/v1/attempts/" + examAttemptId + "/questions/262/play")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.playCount", is(1)))
                .andReturn();
        String q262Text = objectMapper.readTree(q262Play.getResponse().getContentAsString()).path("speechText").asText();
        assertNotEquals(q261Text, q262Text, "Each Listening question must have its own distinct audio text");

        // In STUDY mode, 3rd play on Q261 is ALLOWED
        MvcResult studyStart = mockMvc.perform(post("/api/v1/exams/209/attempts")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mode\":\"STUDY\"}"))
                .andExpect(status().isOk())
                .andReturn();
        long studyAttemptId = objectMapper.readTree(studyStart.getResponse().getContentAsString()).path("id").asLong();

        for (int i = 1; i <= 3; i++) {
            mockMvc.perform(post("/api/v1/attempts/" + studyAttemptId + "/questions/261/play")
                            .header("Authorization", "Bearer " + token))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.playCount", is(i)));
        }
    }
}
