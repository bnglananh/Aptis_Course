package vn.aptisstudy.vocabulary;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface VocabularyEntryRepository extends JpaRepository<VocabularyEntry, Long> {
    List<VocabularyEntry> findByStatusOrderByHeadwordAsc(String status);
}
