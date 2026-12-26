package vn.aptisstudy.submissions;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface WritingSubmissionRepository extends JpaRepository<WritingSubmission, Long> {
    List<WritingSubmission> findByUserIdOrderByCreatedAtDesc(Long userId);
    Optional<WritingSubmission> findByIdAndUserId(Long id, Long userId);
}
