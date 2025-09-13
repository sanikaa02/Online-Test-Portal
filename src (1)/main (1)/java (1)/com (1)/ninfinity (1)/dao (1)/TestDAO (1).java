package com.ninfinity.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.sql.ResultSet;
import com.ninfinity.entities.Test;

public class TestDAO {
    private Connection con;

    public TestDAO(Connection con) {
        this.con = con;
    }

    // ✅ Method to Add a Test
    public boolean addTest(Test test) {
        boolean success = false;
        String query = "INSERT INTO scheduled_tests (student_id, subject, num_questions, available_from, available_until) VALUES (?, ?, ?, ?, ?)";
        
        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, test.getStudentId());
            pstmt.setString(2, test.getSubject());
            pstmt.setInt(3, test.getNumQuestions());
            pstmt.setString(4, test.getAvailableFrom());
            pstmt.setString(5, test.getAvailableUntil());

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                success = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return success;
    }

    // ✅ Method to Fetch All Scheduled Tests (Fixed `testId` retrieval)
    public ArrayList<Test> getAllScheduledTests() {
        ArrayList<Test> testList = new ArrayList<>();
        String query = "SELECT test_id, student_id, subject, num_questions, available_from, available_until FROM scheduled_tests";
        
        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            ResultSet result = pstmt.executeQuery();

            while (result.next()) {
                Test t = new Test();
                t.setTestId(result.getInt("test_id")); // ✅ Fetching test_id correctly
                t.setStudentId(result.getInt("student_id"));
                t.setSubject(result.getString("subject"));
                t.setNumQuestions(result.getInt("num_questions"));
                t.setAvailableFrom(result.getString("available_from"));
                t.setAvailableUntil(result.getString("available_until"));

                testList.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return testList;
    }

    // ✅ Method to Delete a Test by ID
    public boolean deleteTest(int testId) {
        boolean success = false;
        String query = "DELETE FROM scheduled_tests WHERE test_id = ?";
        
        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, testId);

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                success = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return success;
    }

    // ✅ Method to Fetch a Single Test by ID
    public Test getTestById(int testId) {
        Test test = null;
        String query = "SELECT test_id, student_id, subject, num_questions, available_from, available_until FROM scheduled_tests WHERE test_id = ?";

        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, testId);
            ResultSet result = pstmt.executeQuery();

            if (result.next()) {
                test = new Test();
                test.setTestId(result.getInt("test_id")); // ✅ Fetching test_id
                test.setStudentId(result.getInt("student_id"));
                test.setSubject(result.getString("subject"));
                test.setNumQuestions(result.getInt("num_questions"));
                test.setAvailableFrom(result.getString("available_from"));
                test.setAvailableUntil(result.getString("available_until"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return test;
    }
    
 // ✅ Fetch Scheduled Tests by Student ID
    public ArrayList<Test> getScheduledTestsByStudentId(int studentId) {
        ArrayList<Test> testList = new ArrayList<>();
        String query = "SELECT test_id, student_id, subject, num_questions, available_from, available_until FROM scheduled_tests WHERE student_id = ?";
        
        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, studentId);
            ResultSet result = pstmt.executeQuery();

            while (result.next()) {
                Test t = new Test();
                t.setTestId(result.getInt("test_id"));
                t.setStudentId(result.getInt("student_id"));
                t.setSubject(result.getString("subject"));
                t.setNumQuestions(result.getInt("num_questions"));
                t.setAvailableFrom(result.getString("available_from"));
                t.setAvailableUntil(result.getString("available_until"));
                testList.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return testList;
    }

}
