package vn.aptisstudy.submissions;

import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import vn.aptisstudy.ai.AiDtos;
import vn.aptisstudy.ai.AiGradingService;
import vn.aptisstudy.auth.UserPrincipal;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1")
public class SubmissionController {
    private final SubmissionService submissionService;
    private final AiGradingService aiGradingService;

    public SubmissionController(SubmissionService submissionService, AiGradingService aiGradingService) {
        this.submissionService = submissionService;
        this.aiGradingService = aiGradingService;
    }

    // Writing endpoints
    @GetMapping("/writing/tasks")
    public ResponseEntity<List<SubmissionDtos.TaskSummaryDto>> listWritingTasks() {
        return ResponseEntity.ok(submissionService.listTasks("WRITING"));
    }

    @GetMapping("/writing/submissions")
    public ResponseEntity<List<SubmissionDtos.WritingSubmissionDto>> listMyWriting(@AuthenticationPrincipal UserPrincipal principal) {
        return ResponseEntity.ok(submissionService.listMyWritingSubmissions(principal.getId()));
    }

    @PostMapping("/writing/submissions")
    public ResponseEntity<SubmissionDtos.WritingSubmissionDto> createWriting(
            @AuthenticationPrincipal UserPrincipal principal,
            @Valid @RequestBody SubmissionDtos.SaveWritingRequest request) {
        return ResponseEntity.ok(submissionService.createOrUpdateWriting(principal.getId(), null, request));
    }

    @PutMapping("/writing/submissions/{id}")
    public ResponseEntity<SubmissionDtos.WritingSubmissionDto> updateWriting(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @Valid @RequestBody SubmissionDtos.SaveWritingRequest request) {
        return ResponseEntity.ok(submissionService.createOrUpdateWriting(principal.getId(), id, request));
    }

    @GetMapping("/writing/submissions/{id}")
    public ResponseEntity<SubmissionDtos.WritingSubmissionDto> getWriting(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(submissionService.getOwnedWriting(principal.getId(), id));
    }

    @PostMapping("/submissions/{id}/grade")
    public ResponseEntity<AiDtos.AiJobDto> gradeWriting(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestHeader(value = "Idempotency-Key", required = false) String headerKey,
            @RequestBody(required = false) SubmissionDtos.GradeRequest req) {
        String key = headerKey != null ? headerKey : (req != null ? req.idempotencyKey() : null);
        return ResponseEntity.status(HttpStatus.ACCEPTED)
                .body(submissionService.gradeWriting(principal.getId(), id, key));
    }

    @GetMapping("/submissions/{id}/feedback")
    public ResponseEntity<List<AiDtos.AiFeedbackDto>> getWritingFeedback(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(aiGradingService.getOwnedFeedbackForSubmission(principal.getId(), "WRITING", id));
    }

    // Speaking endpoints
    @GetMapping("/speaking/tasks")
    public ResponseEntity<List<SubmissionDtos.TaskSummaryDto>> listSpeakingTasks() {
        return ResponseEntity.ok(submissionService.listTasks("SPEAKING"));
    }

    @GetMapping("/speaking/submissions")
    public ResponseEntity<List<SubmissionDtos.SpeakingSubmissionDto>> listMySpeaking(@AuthenticationPrincipal UserPrincipal principal) {
        return ResponseEntity.ok(submissionService.listMySpeakingSubmissions(principal.getId()));
    }

    @PostMapping("/speaking/audio")
    public ResponseEntity<SubmissionDtos.SpeakingSubmissionDto> uploadSpeakingAudio(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam Long questionId,
            @RequestParam(required = false) Long attemptId,
            @RequestParam(defaultValue = "STUDY") String mode,
            @RequestParam(required = false) Integer durationSeconds,
            @RequestParam("file") MultipartFile file) {
        return ResponseEntity.ok(submissionService.uploadSpeakingAudio(
                principal.getId(), questionId, attemptId, mode, durationSeconds, file));
    }

    @PostMapping("/speaking/{id}/transcribe")
    public ResponseEntity<SubmissionDtos.SpeakingSubmissionDto> transcribeSpeaking(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(submissionService.transcribeSpeaking(principal.getId(), id));
    }

    @PutMapping("/speaking/{id}/transcript")
    public ResponseEntity<SubmissionDtos.SpeakingSubmissionDto> updateTranscript(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestBody SubmissionDtos.UpdateTranscriptRequest request) {
        return ResponseEntity.ok(submissionService.updateSpeakingTranscript(principal.getId(), id, request.editedTranscript()));
    }

    @PostMapping("/speaking/{id}/grade")
    public ResponseEntity<AiDtos.AiJobDto> gradeSpeaking(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestHeader(value = "Idempotency-Key", required = false) String headerKey,
            @RequestBody(required = false) SubmissionDtos.GradeRequest req) {
        String key = headerKey != null ? headerKey : (req != null ? req.idempotencyKey() : null);
        return ResponseEntity.status(HttpStatus.ACCEPTED)
                .body(submissionService.gradeSpeaking(principal.getId(), id, key));
    }

    @GetMapping("/speaking/{id}/feedback")
    public ResponseEntity<List<AiDtos.AiFeedbackDto>> getSpeakingFeedback(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(aiGradingService.getOwnedFeedbackForSubmission(principal.getId(), "SPEAKING", id));
    }

    @DeleteMapping("/speaking/{id}/audio")
    public ResponseEntity<Map<String, String>> deleteSpeakingAudio(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        submissionService.deleteSpeakingAudio(principal.getId(), id);
        return ResponseEntity.ok(Map.of("status", "audio_deleted"));
    }

    // AI Job & Quota endpoints
    @GetMapping("/ai-jobs/{id}")
    public ResponseEntity<AiDtos.AiJobDto> getAiJob(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(aiGradingService.getOwnedJob(principal.getId(), id));
    }

    @GetMapping("/ai/quota")
    public ResponseEntity<AiDtos.AiQuotaStatusDto> getQuota(@AuthenticationPrincipal UserPrincipal principal) {
        return ResponseEntity.ok(aiGradingService.getQuotaStatus(principal.getId()));
    }

    @PostMapping("/ai-feedback/{id}/report")
    public ResponseEntity<AiDtos.AiFeedbackDto> reportInaccurate(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestBody AiDtos.ReportFeedbackRequest request) {
        return ResponseEntity.ok(aiGradingService.reportInaccurate(principal.getId(), id, request.note()));
    }
}
