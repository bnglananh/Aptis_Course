package vn.aptisstudy.vocabulary;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "review_events")
public class ReviewEvent {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_vocabulary_id", nullable = false)
    private Long userVocabularyId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(nullable = false)
    private boolean correct;

    @Column(name = "previous_level", nullable = false)
    private int previousLevel;

    @Column(name = "new_level", nullable = false)
    private int newLevel;

    @Column(nullable = false, length = 32)
    private String mode;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    public ReviewEvent() {}

    public ReviewEvent(Long userVocabularyId, Long userId, boolean correct, int previousLevel, int newLevel, String mode) {
        this.userVocabularyId = userVocabularyId;
        this.userId = userId;
        this.correct = correct;
        this.previousLevel = previousLevel;
        this.newLevel = newLevel;
        this.mode = mode;
        this.createdAt = Instant.now();
    }

    public Long getId() { return id; }
}
