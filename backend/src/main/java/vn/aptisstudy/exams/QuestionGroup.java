package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "question_groups")
public class QuestionGroup {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 32)
    private String skill;

    @Column(name = "part_number", nullable = false)
    private Integer partNumber = 1;

    @Column(nullable = false, length = 255)
    private String title;

    @Column(name = "passage_text", columnDefinition = "TEXT")
    private String passageText;

    @Column(name = "audio_asset_id")
    private Long audioAssetId;

    @Column(name = "audio_transcript", columnDefinition = "TEXT")
    private String audioTranscript;

    @Column(name = "max_plays_exam", nullable = false)
    private Integer maxPlaysExam = 2;

    @Column(name = "estimated_level", nullable = false, length = 16)
    private String estimatedLevel = "B1";

    @Column(nullable = false, length = 24)
    private String status = "PUBLISHED";

    @Column(name = "source_license", length = 255)
    private String sourceLicense;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    public Long getId() { return id; }
    public String getSkill() { return skill; }
    public void setSkill(String skill) { this.skill = skill; }
    public Integer getPartNumber() { return partNumber; }
    public void setPartNumber(Integer partNumber) { this.partNumber = partNumber; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getPassageText() { return passageText; }
    public void setPassageText(String passageText) { this.passageText = passageText; }
    public Long getAudioAssetId() { return audioAssetId; }
    public void setAudioAssetId(Long audioAssetId) { this.audioAssetId = audioAssetId; }
    public String getAudioTranscript() { return audioTranscript; }
    public void setAudioTranscript(String audioTranscript) { this.audioTranscript = audioTranscript; }
    public Integer getMaxPlaysExam() { return maxPlaysExam; }
    public void setMaxPlaysExam(Integer maxPlaysExam) { this.maxPlaysExam = maxPlaysExam; }
    public String getEstimatedLevel() { return estimatedLevel; }
    public void setEstimatedLevel(String estimatedLevel) { this.estimatedLevel = estimatedLevel; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
