package com.ninfinity.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;

public class StudentTestResultsDAO {
    private Connection con;

    public StudentTestResultsDAO(Connection con) {
        this.con = con;
    }

    public boolean saveStudentTestResult(int studentId, int totalQuestions, int correctAnswers, int wrongAnswers, int unattempted, int marks, Timestamp submittedAt) {
        boolean success = false;
        String query = "INSERT INTO student_test_results (student_id, total_questions, correct_answers, wrong_answers, unattempted, marks, submitted_at) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement pstmt = con.prepareStatement(query)) {
            pstmt.setInt(1, studentId);
            pstmt.setInt(2, totalQuestions);
            pstmt.setInt(3, correctAnswers);
            pstmt.setInt(4, wrongAnswers);
            pstmt.setInt(5, unattempted);
            pstmt.setInt(6, marks);  // ✅ Adding marks
            pstmt.setTimestamp(7, submittedAt);  // ✅ Adding timestamp

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                success = true;
                System.out.println("✅ Test result saved for studentId=" + studentId);
            }
        } catch (SQLException e) {
            System.out.println("❌ SQL Error saving test result for studentId=" + studentId);
            e.printStackTrace();
        }
        return success;
    }
}
