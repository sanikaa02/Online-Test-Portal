package com.ninfinity.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import java.sql.Connection;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.ninfinity.dao.StudentDAO;
import com.ninfinity.entities.Student;
import com.ninfinity.dao.DatabaseConnect;

public class LoginValidate extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Admin Login
        if (email.equalsIgnoreCase("arati@gmail.com") && password.equals("4567")) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", "Arati");
            response.sendRedirect("adminDashboard.jsp");
        } else if (email.equalsIgnoreCase("shravni@gmail.com") && password.equals("4567")) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", "Shravni");
            response.sendRedirect("adminDashboard.jsp");
        } else if (email.equalsIgnoreCase("sanika@gmail.com") && password.equals("4567")) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", "Sanika");
            response.sendRedirect("adminDashboard.jsp");
        } else if (email.equalsIgnoreCase("pratham@gmail.com") && password.equals("4567")) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", "Pratham");
            response.sendRedirect("adminDashboard.jsp");
        } 
        // Student Login
        else {
            Connection con = DatabaseConnect.connect();
            if (con == null) {
                System.out.println("Database connection failed!");
            } else {
                System.out.println("Database connected successfully!");
            }

            StudentDAO studentDAO = new StudentDAO(DatabaseConnect.connect());
            Student student = studentDAO.validateStudent(email, password);

            if (student != null) { 
                System.out.println("Student Found: " + student.getName());
                HttpSession session = request.getSession();
                
                // ✅ Set session attributes for student details
                session.setAttribute("studentId", student.getId());
                session.setAttribute("studentName", student.getName());  // Stores student name
                session.setAttribute("studentEmail", student.getEmail()); // Stores student email
                
                response.sendRedirect("studentDashboard.jsp");
            } else {
                System.out.println("Student Login Failed");
                request.setAttribute("errorMessage", "Invalid Email or Password");
                request.getRequestDispatcher("studentLogin.jsp").forward(request, response);
            }
        }
        
        
        
    }
    
    
}
