package vn.aptisstudy.learning;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface StudyTemplateRepository extends JpaRepository<StudyTemplate, Long> {
    List<StudyTemplate> findByStatusOrderBySkillAscPartNumberAscIdAsc(String status);
}
