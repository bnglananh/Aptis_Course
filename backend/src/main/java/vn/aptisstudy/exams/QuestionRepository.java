package vn.aptisstudy.exams;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface QuestionRepository extends JpaRepository<Question, Long> {
    List<Question> findBySkillAndStatusOrderByPartNumberAscIdAsc(String skill, String status);
}
