<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Examination Results Dashboard</title>

<style>
    /* Reset and Typography Foundations */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    }

    body {
        background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
        min-height: 100vh;
        color: #f8fafc;
        padding: 40px 15px;
    }

    .results-container {
        max-width: 1000px;
        margin: 0 auto;
        background: #ffffff;
        border-radius: 24px;
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.4);
        padding: 40px;
        color: #1e293b;
    }

    /* Score Header Section */
    .score-banner {
        text-align: center;
        background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
        padding: 30px;
        border-radius: 16px;
        color: #ffffff;
        margin-bottom: 35px;
        box-shadow: 0 10px 20px rgba(29, 78, 216, 0.2);
    }

    .score-banner h1 {
        font-size: 32px;
        font-weight: 800;
        letter-spacing: -0.5px;
    }

    .score-banner span {
        font-size: 40px;
        color: #fef08a;
        display: block;
        margin-top: 5px;
        font-weight: 900;
    }

    /* Section Heading */
    .section-title {
        font-size: 20px;
        color: #0f172a;
        margin-bottom: 15px;
        font-weight: 700;
        border-left: 4px solid #3b82f6;
        padding-left: 12px;
    }

    /* Beautiful Modern Analytics Table */
    .table-responsive {
        width: 100%;
        overflow-x: auto;
        margin-bottom: 35px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        text-align: left;
        font-size: 15px;
    }

    th {
        background-color: #f1f5f9;
        color: #475569;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 13px;
        letter-spacing: 0.5px;
        padding: 16px;
        border-bottom: 2px solid #e2e8f0;
    }

    td {
        padding: 16px;
        border-bottom: 1px solid #e2e8f0;
        color: #334155;
        line-height: 1.5;
    }

    tr:last-child td {
        border-bottom: none;
    }

    /* Contextual Highlight Rows (Correct vs Wrong responses) */
    .row-correct {
        background-color: #f0fdf4 !important;
    }
    .row-correct td {
        color: #14532d;
    }
    .row-correct td:nth-child(3) {
        font-weight: 700;
        color: #15803d;
    }

    .row-wrong {
        background-color: #fef2f2 !important;
    }
    .row-wrong td {
        color: #7f1d1d;
    }
    .row-wrong td:nth-child(3) {
        font-weight: 700;
        color: #b91c1c;
    }

    /* Action Re-attempt Segment */
    .action-box {
        text-align: center;
        background: #f8fafc;
        padding: 30px;
        border-radius: 16px;
        border: 1px solid #e2e8f0;
        margin-bottom: 35px;
    }

    .action-box h2 {
        font-size: 20px;
        color: #1e293b;
        margin-bottom: 15px;
    }

    .btn-retry {
        display: inline-block;
        background: #10b981;
        color: white;
        padding: 12px 30px;
        border-radius: 10px;
        font-weight: 600;
        text-decoration: none;
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        transition: all 0.2s ease;
    }

    .btn-retry:hover {
        background: #059669;
        transform: translateY(-1px);
        box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
    }

    /* Gallery Slideshow Widget Container */
    .slideshow-wrapper {
        text-align: center;
        margin-top: 20px;
    }

    .slideshow-wrapper img {
        border-radius: 16px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        object-fit: cover;
        border: 4px solid #f1f5f9;
        transition: opacity 0.3s ease;
    }

    /* Mobile Responsive Overrides */
    @media (max-width: 768px) {
        .results-container {
            padding: 20px 15px;
        }

        .score-banner h1 {
            font-size: 24px;
        }

        .score-banner span {
            font-size: 32px;
        }

        /* Force table to behave like standard visual blocks for mobile display compatibility */
        table, thead, tbody, th, td, tr { 
            display: block; 
        }
        
        thead tr { 
            position: absolute;
            top: -9999px;
            left: -9999px;
        }
        
        tr { 
            border: 1px solid #e2e8f0; 
            margin-bottom: 15px;
            border-radius: 12px;
            padding: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.02);
        }
        
        td { 
            border: none;
            border-bottom: 1px dashed #e2e8f0; 
            position: relative;
            padding-left: 45% !important; 
            text-align: left;
        }

        td:last-child {
            border-bottom: none;
        }
        
        td:before { 
            position: absolute;
            top: 16px;
            left: 15px;
            width: 40%; 
            padding-right: 10px; 
            white-space: nowrap;
            font-weight: bold;
            color: #64748b;
        }
        
        /* Map original table headers labels cleanly to row values descriptive slots */
        td:nth-of-type(1):before { content: "QNo:"; }
        td:nth-of-type(2):before { content: "Question:"; }
        td:nth-of-type(3):before { content: "Your Answer:"; }
        td:nth-of-type(4):before { content: "Correct Key:"; }
    }
</style>

<script>
var images = ["Image1", "Image2", "Image3", "Image4", "Image5"];
var currentIndex = 0; // Starts clean at zero index array reference
 
function changeImage() {
    var img = document.getElementById("i1");
    if(!img) return;

    currentIndex++;
    if (currentIndex >= images.length) {
        currentIndex = 0;
    }
     
    // Smooth crossfade animation effect wrapper
    img.style.opacity = 0.3;
    setTimeout(function() {
        img.src = "images/" + images[currentIndex] + ".jpg";
        img.style.opacity = 1;
    }, 200);
}

setInterval(changeImage, 3000);
</script>
</head>

<body>

<div class="results-container">

    <div class="score-banner">
        <h1>Examination Session Completed</h1>
        <span>Your Score: ${finalscore} Marks</span>
    </div>

    <div class="section-title">Detailed Response Summary Evaluation</div>

    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th style="width: 80px;">QNo</th>
                    <th>Question Description</th>
                    <th>Submitted Answer</th>
                    <th>Original Answer Key</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="answer" items="${allAnswers}">
                    <tr class="${answer.submittedAnswer eq answer.originalAnswer ? 'row-correct' : 'row-wrong'}">
                        <td><strong>${answer.qno}</strong></td>
                        <td>${answer.question}</td>
                        <td>${answer.submittedAnswer}</td>
                        <td><strong>${answer.originalAnswer}</strong></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
      
    <div class="action-box">
        <h2>Want to attempt the examination session again?</h2>
        <a href="<c:url value='/' />" class="btn-retry">🔄 Return to Portal Login</a>
    </div>
      
    <div class="slideshow-wrapper">
        <img src="images/Image4.jpg" width="280" height="280" id="i1" alt="Portal Gallery Presentation Image">
    </div>

</div>

</body>
</html>