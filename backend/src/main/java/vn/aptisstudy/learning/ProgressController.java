package vn.aptisstudy.learning;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vn.aptisstudy.ai.AiFeedbackRepository;
import vn.aptisstudy.auth.UserPrincipal;
import vn.aptisstudy.exams.ExamDtos;
import vn.aptisstudy.exams.ExamService;
import vn.aptisstudy.exams.ObjectiveResult;
import vn.aptisstudy.exams.ObjectiveResultRepository;
import vn.aptisstudy.submissions.SpeakingSubmissionRepository;
import vn.aptisstudy.submissions.WritingSubmissionRepository;
import vn.aptisstudy.vocabulary.UserVocabularyRepository;

import java.time.Instant;
import java.util.*;

@RestController
@RequestMapping("/api/v1/me")
public class ProgressController {
    private final LessonRepository lessonRepository;
    private final LessonProgressRepository lessonProgressRepository;
    private final UserVocabularyRepository userVocabRepository;
    private final ObjectiveResultRepository objectiveResultRepository;
    private final ExamService examService;
    private final WritingSubmissionRepository writingRepository;
    private final SpeakingSubmissionRepository speakingRepository;
    private final AiFeedbackRepository aiFeedbackRepository;
    private final ObjectMapper objectMapper;

    public ProgressController(LessonRepository lessonRepository,
                              LessonProgressRepository lessonProgressRepository,
                              UserVocabularyRepository userVocabRepository,
                              ObjectiveResultRepository objectiveResultRepository,
                              ExamService examService,
                              WritingSubmissionRepository writingRepository,
                              SpeakingSubmissionRepository speakingRepository,
                              AiFeedbackRepository aiFeedbackRepository,
                              ObjectMapper objectMapper) {
        this.lessonRepository = lessonRepository;
        this.lessonProgressRepository = lessonProgressRepository;
        this.userVocabRepository = userVocabRepository;
        this.objectiveResultRepository = objectiveResultRepository;
        this.examService = examService;
        this.writingRepository = writingRepository;
        this.speakingRepository = speakingRepository;
        this.aiFeedbackRepository = aiFeedbackRepository;
        this.objectMapper = objectMapper;
    }

    public record SkillObjectiveStat(String skill, int correct, int total, int accuracyPercent) {}

    public record ProgressDashboardDto(
            long completedLessons,
            long totalPublishedLessons,
            long myVocabularyCount,
            long dueVocabularyCount,
            int totalObjectiveAttempts,
            int objectiveCorrectTotal,
            int objectiveQuestionsTotal,
            List<SkillObjectiveStat> objectiveBySkill,
            long writingSubmissionCount,
            long speakingSubmissionCount,
            long aiEstimatedFeedbackCount,
            String aiStatsNote,
            List<ExamDtos.AttemptHistoryItemDto> recentAttempts
    ) {}

    @GetMapping("/progress")
    public ResponseEntity<ProgressDashboardDto> getMyProgress(@AuthenticationPrincipal UserPrincipal principal) {
        Long userId = principal.getId();
        long completedLessons = lessonProgressRepository.countByUserIdAndCompletedTrue(userId);
        long totalLessons = lessonRepository.findByStatusOrderBySkillAscPartNumberAscIdAsc("PUBLISHED").size();
        long myVocab = userVocabRepository.countByUserId(userId);
        long dueVocab = userVocabRepository.countByUserIdAndNextReviewAtLessThanEqual(userId, Instant.now());

        List<ObjectiveResult> results = objectiveResultRepository.findByUserIdOrderByCreatedAtDesc(userId);
        int objCorrect = 0;
        int objTotal = 0;
        Map<String, int[]> bySkill = new LinkedHashMap<>();

        for (ObjectiveResult r : results) {
            objCorrect += r.getCorrectCount();
            objTotal += r.getTotalCount();
            if (r.getBreakdownJson() != null) {
                try {
                    Map<String, Map<String, Integer>> map = objectMapper.readValue(
                            r.getBreakdownJson(), new TypeReference<>() {});
                    for (Map.Entry<String, Map<String, Integer>> entry : map.entrySet()) {
                        int[] acc = bySkill.computeIfAbsent(entry.getKey(), k -> new int[2]);
                        acc[0] += entry.getValue().getOrDefault("correct", 0);
                        acc[1] += entry.getValue().getOrDefault("total", 0);
                    }
                } catch (Exception ignored) {}
            }
        }

        List<SkillObjectiveStat> skillStats = bySkill.entrySet().stream()
                .map(e -> new SkillObjectiveStat(
                        e.getKey(), e.getValue()[0], e.getValue()[1],
                        e.getValue()[1] > 0 ? Math.round((e.getValue()[0] * 100f) / e.getValue()[1]) : 0))
                .toList();

        long writingCount = writingRepository.findByUserIdOrderByCreatedAtDesc(userId).size();
        long speakingCount = speakingRepository.findByUserIdOrderByCreatedAtDesc(userId).size();
        long aiFeedbackCount = aiFeedbackRepository.countByUserId(userId);

        List<ExamDtos.AttemptHistoryItemDto> recent = examService.listMyAttempts(userId).stream().limit(8).toList();

        return ResponseEntity.ok(new ProgressDashboardDto(
                completedLessons,
                totalLessons,
                myVocab,
                dueVocab,
                results.size(),
                objCorrect,
                objTotal,
                skillStats,
                writingCount,
                speakingCount,
                aiFeedbackCount,
                "Thống kê AI (ước lượng) được tách riêng khỏi kết quả trắc nghiệm khách quan và không phải điểm Aptis chính thức.",
                recent
        ));
    }
}
