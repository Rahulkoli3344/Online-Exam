<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password | ExamSecure</title>

<style>
*{box-sizing:border-box;margin:0;padding:0;font-family:Arial,sans-serif}

body{
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    padding:20px;
    color:#fff;
    background:
      radial-gradient(circle at 10% 15%,#2563eb35,transparent 32%),
      radial-gradient(circle at 90% 85%,#7c3aed35,transparent 35%),
      #070b17;
}

.card{
    width:100%;
    max-width:470px;
    padding:40px 36px;
    background:#0f172acc;
    border:1px solid #ffffff15;
    border-radius:25px;
    backdrop-filter:blur(20px);
    box-shadow:0 30px 70px #0009;
}

.brand{text-align:center;margin-bottom:25px}

.logo{
    width:58px;height:58px;
    margin:auto auto 15px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:16px;
    background:linear-gradient(135deg,#2563eb,#7c3aed);
    font-size:25px;
}

h1{font-size:28px;margin-bottom:7px}
.gradient{
    background:linear-gradient(90deg,#60a5fa,#a78bfa);
    -webkit-background-clip:text;
    color:transparent;
}

.brand p{
    color:#64748b;
    font-size:13px;
    line-height:1.6;
}

.security{
    display:flex;
    gap:12px;
    align-items:center;
    padding:13px;
    margin-bottom:22px;
    border-radius:12px;
    color:#93c5fd;
    background:#3b82f612;
    border:1px solid #60a5fa20;
    font-size:11px;
}

.group{margin-bottom:17px}

label{
    display:block;
    margin-bottom:7px;
    color:#cbd5e1;
    font-size:12px;
    font-weight:bold;
}

.input{
    position:relative;
}

.input span{
    position:absolute;
    left:14px;
    top:50%;
    transform:translateY(-50%);
}

input{
    width:100%;
    height:50px;
    padding:0 15px 0 42px;
    border:1px solid #ffffff15;
    border-radius:11px;
    outline:none;
    background:#02061799;
    color:#fff;
}

input:focus{
    border-color:#3b82f6;
    box-shadow:0 0 0 3px #3b82f620;
}

button,.back{
    width:100%;
    height:50px;
    border-radius:11px;
    font-weight:bold;
    cursor:pointer;
}

button{
    border:0;
    color:#fff;
    background:linear-gradient(135deg,#2563eb,#4f46e5);
    margin-top:5px;
}

.message{
    margin-top:15px;
    padding:11px;
    text-align:center;
    border-radius:9px;
    color:#fca5a5;
    background:#ef444412;
    font-size:12px;
}

.divider{
    display:flex;
    align-items:center;
    gap:10px;
    margin:22px 0 17px;
    color:#475569;
    font-size:10px;
}

.divider:before,.divider:after{
    content:"";
    flex:1;
    height:1px;
    background:#ffffff12;
}

.back{
    display:flex;
    align-items:center;
    justify-content:center;
    text-decoration:none;
    color:#94a3b8;
    border:1px solid #ffffff15;
    background:#ffffff05;
    font-size:12px;
}

.footer{
    margin-top:22px;
    text-align:center;
    color:#475569;
    font-size:10px;
}

@media(max-width:520px){
    .card{padding:30px 22px}
    h1{font-size:24px}
}
</style>
</head>

<body>

<div class="card">

    <div class="brand">
        <div class="logo">🔐</div>

        <h1>
            Reset Your <span class="gradient">Password</span>
        </h1>

        <p>
            Verify your account details to securely
            recover access to your examination portal.
        </p>
    </div>

    <div class="security">
        🛡️
        <span>
            For your security, please provide the same
            account information used during registration.
        </span>
    </div>

    <form action="${pageContext.request.contextPath}/forgotpassword" method="post">

        <div class="group">
            <label>Username</label>
            <div class="input">
                <span>👤</span>
                <input type="text" name="username"
                       placeholder="Enter your username"
                       autocomplete="username" required>
            </div>
        </div>

        <div class="group">
            <label>Email Address</label>
            <div class="input">
                <span>✉️</span>
                <input type="email" name="emailid"
                       placeholder="Enter your registered email"
                       autocomplete="email" required>
            </div>
        </div>

        <div class="group">
            <label>Date of Birth</label>
            <div class="input">
                <span>📅</span>
                <input type="date" name="dateofbirth" required>
            </div>
        </div>

        <button type="submit">🔐 &nbsp; Verify Account</button>

    </form>

    <div class="message">${message}</div>

    <div class="divider">OR</div>

    <a href="${pageContext.request.contextPath}/" class="back">
        ← &nbsp; Back to Sign In
    </a>

    <div class="footer">
        ExamSecure • Secure Examination Portal
    </div>

</div>

</body>
</html>