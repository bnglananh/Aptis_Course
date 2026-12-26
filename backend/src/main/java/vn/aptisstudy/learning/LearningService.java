package vn.aptisstudy.learning;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.aptisstudy.common.ApiException;

import java.time.Instant;
import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
public class LearningService {
    private final LessonRepository lessonRepository;
    private final LessonProgressRepository progressRepository;
    private final StudyTemplateRepository templateRepository;

    public LearningService(LessonRepository lessonRepository,
                           LessonProgressRepository progressRepository,
                           StudyTemplateRepository templateRepository) {
        this.lessonRepository = lessonRepository;
        this.progressRepository = progressRepository;
        this.templateRepository = templateRepository;
    }

    @Transactional(readOnly = true)
    public List<LearningDtos.LessonSummaryDto> listPublishedLessons(Long userId, String skill, Integer part, String level, String topic) {
        Map<Long, LessonProgress> progressMap = progressRepository.findByUserId(userId).stream()
                .collect(Collectors.toMap(LessonProgress::getLessonId, Function.identity()));

        return lessonRepository.findByStatusOrderBySkillAscPartNumberAscIdAsc("PUBLISHED").stream()
                .filter(l -> skill == null || skill.isBlank() || l.getSkill().equalsIgnoreCase(skill))
                .filter(l -> part == null || part.equals(l.getPartNumber()))
                .filter(l -> level == null || level.isBlank() || l.getEstimatedLevel().equalsIgnoreCase(level))
                .filter(l -> topic == null || topic.isBlank() || l.getTopic().equalsIgnoreCase(topic))
                .map(l -> {
                    LessonProgress p = progressMap.get(l.getId());
                    return new LearningDtos.LessonSummaryDto(
                            l.getId(), l.getSkill(), l.getPartNumber(), l.getTopic(),
                            l.getTitle(), l.getEstimatedLevel(), l.getStatus(), l.getSummary(),
                            p != null && p.isCompleted(),
                            p != null ? p.getCompletedAt() : null
                    );
                })
                .toList();
    }

    @Transactional(readOnly = true)
    public LearningDtos.LessonDetailDto getLessonDetail(Long userId, Long lessonId, boolean isAdmin) {
        Lesson lesson = lessonRepository.findById(lessonId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy bài học."));
        if (!"PUBLISHED".equals(lesson.getStatus()) && !isAdmin) {
            throw ApiException.notFound("Bài học chưa được xuất bản.");
        }
        LessonProgress p = progressRepository.findByUserIdAndLessonId(userId, lessonId).orElse(null);
        List<LearningDtos.LessonSectionDto> sections = lesson.getSections().stream()
                .map(s -> new LearningDtos.LessonSectionDto(s.getId(), s.getSortOrder(), s.getHeading(), s.getContentVi(), s.getExampleEn()))
                .toList();
        return new LearningDtos.LessonDetailDto(
                lesson.getId(), lesson.getSkill(), lesson.getPartNumber(), lesson.getTopic(),
                lesson.getTitle(), lesson.getEstimatedLevel(), lesson.getStatus(),
                lesson.getSummary(), lesson.getStrategyNotes(), lesson.getCommonMistakes(),
                lesson.getRevision(), lesson.getSourceLicense(),
                p != null && p.isCompleted(),
                p != null ? p.getNotes() : null,
                sections
        );
    }

    @Transactional
    public LearningDtos.LessonDetailDto updateProgress(Long userId, Long lessonId, LearningDtos.UpdateProgressRequest req) {
        Lesson lesson = lessonRepository.findById(lessonId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy bài học."));
        if (!"PUBLISHED".equals(lesson.getStatus())) {
            throw ApiException.badRequest("LESSON_NOT_PUBLISHED", "Bài học chưa được xuất bản.");
        }
        LessonProgress progress = progressRepository.findByUserIdAndLessonId(userId, lessonId)
                .orElseGet(() -> {
                    LessonProgress np = new LessonProgress();
                    np.setUserId(userId);
                    np.setLessonId(lessonId);
                    return np;
                });
        progress.setCompleted(req.completed());
        progress.setCompletedAt(req.completed() ? Instant.now() : null);
        progress.setNotes(req.notes());
        progress.setUpdatedAt(Instant.now());
        progressRepository.save(progress);
        return getLessonDetail(userId, lessonId, false);
    }

    @Transactional(readOnly = true)
    public List<LearningDtos.TemplateDto> listPublishedTemplates(String skill, Integer part, String level) {
        return templateRepository.findByStatusOrderBySkillAscPartNumberAscIdAsc("PUBLISHED").stream()
                .filter(t -> skill == null || skill.isBlank() || t.getSkill().equalsIgnoreCase(skill))
                .filter(t -> part == null || part.equals(t.getPartNumber()))
                .filter(t -> level == null || level.isBlank() || t.getEstimatedLevel().equalsIgnoreCase(level))
                .map(t -> {
                    TemplateVersion v = t.getVersions().isEmpty() ? null : t.getVersions().get(0);
                    return new LearningDtos.TemplateDto(
                            t.getId(), t.getSkill(), t.getPartNumber(), t.getPurpose(),
                            t.getEstimatedLevel(), t.getTitle(),
                            v != null ? v.getVersionNumber() : 1,
                            v != null ? v.getStructureVi() : "",
                            v != null ? v.getFillInFramesEn() : "",
                            v != null ? v.getSampleEn() : "",
                            v != null ? v.getMistakesToAvoidVi() : "",
                            v != null ? v.getPersonalizationTipVi() : ""
                    );
                })
                .toList();
    }

    // Admin operations
    @Transactional(readOnly = true)
    public List<LearningDtos.LessonSummaryDto> listAllLessonsForAdmin() {
        return lessonRepository.findAllByOrderByUpdatedAtDesc().stream()
                .map(l -> new LearningDtos.LessonSummaryDto(
                        l.getId(), l.getSkill(), l.getPartNumber(), l.getTopic(),
                        l.getTitle(), l.getEstimatedLevel(), l.getStatus(), l.getSummary(),
                        false, null))
                .toList();
    }

    @Transactional
    public LearningDtos.LessonDetailDto saveLessonByAdmin(Long lessonId, LearningDtos.CreateLessonRequest req) {
        Lesson lesson = lessonId != null
                ? lessonRepository.findById(lessonId).orElseThrow(() -> ApiException.notFound("Không tìm thấy bài học."))
                : new Lesson();
        lesson.setSkill(req.skill().toUpperCase());
        lesson.setPartNumber(req.partNumber() != null ? req.partNumber() : 1);
        lesson.setTopic(req.topic());
        lesson.setTitle(req.title());
        lesson.setEstimatedLevel(req.estimatedLevel() != null ? req.estimatedLevel() : "B1");
        lesson.setStatus(req.status() != null ? req.status().toUpperCase() : "DRAFT");
        lesson.setSummary(req.summary());
        lesson.setStrategyNotes(req.strategyNotes());
        lesson.setCommonMistakes(req.commonMistakes());
        lesson.setSourceLicense(req.sourceLicense() != null ? req.sourceLicense() : "Self-authored content");
        if (lessonId != null) {
            lesson.setRevision(lesson.getRevision() + 1);
        }
        lesson.setUpdatedAt(Instant.now());
        if (req.sections() != null) {
            lesson.getSections().clear();
            int idx = 1;
            for (LearningDtos.LessonSectionDto s : req.sections()) {
                LessonSection entity = new LessonSection();
                entity.setLesson(lesson);
                entity.setSortOrder(s.sortOrder() != null ? s.sortOrder() : idx++);
                entity.setHeading(s.heading());
                entity.setContentVi(s.contentVi());
                entity.setExampleEn(s.exampleEn());
                lesson.getSections().add(entity);
            }
        }
        Lesson saved = lessonRepository.save(lesson);
        return getLessonDetail(0L, saved.getId(), true);
    }

    @Transactional
    public LearningDtos.LessonSummaryDto updateLessonStatus(Long lessonId, String status) {
        Lesson lesson = lessonRepository.findById(lessonId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy bài học."));
        String normalized = status.toUpperCase();
        if (!List.of("DRAFT", "REVIEW", "PUBLISHED", "ARCHIVED").contains(normalized)) {
            throw ApiException.badRequest("INVALID_STATUS", "Trạng thái không hợp lệ.");
        }
        lesson.setStatus(normalized);
        lesson.setUpdatedAt(Instant.now());
        lessonRepository.save(lesson);
        return new LearningDtos.LessonSummaryDto(
                lesson.getId(), lesson.getSkill(), lesson.getPartNumber(), lesson.getTopic(),
                lesson.getTitle(), lesson.getEstimatedLevel(), lesson.getStatus(), lesson.getSummary(),
                false, null);
    }
}
