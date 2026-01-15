package com.smartclassassign.smartclassassign.entity;

import jakarta.persistence.*;

@Entity
@Table(name="class_groups",
        uniqueConstraints = @UniqueConstraint(name="uk_class_code", columnNames="code"))
public class ClassGroup {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable=false, length=40)
    private String code; // ex: BD-S4-A

    @Column(nullable=false, length=80)
    private String filiere;

    @Column(nullable=false)
    private Integer semestre;

    @Column(nullable=false)
    private Integer capacite;

    public ClassGroup() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public String getFiliere() { return filiere; }
    public void setFiliere(String filiere) { this.filiere = filiere; }

    public Integer getSemestre() { return semestre; }
    public void setSemestre(Integer semestre) { this.semestre = semestre; }

    public Integer getCapacite() { return capacite; }
    public void setCapacite(Integer capacite) { this.capacite = capacite; }
}
