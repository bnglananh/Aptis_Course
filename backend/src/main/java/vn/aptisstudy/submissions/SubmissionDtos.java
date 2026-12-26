package vn.aptisstudy.submissions;

import jakarta.validation.constraints.NotNull;
import java.time.Instant;

public final class SubmissionDtos {
    private SubmissionDtos() {}

    public record SaveWritingRequest(
            @NotNull Long questionId,
            Long attemptId,
            String content,
            boolean submit
    ) {}

    public record WritingSubmissionDto(
            Long id,
            Long questionId,
            Long attemptId,
            Integer partNumber,
            String taskPrompt,
            Integer wordLimitMin,
            Integer wordLimitMax,
            String content,
            int wordCount,
            String status,
            Instant submittedAt,
            Instant updatedAt
    ) {}

    public record SpeakingSubmissionDto(
            Long id,
            Long questionId,
            Long attemptId,
            Integer partNumber,
            String mode,
            String taskPrompt,
            Long audioAssetId,
            String originalTranscript,
            String editedTranscript,
            int transcriptVersion,
            String sttConfidenceNote,
            Integer durationSeconds,
            String status,
            Instant updatedAt
    ) {}

    public record UpdateTranscriptRequest(String editedTranscript) {}

    public record GradeRequest(String idempotencyKey) {}

    public record TaskSummaryDto(
            Long questionId,
            String skill,
            Integer partNumber,
            String prompt,
            String estimatedLevel,
            String topic,
            Integer wordLimitMin,
            Integer wordLimitMax,
            Integer prepSeconds,
            Integer speakSeconds,
            String payloadJson
    ) {}
}
