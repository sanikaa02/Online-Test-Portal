<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="studentHeader.jsp" />

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Start Test</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        justify-content: center;
        align-items: center;
        height: 100vh;
        background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                    url("assets/img/portfolio/fullsize/studentfinalimg.jpg") no-repeat center center fixed;    
        background-size: cover;
        font-family: Arial, sans-serif;
        display: flex;
        flex-direction: column;
    }
    .container {
        width: 450px;
        background: #DED7C7;
        padding: 15px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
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
</style>
</head>
<body>

<!-- Compact Test Start Form -->
<div class="container">
    <h4 class="text-center text-dark mb-3">Start Your Test</h4>
    
    <!-- FORM Begins -->
    <form action="BeginTest" method="post">

        <!-- Corrected Hidden Student ID Field -->
        <input type="hidden" name="studentId" value="<%= session.getAttribute("studentId") %>">


        <div class="mb-2">
            <label class="form-label">Select Subject:</label>
            <select name="subject" class="form-control" required>
                <option value="">-- Choose Subject --</option>
                <option value="java">Java</option>
                <option value="c++">C++</option>
                <option value="Aptitude">Aptitude</option>
                <option value="Logical Reasoning">Logical Reasoning</option>
            </select>
        </div>

        <div class="row g-2">
            <div class="col-md-6">
                <label class="form-label">Number of Questions:</label>
                <input type="number" name="num_questions" class="form-control" min="1" max="50" required>
            </div>
            <div class="col-md-6">
                <label class="form-label">Time Per Question:</label>
                <select name="timePerQuestion" class="form-control" required>
                    <option value="">-- Choose Time --</option>
                    <option value="30">30 Seconds</option>
                    <option value="60">60 Seconds</option>
                </select>
            </div>
        </div>

        <div class="mb-2">
            <label class="form-label">Select Difficulty:</label>
            <select name="difficulty" class="form-control" required>
                <option value="">-- Choose Difficulty --</option>
                <option value="easy">Easy</option>
                <option value="medium">Medium</option>
                <option value="hard">Hard</option>
            </select>
        </div>

        <button type="submit" class="btn btn-custom mt-3">Start Test</button>

    </form>
    <!-- FORM Ends -->
</div>

	<%-- <jsp:include page="footer.jsp" /> --%>

</body>
</html>
