package vn.aptisstudy.learning;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "template_versions")
public class TemplateVersion {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "template_id", nullable = false)
    private StudyTemplate template;

    @Column(name = "version_number", nullable = false)
    private Integer versionNumber = 1;

    @Column(name = "structure_vi", nullable = false, columnDefinition = "TEXT")
    private String structureVi;

    @Column(name = "fill_in_frames_en", nullable = false, columnDefinition = "TEXT")
    private String fillInFramesEn;

    @Column(name = "sample_en", nullable = false, columnDefinition = "TEXT")
    private String sampleEn;

    @Column(name = "mistakes_to_avoid_vi", columnDefinition = "TEXT")
    private String mistakesToAvoidVi;

    @Column(name = "personalization_tip_vi", columnDefinition = "TEXT")
    private String personalizationTipVi;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    public Long getId() { return id; }
    public StudyTemplate getTemplate() { return template; }
    public void setTemplate(StudyTemplate template) { this.template = template; }
    public Integer getVersionNumber() { return versionNumber; }
    public void setVersionNumber(Integer versionNumber) { this.versionNumber = versionNumber; }
    public String getStructureVi() { return structureVi; }
    public void setStructureVi(String structureVi) { this.structureVi = structureVi; }
    public String getFillInFramesEn() { return fillInFramesEn; }
    public void setFillInFramesEn(String fillInFramesEn) { this.fillInFramesEn = fillInFramesEn; }
    public String getSampleEn() { return sampleEn; }
    public void setSampleEn(String sampleEn) { this.sampleEn = sampleEn; }
    public String getMistakesToAvoidVi() { return mistakesToAvoidVi; }
    public void setMistakesToAvoidVi(String mistakesToAvoidVi) { this.mistakesToAvoidVi = mistakesToAvoidVi; }
    public String getPersonalizationTipVi() { return personalizationTipVi; }
    public void setPersonalizationTipVi(String personalizationTipVi) { this.personalizationTipVi = personalizationTipVi; }
}
