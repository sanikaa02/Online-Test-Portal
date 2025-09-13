package com.ninfinity.helper;

import com.ninfinity.dao.DatabaseConnect;

/*
 * public class Test { public static void main(String[] args) {
 * DatabaseConnect.connect(); }
 * 
 * }
 */
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

public class Test extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        PrintWriter out = response.getWriter();
        if (DatabaseConnect.connect() != null) {
            out.println("Database Connected Successfully");
        } else {
            out.println("Database Connection Failed");
        }
    }
}