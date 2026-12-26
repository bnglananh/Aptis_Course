package vn.aptisstudy.submissions;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface SpeakingSubmissionRepository extends JpaRepository<SpeakingSubmission, Long> {
    List<SpeakingSubmission> findByUserIdOrderByCreatedAtDesc(Long userId);
    Optional<SpeakingSubmission> findByIdAndUserId(Long id, Long userId);
}
