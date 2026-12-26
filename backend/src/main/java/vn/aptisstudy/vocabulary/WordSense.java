package vn.aptisstudy.vocabulary;

import jakarta.persistence.*;

@Entity
@Table(name = "word_senses")
public class WordSense {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "vocabulary_id", nullable = false)
    private VocabularyEntry vocabulary;

    @Column(name = "sense_order", nullable = false)
    private Integer senseOrder = 1;

    @Column(name = "meaning_vi", nullable = false, length = 500)
    private String meaningVi;

    @Column(name = "context_note", length = 255)
    private String contextNote;

    @Column(name = "example_en", nullable = false, columnDefinition = "TEXT")
    private String exampleEn;

    @Column(columnDefinition = "TEXT")
    private String collocations;

    public Long getId() { return id; }
    public VocabularyEntry getVocabulary() { return vocabulary; }
    public void setVocabulary(VocabularyEntry vocabulary) { this.vocabulary = vocabulary; }
    public Integer getSenseOrder() { return senseOrder; }
    public void setSenseOrder(Integer senseOrder) { this.senseOrder = senseOrder; }
    public String getMeaningVi() { return meaningVi; }
    public void setMeaningVi(String meaningVi) { this.meaningVi = meaningVi; }
    public String getContextNote() { return contextNote; }
    public void setContextNote(String contextNote) { this.contextNote = contextNote; }
    public String getExampleEn() { return exampleEn; }
    public void setExampleEn(String exampleEn) { this.exampleEn = exampleEn; }
    public String getCollocations() { return collocations; }
    public void setCollocations(String collocations) { this.collocations = collocations; }
}
