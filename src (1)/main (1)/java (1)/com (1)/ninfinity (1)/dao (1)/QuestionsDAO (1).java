package com.ninfinity.dao;

import java.sql.*;
import java.util.ArrayList;
import com.ninfinity.entities.Questions;

public class QuestionsDAO {
    private Connection con;

    public QuestionsDAO(Connection con) {
        this.con = con;
    }

    // ✅ Get all questions from the database
    public ArrayList<Questions> getAllQuestions() {
        ArrayList<Questions> questionList = new ArrayList<>();
        String query = "SELECT question_id, subject, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty FROM questions";
        try (PreparedStatement pstmt = con.prepareStatement(query);
             ResultSet result = pstmt.executeQuery()) {
             
            while (result.next()) {
                Questions q = new Questions();
                q.setQuestionId(result.getInt("question_id"));
                q.setSubject(result.getString("subject"));
                q.setQuestionText(result.getString("question_text"));
                q.setOptionA(result.getString("option_a"));
                q.setOptionB(result.getString("option_b"));
                q.setOptionC(result.getString("option_c"));
                q.setOptionD(result.getString("option_d"));
                q.setCorrectOption(result.getString("correct_option"));
                q.setDifficulty(result.getString("difficulty"));
                questionList.add(q);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return questionList;
    }

    // ✅ Get difficulty by studentId, subject, and number of questions
    public String getDifficultyByStudentAndSubject(int studentId, String subject, int numQuestions) {
        String difficulty = "Medium"; // Default to Medium
        String query = "SELECT difficulty FROM questions WHERE student_id = ? AND subject = ? LIMIT 1";
        
        try (PreparedStatement pstmt = con.prepareStatement(query)) {
            pstmt.setInt(1, studentId);
            pstmt.setString(2, subject);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                difficulty = rs.getString("difficulty");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return difficulty;
    }

    // ✅ Get questions by subject and difficulty
    public ArrayList<Questions> getQuestionsBySub(String subject, String difficulty) {
        ArrayList<Questions> questionList = new ArrayList<>();
        String query = "SELECT * FROM questions WHERE subject = ? AND difficulty = ?";
        try (PreparedStatement pstmt = con.prepareStatement(query)) {
            pstmt.setString(1, subject);
            pstmt.setString(2, difficulty);
            ResultSet result = pstmt.executeQuery();

            while (result.next()) {
                Questions q = new Questions();
                q.setQuestionId(result.getInt("question_id"));
                q.setSubject(result.getString("subject"));
                q.setQuestionText(result.getString("question_text"));
                q.setOptionA(result.getString("option_a"));
                q.setOptionB(result.getString("option_b"));
                q.setOptionC(result.getString("option_c"));
                q.setOptionD(result.getString("option_d"));
                q.setCorrectOption(result.getString("correct_option"));
                q.setDifficulty(result.getString("difficulty"));
                questionList.add(q);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return questionList;
    }

    // ✅ Get difficulty based on student ID, subject, number of questions, available from, and available until
 // ✅ Get difficulty by studentId, subject, and number of questions
    public String getDifficulty(int studentId, String subject, int numQuestions) {
        String difficulty = "Unknown"; // Default value
        String query = "SELECT difficulty FROM questions WHERE subject = ? LIMIT 1";
        
        try {
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setString(1, subject);
            ResultSet result = pstmt.executeQuery();
            
            if (result.next()) {
                difficulty = result.getString("difficulty");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return difficulty;
    }
 // ✅ Get subject-wise question count by difficulty
    public ArrayList<String[]> getSubjectDifficultyCounts() {
        ArrayList<String[]> subjectDifficultyCounts = new ArrayList<>();
        String query = "SELECT subject, difficulty, COUNT(*) AS question_count FROM questions GROUP BY subject, difficulty";
        
        try (PreparedStatement pstmt = con.prepareStatement(query);
             ResultSet result = pstmt.executeQuery()) {

            while (result.next()) {
                String[] data = new String[3];
                data[0] = result.getString("subject");       // Subject
                data[1] = result.getString("difficulty");    // Difficulty
                data[2] = String.valueOf(result.getInt("question_count")); // Question count
                subjectDifficultyCounts.add(data);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return subjectDifficultyCounts;
    }


}
