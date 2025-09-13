<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, com.ninfinity.entities.Questions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Test Result</title>
<style>
    body { 
        font-family: Arial, sans-serif; 
        margin: 20px; 
        background-color: #f4e1c1; 
    }

    .container {
        width: 70%; 
        margin: auto; 
        background: white; 
        padding: 20px; 
        border-radius: 10px; 
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    }

    h2, h3, p {
        text-align: center;
        color: #333;
    }

    .card {
        background: #e0e0e0;  /* Darker gray background for cards */
        padding: 15px;
        margin: 10px 0;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);  /* Subtle shadow */
    }

    .progress-container {
        margin: 10px 0;
    }

    .progress {
        height: 20px;
        border-radius: 10px;
        color: white;
        text-align: center;
        line-height: 20px;
        font-weight: bold;
        margin: 5px 0;
    }

    /* Correct Answer Progress Bar */
    .progress.correct {
        background-color: #4CAF50; /* Green */
        color: white;
    }

    /* Wrong Answer Progress Bar */
    .progress.wrong {
        background-color: #f44336; /* Red */
        color: white;
    }

    /* Unattempted Answer Progress Bar */
    .progress.unattempted {
        background-color: #ff9800; /* Orange */
        color: white;
    }

    .collapsible {
        background-color: #007BFF;
        color: white;
        cursor: pointer;
        padding: 10px;
        border: none;
        text-align: center;
        outline: none;
        width: 100%;
        margin: 5px 0;
    }

    .collapsible:hover {
        background-color: #0056b3;
    }

    .content {
        display: none;
        overflow: hidden;
        background-color: #f1f1f1;
        padding: 10px;
        margin-top: 5px;
        border-radius: 5px;
    }

    .button-container {
        text-align: center;
        margin-top: 20px;
    }

    .btn {
        padding: 10px 20px;
        margin: 5px;
        border: none;
        color: white;
        background-color: #007BFF;
        border-radius: 5px;
        cursor: pointer;
    }

    .btn:hover {
        background-color: #0056b3;
    }
</style>


</head>
<body>

<%
    List<Questions> questionList = (List<Questions>) session.getAttribute("questionList");
    List<String> userResponses = (List<String>) session.getAttribute("userResponses");

    int totalQuestions = (int) session.getAttribute("totalQuestions");
    int correct = (int) session.getAttribute("correctCount");
    int wrong = (int) session.getAttribute("wrongCount");
    int unattempted = (int) session.getAttribute("unattemptedCount");
    int marks = (int) session.getAttribute("marks");
    String difficulty = (String) session.getAttribute("difficulty");
    int accuracy = totalQuestions > 0 ? (correct * 100) / totalQuestions : 0;
%>

<div class="container">
    <h2>Test Result</h2>
    <p>Total Marks: <%= marks %></p>
    <p>Difficulty: <%= difficulty %></p>

    <div class="card">
        <h3>Overall Score</h3>
        <div class="progress correct" style="width: <%= accuracy %>%;"><%= accuracy %>%</div>
    </div>

    <div class="card">
        <h3>Correct Answers</h3>
        <div class="progress correct" style="width: <%= (correct * 100) / totalQuestions %>%;">
            <%= correct %> / <%= totalQuestions %>
        </div>
    </div>

    <div class="card">
        <h3>Wrong Answers</h3>
        <div class="progress wrong" style="width: <%= (wrong * 100) / totalQuestions %>%;">
            <%= wrong %> / <%= totalQuestions %>
        </div>
    </div>

    <div class="card">
        <h3>Unattempted</h3>
        <div class="progress unattempted" style="width: <%= (unattempted * 100) / totalQuestions %>%;">
            <%= unattempted %> / <%= totalQuestions %>
        </div>
    </div>

    <button class="collapsible">Question-wise Review</button>
    <div class="content">
        <% for (int i = 0; i < questionList.size(); i++) { %>
            <p><strong>Q<%= (i + 1) %>:</strong> <%= questionList.get(i).getQuestionText() %></p>
            <p><strong>Your Answer:</strong> <%= userResponses.get(i) != null ? userResponses.get(i) : "Unattempted" %></p>
            <p><strong>Correct Answer:</strong> <%= questionList.get(i).getCorrectAnswer() %></p>
            <hr>
        <% } %>
    </div>

    <div class="card button-container">
        <!-- <button class="btn">Download Questions</button>
        <button class="btn">Download Summary</button> -->
       <button class="btn" onclick="downloadCertificate()">Download Certificate</button>

<script>
    function downloadCertificate() {
        let studentName = "<%= session.getAttribute("studentName") != null ? session.getAttribute("studentName") : "John Doe" %>";
        let testName = "<%= session.getAttribute("testName") != null ? session.getAttribute("testName") : "Unknown Test" %>";
        let marks = <%= session.getAttribute("marks") != null ? session.getAttribute("marks") : 0 %>;
        let correct = <%= session.getAttribute("correct") != null ? session.getAttribute("correct") : 0 %>;
        let wrong = <%= session.getAttribute("wrong") != null ? session.getAttribute("wrong") : 0 %>;
        let unattempted = <%= session.getAttribute("unattempted") != null ? session.getAttribute("unattempted") : 0 %>;
        let totalQuestions = <%= session.getAttribute("totalQuestions") != null ? session.getAttribute("totalQuestions") : 0 %>;
        let accuracy = <%= session.getAttribute("accuracy") != null ? session.getAttribute("accuracy") : 0 %>;
        let difficulty = "<%= session.getAttribute("difficulty") != null ? session.getAttribute("difficulty") : "" %>";

        console.log("Student Name:", studentName);
        console.log("Test Name:", testName);
        console.log("Marks:", marks);
        console.log("Correct Answers:", correct);
        console.log("Wrong Answers:", wrong);
        console.log("Unattempted:", unattempted);
        console.log("Total Questions:", totalQuestions);
        console.log("Accuracy:", accuracy);
        console.log("Difficulty:", difficulty);

        let url = "Certificate?" +
            "studentName=" + encodeURIComponent(studentName) +
            "&testName=" + encodeURIComponent(testName) +
            "&marks=" + encodeURIComponent(marks) +
            "&correct=" + encodeURIComponent(correct) +
            "&wrong=" + encodeURIComponent(wrong) +
            "&unattempted=" + encodeURIComponent(unattempted) +
            "&totalQuestions=" + encodeURIComponent(totalQuestions) +
            "&accuracy=" + encodeURIComponent(accuracy) +
            "&difficulty=" + encodeURIComponent(difficulty);

        console.log("Generated URL:", url); // Debug URL before redirection
        window.location.href = url;
    }
</script>





    </div>
</div>

<script>
    var coll = document.querySelector(".collapsible");
    var content = document.querySelector(".content");
    coll.addEventListener("click", function() {
        content.style.display = content.style.display === "block" ? "none" : "block";
        document.body.style.overflow = content.style.display === "block" ? "auto" : "hidden";
    });
</script>

</body>
</html>
