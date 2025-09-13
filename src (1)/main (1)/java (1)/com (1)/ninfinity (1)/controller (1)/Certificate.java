package com.ninfinity.controller;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class Certificate extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get parameters from request
        String studentName = request.getParameter("studentName");
        int marks = Integer.parseInt(request.getParameter("marks"));

        // Get current date
        String currentDate = LocalDate.now().format(DateTimeFormatter.ofPattern("MMMM dd, yyyy"));

        // Set response headers for file download
        response.setContentType("text/html");
        response.setHeader("Content-Disposition", "attachment; filename=certificate.html");

        // Generate certificate HTML
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html lang='en'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
        out.println("<title>Certificate of Achievement - QuizWhiz</title>");
        out.println("<style>");
        out.println("body { font-family: 'Arial', sans-serif; background: #fff9e6; text-align: center; padding: 50px; }");
        out.println(".certificate { width: 800px; background: white; padding: 40px; margin: auto; border: 10px solid gold; box-shadow: 5px 5px 20px rgba(0,0,0,0.2); position: relative; }");
        out.println(".certificate h1 { font-size: 36px; font-weight: bold; color: #333; }");
        out.println(".certificate h2 { font-size: 24px; margin-top: 10px; }");
        out.println(".certificate p { font-size: 18px; margin: 20px 0; }");
        out.println(".certificate .name { font-size: 28px; font-weight: bold; color: #2c3e50; }");
        out.println(".certificate .details { font-size: 20px; margin: 15px 0; }");
        out.println(".certificate .signature { display: flex; justify-content: space-between; margin-top: 50px; }");
        out.println(".certificate .signature div { width: 45%; text-align: center; border-top: 2px solid black; padding-top: 5px; }");
        out.println(".logo { position: absolute; top: 20px; left: 20px; width: 75px; height: auto; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='certificate'>");
        out.println("<img src='assets/img/portfolio/thumbnails/logo1.png' alt='QuizWhiz Logo' class='logo'>");
        out.println("<h1>Certificate of Achievement</h1>");
        out.println("<h2>Presented to</h2>");
        out.println("<p class='name'>" + studentName + "</p>");
        out.println("<p>For successfully completing the quiz</p>");
        out.println("<p class='details'>Score: <strong>" + marks + "</strong></p>");
        out.println("<p>Given this day of <strong>" + currentDate + "</strong></p>");
        out.println("<div class='signature'>");
        out.println("<div><p>Authorized Signatory</p></div>");
        out.println("<div><p>QuizWhiz Team</p></div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");

        out.close();
    }
}
