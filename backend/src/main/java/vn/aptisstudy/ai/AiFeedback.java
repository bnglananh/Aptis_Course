package vn.aptisstudy.ai;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "ai_feedback")
public class AiFeedback {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "job_id", nullable = false, unique = true)
    private Long jobId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(nullable = false, length = 32)
    private String skill;

    @Column(name = "submission_id", nullable = false)
    private Long submissionId;

    @Column(name = "rubric_version_code", nullable = false, length = 64)
    private String rubricVersionCode;

    @Column(nullable = false, length = 64)
    private String provider;

    @Column(name = "model_name", nullable = false, length = 128)
    private String modelName;

    @Column(name = "feedback_json", nullable = false, columnDefinition = "TEXT")
    private String feedbackJson;

    @Column(name = "user_reported_inaccurate", nullable = false)
    private boolean userReportedInaccurate = false;

    @Column(name = "user_report_note", columnDefinition = "TEXT")
    private String userReportNote;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    public Long getId() { return id; }
    public Long getJobId() { return jobId; }
    public void setJobId(Long jobId) { this.jobId = jobId; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public String getSkill() { return skill; }
    public void setSkill(String skill) { this.skill = skill; }
    public Long getSubmissionId() { return submissionId; }
    public void setSubmissionId(Long submissionId) { this.submissionId = submissionId; }
    public String getRubricVersionCode() { return rubricVersionCode; }
    public void setRubricVersionCode(String rubricVersionCode) { this.rubricVersionCode = rubricVersionCode; }
    public String getProvider() { return provider; }
    public void setProvider(String provider) { this.provider = provider; }
    public String getModelName() { return modelName; }
    public void setModelName(String modelName) { this.modelName = modelName; }
    public String getFeedbackJson() { return feedbackJson; }
    public void setFeedbackJson(String feedbackJson) { this.feedbackJson = feedbackJson; }
    public boolean isUserReportedInaccurate() { return userReportedInaccurate; }
    public void setUserReportedInaccurate(boolean userReportedInaccurate) { this.userReportedInaccurate = userReportedInaccurate; }
    public String getUserReportNote() { return userReportNote; }
    public void setUserReportNote(String userReportNote) { this.userReportNote = userReportNote; }
    public Instant getCreatedAt() { return createdAt; }
}
