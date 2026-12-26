package vn.aptisstudy.vocabulary;

import jakarta.persistence.*;

@Entity
@Table(name = "word_relations")
public class WordRelation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "vocabulary_id", nullable = false)
    private VocabularyEntry vocabulary;

    @Column(name = "relation_type", nullable = false, length = 32)
    private String relationType;

    @Column(name = "related_word", nullable = false, length = 150)
    private String relatedWord;

    @Column(name = "caution_note", length = 300)
    private String cautionNote;

    public Long getId() { return id; }
    public VocabularyEntry getVocabulary() { return vocabulary; }
    public void setVocabulary(VocabularyEntry vocabulary) { this.vocabulary = vocabulary; }
    public String getRelationType() { return relationType; }
    public void setRelationType(String relationType) { this.relationType = relationType; }
    public String getRelatedWord() { return relatedWord; }
    public void setRelatedWord(String relatedWord) { this.relatedWord = relatedWord; }
    public String getCautionNote() { return cautionNote; }
    public void setCautionNote(String cautionNote) { this.cautionNote = cautionNote; }
}
