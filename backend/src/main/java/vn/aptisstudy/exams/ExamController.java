package vn.aptisstudy.exams;

import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import vn.aptisstudy.auth.UserPrincipal;

import java.util.List;

@RestController
@RequestMapping("/api/v1")
public class ExamController {
    private final ExamService examService;

    public ExamController(ExamService examService) {
        this.examService = examService;
    }

    @GetMapping("/exams")
    public ResponseEntity<List<ExamDtos.ExamSummaryDto>> listExams(
            @RequestParam(required = false) String skill,
            @RequestParam(required = false) String level) {
        return ResponseEntity.ok(examService.listPublishedExams(skill, level));
    }

    @GetMapping("/exams/{id}")
    public ResponseEntity<ExamDtos.ExamSummaryDto> getExam(@PathVariable Long id) {
        return ResponseEntity.ok(examService.getExamSummary(id));
    }

    @PostMapping("/exams/{id}/attempts")
    public ResponseEntity<ExamDtos.AttemptDetailDto> startAttempt(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestBody(required = false) ExamDtos.StartAttemptRequest request) {
        return ResponseEntity.ok(examService.startAttempt(principal.getId(), id, request));
    }

    @GetMapping("/me/attempts")
    public ResponseEntity<List<ExamDtos.AttemptHistoryItemDto>> listMyAttempts(
            @AuthenticationPrincipal UserPrincipal principal) {
        return ResponseEntity.ok(examService.listMyAttempts(principal.getId()));
    }

    @GetMapping("/attempts/{id}")
    public ResponseEntity<ExamDtos.AttemptDetailDto> getAttempt(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(examService.getAttempt(principal.getId(), id));
    }

    @PutMapping("/attempts/{id}/answers/{questionId}")
    public ResponseEntity<ExamDtos.SavedAnswerDto> saveAnswer(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @PathVariable Long questionId,
            @RequestBody ExamDtos.SaveAnswerRequest request) {
        return ResponseEntity.ok(examService.saveAnswer(principal.getId(), id, questionId, request));
    }

    @PostMapping("/attempts/{id}/questions/{questionId}/play")
    public ResponseEntity<ExamDtos.ListeningPlayDto> playListeningAudio(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @PathVariable Long questionId) {
        return ResponseEntity.ok(examService.playListeningAudio(principal.getId(), id, questionId));
    }

    @PostMapping("/attempts/{id}/submit")
    public ResponseEntity<ExamDtos.AttemptResultDto> submitAttempt(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(examService.submitAttempt(principal.getId(), id));
    }

    @GetMapping("/attempts/{id}/result")
    public ResponseEntity<ExamDtos.AttemptResultDto> getAttemptResult(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(examService.getAttemptResult(principal.getId(), id));
    }
}
