<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, java.util.*" %>
<%@ page import="com.ninfinity.dao.DatabaseConnect" %>
<!DOCTYPE html>
<html lang="en">

<head>
<jsp:include page="studentHeader.jsp" />
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test Results</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
        padding-top :60px;
            font-family: Arial, sans-serif; 
            margin: 20px; 
            text-align: center; 
            background: url('2.jpg') no-repeat center center fixed, #f4e1c1; 
            background-size: cover;
            position: relative;
        }
        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(244, 225, 193, 0.7);
            z-index: -1;
        }
        .container { 
            width: 60%; 
            margin: auto; 
            background: white; 
            padding: 20px; 
            border-radius: 10px; 
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            position: relative;
        }
        .logo {
            position: absolute;
            top: 10px;
            left: 10px;
            width: 100px;
        }
        .card {
            background: white;
            padding: 15px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            margin: 20px auto;
            width: 80%; /* Increased the width of pie chart cards */
        }
        .chart-container {
            width: 100%;
            max-width: 500px;
            margin: auto;
        }
    </style>
</head>
<body>
    <!-- <img src="assets/img/portfolio/thumbnails/logo1.png" alt="QuizWhiz Logo" class="logo"> -->

    <div class="container">
        <h2>Your Test Results</h2>

        <%
            HttpSession sessionObj = request.getSession(false);
            if (sessionObj == null || sessionObj.getAttribute("studentId") == null) {
                response.sendRedirect("startTest.jsp");
                return;
            }

            int studentId = (int) sessionObj.getAttribute("studentId");
            Connection con = DatabaseConnect.connect();

            if (con == null) {
                out.println("<h3 style='color: red;'>Database connection failed!</h3>");
                return;
            }

            String query = "SELECT id, total_questions, correct_answers, wrong_answers, unattempted, submitted_at FROM student_test_results WHERE student_id = ? ORDER BY submitted_at DESC";
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, studentId);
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

        <!-- Score Distribution (Overall) -->
        <div class="card">
            <h3>Overall Score Distribution</h3>
            <div class="chart-container">
                <canvas id="overallChart"></canvas>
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
                    <canvas id="testChart<%= testId %>"></canvas>
                </div>
            </div>
        <%
            }
        %>
    </div>

    <script>
        // Overall Score Distribution Chart (Y-axis limited to 50)
        var ctxOverall = document.getElementById('overallChart').getContext('2d');
        var overallChart = new Chart(ctxOverall, {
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
                        max: 50,  // **LIMIT Y-AXIS TO 50 QUESTIONS**
                        title: { display: true, text: 'Questions' }
                    },
                    x: { title: { display: true, text: 'Test IDs' } }
                }
            }
        });

        // Individual Test Graphs (Pie Charts)
        <%
            for (int i = 0; i < testIds.size(); i++) {
                int testId = testIds.get(i);
        %>
        var ctxTest<%= testId %> = document.getElementById('testChart<%= testId %>').getContext('2d');
        new Chart(ctxTest<%= testId %>, {
            type: 'pie',
            data: {
                labels: ['Correct', 'Wrong', 'Unattempted'],
                datasets: [{
                    data: [<%= correctAnswers.get(i) %>, <%= wrongAnswers.get(i) %>, <%= unattempted.get(i) %>],
                    backgroundColor: ['#4CAF50', '#FF6384', '#FFCE56'],
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false
            }
        });
        <%
            }
        %>
    </script>
</body>
</html>
