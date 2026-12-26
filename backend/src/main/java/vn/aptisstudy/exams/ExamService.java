package vn.aptisstudy.exams;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.aptisstudy.common.ApiException;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.*;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
public class ExamService {
    private static final String RESULT_DISCLAIMER =
            "Kết quả khách quan chỉ phản ánh số câu đúng/tổng số câu trong bài luyện tập này, không phải điểm thi chính thức hay chứng nhận CEFR của British Council.";

    private final ExamRepository examRepository;
    private final AnswerKeyRepository answerKeyRepository;
    private final ExplanationRepository explanationRepository;
    private final AttemptRepository attemptRepository;
    private final AttemptAnswerRepository attemptAnswerRepository;
    private final ObjectiveResultRepository objectiveResultRepository;
    private final ObjectiveGrader objectiveGrader;
    private final ObjectMapper objectMapper;

    public ExamService(ExamRepository examRepository,
                       AnswerKeyRepository answerKeyRepository,
                       ExplanationRepository explanationRepository,
                       AttemptRepository attemptRepository,
                       AttemptAnswerRepository attemptAnswerRepository,
                       ObjectiveResultRepository objectiveResultRepository,
                       ObjectiveGrader objectiveGrader,
                       ObjectMapper objectMapper) {
        this.examRepository = examRepository;
        this.answerKeyRepository = answerKeyRepository;
        this.explanationRepository = explanationRepository;
        this.attemptRepository = attemptRepository;
        this.attemptAnswerRepository = attemptAnswerRepository;
        this.objectiveResultRepository = objectiveResultRepository;
        this.objectiveGrader = objectiveGrader;
        this.objectMapper = objectMapper;
    }

    @Transactional(readOnly = true)
    public List<ExamDtos.ExamSummaryDto> listPublishedExams(String skill, String level) {
        return examRepository.findByStatusOrderBySkillAscIdAsc("PUBLISHED").stream()
                .filter(e -> skill == null || skill.isBlank() || e.getSkill().equalsIgnoreCase(skill))
                .filter(e -> level == null || level.isBlank() || e.getEstimatedLevel().equalsIgnoreCase(level))
                .map(this::toSummary)
                .toList();
    }

    @Transactional(readOnly = true)
    public ExamDtos.ExamSummaryDto getExamSummary(Long examId) {
        Exam exam = examRepository.findById(examId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy đề luyện tập."));
        if (!"PUBLISHED".equals(exam.getStatus())) {
            throw ApiException.notFound("Đề chưa được xuất bản.");
        }
        return toSummary(exam);
    }

    @Transactional
    public ExamDtos.AttemptDetailDto startAttempt(Long userId, Long examId, ExamDtos.StartAttemptRequest req) {
        if (req != null && req.idempotencyKey() != null && !req.idempotencyKey().isBlank()) {
            Optional<Attempt> existing = attemptRepository.findByIdempotencyKeyAndUserId(req.idempotencyKey().trim(), userId);
            if (existing.isPresent()) {
                return toAttemptDetail(existing.get());
            }
        }

        Exam exam = examRepository.findById(examId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy đề luyện tập."));
        if (!"PUBLISHED".equals(exam.getStatus())) {
            throw ApiException.badRequest("EXAM_NOT_PUBLISHED", "Đề chưa được xuất bản.");
        }
        ExamVersion latestVersion = exam.getVersions().stream()
                .filter(ExamVersion::isPublished)
                .findFirst()
                .orElseThrow(() -> ApiException.badRequest("NO_EXAM_VERSION", "Đề chưa có phiên bản hợp lệ."));

        String mode = (req != null && "EXAM".equalsIgnoreCase(req.mode())) ? "EXAM" : "STUDY";
        ExamDtos.ExamSnapshot snapshot = buildSnapshot(exam, latestVersion);
        String snapshotJson = writeJson(snapshot);

        Instant now = Instant.now();
        Attempt attempt = new Attempt();
        attempt.setUserId(userId);
        attempt.setExamId(exam.getId());
        attempt.setExamVersionId(latestVersion.getId());
        attempt.setMode(mode);
        attempt.setStatus("IN_PROGRESS");
        attempt.setStartedAt(now);
        if ("EXAM".equals(mode)) {
            attempt.setServerDeadline(now.plus(exam.getDurationMinutes(), ChronoUnit.MINUTES));
        }
        attempt.setExamSnapshotJson(snapshotJson);
        if (req != null && req.idempotencyKey() != null && !req.idempotencyKey().isBlank()) {
            attempt.setIdempotencyKey(req.idempotencyKey().trim());
        }
        attempt.setUpdatedAt(now);
        Attempt saved = attemptRepository.save(attempt);
        return toAttemptDetail(saved);
    }

    @Transactional
    public ExamDtos.AttemptDetailDto getAttempt(Long userId, Long attemptId) {
        Attempt attempt = getOwnedAttempt(userId, attemptId);
        // Auto-submit if server deadline passed in EXAM mode
        if ("IN_PROGRESS".equals(attempt.getStatus())
                && attempt.getServerDeadline() != null
                && Instant.now().isAfter(attempt.getServerDeadline())) {
            finalizeAttempt(attempt);
        }
        return toAttemptDetail(attempt);
    }

    @Transactional
    public ExamDtos.SavedAnswerDto saveAnswer(Long userId, Long attemptId, Long questionId, ExamDtos.SaveAnswerRequest req) {
        Attempt attempt = getOwnedAttempt(userId, attemptId);
        if (!"IN_PROGRESS".equals(attempt.getStatus())) {
            throw ApiException.conflict("ATTEMPT_CLOSED", "Bài làm đã được nộp, không thể chỉnh sửa câu trả lời.");
        }
        if (attempt.getServerDeadline() != null && Instant.now().isAfter(attempt.getServerDeadline())) {
            finalizeAttempt(attempt);
            throw ApiException.conflict("DEADLINE_EXCEEDED", "Đã hết thời gian làm bài. Hệ thống đã chốt các câu trả lời đã lưu hợp lệ trước đó.");
        }

        ExamDtos.ExamSnapshot snapshot = readSnapshot(attempt.getExamSnapshotJson());
        ExamDtos.SnapshotQuestion snapQ = snapshot.questions().stream()
                .filter(q -> q.questionId().equals(questionId))
                .findFirst()
                .orElseThrow(() -> ApiException.badRequest("INVALID_QUESTION", "Câu hỏi không thuộc phiên bản đề của lần làm bài này."));

        AttemptAnswer answer = attemptAnswerRepository.findByAttemptIdAndQuestionId(attemptId, questionId)
                .orElseGet(() -> {
                    AttemptAnswer a = new AttemptAnswer();
                    a.setAttempt(attempt);
                    a.setQuestionId(questionId);
                    return a;
                });

        if (req.answerPayloadJson() != null) {
            answer.setAnswerPayloadJson(req.answerPayloadJson());
        }
        if (req.flagged() != null) {
            answer.setFlagged(req.flagged());
        }
        if (req.playCount() != null) {
            if ("EXAM".equals(attempt.getMode()) && snapQ.maxPlaysExam() != null && req.playCount() > snapQ.maxPlaysExam()) {
                throw ApiException.badRequest("MAX_PLAYS_EXCEEDED", "Đã vượt quá số lượt nghe cho phép ở chế độ thi thử.");
            }
            answer.setPlayCount(Math.max(answer.getPlayCount(), req.playCount()));
        }
        answer.setSavedAt(Instant.now());
        AttemptAnswer saved = attemptAnswerRepository.save(answer);
        return new ExamDtos.SavedAnswerDto(saved.getQuestionId(), saved.getAnswerPayloadJson(), saved.isFlagged(), saved.getPlayCount(), saved.getSavedAt());
    }

    @Transactional
    public ExamDtos.ListeningPlayDto playListeningAudio(Long userId, Long attemptId, Long questionId) {
        Attempt attempt = getOwnedAttempt(userId, attemptId);
        if (!"IN_PROGRESS".equals(attempt.getStatus())) {
            throw ApiException.conflict("ATTEMPT_CLOSED", "Bài làm đã được nộp.");
        }
        if (attempt.getServerDeadline() != null && Instant.now().isAfter(attempt.getServerDeadline())) {
            finalizeAttempt(attempt);
            throw ApiException.conflict("DEADLINE_EXCEEDED", "Đã hết thời gian làm bài.");
        }

        ExamDtos.ExamSnapshot snapshot = readSnapshot(attempt.getExamSnapshotJson());
        ExamDtos.SnapshotQuestion snapQ = snapshot.questions().stream()
                .filter(q -> q.questionId().equals(questionId))
                .findFirst()
                .orElseThrow(() -> ApiException.badRequest("INVALID_QUESTION", "Câu hỏi không thuộc lần làm bài này."));

        AttemptAnswer answer = attemptAnswerRepository.findByAttemptIdAndQuestionId(attemptId, questionId)
                .orElseGet(() -> {
                    AttemptAnswer a = new AttemptAnswer();
                    a.setAttempt(attempt);
                    a.setQuestionId(questionId);
                    return a;
                });

        int maxPlays = snapQ.maxPlaysExam() != null ? snapQ.maxPlaysExam() : 2;
        int nextCount = answer.getPlayCount() + 1;
        if ("EXAM".equals(attempt.getMode()) && nextCount > maxPlays) {
            throw ApiException.badRequest("MAX_PLAYS_EXCEEDED", "Đã hết số lượt nghe cho phép ở chế độ thi thử.");
        }

        answer.setPlayCount(nextCount);
        answer.setSavedAt(Instant.now());
        attemptAnswerRepository.save(answer);

        int remaining = "EXAM".equals(attempt.getMode()) ? Math.max(0, maxPlays - nextCount) : 99;
        String speechText = extractSpeechSegment(snapQ, snapshot.questions());
        return new ExamDtos.ListeningPlayDto(nextCount, remaining, snapQ.audioAssetId(), speechText);
    }

    private String extractSpeechSegment(ExamDtos.SnapshotQuestion target, List<ExamDtos.SnapshotQuestion> allQuestions) {
        String full = target.audioTranscript();
        if (full == null || full.isBlank()) {
            return "";
        }
        // Match per-question line in multi-item Listening groups (Q1..Q10, Bộ 1/2, Hội thoại 1/2, Bài 1..4)
        String[] lines = full.split("\\r?\\n");
        if (lines.length <= 1) {
            return full;
        }
        String prompt = target.prompt() != null ? target.prompt() : "";
        // Check explicit prefix markers in prompt
        if (prompt.contains("[Bài 1")) return findLine(lines, "Bài 1", full);
        if (prompt.contains("[Bài 2")) return findLine(lines, "Bài 2", full);
        if (prompt.contains("[Bài 3")) return findLine(lines, "Bài 3", full);
        if (prompt.contains("[Bài 4")) return findLine(lines, "Bài 4", full);
        if (prompt.contains("[Weekend Plans]")) return findLine(lines, "Hội thoại 1", full);
        if (prompt.contains("[Studying]")) return findLine(lines, "Hội thoại 2", full);
        if (prompt.contains("[Part 2 - Hobbies]")) return findLine(lines, "Bộ 1", full);
        if (prompt.contains("[Part 2 - Shopping")) return findLine(lines, "Bộ 2", full);

        // For Part 1 (Q1..Q10) within the same group, match by 1-based index inside that group
        List<ExamDtos.SnapshotQuestion> sameGroup = allQuestions.stream()
                .filter(q -> Objects.equals(q.groupId(), target.groupId()))
                .toList();
        int idxInGroup = sameGroup.indexOf(target) + 1;
        if (idxInGroup > 0) {
            String qPrefix = "Q" + idxInGroup + ":";
            for (String line : lines) {
                if (line.trim().startsWith(qPrefix)) {
                    return line.trim().substring(qPrefix.length()).trim();
                }
            }
        }
        return full;
    }

    private String findLine(String[] lines, String prefix, String fallback) {
        for (String line : lines) {
            if (line.trim().startsWith(prefix)) {
                int colon = line.indexOf(':');
                return colon >= 0 ? line.substring(colon + 1).trim() : line.trim();
            }
        }
        return fallback;
    }

    @Transactional
    public ExamDtos.AttemptResultDto submitAttempt(Long userId, Long attemptId) {
        Attempt attempt = getOwnedAttempt(userId, attemptId);
        if ("IN_PROGRESS".equals(attempt.getStatus())) {
            finalizeAttempt(attempt);
        }
        return getAttemptResult(userId, attemptId);
    }

    @Transactional(readOnly = true)
    public ExamDtos.AttemptResultDto getAttemptResult(Long userId, Long attemptId) {
        Attempt attempt = getOwnedAttempt(userId, attemptId);
        if (!"SUBMITTED".equals(attempt.getStatus())) {
            throw ApiException.forbidden("Chưa thể xem đáp án trước khi nộp bài.");
        }

        ExamDtos.ExamSnapshot snapshot = readSnapshot(attempt.getExamSnapshotJson());
        Map<Long, AttemptAnswer> answerMap = attempt.getAnswers().stream()
                .collect(Collectors.toMap(AttemptAnswer::getQuestionId, Function.identity(), (a, b) -> b));
        ObjectiveResult objResult = objectiveResultRepository.findByAttemptIdAndUserId(attemptId, userId).orElse(null);

        Map<String, Map<String, Integer>> breakdown = new LinkedHashMap<>();
        List<ExamDtos.QuestionResultDto> items = new ArrayList<>();

        for (ExamDtos.SnapshotQuestion q : snapshot.questions()) {
            AttemptAnswer ans = answerMap.get(q.questionId());
            boolean isObj = objectiveGrader.isObjectiveType(q.questionType());
            Boolean correct = isObj ? (ans != null && Boolean.TRUE.equals(ans.getIsCorrect())) : null;

            if (isObj) {
                Map<String, Integer> stat = breakdown.computeIfAbsent(q.skill(), k -> {
                    Map<String, Integer> m = new HashMap<>();
                    m.put("correct", 0);
                    m.put("total", 0);
                    return m;
                });
                stat.put("total", stat.get("total") + 1);
                if (Boolean.TRUE.equals(correct)) {
                    stat.put("correct", stat.get("correct") + 1);
                }
            }

            items.add(new ExamDtos.QuestionResultDto(
                    q.questionId(),
                    q.skill(),
                    q.questionType(),
                    q.prompt(),
                    ans != null ? ans.getAnswerPayloadJson() : null,
                    isObj ? q.correctPayloadJson() : null,
                    correct,
                    q.explanationVi(),
                    q.distractorNotesVi(),
                    q.audioTranscript()
            ));
        }

        int correctCount = objResult != null ? objResult.getCorrectCount() : 0;
        int totalCount = objResult != null ? objResult.getTotalCount() : 0;

        return new ExamDtos.AttemptResultDto(
                attempt.getId(),
                attempt.getExamId(),
                snapshot.examTitle(),
                snapshot.examSkill(),
                attempt.getMode(),
                attempt.getStatus(),
                attempt.getSubmittedAt(),
                correctCount,
                totalCount,
                RESULT_DISCLAIMER,
                breakdown,
                items
        );
    }

    @Transactional(readOnly = true)
    public List<ExamDtos.AttemptHistoryItemDto> listMyAttempts(Long userId) {
        Map<Long, ObjectiveResult> resMap = objectiveResultRepository.findByUserIdOrderByCreatedAtDesc(userId).stream()
                .collect(Collectors.toMap(ObjectiveResult::getAttemptId, Function.identity(), (a, b) -> a));

        return attemptRepository.findByUserIdOrderByStartedAtDesc(userId).stream()
                .map(a -> {
                    ExamDtos.ExamSnapshot snap = readSnapshot(a.getExamSnapshotJson());
                    ObjectiveResult r = resMap.get(a.getId());
                    return new ExamDtos.AttemptHistoryItemDto(
                            a.getId(), a.getExamId(), snap.examTitle(), snap.examSkill(),
                            a.getMode(), a.getStatus(), a.getStartedAt(), a.getSubmittedAt(),
                            r != null ? r.getCorrectCount() : null,
                            r != null ? r.getTotalCount() : null
                    );
                })
                .toList();
    }

    private void finalizeAttempt(Attempt attempt) {
        ExamDtos.ExamSnapshot snapshot = readSnapshot(attempt.getExamSnapshotJson());
        Map<Long, AttemptAnswer> answerMap = attempt.getAnswers().stream()
                .collect(Collectors.toMap(AttemptAnswer::getQuestionId, Function.identity(), (a, b) -> b));

        int correctCount = 0;
        int totalObjective = 0;
        Map<String, Map<String, Integer>> breakdown = new LinkedHashMap<>();

        for (ExamDtos.SnapshotQuestion q : snapshot.questions()) {
            if (!objectiveGrader.isObjectiveType(q.questionType())) {
                continue;
            }
            totalObjective++;
            AttemptAnswer ans = answerMap.get(q.questionId());
            boolean correct = ans != null && objectiveGrader.grade(
                    q.questionType(), ans.getAnswerPayloadJson(), q.correctPayloadJson(), q.caseSensitive());
            if (ans != null) {
                ans.setIsCorrect(correct);
                attemptAnswerRepository.save(ans);
            }
            if (correct) {
                correctCount++;
            }
            Map<String, Integer> stat = breakdown.computeIfAbsent(q.skill(), k -> {
                Map<String, Integer> m = new HashMap<>();
                m.put("correct", 0);
                m.put("total", 0);
                return m;
            });
            stat.put("total", stat.get("total") + 1);
            if (correct) stat.put("correct", stat.get("correct") + 1);
        }

        Instant now = Instant.now();
        attempt.setStatus("SUBMITTED");
        attempt.setSubmittedAt(now);
        attempt.setUpdatedAt(now);
        attemptRepository.save(attempt);

        if (objectiveResultRepository.findByAttemptIdAndUserId(attempt.getId(), attempt.getUserId()).isEmpty()) {
            ObjectiveResult result = new ObjectiveResult();
            result.setAttemptId(attempt.getId());
            result.setUserId(attempt.getUserId());
            result.setCorrectCount(correctCount);
            result.setTotalCount(totalObjective);
            result.setBreakdownJson(writeJson(breakdown));
            objectiveResultRepository.save(result);
        }
    }

    private Attempt getOwnedAttempt(Long userId, Long attemptId) {
        return attemptRepository.findByIdAndUserId(attemptId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài làm hoặc bạn không có quyền truy cập."));
    }

    private ExamDtos.ExamSnapshot buildSnapshot(Exam exam, ExamVersion version) {
        List<ExamDtos.SnapshotQuestion> questions = new ArrayList<>();
        boolean allowBack = true;

        for (ExamSection sec : version.getSections()) {
            if (!sec.isAllowBackNavigation()) {
                allowBack = false;
            }
            for (ExamSectionQuestion esq : sec.getSectionQuestions()) {
                Question q = esq.getQuestion();
                QuestionGroup g = q.getGroup();
                AnswerKey key = answerKeyRepository.findByQuestionId(q.getId()).orElse(null);
                Explanation exp = explanationRepository.findByQuestionId(q.getId()).orElse(null);
                List<ExamDtos.OptionDto> opts = q.getOptions().stream()
                        .map(o -> new ExamDtos.OptionDto(o.getOptionKey(), o.getOptionText(), o.getSortOrder()))
                        .toList();

                questions.add(new ExamDtos.SnapshotQuestion(
                        q.getId(),
                        sec.getPartNumber(),
                        sec.getTitle(),
                        q.getSkill(),
                        q.getQuestionType(),
                        q.getPrompt(),
                        q.getPayloadJson(),
                        q.getWordLimitMin(),
                        q.getWordLimitMax(),
                        q.getPrepSeconds(),
                        q.getSpeakSeconds(),
                        g != null ? g.getId() : null,
                        g != null ? g.getTitle() : null,
                        g != null ? g.getPassageText() : null,
                        g != null ? g.getAudioAssetId() : null,
                        g != null ? g.getMaxPlaysExam() : 2,
                        g != null ? g.getAudioTranscript() : null,
                        opts,
                        key != null ? key.getCorrectPayloadJson() : null,
                        key != null && key.isCaseSensitive(),
                        exp != null ? exp.getExplanationVi() : null,
                        exp != null ? exp.getDistractorNotesVi() : null
                ));
            }
        }

        return new ExamDtos.ExamSnapshot(
                exam.getId(), exam.getCode(), exam.getTitle(), exam.getSkill(),
                exam.getFormatLabel(), exam.getDurationMinutes(), allowBack, questions
        );
    }

    private ExamDtos.AttemptDetailDto toAttemptDetail(Attempt attempt) {
        ExamDtos.ExamSnapshot snapshot = readSnapshot(attempt.getExamSnapshotJson());
        boolean submitted = "SUBMITTED".equals(attempt.getStatus());

        List<ExamDtos.QuestionPublicDto> publicQuestions = snapshot.questions().stream()
                .map(q -> {
                    ExamDtos.GroupPublicDto groupDto = null;
                    if (q.groupId() != null) {
                        // NEVER expose transcript before submit in EXAM mode; in STUDY mode only after submit too
                        String transcript = submitted ? q.audioTranscript() : null;
                        groupDto = new ExamDtos.GroupPublicDto(
                                q.groupId(), q.groupTitle(), q.passageText(),
                                q.audioAssetId(), q.maxPlaysExam(), transcript
                        );
                    }
                    return new ExamDtos.QuestionPublicDto(
                            q.questionId(), q.sectionPartNumber(), q.sectionTitle(),
                            q.skill(), q.questionType(), q.prompt(), q.payloadJson(),
                            q.wordLimitMin(), q.wordLimitMax(), q.prepSeconds(), q.speakSeconds(),
                            groupDto, q.options()
                    );
                })
                .toList();

        List<ExamDtos.SavedAnswerDto> savedAnswers = attempt.getAnswers().stream()
                .map(a -> new ExamDtos.SavedAnswerDto(a.getQuestionId(), a.getAnswerPayloadJson(), a.isFlagged(), a.getPlayCount(), a.getSavedAt()))
                .toList();

        return new ExamDtos.AttemptDetailDto(
                attempt.getId(),
                attempt.getExamId(),
                snapshot.examTitle(),
                snapshot.examSkill(),
                snapshot.formatLabel(),
                attempt.getMode(),
                attempt.getStatus(),
                attempt.getStartedAt(),
                attempt.getServerDeadline(),
                Instant.now(),
                attempt.getSubmittedAt(),
                snapshot.allowBackNavigation(),
                publicQuestions,
                savedAnswers
        );
    }

    private ExamDtos.ExamSummaryDto toSummary(Exam exam) {
        int qCount = exam.getVersions().stream()
                .filter(ExamVersion::isPublished)
                .findFirst()
                .map(v -> v.getSections().stream().mapToInt(s -> s.getSectionQuestions().size()).sum())
                .orElse(0);
        return new ExamDtos.ExamSummaryDto(
                exam.getId(), exam.getCode(), exam.getTitle(), exam.getDescription(),
                exam.getSkill(), exam.getExamKind(), exam.getEstimatedLevel(),
                exam.getDurationMinutes(), exam.isVerifiedFormat(), exam.getFormatLabel(),
                exam.getStatus(), qCount
        );
    }

    private String writeJson(Object obj) {
        try {
            return objectMapper.writeValueAsString(obj);
        } catch (Exception e) {
            throw new IllegalStateException("Failed to serialize JSON", e);
        }
    }

    private ExamDtos.ExamSnapshot readSnapshot(String json) {
        try {
            return objectMapper.readValue(json, ExamDtos.ExamSnapshot.class);
        } catch (Exception e) {
            throw new IllegalStateException("Failed to deserialize exam snapshot", e);
        }
    }
}
