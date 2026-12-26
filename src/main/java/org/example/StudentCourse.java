package org.example;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "students_courses")
public class StudentCourse {

    @Id
    public int id;

    public Integer studentId;
    public String courseName;
    public LocalDate startDate;
    public LocalDate endDate;

}