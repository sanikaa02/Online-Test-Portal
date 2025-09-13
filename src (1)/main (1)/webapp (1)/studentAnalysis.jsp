<%@page import="com.ninfinity.entities.Student"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.ninfinity.dao.DatabaseConnect"%>
<%@page import="com.ninfinity.dao.StudentDAO"%>
<%@page import="java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Student Analysis</title>
    <%@include file="bsSupport.jsp"%>
    <%@include file="adminHeader.jsp"%>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                        url("assets/img/portfolio/thumbnails/bg-masthead.jpg");
            background-color: #f0f0f0;
        }
        .container {
            max-width: 95%;
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-top: 30px;
        }
        .student-card {
            width: 85%;
            min-height: 120px;
            border-radius: 12px;
            background: #faebd7;
            padding: 15px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 15px;
            text-align: center;
            cursor: pointer;
        }
        .student-header {
            font-size: 18px;
            font-weight: bold;
            color: #5a3e1b;
        }
        .student-info p {
            margin: 3px 0;
            font-weight: 500;
        }
        .analysis-container {
            display: none;  /* Initially hidden */
            background: white;
            border-radius: 10px;
            padding: 15px;
            margin-top: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }
        .chart-container {
            width: 100%;
            max-width: 500px;
            margin: auto;
        }
    </style>
</head>
<body>
    <h1 class="text-center">Student Analysis</h1>
    <main>
        <div class="container">
            <div class="text-center">
                <h3>Student List</h3>
            </div>
            <%
                StudentDAO sdao = new StudentDAO(DatabaseConnect.connect());
                ArrayList<Student> studentList = sdao.getAllStudents(); // Fetch students correctly
                for (Student s : studentList) {
                    // Fetching test results for each student
                    Connection con = DatabaseConnect.connect();
                    if (con == null) {
                        out.println("<h3 style='color: red;'>Database connection failed!</h3>");
                        return;
                    }

                    String query = "SELECT id, total_questions, correct_answers, wrong_answers, unattempted, submitted_at FROM student_test_results WHERE student_id = ? ORDER BY submitted_at DESC";
                    PreparedStatement pstmt = con.prepareStatement(query);
                    pstmt.setInt(1, s.getId());
                    ResultSet rs = pstmt.executeQuery();

                    List<Integer> testIds = new ArrayList<>();
                    List<Integer> totalQuestions = new ArrayList<>();
                    List<Integer> correctAnswers = new ArrayList<>();
                    List<Integer> wrongAnswers = new ArrayList<>();
                    List<Integer> unattempted = new ArrayList<>();
                    List<String> submittedAt = new ArrayList<>();

                    while (rs.next()) {
                        testIds.add(rs.getInt("id"));
                        totalQuestions.add(rs.getInt("total_questions"));
                        correctAnswers.add(rs.getInt("correct_answers"));
                        wrongAnswers.add(rs.getInt("wrong_answers"));
                        unattempted.add(rs.getInt("unattempted"));
                        submittedAt.add(rs.getTimestamp("submitted_at").toString());
                    }
                    rs.close();
                    pstmt.close();
                    con.close();
            %>
                <div class="student-card" onclick="toggleAnalysis(<%= s.getId() %>)">
                    <div class="student-header">ID: <%= s.getId() %> - <%= s.getName() %></div>
                    <div class="student-info">
                        <p><strong>Email:</strong> <%= s.getEmail() %></p>
                        <p><strong>Phone:</strong> <%= s.getPhone() %></p>
                    </div>

                    <!-- Test Results Display (Initially hidden) -->
                    <div class="analysis-container" id="analysis<%= s.getId() %>">
                        <h4>Test Results for <%= s.getName() %></h4>
                        <!-- Overall Score Distribution -->
                        <div class="card">
                            <h3>Overall Score Distribution</h3>
                            <div class="chart-container">
                                <canvas id="overallChart<%= s.getId() %>"></canvas>
                            </div>
                        </div>

                        <!-- Individual Test Graphs -->
                        <%
                            for (int i = 0; i < testIds.size(); i++) {
                                int testId = testIds.get(i);
                        %>
                            <div class="card">
                                <h3>Test ID: <%= testId %> (Taken on <%= submittedAt.get(i) %>)</h3>
                                <div class="chart-container">
                                    <canvas id="testChart<%= testId %>_<%= s.getId() %>"></canvas>
                                </div>
                            </div>
                        <%
                            }
                        %>
                    </div>
                </div>

                <script>
                    // Overall Score Distribution Chart (Y-axis limited to 50)
                    var ctxOverall<%= s.getId() %> = document.getElementById('overallChart<%= s.getId() %>').getContext('2d');
                    var overallChart<%= s.getId() %> = new Chart(ctxOverall<%= s.getId() %>, {
                        type: 'bar',
                        data: {
                            labels: <%= testIds %>,
                            datasets: [
                                {
                                    label: 'Correct Answers',
                                    data: <%= correctAnswers %>,
                                    backgroundColor: 'rgba(75, 192, 192, 0.6)',
                                    borderColor: 'rgba(75, 192, 192, 1)',
                                    borderWidth: 1
                                },
                                {
                                    label: 'Wrong Answers',
                                    data: <%= wrongAnswers %>,
                                    backgroundColor: 'rgba(255, 99, 132, 0.6)',
                                    borderColor: 'rgba(255, 99, 132, 1)',
                                    borderWidth: 1
                                },
                                {
                                    label: 'Unattempted',
                                    data: <%= unattempted %>,
                                    backgroundColor: 'rgba(255, 206, 86, 0.6)',
                                    borderColor: 'rgba(255, 206, 86, 1)',
                                    borderWidth: 1
                                }
                            ]
                        },
                        options: {
                            responsive: true,
                            scales: {
                                y: { 
                                    beginAtZero: true, 
                                    max: 50, 
                                    title: { display: true, text: 'Questions' }
                                },
                                x: { title: { display: true, text: 'Test IDs' } }
                            }
                        }
                    });

                    // Individual Test Graphs (Changed from pie to bar charts)
                    <%
                        for (int i = 0; i < testIds.size(); i++) {
                            int testId = testIds.get(i);
                    %>
                    var ctxTest<%= testId %>_<%= s.getId() %> = document.getElementById('testChart<%= testId %>_<%= s.getId() %>').getContext('2d');
                    new Chart(ctxTest<%= testId %>_<%= s.getId() %>, {
                        type: 'bar',
                        data: {
                            labels: ['Correct', 'Wrong', 'Unattempted'],
                            datasets: [{
                                label: 'Test ID <%= testId %>',
                                data: [<%= correctAnswers.get(i) %>, <%= wrongAnswers.get(i) %>, <%= unattempted.get(i) %>],
                                backgroundColor: ['#4CAF50', '#FF6384', '#FFCE56'],
                                borderColor: ['#4CAF50', '#FF6384', '#FFCE56'],
                                borderWidth: 1
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            scales: {
                                y: {
                                    beginAtZero: true,
                                    title: { display: true, text: 'Questions' }
                                },
                                x: { title: { display: true, text: 'Categories' } }
                            }
                        }
                    });
                    <%
                        }
                    %>

                    // Function to toggle analysis visibility
                    function toggleAnalysis(studentId) {
                        var analysisBox = document.getElementById('analysis' + studentId);
                        if (analysisBox.style.display === "none" || analysisBox.style.display === "") {
                            analysisBox.style.display = "block";  // Show the analysis
                        } else {
                            analysisBox.style.display = "none";   // Hide the analysis
                        }
                    }
                </script>
            <% } %>
        </div>
    </main>
</body>
</html>
