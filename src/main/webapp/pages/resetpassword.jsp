<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reset Password | ExamSecure</title>

<style>
*{
    box-sizing:border-box;
    margin:0;
    padding:0;
    font-family:Arial,sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    padding:20px;
    color:#fff;
    background:
        radial-gradient(circle at 10% 15%,#2563eb38,transparent 32%),
        radial-gradient(circle at 90% 85%,#7c3aed38,transparent 35%),
        #070b17;
}

.container{
    width:100%;
    max-width:470px;
    padding:40px 36px;
    background:#0f172acc;
    border:1px solid #ffffff15;
    border-radius:25px;
    backdrop-filter:blur(20px);
    box-shadow:0 30px 70px #0009;
}

.brand{
    text-align:center;
    margin-bottom:25px;
}

.logo{
    width:58px;
    height:58px;
    margin:auto auto 15px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:16px;
    background:linear-gradient(135deg,#2563eb,#7c3aed);
    font-size:25px;
}

h2{
    font-size:28px;
    margin-bottom:8px;
}

.gradient{
    background:linear-gradient(90deg,#60a5fa,#a78bfa);
    -webkit-background-clip:text;
    color:transparent;
}

.subtitle{
    color:#64748b;
    font-size:13px;
    line-height:1.6;
}

.error{
    margin-bottom:18px;
    padding:11px;
    text-align:center;
    border-radius:9px;
    color:#fca5a5;
    background:#ef444412;
    border:1px solid #ef444420;
    font-size:12px;
}

input{
    width:100%;
    height:50px;
    padding:0 15px;
    margin-bottom:16px;
    border:1px solid #ffffff15;
    border-radius:11px;
    outline:none;
    background:#02061799;
    color:#fff;
    font-size:13px;
}

input::placeholder{
    color:#64748b;
}

input:focus{
    border-color:#3b82f6;
    box-shadow:0 0 0 3px #3b82f620;
}

button{
    width:100%;
    height:50px;
    border:0;
    border-radius:11px;
    color:#fff;
    background:linear-gradient(135deg,#2563eb,#4f46e5);
    font-weight:bold;
    cursor:pointer;
}

button:hover{
    filter:brightness(1.1);
    transform:translateY(-1px);
}

.back{
    display:block;
    margin-top:18px;
    padding:13px;
    text-align:center;
    text-decoration:none;
    color:#94a3b8;
    border:1px solid #ffffff15;
    border-radius:11px;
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
    .container{
        padding:30px 22px;
    }

    h2{
        font-size:24px;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="brand">
        <div class="logo">🔐</div>

        <h2>
            Reset Your <span class="gradient">Password</span>
        </h2>

        <p class="subtitle">
            Create a new secure password for your ExamSecure account.
        </p>
    </div>

    <%
        String error = (String) request.getAttribute("error");

        if (error != null) {
    %>

        <p class="error"><%= error %></p>

    <%
        }
    %>

    <form action="resetpassword" method="post">

        <input
            type="text"
            name="username"
            value="<%= request.getAttribute("username") %>"
            readonly
        >

        <input
            type="password"
            name="password"
            placeholder="Enter New Password"
            required
        >

        <input
            type="password"
            name="confirmPassword"
            placeholder="Confirm New Password"
            required
        >

        <button type="submit">
            🔐 &nbsp; Reset Password
        </button>

    </form>

    <a href="${pageContext.request.contextPath}/" class="back">
        ← &nbsp; Back to Sign In
    </a>

    <div class="footer">
        ExamSecure • Secure Examination Portal
    </div>

</div>

</body>
</html>