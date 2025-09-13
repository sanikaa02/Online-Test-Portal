<%@page import="com.ninfinity.entities.Test"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.ninfinity.dao.DatabaseConnect"%>
<%@page import="com.ninfinity.dao.TestDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Your Scheduled Tests</title>
    <%@include file="bsSupport.jsp"%>
    <style>
        body {
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                        url("assets/img/portfolio/thumbnails/bg-masthead.jpg");
        }
        .container {
            max-width: 95%;
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-top: 30px;
        }
        .test-card {
            width: 85%;
            min-height: 120px;
            border-radius: 12px;
            background: #faebd7;
            padding: 15px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 15px;
            text-align: center;
        }
        .test-header {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 5px;
            color: #5a3e1b;
        }
        .test-info p {
            margin: 3px 0;
            font-weight: 500;
        }
        .btn-custom {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-custom:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

    <%@include file="studentHeader.jsp"%>

    <main>
        <div class="container">
            <h3 class="text-black">Your Scheduled Tests</h3>
            <%
                Integer studentId = (Integer) session.getAttribute("studentId");
                
                if (studentId != null) {
                    TestDAO tdao = new TestDAO(DatabaseConnect.connect());
                    ArrayList<Test> testList = tdao.getScheduledTestsByStudentId(studentId);
                    
                    if (testList.isEmpty()) {
            %>
                        <div class="text-center text-white">
                            <h4>No tests available</h4>
                        </div>
            <%
                    } else {
                        for (Test t : testList) {
            %>
                            <div class="test-card">
                                <div class="test-header">
                                    Test ID: <%= t.getTestId() %> - <%= t.getSubject() %>
                                </div>
                                <div class="test-info">
                                    <p><strong>Number of Questions:</strong> <%= t.getNumQuestions() %></p>
                                    <p><strong>Available From:</strong> <%= t.getAvailableFrom() %></p>
                                    <p><strong>Available Until:</strong> <%= t.getAvailableUntil() %></p>
                                </div>
                                <form action="startScheduledTest.jsp" method="post">
                                    <input type="hidden" name="studentId" value="<%= studentId %>">
                                    <input type="hidden" name="subject" value="<%= t.getSubject() %>">
                                    <input type="hidden" name="numQuestions" value="<%= t.getNumQuestions() %>">
                                    <button type="submit" class="btn-custom">Start Test</button>
                                </form>
                            </div>
            <%
                        }
                    }
                } else {
            %>
                    <div class="text-center text-white">
                        <h4>Session expired or not logged in!</h4>
                    </div>
            <%
                }
            %>
        </div>
    </main>

    <%@include file="footer.jsp"%>

</body>
</html>
