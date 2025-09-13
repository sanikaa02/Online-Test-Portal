<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.ResultSet" %>
<%@ page import="com.ninfinity.dao.DatabaseConnect" %>

<jsp:include page="studentHeader.jsp" />

<%
    // Establish database connection
    Connection con = DatabaseConnect.connect();

    // Assuming user is logged in and session contains student_id
    int studentId = (session.getAttribute("studentId") != null) ? (int) session.getAttribute("studentId") : 0;

    // Fetch student details from database
    String name = "Unknown", email = "N/A", phone = "N/A", password = "********";
    if (studentId > 0) {
        String query = "SELECT name, email, phone, password FROM students WHERE student_id = ?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, studentId);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            email = rs.getString("email");
            phone = rs.getString("phone");
            password = "********";  // Mask password for security
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>QuizWhiz - Student Profile</title>

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet" />

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        /* Background Image */
        body {
                        background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                        url("assets/img/portfolio/fullsize/studentfinalimg.jpg") no-repeat center center fixed;    
            background-size: cover;
            

            background-size: cover;
            font-family: 'Poppins', sans-serif;
            height: 100vh;
            margin: 0;
            display: flex;
            flex-direction: column;
        }

        .content {
            flex-grow: 1;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .profile-card {
            width: 100%;
            max-width: 500px;
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        .profile-img {
            font-size: 100px;
            color: #0e1c36;
        }

        .profile-details {
            text-align: left;
            margin-top: 15px;
        }

        .profile-details p {
            font-size: 16px;
            margin-bottom: 8px;
        }

        .edit-btn {
            display: inline-block;
            padding: 10px 20px;
            background: #0e1c36;
            color: white;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            margin-top: 15px;
        }

        .edit-btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

    <!-- Profile Section -->
    <div class="content">
        <div class="profile-card">
            <i class="bi bi-person-circle profile-img"></i>  <!-- Student Icon -->
            <h3><%= name %></h3>

            <div class="profile-details">
                <p><i class="bi bi-person-badge"></i> <strong>Student ID:</strong> <%= studentId %></p>
                <p><i class="bi bi-envelope"></i> <strong>Email:</strong> <%= email %></p>
                <p><i class="bi bi-telephone"></i> <strong>Phone:</strong> <%= phone %></p>
                <p>
                    <i class="bi bi-lock"></i> <strong>Password:</strong> 
                    <span id="password">********</span>
                    <i class="bi bi-eye-slash" id="togglePassword" style="cursor: pointer;"></i>
                </p>
            </div>

            <a href="editProfile.jsp" class="edit-btn"><i class="bi bi-pencil-square"></i> Edit Profile</a>
        </div>
    </div>

    <jsp:include page="footer.jsp" />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Password Toggle Script -->
    <script>
        const togglePassword = document.getElementById("togglePassword");
        const passwordField = document.getElementById("password");

        togglePassword.addEventListener("click", function() {
            if (passwordField.textContent === "********") {
                passwordField.textContent = "<%= password %>";
                togglePassword.classList.replace("bi-eye-slash", "bi-eye");
            } else {
                passwordField.textContent = "********";
                togglePassword.classList.replace("bi-eye", "bi-eye-slash");
            }
        });
    </script>

</body>
</html>
