package vn.aptisstudy.vocabulary;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "user_vocabulary", uniqueConstraints = @UniqueConstraint(columnNames = {"user_id", "vocabulary_id"}))
public class UserVocabulary {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "vocabulary_id", nullable = false)
    private VocabularyEntry vocabulary;

    @Column(name = "srs_level", nullable = false)
    private int srsLevel = 0;

    @Column(name = "next_review_at", nullable = false)
    private Instant nextReviewAt = Instant.now();

    @Column(name = "last_reviewed_at")
    private Instant lastReviewedAt;

    @Column(name = "correct_streak", nullable = false)
    private int correctStreak = 0;

    @Column(name = "total_reviews", nullable = false)
    private int totalReviews = 0;

    @Column(name = "personal_note", columnDefinition = "TEXT")
    private String personalNote;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    public Long getId() { return id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public VocabularyEntry getVocabulary() { return vocabulary; }
    public void setVocabulary(VocabularyEntry vocabulary) { this.vocabulary = vocabulary; }
    public int getSrsLevel() { return srsLevel; }
    public void setSrsLevel(int srsLevel) { this.srsLevel = srsLevel; }
    public Instant getNextReviewAt() { return nextReviewAt; }
    public void setNextReviewAt(Instant nextReviewAt) { this.nextReviewAt = nextReviewAt; }
    public Instant getLastReviewedAt() { return lastReviewedAt; }
    public void setLastReviewedAt(Instant lastReviewedAt) { this.lastReviewedAt = lastReviewedAt; }
    public int getCorrectStreak() { return correctStreak; }
    public void setCorrectStreak(int correctStreak) { this.correctStreak = correctStreak; }
    public int getTotalReviews() { return totalReviews; }
    public void setTotalReviews(int totalReviews) { this.totalReviews = totalReviews; }
    public String getPersonalNote() { return personalNote; }
    public void setPersonalNote(String personalNote) { this.personalNote = personalNote; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
}
