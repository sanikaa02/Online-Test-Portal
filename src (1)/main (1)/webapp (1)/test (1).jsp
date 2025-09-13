<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ninfinity.entities.Questions" %>
<!DOCTYPE html>
<html>
<head>
    <title>Online Test</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            padding: 20px;
        }
        .timer-btn {
            position: fixed;
            top: 10px;
            right: 20px;
            background: #ff4d4d;
            color: white;
            font-size: 1em;
            font-weight: bold;
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            display: flex;
            align-items: center;
            gap: 5px;
        }
    </style>

    <%
        Integer numQuestions = (Integer) session.getAttribute("num_questions");
        Integer timePerQuestion = (Integer) session.getAttribute("timePerQuestion");

        if (numQuestions == null) numQuestions = 10;
        if (timePerQuestion == null) timePerQuestion = 1;

        Integer totalTime = numQuestions * timePerQuestion;

        List<Questions> questionList = (List<Questions>) session.getAttribute("questionList");
        int totalQuestions = (questionList != null) ? questionList.size() : 0;

        Integer questionIndex = (Integer) session.getAttribute("currentQuestionIndex");
        if (questionIndex == null) questionIndex = 0;

        List<String> userResponses = (List<String>) session.getAttribute("userResponses");
        if (userResponses == null && questionList != null) {
            userResponses = new ArrayList<>(Collections.nCopies(questionList.size(), ""));
            session.setAttribute("userResponses", userResponses);
        }
    %>
</head>

<body>

<!-- Header -->
<div class="d-flex justify-content-between align-items-center mb-4">
    <h4>Student: <%= session.getAttribute("studentName") != null ? session.getAttribute("studentName") : "John Doe" %></h4>
    <div>
        <p>Subject: <%= session.getAttribute("subject") != null ? session.getAttribute("subject") : "Computer Science" %></p>
        <p>Total Questions: <%= totalQuestions %></p>
    </div>
</div>

<!-- Timer -->
<button class="timer-btn">
    <i class="bi bi-clock"></i> <span id="time-left">00:00</span>
</button>

<div class="row">
    <!-- Left Column: Question Card -->
    <div class="col-lg-8">
        <div class="card mb-4">
            <div class="card-header bg-primary text-white">
                <h5>Question <%= (questionIndex + 1) %>:</h5>
            </div>
            <div class="card-body">
                <%
                    if (questionList != null && questionIndex < questionList.size()) {
                        Questions question = questionList.get(questionIndex);
                        boolean isLastQuestion = (questionIndex == questionList.size() - 1);
                %>
                <p class="fs-5"><%= question.getQuestionText() %></p>

                <!-- Options -->
                <form id="testForm" action="NavigateQuestions" method="post">
                    <input type="hidden" name="questionIndex" value="<%= questionIndex %>">
                    <input type="hidden" id="remainingTimeInput" name="remainingTime" value="">

                    <% for (char option = 'A'; option <= 'D'; option++) { %>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="answer" value="<%= option %>"
                                <%= (userResponses.get(questionIndex) != null && userResponses.get(questionIndex).equals(String.valueOf(option))) ? "checked" : "" %> >
                            <label class="form-check-label">
                                <%= question.getClass().getMethod("getOption" + option).invoke(question) %>
                            </label>
                        </div>
                    <% } %>

                    <!-- Navigation Buttons -->
                    <div class="d-flex gap-3 mt-4">
                        <button type="submit" class="btn btn-primary" name="action" value="previous">Previous</button>
                        <button type="submit" class="btn btn-success" name="action" value="save_next">Save & Next</button>
                        <button type="submit" class="btn btn-secondary" name="action" value="clear_responses">Clear</button>
                        <% if (isLastQuestion) { %>
                            <button type="submit" class="btn btn-danger" formaction="SubmitTest">Submit</button>
                        <% } else { %>
                            <button type="submit" class="btn btn-warning" name="action" value="next">Next</button>
                        <% } %>
                    </div>
                </form>
                <% } %>
            </div>
        </div>
    </div>

    <!-- Right Column: Question Palette -->
    <div class="col-lg-4">
        <div class="card">
            <div class="card-header bg-info text-white">
                <h5>Question Palette</h5>
            </div>
            <div class="card-body d-flex flex-wrap gap-2">
                <% for (int i = 0; i < totalQuestions; i++) { %>
                    <form action="NavigateQuestions" method="post" class="d-inline">
                        <input type="hidden" name="jumpIndex" value="<%= i %>">
                        <input type="hidden" id="remainingTimeJump" name="remainingTime" value="">
                        <button type="submit" class="btn btn-outline-primary" onclick="updateRemainingTime()"><%= (i + 1) %></button>
                    </form>
                <% } %>
            </div>
        </div>
    </div>
</div>

<!-- Timer Script -->
<script>
    const totalSeconds = <%= totalTime %>;
    const timeDisplay = document.getElementById('time-left');

    function formatTime(seconds) {
        const m = Math.floor(seconds / 60);
        const s = seconds % 60;
        return (m < 10 ? '0' : '') + m + ':' + (s < 10 ? '0' : '') + s;
    }

    let remainingTime = sessionStorage.getItem('remainingTime');

    if (remainingTime === null) {
        remainingTime = totalSeconds;
        sessionStorage.setItem('remainingTime', remainingTime);
    } else {
        remainingTime = parseInt(remainingTime);
    }

    function updateTimer() {
        if (remainingTime <= 0) {
            clearInterval(timerInterval);
            alert("Time's up! Your test is being submitted.");
            document.getElementById('finalSubmitForm').submit();
        } else {
            timeDisplay.textContent = formatTime(remainingTime);
            remainingTime--;
            sessionStorage.setItem('remainingTime', remainingTime);
        }
    }

    const timerInterval = setInterval(updateTimer, 1000);

    document.getElementById("testForm").addEventListener("submit", function () {
        document.getElementById("remainingTimeInput").value = remainingTime;
    });

    function updateRemainingTime() {
        document.getElementById("remainingTimeJump").value = remainingTime;
    }
</script>

<form id="finalSubmitForm" action="SubmitTest" method="post"></form>

</body>
</html>
