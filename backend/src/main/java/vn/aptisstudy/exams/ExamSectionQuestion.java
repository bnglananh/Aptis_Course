package vn.aptisstudy.exams;

import jakarta.persistence.*;

@Entity
@Table(name = "exam_section_questions")
public class ExamSectionQuestion {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "section_id", nullable = false)
    private ExamSection section;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;

    @Column(name = "question_revision", nullable = false)
    private Integer questionRevision = 1;

    @Column(name = "sort_order", nullable = false)
    private Integer sortOrder = 1;

    public Long getId() { return id; }
    public ExamSection getSection() { return section; }
    public void setSection(ExamSection section) { this.section = section; }
    public Question getQuestion() { return question; }
    public void setQuestion(Question question) { this.question = question; }
    public Integer getQuestionRevision() { return questionRevision; }
    public void setQuestionRevision(Integer questionRevision) { this.questionRevision = questionRevision; }
    public Integer getSortOrder() { return sortOrder; }
    public void setSortOrder(Integer sortOrder) { this.sortOrder = sortOrder; }
}
