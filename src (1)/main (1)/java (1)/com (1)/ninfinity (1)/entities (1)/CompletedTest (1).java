package com.ninfinity.entities;

import java.sql.Timestamp;

public class CompletedTest {
    private int id;
    private int studentId;
    private int questionId;
    private String userResponse;
    private String status;
    private Timestamp submittedAt;

    // Constructor
    public CompletedTest() {}

    public CompletedTest(int studentId, int questionId, String userResponse, String status, Timestamp submittedAt) {
        this.studentId = studentId;
        this.questionId = questionId;
        this.userResponse = userResponse;
        this.status = status;
        this.submittedAt = submittedAt;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }

    public int getQuestionId() {
        return questionId;
    }

    public void setQuestionId(int questionId) {
        this.questionId = questionId;
    }

    public String getUserResponse() {
        return userResponse;
    }

    public void setUserResponse(String userResponse) {
        this.userResponse = userResponse;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getSubmittedAt() {
        return submittedAt;
    }

    public void setSubmittedAt(Timestamp submittedAt) {
        this.submittedAt = submittedAt;
    }
}
