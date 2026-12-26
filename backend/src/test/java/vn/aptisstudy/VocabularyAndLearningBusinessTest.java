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

import static org.hamcrest.Matchers.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class VocabularyAndLearningBusinessTest {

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

    @Test
    void curatedVocabularyTopicsPolysemyAndSrsProgressionCapAndReset() throws Exception {
        String token = login("lananh@aptisstudy.local", "TestLearnerPassword123!");

        // Verify 12 topics and >= 70 curated vocabulary entries
        mockMvc.perform(get("/api/v1/vocabulary/topics")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(12))));

        mockMvc.perform(get("/api/v1/vocabulary")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(70))));

        // Filter by search "bank" -> polysemous word with 2 senses
        mockMvc.perform(get("/api/v1/vocabulary?search=bank")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].headword", is("bank")))
                .andExpect(jsonPath("$[0].senses", hasSize(2)));

        // Add vocab id=1 to personal deck and walk SRS levels 0 -> 1 -> 2 -> 3 -> 4 -> 4 (capped) -> 0 (wrong)
        MvcResult added = mockMvc.perform(post("/api/v1/me/vocabulary/1")
                        .header("Authorization", "Bearer " + token))
                .andExpect(status().isOk())
                .andReturn();
        long uvId = objectMapper.readTree(added.getResponse().getContentAsString()).path("id").asLong();

        int[] expectedAfterCorrect = {1, 2, 3, 4, 4};
        for (int expectedLevel : expectedAfterCorrect) {
            mockMvc.perform(post("/api/v1/me/reviews/" + uvId + "/answer")
                            .header("Authorization", "Bearer " + token)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content("{\"correct\":true,\"mode\":\"FLASHCARD_EN_VI\"}"))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.srsLevel", is(expectedLevel)));
        }

        // Wrong answer resets SRS level to 0
        mockMvc.perform(post("/api/v1/me/reviews/" + uvId + "/answer")
                        .header("Authorization", "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"correct\":false,\"mode\":\"FLASHCARD_VI_EN\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.srsLevel", is(0)));
    }

    @Test
    void adminLessonCmsDraftHiddenUntilPublishedAndLearnerCanTrackProgress() throws Exception {
        String adminToken = login("admin@aptisstudy.local", "TestAdminPassword123!");
        String learnerToken = login("minh@aptisstudy.local", "TestLearnerPassword123!");

        // Create DRAFT lesson via Admin CMS
        MvcResult created = mockMvc.perform(post("/api/v1/admin/lessons")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"skill\":\"READING\",\"partNumber\":2,\"topic\":\"Test Draft\",\"title\":\"Draft Lesson Visibility Check\",\"estimatedLevel\":\"B1\",\"status\":\"DRAFT\",\"summary\":\"Testing draft visibility\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status", is("DRAFT")))
                .andReturn();
        long lessonId = objectMapper.readTree(created.getResponse().getContentAsString()).path("id").asLong();

        // Learner CANNOT access DRAFT lesson (404)
        mockMvc.perform(get("/api/v1/lessons/" + lessonId)
                        .header("Authorization", "Bearer " + learnerToken))
                .andExpect(status().isNotFound());

        // Move to REVIEW -> still hidden from learner
        mockMvc.perform(patch("/api/v1/admin/lessons/" + lessonId + "/status")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"status\":\"REVIEW\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status", is("REVIEW")));

        mockMvc.perform(get("/api/v1/lessons/" + lessonId)
                        .header("Authorization", "Bearer " + learnerToken))
                .andExpect(status().isNotFound());

        // Move to PUBLISHED -> now visible to learner
        mockMvc.perform(patch("/api/v1/admin/lessons/" + lessonId + "/status")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"status\":\"PUBLISHED\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status", is("PUBLISHED")));

        mockMvc.perform(get("/api/v1/lessons/" + lessonId)
                        .header("Authorization", "Bearer " + learnerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.title", is("Draft Lesson Visibility Check")));

        // Learner marks lesson completed & saves personal notes
        mockMvc.perform(put("/api/v1/lessons/" + lessonId + "/progress")
                        .header("Authorization", "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"completed\":true,\"notes\":\"Need to practice cohesion markers.\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.completed", is(true)))
                .andExpect(jsonPath("$.personalNotes", is("Need to practice cohesion markers.")));

        // Clean up by archiving the test lesson
        mockMvc.perform(patch("/api/v1/admin/lessons/" + lessonId + "/status")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"status\":\"ARCHIVED\"}"))
                .andExpect(status().isOk());
    }
}
