<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*" %>

<jsp:include page="studentHeader.jsp" />

<%
    // Get student details from session
    Integer studentId = (Integer) session.getAttribute("studentId");
    String studentName = (String) session.getAttribute("studentName");

    if (studentId == null) {
        response.sendRedirect("login.jsp"); // Redirect if not logged in
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Test Schedule</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        html, body {
            height: 100%;
            display: flex;
            flex-direction: column;
            margin: 0;
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8), rgba(92, 77, 66, 0.8)),
                        url("assets/img/portfolio/fullsize/studentfinalimg.jpg") no-repeat center center fixed;
            background-size: cover;
        }

        .content-wrapper {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .schedule-container {
            max-width: 600px;
            background: #DED7C7;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            margin: 40px auto;
            width: 90%;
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

        .form-control {
            font-size: 0.85em;
            padding: 6px;
        }

        .form-label {
            font-size: 0.9em;
            font-weight: bold;
            margin-bottom: 3px;
        }

        .footer {
            background-color: #5C4D42;
            color: white;
            width: 100%;
            text-align: center;
            padding: 10px 0;
        }

        .social-icons a {
            font-size: 1.5em;
            margin: 0 10px;
            text-decoration: none;
        }
    </style>
</head>

<body>

    <div class="content-wrapper">
        <div class="schedule-container">
            <h4 class="text-center text-dark mb-3">Schedule Test (Student)</h4>
            <form action="AddScheduledTest" method="post">
                
                <!-- Student ID -->
                <div class="mb-3">
                    <label for="student_id_display" class="form-label">Student ID:</label>
                    <input type="number" id="student_id_display" class="form-control" value="<%= studentId %>" readonly>
                    <input type="hidden" name="student_id" value="<%= studentId %>">
                </div>

                <!-- Student Name -->
                <div class="mb-3">
                    <label for="student_name_display" class="form-label">Student Name:</label>
                    <input type="text" id="student_name_display" class="form-control" value="<%= studentName %>" readonly>
                </div>

                <!-- Subject -->
                <div class="mb-3">
                    <label for="subject" class="form-label">Subject:</label>
                    <input type="text" id="subject" name="subject" class="form-control" required>
                </div>

                <!-- Number of Questions -->
                <div class="mb-3">
                    <label for="num_questions" class="form-label">Number of Questions:</label>
                    <input type="number" id="num_questions" name="num_questions" class="form-control" required>
                </div>

                <!-- Available From -->
                <div class="mb-3">
                    <label for="available_from" class="form-label">Available From:</label>
                    <input type="datetime-local" id="available_from" name="available_from" class="form-control" required>
                </div>

                <!-- Available Until -->
                <div class="mb-3">
                    <label for="available_until" class="form-label">Available Until:</label>
                    <input type="datetime-local" id="available_until" name="available_until" class="form-control" readonly required>
                </div>

                <button type="submit" class="btn btn-custom">Schedule Test</button>
            </form>
        </div>
    </div>

    <footer class="footer">
        <div class="container d-flex flex-column align-items-center">
            <div class="social-icons mt-1">
                <a href="https://instagram.com" target="_blank"><i class="bi bi-instagram" style="color: #E1306C;"></i></a>
                <a href="https://linkedin.com" target="_blank"><i class="bi bi-linkedin" style="color: #0A66C2;"></i></a>
                <a href="https://github.com" target="_blank"><i class="bi bi-github" style="color: white;"></i></a>
                <a href="https://twitter.com" target="_blank"><i class="bi bi-twitter" style="color: #1DA1F2;"></i></a>
            </div>
        </div>
    </footer>

    <!-- JavaScript to auto-set 'available until' -->
    <script>
        document.getElementById("available_from").addEventListener("change", function () {
            const fromValue = this.value;
            if (fromValue) {
                const fromDate = new Date(fromValue);
                fromDate.setHours(fromDate.getHours() + 12);
                const offset = fromDate.getTimezoneOffset();
                fromDate.setMinutes(fromDate.getMinutes() - offset); // adjust for local time

                const formatted = fromDate.toISOString().slice(0, 16);
                document.getElementById("available_until").value = formatted;
            }
        });
    </script>

</body>
</html>
