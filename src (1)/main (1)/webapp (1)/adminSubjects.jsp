<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="java.sql.Connection, java.util.ArrayList" %>
<%@ page import="com.ninfinity.dao.DatabaseConnect, com.ninfinity.dao.QuestionsDAO" %>

<%
    // Establish database connection
    Connection con = DatabaseConnect.connect();
    QuestionsDAO qdao = new QuestionsDAO(con);

    // Fetch subject-wise question count by difficulty
    ArrayList<String[]> subjectDifficultyCounts = qdao.getSubjectDifficultyCounts();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Subjects and Question Count</title>
    
    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
    
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Merriweather+Sans:400,700" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css?family=Merriweather:400,300,300italic,400italic,700,700italic" rel="stylesheet" />
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    
    <!-- Custom CSS -->
    <style>
        /* Ensure full-page layout */
        html, body {
            height: 100%;
            display: flex;
            flex-direction: column;
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                        url("assets/img/portfolio/fullsize/studentfinalimg.jpg") no-repeat center center fixed;    
            background-size: cover;
            font-family: Arial, sans-serif;
        }

        /* Push footer to the bottom */
        .content-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        /* Container Styling */
        .container {
            width: 90%;
            max-width: 800px;
            background: rgba(255, 255, 255, 0.9);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        /* Table Styling */
        .table {
            background: white;
            border-radius: 8px;
            overflow: hidden;
        }

        th, td {
            text-align: center;
            padding: 10px;
        }

        th {
            background-color: #0e1c36;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        /* Footer should always be at the bottom */
        .footer {
            background-color: #0e1c36;
            color: white;
            text-align: center;
            padding: 15px;
            font-size: 14px;
            width: 100%;
            position: relative;
            bottom: 0;
        }
    </style>
</head>
<body>

    <!-- Include Header -->
    <%@ include file="adminHeader.jsp" %>

    <!-- Main Content -->
    <div class="content-wrapper">
        <div class="container my-5">
            <h2 class="text-center">Subjects and Available Questions</h2>

            <% if (subjectDifficultyCounts.isEmpty()) { %>
                <p class="text-center text-danger">No questions found.</p>
            <% } else { %>
                <table class="table table-bordered table-striped">
                    <thead class="table-dark">
                        <tr>
                            <th>Subject</th>
                            <th>Difficulty</th>
                            <th>Number of Questions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (String[] data : subjectDifficultyCounts) { %>
                            <tr>
                                <td><%= data[0] %></td> <!-- Subject -->
                                <td><%= data[1] %></td> <!-- Difficulty -->
                                <td><%= data[2] %></td> <!-- Question Count -->
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>

        </div>
    </div>

    <!-- Include Footer -->
    <%@ include file="footer.jsp" %>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>