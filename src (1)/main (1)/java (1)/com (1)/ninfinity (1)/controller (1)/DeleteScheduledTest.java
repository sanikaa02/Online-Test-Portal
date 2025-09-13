package com.ninfinity.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.ninfinity.dao.DatabaseConnect;
import com.ninfinity.dao.TestDAO;

public class DeleteScheduledTest extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int testId = Integer.parseInt(request.getParameter("test_id"));

        TestDAO testDAO = new TestDAO(DatabaseConnect.connect());
        boolean status = testDAO.deleteTest(testId);

        HttpSession session = request.getSession();
        if (status) {
            session.setAttribute("message", "Test deleted successfully!");
        } else {
            session.setAttribute("error", "Failed to delete test!");
        }

        response.sendRedirect("testList.jsp"); // Reloads the same page
    }
}
