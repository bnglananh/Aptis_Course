package vn.aptisstudy.learning;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface LessonRepository extends JpaRepository<Lesson, Long> {
    List<Lesson> findByStatusOrderBySkillAscPartNumberAscIdAsc(String status);
    List<Lesson> findAllByOrderByUpdatedAtDesc();
}
