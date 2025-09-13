package com.ninfinity.entities;

public class Questions {
	
    private int questionId;
    private String subject;
    private String questionText;
    private String optionA;
    private String optionB;
    private String optionC;
    private String optionD;
    private String correctOption;
    private String difficulty;
	public int getQuestionId() {
		return questionId;
	}
	public void setQuestionId(int questionId) {
		this.questionId = questionId;
	}
	public String getSubject() {
		return subject;
	}
	public void setSubject(String subject) {
		this.subject = subject;
	}
	public String getQuestionText() {
		return questionText;
	}
	public void setQuestionText(String questionText) {
		this.questionText = questionText;
	}
	public String getOptionA() {
		return optionA;
	}
	public void setOptionA(String optionA) {
		this.optionA = optionA;
	}
	public String getOptionB() {
		return optionB;
	}
	public void setOptionB(String optionB) {
		this.optionB = optionB;
	}
	public String getOptionC() {
		return optionC;
	}
	public void setOptionC(String optionC) {
		this.optionC = optionC;
	}
	public String getOptionD() {
		return optionD;
	}
	public void setOptionD(String optionD) {
		this.optionD = optionD;
	}
	public String getCorrectOption() {
		return correctOption;
	}
	public void setCorrectOption(String correctOption) {
		this.correctOption = correctOption;
	}
	public String getDifficulty() {
		return difficulty;
	}
	public void setDifficulty(String difficulty) {
		this.difficulty = difficulty;
	}
	public Questions() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Questions(int questionId, String subject, String questionText, String optionA, String optionB,
			String optionC, String optionD, String correctOption, String difficulty) {
		super();
		this.questionId = questionId;
		this.subject = subject;
		this.questionText = questionText;
		this.optionA = optionA;
		this.optionB = optionB;
		this.optionC = optionC;
		this.optionD = optionD;
		this.correctOption = correctOption;
		this.difficulty = difficulty;
	}
	public Questions(int questionId, String questionText, String optionA, String optionB, String optionC,
			String optionD) {
		super();
		this.questionId = questionId;
		this.questionText = questionText;
		this.optionA = optionA;
		this.optionB = optionB;
		this.optionC = optionC;
		this.optionD = optionD;
	}
	public String getCorrectAnswer() {
	    
	    switch (this.correctOption) {
	        case "A": return this.optionA;
	        case "B": return this.optionB;
	        case "C": return this.optionC;
	        case "D": return this.optionD;
	        default: return "";
	    }
	}
	public String getOptionText(String option) {
	    switch(option.toUpperCase()) {
	        case "A": return this.getOptionA();
	        case "B": return this.getOptionB();
	        case "C": return this.getOptionC();
	        case "D": return this.getOptionD();
	        default: return "Unknown";
	    }
	}

    
    

}
