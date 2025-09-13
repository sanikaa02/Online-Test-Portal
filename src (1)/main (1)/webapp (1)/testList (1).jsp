<%@page import="com.ninfinity.entities.Test"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.ninfinity.dao.DatabaseConnect"%>
<%@page import="com.ninfinity.dao.TestDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Test List</title>
    <%@include file="bsSupport.jsp"%>
    <%@include file="adminHeader.jsp"%>
    <style>
        body {
            background: linear-gradient(to bottom, rgba(92, 77, 66, 0.8) 0%, rgba(92, 77, 66, 0.8) 100%), 
                        url("assets/img/portfolio/thumbnails/bg-masthead.jpg");
        }
        .container {
            max-width: 95%;
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-top: 30px;
        }
        .test-card {
            width: 85%;
            min-height: 120px;
            border-radius: 12px;
            background: #faebd7;
            padding: 15px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 15px;
            text-align: center;
        }
        .test-header {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 5px;
            color: #5a3e1b;
        }
        .test-info p {
            margin: 3px 0;
            font-weight: 500;
        }
        .test-actions {
            margin-top: 10px;
            display: flex;
            justify-content: center;
            width: 100%;
        }
        .btn-custom {
            width: 42%;
            padding: 8px;
            font-size: 14px;
        }
    </style>
    <script>
        function confirmDelete(testId) {
            document.getElementById("deleteTestId").value = testId;
            var deleteModal = new bootstrap.Modal(document.getElementById("confirmDeleteModal"));
            deleteModal.show();
        }
    </script>
</head>
<body>
    <h1 class="text-center text-black">Online Test Portal</h1> 

    <main>
        <div class="container">
            <div class="text-center">
                <h3 class="text-black">Test List</h3> 
            </div>

            <%
                TestDAO tdao = new TestDAO(DatabaseConnect.connect());
                ArrayList<Test> testList = tdao.getAllScheduledTests();
                for (Test t : testList) {
            %>
                <div class="test-card">
                    <div class="test-header">
                        Test ID: <%= t.getTestId() %> - <%= t.getSubject() %>
                    </div>
                    <div class="test-info">
                        <p><strong>Number of Questions:</strong> <%= t.getNumQuestions() %></p>
                        <p><strong>Available From:</strong> <%= t.getAvailableFrom() %></p>
                        <p><strong>Available Until:</strong> <%= t.getAvailableUntil() %></p>
                    </div>
                    <div class="test-actions">
                        <button class="btn btn-danger btn-custom" onclick="confirmDelete(<%= t.getTestId() %>)">Delete Test</button>
                    </div>
                </div>
            <%
                }
            %>
        </div>
    </main>

    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="confirmDeleteModal" tabindex="-1" aria-labelledby="confirmDeleteModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="confirmDeleteModalLabel">Confirm Deletion</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Are you sure you want to delete this test?
                </div>
                <div class="modal-footer">
                    <form action="DeleteScheduledTest" method="post">
                        <input type="hidden" name="test_id" id="deleteTestId">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-danger">Delete</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
<%@include file="footer.jsp"%>
</body>
</html>
