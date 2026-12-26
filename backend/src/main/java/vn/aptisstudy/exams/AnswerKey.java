package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "answer_keys")
public class AnswerKey {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "question_id", nullable = false, unique = true)
    private Long questionId;

    @Column(name = "correct_payload_json", nullable = false, columnDefinition = "TEXT")
    private String correctPayloadJson;

    @Column(name = "case_sensitive", nullable = false)
    private boolean caseSensitive = false;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    public Long getId() { return id; }
    public Long getQuestionId() { return questionId; }
    public void setQuestionId(Long questionId) { this.questionId = questionId; }
    public String getCorrectPayloadJson() { return correctPayloadJson; }
    public void setCorrectPayloadJson(String correctPayloadJson) { this.correctPayloadJson = correctPayloadJson; }
    public boolean isCaseSensitive() { return caseSensitive; }
    public void setCaseSensitive(boolean caseSensitive) { this.caseSensitive = caseSensitive; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
}
