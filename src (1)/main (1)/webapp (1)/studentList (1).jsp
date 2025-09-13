<%@page import="com.ninfinity.entities.Student"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.ninfinity.dao.DatabaseConnect"%>
<%@page import="com.ninfinity.dao.StudentDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Scheduled Tests</title>
    <%@include file="bsSupport.jsp"%>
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
        .student-actions {
            margin-top: 10px;
            display: flex;
            justify-content: space-evenly;
            width: 100%;
        }
        .btn-custom {
            width: 30%;
            padding: 5px;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <h1 class="text-center">Online Test Portal</h1>
    <main>
        <div class="container">
            <div class="text-center">
                <h3>Student List</h3>
            </div>
            <%
                StudentDAO sdao = new StudentDAO(DatabaseConnect.connect());
                ArrayList<Student> studentList = sdao.getAllStudents();
                for (Student s : studentList) {
            %>
                <div class="student-card">
                    <div class="student-header">ID: <%= s.getId() %> - <%= s.getName() %></div>
                    <div class="student-info">
                        <p><strong>Email:</strong> <%= s.getEmail() %></p>
                        <p><strong>Phone:</strong> <%= s.getPhone() %></p>
                    </div>
                    <div class="student-actions">
                        <button type="button" class="btn btn-primary btn-custom" onclick="openSchedulePopup(<%= s.getId() %>)">
                            Schedule Test
                        </button>
                        <button type="button" class="btn btn-danger btn-custom" onclick="document.getElementById('deleteForm<%= s.getId() %>').submit();">
                            Delete
                        </button>
                        <form id="deleteForm<%= s.getId() %>" action="DeleteStudent" method="post">
                            <input type="hidden" name="studentId" value="<%= s.getId() %>">
                        </form>
                    </div>
                </div>
            <%
                }
            %>
        </div>
    </main>

    <!-- Bootstrap Modal for Scheduling Test -->
    <div class="modal fade" id="scheduleModal" tabindex="-1" aria-labelledby="scheduleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="scheduleModalLabel">Schedule Test</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action="AddScheduledTest" method="post">
                        <label for="student_id" class="form-label">Student ID:</label>
                        <input type="number" id="student_id" name="student_id" class="form-control" required>
                        <div class="mb-3">
                            <label for="subject" class="form-label">Subject:</label>
                            <input type="text" id="subject" name="subject" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="num_questions" class="form-label">Number Of Questions:</label>
                            <input type="number" id="num_questions" name="num_questions" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="available_from" class="form-label">Available From:</label>
                            <input type="text" id="available_from" name="available_from" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="available_until" class="form-label">Available Until:</label>
                            <input type="text" id="available_until" name="available_until" class="form-control" required>
                        </div>
                        <div class="modal-footer">
                            <button type="submit" class="btn btn-success">Schedule Test</button>
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- JavaScript -->
    <script>
        function openSchedulePopup(studentId) {
            document.getElementById("student_id").value = studentId;
            var myModal = new bootstrap.Modal(document.getElementById('scheduleModal'));
            myModal.show();
        }
    </script>

    <!-- Ensure Bootstrap JS is included for modal functionality -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
