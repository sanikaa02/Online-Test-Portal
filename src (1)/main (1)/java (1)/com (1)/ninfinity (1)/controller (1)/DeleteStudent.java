package com.ninfinity.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.ninfinity.dao.DatabaseConnect;
import com.ninfinity.dao.StudentDAO;

public class DeleteStudent extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int studentId = Integer.parseInt(request.getParameter("studentId")); 

            StudentDAO sdao = new StudentDAO(DatabaseConnect.connect());
            sdao.deleteStudent(studentId);

            response.sendRedirect("studentList.jsp"); // Redirect back after deletion
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("errorPage.jsp"); // Redirect if an error occurs
        }
    }
}
