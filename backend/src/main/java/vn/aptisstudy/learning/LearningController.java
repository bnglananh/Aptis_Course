package vn.aptisstudy.learning;

import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import vn.aptisstudy.auth.UserPrincipal;

import java.util.List;

@RestController
@RequestMapping("/api/v1")
public class LearningController {
    private final LearningService learningService;

    public LearningController(LearningService learningService) {
        this.learningService = learningService;
    }

    @GetMapping("/lessons")
    public ResponseEntity<List<LearningDtos.LessonSummaryDto>> listLessons(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam(required = false) String skill,
            @RequestParam(required = false) Integer part,
            @RequestParam(required = false) String level,
            @RequestParam(required = false) String topic) {
        return ResponseEntity.ok(learningService.listPublishedLessons(principal.getId(), skill, part, level, topic));
    }

    @GetMapping("/lessons/{id}")
    public ResponseEntity<LearningDtos.LessonDetailDto> getLesson(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id) {
        return ResponseEntity.ok(learningService.getLessonDetail(principal.getId(), id, principal.isAdmin()));
    }

    @PutMapping("/lessons/{id}/progress")
    public ResponseEntity<LearningDtos.LessonDetailDto> updateProgress(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long id,
            @RequestBody LearningDtos.UpdateProgressRequest request) {
        return ResponseEntity.ok(learningService.updateProgress(principal.getId(), id, request));
    }

    @GetMapping("/templates")
    public ResponseEntity<List<LearningDtos.TemplateDto>> listTemplates(
            @RequestParam(required = false) String skill,
            @RequestParam(required = false) Integer part,
            @RequestParam(required = false) String level) {
        return ResponseEntity.ok(learningService.listPublishedTemplates(skill, part, level));
    }
}
