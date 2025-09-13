package com.ninfinity.controller;

import com.ninfinity.dao.CompletedTestsDAO;
import com.ninfinity.dao.StudentTestResultsDAO;
import com.ninfinity.entities.CompletedTest;
import com.ninfinity.entities.Questions;
import com.ninfinity.dao.DatabaseConnect;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.Timestamp;
import java.util.List;

public class SubmitTest extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("✅ SubmitTest Servlet Called");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("studentId") == null) {
            System.out.println("❌ Session is null or studentId missing. Redirecting...");
            response.sendRedirect("startTest.jsp");
            return;
        }

        Connection con = DatabaseConnect.connect();
        if (con == null) {
            System.out.println("❌ Database connection is NULL. Exiting...");
            response.getWriter().println("Database connection failed!");
            return;
        } else {
            System.out.println("✅ Database connection established.");
        }

        CompletedTestsDAO completedTestsDAO = new CompletedTestsDAO(con);
        StudentTestResultsDAO studentTestResultsDAO = new StudentTestResultsDAO(con);

        // ✅ Safely retrieve session attributes with null checks
        List<Questions> questionList = (List<Questions>) session.getAttribute("questionList");
        List<String> userResponses = (List<String>) session.getAttribute("userResponses");
        
        Integer studentId = (Integer) session.getAttribute("studentId");
        if (studentId == null) {
            System.out.println("❌ studentId not found in session. Redirecting...");
            response.sendRedirect("startTest.jsp");
            return;
        }

        Integer timePerQuestion = (Integer) session.getAttribute("timePerQuestion");
        if (timePerQuestion == null) {
            System.out.println("❌ timePerQuestion not found. Setting default to 60 seconds.");
            timePerQuestion = 60; // Default value
        }

        System.out.println("✅ Retrieved studentId: " + studentId);

        if (questionList == null || questionList.isEmpty() || userResponses == null) {
            System.out.println("❌ Question list or responses missing. Redirecting...");
            response.sendRedirect("startTest.jsp");
            return;
        } else {
            System.out.println("✅ Total Questions: " + questionList.size());
        }

        // ✅ Initialize counters
        int correct = 0, wrong = 0, unattempted = 0, marks = 0;

        // ✅ Iterate through questions and user responses
        for (int i = 0; i < questionList.size(); i++) {
            Questions q = questionList.get(i);
            String userAns = userResponses.get(i) != null ? userResponses.get(i).trim() : "";

            String status;
            if (userAns.isEmpty()) {
                unattempted++;
                status = "Unattempted";
            } else if (userAns.equalsIgnoreCase(q.getCorrectOption())) {
                correct++;
                status = "Correct";
            } else {
                wrong++;
                status = "Incorrect";
            }

            // ✅ Save each question response
            CompletedTest testResult = new CompletedTest(studentId, q.getQuestionId(), userAns, status, new Timestamp(System.currentTimeMillis()));
            completedTestsDAO.addCompletedTest(testResult);
        }

        // ✅ Calculate marks based on time per question
        if (timePerQuestion == 60) {
            marks = correct; // +1 for each correct answer
        } else if (timePerQuestion == 30) {
            marks = correct * 2; // +2 for each correct answer
        }

        System.out.println("✅ Marks calculated: " + marks);

        // ✅ Save overall test result including marks
        Timestamp submittedAt = new Timestamp(System.currentTimeMillis());
        studentTestResultsDAO.saveStudentTestResult(studentId, questionList.size(), correct, wrong, unattempted, marks, submittedAt);

        // ✅ Store results in session for result display
        session.setAttribute("totalQuestions", questionList.size());
        session.setAttribute("correctCount", correct);
        session.setAttribute("wrongCount", wrong);
        session.setAttribute("unattemptedCount", unattempted);
        session.setAttribute("marks", marks);
        session.setAttribute("userResponses", userResponses);


        System.out.println("✅ Test Submission Completed. Redirecting to result.jsp");
        response.sendRedirect("result.jsp");
    }
}
