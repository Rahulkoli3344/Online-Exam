```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Question Management</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:linear-gradient(135deg,#667eea,#764ba2);
    min-height:100vh;
    padding:20px;
}

.container{
    max-width:800px;
    margin:30px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

h1{
    text-align:center;
    color:#4f46e5;
    margin-bottom:25px;
}

.form-group{
    margin-bottom:15px;
}

label{
    display:block;
    margin-bottom:6px;
    font-weight:bold;
    color:#333;
}

input[type="text"]{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
}

input[type="text"]:focus{
    outline:none;
    border-color:#4f46e5;
    box-shadow:0 0 8px rgba(79,70,229,.3);
}

.btn-container{
    display:grid;
    grid-template-columns:repeat(2,1fr);
    gap:15px;
    margin-top:20px;
}

.btn{
    padding:12px;
    border:none;
    border-radius:8px;
    color:white;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
}

.add{
    background:#10b981;
}

.view{
    background:#3b82f6;
}

.delete{
    background:#ef4444;
}

.update{
    background:#f59e0b;
}

.btn:hover{
    opacity:.9;
    transform:translateY(-2px);
}

.message{
    margin-top:20px;
    text-align:center;
    color:red;
    font-weight:bold;
}

@media(max-width:600px){

    .container{
        padding:20px;
    }

    .btn-container{
        grid-template-columns:1fr;
    }
}

</style>
</head>

<body>

<div class="container">

<h1>Question Management</h1>

<form>

<div class="form-group">
<label>Question Number</label>
<input type="text" name="qno"
       value="${question.qno}"
       placeholder="Enter Question Number">
</div>

<div class="form-group">
<label>Question</label>
<input type="text" name="question"
       value="${question.question}"
       placeholder="Enter Question">
</div>

<div class="form-group">
<label>Option 1</label>
<input type="text" name="option1"
       value="${question.option1}"
       placeholder="Enter Option 1">
</div>

<div class="form-group">
<label>Option 2</label>
<input type="text" name="option2"
       value="${question.option2}"
       placeholder="Enter Option 2">
</div>

<div class="form-group">
<label>Option 3</label>
<input type="text" name="option3"
       value="${question.option3}"
       placeholder="Enter Option 3">
</div>

<div class="form-group">
<label>Option 4</label>
<input type="text" name="option4"
       value="${question.option4}"
       placeholder="Enter Option 4">
</div>

<div class="form-group">
<label>Answer</label>
<input type="text" name="answer"
       value="${question.answer}"
       placeholder="Enter Correct Answer">
</div>

<div class="form-group">
<label>Subject</label>
<input type="text" name="subject"
       value="${question.subject}"
       placeholder="Enter Subject">
</div>

<div class="btn-container">

<input type="submit"
       value="Add Question"
       formaction="addQuestion"
       class="btn add">

<input type="submit"
       value="View Question"
       formaction="viewQuestion"
       class="btn view">

<input type="submit"
       value="Delete Question"
       formaction="deleteQuestion"
       class="btn delete">

<input type="submit"
       value="Update Question"
       formaction="updateQuestion"
       class="btn update">

</div>

</form>

<div class="message">
    ${message}
</div>

</div>

</body>
</html>
