<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <meta name="theme-color" content="#070b17">

    <title>Secure Login | Examination Portal</title>

    <style>

        /* =====================================================
           GLOBAL RESET
        ===================================================== */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            min-height: 100vh;
            font-family:
                Inter,
                "Segoe UI",
                system-ui,
                -apple-system,
                BlinkMacSystemFont,
                sans-serif;

            color: #ffffff;
            background: #070b17;

            display: flex;
            align-items: center;
            justify-content: center;

            overflow: hidden;
        }


        /* =====================================================
           BACKGROUND
        ===================================================== */

        .background {
            position: fixed;
            inset: 0;

            overflow: hidden;

            background:
                radial-gradient(
                    circle at 15% 20%,
                    rgba(37, 99, 235, 0.18),
                    transparent 35%
                ),

                radial-gradient(
                    circle at 85% 80%,
                    rgba(124, 58, 237, 0.18),
                    transparent 35%
                ),

                #070b17;

            z-index: -10;
        }


        /* Animated grid */

        .grid {
            position: absolute;
            inset: 0;

            background-image:
                linear-gradient(
                    rgba(255,255,255,0.025) 1px,
                    transparent 1px
                ),
                linear-gradient(
                    90deg,
                    rgba(255,255,255,0.025) 1px,
                    transparent 1px
                );

            background-size: 45px 45px;

            mask-image:
                linear-gradient(
                    to bottom,
                    transparent,
                    black 20%,
                    black 80%,
                    transparent
                );

            opacity: 0.5;
        }


        /* Floating blobs */

        .blob {
            position: absolute;

            border-radius: 50%;

            filter: blur(80px);

            opacity: 0.45;

            animation:
                floatBlob 12s ease-in-out infinite;
        }

        .blob-one {
            width: 350px;
            height: 350px;

            background: #2563eb;

            top: -150px;
            left: -100px;
        }

        .blob-two {
            width: 300px;
            height: 300px;

            background: #7c3aed;

            right: -100px;
            bottom: -120px;

            animation-delay: -4s;
        }

        .blob-three {
            width: 220px;
            height: 220px;

            background: #0891b2;

            right: 30%;
            top: 10%;

            opacity: 0.18;

            animation-delay: -8s;
        }


        @keyframes floatBlob {

            0%,
            100% {
                transform: translate(0, 0) scale(1);
            }

            50% {
                transform: translate(35px, -30px) scale(1.12);
            }
        }


        /* =====================================================
           MAIN LOGIN WRAPPER
        ===================================================== */

        .login-wrapper {

            width: min(1050px, 94%);

            min-height: 620px;

            display: grid;

            grid-template-columns: 1fr 1fr;

            background:
                rgba(15, 23, 42, 0.72);

            border:
                1px solid rgba(255, 255, 255, 0.10);

            border-radius: 30px;

            backdrop-filter: blur(30px);
            -webkit-backdrop-filter: blur(30px);

            box-shadow:
                0 35px 80px rgba(0, 0, 0, 0.55),
                inset 0 1px 0 rgba(255,255,255,0.05);

            overflow: hidden;

            position: relative;
        }


        /* Top glow */

        .login-wrapper::before {

            content: "";

            position: absolute;

            top: 0;
            left: 10%;

            width: 80%;
            height: 1px;

            background:
                linear-gradient(
                    90deg,
                    transparent,
                    rgba(96,165,250,0.8),
                    transparent
                );
        }


        /* =====================================================
           LEFT SIDE
        ===================================================== */

        .brand-section {

            position: relative;

            padding: 55px;

            display: flex;

            flex-direction: column;

            justify-content: space-between;

            background:
                linear-gradient(
                    145deg,
                    rgba(37,99,235,0.14),
                    rgba(124,58,237,0.08)
                );

            border-right:
                1px solid rgba(255,255,255,0.08);
        }


        /* Logo */

        .logo {

            display: flex;

            align-items: center;

            gap: 13px;

            font-size: 19px;

            font-weight: 800;

            letter-spacing: 0.2px;
        }


        .logo-icon {

            width: 44px;
            height: 44px;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 13px;

            background:
                linear-gradient(
                    135deg,
                    #2563eb,
                    #7c3aed
                );

            box-shadow:
                0 10px 30px rgba(37,99,235,0.35);

            font-size: 20px;
        }


        /* Hero */

        .brand-content {

            margin-top: auto;

            margin-bottom: auto;
        }


        .badge {

            display: inline-flex;

            align-items: center;

            gap: 8px;

            padding: 8px 12px;

            border-radius: 100px;

            background:
                rgba(59,130,246,0.10);

            border:
                1px solid rgba(96,165,250,0.18);

            color: #93c5fd;

            font-size: 12px;

            font-weight: 700;

            margin-bottom: 25px;
        }


        .badge-dot {

            width: 7px;
            height: 7px;

            border-radius: 50%;

            background: #22c55e;

            box-shadow:
                0 0 12px #22c55e;

            animation: pulse 2s infinite;
        }


        @keyframes pulse {

            0% {
                box-shadow: 0 0 0 0 rgba(34,197,94,0.5);
            }

            70% {
                box-shadow: 0 0 0 8px rgba(34,197,94,0);
            }

            100% {
                box-shadow: 0 0 0 0 rgba(34,197,94,0);
            }
        }


        .brand-content h1 {

            font-size: clamp(34px, 4vw, 52px);

            line-height: 1.08;

            letter-spacing: -2px;

            margin-bottom: 22px;
        }


        .gradient-text {

            background:
                linear-gradient(
                    90deg,
                    #60a5fa,
                    #a78bfa
                );

            -webkit-background-clip: text;

            background-clip: text;

            color: transparent;
        }


        .brand-content p {

            max-width: 450px;

            color: #94a3b8;

            font-size: 15px;

            line-height: 1.8;
        }


        /* Features */

        .features {

            display: grid;

            grid-template-columns: 1fr 1fr;

            gap: 12px;

            margin-top: 35px;
        }


        .feature {

            padding: 14px;

            border-radius: 14px;

            background:
                rgba(255,255,255,0.035);

            border:
                1px solid rgba(255,255,255,0.06);

            color: #cbd5e1;

            font-size: 12px;

            display: flex;

            align-items: center;

            gap: 9px;
        }


        .feature-icon {

            color: #60a5fa;

            font-size: 15px;
        }


        .copyright {

            color: #64748b;

            font-size: 11px;

            margin-top: 25px;
        }


        /* =====================================================
           RIGHT LOGIN FORM
        ===================================================== */

        .form-section {

            padding: 55px;

            display: flex;

            align-items: center;

            justify-content: center;
        }


        .login-form {

            width: 100%;

            max-width: 390px;
        }


        .form-header {

            margin-bottom: 32px;
        }


        .form-header h2 {

            font-size: 30px;

            letter-spacing: -0.8px;

            margin-bottom: 8px;
        }


        .form-header p {

            color: #64748b;

            font-size: 13px;

            line-height: 1.6;
        }


        /* =====================================================
           INPUTS
        ===================================================== */

        .input-group {

            margin-bottom: 20px;
        }


        .input-label {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 8px;

            color: #cbd5e1;

            font-size: 12px;

            font-weight: 700;

            letter-spacing: 0.3px;
        }


        .input-wrapper {

            position: relative;
        }


        .input-icon {

            position: absolute;

            left: 16px;

            top: 50%;

            transform: translateY(-50%);

            color: #64748b;

            font-size: 15px;

            pointer-events: none;

            transition: 0.25s;
        }


        .input-wrapper input {

            width: 100%;

            height: 54px;

            padding:
                0 48px;

            border-radius: 13px;

            border:
                1px solid rgba(255,255,255,0.08);

            outline: none;

            background:
                rgba(2,6,23,0.55);

            color: #ffffff;

            font-size: 14px;

            transition:
                border-color 0.25s,
                box-shadow 0.25s,
                background 0.25s;
        }


        .input-wrapper input::placeholder {

            color: #475569;
        }


        .input-wrapper input:focus {

            border-color: #3b82f6;

            background:
                rgba(2,6,23,0.8);

            box-shadow:
                0 0 0 4px rgba(59,130,246,0.10),
                0 8px 30px rgba(0,0,0,0.15);
        }


        .input-wrapper:focus-within .input-icon {

            color: #60a5fa;
        }


        /* Password eye */

        .password-toggle {

            position: absolute;

            right: 14px;

            top: 50%;

            transform: translateY(-50%);

            border: none;

            background: transparent;

            color: #64748b;

            cursor: pointer;

            font-size: 14px;

            padding: 5px;

            transition: 0.2s;
        }


        .password-toggle:hover {

            color: #ffffff;
        }


        /* =====================================================
           REMEMBER + FORGOT
        ===================================================== */

        .form-options {

            display: flex;

            align-items: center;

            justify-content: space-between;

            margin-top: 5px;

            margin-bottom: 25px;

            font-size: 12px;
        }


        .remember {

            display: flex;

            align-items: center;

            gap: 8px;

            color: #94a3b8;

            cursor: pointer;
        }


        .remember input {

            accent-color: #3b82f6;

            width: 14px;
            height: 14px;
        }


        .forgot {

            color: #60a5fa;

            text-decoration: none;

            font-weight: 600;

            transition: 0.2s;
        }


        .forgot:hover {

            color: #93c5fd;
        }


        /* =====================================================
           LOGIN BUTTON
        ===================================================== */

        .login-btn {

            width: 100%;

            height: 54px;

            border: none;

            border-radius: 13px;

            cursor: pointer;

            color: white;

            font-size: 14px;

            font-weight: 800;

            letter-spacing: 0.3px;

            background:
                linear-gradient(
                    135deg,
                    #2563eb,
                    #4f46e5
                );

            box-shadow:
                0 12px 25px rgba(37,99,235,0.25);

            transition:
                transform 0.2s,
                box-shadow 0.2s,
                filter 0.2s;

            position: relative;

            overflow: hidden;
        }


        .login-btn::before {

            content: "";

            position: absolute;

            top: 0;
            left: -100%;

            width: 100%;
            height: 100%;

            background:
                linear-gradient(
                    90deg,
                    transparent,
                    rgba(255,255,255,0.18),
                    transparent
                );

            transition: 0.6s;
        }


        .login-btn:hover::before {

            left: 100%;
        }


        .login-btn:hover {

            transform: translateY(-2px);

            box-shadow:
                0 18px 35px rgba(37,99,235,0.35);

            filter: brightness(1.08);
        }


        .login-btn:active {

            transform: translateY(0);
        }


        /* =====================================================
           REGISTER
        ===================================================== */

        .register {

            text-align: center;

            margin-top: 25px;

            color: #64748b;

            font-size: 12px;
        }


        .register a {

            color: #93c5fd;

            font-weight: 700;

            text-decoration: none;

            margin-left: 5px;
        }


        .register a:hover {

            text-decoration: underline;
        }


        /* =====================================================
           MESSAGE
        ===================================================== */

        .message-banner {

            margin-top: 20px;

            padding: 13px 15px;

            border-radius: 12px;

            background:
                rgba(239,68,68,0.08);

            border:
                1px solid rgba(248,113,113,0.18);

            color: #fca5a5;

            font-size: 12px;

            line-height: 1.5;

            text-align: left;

            animation: messageIn 0.3s ease;
        }


        @keyframes messageIn {

            from {
                opacity: 0;
                transform: translateY(-5px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }


        /* =====================================================
           RESPONSIVE
        ===================================================== */

        @media (max-width: 850px) {

            body {
                overflow-y: auto;
                padding: 20px 0;
            }

            .login-wrapper {

                grid-template-columns: 1fr;

                width: min(500px, 92%);

                min-height: auto;

                border-radius: 24px;
            }

            .brand-section {

                padding: 35px;

                min-height: 320px;

                border-right: none;

                border-bottom:
                    1px solid rgba(255,255,255,0.08);
            }

            .brand-content {

                margin-top: 35px;
                margin-bottom: 0;
            }

            .brand-content h1 {

                font-size: 38px;
            }

            .features {

                margin-top: 25px;
            }

            .form-section {

                padding: 35px;
            }
        }


        @media (max-width: 500px) {

            .login-wrapper {

                width: 94%;
            }

            .brand-section {

                padding: 28px;
            }

            .form-section {

                padding: 28px;
            }

            .brand-content h1 {

                font-size: 32px;

                letter-spacing: -1px;
            }

            .features {

                grid-template-columns: 1fr;
            }

            .form-header h2 {

                font-size: 26px;
            }
        }


        /* Accessibility */

        @media (prefers-reduced-motion: reduce) {

            *,
            *::before,
            *::after {

                animation-duration: 0.01ms !important;

                animation-iteration-count: 1 !important;

                transition-duration: 0.01ms !important;
            }
        }

    </style>
</head>


<body>


<!-- =====================================================
     BACKGROUND
===================================================== -->

<div class="background">

    <div class="grid"></div>

    <div class="blob blob-one"></div>

    <div class="blob blob-two"></div>

    <div class="blob blob-three"></div>

</div>



<!-- =====================================================
     MAIN CONTAINER
===================================================== -->

<div class="login-wrapper">


    <!-- =================================================
         LEFT BRANDING SECTION
    ================================================== -->

    <section class="brand-section">


        <div class="logo">

            <div class="logo-icon">
                🔐
            </div>

            <span>ExamSecure</span>

        </div>


        <div class="brand-content">

            <div class="badge">

                <span class="badge-dot"></span>

                System Online

            </div>


            <h1>

                Your knowledge.
                <br>

                <span class="gradient-text">
                    Your future.
                </span>

            </h1>


            <p>

                Welcome to the secure examination portal.
                Sign in to continue your examination journey
                with a fast, reliable and protected experience.

            </p>


            <div class="features">


                <div class="feature">

                    <span class="feature-icon">
                        ✓
                    </span>

                    Secure Authentication

                </div>


                <div class="feature">

                    <span class="feature-icon">
                        ⚡
                    </span>

                    Fast Access

                </div>


                <div class="feature">

                    <span class="feature-icon">
                        🛡
                    </span>

                    Protected Data

                </div>


                <div class="feature">

                    <span class="feature-icon">
                        ◉
                    </span>

                    24/7 Availability

                </div>


            </div>

        </div>


        <div class="copyright">

            © 2026 ExamSecure. All rights reserved.

        </div>


    </section>



    <!-- =================================================
         LOGIN SECTION
    ================================================== -->

    <section class="form-section">


        <form
            class="login-form"
            action="${pageContext.request.contextPath}/validate"
            method="POST"
        >


            <div class="form-header">

                <h2>
                    Welcome back
                </h2>

                <p>
                    Enter your credentials to access your account.
                </p>

            </div>



            <!-- USERNAME -->

            <div class="input-group">

                <div class="input-label">

                    <label for="username">
                        Username
                    </label>

                </div>


                <div class="input-wrapper">

                    <span class="input-icon">
                        👤
                    </span>


                    <input
                        id="username"
                        type="text"
                        name="username"
                        placeholder="Enter your username"
                        autocomplete="username"
                        required
                    >

                </div>

            </div>



            <!-- PASSWORD -->

            <div class="input-group">

                <div class="input-label">

                    <label for="password">
                        Password
                    </label>

                </div>


                <div class="input-wrapper">

                    <span class="input-icon">
                        🔒
                    </span>


                    <input
                        id="password"
                        type="password"
                        name="password"
                        placeholder="Enter your password"
                        autocomplete="current-password"
                        required
                    >


                    <button
                        type="button"
                        class="password-toggle"
                        id="togglePassword"
                        aria-label="Show password"
                    >
                        👁
                    </button>

                </div>

            </div>



            <!-- OPTIONS -->

            <div class="form-options">

                <label class="remember">

                    <input
                        type="checkbox"
                        name="remember"
                    >

                    <span>
                        Remember me
                    </span>

                </label>


               <a
    href="${pageContext.request.contextPath}/forgotpassword"
    class="forgot">
    Forgot password?
</a>

            </div>



            <!-- LOGIN -->

            <button
                type="submit"
                class="login-btn"
            >

                Secure Sign In
                &nbsp; →
                
            </button>



            <!-- REGISTER -->

            <div class="register">

                Don't have an account?

                <a
                    href="${pageContext.request.contextPath}/showregister"
                >
                    Create Account
                </a>

            </div>



            <!-- SERVER MESSAGE -->

            <c:if test="${not empty message}">

                <div class="message-banner">

                    ⚠️ ${message}

                </div>

            </c:if>


        </form>


    </section>


</div>



<!-- =====================================================
     PASSWORD SHOW / HIDE
===================================================== -->

<script>

    const passwordInput =
        document.getElementById("password");

    const togglePassword =
        document.getElementById("togglePassword");


    togglePassword.addEventListener("click", function () {

        const isPassword =
            passwordInput.type === "password";


        passwordInput.type =
            isPassword ? "text" : "password";


        togglePassword.textContent =
            isPassword ? "🙈" : "👁";


        togglePassword.setAttribute(
            "aria-label",
            isPassword
                ? "Hide password"
                : "Show password"
        );

    });

</script>


</body>

</html>