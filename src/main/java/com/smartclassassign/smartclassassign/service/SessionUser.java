package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.entity.Role;

/**
 * Objet stocké en session => sessionScope.authUser
 */
public class SessionUser {
    private Long id;
    private String username;
    private Role role;

    // Informations pour étudiant/professeur
    private String filiere;
    private Integer semestre;
    private String departement;

    public SessionUser(Long id, String username, Role role) {
        this.id = id;
        this.username = username;
        this.role = role;
    }

    public SessionUser(Long id, String username, Role role, String filiere, Integer semestre) {
        this.id = id;
        this.username = username;
        this.role = role;
        this.filiere = filiere;
        this.semestre = semestre;
    }

    public SessionUser(Long id, String username, Role role, String departement) {
        this.id = id;
        this.username = username;
        this.role = role;
        this.departement = departement;
    }

    public Long getId() { return id; }
    public String getUsername() { return username; }
    public Role getRole() { return role; }
    public String getFiliere() { return filiere; }
    public Integer getSemestre() { return semestre; }
    public String getDepartement() { return departement; }

    public void setFiliere(String filiere) { this.filiere = filiere; }
    public void setSemestre(Integer semestre) { this.semestre = semestre; }
    public void setDepartement(String departement) { this.departement = departement; }
}
