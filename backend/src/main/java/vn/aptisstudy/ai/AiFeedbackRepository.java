package vn.aptisstudy.ai;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface AiFeedbackRepository extends JpaRepository<AiFeedback, Long> {
    List<AiFeedback> findBySubmissionIdAndSkillAndUserIdOrderByCreatedAtDesc(Long submissionId, String skill, Long userId);
    Optional<AiFeedback> findByIdAndUserId(Long id, Long userId);
    long countByUserId(Long userId);
}
