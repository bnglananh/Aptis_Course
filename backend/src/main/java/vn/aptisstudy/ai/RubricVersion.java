package vn.aptisstudy.ai;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "rubric_versions")
public class RubricVersion {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 64)
    private String code;

    @Column(nullable = false, length = 32)
    private String skill;

    @Column(name = "version_label", nullable = false, length = 32)
    private String versionLabel;

    @Column(name = "criteria_json", nullable = false, columnDefinition = "TEXT")
    private String criteriaJson;

    @Column(nullable = false)
    private boolean active = true;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    public Long getId() { return id; }
    public String getCode() { return code; }
    public String getSkill() { return skill; }
    public String getVersionLabel() { return versionLabel; }
    public String getCriteriaJson() { return criteriaJson; }
    public boolean isActive() { return active; }
}
