package vn.aptisstudy.ai;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface AiJobRepository extends JpaRepository<AiJob, Long> {
    Optional<AiJob> findByIdAndUserId(Long id, Long userId);
    Optional<AiJob> findByIdempotencyKeyAndUserId(String idempotencyKey, Long userId);
}
