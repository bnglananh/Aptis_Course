package vn.aptisstudy.ai;

import java.time.Instant;

public final class AiDtos {
    private AiDtos() {}

    public record AiJobDto(
            Long id,
            String jobType,
            Long submissionId,
            String status,
            String provider,
            String modelName,
            int retryCount,
            String safeErrorMessage,
            Instant createdAt,
            Instant updatedAt
    ) {}

    public record AiFeedbackDto(
            Long id,
            Long jobId,
            String skill,
            Long submissionId,
            String rubricVersionCode,
            String provider,
            String modelName,
            String feedbackJson,
            boolean userReportedInaccurate,
            String userReportNote,
            Instant createdAt
    ) {}

    public record ReportFeedbackRequest(String note) {}

    public record AiQuotaStatusDto(
            boolean globalEnabled,
            String provider,
            String model,
            int writingUsedToday,
            int writingDailyLimit,
            int speakingUsedToday,
            int speakingDailyLimit
    ) {}
}
