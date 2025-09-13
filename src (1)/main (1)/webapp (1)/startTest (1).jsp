<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Test Summary</title>
    <%@include file="bsSupport.jsp" %> <!-- Include Bootstrap if needed -->
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            max-width: 500px;
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            margin-top: 50px;
        }
        .summary-box {
            padding: 15px;
            background: #e9ecef;
            border-radius: 8px;
            margin-bottom: 15px;
        }
        .btn-start {
            width: 100%;
        }
        .warning-text {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <div class="container">
        <h2 class="text-center text-primary">Test Summary</h2>
        
        <div class="summary-box">
            <p><strong>Subject:</strong> <%= request.getParameter("subject") %></p>
            <p><strong>Difficulty:</strong> <%= request.getParameter("difficulty") %></p>
            <p><strong>Number of Questions:</strong> <%= request.getParameter("num_questions") %></p>
            <p><strong>Time per Question:</strong> <%= request.getParameter("timePerQuestion") %> seconds</p>

            <%
                // Get input values
                int numQuestions = Integer.parseInt(request.getParameter("num_questions"));
                int timePerQuestion = Integer.parseInt(request.getParameter("timePerQuestion"));
                
                // Calculate total test duration in seconds
                int totalTime = numQuestions * timePerQuestion;
                
                // Convert total time to minutes and seconds
                int minutes = totalTime / 60;
                int seconds = totalTime % 60;

                // Store total time in the session
                session.setAttribute("totalTime", totalTime);
            %>
            <p><strong>Total Time:</strong> <%= String.format("%02d:%02d", minutes, seconds) %> (MM:SS)</p>
        </div>

        <p class="warning-text text-center">Warning: Once you click "Start Test," the test will begin, and the timer will start immediately.</p>

        <!-- Updated Form: Now submits to TestQuestions Servlet -->
        <form action="TestQuestions" method="post">
            <input type="hidden" name="subject" value="<%= request.getParameter("subject") %>">
            <input type="hidden" name="difficulty" value="<%= request.getParameter("difficulty") %>">
            <input type="hidden" name="num_questions" value="<%= request.getParameter("num_questions") %>">
            <input type="hidden" name="timePerQuestion" value="<%= request.getParameter("timePerQuestion") %>">
            <input type="hidden" name="totalTime" value="<%= totalTime %>"> <!-- Added totalTime -->

            <button type="submit" class="btn btn-danger btn-start">Start Test</button>
        </form>

    </div>

</body>
</html>
