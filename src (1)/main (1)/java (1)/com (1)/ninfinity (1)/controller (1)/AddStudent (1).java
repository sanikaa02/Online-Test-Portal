package com.ninfinity.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import com.ninfinity.dao.DatabaseConnect;
import com.ninfinity.dao.StudentDAO;
import com.ninfinity.entities.Student;


public class AddStudent extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        Student student = new Student(name, email, phone, password);
        StudentDAO sdao = new StudentDAO(DatabaseConnect.connect());

        HttpSession session = request.getSession();

        if (sdao.isEmailExists(email)) {
            session.setAttribute("error", "Email already exists!");
            response.sendRedirect("studentLogin.jsp");
        } else {
            boolean status = sdao.addStudent(student);
            if (status) {
                session.setAttribute("success", "Signup successful!");
                response.sendRedirect("studentLogin.jsp");
            } else {
            	System.out.println("errorr");
                session.setAttribute("error", "Signup failed! Try again.");
                response.sendRedirect("signUp.jsp");
            }
        }
    }
}
