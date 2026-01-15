package com.smartclassassign.smartclassassign.entity;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table(name="student_assignments",
        uniqueConstraints = @UniqueConstraint(name="uk_assignment_student", columnNames="student_id"))
public class StudentAssignment {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(optional=false)
    @JoinColumn(name="student_id", nullable=false)
    private Student student;

    @ManyToOne(optional=false)
    @JoinColumn(name="classgroup_id", nullable=false)
    private ClassGroup classGroup;

    @Column(nullable=false)
    private LocalDateTime assignedAt = LocalDateTime.now();

    public StudentAssignment() {}

    public StudentAssignment(Student student, ClassGroup classGroup) {
        this.student = student;
        this.classGroup = classGroup;
    }

    public Long getId() { return id; }
    public Student getStudent() { return student; }
    public ClassGroup getClassGroup() { return classGroup; }
    public LocalDateTime getAssignedAt() { return assignedAt; }

    public void setId(Long id) { this.id = id; }
    public void setStudent(Student student) { this.student = student; }
    public void setClassGroup(ClassGroup classGroup) { this.classGroup = classGroup; }
    public void setAssignedAt(LocalDateTime assignedAt) { this.assignedAt = assignedAt; }

}
