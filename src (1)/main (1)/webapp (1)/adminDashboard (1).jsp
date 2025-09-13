<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard</title>
<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
body {
    background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), url("assets/img/portfolio/thumbnails/bg-masthead.jpg");
    font-family: Arial, sans-serif;
    transition: margin-left 0.3s ease-in-out;
}
/* Sidebar */
.sidebar {
    width: 250px;
    height: 100vh;
    position: fixed;
    top: 0;
    left: -250px;
    background: #343a40;
    color: white;
    padding-top: 10px;
    transition: left 0.3s ease-in-out;
    z-index: 1000;
}
.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 15px 20px;
    font-size: 1.1rem;
}
.sidebar a i {
    margin-right: 10px;
}
.sidebar a:hover {
    background: #495057;
}
.sidebar.open {
    left: 0;
}
/* Content */
.content {
    transition: margin-left 0.3s ease-in-out;
    padding: 20px;
}
/* Header */
.header {
    background: #212529;
    color: white;
    padding: 15px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.8rem;
    font-weight: bold;
    position: relative;
}
.menu-btn {
    font-size: 1.5rem;
    color: white;
    background: transparent;
    border: none;
    cursor: pointer;
    position: absolute;
    left: 15px;
}
/* Overlay */
.overlay {
    display: none;
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.5);
    z-index: 999;
}
.overlay.show {
    display: block;
}
/* Dashboard Boxes */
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
.box p {
    font-size: 1rem;
    font-weight: bold;
    color: #6c757d;
}
</style>
</head>
<body>

    <!-- Overlay -->
    <div class="overlay" id="overlay" onclick="toggleSidebar()"></div>

    <!-- Sidebar -->
    <div class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <h2 class="text-center p-3">Admin Panel</h2>
        </div>
        <a href="#"><i class="fas fa-tachometer-alt"></i> Dashboard</a> 
        <a href="#"><i class="fas fa-users"></i> Manage Users</a> 
        <a href="#"><i class="fas fa-file-alt"></i> Reports</a> 
        <a href="#"><i class="fas fa-cog"></i> Settings</a> 
        <form action="Logout" method="POST">
    <button type="submit" style="background: none; border: none; cursor: pointer;">
        <i class="fas fa-sign-out-alt"></i> Logout
    </button>
</form>

    </div>

    <!-- Top Navbar -->
    <div class="header">
        <button class="menu-btn" onclick="toggleSidebar()">
            <i class="fas fa-bars"></i>
        </button>
        <h1 align="center">Admin Dashboard</h1>
    </div>
    <br>
    <br>
    <br>

    <!-- Content Area -->
    <div class="content" id="content">
        <div class="container dashboard">
            <div class="row g-4">
                <div class="col-md-4">
                    <a href="adminScheduleTest.jsp" class="text-decoration-none">
                        <div class="box">
                            <i class="fas fa-plus-circle"></i>
                            <br>
                            <h4>Schedule Test</h4>
                            <br>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="defaultTest.jsp" class="text-decoration-none">
                        <div class="box">
                            <i class="fas fa-users"></i>
                            <h4>Default Test</h4>
                            <p>5000</p>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="studentList.jsp" class="text-decoration-none">
                        <div class="box">
                            <i class="fas fa-user-plus"></i>
                            <h4>Student List</h4>
                            <p>10</p>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="testList.jsp" class="text-decoration-none">
                        <div class="box">
                            <i class="fas fa-server"></i>
                            <h4>Test List</h4>
                            <p>15</p>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="adminSubjects.jsp" class="text-decoration-none">
                        <div class="box">
                            <i class="fas fa-list-check"></i>
                            <h4>Subjects</h4>
                            <p>85%</p>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="studentAnalysis.jsp" class="text-decoration-none">
                        <div class="box">
                            <i class="fas fa-exclamation-triangle"></i>
                            <h4>Test Analysis</h4>
                            <p>3</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- JavaScript -->
    <script>
        function toggleSidebar() {
            var sidebar = document.getElementById("sidebar");
            var overlay = document.getElementById("overlay");

            if (sidebar.classList.contains("open")) {
                sidebar.classList.remove("open");
                overlay.classList.remove("show");
            } else {
                sidebar.classList.add("open");
                overlay.classList.add("show");
            }
        }
    </script>

</body>
</html>
