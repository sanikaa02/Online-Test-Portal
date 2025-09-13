package com.ninfinity.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Timestamp;
import java.util.Calendar;
import java.util.TimeZone;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.ninfinity.dao.DatabaseConnect;
import com.ninfinity.dao.TestDAO;
import com.ninfinity.entities.Test;

public class BeginTest extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // ✅ Correct parameter names fetched - studentId as required
            int studentId = Integer.parseInt(request.getParameter("studentId")); 
            String subject = request.getParameter("subject");
            int numQuestions = Integer.parseInt(request.getParameter("num_questions"));
            int timePerQuestion = Integer.parseInt(request.getParameter("timePerQuestion"));
            String difficulty = request.getParameter("difficulty");

            // Set Calendar to IST
            Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("Asia/Kolkata"));

            // Get current timestamp in IST
            Timestamp availableFrom = new Timestamp(calendar.getTimeInMillis());

            // Add 12 hours for availableUntil
            calendar.add(Calendar.HOUR, 12);
            Timestamp availableUntil = new Timestamp(calendar.getTimeInMillis());

            // If your Test entity uses String timestamps
            String availableFromStr = availableFrom.toString();
            String availableUntilStr = availableUntil.toString();

            // Create Test object
            Test test = new Test(studentId, subject, numQuestions, availableFromStr, availableUntilStr);

            // Save test to database
            Connection con = DatabaseConnect.connect();
            TestDAO testDAO = new TestDAO(con);
            boolean status = testDAO.addTest(test);

            if (status) {
                // ✅ Set attributes for the next JSP
            	HttpSession session = request.getSession(true);
            	session.setAttribute("studentId", studentId);
            	session.setAttribute("difficulty", difficulty);
            	session.setAttribute("timePerQuestion", timePerQuestion);
            	session.setAttribute("num_questions", numQuestions);
            	
            	
                request.setAttribute("studentId", studentId);
                request.setAttribute("subject", subject);
                request.setAttribute("num_questions", numQuestions);
                request.setAttribute("timePerQuestion", timePerQuestion);
                request.setAttribute("difficulty", difficulty);

                // Forward to instructions.jsp
                request.getRequestDispatcher("instructions.jsp").forward(request, response);
            } else {
                response.getWriter().println("Failed to start test");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
