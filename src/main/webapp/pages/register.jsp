<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <meta name="theme-color" content="#070b17">

    <title>Create Account | ExamSecure</title>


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

            padding: 25px;

            overflow-x: hidden;
        }


        /* =====================================================
           ANIMATED BACKGROUND
        ===================================================== */

        .background {

            position: fixed;

            inset: 0;

            overflow: hidden;

            z-index: -10;

            background:

                radial-gradient(
                    circle at 15% 15%,
                    rgba(37, 99, 235, 0.20),
                    transparent 35%
                ),

                radial-gradient(
                    circle at 85% 85%,
                    rgba(124, 58, 237, 0.18),
                    transparent 35%
                ),

                #070b17;
        }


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

            opacity: 0.5;
        }


        .blob {

            position: absolute;

            border-radius: 50%;

            filter: blur(85px);

            opacity: 0.40;

            animation:
                floating 12s ease-in-out infinite;
        }


        .blob-one {

            width: 350px;

            height: 350px;

            background: #2563eb;

            top: -160px;

            left: -100px;
        }


        .blob-two {

            width: 320px;

            height: 320px;

            background: #7c3aed;

            right: -120px;

            bottom: -120px;

            animation-delay: -5s;
        }


        .blob-three {

            width: 200px;

            height: 200px;

            background: #0891b2;

            right: 30%;

            top: 5%;

            opacity: 0.16;

            animation-delay: -8s;
        }


        @keyframes floating {

            0%,
            100% {
                transform:
                    translate(0, 0)
                    scale(1);
            }

            50% {
                transform:
                    translate(30px, -30px)
                    scale(1.12);
            }
        }


        /* =====================================================
           MAIN CONTAINER
        ===================================================== */

        .register-wrapper {

            width: min(1050px, 95%);

            display: grid;

            grid-template-columns:
                0.9fr 1.1fr;

            background:
                rgba(15, 23, 42, 0.74);

            border:
                1px solid rgba(255,255,255,0.10);

            border-radius: 30px;

            backdrop-filter: blur(30px);

            -webkit-backdrop-filter: blur(30px);

            box-shadow:

                0 35px 80px
                rgba(0,0,0,0.55),

                inset 0 1px 0
                rgba(255,255,255,0.05);

            overflow: hidden;

            position: relative;
        }


        .register-wrapper::before {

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
           LEFT INFORMATION PANEL
        ===================================================== */

        .info-section {

            padding: 50px;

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

                1px solid
                rgba(255,255,255,0.08);
        }


        /* =====================================================
           LOGO
        ===================================================== */

        .logo {

            display: flex;

            align-items: center;

            gap: 12px;

            font-size: 19px;

            font-weight: 800;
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

                0 10px 30px
                rgba(37,99,235,0.35);

            font-size: 20px;
        }


        /* =====================================================
           INFORMATION CONTENT
        ===================================================== */

        .info-content {

            margin-top: auto;

            margin-bottom: auto;

            padding-top: 50px;

            padding-bottom: 50px;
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

                1px solid
                rgba(96,165,250,0.18);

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
        }


        .info-content h1 {

            font-size:
                clamp(34px, 4vw, 50px);

            line-height: 1.08;

            letter-spacing: -2px;

            margin-bottom: 20px;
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


        .info-content p {

            max-width: 420px;

            color: #94a3b8;

            font-size: 14px;

            line-height: 1.8;
        }


        /* =====================================================
           BENEFITS
        ===================================================== */

        .benefits {

            display: flex;

            flex-direction: column;

            gap: 13px;

            margin-top: 30px;
        }


        .benefit {

            display: flex;

            align-items: center;

            gap: 12px;

            color: #cbd5e1;

            font-size: 12px;
        }


        .benefit-icon {

            width: 30px;

            height: 30px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 9px;

            background:

                rgba(59,130,246,0.10);

            border:

                1px solid
                rgba(96,165,250,0.12);

            color: #60a5fa;
        }


        .copyright {

            color: #64748b;

            font-size: 11px;
        }


        /* =====================================================
           REGISTRATION FORM
        ===================================================== */

        .form-section {

            padding: 45px 55px;

            display: flex;

            align-items: center;

            justify-content: center;
        }


        .register-form {

            width: 100%;

            max-width: 470px;
        }


        .form-header {

            margin-bottom: 28px;
        }


        .form-header h2 {

            font-size: 29px;

            letter-spacing: -0.8px;

            margin-bottom: 7px;
        }


        .form-header p {

            color: #64748b;

            font-size: 13px;

            line-height: 1.6;
        }


        /* =====================================================
           TWO COLUMN INPUTS
        ===================================================== */

        .form-row {

            display: grid;

            grid-template-columns: 1fr 1fr;

            gap: 14px;
        }


        .input-group {

            margin-bottom: 17px;
        }


        .input-group label {

            display: block;

            margin-bottom: 7px;

            color: #cbd5e1;

            font-size: 12px;

            font-weight: 700;

            letter-spacing: 0.2px;
        }


        .input-wrapper {

            position: relative;
        }


        .input-icon {

            position: absolute;

            left: 14px;

            top: 50%;

            transform:
                translateY(-50%);

            color: #64748b;

            font-size: 14px;

            pointer-events: none;

            transition: 0.25s;
        }


        .input-wrapper input {

            width: 100%;

            height: 51px;

            padding:
                0 42px;

            border-radius: 12px;

            border:

                1px solid
                rgba(255,255,255,0.08);

            outline: none;

            background:

                rgba(2,6,23,0.55);

            color: #ffffff;

            font-size: 13px;

            transition:

                border-color .25s,
                box-shadow .25s,
                background .25s;
        }


        .input-wrapper input::placeholder {

            color: #475569;
        }


        .input-wrapper input:focus {

            border-color: #3b82f6;

            background:
                rgba(2,6,23,0.80);

            box-shadow:

                0 0 0 4px
                rgba(59,130,246,0.10);
        }


        .input-wrapper:focus-within
        .input-icon {

            color: #60a5fa;
        }


        /* =====================================================
           PASSWORD TOGGLE
        ===================================================== */

        .password-toggle {

            position: absolute;

            right: 12px;

            top: 50%;

            transform:
                translateY(-50%);

            border: none;

            background: transparent;

            color: #64748b;

            cursor: pointer;

            padding: 5px;

            transition: 0.2s;
        }


        .password-toggle:hover {

            color: #ffffff;
        }


        /* =====================================================
           PASSWORD STRENGTH
        ===================================================== */

        .password-strength {

            margin-top: 7px;

            display: none;
        }


        .strength-bar {

            height: 4px;

            width: 100%;

            border-radius: 10px;

            background: #1e293b;

            overflow: hidden;
        }


        .strength-progress {

            height: 100%;

            width: 0%;

            border-radius: 10px;

            transition: 0.3s;
        }


        .strength-text {

            margin-top: 5px;

            color: #64748b;

            font-size: 10px;
        }


        /* =====================================================
           TERMS
        ===================================================== */

        .terms {

            display: flex;

            align-items: flex-start;

            gap: 9px;

            color: #64748b;

            font-size: 11px;

            line-height: 1.5;

            margin-top: 5px;

            margin-bottom: 20px;
        }


        .terms input {

            margin-top: 2px;

            accent-color: #2563eb;
        }


        .terms a {

            color: #60a5fa;

            text-decoration: none;
        }


        .terms a:hover {

            text-decoration: underline;
        }


        /* =====================================================
           REGISTER BUTTON
        ===================================================== */

        .btn-submit {

            width: 100%;

            height: 53px;

            border: none;

            border-radius: 13px;

            cursor: pointer;

            color: #ffffff;

            font-size: 14px;

            font-weight: 800;

            letter-spacing: .3px;

            background:

                linear-gradient(
                    135deg,
                    #2563eb,
                    #4f46e5
                );

            box-shadow:

                0 12px 25px
                rgba(37,99,235,0.25);

            transition:

                transform .2s,
                box-shadow .2s,
                filter .2s;

            position: relative;

            overflow: hidden;
        }


        .btn-submit::before {

            content: "";

            position: absolute;

            left: -100%;

            top: 0;

            width: 100%;

            height: 100%;

            background:

                linear-gradient(
                    90deg,
                    transparent,
                    rgba(255,255,255,.18),
                    transparent
                );

            transition: .6s;
        }


        .btn-submit:hover::before {

            left: 100%;
        }


        .btn-submit:hover {

            transform:
                translateY(-2px);

            box-shadow:

                0 18px 35px
                rgba(37,99,235,0.35);

            filter:
                brightness(1.08);
        }


        .btn-submit:active {

            transform:
                translateY(0);
        }


        /* =====================================================
           FOOTER
        ===================================================== */

        .form-footer {

            text-align: center;

            margin-top: 22px;

            color: #64748b;

            font-size: 12px;
        }


        .form-footer a {

            color: #93c5fd;

            text-decoration: none;

            font-weight: 700;

            margin-left: 4px;
        }


        .form-footer a:hover {

            text-decoration: underline;
        }


        /* =====================================================
           RESPONSIVE
        ===================================================== */

        @media (max-width: 850px) {

            body {

                padding: 20px 0;

                align-items: flex-start;
            }


            .register-wrapper {

                width: min(550px, 94%);

                grid-template-columns: 1fr;

            }


            .info-section {

                padding: 35px;

                border-right: none;

                border-bottom:

                    1px solid
                    rgba(255,255,255,0.08);
            }


            .info-content {

                padding-top: 35px;

                padding-bottom: 35px;
            }


            .info-content h1 {

                font-size: 38px;
            }


            .form-section {

                padding: 35px;
            }
        }


        @media (max-width: 520px) {

            .register-wrapper {

                width: 94%;

                border-radius: 22px;
            }


            .info-section {

                padding: 28px;
            }


            .form-section {

                padding: 28px;
            }


            .info-content h1 {

                font-size: 32px;

                letter-spacing: -1px;
            }


            .form-row {

                grid-template-columns: 1fr;

                gap: 0;
            }


            .form-header h2 {

                font-size: 25px;
            }
        }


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
     MAIN REGISTRATION CONTAINER
===================================================== -->

<div class="register-wrapper">


    <!-- =================================================
         LEFT INFORMATION
    ================================================== -->

    <section class="info-section">


        <div class="logo">

            <div class="logo-icon">
                🔐
            </div>

            <span>
                ExamSecure
            </span>

        </div>


        <div class="info-content">


            <div class="badge">

                <span class="badge-dot"></span>

                Secure Registration

            </div>


            <h1>

                Start your Exam
                <br>

                <span class="gradient-text">
                    journey today.
                </span>

            </h1>


            <p>

                Create your account and get access to
                a secure and reliable examination
                experience designed for modern learners.

            </p>


            <div class="benefits">


                <div class="benefit">

                    <div class="benefit-icon">
                        ✓
                    </div>

                    Secure account protection

                </div>


                <div class="benefit">

                    <div class="benefit-icon">
                        ⚡
                    </div>

                    Quick and easy registration

                </div>


                <div class="benefit">

                    <div class="benefit-icon">
                        🛡
                    </div>

                    Your information stays protected

                </div>


                <div class="benefit">

                    <div class="benefit-icon">
                        ✓
                    </div>

                    Access examination services

                </div>


            </div>

        </div>


        <div class="copyright">

            © 2026 ExamSecure. All rights reserved.

        </div>


    </section>



    <!-- =================================================
         REGISTRATION FORM
    ================================================== -->

    <section class="form-section">


        <form
            class="register-form"
            action="${pageContext.request.contextPath}/saveuserdata"
            method="POST"
            id="registerForm"
        >


            <div class="form-header">

                <h2>
                    Create your account
                </h2>

                <p>
                    Fill in your details to get started.
                </p>

            </div>



            <!-- =========================================
                 USERNAME + MOBILE
            ========================================== -->

            <div class="form-row">


                <div class="input-group">

                    <label for="username">
                        Username
                    </label>

                    <div class="input-wrapper">

                        <span class="input-icon">
                            👤
                        </span>

                        <input
                            id="username"
                            name="username"
                            type="text"
                            placeholder="johndoe123"
                            minlength="3"
                            maxlength="30"
                            autocomplete="username"
                            required
                        >

                    </div>

                </div>


                <div class="input-group">

                    <label for="mobilenumber">
                        Mobile Number
                    </label>

                    <div class="input-wrapper">

                        <span class="input-icon">
                            📱
                        </span>

                        <input
                            id="mobilenumber"
                            name="mobilenumber"
                            type="tel"
                            pattern="[0-9]{10,15}"
                            maxlength="15"
                            placeholder="9876543210"
                            autocomplete="tel"
                            required
                        >

                    </div>

                </div>


            </div>



            <!-- =========================================
                 EMAIL
            ========================================== -->

            <div class="input-group">

                <label for="emailid">
                    Email Address
                </label>

                <div class="input-wrapper">

                    <span class="input-icon">
                        ✉
                    </span>

                    <input
                        id="emailid"
                        name="emailid"
                        type="email"
                        placeholder="name@example.com"
                        autocomplete="email"
                        required
                    >

                </div>

            </div>



            <!-- =========================================
                 PASSWORD
            ========================================== -->

            <div class="input-group">

                <label for="password">
                    Password
                </label>

                <div class="input-wrapper">

                    <span class="input-icon">
                        🔒
                    </span>

                    <input
                        id="password"
                        name="password"
                        type="password"
                        placeholder="Create a strong password"
                        minlength="8"
                        autocomplete="new-password"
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


                <div
                    class="password-strength"
                    id="passwordStrength"
                >

                    <div class="strength-bar">

                        <div
                            class="strength-progress"
                            id="strengthProgress"
                        ></div>

                    </div>

                    <div
                        class="strength-text"
                        id="strengthText"
                    >
                        Password strength
                    </div>

                </div>

            </div>



            <!-- =========================================
                 DATE OF BIRTH
            ========================================== -->

            <div class="input-group">

                <label for="dateofbirth">
                    Date of Birth
                </label>

                <div class="input-wrapper">

                    <span class="input-icon">
                        📅
                    </span>

                    <input
                        id="dateofbirth"
                        name="dateofbirth"
                        type="date"
                        required
                    >

                </div>

            </div>



            <!-- =========================================
                 TERMS
            ========================================== -->

            <label class="terms">

                <input
                    type="checkbox"
                    id="terms"
                    required
                >

                <span>

                    I agree to the
                    <a href="#">
                        Terms of Service
                    </a>

                    and

                    <a href="#">
                        Privacy Policy
                    </a>.

                </span>

            </label>



            <!-- =========================================
                 REGISTER
            ========================================== -->

            <button
                type="submit"
                class="btn-submit"
            >

                Create Secure Account
                &nbsp; →

            </button>



            <!-- =========================================
                 LOGIN
            ========================================== -->

            <div class="form-footer">

                Already have an account?

                <a
                    href="${pageContext.request.contextPath}/"
                >
                    Sign In
                </a>

            </div>


        </form>

    </section>


</div>



<!-- =====================================================
     JAVASCRIPT
===================================================== -->

<script>


    /* =====================================================
       PASSWORD SHOW / HIDE
    ===================================================== */

    const passwordInput =
        document.getElementById("password");

    const togglePassword =
        document.getElementById("togglePassword");


    togglePassword.addEventListener(
        "click",
        function () {

            const isPassword =
                passwordInput.type === "password";


            passwordInput.type =
                isPassword
                    ? "text"
                    : "password";


            togglePassword.textContent =
                isPassword
                    ? "🙈"
                    : "👁";


            togglePassword.setAttribute(
                "aria-label",
                isPassword
                    ? "Hide password"
                    : "Show password"
            );

        }
    );



    /* =====================================================
       PASSWORD STRENGTH
    ===================================================== */

    const strengthContainer =
        document.getElementById(
            "passwordStrength"
        );

    const strengthProgress =
        document.getElementById(
            "strengthProgress"
        );

    const strengthText =
        document.getElementById(
            "strengthText"
        );


    passwordInput.addEventListener(
        "input",
        function () {

            const password =
                passwordInput.value;


            if (password.length === 0) {

                strengthContainer.style.display =
                    "none";

                return;
            }


            strengthContainer.style.display =
                "block";


            let score = 0;


            if (password.length >= 8) {
                score++;
            }


            if (/[A-Z]/.test(password)) {
                score++;
            }


            if (/[a-z]/.test(password)) {
                score++;
            }


            if (/[0-9]/.test(password)) {
                score++;
            }


            if (/[^A-Za-z0-9]/.test(password)) {
                score++;
            }


            const percentage =
                (score / 5) * 100;


            strengthProgress.style.width =
                percentage + "%";


            if (score <= 2) {

                strengthText.textContent =
                    "Weak password";

            }

            else if (score === 3) {

                strengthText.textContent =
                    "Medium password";

            }

            else {

                strengthText.textContent =
                    "Strong password";

            }

        }
    );


</script>


</body>

</html>