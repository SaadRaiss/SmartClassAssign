package com.smartclassassign.smartclassassign.entity;

import jakarta.persistence.*;

@Entity
@Table(name="rooms",
        uniqueConstraints = @UniqueConstraint(name="uk_room_code", columnNames="code"))
public class Room {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable=false, length=30)
    private String code; // ex: B1-203

    @Column(nullable=false, length=60)
    private String batiment; // ex: B1

    @Column(nullable=false)
    private Integer capacite;

    public Room() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public String getBatiment() { return batiment; }
    public void setBatiment(String batiment) { this.batiment = batiment; }

    public Integer getCapacite() { return capacite; }
    public void setCapacite(Integer capacite) { this.capacite = capacite; }
}
