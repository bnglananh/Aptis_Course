package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "attempts")
public class Attempt {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "exam_id", nullable = false)
    private Long examId;

    @Column(name = "exam_version_id", nullable = false)
    private Long examVersionId;

    @Column(nullable = false, length = 24)
    private String mode = "STUDY";

    @Column(nullable = false, length = 24)
    private String status = "IN_PROGRESS";

    @Column(name = "started_at", nullable = false)
    private Instant startedAt = Instant.now();

    @Column(name = "server_deadline")
    private Instant serverDeadline;

    @Column(name = "submitted_at")
    private Instant submittedAt;

    @Column(name = "exam_snapshot_json", nullable = false, columnDefinition = "TEXT")
    private String examSnapshotJson;

    @Column(name = "idempotency_key", unique = true, length = 128)
    private String idempotencyKey;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    @OneToMany(mappedBy = "attempt", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<AttemptAnswer> answers = new ArrayList<>();

    public Long getId() { return id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Long getExamId() { return examId; }
    public void setExamId(Long examId) { this.examId = examId; }
    public Long getExamVersionId() { return examVersionId; }
    public void setExamVersionId(Long examVersionId) { this.examVersionId = examVersionId; }
    public String getMode() { return mode; }
    public void setMode(String mode) { this.mode = mode; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Instant getStartedAt() { return startedAt; }
    public void setStartedAt(Instant startedAt) { this.startedAt = startedAt; }
    public Instant getServerDeadline() { return serverDeadline; }
    public void setServerDeadline(Instant serverDeadline) { this.serverDeadline = serverDeadline; }
    public Instant getSubmittedAt() { return submittedAt; }
    public void setSubmittedAt(Instant submittedAt) { this.submittedAt = submittedAt; }
    public String getExamSnapshotJson() { return examSnapshotJson; }
    public void setExamSnapshotJson(String examSnapshotJson) { this.examSnapshotJson = examSnapshotJson; }
    public String getIdempotencyKey() { return idempotencyKey; }
    public void setIdempotencyKey(String idempotencyKey) { this.idempotencyKey = idempotencyKey; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
    public List<AttemptAnswer> getAnswers() { return answers; }
}
