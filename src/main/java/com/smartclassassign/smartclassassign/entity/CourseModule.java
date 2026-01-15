package com.smartclassassign.smartclassassign.entity;

import jakarta.persistence.*;

/**
 * Entité Module (cours).
 */
@Entity
@Table(name = "course_modules",
        uniqueConstraints = {
                @UniqueConstraint(name = "uk_module_code", columnNames = "code")
        })
public class CourseModule {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 30)
    private String code;

    @Column(nullable = false, length = 120)
    private String intitule;

    @Column(nullable = false, length = 80)
    private String filiere;

    @Column(nullable = false)
    private Integer semestre;

    @Column(nullable = false, name = "volume_horaire")
    private Integer volumeHoraire;

    // Enseignant responsable (optionnel)
    @ManyToOne
    @JoinColumn(name = "teacher_id")
    private Teacher teacher;

    public CourseModule() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public String getIntitule() { return intitule; }
    public void setIntitule(String intitule) { this.intitule = intitule; }

    public String getFiliere() { return filiere; }
    public void setFiliere(String filiere) { this.filiere = filiere; }

    public Integer getSemestre() { return semestre; }
    public void setSemestre(Integer semestre) { this.semestre = semestre; }

    public Integer getVolumeHoraire() { return volumeHoraire; }
    public void setVolumeHoraire(Integer volumeHoraire) { this.volumeHoraire = volumeHoraire; }

    public Teacher getTeacher() { return teacher; }
    public void setTeacher(Teacher teacher) { this.teacher = teacher; }
}
