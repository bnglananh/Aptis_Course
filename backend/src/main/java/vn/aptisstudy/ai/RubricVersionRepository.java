package vn.aptisstudy.ai;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface RubricVersionRepository extends JpaRepository<RubricVersion, Long> {
    Optional<RubricVersion> findFirstBySkillAndActiveTrueOrderByIdDesc(String skill);
}
