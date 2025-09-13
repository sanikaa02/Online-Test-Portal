<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
    <style>
    body {
        background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                    url("assets/img/portfolio/thumbnails/bg-masthead.jpg") no-repeat center center;    
        background-size: cover;
        height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: space-between;
        margin: 0;
        padding-top: 60px;
        padding-bottom: 60px;
        overflow: hidden;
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
    .content {
        flex: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        width: 100%;
    }
    .card {
        width: 100%;
        max-width: 600px; /* Increased width */
        padding: 10px;
    }
    .profile-image-pic {
        width: 80px; /* Reduced size */
        height: 80px;
        object-fit: cover;
        border-radius: 50%;
    }
    .btn-color {
        background-color: #0e1c36;
        color: #fff;
        font-size: 1em;
        padding: 8px;
    }
    .cardbody-color {
        background: #DED7C7;
    }
    .signup-header {
        font-weight: bold;
        font-size: 1.3em; /* Reduced size */
        color: #5C4D42;
        padding: 5px;
        display: block;
        background: none;
    }
    .form-control {
        font-size: 0.9em; /* Reduced input text size */
        padding: 8px;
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
        margin: 0 10px;
        font-size: 1.8rem; /* Adjusted icon size */
        text-decoration: none;
    }
    </style>
</head>
<body>

    <!-- Fixed Header -->
    <div class="header-bar">
        <div class="d-flex align-items-center">
            <img src="assets/img/portfolio/thumbnails/logo1.png" alt="QuizWhiz Logo" class="logo">
            <span>QuizWhiz</span>
        </div>
        <a href="index.jsp" class="home-button">Home</a>
    </div>

    <div class="content">
        <div class="card">
            <form class="card-body cardbody-color text-center" action="AddStudent" method="post">
                <h2 class="signup-header">Sign Up</h2>
                <hr>
                <img src="assets/img/portfolio/thumbnails/logo1.png" class="profile-image-pic img-thumbnail my-2" alt="profile">
                <div class="mb-2">
                    <input type="text" class="form-control" name="name" placeholder="Full Name" required>
                </div>
                <div class="mb-2">
                    <input type="email" class="form-control" name="email" placeholder="Email" required>
                </div>
                <div class="mb-2">
                    <input type="tel" class="form-control" name="phone" placeholder="Phone Number" required>
                </div>
                <div class="mb-2">
                    <input type="password" class="form-control" name="password" placeholder="Password" required>
                </div>
                <button type="submit" class="btn btn-color px-4 mb-2 w-100">Sign Up</button>
                <div class="form-text text-dark">Already Registered?  
                    <a href="studentLogin.jsp" class="text-dark fw-bold">Login Here</a>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Footer -->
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

</body>
</html>
