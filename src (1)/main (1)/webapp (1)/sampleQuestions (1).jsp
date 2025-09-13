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

    // Group questions by subject and difficulty (Limited to 10 per difficulty)
    Map<String, Map<String, List<Questions>>> groupedQuestions = new HashMap<>();

    for (Questions q : allQuestions) {
        groupedQuestions
            .computeIfAbsent(q.getSubject(), k -> new HashMap<>())
            .computeIfAbsent(q.getDifficulty(), k -> new ArrayList<>());

        List<Questions> questionsList = groupedQuestions.get(q.getSubject()).get(q.getDifficulty());

        if (questionsList.size() < 10) {
            questionsList.add(q);  // Limit to 10 questions per difficulty
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<style>
        /* Make sure the body fills the full viewport */
        html, body {
            height: 100%;
            display: flex;
            flex-direction: column;
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                        url("assets/img/portfolio/fullsize/studentfinalimg.jpg") no-repeat center center fixed;    
            background-size: cover;
            font-family: Arial, sans-serif;
        }
</style>        
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>Test Portal - Questions</title>
    
    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    
    <!-- Custom CSS -->
    <link href="css/styles.css" rel="stylesheet" />
</head>
<body>

    <!-- Include Student Header -->
    <%@ include file="studentHeader.jsp" %>

    <!-- Main Content -->
   <div class="container my-5" style="padding-top: 60px;">

       

        <% for (Map.Entry<String, Map<String, List<Questions>>> subjectEntry : groupedQuestions.entrySet()) { 
            String subject = subjectEntry.getKey(); 
        %>
            <h3 class="text-primary text-center">Subject: <%= subject %></h3>

            <% for (Map.Entry<String, List<Questions>> difficultyEntry : subjectEntry.getValue().entrySet()) { 
                String difficulty = difficultyEntry.getKey();
                List<Questions> questionsList = difficultyEntry.getValue();
            %>

            <h4 class="text-success text-center">Difficulty: <%= difficulty %> (Showing max 10 questions)</h4>
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>Question ID</th>
                        <th>Question</th>
                        <th>Option A</th>
                        <th>Option B</th>
                        <th>Option C</th>
                        <th>Option D</th>
                        <th>Correct Option</th>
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
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <% } %> <!-- End difficulty loop -->
        <% } %> <!-- End subject loop -->

    </div>

    <!-- Include Footer -->
    <%@ include file="footer.jsp" %>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
