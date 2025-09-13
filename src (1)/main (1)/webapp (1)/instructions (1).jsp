<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Test Instructions</title>
    <%@include file="bsSupport.jsp"%> <!-- Ensure Bootstrap is included -->
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            max-width: 70%;
            margin: auto;
            margin-top: 50px;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }
        .instruction-list {
            list-style-type: decimal;
            font-size: 16px;
            line-height: 1.8;
        }
        .start-btn {
            display: block;
            width: 100%;
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="text-center text-primary">Test Instructions</h2>
        <p class="text-center">Please read the following instructions carefully before starting your test.</p>
        
        <ol class="instruction-list">
            <li>The test consists of multiple-choice questions.</li>
            <li>Each question carries equal marks.</li>
            <li>You cannot go back to a previous question once answered.</li>
            <li>Ensure you have a stable internet connection before starting.</li>
            <li>Do not refresh or close the browser during the test.</li>
            <li>You will be automatically timed based on your selected option (30 sec or 60 sec per question).</li>
            <li>Any form of cheating will result in disqualification.</li>
            <li>Make sure your device has sufficient battery or is connected to a power source.</li>
            <li>Once the test starts, it cannot be paused or restarted.</li>
            <li>Click on the "Proceed" button below when you are ready.</li>
        </ol>
        
        <div class="start-btn">
            <!-- Pass data to startTest.jsp -->
            <form action="startTest.jsp" method="post">
                <input type="hidden" name="student_id" value="<%= request.getAttribute("student_id") %>">
                <input type="hidden" name="subject" value="<%= request.getAttribute("subject") %>">
                <input type="hidden" name="num_questions" value="<%= request.getAttribute("num_questions") %>">
                <input type="hidden" name="timePerQuestion" value="<%= request.getAttribute("timePerQuestion") %>">
                <input type="hidden" name="difficulty" value="<%= request.getAttribute("difficulty") %>">
                <button type="submit" class="btn btn-success btn-lg">Proceed to Test Summary</button>
            </form>
        </div>
    </div>
</body>
</html>
