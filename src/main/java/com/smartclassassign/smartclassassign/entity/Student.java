package com.smartclassassign.smartclassassign.entity;

import jakarta.persistence.*;

@Entity
@Table(
        name = "students",
        uniqueConstraints = {
                @UniqueConstraint(name = "uk_student_matricule", columnNames = "matricule"),
                @UniqueConstraint(name = "uk_student_email", columnNames = "email")
        }
)
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 30)
    private String matricule;

    @Column(nullable = false, length = 80)
    private String nom;

    @Column(nullable = false, length = 80)
    private String prenom;

    @Column(nullable = false, length = 120)
    private String email;

    @Column(nullable = false, length = 80)
    private String filiere;

    @Column(nullable = false)
    private Integer semestre;

    public Student() {}

    // --------------------
    // Getters / Setters
    // --------------------
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getMatricule() { return matricule; }
    public void setMatricule(String matricule) { this.matricule = matricule; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getFiliere() { return filiere; }
    public void setFiliere(String filiere) { this.filiere = filiere; }

    public Integer getSemestre() { return semestre; }
    public void setSemestre(Integer semestre) { this.semestre = semestre; }

    // =====================================================
    // Compatibilité (pro) : certains services utilisent "CNE"
    // On mappe CNE <-> matricule (sans changer la DB)
    // =====================================================
    public String getCne() {
        return this.matricule;
    }

    public void setCne(String cne) {
        this.matricule = cne;
    }
}
