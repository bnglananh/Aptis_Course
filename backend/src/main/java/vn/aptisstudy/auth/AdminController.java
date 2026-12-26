package vn.aptisstudy.auth;

import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import vn.aptisstudy.ai.AiUsage;
import vn.aptisstudy.ai.AiUsageRepository;
import vn.aptisstudy.common.AuditService;
import vn.aptisstudy.config.AppProperties;
import vn.aptisstudy.learning.LearningDtos;
import vn.aptisstudy.learning.LearningService;
import vn.aptisstudy.vocabulary.VocabularyDtos;
import vn.aptisstudy.vocabulary.VocabularyService;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/admin")
public class AdminController {
    private final AuthService authService;
    private final LearningService learningService;
    private final VocabularyService vocabularyService;
    private final AiUsageRepository aiUsageRepository;
    private final AppProperties properties;
    private final AuditService auditService;

    public AdminController(AuthService authService,
                           LearningService learningService,
                           VocabularyService vocabularyService,
                           AiUsageRepository aiUsageRepository,
                           AppProperties properties,
                           AuditService auditService) {
        this.authService = authService;
        this.learningService = learningService;
        this.vocabularyService = vocabularyService;
        this.aiUsageRepository = aiUsageRepository;
        this.properties = properties;
        this.auditService = auditService;
    }

    // Account management (6-user private cohort)
    @GetMapping("/users")
    public ResponseEntity<List<AuthDtos.UserProfileDto>> listUsers() {
        return ResponseEntity.ok(authService.listAllUsers());
    }

    @PostMapping("/users")
    public ResponseEntity<AuthDtos.UserProfileDto> createUser(
            @AuthenticationPrincipal UserPrincipal principal,
            @Valid @RequestBody AuthDtos.CreateUserRequest request) {
        return ResponseEntity.ok(authService.createUserByAdmin(principal.getId(), request));
    }

    @PatchMapping("/users/{id}/active")
    public ResponseEntity<AuthDtos.UserProfileDto> toggleUserActive(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestBody Map<String, Boolean> body) {
        boolean active = Boolean.TRUE.equals(body.get("active"));
        return ResponseEntity.ok(authService.toggleActive(principal.getId(), id, active));
    }

    @PostMapping("/users/{id}/reset-password")
    public ResponseEntity<Map<String, String>> resetPassword(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @Valid @RequestBody AuthDtos.ResetPasswordRequest request) {
        authService.resetPassword(principal.getId(), id, request.newPassword());
        return ResponseEntity.ok(Map.of("status", "password_updated"));
    }

    // Lesson CMS (draft -> review -> published -> archived)
    @GetMapping("/lessons")
    public ResponseEntity<List<LearningDtos.LessonSummaryDto>> listAllLessons() {
        return ResponseEntity.ok(learningService.listAllLessonsForAdmin());
    }

    @PostMapping("/lessons")
    public ResponseEntity<LearningDtos.LessonDetailDto> createLesson(
            @AuthenticationPrincipal UserPrincipal principal,
            @Valid @RequestBody LearningDtos.CreateLessonRequest request) {
        LearningDtos.LessonDetailDto saved = learningService.saveLessonByAdmin(null, request);
        auditService.record(principal.getId(), "ADMIN_CREATE_LESSON", "LESSON", String.valueOf(saved.id()), null);
        return ResponseEntity.ok(saved);
    }

    @PutMapping("/lessons/{id}")
    public ResponseEntity<LearningDtos.LessonDetailDto> updateLesson(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @Valid @RequestBody LearningDtos.CreateLessonRequest request) {
        LearningDtos.LessonDetailDto saved = learningService.saveLessonByAdmin(id, request);
        auditService.record(principal.getId(), "ADMIN_UPDATE_LESSON", "LESSON", String.valueOf(id), null);
        return ResponseEntity.ok(saved);
    }

    @PatchMapping("/lessons/{id}/status")
    public ResponseEntity<LearningDtos.LessonSummaryDto> updateLessonStatus(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestBody Map<String, String> body) {
        String status = body.getOrDefault("status", "DRAFT");
        LearningDtos.LessonSummaryDto updated = learningService.updateLessonStatus(id, status);
        auditService.record(principal.getId(), "ADMIN_LESSON_STATUS_" + status.toUpperCase(), "LESSON", String.valueOf(id), null);
        return ResponseEntity.ok(updated);
    }

    // Vocabulary CMS
    @PostMapping("/vocabulary")
    public ResponseEntity<VocabularyDtos.VocabularyDto> createVocabulary(
            @AuthenticationPrincipal UserPrincipal principal,
            @Valid @RequestBody VocabularyDtos.CreateVocabularyRequest request) {
        VocabularyDtos.VocabularyDto saved = vocabularyService.createByAdmin(request);
        auditService.record(principal.getId(), "ADMIN_CREATE_VOCAB", "VOCABULARY", String.valueOf(saved.id()), null);
        return ResponseEntity.ok(saved);
    }

    // AI Usage & Budget Protection (no student content exposed)
    @GetMapping("/ai-usage")
    public ResponseEntity<Map<String, Object>> getAiUsageStats() {
        List<AiUsage> last30Days = aiUsageRepository.findByCreatedAtAfterOrderByCreatedAtDesc(
                Instant.now().minus(30, ChronoUnit.DAYS));
        long totalRequests = last30Days.size();
        long failedRequests = last30Days.stream().filter(u -> !u.isSuccess()).count();
        long totalInputTokens = last30Days.stream().mapToLong(AiUsage::getInputTokens).sum();
        long totalOutputTokens = last30Days.stream().mapToLong(AiUsage::getOutputTokens).sum();
        long totalAudioSeconds = last30Days.stream().mapToLong(AiUsage::getAudioSeconds).sum();

        return ResponseEntity.ok(Map.of(
                "globalAiEnabled", properties.getAi().isGlobalEnabled(),
                "provider", properties.getAi().getProvider(),
                "model", properties.getAi().getModel(),
                "dailyWritingQuota", properties.getAi().getDailyWritingQuota(),
                "dailySpeakingQuota", properties.getAi().getDailySpeakingQuota(),
                "last30DaysRequests", totalRequests,
                "last30DaysFailedRequests", failedRequests,
                "last30DaysInputTokens", totalInputTokens,
                "last30DaysOutputTokens", totalOutputTokens,
                "last30DaysAudioSeconds", totalAudioSeconds
        ));
    }

    @PostMapping("/ai-config/toggle")
    public ResponseEntity<Map<String, Object>> toggleGlobalAi(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody Map<String, Boolean> body) {
        boolean enabled = Boolean.TRUE.equals(body.get("enabled"));
        properties.getAi().setGlobalEnabled(enabled);
        auditService.record(principal.getId(), enabled ? "ADMIN_ENABLE_AI" : "ADMIN_DISABLE_AI", "AI_CONFIG", "global", null);
        return ResponseEntity.ok(Map.of("globalAiEnabled", enabled));
    }
}
