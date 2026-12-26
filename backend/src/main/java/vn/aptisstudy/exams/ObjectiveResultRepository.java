package vn.aptisstudy.exams;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface ObjectiveResultRepository extends JpaRepository<ObjectiveResult, Long> {
    Optional<ObjectiveResult> findByAttemptIdAndUserId(Long attemptId, Long userId);
    List<ObjectiveResult> findByUserIdOrderByCreatedAtDesc(Long userId);
}
