package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "attempt_answers", uniqueConstraints = @UniqueConstraint(columnNames = {"attempt_id", "question_id"}))
public class AttemptAnswer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attempt_id", nullable = false)
    private Attempt attempt;

    @Column(name = "question_id", nullable = false)
    private Long questionId;

    @Column(name = "answer_payload_json", columnDefinition = "TEXT")
    private String answerPayloadJson;

    @Column(nullable = false)
    private boolean flagged = false;

    @Column(name = "play_count", nullable = false)
    private int playCount = 0;

    @Column(name = "is_correct")
    private Boolean isCorrect;

    @Column(name = "saved_at", nullable = false)
    private Instant savedAt = Instant.now();

    public Long getId() { return id; }
    public Attempt getAttempt() { return attempt; }
    public void setAttempt(Attempt attempt) { this.attempt = attempt; }
    public Long getQuestionId() { return questionId; }
    public void setQuestionId(Long questionId) { this.questionId = questionId; }
    public String getAnswerPayloadJson() { return answerPayloadJson; }
    public void setAnswerPayloadJson(String answerPayloadJson) { this.answerPayloadJson = answerPayloadJson; }
    public boolean isFlagged() { return flagged; }
    public void setFlagged(boolean flagged) { this.flagged = flagged; }
    public int getPlayCount() { return playCount; }
    public void setPlayCount(int playCount) { this.playCount = playCount; }
    public Boolean getIsCorrect() { return isCorrect; }
    public void setIsCorrect(Boolean isCorrect) { this.isCorrect = isCorrect; }
    public Instant getSavedAt() { return savedAt; }
    public void setSavedAt(Instant savedAt) { this.savedAt = savedAt; }
}
