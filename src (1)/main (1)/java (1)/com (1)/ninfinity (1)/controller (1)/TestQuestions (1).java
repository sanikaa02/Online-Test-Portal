package com.ninfinity.controller;

import com.ninfinity.dao.QuestionsDAO;
import com.ninfinity.entities.Questions;
import com.ninfinity.dao.DatabaseConnect;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class TestQuestions extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Get parameters from the request
            String subject = request.getParameter("subject");
            String difficulty = request.getParameter("difficulty");

            // Validate and parse numeric inputs
            int numQuestions = parseInteger(request.getParameter("num_questions"), 10); // Default to 10 if not provided
            int timePerQuestion = parseInteger(request.getParameter("timePerQuestion"), 30); // Default to 30 sec/question

            // Calculate total test time
            int totalTime = numQuestions * timePerQuestion;

            // Get database connection
            Connection con = DatabaseConnect.connect();
            QuestionsDAO questionDAO = new QuestionsDAO(con);

            // Fetch questions from database
            List<Questions> allQuestions = questionDAO.getQuestionsBySub(subject, difficulty);

            // Shuffle and select required number of questions
            Collections.shuffle(allQuestions);
            List<Questions> selectedQuestions = new ArrayList<>(allQuestions.subList(0, Math.min(numQuestions, allQuestions.size())));

            // Store selected questions and totalTime in session
            HttpSession session = request.getSession();
            session.setAttribute("questionList", selectedQuestions);
            session.setAttribute("currentQuestionIndex", 0);
            session.setAttribute("totalTime", totalTime);

            // Redirect to test.jsp
            response.sendRedirect("test.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }

    // Utility method to safely parse integers with default value
    private int parseInteger(String param, int defaultValue) {
        try {
            return (param != null && !param.isEmpty()) ? Integer.parseInt(param) : defaultValue;
        } catch (NumberFormatException e) {
            return defaultValue;
        }
    }
}