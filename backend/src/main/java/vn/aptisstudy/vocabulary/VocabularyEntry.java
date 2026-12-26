package vn.aptisstudy.vocabulary;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Entity
@Table(name = "vocabulary_entries")
public class VocabularyEntry {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 150)
    private String headword;

    @Column(name = "part_of_speech", nullable = false, length = 32)
    private String partOfSpeech;

    @Column(length = 120)
    private String ipa;

    @Column(name = "estimated_level", nullable = false, length = 16)
    private String estimatedLevel = "B1";

    @Column(nullable = false, length = 24)
    private String status = "PUBLISHED";

    @Column(name = "source_note", length = 255)
    private String sourceNote;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    @OneToMany(mappedBy = "vocabulary", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("senseOrder ASC")
    private List<WordSense> senses = new ArrayList<>();

    @OneToMany(mappedBy = "vocabulary", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<WordRelation> relations = new ArrayList<>();

    @ManyToMany
    @JoinTable(
            name = "vocabulary_topic",
            joinColumns = @JoinColumn(name = "vocabulary_id"),
            inverseJoinColumns = @JoinColumn(name = "topic_id")
    )
    private Set<Topic> topics = new HashSet<>();

    public Long getId() { return id; }
    public String getHeadword() { return headword; }
    public void setHeadword(String headword) { this.headword = headword; }
    public String getPartOfSpeech() { return partOfSpeech; }
    public void setPartOfSpeech(String partOfSpeech) { this.partOfSpeech = partOfSpeech; }
    public String getIpa() { return ipa; }
    public void setIpa(String ipa) { this.ipa = ipa; }
    public String getEstimatedLevel() { return estimatedLevel; }
    public void setEstimatedLevel(String estimatedLevel) { this.estimatedLevel = estimatedLevel; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getSourceNote() { return sourceNote; }
    public void setSourceNote(String sourceNote) { this.sourceNote = sourceNote; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
    public List<WordSense> getSenses() { return senses; }
    public List<WordRelation> getRelations() { return relations; }
    public Set<Topic> getTopics() { return topics; }
}
