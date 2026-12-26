package vn.aptisstudy.submissions;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import vn.aptisstudy.ai.AiDtos;
import vn.aptisstudy.ai.AiGradingService;
import vn.aptisstudy.ai.SttService;
import vn.aptisstudy.common.ApiException;
import vn.aptisstudy.exams.Question;
import vn.aptisstudy.exams.QuestionRepository;
import vn.aptisstudy.media.MediaAsset;
import vn.aptisstudy.media.MediaStorageService;

import java.time.Instant;
import java.util.List;
import java.util.Map;

@Service
public class SubmissionService {
    private final QuestionRepository questionRepository;
    private final WritingSubmissionRepository writingRepository;
    private final SpeakingSubmissionRepository speakingRepository;
    private final MediaStorageService mediaStorageService;
    private final SttService sttService;
    private final AiGradingService aiGradingService;
    private final ObjectMapper objectMapper;

    public SubmissionService(QuestionRepository questionRepository,
                             WritingSubmissionRepository writingRepository,
                             SpeakingSubmissionRepository speakingRepository,
                             MediaStorageService mediaStorageService,
                             SttService sttService,
                             AiGradingService aiGradingService,
                             ObjectMapper objectMapper) {
        this.questionRepository = questionRepository;
        this.writingRepository = writingRepository;
        this.speakingRepository = speakingRepository;
        this.mediaStorageService = mediaStorageService;
        this.sttService = sttService;
        this.aiGradingService = aiGradingService;
        this.objectMapper = objectMapper;
    }

    @Transactional(readOnly = true)
    public List<SubmissionDtos.TaskSummaryDto> listTasks(String skill) {
        return questionRepository.findBySkillAndStatusOrderByPartNumberAscIdAsc(skill.toUpperCase(), "PUBLISHED")
                .stream()
                .map(q -> new SubmissionDtos.TaskSummaryDto(
                        q.getId(), q.getSkill(), q.getPartNumber(), q.getPrompt(),
                        q.getEstimatedLevel(), q.getTopic(),
                        q.getWordLimitMin(), q.getWordLimitMax(),
                        q.getPrepSeconds(), q.getSpeakSeconds(),
                        q.getPayloadJson()))
                .toList();
    }

    @Transactional
    public SubmissionDtos.WritingSubmissionDto createOrUpdateWriting(Long userId, Long existingId, SubmissionDtos.SaveWritingRequest req) {
        Question q = questionRepository.findById(req.questionId())
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy đề Writing."));
        if (!"WRITING".equals(q.getSkill())) {
            throw ApiException.badRequest("INVALID_TASK", "Câu hỏi không thuộc kỹ năng Writing.");
        }

        WritingSubmission sub;
        if (existingId != null) {
            sub = writingRepository.findByIdAndUserId(existingId, userId)
                    .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài viết của bạn."));
            if ("SUBMITTED".equals(sub.getStatus())) {
                throw ApiException.conflict("ALREADY_SUBMITTED", "Bài đã nộp không thể ghi đè; hãy tạo lần làm mới để so sánh tiến bộ.");
            }
        } else {
            sub = new WritingSubmission();
            sub.setUserId(userId);
            sub.setAttemptId(req.attemptId());
            sub.setQuestionId(q.getId());
            sub.setPartNumber(q.getPartNumber());
            sub.setTaskSnapshotJson(buildTaskSnapshot(q));
        }

        String content = req.content() != null ? req.content() : "";
        sub.setContent(content);
        sub.setWordCount(countWords(content));
        if (req.submit()) {
            sub.setStatus("SUBMITTED");
            sub.setSubmittedAt(Instant.now());
        } else {
            sub.setStatus("DRAFT");
        }
        sub.setUpdatedAt(Instant.now());
        return toWritingDto(writingRepository.save(sub));
    }

    @Transactional(readOnly = true)
    public List<SubmissionDtos.WritingSubmissionDto> listMyWritingSubmissions(Long userId) {
        return writingRepository.findByUserIdOrderByCreatedAtDesc(userId).stream()
                .map(this::toWritingDto)
                .toList();
    }

    @Transactional(readOnly = true)
    public SubmissionDtos.WritingSubmissionDto getOwnedWriting(Long userId, Long submissionId) {
        WritingSubmission sub = writingRepository.findByIdAndUserId(submissionId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài viết hoặc bạn không có quyền xem."));
        return toWritingDto(sub);
    }

    @Transactional
    public AiDtos.AiJobDto gradeWriting(Long userId, Long submissionId, String idempotencyKey) {
        WritingSubmission sub = writingRepository.findByIdAndUserId(submissionId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài viết hoặc bạn không có quyền chấm."));
        if (!"SUBMITTED".equals(sub.getStatus())) {
            sub.setStatus("SUBMITTED");
            sub.setSubmittedAt(Instant.now());
            sub.setUpdatedAt(Instant.now());
            writingRepository.save(sub);
        }
        String taskPrompt = extractPrompt(sub.getTaskSnapshotJson());
        return aiGradingService.enqueueAndProcessGrading(userId, "WRITING", sub.getId(), taskPrompt, sub.getContent(), idempotencyKey);
    }

    // Speaking
    @Transactional
    public SubmissionDtos.SpeakingSubmissionDto uploadSpeakingAudio(Long userId, Long questionId, Long attemptId,
                                                                    String mode, Integer durationSeconds, MultipartFile audioFile) {
        Question q = questionRepository.findById(questionId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy đề Speaking."));
        if (!"SPEAKING".equals(q.getSkill())) {
            throw ApiException.badRequest("INVALID_TASK", "Câu hỏi không thuộc kỹ năng Speaking.");
        }
        MediaAsset asset = mediaStorageService.storePrivateAudio(userId, audioFile, durationSeconds);

        SpeakingSubmission sub = new SpeakingSubmission();
        sub.setUserId(userId);
        sub.setAttemptId(attemptId);
        sub.setQuestionId(q.getId());
        sub.setPartNumber(q.getPartNumber());
        sub.setMode("EXAM".equalsIgnoreCase(mode) ? "EXAM" : "STUDY");
        sub.setTaskSnapshotJson(buildTaskSnapshot(q));
        sub.setAudioAssetId(asset.getId());
        sub.setDurationSeconds(durationSeconds);
        sub.setStatus("RECORDED");
        sub.setUpdatedAt(Instant.now());
        return toSpeakingDto(speakingRepository.save(sub));
    }

    @Transactional
    public SubmissionDtos.SpeakingSubmissionDto transcribeSpeaking(Long userId, Long submissionId) {
        SpeakingSubmission sub = speakingRepository.findByIdAndUserId(submissionId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài nói của bạn."));
        if (sub.getAudioAssetId() == null) {
            throw ApiException.badRequest("NO_AUDIO", "Bài nói chưa có tệp ghi âm.");
        }
        MediaAsset asset = mediaStorageService.getOwnedAsset(userId, sub.getAudioAssetId());
        byte[] audioBytes = mediaStorageService.loadOwnedAudioBytes(userId, sub.getAudioAssetId());
        SttService.SttResult result = sttService.transcribeAudio(
                audioBytes, asset.getMimeType(), sub.getDurationSeconds(), extractPrompt(sub.getTaskSnapshotJson()));

        sub.setOriginalTranscript(result.transcript());
        if (sub.getEditedTranscript() == null || sub.getEditedTranscript().isBlank()) {
            sub.setEditedTranscript(result.transcript());
        }
        sub.setTranscriptVersion(sub.getTranscriptVersion() + 1);
        sub.setSttConfidenceNote(result.confidenceNote());
        sub.setStatus("TRANSCRIBED");
        sub.setUpdatedAt(Instant.now());
        aiGradingService.recordSttUsage(userId, result.provider(), result.model(), result.audioSeconds(), true);
        return toSpeakingDto(speakingRepository.save(sub));
    }

    @Transactional
    public SubmissionDtos.SpeakingSubmissionDto updateSpeakingTranscript(Long userId, Long submissionId, String editedTranscript) {
        SpeakingSubmission sub = speakingRepository.findByIdAndUserId(submissionId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài nói của bạn."));
        sub.setEditedTranscript(editedTranscript != null ? editedTranscript.trim() : "");
        sub.setTranscriptVersion(sub.getTranscriptVersion() + 1);
        sub.setUpdatedAt(Instant.now());
        return toSpeakingDto(speakingRepository.save(sub));
    }

    @Transactional
    public AiDtos.AiJobDto gradeSpeaking(Long userId, Long submissionId, String idempotencyKey) {
        SpeakingSubmission sub = speakingRepository.findByIdAndUserId(submissionId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài nói của bạn."));
        String transcriptToGrade = (sub.getEditedTranscript() != null && !sub.getEditedTranscript().isBlank())
                ? sub.getEditedTranscript()
                : sub.getOriginalTranscript();
        if (transcriptToGrade == null || transcriptToGrade.isBlank()) {
            throw ApiException.badRequest("NO_TRANSCRIPT", "Vui lòng phiên âm hoặc nhập transcript trước khi yêu cầu AI nhận xét.");
        }
        String taskPrompt = extractPrompt(sub.getTaskSnapshotJson());
        return aiGradingService.enqueueAndProcessGrading(userId, "SPEAKING", sub.getId(), taskPrompt, transcriptToGrade, idempotencyKey);
    }

    @Transactional
    public void deleteSpeakingAudio(Long userId, Long submissionId) {
        SpeakingSubmission sub = speakingRepository.findByIdAndUserId(submissionId, userId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy bài nói của bạn."));
        if (sub.getAudioAssetId() != null) {
            mediaStorageService.deleteOwnedAudio(userId, sub.getAudioAssetId());
            sub.setAudioAssetId(null);
            sub.setUpdatedAt(Instant.now());
            speakingRepository.save(sub);
        }
    }

    @Transactional(readOnly = true)
    public List<SubmissionDtos.SpeakingSubmissionDto> listMySpeakingSubmissions(Long userId) {
        return speakingRepository.findByUserIdOrderByCreatedAtDesc(userId).stream()
                .map(this::toSpeakingDto)
                .toList();
    }

    private int countWords(String text) {
        if (text == null || text.isBlank()) return 0;
        return text.trim().split("\\s+").length;
    }

    private String buildTaskSnapshot(Question q) {
        try {
            return objectMapper.writeValueAsString(Map.of(
                    "questionId", q.getId(),
                    "skill", q.getSkill(),
                    "partNumber", q.getPartNumber(),
                    "prompt", q.getPrompt(),
                    "wordLimitMin", q.getWordLimitMin() != null ? q.getWordLimitMin() : 0,
                    "wordLimitMax", q.getWordLimitMax() != null ? q.getWordLimitMax() : 0
            ));
        } catch (Exception e) {
            return "{\"prompt\":\"\"}";
        }
    }

    private String extractPrompt(String snapshotJson) {
        try {
            JsonNode node = objectMapper.readTree(snapshotJson);
            return node.path("prompt").asText("");
        } catch (Exception e) {
            return "";
        }
    }

    private int extractInt(String snapshotJson, String field) {
        try {
            JsonNode node = objectMapper.readTree(snapshotJson);
            return node.path(field).asInt(0);
        } catch (Exception e) {
            return 0;
        }
    }

    private SubmissionDtos.WritingSubmissionDto toWritingDto(WritingSubmission s) {
        int min = extractInt(s.getTaskSnapshotJson(), "wordLimitMin");
        int max = extractInt(s.getTaskSnapshotJson(), "wordLimitMax");
        return new SubmissionDtos.WritingSubmissionDto(
                s.getId(), s.getQuestionId(), s.getAttemptId(), s.getPartNumber(),
                extractPrompt(s.getTaskSnapshotJson()),
                min > 0 ? min : null, max > 0 ? max : null,
                s.getContent(), s.getWordCount(), s.getStatus(),
                s.getSubmittedAt(), s.getUpdatedAt()
        );
    }

    private SubmissionDtos.SpeakingSubmissionDto toSpeakingDto(SpeakingSubmission s) {
        return new SubmissionDtos.SpeakingSubmissionDto(
                s.getId(), s.getQuestionId(), s.getAttemptId(), s.getPartNumber(),
                s.getMode(), extractPrompt(s.getTaskSnapshotJson()), s.getAudioAssetId(),
                s.getOriginalTranscript(), s.getEditedTranscript(), s.getTranscriptVersion(),
                s.getSttConfidenceNote(), s.getDurationSeconds(), s.getStatus(), s.getUpdatedAt()
        );
    }
}
