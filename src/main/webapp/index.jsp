<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Portal</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(to bottom right, #f1f5f9, #dbe4f3);
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            width: 420px;
            background: #ffffff;
            padding: 45px 35px;
            text-align: center;
            border-radius: 16px;
            box-shadow: 0px 8px 25px rgba(0, 0, 0, 0.08);
            border: 1px solid #e5e7eb;
            animation: fadeIn 0.6s ease-out;
        }

        h1 {
            margin-bottom: 25px;
            font-size: 30px;
            color: #1e293b;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        .btn {
            display: block;
            width: 100%;
            padding: 14px;
            margin-top: 16px;
            background: #0d6efd;
            color: #ffffff;
            font-size: 18px;
            font-weight: 500;
            border-radius: 8px;
            text-decoration: none;
            transition: 0.25s ease-in-out;
        }

        .btn:hover {
            background: #0751c9;
            transform: translateY(-2px);
            box-shadow: 0px 6px 16px rgba(0,0,0,0.15);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Mobile responsive */
        @media (max-width: 480px) {
            .container {
                width: 85%;
                padding: 35px 25px;
            }
            h1 {
                font-size: 26px;
            }
            .btn {
                font-size: 16px;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Job Portal</h1>

    <a href="admin/adminLogin.jsp" class="btn">Admin Login</a>
    <a href="employer/employerLogin.jsp" class="btn">Employer Login</a>
    <a href="jobseeker/jobSeekerLogin.jsp" class="btn">Job Seeker Login</a>
</div>

</body>
</html>
