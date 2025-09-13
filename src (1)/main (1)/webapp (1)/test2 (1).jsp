<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Test Page Layout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            padding: 20px;
        }
        .question-box, .options-box {
            border: 1px solid #ccc;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 20px;
        }
        .options_box{
        	margin-bottom:100px;
        }
        .question-nav-btn {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            text-align: center;
            line-height: 35px;
            border: 1px solid #333;
            cursor: pointer;
            margin: 5px;
        }
        #questionPalette {
            display: none;
            border: 1px solid #ccc;
            padding: 15px;
            margin-top: 20px;
            border-radius: 5px;
            background-color: #f8f8f8;
        }
        .OptionDiv{
         	border: 1px solid #ccc;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 20px;
        	
        }
        .form-check{
        	padding:15px;
        }
        .EndButtons{
        	display:flex;
        	flex-direction:row;
        	gap:40px;
        	width:900px;
        	padding-left:20px;
        }
        
    </style>
</head>
<body>

<!-- ✅ 1. HEADER SECTION -->
<div class="d-flex justify-content-between align-items-center mb-4">
    <h4>Student Name: <span id="studentName">John Doe</span></h4>
    <div>
        <p>Test ID: <span id="testId">TEST123</span></p>
        <p>Subject: <span id="subject">Computer Science</span></p>
    </div>
</div>

<!-- ✅ 2. MAIN CONTENT AREA -->
<div class="d-flex">

    <!-- ✅ Question and Options Area (Left Side) -->
    <div class="flex-grow-1 me-4">
        <!-- Question Box -->
        <div class="question-box">
            <h5>Question will be displayed here</h5>
            <p id="questionText">Lorem ipsum dolor sit amet, consectetur adipiscing elit?</p>
        </div>

        <!-- Options Box -->
        <div class="options-box">
            <form id="optionForm">
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="option" id="optionA" value="A">
                    <label class="form-check-label" for="optionA">Option A</label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="option" id="optionB" value="B">
                    <label class="form-check-label" for="optionB">Option B</label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="option" id="optionC" value="C">
                    <label class="form-check-label" for="optionC">Option C</label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="option" id="optionD" value="D">
                    <label class="form-check-label" for="optionD">Option D</label>
                </div>
            </form>
        </div>
        <div class="EndButtons">
        
		<button class="btn btn-primary w-100 mb-2">Previous</button>
		<button class="btn btn-warning w-100 mb-2">Mark for Review</button>
        <button class="btn btn-secondary w-100 mb-2">Clear Response</button>
        <button class="btn btn-success w-100 mb-2">Save & Next</button>
        <button class="btn btn-warning w-100 mb-2">Next</button>        
        </div>
    </div>

    <!-- ✅ Right Side Buttons and Navigation -->
    <div  class="OptionDiv" style="width: 450px; ,height:100%">
        
       
        <button class="btn btn-info w-100 mb-2" onclick="toggleQuestionPalette()">View Questions</button>

        <!-- ✅ Question Palette (Hidden initially) -->
        <div id="questionPalette">
            <h6>Question Palette</h6>
            <div id="questionNumbers" class="d-flex flex-wrap">
                <!-- Dynamically populated later -->
            </div>
        </div>
    </div>

</div>

<!-- ✅ Script for Question Palette Toggle and Dynamic Population -->
<script>
    function toggleQuestionPalette() {
        const palette = document.getElementById('questionPalette');
        palette.style.display = palette.style.display === 'none' ? 'block' : 'none';
    }

    // Sample logic to load 10 question numbers
    window.onload = function() {
        const totalQuestions = 10;
        const questionContainer = document.getElementById('questionNumbers');
        for (let i = 1; i <= totalQuestions; i++) {
            const btn = document.createElement('div');
            btn.className = 'question-nav-btn';
            btn.textContent = i;
            questionContainer.appendChild(btn);
        }
    }
</script>

</body>
</html>
