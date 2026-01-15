package com.smartclassassign.smartclassassign.entity;

import jakarta.persistence.*;

@Entity
@Table(name="users",
        uniqueConstraints = @UniqueConstraint(name="uk_user_username", columnNames="username"))
public class User {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable=false, length=60)
    private String username;

    @Column(nullable=false, length=200, name="password_hash")
    private String passwordHash;

    @Enumerated(EnumType.STRING)
    @Column(nullable=false, length=10)
    private Role role;

    public User() {}

    public User(String username, String passwordHash, Role role) {
        this.username = username;
        this.passwordHash = passwordHash;
        this.role = role;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }

    public Role getRole() { return role; }
    public void setRole(Role role) { this.role = role; }
}
