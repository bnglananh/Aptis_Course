package vn.aptisstudy.learning;

import jakarta.validation.constraints.NotBlank;
import java.time.Instant;
import java.util.List;

public final class LearningDtos {
    private LearningDtos() {}

    public record LessonSectionDto(Long id, Integer sortOrder, String heading, String contentVi, String exampleEn) {}

    public record LessonSummaryDto(
            Long id,
            String skill,
            Integer partNumber,
            String topic,
            String title,
            String estimatedLevel,
            String status,
            String summary,
            boolean completed,
            Instant completedAt
    ) {}

    public record LessonDetailDto(
            Long id,
            String skill,
            Integer partNumber,
            String topic,
            String title,
            String estimatedLevel,
            String status,
            String summary,
            String strategyNotes,
            String commonMistakes,
            Integer revision,
            String sourceLicense,
            boolean completed,
            String personalNotes,
            List<LessonSectionDto> sections
    ) {}

    public record UpdateProgressRequest(boolean completed, String notes) {}

    public record CreateLessonRequest(
            @NotBlank String skill,
            Integer partNumber,
            @NotBlank String topic,
            @NotBlank String title,
            String estimatedLevel,
            String status,
            String summary,
            String strategyNotes,
            String commonMistakes,
            String sourceLicense,
            List<LessonSectionDto> sections
    ) {}

    public record TemplateDto(
            Long id,
            String skill,
            Integer partNumber,
            String purpose,
            String estimatedLevel,
            String title,
            Integer versionNumber,
            String structureVi,
            String fillInFramesEn,
            String sampleEn,
            String mistakesToAvoidVi,
            String personalizationTipVi
    ) {}
}
