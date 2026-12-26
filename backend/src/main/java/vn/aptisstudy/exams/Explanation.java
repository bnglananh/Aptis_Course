package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "explanations")
public class Explanation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "question_id", nullable = false, unique = true)
    private Long questionId;

    @Column(name = "explanation_vi", nullable = false, columnDefinition = "TEXT")
    private String explanationVi;

    @Column(name = "distractor_notes_vi", columnDefinition = "TEXT")
    private String distractorNotesVi;

    @Column(name = "vocab_highlights_json", columnDefinition = "TEXT")
    private String vocabHighlightsJson;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    public Long getId() { return id; }
    public Long getQuestionId() { return questionId; }
    public void setQuestionId(Long questionId) { this.questionId = questionId; }
    public String getExplanationVi() { return explanationVi; }
    public void setExplanationVi(String explanationVi) { this.explanationVi = explanationVi; }
    public String getDistractorNotesVi() { return distractorNotesVi; }
    public void setDistractorNotesVi(String distractorNotesVi) { this.distractorNotesVi = distractorNotesVi; }
    public String getVocabHighlightsJson() { return vocabHighlightsJson; }
    public void setVocabHighlightsJson(String vocabHighlightsJson) { this.vocabHighlightsJson = vocabHighlightsJson; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
}
