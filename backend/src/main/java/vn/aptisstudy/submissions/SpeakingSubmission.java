package vn.aptisstudy.submissions;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "speaking_submissions")
public class SpeakingSubmission {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "attempt_id")
    private Long attemptId;

    @Column(name = "question_id", nullable = false)
    private Long questionId;

    @Column(name = "part_number", nullable = false)
    private Integer partNumber = 1;

    @Column(nullable = false, length = 24)
    private String mode = "STUDY";

    @Column(name = "task_snapshot_json", nullable = false, columnDefinition = "TEXT")
    private String taskSnapshotJson;

    @Column(name = "audio_asset_id")
    private Long audioAssetId;

    @Column(name = "original_transcript", columnDefinition = "TEXT")
    private String originalTranscript;

    @Column(name = "edited_transcript", columnDefinition = "TEXT")
    private String editedTranscript;

    @Column(name = "transcript_version", nullable = false)
    private int transcriptVersion = 0;

    @Column(name = "stt_confidence_note", length = 255)
    private String sttConfidenceNote;

    @Column(name = "duration_seconds")
    private Integer durationSeconds;

    @Column(nullable = false, length = 24)
    private String status = "RECORDED";

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    public Long getId() { return id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Long getAttemptId() { return attemptId; }
    public void setAttemptId(Long attemptId) { this.attemptId = attemptId; }
    public Long getQuestionId() { return questionId; }
    public void setQuestionId(Long questionId) { this.questionId = questionId; }
    public Integer getPartNumber() { return partNumber; }
    public void setPartNumber(Integer partNumber) { this.partNumber = partNumber; }
    public String getMode() { return mode; }
    public void setMode(String mode) { this.mode = mode; }
    public String getTaskSnapshotJson() { return taskSnapshotJson; }
    public void setTaskSnapshotJson(String taskSnapshotJson) { this.taskSnapshotJson = taskSnapshotJson; }
    public Long getAudioAssetId() { return audioAssetId; }
    public void setAudioAssetId(Long audioAssetId) { this.audioAssetId = audioAssetId; }
    public String getOriginalTranscript() { return originalTranscript; }
    public void setOriginalTranscript(String originalTranscript) { this.originalTranscript = originalTranscript; }
    public String getEditedTranscript() { return editedTranscript; }
    public void setEditedTranscript(String editedTranscript) { this.editedTranscript = editedTranscript; }
    public int getTranscriptVersion() { return transcriptVersion; }
    public void setTranscriptVersion(int transcriptVersion) { this.transcriptVersion = transcriptVersion; }
    public String getSttConfidenceNote() { return sttConfidenceNote; }
    public void setSttConfidenceNote(String sttConfidenceNote) { this.sttConfidenceNote = sttConfidenceNote; }
    public Integer getDurationSeconds() { return durationSeconds; }
    public void setDurationSeconds(Integer durationSeconds) { this.durationSeconds = durationSeconds; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
}
