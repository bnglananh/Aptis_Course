package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "exams")
public class Exam {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 64)
    private String code;

    @Column(nullable = false, length = 255)
    private String title;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(nullable = false, length = 32)
    private String skill;

    @Column(name = "exam_kind", nullable = false, length = 32)
    private String examKind = "PART_PRACTICE";

    @Column(name = "estimated_level", nullable = false, length = 16)
    private String estimatedLevel = "B1";

    @Column(name = "duration_minutes", nullable = false)
    private Integer durationMinutes = 15;

    @Column(name = "verified_format", nullable = false)
    private boolean verifiedFormat = false;

    @Column(name = "format_label", nullable = false, length = 120)
    private String formatLabel = "Mô phỏng tham khảo";

    @Column(nullable = false, length = 24)
    private String status = "PUBLISHED";

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    @OneToMany(mappedBy = "exam", cascade = CascadeType.ALL)
    @OrderBy("versionNumber DESC")
    private List<ExamVersion> versions = new ArrayList<>();

    public Long getId() { return id; }
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getSkill() { return skill; }
    public void setSkill(String skill) { this.skill = skill; }
    public String getExamKind() { return examKind; }
    public void setExamKind(String examKind) { this.examKind = examKind; }
    public String getEstimatedLevel() { return estimatedLevel; }
    public void setEstimatedLevel(String estimatedLevel) { this.estimatedLevel = estimatedLevel; }
    public Integer getDurationMinutes() { return durationMinutes; }
    public void setDurationMinutes(Integer durationMinutes) { this.durationMinutes = durationMinutes; }
    public boolean isVerifiedFormat() { return verifiedFormat; }
    public void setVerifiedFormat(boolean verifiedFormat) { this.verifiedFormat = verifiedFormat; }
    public String getFormatLabel() { return formatLabel; }
    public void setFormatLabel(String formatLabel) { this.formatLabel = formatLabel; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
    public List<ExamVersion> getVersions() { return versions; }
}
