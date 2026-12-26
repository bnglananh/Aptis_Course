package vn.aptisstudy.vocabulary;

import org.springframework.data.jpa.repository.JpaRepository;
import java.time.Instant;
import java.util.List;
import java.util.Optional;

public interface UserVocabularyRepository extends JpaRepository<UserVocabulary, Long> {
    List<UserVocabulary> findByUserIdOrderByNextReviewAtAsc(Long userId);
    List<UserVocabulary> findByUserIdAndNextReviewAtLessThanEqualOrderByNextReviewAtAsc(Long userId, Instant now);
    Optional<UserVocabulary> findByUserIdAndVocabularyId(Long userId, Long vocabularyId);
    Optional<UserVocabulary> findByIdAndUserId(Long id, Long userId);
    long countByUserIdAndNextReviewAtLessThanEqual(Long userId, Instant now);
    long countByUserId(Long userId);
}
