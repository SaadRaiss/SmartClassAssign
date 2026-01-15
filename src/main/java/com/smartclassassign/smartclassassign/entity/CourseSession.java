package com.smartclassassign.smartclassassign.entity;

import jakarta.persistence.*;

import java.time.DayOfWeek;
import java.time.LocalTime;

/**
 * Séance planifiée: module + salle + jour + heure.
 */
@Entity
@Table(name="course_sessions")
public class CourseSession {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(optional=false)
    @JoinColumn(name = "module_id")
    private CourseModule module;

    @ManyToOne(optional=false)
    @JoinColumn(name = "room_id")
    private Room room;

    @Enumerated(EnumType.STRING)
    @Column(nullable=false, length=10, name="day")
    private DayOfWeek day;

    @Column(nullable=false, name="start_time")
    private LocalTime startTime;

    @Column(nullable=false, name="end_time")
    private LocalTime endTime;

    public CourseSession() {}

    public Long getId() { return id; }
    public CourseModule getModule() { return module; }
    public Room getRoom() { return room; }
    public DayOfWeek getDay() { return day; }
    public LocalTime getStartTime() { return startTime; }
    public LocalTime getEndTime() { return endTime; }

    public void setId(Long id) { this.id = id; }
    public void setModule(CourseModule module) { this.module = module; }
    public void setRoom(Room room) { this.room = room; }
    public void setDay(DayOfWeek day) { this.day = day; }
    public void setStartTime(LocalTime startTime) { this.startTime = startTime; }
    public void setEndTime(LocalTime endTime) { this.endTime = endTime; }
}
