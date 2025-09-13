package com.ninfinity.controller;

import java.io.IOException;
import javax.servlet.ServletException;

import javax.servlet.http.*;

import com.ninfinity.dao.DatabaseConnect;
import com.ninfinity.dao.TestDAO;
import com.ninfinity.entities.Test;


public class AddScheduledTest extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
    	
        int studentId = Integer.parseInt(request.getParameter("student_id"));
        String subject = request.getParameter("subject");
        int numQuestions = Integer.parseInt(request.getParameter("num_questions"));
        String availableFrom = request.getParameter("available_from");
        String availableUntil = request.getParameter("available_until");

        
        Test test = new Test(studentId, subject, numQuestions, availableFrom, availableUntil);

        
        TestDAO testDAO = new TestDAO(DatabaseConnect.connect());
        boolean status = testDAO.addTest(test);

        if (status) {
            response.sendRedirect("scheduleSuccess.jsp");
        } else {
            response.getWriter().println("Failed to schedule test");
        }
    }
}
