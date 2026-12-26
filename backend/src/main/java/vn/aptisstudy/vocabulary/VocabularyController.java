package vn.aptisstudy.vocabulary;

import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import vn.aptisstudy.auth.UserPrincipal;

import java.util.List;

@RestController
@RequestMapping("/api/v1")
public class VocabularyController {
    private final VocabularyService vocabularyService;

    public VocabularyController(VocabularyService vocabularyService) {
        this.vocabularyService = vocabularyService;
    }

    @GetMapping("/vocabulary/topics")
    public ResponseEntity<List<VocabularyDtos.TopicDto>> listTopics() {
        return ResponseEntity.ok(vocabularyService.listTopics());
    }

    @GetMapping("/vocabulary")
    public ResponseEntity<List<VocabularyDtos.VocabularyDto>> listVocabulary(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam(required = false) String topic,
            @RequestParam(required = false) String level,
            @RequestParam(required = false) String search) {
        return ResponseEntity.ok(vocabularyService.listVocabulary(principal.getId(), topic, level, search));
    }

    @GetMapping("/me/vocabulary")
    public ResponseEntity<List<VocabularyDtos.UserVocabularyDto>> listMyDeck(@AuthenticationPrincipal UserPrincipal principal) {
        return ResponseEntity.ok(vocabularyService.listMyDeck(principal.getId()));
    }

    @PostMapping("/me/vocabulary/{vocabularyId}")
    public ResponseEntity<VocabularyDtos.UserVocabularyDto> addToMyDeck(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long vocabularyId) {
        return ResponseEntity.ok(vocabularyService.addToMyDeck(principal.getId(), vocabularyId));
    }

    @GetMapping("/me/reviews/due")
    public ResponseEntity<List<VocabularyDtos.UserVocabularyDto>> listDueReviews(@AuthenticationPrincipal UserPrincipal principal) {
        return ResponseEntity.ok(vocabularyService.listDueReviews(principal.getId()));
    }

    @PostMapping("/me/reviews/{userVocabId}/answer")
    public ResponseEntity<VocabularyDtos.UserVocabularyDto> submitReview(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long userVocabId,
            @RequestBody VocabularyDtos.ReviewAnswerRequest request) {
        return ResponseEntity.ok(vocabularyService.submitReviewAnswer(principal.getId(), userVocabId, request));
    }

    @PutMapping("/me/vocabulary/{userVocabId}/schedule")
    public ResponseEntity<VocabularyDtos.UserVocabularyDto> updateSchedule(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long userVocabId,
            @RequestBody VocabularyDtos.UpdateScheduleRequest request) {
        return ResponseEntity.ok(vocabularyService.updateSchedule(principal.getId(), userVocabId, request));
    }
}
