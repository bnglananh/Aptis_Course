package vn.aptisstudy.exams;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "exam_sections")
public class ExamSection {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "exam_version_id", nullable = false)
    private ExamVersion examVersion;

    @Column(name = "part_number", nullable = false)
    private Integer partNumber;

    @Column(nullable = false, length = 255)
    private String title;

    @Column(name = "instructions_vi", columnDefinition = "TEXT")
    private String instructionsVi;

    @Column(name = "duration_minutes")
    private Integer durationMinutes;

    @Column(name = "allow_back_navigation", nullable = false)
    private boolean allowBackNavigation = true;

    @Column(name = "sort_order", nullable = false)
    private Integer sortOrder = 1;

    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL)
    @OrderBy("sortOrder ASC")
    private List<ExamSectionQuestion> sectionQuestions = new ArrayList<>();

    public Long getId() { return id; }
    public ExamVersion getExamVersion() { return examVersion; }
    public void setExamVersion(ExamVersion examVersion) { this.examVersion = examVersion; }
    public Integer getPartNumber() { return partNumber; }
    public void setPartNumber(Integer partNumber) { this.partNumber = partNumber; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getInstructionsVi() { return instructionsVi; }
    public void setInstructionsVi(String instructionsVi) { this.instructionsVi = instructionsVi; }
    public Integer getDurationMinutes() { return durationMinutes; }
    public void setDurationMinutes(Integer durationMinutes) { this.durationMinutes = durationMinutes; }
    public boolean isAllowBackNavigation() { return allowBackNavigation; }
    public void setAllowBackNavigation(boolean allowBackNavigation) { this.allowBackNavigation = allowBackNavigation; }
    public Integer getSortOrder() { return sortOrder; }
    public void setSortOrder(Integer sortOrder) { this.sortOrder = sortOrder; }
    public List<ExamSectionQuestion> getSectionQuestions() { return sectionQuestions; }
}
