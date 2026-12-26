package vn.aptisstudy.exams;

import java.time.Instant;
import java.util.List;
import java.util.Map;

public final class ExamDtos {
    private ExamDtos() {}

    public record ExamSummaryDto(
            Long id,
            String code,
            String title,
            String description,
            String skill,
            String examKind,
            String estimatedLevel,
            Integer durationMinutes,
            boolean verifiedFormat,
            String formatLabel,
            String status,
            int questionCount
    ) {}

    public record StartAttemptRequest(
            String mode,
            String idempotencyKey
    ) {}

    public record SaveAnswerRequest(
            String answerPayloadJson,
            Boolean flagged,
            Integer playCount
    ) {}

    public record OptionDto(String optionKey, String optionText, Integer sortOrder) {}

    public record GroupPublicDto(
            Long id,
            String title,
            String passageText,
            Long audioAssetId,
            Integer maxPlaysExam,
            String audioTranscript // NULL before submission in EXAM mode!
    ) {}

    public record QuestionPublicDto(
            Long questionId,
            Integer sectionPartNumber,
            String sectionTitle,
            String skill,
            String questionType,
            String prompt,
            String payloadJson,
            Integer wordLimitMin,
            Integer wordLimitMax,
            Integer prepSeconds,
            Integer speakSeconds,
            GroupPublicDto group,
            List<OptionDto> options
    ) {}

    public record SavedAnswerDto(
            Long questionId,
            String answerPayloadJson,
            boolean flagged,
            int playCount,
            Instant savedAt
    ) {}

    public record ListeningPlayDto(
            int playCount,
            int remainingPlays,
            Long audioAssetId,
            String speechText
    ) {}

    public record AttemptDetailDto(
            Long id,
            Long examId,
            String examTitle,
            String examSkill,
            String formatLabel,
            String mode,
            String status,
            Instant startedAt,
            Instant serverDeadline,
            Instant serverNow,
            Instant submittedAt,
            boolean allowBackNavigation,
            List<QuestionPublicDto> questions,
            List<SavedAnswerDto> savedAnswers
    ) {}

    public record QuestionResultDto(
            Long questionId,
            String skill,
            String questionType,
            String prompt,
            String userAnswerJson,
            String correctPayloadJson,
            Boolean isCorrect,
            String explanationVi,
            String distractorNotesVi,
            String audioTranscript
    ) {}

    public record AttemptResultDto(
            Long attemptId,
            Long examId,
            String examTitle,
            String examSkill,
            String mode,
            String status,
            Instant submittedAt,
            int correctCount,
            int totalObjectiveCount,
            String disclaimer,
            Map<String, Map<String, Integer>> skillBreakdown,
            List<QuestionResultDto> items
    ) {}

    public record AttemptHistoryItemDto(
            Long attemptId,
            Long examId,
            String examTitle,
            String skill,
            String mode,
            String status,
            Instant startedAt,
            Instant submittedAt,
            Integer correctCount,
            Integer totalObjectiveCount
    ) {}

    // Snapshot internal models (stored in DB, never leaked raw to client before submit)
    public record SnapshotQuestion(
            Long questionId,
            Integer sectionPartNumber,
            String sectionTitle,
            String skill,
            String questionType,
            String prompt,
            String payloadJson,
            Integer wordLimitMin,
            Integer wordLimitMax,
            Integer prepSeconds,
            Integer speakSeconds,
            Long groupId,
            String groupTitle,
            String passageText,
            Long audioAssetId,
            Integer maxPlaysExam,
            String audioTranscript,
            List<OptionDto> options,
            String correctPayloadJson,
            boolean caseSensitive,
            String explanationVi,
            String distractorNotesVi
    ) {}

    public record ExamSnapshot(
            Long examId,
            String examCode,
            String examTitle,
            String examSkill,
            String formatLabel,
            Integer durationMinutes,
            boolean allowBackNavigation,
            List<SnapshotQuestion> questions
    ) {}
}
