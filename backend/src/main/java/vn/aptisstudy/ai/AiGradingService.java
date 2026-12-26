package vn.aptisstudy.ai;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.aptisstudy.auth.User;
import vn.aptisstudy.auth.UserRepository;
import vn.aptisstudy.common.ApiException;
import vn.aptisstudy.config.AppProperties;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class AiGradingService {
    private final AppProperties properties;
    private final UserRepository userRepository;
    private final RubricVersionRepository rubricRepository;
    private final AiJobRepository jobRepository;
    private final AiFeedbackRepository feedbackRepository;
    private final AiUsageRepository usageRepository;
    private final AiProviderClient aiClient;

    public AiGradingService(AppProperties properties,
                            UserRepository userRepository,
                            RubricVersionRepository rubricRepository,
                            AiJobRepository jobRepository,
                            AiFeedbackRepository feedbackRepository,
                            AiUsageRepository usageRepository,
                            AiProviderClient aiClient) {
        this.properties = properties;
        this.userRepository = userRepository;
        this.rubricRepository = rubricRepository;
        this.jobRepository = jobRepository;
        this.feedbackRepository = feedbackRepository;
        this.usageRepository = usageRepository;
        this.aiClient = aiClient;
    }

    @Transactional(readOnly = true)
    public AiDtos.AiQuotaStatusDto getQuotaStatus(Long userId) {
        Instant since = Instant.now().minus(24, ChronoUnit.HOURS);
        long writingUsed = usageRepository.countByUserIdAndUsageTypeAndSuccessTrueAndCreatedAtAfter(userId, "WRITING_GRADE", since);
        long speakingUsed = usageRepository.countByUserIdAndUsageTypeAndSuccessTrueAndCreatedAtAfter(userId, "SPEAKING_GRADE", since);
        return new AiDtos.AiQuotaStatusDto(
                properties.getAi().isGlobalEnabled(),
                properties.getAi().getProvider(),
                properties.getAi().getModel(),
                (int) writingUsed,
                properties.getAi().getDailyWritingQuota(),
                (int) speakingUsed,
                properties.getAi().getDailySpeakingQuota()
        );
    }

    @Transactional
    public AiDtos.AiJobDto enqueueAndProcessGrading(Long userId,
                                                    String skill,
                                                    Long submissionId,
                                                    String taskPrompt,
                                                    String studentAnswer,
                                                    String idempotencyKey) {
        if (!properties.getAi().isGlobalEnabled()) {
            throw ApiException.conflict("AI_DISABLED", "Tính năng chấm AI đang tạm tắt để bảo vệ ngân sách. Các chức năng học và chấm khách quan vẫn hoạt động bình thường.");
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy người dùng."));
        if (!user.isAiConsentAccepted()) {
            throw ApiException.forbidden("Bạn cần xác nhận đồng ý gửi bài cho dịch vụ AI (mục Quyền riêng tư AI) trước khi chấm. Nếu từ chối, bạn vẫn có thể học và chấm các dạng khách quan.");
        }

        String key = (idempotencyKey != null && !idempotencyKey.isBlank())
                ? idempotencyKey.trim()
                : skill + "-" + submissionId + "-" + UUID.randomUUID();

        Optional<AiJob> existing = jobRepository.findByIdempotencyKeyAndUserId(key, userId);
        if (existing.isPresent()) {
            return toJobDto(existing.get());
        }

        String usageType = "SPEAKING".equalsIgnoreCase(skill) ? "SPEAKING_GRADE" : "WRITING_GRADE";
        int dailyLimit = "SPEAKING".equalsIgnoreCase(skill)
                ? properties.getAi().getDailySpeakingQuota()
                : properties.getAi().getDailyWritingQuota();
        Instant since = Instant.now().minus(24, ChronoUnit.HOURS);
        long usedToday = usageRepository.countByUserIdAndUsageTypeAndSuccessTrueAndCreatedAtAfter(userId, usageType, since);
        if (usedToday >= dailyLimit) {
            throw ApiException.tooManyRequests("Bạn đã dùng hết hạn mức chấm AI hôm nay (" + dailyLimit + " lượt/ngày cho kỹ năng này).");
        }

        RubricVersion rubric = rubricRepository.findFirstBySkillAndActiveTrueOrderByIdDesc(skill.toUpperCase())
                .orElseThrow(() -> ApiException.badRequest("NO_RUBRIC", "Chưa cấu hình rubric cho kỹ năng " + skill));

        AiJob job = new AiJob();
        job.setUserId(userId);
        job.setJobType(usageType);
        job.setSubmissionId(submissionId);
        job.setRubricVersionId(rubric.getId());
        job.setIdempotencyKey(key);
        job.setStatus("PROCESSING");
        job.setProvider(properties.getAi().getProvider());
        job.setModelName(properties.getAi().getModel());
        job.setUpdatedAt(Instant.now());
        job = jobRepository.save(job);

        int maxRetries = Math.max(0, properties.getAi().getMaxRetries());
        Exception lastError = null;
        for (int attempt = 0; attempt <= maxRetries; attempt++) {
            try {
                AiProviderClient.AiCallResult result = aiClient.evaluateSubmission(
                        skill.toUpperCase(), taskPrompt, rubric.getCode(), rubric.getCriteriaJson(), studentAnswer);

                AiFeedback feedback = new AiFeedback();
                feedback.setJobId(job.getId());
                feedback.setUserId(userId);
                feedback.setSkill(skill.toUpperCase());
                feedback.setSubmissionId(submissionId);
                feedback.setRubricVersionCode(rubric.getCode());
                feedback.setProvider(job.getProvider());
                feedback.setModelName(job.getModelName());
                feedback.setFeedbackJson(result.validatedFeedbackJson());
                feedbackRepository.save(feedback);

                AiUsage usage = new AiUsage();
                usage.setUserId(userId);
                usage.setUsageType(usageType);
                usage.setProvider(job.getProvider());
                usage.setModelName(job.getModelName());
                usage.setInputTokens(result.inputTokens());
                usage.setOutputTokens(result.outputTokens());
                usage.setSuccess(true);
                usageRepository.save(usage);

                job.setStatus("SUCCEEDED");
                job.setRetryCount(attempt);
                job.setSafeErrorMessage(null);
                job.setUpdatedAt(Instant.now());
                jobRepository.save(job);
                return toJobDto(job);
            } catch (Exception ex) {
                lastError = ex;
                job.setRetryCount(attempt + 1);
            }
        }

        AiUsage failedUsage = new AiUsage();
        failedUsage.setUserId(userId);
        failedUsage.setUsageType(usageType);
        failedUsage.setProvider(job.getProvider());
        failedUsage.setModelName(job.getModelName());
        failedUsage.setSuccess(false);
        usageRepository.save(failedUsage);

        job.setStatus("FAILED");
        job.setSafeErrorMessage("Không thể nhận phản hồi hợp lệ từ nhà cung cấp AI. Vui lòng thử lại sau.");
        job.setUpdatedAt(Instant.now());
        jobRepository.save(job);
        return toJobDto(job);
    }

    @Transactional(readOnly = true)
    public AiDtos.AiJobDto getOwnedJob(Long userId, Long jobId) {
        AiJob job = jobRepository.findByIdAndUserId(jobId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy tác vụ AI hoặc bạn không có quyền xem."));
        return toJobDto(job);
    }

    @Transactional(readOnly = true)
    public List<AiDtos.AiFeedbackDto> getOwnedFeedbackForSubmission(Long userId, String skill, Long submissionId) {
        return feedbackRepository.findBySubmissionIdAndSkillAndUserIdOrderByCreatedAtDesc(submissionId, skill.toUpperCase(), userId)
                .stream()
                .map(this::toFeedbackDto)
                .toList();
    }

    @Transactional
    public AiDtos.AiFeedbackDto reportInaccurate(Long userId, Long feedbackId, String note) {
        AiFeedback fb = feedbackRepository.findByIdAndUserId(feedbackId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy phản hồi AI của bạn."));
        fb.setUserReportedInaccurate(true);
        fb.setUserReportNote(note);
        return toFeedbackDto(feedbackRepository.save(fb));
    }

    public void recordSttUsage(Long userId, String provider, String model, int audioSeconds, boolean success) {
        AiUsage usage = new AiUsage();
        usage.setUserId(userId);
        usage.setUsageType("STT");
        usage.setProvider(provider);
        usage.setModelName(model);
        usage.setAudioSeconds(audioSeconds);
        usage.setSuccess(success);
        usageRepository.save(usage);
    }

    private AiDtos.AiJobDto toJobDto(AiJob j) {
        return new AiDtos.AiJobDto(j.getId(), j.getJobType(), j.getSubmissionId(), j.getStatus(),
                j.getProvider(), j.getModelName(), j.getRetryCount(), j.getSafeErrorMessage(),
                j.getCreatedAt(), j.getUpdatedAt());
    }

    private AiDtos.AiFeedbackDto toFeedbackDto(AiFeedback f) {
        return new AiDtos.AiFeedbackDto(f.getId(), f.getJobId(), f.getSkill(), f.getSubmissionId(),
                f.getRubricVersionCode(), f.getProvider(), f.getModelName(), f.getFeedbackJson(),
                f.isUserReportedInaccurate(), f.getUserReportNote(), f.getCreatedAt());
    }
}
