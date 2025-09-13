package com.ninfinity.entities;

public class Test {
    private int testId;
    private int studentId;
    private String subject;
    private int numQuestions;
    private String availableFrom;
    private String availableUntil;

    public Test() {
        super();
    }

    public Test(int testId, int studentId, String subject, int numQuestions, String availableFrom, String availableUntil) {
        this.testId = testId;
        this.studentId = studentId;
        this.subject = subject;
        this.numQuestions = numQuestions;
        this.availableFrom = availableFrom;
        this.availableUntil = availableUntil;
    }

    public int getTestId() {
        return testId;
    }

    public void setTestId(int testId) {
        this.testId = testId;
    }

    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public int getNumQuestions() {
        return numQuestions;
    }

    public void setNumQuestions(int numQuestions) {
        this.numQuestions = numQuestions;
    }

    public String getAvailableFrom() {
        return availableFrom;
    }

    public void setAvailableFrom(String availableFrom) {
        this.availableFrom = availableFrom;
    }

    public String getAvailableUntil() {
        return availableUntil;
    }

    public void setAvailableUntil(String availableUntil) {
        this.availableUntil = availableUntil;
    }

    public Test(int studentId, String subject, int numQuestions, String availableFrom, String availableUntil) {
		super();
		this.studentId = studentId;
		this.subject = subject;
		this.numQuestions = numQuestions;
		this.availableFrom = availableFrom;
		this.availableUntil = availableUntil;
	}

	@Override
    public String toString() {
        return "Test [testId=" + testId + ", studentId=" + studentId + ", subject=" + subject + ", numQuestions=" 
                + numQuestions + ", availableFrom=" + availableFrom + ", availableUntil=" + availableUntil + "]";
    }
}
