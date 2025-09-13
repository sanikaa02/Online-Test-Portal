<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.util.*" %>
<%@ page import="com.ninfinity.dao.DatabaseConnect" %>
<%@ page import="com.ninfinity.dao.QuestionsDAO" %>
<%@ page import="com.ninfinity.entities.Questions" %>

<%
    // Establish Database Connection
    Connection con = DatabaseConnect.connect();
    QuestionsDAO questionsDAO = new QuestionsDAO(con);

    // Fetch all questions
    ArrayList<Questions> allQuestions = questionsDAO.getAllQuestions();

    // Group questions by subject and difficulty
    Map<String, Map<String, List<Questions>>> groupedQuestions = new HashMap<>();

    for (Questions q : allQuestions) {
        groupedQuestions
            .computeIfAbsent(q.getSubject(), k -> new HashMap<>())
            .computeIfAbsent(q.getDifficulty(), k -> new ArrayList<>())
            .add(q);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>QuizWhiz - Manage Questions</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet" />

    <!-- Custom Styling -->
    <style>
        body {
            background: url('assets/images/bg-masthead.jpg') no-repeat center center fixed;
            background-size: cover;
            font-family: 'Poppins', sans-serif;
            height: 100vh;
            margin: 0;
            display: flex;
            flex-direction: column;
        }

        .wrapper {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .content {
            flex: 1;
            padding: 20px;
        }

        .table-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            margin-bottom: 20px;
        }

        h3, h4 {
            text-align: center;
            color: #007bff;
        }

        .table th {
            background-color: #007bff;
            color: white;
            text-align: center;
        }

        .table td {
            text-align: center;
        }

        .btn-add {
            background-color: #0e1c36;
            color: white;
        }

        .btn-add:hover {
            background-color: #0056b3;
        }

        .btn-delete {
            background-color: #dc3545;
            color: white;
        }

        .btn-delete:hover {
            background-color: #a71d2a;
        }

        .footer {
            background-color: #0e1c36;
            color: white;
            text-align: center;
            padding: 15px;
        }
    </style>
</head>
<body>

    <div class="wrapper">

        <!-- Navbar (Header) -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark w-100">
            <div class="container">
                <a class="navbar-brand" href="index.jsp">
                    <img src="assets/logo.png" alt="QuizWhiz Logo" width="40" height="40" class="d-inline-block align-text-top">
                    QuizWhiz
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link active" href="#">Manage Questions</a></li>
                        <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Content Section -->
        <div class="content">
            <div class="container">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h2 class="text-dark">Manage Questions</h2>
                    <a href="add_question.jsp" class="btn btn-add"><i class="bi bi-plus-circle"></i> Add Question</a>
                </div>

                <% for (Map.Entry<String, Map<String, List<Questions>>> subjectEntry : groupedQuestions.entrySet()) { 
                    String subject = subjectEntry.getKey(); 
                %>
                    <div class="table-container">
                        <h3>Subject: <%= subject %></h3>

                        <% for (Map.Entry<String, List<Questions>> difficultyEntry : subjectEntry.getValue().entrySet()) { 
                            String difficulty = difficultyEntry.getKey();
                            List<Questions> questionsList = difficultyEntry.getValue();
                        %>

                        <h4>Difficulty: <%= difficulty %></h4>
                        <table class="table table-bordered table-striped">
                            <thead>
                                <tr>
                                    <th>Question ID</th>
                                    <th>Question</th>
                                    <th>Option A</th>
                                    <th>Option B</th>
                                    <th>Option C</th>
                                    <th>Option D</th>
                                    <th>Correct Option</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Questions q : questionsList) { %>
                                <tr>
                                    <td><%= q.getQuestionId() %></td>
                                    <td><%= q.getQuestionText() %></td>
                                    <td><%= q.getOptionA() %></td>
                                    <td><%= q.getOptionB() %></td>
                                    <td><%= q.getOptionC() %></td>
                                    <td><%= q.getOptionD() %></td>
                                    <td><%= q.getCorrectOption() %></td>
                                    <td>
                                        <form action="delete_question.jsp" method="post" style="display:inline;">
                                            <input type="hidden" name="question_id" value="<%= q.getQuestionId() %>">
                                            <button type="submit" class="btn btn-delete btn-sm"><i class="bi bi-trash"></i> Delete</button>
                                        </form>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>

                        <% } %> <!-- End difficulty loop -->
                    </div>
                <% } %> <!-- End subject loop -->

            </div>
        </div>

        <!-- Footer -->
        <footer class="footer w-100">
            <div class="container">
                <p>&copy; 2025 QuizWhiz. All Rights Reserved.</p>
            </div>
        </footer>

    </div> <!-- Wrapper End -->

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>