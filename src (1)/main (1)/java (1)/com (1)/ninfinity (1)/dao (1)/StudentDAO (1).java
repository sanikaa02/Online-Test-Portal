package com.ninfinity.dao;

import java.sql.*;
import java.util.ArrayList;
import com.ninfinity.entities.Student;

public class StudentDAO {
    private Connection con;

    public StudentDAO(Connection con) {
        this.con = con;
    }

    public ArrayList<Student> getAllStudents() {
        ArrayList<Student> studentList = new ArrayList<Student>();
        String query = "SELECT student_id, name, email, phone, password FROM Students";
        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            ResultSet result = pstmt.executeQuery();
            while (result.next()) {
                Student s = new Student();
                s.setId(result.getInt("student_id"));
                s.setName(result.getString("name"));
                s.setEmail(result.getString("email"));
                s.setPhone(result.getString("phone"));
                s.setPassword(result.getString("password"));

                

                studentList.add(s);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return studentList;
        }
    
    
    
    public boolean addStudent(Student s) {
        boolean success = false;
        String query = "INSERT INTO Students(name, email, phone, password) VALUES (?, ?, ?, ?)";
        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setString(1, s.getName());
            pstmt.setString(2, s.getEmail());
            pstmt.setString(3, s.getPhone());
            pstmt.setString(4, s.getPassword());

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                success = true;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return success;
    }

    public boolean isEmailExists(String email) {
        boolean exists = false;
        try {
            String query = "SELECT * FROM students WHERE email = ?";
            PreparedStatement ps = this.con.prepareStatement(query);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                exists = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return exists;
    } 
    
    public Student validateStudent(String email, String password) {
        Student student = null;
        try {
            String query = "SELECT student_id, name, email FROM students WHERE email = ? AND password = ?";
            PreparedStatement ps = this.con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            
            System.out.println("Executing Query: " + query);
            System.out.println("Email: " + email + " | Password: " + password);

            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                student = new Student();
                student.setId(rs.getInt("student_id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                
                System.out.println("Login Success: " + student.getName());
            } else {
                System.out.println("Login Failed: No matching student found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return student;
    }

    
    public void deleteStudent(int studentId) {
        String query = "DELETE FROM students WHERE student_id = ?";

        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, studentId);
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }


    
    
}
