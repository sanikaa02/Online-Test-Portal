package com.ninfinity.dao;

import com.ninfinity.entities.CompletedTest;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CompletedTestsDAO {
    private Connection con;

    public CompletedTestsDAO(Connection con) {
        this.con = con;
    }

    // ✅ Insert a completed test record
    public boolean addCompletedTest(CompletedTest test) {
        boolean success = false;
        String query = "INSERT INTO completed_tests (student_id, question_id, user_response, status, submitted_at) VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement pstmt = con.prepareStatement(query)) {
            pstmt.setInt(1, test.getStudentId());
            pstmt.setInt(2, test.getQuestionId());
            pstmt.setString(3, test.getUserResponse());
            pstmt.setString(4, test.getStatus());
            pstmt.setTimestamp(5, test.getSubmittedAt());

            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                success = true;
                System.out.println("✅ Inserted: StudentID=" + test.getStudentId() + 
                                   ", QuestionID=" + test.getQuestionId() + 
                                   ", Response=" + test.getUserResponse() + 
                                   ", Status=" + test.getStatus());
            } else {
                System.out.println("❌ Insert failed for QuestionID=" + test.getQuestionId());
            }
        } catch (SQLException e) {
            System.out.println("❌ SQL Error inserting QuestionID=" + test.getQuestionId());
            e.printStackTrace();
        }
        return success;
    }

    // ✅ Retrieve all completed tests for a student
    public List<CompletedTest> getCompletedTestsByStudent(int studentId) {
        List<CompletedTest> testList = new ArrayList<>();
        String query = "SELECT * FROM completed_tests WHERE student_id = ?";

        try (PreparedStatement pstmt = con.prepareStatement(query)) {
            pstmt.setInt(1, studentId);
            ResultSet result = pstmt.executeQuery();

            while (result.next()) {
                CompletedTest test = new CompletedTest();
                test.setId(result.getInt("id"));
                test.setStudentId(result.getInt("student_id")); // Fixed column name
                test.setQuestionId(result.getInt("question_id"));
                test.setUserResponse(result.getString("user_response"));
                test.setStatus(result.getString("status"));
                test.setSubmittedAt(result.getTimestamp("submitted_at"));

                testList.add(test);
            }
        } catch (SQLException e) {
            System.out.println("❌ SQL Error retrieving completed tests for StudentID=" + studentId);
            e.printStackTrace();
        }
        return testList;
    }

    // ✅ Optional: Delete completed tests for a student (useful for resets)
    public boolean deleteCompletedTestsByStudent(int studentId) {
        String query = "DELETE FROM completed_tests WHERE student_id = ?";
        try (PreparedStatement pstmt = con.prepareStatement(query)) {
            pstmt.setInt(1, studentId);
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("❌ SQL Error deleting completed tests for StudentID=" + studentId);
            e.printStackTrace();
            return false;
        }
    }
}
