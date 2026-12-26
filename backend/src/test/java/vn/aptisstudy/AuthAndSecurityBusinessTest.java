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

import java.util.UUID;

import static org.hamcrest.Matchers.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class AuthAndSecurityBusinessTest {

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
        return objectMapper.readTree(res.getResponse().getContentAsString()).path("accessToken").asText();
    }

    @Test
    void unauthenticatedRequestsAreRejectedAndPublicHealthWorks() throws Exception {
        mockMvc.perform(get("/actuator/health"))
                .andExpect(status().isOk());

        mockMvc.perform(get("/api/v1/me"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/api/v1/exams"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/api/v1/admin/users"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void adminUserLifecycleCreateLockUnlockResetPassword() throws Exception {
        String adminToken = loginAndGetToken("admin@aptisstudy.local", "TestAdminPassword123!");
        String learnerToken = loginAndGetToken("lananh@aptisstudy.local", "TestLearnerPassword123!");

        // Learner is blocked from all admin endpoints
        mockMvc.perform(get("/api/v1/admin/ai-usage")
                        .header("Authorization", "Bearer " + learnerToken))
                .andExpect(status().isForbidden());
        mockMvc.perform(post("/api/v1/admin/ai-config/toggle")
                        .header("Authorization", "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"enabled\":false}"))
                .andExpect(status().isForbidden());

        // Admin creates a new learner account
        String uniqueEmail = "member-" + UUID.randomUUID().toString().substring(0, 8) + "@aptisstudy.local";
        MvcResult created = mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + uniqueEmail + "\",\"fullName\":\"Test Member\",\"password\":\"InitialPass123!\",\"targetLevel\":\"B2\",\"admin\":false}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.email", is(uniqueEmail)))
                .andExpect(jsonPath("$.active", is(true)))
                .andReturn();
        long userId = objectMapper.readTree(created.getResponse().getContentAsString()).path("id").asLong();

        // Duplicate email creation fails with 409
        mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + uniqueEmail + "\",\"fullName\":\"Duplicate\",\"password\":\"InitialPass123!\",\"targetLevel\":\"B1\",\"admin\":false}"))
                .andExpect(status().isConflict());

        // New user logs in successfully and can view own profile; unknown path returns 404 (not 500)
        String newUserToken = loginAndGetToken(uniqueEmail, "InitialPass123!");
        mockMvc.perform(get("/api/v1/me")
                        .header("Authorization", "Bearer " + newUserToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.email", is(uniqueEmail)));

        mockMvc.perform(get("/api/v1/non-existent-endpoint")
                        .header("Authorization", "Bearer " + newUserToken))
                .andExpect(status().isNotFound());

        // Admin locks the user -> login fails with 403
        mockMvc.perform(patch("/api/v1/admin/users/" + userId + "/active")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"active\":false}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.active", is(false)));

        mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + uniqueEmail + "\",\"password\":\"InitialPass123!\"}"))
                .andExpect(status().isForbidden());

        // Admin unlocks user and resets password
        mockMvc.perform(patch("/api/v1/admin/users/" + userId + "/active")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"active\":true}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.active", is(true)));

        mockMvc.perform(post("/api/v1/admin/users/" + userId + "/reset-password")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"newPassword\":\"ResetPass456!\"}"))
                .andExpect(status().isOk());

        // Old password fails with 401, new password succeeds
        mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"" + uniqueEmail + "\",\"password\":\"InitialPass123!\"}"))
                .andExpect(status().isUnauthorized());

        loginAndGetToken(uniqueEmail, "ResetPass456!");
    }
}
