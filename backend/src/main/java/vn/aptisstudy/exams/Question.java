package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "questions")
public class Question {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "group_id")
    private QuestionGroup group;

    @Column(nullable = false, length = 32)
    private String skill;

    @Column(name = "part_number", nullable = false)
    private Integer partNumber = 1;

    @Column(name = "question_type", nullable = false, length = 32)
    private String questionType;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String prompt;

    @Column(name = "payload_json", columnDefinition = "TEXT")
    private String payloadJson;

    @Column(name = "estimated_level", nullable = false, length = 16)
    private String estimatedLevel = "B1";

    @Column(length = 100)
    private String topic;

    @Column(name = "word_limit_min")
    private Integer wordLimitMin;

    @Column(name = "word_limit_max")
    private Integer wordLimitMax;

    @Column(name = "prep_seconds")
    private Integer prepSeconds;

    @Column(name = "speak_seconds")
    private Integer speakSeconds;

    @Column(nullable = false)
    private Integer revision = 1;

    @Column(nullable = false, length = 24)
    private String status = "PUBLISHED";

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt = Instant.now();

    @OneToMany(mappedBy = "question", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("sortOrder ASC")
    private List<QuestionOption> options = new ArrayList<>();

    public Long getId() { return id; }
    public QuestionGroup getGroup() { return group; }
    public void setGroup(QuestionGroup group) { this.group = group; }
    public String getSkill() { return skill; }
    public void setSkill(String skill) { this.skill = skill; }
    public Integer getPartNumber() { return partNumber; }
    public void setPartNumber(Integer partNumber) { this.partNumber = partNumber; }
    public String getQuestionType() { return questionType; }
    public void setQuestionType(String questionType) { this.questionType = questionType; }
    public String getPrompt() { return prompt; }
    public void setPrompt(String prompt) { this.prompt = prompt; }
    public String getPayloadJson() { return payloadJson; }
    public void setPayloadJson(String payloadJson) { this.payloadJson = payloadJson; }
    public String getEstimatedLevel() { return estimatedLevel; }
    public void setEstimatedLevel(String estimatedLevel) { this.estimatedLevel = estimatedLevel; }
    public String getTopic() { return topic; }
    public void setTopic(String topic) { this.topic = topic; }
    public Integer getWordLimitMin() { return wordLimitMin; }
    public void setWordLimitMin(Integer wordLimitMin) { this.wordLimitMin = wordLimitMin; }
    public Integer getWordLimitMax() { return wordLimitMax; }
    public void setWordLimitMax(Integer wordLimitMax) { this.wordLimitMax = wordLimitMax; }
    public Integer getPrepSeconds() { return prepSeconds; }
    public void setPrepSeconds(Integer prepSeconds) { this.prepSeconds = prepSeconds; }
    public Integer getSpeakSeconds() { return speakSeconds; }
    public void setSpeakSeconds(Integer speakSeconds) { this.speakSeconds = speakSeconds; }
    public Integer getRevision() { return revision; }
    public void setRevision(Integer revision) { this.revision = revision; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
    public List<QuestionOption> getOptions() { return options; }
}
