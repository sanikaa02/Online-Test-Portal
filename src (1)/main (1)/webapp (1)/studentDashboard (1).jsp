<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession currentSession = request.getSession(false);
    
    if (currentSession == null || currentSession.getAttribute("studentId") == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    Integer studentId = (Integer) currentSession.getAttribute("studentId");
    String studentName = (String) currentSession.getAttribute("studentName");
    String studentEmail = (String) currentSession.getAttribute("studentEmail");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), url("assets/img/portfolio/thumbnails/bg-masthead.jpg");    
            font-family: Arial, sans-serif;
            transition: margin-left 0.3s ease-in-out;
        }

        .header-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background-color: #5C4D42;
            padding: 10px 20px;
            color: white;
            font-size: 1.3em;
            font-weight: bold;
            width: 100%;
            position: fixed;
            top: 0;
            left: 0;
            z-index: 1000;
        }

        .logo {
            height: 35px;
            width: 35px;
            margin-right: 10px;
        }

        .home-button {
            background-color: #DED7C7;
            color: black;
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            text-decoration: none;
            font-weight: bold;
            font-size: 1em;
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.2);
        }

        .home-button:hover {
            background-color: #A0522D;
            box-shadow: 0 0 8px rgba(0, 0, 0, 0.3);
        }

        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: -250px;
            background: #343a40;
            color: white;
            padding-top: 10px;
            overflow-y: auto;
            z-index: 1000;
            transition: left 0.3s ease-in-out;
        }

        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 15px 20px;
            font-size: 1.1rem;
        }

        .sidebar a:hover {
            background: #495057;
        }

        .sidebar.open {
            left: 0;
        }

        .menu-icon {
            font-size: 2rem;
            cursor: pointer;
            color: white;
            margin-right: 15px;
        }

        .content {
            transition: margin-left 0.3s ease-in-out;
            padding: 20px;
            padding-top : 100px;
        }

        .dashboard {
            margin-top: 20px;
        }

        .box {
            background: white;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            box-shadow: 3px 3px 15px rgba(0, 0, 0, 0.15);
            transition: transform 0.3s ease-in-out;
            cursor: pointer;
        }

        .box:hover {
            transform: translateY(-5px);
        }

        .box i {
            font-size: 2.5rem;
            margin-bottom: 10px;
            color: #343a40;
        }

        .box h4 {
            font-size: 1.2rem;
            font-weight: bold;
            color: #343a40;
        }

        .footer {
            background-color: #5C4D42;
            color: white;
            width: 100%;
            text-align: center;
            padding: 10px 0;
            position: fixed;
            bottom: 0;
            left: 0;
        }

        .social-icons a {
            font-size: 1.5em;
            margin: 0 10px;
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="header-bar">
    <span class="menu-icon" onclick="toggleSidebar()">&#9776;</span>
    <div class="d-flex align-items-center">
        <img src="assets/img/portfolio/thumbnails/logo1.png" alt="QuizWhiz Logo" class="logo">
        <span>QuizWhiz</span>
    </div>
    <span class="mx-auto fw-bold">Welcome, <%= studentName %>!</span>
    <a href="studentHome.html" class="home-button">Home</a>
</div>

<div class="sidebar" id="sidebar" onmouseleave="closeSidebar()">
    <div class="sidebar-header">
        <h2 class="text-center p-3">Student Panel</h2>
    </div>
    <a href="studentHome.html"><i class="fas fa-home"></i> Home</a>
    <a href="studentProfile.jsp"><i class="fas fa-user"></i> Profile</a>
   <!--  <a href="#"><i class="fas fa-book"></i> Courses</a>
    <a href="#"><i class="fas fa-calendar"></i> Schedule</a> -->
    <a href="studentResult.jsp"><i class="fas fa-chart-line"></i> Performance</a>
    <!-- <a href="#"><i class="fas fa-cog"></i> Settings</a> -->
    <form action="Logout" method="POST">
    <button type="submit" style="background: none; border: none; cursor: pointer;">
        <i class="fas fa-sign-out-alt"></i> Logout
    </button>
</form>

</div>

<br><br><br>

<div class="content d-flex align-items-center justify-content-center" id="content" >
    <div class="container dashboard text-center">
        <div class="row g-4 justify-content-center">
            <div class="col-md-4">
                <div class="box" onclick="redirectTo('studentProfile.jsp')">
                    <i class="fas fa-user"></i>
                    <h4>Profile </h4>
                    <p>view profile</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="box" onclick="redirectTo('subjects.jsp')">
                    <i class="fas fa-book"></i>
                    <h4>Subjects</h4>
                    <p>Available Courses</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="box" onclick="redirectTo('sampleQuestions.jsp')">
                    <i class="fas fa-question-circle"></i>
                    <h4>Sample Questions</h4>
                    <p>Practice Materials</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="box" onclick="redirectTo('studentTestList.jsp')">
                    <i class="fas fa-file-alt"></i>
                    <h4>pre-scheduled tests</h4>
                    <p>tests</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="box" onclick="redirectTo('studentScheduleTest.jsp')">
                    <i class="fas fa-calendar-alt"></i>
                    <h4>Schedule Test</h4>
                    <p>Upcoming Assessments</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="box" onclick="redirectTo('takeTest.jsp')">
                    <i class="fas fa-pencil-alt"></i>
                    <h4>Take Test</h4>
                    <p>Active Exams</p>
                </div>
            </div>
        </div>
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

<script>
    function toggleSidebar() {
        document.getElementById("sidebar").classList.toggle("open");
    }

    function closeSidebar() {
        document.getElementById("sidebar").classList.remove("open");
    }

    function redirectTo(page) {
        window.location.href = page;
    }
</script>

</body>
</html>
