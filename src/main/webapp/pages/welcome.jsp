<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<title>Online Examination Portal</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
*{margin:0;padding:0;box-sizing:border-box}
body{
    min-height:100vh;font-family:Inter,sans-serif;display:flex;
    align-items:center;justify-content:center;overflow:hidden;
    background:linear-gradient(135deg,rgba(7,12,35,.92),rgba(20,30,70,.88)),
    url('images/wp2940034-login-wallpaper.jpg') center/cover fixed;
    position:relative
}
body:before,body:after{
    content:"";position:absolute;border-radius:50%;filter:blur(120px);
    animation:float 7s ease-in-out infinite
}
body:before{
    width:420px;height:420px;background:#6366f1;opacity:.35;
    top:-150px;left:-120px
}
body:after{
    width:400px;height:400px;background:#06b6d4;opacity:.25;
    bottom:-150px;right:-100px;animation-direction:reverse
}
@keyframes float{50%{transform:translateY(30px)}}

.exam-container{
    width:92%;max-width:480px;padding:42px;position:relative;z-index:2;
    text-align:center;background:rgba(255,255,255,.1);
    border:1px solid rgba(255,255,255,.18);border-radius:28px;
    backdrop-filter:blur(25px);-webkit-backdrop-filter:blur(25px);
    box-shadow:0 30px 80px rgba(0,0,0,.45),inset 0 1px rgba(255,255,255,.15);
    animation:show .7s ease
}
@keyframes show{from{opacity:0;transform:translateY(25px) scale(.97)}to{opacity:1;transform:none}}

.logo{
    width:72px;height:72px;margin:0 auto 20px;border-radius:22px;
    display:flex;align-items:center;justify-content:center;color:#fff;font-size:30px;
    background:linear-gradient(135deg,#6366f1,#06b6d4);
    box-shadow:0 15px 35px rgba(99,102,241,.35)
}
h1{color:#fff;font-size:30px;font-weight:800;margin-bottom:10px}
h1 span{
    background:linear-gradient(90deg,#818cf8,#22d3ee);
    -webkit-background-clip:text;-webkit-text-fill-color:transparent
}
.subtitle{color:rgba(255,255,255,.65);font-size:14px;line-height:1.6;margin-bottom:25px}

.message-banner{
    display:block;color:#fca5a5;background:rgba(239,68,68,.1);
    border:1px solid rgba(239,68,68,.25);padding:10px;border-radius:12px;
    font-size:13px;margin-bottom:18px
}

.form-group{text-align:left;margin-bottom:20px}
label{
    display:block;color:rgba(255,255,255,.85);font-size:13px;
    font-weight:600;margin-bottom:8px
}
label i{margin-right:5px}

.select-wrapper{position:relative}
select{
    width:100%;height:56px;padding:0 45px 0 18px;border-radius:14px;
    border:1px solid rgba(255,255,255,.15);background:rgba(255,255,255,.95);
    color:#1f2937;font:500 14px Inter;outline:none;cursor:pointer;
    appearance:none;transition:.3s
}
select:focus{
    border-color:#6366f1;
    box-shadow:0 0 0 4px rgba(99,102,241,.2)
}
.select-wrapper>i{
    position:absolute;right:17px;top:50%;transform:translateY(-50%);
    color:#6366f1;pointer-events:none
}

.start-btn{
    width:100%;height:56px;border:0;border-radius:14px;color:#fff;
    background:linear-gradient(135deg,#6366f1,#06b6d4);
    font:700 15px Inter;cursor:pointer;display:flex;
    align-items:center;justify-content:center;gap:10px;
    box-shadow:0 12px 25px rgba(99,102,241,.3);transition:.3s
}
.start-btn:hover{
    transform:translateY(-3px);
    box-shadow:0 18px 35px rgba(99,102,241,.4)
}
.start-btn i{transition:.3s}
.start-btn:hover i{transform:translateX(5px)}

.exam-info{
    display:flex;justify-content:center;gap:20px;margin-top:24px;
    padding-top:18px;border-top:1px solid rgba(255,255,255,.1)
}
.info-item{
    color:rgba(255,255,255,.55);font-size:11px;
    display:flex;align-items:center;gap:5px
}
.info-item i{color:#67e8f9}

@media(max-width:500px){
    .exam-container{padding:32px 24px;border-radius:22px}
    h1{font-size:25px}
    .logo{width:62px;height:62px;font-size:25px}
    .exam-info{gap:10px;flex-wrap:wrap}
}
</style>

<script>
function getAllSubjects(){
    var x=new XMLHttpRequest();
    x.onload=function(){
        if(x.status===200){
            var subjects=JSON.parse(x.responseText);
            var select=document.getElementById("selectedSubject");

            select.innerHTML='<option value="" disabled selected>Choose your subject</option>';

            subjects.forEach(function(subject){
                var option=document.createElement("option");
                option.value=subject;
                option.textContent=subject;
                select.appendChild(option);
            });
        }
    };
    x.open("GET","getAllSubjects",true);
    x.send();
}
</script>
</head>

<body onload="getAllSubjects()">

<div class="exam-container">

    <div class="logo">
        <i class="fa-solid fa-graduation-cap"></i>
    </div>

    <span class="message-banner">${message}</span>

    <h1>Welcome to <span>Exam Portal</span></h1>

    <p class="subtitle">
        Select your subject and begin your examination.
        Make sure you are ready before starting.
    </p>

    <form action="startExam" method="POST">

        <div class="form-group">
            <label for="selectedSubject">
                <i class="fa-solid fa-book-open"></i> Select Subject
            </label>

            <div class="select-wrapper">
                <select name="selectedSubject" id="selectedSubject" required>
                    <option value="" disabled selected>Loading subjects...</option>
                </select>
                <i class="fa-solid fa-chevron-down"></i>
            </div>
        </div>

        <button type="submit" class="start-btn">
            Start Examination
            <i class="fa-solid fa-arrow-right"></i>
        </button>

    </form>

    <div class="exam-info">
        <div class="info-item">
            <i class="fa-solid fa-shield-halved"></i> Secure Exam
        </div>
        <div class="info-item">
            <i class="fa-solid fa-clock"></i> Timed Session
        </div>
        <div class="info-item">
            <i class="fa-solid fa-circle-check"></i> Ready
        </div>
    </div>

</div>

</body>
</html>