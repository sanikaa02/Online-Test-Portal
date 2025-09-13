<%@page import="java.sql.Connection"%>
<%@page import="com.ninfinity.dao.QuestionsDAO"%>
<%@page import="com.ninfinity.dao.DatabaseConnect"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<jsp:include page="studentHeader.jsp" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Start Scheduled Test</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            justify-content: center;
            align-items: center;
            height: 100vh;
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                        url("assets/img/portfolio/fullsize/studentfinalimg.jpg") no-repeat center center fixed;
            background-size: cover;
            font-family: Arial, sans-serif;
            display: flex;
            flex-direction: column;
        }
        .container {
            width: 450px;
            background: #DED7C7;
            padding: 15px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }
        .btn-custom {
            background-color: #ff9800;
            color: white;
            font-size: 1em;
            padding: 8px;
            border: none;
            width: 100%;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background-color: #e68900;
        }
        .form-control[readonly] {
            background-color: #e9ecef;
            color: #495057;
        }
        .form-label {
            font-weight: bold;
        }
    </style>
</head>
<body>

<%
    // Get connection
    Connection con = DatabaseConnect.connect();

    // Fetch parameters from the previous page
    int studentId = Integer.parseInt(request.getParameter("studentId"));
    String subject = request.getParameter("subject");
    int numQuestions = Integer.parseInt(request.getParameter("numQuestions"));

    // Fetch the difficulty from the DAO
    QuestionsDAO questionsDAO = new QuestionsDAO(con);
    String difficulty = questionsDAO.getDifficulty(studentId, subject, numQuestions);

    if (difficulty == null || difficulty.isEmpty()) {
        difficulty = "Unknown";
    }
%>

<!-- Test Details Form -->
<div class="container">
    <h4 class="text-center text-dark mb-3">Start Your Test</h4>

    <!-- Test Details -->
    <form action="BeginTest" method="post">
        <!-- Hidden Input Fields -->
        <input type="hidden" name="studentId" value="<%= studentId %>">
        <input type="hidden" name="subject" value="<%= subject %>">
        <!-- Corrected to num_questions as expected by the servlet -->
        <input type="hidden" name="num_questions" value="<%= numQuestions %>">
        <input type="hidden" name="difficulty" value="<%= difficulty %>">

        <!-- Display Read-Only Details -->
        <div class="mb-2">
            <label class="form-label">Student ID:</label>
            <input type="text" class="form-control" value="<%= studentId %>" readonly>
        </div>

        <div class="mb-2">
            <label class="form-label">Subject:</label>
            <input type="text" class="form-control" value="<%= subject %>" readonly>
        </div>

        <div class="mb-2">
            <label class="form-label">Number of Questions:</label>
            <input type="text" class="form-control" value="<%= numQuestions %>" readonly>
        </div>

        <div class="mb-2">
            <label class="form-label">Difficulty:</label>
            <input type="text" class="form-control" value="<%= difficulty %>" readonly>
        </div>

        <div class="mb-2">
            <label class="form-label">Time Per Question (seconds):</label>
            <select name="timePerQuestion" class="form-control" required>
                <option value="">-- Choose Time --</option>
                <option value="30">30 Seconds</option>
                <option value="60">60 Seconds</option>
            </select>
        </div>

        <button type="submit" class="btn btn-custom mt-3">Start Test</button>
    </form>
    
</div>



</body>
</html>
