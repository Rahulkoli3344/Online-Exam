<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Online Examination</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:Inter,sans-serif;background:#f4f7fb;color:#172033;min-height:100vh}
.exam-nav{height:70px;background:#fff;border-bottom:1px solid #e5eaf2;padding:0 5%;display:flex;align-items:center;justify-content:space-between;box-shadow:0 2px 12px #0f172a0d}
.brand{display:flex;align-items:center;gap:10px;font-size:19px;font-weight:800}
.brand-icon{width:40px;height:40px;border-radius:11px;display:grid;place-items:center;color:#fff;background:linear-gradient(135deg,#4f46e5,#06b6d4)}
.exam-status{display:flex;align-items:center;gap:8px;color:#64748b;font-size:13px;font-weight:600}
.status-dot{width:9px;height:9px;border-radius:50%;background:#22c55e;box-shadow:0 0 0 4px #dcfce7}

.exam-wrapper{width:92%;max-width:1050px;margin:30px auto}
.progress-area,.exam-card{background:#fff;border:1px solid #e5eaf2;border-radius:18px;box-shadow:0 8px 25px #0f172a0d}
.progress-area{padding:18px 22px;margin-bottom:18px}
.progress-top{display:flex;justify-content:space-between;margin-bottom:10px;font-size:13px;font-weight:700;color:#334155}
.question-number{color:#4f46e5}
.progress-bar{height:7px;background:#eef2f7;border-radius:10px;overflow:hidden}
.progress-fill{height:100%;width:35%;background:linear-gradient(90deg,#4f46e5,#06b6d4);border-radius:10px}

.exam-card{overflow:hidden}
.exam-header{min-height:80px;padding:16px 27px;background:linear-gradient(135deg,#172554,#1e1b4b);color:#fff;display:flex;align-items:center;justify-content:space-between}
.q-info{display:flex;align-items:center;gap:12px}
.q-icon{width:44px;height:44px;border-radius:12px;display:grid;place-items:center;background:#ffffff1c;color:#93c5fd}
.q-title{font-size:12px;color:#cbd5e1;margin-bottom:3px}
.q-number{font-size:16px;font-weight:800}

.timer-display{display:flex;align-items:center;gap:8px;padding:9px 14px;border:1px solid #ffffff20;border-radius:11px;background:#ffffff1a}
.timer-icon{color:#67e8f9}
.timer-label{font-size:11px;color:#cbd5e1}
.timer-display input{width:60px;border:0;outline:0;background:transparent;color:#fff;text-align:center;font:800 17px Inter}
.timer-display.low-time{border-color:#ef4444;background:#ef444426}
.timer-display.low-time input{color:#f87171;animation:blink 1s infinite alternate}
@keyframes blink{to{opacity:.4}}

.exam-body{padding:35px}
.question-label{font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.7px;color:#6366f1;margin-bottom:9px}
.question-box{font-size:20px;font-weight:700;line-height:1.55;margin-bottom:25px}
.options-list{display:grid;gap:12px}
.option-row{min-height:60px;display:flex;align-items:center;gap:14px;padding:13px 17px;border:2px solid #e8edf4;border-radius:13px;background:#fbfcfe;cursor:pointer;transition:.2s}
.option-row:hover{border-color:#a5b4fc;background:#f5f7ff;transform:translateX(3px)}
.option-row.active-selected{border-color:#4f46e5;background:#eef2ff;box-shadow:0 4px 12px #4f46e51a}
.option-row input{display:none}
.option-letter{width:34px;height:34px;flex:none;border-radius:9px;background:#eef2f7;color:#475569;display:grid;place-items:center;font-size:13px;font-weight:800}
.active-selected .option-letter{background:#4f46e5;color:#fff}
.option-text{font-size:14px;line-height:1.5;color:#334155}
.active-selected .option-text{color:#312e81;font-weight:700}

.exam-footer{padding:18px 27px;background:#f8fafc;border-top:1px solid #e8edf4;display:flex;justify-content:space-between;align-items:center}
.btn{height:43px;padding:0 17px;border:0;border-radius:10px;font:600 13px Inter;cursor:pointer;transition:.2s}
.btn-prev-next{background:#fff;color:#334155;border:1px solid #dbe2ea;margin-left:6px}
.btn-prev-next:hover{background:#eef2ff;border-color:#a5b4fc;color:#4338ca}
.btn-submit{background:#fee2e2;color:#dc2626}
.btn-submit:hover{background:#ef4444;color:#fff}
.btn i{margin:0 3px}

@media(max-width:700px){
.exam-nav{padding:0 18px}.exam-status{display:none}.exam-wrapper{width:94%;margin:20px auto}
.exam-header{padding:15px 18px}.exam-body{padding:25px 18px}.exam-footer{padding:15px 18px}
.question-box{font-size:18px}.timer-label{display:none}
}
@media(max-width:480px){
.brand{font-size:16px}.brand-icon{width:35px;height:35px}
.exam-header{flex-direction:column;align-items:flex-start;gap:12px}
.timer-display{width:100%;justify-content:center}.progress-area{padding:15px}
.exam-footer{flex-direction:column-reverse;gap:12px}.exam-footer>div{width:100%;display:flex}
.btn{flex:1}.btn-submit{width:100%}
}
</style>

<script>
function sendData(r){
    let x=new XMLHttpRequest(),
        q=document.getElementById("hiddenQno").value,
        question=document.getElementById("hiddenQuestion").value;
    x.open("GET","saveResponse?qno="+encodeURIComponent(q)+"&submittedAnswer="+encodeURIComponent(r.value)+"&question="+encodeURIComponent(question),true);
    x.send();
}

function selectOption(el){
    document.querySelectorAll(".option-row").forEach(e=>e.classList.remove("active-selected"));
    el.classList.add("active-selected");
    let r=el.querySelector("input");
    r.checked=true;
    sendData(r);
}

function syncSavedResponse(){
    let prev=document.getElementById("hiddenPrevAns").value.trim();
    if(!prev)return;
    document.querySelectorAll(".option-row").forEach(row=>{
        let r=row.querySelector("input");
        if(r.value.trim()===prev){
            row.classList.add("active-selected");
            r.checked=true;
        }
    });
}

function trackTimer(){
    let x=new XMLHttpRequest();
    x.onload=function(){
        let t=parseInt(x.responseText,10);
        if(isNaN(t))return;
        document.getElementById("timerClock").value=
            String(Math.floor(t/60)).padStart(2,"0")+":"+String(t%60).padStart(2,"0");
        if(t<30)document.getElementById("timerContainer").classList.add("low-time");
        if(t<=0){
            alert("Time limit reached! Saving inputs...");
            location.href="endexam";
        }
    };
    x.open("GET","getRemainingTime",true);
    x.send();
}
setInterval(trackTimer,1000);
</script>
</head>

<body onload="syncSavedResponse()">

<header class="exam-nav">
    <div class="brand">
        <div class="brand-icon"><i class="fa-solid fa-graduation-cap"></i></div>
        Exam<span style="color:#4f46e5">Secure</span>
    </div>
    <div class="exam-status"><span class="status-dot"></span>Examination in progress</div>
</header>

<main class="exam-wrapper">

    <div class="progress-area">
        <div class="progress-top">
            <span>Examination Progress</span>
            <span class="question-number">Question ${question.qno}</span>
        </div>
        <div class="progress-bar"><div class="progress-fill"></div></div>
    </div>

    <div class="exam-card">
        <form action="#" method="POST">

            <div class="exam-header">
                <div class="q-info">
                    <div class="q-icon"><i class="fa-solid fa-circle-question"></i></div>
                    <div>
                        <div class="q-title">Current Question</div>
                        <div class="q-number">Question ${question.qno}</div>
                    </div>
                </div>

                <div class="timer-display" id="timerContainer">
                    <i class="fa-regular fa-clock timer-icon"></i>
                    <span class="timer-label">Time Remaining</span>
                    <input id="timerClock" type="text" readonly value="--:--">
                </div>
            </div>

            <div class="exam-body">

                <input type="hidden" id="hiddenQno" value="${question.qno}">
                <input type="hidden" id="hiddenQuestion" value="${question.question}">
                <input type="hidden" id="hiddenPrevAns" value="${previousAnswer}">

                <div class="question-label">
                    <i class="fa-solid fa-list-check"></i> Choose the correct answer
                </div>

                <div class="question-box">${question.question}</div>

                <div class="options-list">

                    <div class="option-row" onclick="selectOption(this)">
                        <input type="radio" name="option" value="${question.option1}">
                        <div class="option-letter">A</div>
                        <span class="option-text">${question.option1}</span>
                    </div>

                    <div class="option-row" onclick="selectOption(this)">
                        <input type="radio" name="option" value="${question.option2}">
                        <div class="option-letter">B</div>
                        <span class="option-text">${question.option2}</span>
                    </div>

                    <div class="option-row" onclick="selectOption(this)">
                        <input type="radio" name="option" value="${question.option3}">
                        <div class="option-letter">C</div>
                        <span class="option-text">${question.option3}</span>
                    </div>

                    <div class="option-row" onclick="selectOption(this)">
                        <input type="radio" name="option" value="${question.option4}">
                        <div class="option-letter">D</div>
                        <span class="option-text">${question.option4}</span>
                    </div>

                </div>
            </div>

            <div class="exam-footer">

                <button type="submit" formaction="endexam" class="btn btn-submit">
                    <i class="fa-solid fa-stop"></i> End Exam
                </button>

                <div>
                    <button type="submit" formaction="previous" class="btn btn-prev-next">
                        <i class="fa-solid fa-arrow-left"></i> Previous
                    </button>

                    <button type="submit" formaction="next" class="btn btn-prev-next">
                        Next <i class="fa-solid fa-arrow-right"></i>
                    </button>
                </div>

            </div>

        </form>
    </div>

</main>

</body>
</html>