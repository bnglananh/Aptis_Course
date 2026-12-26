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

import static org.hamcrest.Matchers.*;
import static org.junit.jupiter.api.Assertions.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class AptisStudyIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    private String loginAndGetToken(String email, String password) throws Exception {
        MvcResult res = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + email + "\",\"password\":\"" + password + "\"}"))
                .andExpect(status().isOk())
                .andReturn();
        JsonNode json = objectMapper.readTree(res.getResponse().getContentAsString());
        return json.path("accessToken").asText();
    }

    @Test
    void authRbacAndCrossUserPrivacyAreEnforced() throws Exception {
        // Invalid password fails with 401
        mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"lananh@aptisstudy.local\",\"password\":\"wrongpass\"}"))
                .andExpect(status().isUnauthorized());

        String lanAnhToken = loginAndGetToken("lananh@aptisstudy.local", "TestLearnerPassword123!");
        String minhToken = loginAndGetToken("minh@aptisstudy.local", "TestLearnerPassword123!");
        String adminToken = loginAndGetToken("admin@aptisstudy.local", "TestAdminPassword123!");

        // Learner cannot access admin endpoints
        mockMvc.perform(get("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isForbidden());

        // Admin can list users
        mockMvc.perform(get("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(3))));

        // Lan Anh starts an attempt on Grammar/Vocab exam (id=1)
        MvcResult startRes = mockMvc.perform(post("/api/v1/exams/1/attempts")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mode\":\"EXAM\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.serverDeadline").isNotEmpty())
                .andReturn();

        String startBody = startRes.getResponse().getContentAsString();
        assertFalse(startBody.contains("correctPayloadJson"), "Answer keys must NEVER leak before submission");
        long attemptId = objectMapper.readTree(startBody).path("id").asLong();

        // Minh CANNOT view Lan Anh's attempt
        mockMvc.perform(get("/api/v1/attempts/" + attemptId)
                        .header("Authorization", "Bearer " + minhToken))
                .andExpect(status().isForbidden());

        // Admin CANNOT read Lan Anh's private attempt by default
        mockMvc.perform(get("/api/v1/attempts/" + attemptId)
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isForbidden());

        // Lan Anh cannot view result before submitting
        mockMvc.perform(get("/api/v1/attempts/" + attemptId + "/result")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isForbidden());

        // Save answers for Q1 (B), Q2 (A), Q6 (deadline) and submit
        mockMvc.perform(put("/api/v1/attempts/" + attemptId + "/answers/1")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"answerPayloadJson\":\"{\\\"optionKey\\\":\\\"B\\\"}\"}"))
                .andExpect(status().isOk());

        mockMvc.perform(put("/api/v1/attempts/" + attemptId + "/answers/2")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"answerPayloadJson\":\"{\\\"optionKey\\\":\\\"A\\\"}\"}"))
                .andExpect(status().isOk());

        mockMvc.perform(put("/api/v1/attempts/" + attemptId + "/answers/6")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"answerPayloadJson\":\"{\\\"text\\\":\\\"deadline\\\"}\"}"))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/v1/attempts/" + attemptId + "/submit")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.correctCount", is(3)))
                .andExpect(jsonPath("$.totalObjectiveCount", is(6)))
                .andExpect(jsonPath("$.disclaimer", containsString("British Council")));
    }

    @Test
    void vocabularySrsSchedulesAreIndependentPerUser() throws Exception {
        String lanAnhToken = loginAndGetToken("lananh@aptisstudy.local", "TestLearnerPassword123!");
        String minhToken = loginAndGetToken("minh@aptisstudy.local", "TestLearnerPassword123!");

        // Both add 'bank' (id=2, has 2 senses)
        MvcResult addLanAnh = mockMvc.perform(post("/api/v1/me/vocabulary/2")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.entry.senses", hasSize(2)))
                .andReturn();
        long lanAnhUvId = objectMapper.readTree(addLanAnh.getResponse().getContentAsString()).path("id").asLong();

        MvcResult addMinh = mockMvc.perform(post("/api/v1/me/vocabulary/2")
                        .header("Authorization", "Bearer " + minhToken))
                .andExpect(status().isOk())
                .andReturn();
        long minhUvId = objectMapper.readTree(addMinh.getResponse().getContentAsString()).path("id").asLong();

        // Lan Anh answers correctly -> moves to level 1
        mockMvc.perform(post("/api/v1/me/reviews/" + lanAnhUvId + "/answer")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"correct\":true,\"mode\":\"FLASHCARD_EN_VI\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.srsLevel", is(1)));

        // Minh answers incorrectly -> stays at level 0
        mockMvc.perform(post("/api/v1/me/reviews/" + minhUvId + "/answer")
                        .header("Authorization", "Bearer " + minhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"correct\":false,\"mode\":\"FLASHCARD_VI_EN\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.srsLevel", is(0)));

        // Minh cannot review Lan Anh's deck item
        mockMvc.perform(post("/api/v1/me/reviews/" + lanAnhUvId + "/answer")
                        .header("Authorization", "Bearer " + minhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"correct\":true}"))
                .andExpect(status().isNotFound());
    }

    @Test
    void writingAiConsentIdempotencyAndSpeakingNoPronunciationLimitationWork() throws Exception {
        String lanAnhToken = loginAndGetToken("lananh@aptisstudy.local", "TestLearnerPassword123!");

        // Create Writing submission
        MvcResult wRes = mockMvc.perform(post("/api/v1/writing/submissions")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"questionId\":13,\"content\":\"I joined the English club because I want to improve my speaking skills. I go shopping some clothes on weekends.\",\"submit\":true}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.wordCount", greaterThan(15)))
                .andReturn();
        long writingId = objectMapper.readTree(wRes.getResponse().getContentAsString()).path("id").asLong();

        // Grading without AI consent is forbidden
        mockMvc.perform(post("/api/v1/submissions/" + writingId + "/grade")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .header("Idempotency-Key", "idem-w-" + writingId))
                .andExpect(status().isForbidden());

        // Accept AI consent
        mockMvc.perform(put("/api/v1/me/ai-consent")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"accepted\":true}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.aiConsentAccepted", is(true)));

        // Grade with idempotency key -> 202 Accepted
        MvcResult job1 = mockMvc.perform(post("/api/v1/submissions/" + writingId + "/grade")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .header("Idempotency-Key", "idem-w-" + writingId))
                .andExpect(status().isAccepted())
                .andExpect(jsonPath("$.status", is("SUCCEEDED")))
                .andReturn();
        long job1Id = objectMapper.readTree(job1.getResponse().getContentAsString()).path("id").asLong();

        // Same idempotency key returns same job without duplicating
        MvcResult job2 = mockMvc.perform(post("/api/v1/submissions/" + writingId + "/grade")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .header("Idempotency-Key", "idem-w-" + writingId))
                .andExpect(status().isAccepted())
                .andReturn();
        assertEquals(job1Id, objectMapper.readTree(job2.getResponse().getContentAsString()).path("id").asLong());

        // Speaking upload invalid MIME rejected
        MockMultipartFile badFile = new MockMultipartFile("file", "bad.txt", "text/plain", "not audio".getBytes());
        mockMvc.perform(multipart("/api/v1/speaking/audio")
                        .file(badFile)
                        .param("questionId", "15")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isBadRequest());

        // Speaking upload valid audio -> transcribe -> edit -> grade -> delete audio
        MockMultipartFile goodAudio = new MockMultipartFile("file", "speech.webm", "audio/webm", new byte[1024]);
        MvcResult spRes = mockMvc.perform(multipart("/api/v1/speaking/audio")
                        .file(goodAudio)
                        .param("questionId", "15")
                        .param("durationSeconds", "28")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isOk())
                .andReturn();
        long speakingId = objectMapper.readTree(spRes.getResponse().getContentAsString()).path("id").asLong();

        mockMvc.perform(post("/api/v1/speaking/" + speakingId + "/transcribe")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.originalTranscript").isNotEmpty());

        mockMvc.perform(post("/api/v1/speaking/" + speakingId + "/grade")
                        .header("Authorization", "Bearer " + lanAnhToken)
                        .header("Idempotency-Key", "idem-sp-" + speakingId))
                .andExpect(status().isAccepted())
                .andExpect(jsonPath("$.status", is("SUCCEEDED")));

        mockMvc.perform(get("/api/v1/speaking/" + speakingId + "/feedback")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].feedbackJson", containsString("KHÔNG đánh giá phát âm")));

        mockMvc.perform(delete("/api/v1/speaking/" + speakingId + "/audio")
                        .header("Authorization", "Bearer " + lanAnhToken))
                .andExpect(status().isOk());
    }
}
