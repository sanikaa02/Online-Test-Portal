package com.ninfinity.controller;

import java.io.IOException;
import java.util.Collections;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class NavigateQuestions extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<String> userResponses = (List<String>) session.getAttribute("userResponses");
        List<?> questionList = (List<?>) session.getAttribute("questionList");

        Integer currentQuestionIndex = (Integer) session.getAttribute("currentQuestionIndex");
        if (currentQuestionIndex == null) currentQuestionIndex = 0;

     // Store remaining time from request to session if available
        String remainingTimeStr = request.getParameter("remainingTime");
        if (remainingTimeStr != null && !remainingTimeStr.isEmpty()) {
            try {
                int remainingTime = Integer.parseInt(remainingTimeStr);
                session.setAttribute("remainingTime", remainingTime);
            } catch (NumberFormatException e) {
                System.err.println("Invalid remaining time: " + remainingTimeStr);
            }
        }


        String action = request.getParameter("action");
        String selectedAnswer = request.getParameter("answer");

        if (userResponses == null || userResponses.size() < questionList.size()) {
            userResponses = new java.util.ArrayList<>(Collections.nCopies(questionList.size(), ""));
            session.setAttribute("userResponses", userResponses);
        }

        String jumpIndexStr = request.getParameter("jumpIndex");
        if (jumpIndexStr != null) {
            try {
                int jumpIndex = Integer.parseInt(jumpIndexStr);
                if (jumpIndex >= 0 && jumpIndex < questionList.size()) {
                    currentQuestionIndex = jumpIndex;
                }
            } catch (NumberFormatException e) {
                System.err.println("Invalid jump index: " + jumpIndexStr);
            }
        }

        if (selectedAnswer != null) {
            userResponses.set(currentQuestionIndex, selectedAnswer);
            session.setAttribute("userResponses", userResponses);
        }

        if ("previous".equals(action) && currentQuestionIndex > 0) {
            currentQuestionIndex--;
        } else if ("save_next".equals(action)) {
            if (currentQuestionIndex < questionList.size() - 1) {
                currentQuestionIndex++;
            }
        } else if ("clear_responses".equals(action)) {
            userResponses.set(currentQuestionIndex, "");
            session.setAttribute("userResponses", userResponses);
        } else if ("next".equals(action) && currentQuestionIndex < questionList.size() - 1) {
            currentQuestionIndex++;
        }

        session.setAttribute("currentQuestionIndex", currentQuestionIndex);
        response.sendRedirect("test.jsp");
    }
}