package vn.aptisstudy.vocabulary;

import jakarta.validation.constraints.NotBlank;
import java.time.Instant;
import java.util.List;

public final class VocabularyDtos {
    private VocabularyDtos() {}

    public record TopicDto(Long id, String code, String nameVi, String nameEn) {}

    public record WordSenseDto(Long id, Integer senseOrder, String meaningVi, String contextNote, String exampleEn, String collocations) {}

    public record WordRelationDto(Long id, String relationType, String relatedWord, String cautionNote) {}

    public record VocabularyDto(
            Long id,
            String headword,
            String partOfSpeech,
            String ipa,
            String estimatedLevel,
            String status,
            List<String> topics,
            List<WordSenseDto> senses,
            List<WordRelationDto> relations,
            boolean inMyDeck
    ) {}

    public record UserVocabularyDto(
            Long id,
            VocabularyDto entry,
            int srsLevel,
            Instant nextReviewAt,
            Instant lastReviewedAt,
            int correctStreak,
            int totalReviews,
            String personalNote
    ) {}

    public record ReviewAnswerRequest(
            boolean correct,
            String mode
    ) {}

    public record UpdateScheduleRequest(
            int srsLevel,
            Instant nextReviewAt,
            String personalNote
    ) {}

    public record CreateVocabularyRequest(
            @NotBlank String headword,
            @NotBlank String partOfSpeech,
            String ipa,
            String estimatedLevel,
            String status,
            List<String> topicCodes,
            List<WordSenseDto> senses,
            List<WordRelationDto> relations
    ) {}
}
