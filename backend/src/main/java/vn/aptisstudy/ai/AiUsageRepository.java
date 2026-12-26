package vn.aptisstudy.ai;

import org.springframework.data.jpa.repository.JpaRepository;
import java.time.Instant;
import java.util.List;

public interface AiUsageRepository extends JpaRepository<AiUsage, Long> {
    long countByUserIdAndUsageTypeAndSuccessTrueAndCreatedAtAfter(Long userId, String usageType, Instant since);
    List<AiUsage> findByCreatedAtAfterOrderByCreatedAtDesc(Instant since);
}
