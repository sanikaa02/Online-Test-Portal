<!-- Header Styles -->
<style>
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

    .nav-buttons {
        display: flex;
        gap: 10px;
    }

    .nav-button {
        background-color: #DED7C7;
        color: black;
        padding: 6px 12px;
        border: none;
        border-radius: 4px;
        text-decoration: none;
        font-weight: bold;
        font-size: 1em;
        box-shadow: 0 0 5px rgba(0, 0, 0, 0.2);
        transition: background-color 0.3s ease, box-shadow 0.3s ease;
    }

    .nav-button:hover {
        background-color: #A0522D;
        box-shadow: 0 0 8px rgba(0, 0, 0, 0.3);
    }
</style>

<!-- Header Section -->
<div class="header-bar">
    <div class="d-flex align-items-center">
        <img src="assets/img/portfolio/thumbnails/logo1.png" alt="QuizWhiz Logo" class="logo">
        <span>QuizWhiz</span>
    </div>
    <span class="mx-auto fw-bold">Hello, Admin!</span>
    <div class="nav-buttons">
        <a href="adminDashboard.jsp" class="nav-button">Home</a>
        <a href="adminDashboard.jsp" class="nav-button">Dashboard</a> 
    </div>
</div>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

</body>
</html>