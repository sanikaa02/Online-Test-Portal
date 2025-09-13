<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Redirecting...</title>
    
    <!-- Redirect after 2 seconds -->
    <meta http-equiv="refresh" content="2;url=studentList.jsp">
    
    <style>
        body {
            background-color: #d3d3d3; /* Grey background */
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 100px;
        }
        h1 {
            color: #333;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #007BFF;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

    <h1>Redirecting to the student list...</h1>
    <p>If you are not redirected, <a href="studentList.jsp">click here</a>.</p>

</body>
</html>
