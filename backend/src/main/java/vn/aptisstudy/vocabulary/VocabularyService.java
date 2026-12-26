package vn.aptisstudy.vocabulary;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.aptisstudy.common.ApiException;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
public class VocabularyService {
    // Application-defined spaced repetition intervals (days) for levels 0..4
    private static final int[] SRS_INTERVAL_DAYS = {1, 3, 7, 14, 30};

    private final TopicRepository topicRepository;
    private final VocabularyEntryRepository entryRepository;
    private final UserVocabularyRepository userVocabRepository;
    private final ReviewEventRepository reviewEventRepository;

    public VocabularyService(TopicRepository topicRepository,
                             VocabularyEntryRepository entryRepository,
                             UserVocabularyRepository userVocabRepository,
                             ReviewEventRepository reviewEventRepository) {
        this.topicRepository = topicRepository;
        this.entryRepository = entryRepository;
        this.userVocabRepository = userVocabRepository;
        this.reviewEventRepository = reviewEventRepository;
    }

    @Transactional(readOnly = true)
    public List<VocabularyDtos.TopicDto> listTopics() {
        return topicRepository.findAll().stream()
                .map(t -> new VocabularyDtos.TopicDto(t.getId(), t.getCode(), t.getNameVi(), t.getNameEn()))
                .toList();
    }

    @Transactional(readOnly = true)
    public List<VocabularyDtos.VocabularyDto> listVocabulary(Long userId, String topic, String level, String search) {
        Set<Long> myDeckIds = userVocabRepository.findByUserIdOrderByNextReviewAtAsc(userId).stream()
                .map(uv -> uv.getVocabulary().getId())
                .collect(Collectors.toSet());

        return entryRepository.findByStatusOrderByHeadwordAsc("PUBLISHED").stream()
                .filter(e -> topic == null || topic.isBlank() || e.getTopics().stream().anyMatch(t -> t.getCode().equalsIgnoreCase(topic)))
                .filter(e -> level == null || level.isBlank() || e.getEstimatedLevel().equalsIgnoreCase(level))
                .filter(e -> search == null || search.isBlank()
                        || e.getHeadword().toLowerCase().contains(search.toLowerCase())
                        || e.getSenses().stream().anyMatch(s -> s.getMeaningVi().toLowerCase().contains(search.toLowerCase())))
                .map(e -> toDto(e, myDeckIds.contains(e.getId())))
                .toList();
    }

    @Transactional
    public VocabularyDtos.UserVocabularyDto addToMyDeck(Long userId, Long vocabularyId) {
        VocabularyEntry entry = entryRepository.findById(vocabularyId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy từ vựng."));
        if (!"PUBLISHED".equals(entry.getStatus())) {
            throw ApiException.badRequest("VOCAB_NOT_PUBLISHED", "Từ vựng chưa được xuất bản.");
        }
        UserVocabulary existing = userVocabRepository.findByUserIdAndVocabularyId(userId, vocabularyId).orElse(null);
        if (existing != null) {
            return toUserDto(existing);
        }
        UserVocabulary uv = new UserVocabulary();
        uv.setUserId(userId);
        uv.setVocabulary(entry);
        uv.setSrsLevel(0);
        uv.setNextReviewAt(Instant.now());
        uv.setUpdatedAt(Instant.now());
        return toUserDto(userVocabRepository.save(uv));
    }

    @Transactional(readOnly = true)
    public List<VocabularyDtos.UserVocabularyDto> listMyDeck(Long userId) {
        return userVocabRepository.findByUserIdOrderByNextReviewAtAsc(userId).stream()
                .map(this::toUserDto)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<VocabularyDtos.UserVocabularyDto> listDueReviews(Long userId) {
        return userVocabRepository.findByUserIdAndNextReviewAtLessThanEqualOrderByNextReviewAtAsc(userId, Instant.now())
                .stream()
                .map(this::toUserDto)
                .toList();
    }

    @Transactional
    public VocabularyDtos.UserVocabularyDto submitReviewAnswer(Long userId, Long userVocabId, VocabularyDtos.ReviewAnswerRequest req) {
        UserVocabulary uv = userVocabRepository.findByIdAndUserId(userVocabId, userId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy mục ôn tập của bạn."));

        int prevLevel = uv.getSrsLevel();
        int newLevel;
        int intervalDays;

        if (req.correct()) {
            newLevel = Math.min(4, prevLevel + 1);
            intervalDays = SRS_INTERVAL_DAYS[newLevel];
            uv.setCorrectStreak(uv.getCorrectStreak() + 1);
        } else {
            newLevel = 0;
            intervalDays = 1; // Reset to level 0, review tomorrow
            uv.setCorrectStreak(0);
        }

        Instant now = Instant.now();
        uv.setSrsLevel(newLevel);
        uv.setLastReviewedAt(now);
        uv.setNextReviewAt(now.plus(intervalDays, ChronoUnit.DAYS));
        uv.setTotalReviews(uv.getTotalReviews() + 1);
        uv.setUpdatedAt(now);
        UserVocabulary saved = userVocabRepository.save(uv);

        String mode = (req.mode() != null && !req.mode().isBlank()) ? req.mode() : "FLASHCARD_EN_VI";
        reviewEventRepository.save(new ReviewEvent(saved.getId(), userId, req.correct(), prevLevel, newLevel, mode));
        return toUserDto(saved);
    }

    @Transactional
    public VocabularyDtos.UserVocabularyDto updateSchedule(Long userId, Long userVocabId, VocabularyDtos.UpdateScheduleRequest req) {
        UserVocabulary uv = userVocabRepository.findByIdAndUserId(userVocabId, userId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy mục từ vựng của bạn."));
        uv.setSrsLevel(Math.max(0, Math.min(4, req.srsLevel())));
        if (req.nextReviewAt() != null) {
            uv.setNextReviewAt(req.nextReviewAt());
        }
        uv.setPersonalNote(req.personalNote());
        uv.setUpdatedAt(Instant.now());
        return toUserDto(userVocabRepository.save(uv));
    }

    @Transactional
    public VocabularyDtos.VocabularyDto createByAdmin(VocabularyDtos.CreateVocabularyRequest req) {
        VocabularyEntry entry = new VocabularyEntry();
        entry.setHeadword(req.headword().trim());
        entry.setPartOfSpeech(req.partOfSpeech().trim());
        entry.setIpa(req.ipa());
        entry.setEstimatedLevel(req.estimatedLevel() != null ? req.estimatedLevel() : "B1");
        entry.setStatus(req.status() != null ? req.status().toUpperCase() : "DRAFT");
        entry.setUpdatedAt(Instant.now());

        if (req.topicCodes() != null) {
            for (String code : req.topicCodes()) {
                topicRepository.findByCodeIgnoreCase(code).ifPresent(entry.getTopics()::add);
            }
        }
        if (req.senses() != null) {
            int order = 1;
            for (VocabularyDtos.WordSenseDto s : req.senses()) {
                WordSense ws = new WordSense();
                ws.setVocabulary(entry);
                ws.setSenseOrder(s.senseOrder() != null ? s.senseOrder() : order++);
                ws.setMeaningVi(s.meaningVi());
                ws.setContextNote(s.contextNote());
                ws.setExampleEn(s.exampleEn());
                ws.setCollocations(s.collocations());
                entry.getSenses().add(ws);
            }
        }
        if (req.relations() != null) {
            for (VocabularyDtos.WordRelationDto r : req.relations()) {
                WordRelation wr = new WordRelation();
                wr.setVocabulary(entry);
                wr.setRelationType(r.relationType().toUpperCase());
                wr.setRelatedWord(r.relatedWord());
                wr.setCautionNote(r.cautionNote());
                entry.getRelations().add(wr);
            }
        }
        return toDto(entryRepository.save(entry), false);
    }

    private VocabularyDtos.VocabularyDto toDto(VocabularyEntry e, boolean inMyDeck) {
        return new VocabularyDtos.VocabularyDto(
                e.getId(),
                e.getHeadword(),
                e.getPartOfSpeech(),
                e.getIpa(),
                e.getEstimatedLevel(),
                e.getStatus(),
                e.getTopics().stream().map(Topic::getCode).sorted().toList(),
                e.getSenses().stream()
                        .map(s -> new VocabularyDtos.WordSenseDto(s.getId(), s.getSenseOrder(), s.getMeaningVi(), s.getContextNote(), s.getExampleEn(), s.getCollocations()))
                        .toList(),
                e.getRelations().stream()
                        .map(r -> new VocabularyDtos.WordRelationDto(r.getId(), r.getRelationType(), r.getRelatedWord(), r.getCautionNote()))
                        .toList(),
                inMyDeck
        );
    }

    private VocabularyDtos.UserVocabularyDto toUserDto(UserVocabulary uv) {
        return new VocabularyDtos.UserVocabularyDto(
                uv.getId(),
                toDto(uv.getVocabulary(), true),
                uv.getSrsLevel(),
                uv.getNextReviewAt(),
                uv.getLastReviewedAt(),
                uv.getCorrectStreak(),
                uv.getTotalReviews(),
                uv.getPersonalNote()
        );
    }
}
