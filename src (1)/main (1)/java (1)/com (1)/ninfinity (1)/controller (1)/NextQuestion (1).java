package com.ninfinity.controller;

import com.ninfinity.entities.Questions;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/NextQuestion")
public class NextQuestion extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String action = request.getParameter("action");

        // Get question list and user responses from session
        List<Questions> questionList = (List<Questions>) session.getAttribute("questionList");
        List<String> userResponses = (List<String>) session.getAttribute("userResponses");
        List<Integer> reviewList = (List<Integer>) session.getAttribute("reviewList");

        if (userResponses == null) {
            userResponses = new ArrayList<>(Collections.nCopies(questionList.size(), ""));
        }
        if (reviewList == null) {
            reviewList = new ArrayList<>();
        }

        int questionIndex = Integer.parseInt(request.getParameter("questionIndex"));
        String selectedOption = request.getParameter("answer"); // A/B/C/D

        // Store the actual option text instead of A/B/C/D
        if (selectedOption != null && !selectedOption.isEmpty()) {
            Questions currentQuestion = questionList.get(questionIndex);
            String answerText = "";

            switch (selectedOption) {
                case "A": answerText = currentQuestion.getOptionA(); break;
                case "B": answerText = currentQuestion.getOptionB(); break;
                case "C": answerText = currentQuestion.getOptionC(); break;
                case "D": answerText = currentQuestion.getOptionD(); break;
            }

            // Update the response at the current index
            userResponses.set(questionIndex, answerText);
        }

        // Handle mark for review or clearing responses
        switch (action) {
            case "save_next":
                questionIndex++;
                break;

            case "next":
                questionIndex++;
                break;

            case "mark_review":
                if (!reviewList.contains(questionIndex)) {
                    reviewList.add(questionIndex);
                }
                questionIndex++;
                break;

            case "clear":
                userResponses.set(questionIndex, ""); // Clear the response by setting it to an empty string
                break;
        }

        // Update session attributes
        session.setAttribute("userResponses", userResponses);
        session.setAttribute("reviewList", reviewList);

        // Check if test is finished
        if (questionIndex >= questionList.size()) {
            response.sendRedirect("result.jsp");
        } else {
            session.setAttribute("currentQuestionIndex", questionIndex);
            response.sendRedirect("test.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
