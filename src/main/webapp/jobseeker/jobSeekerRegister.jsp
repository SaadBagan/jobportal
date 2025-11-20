<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Seeker Registration</title>

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            background: linear-gradient(to bottom right, #e9eff7, #d7e3f5);
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        .reg-box {
            width: 400px;
            background: #ffffff;
            padding: 40px 35px;
            border-radius: 14px;
            box-shadow: 0px 8px 25px rgba(0,0,0,0.1);
            animation: fadeIn 0.6s ease-out;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #1e293b;
            font-size: 26px;
            font-weight: 600;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-size: 15px;
            color: #334155;
            font-weight: 500;
        }

        input {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            margin-bottom: 18px;
            outline: none;
            background: #f8fafc;
            transition: 0.2s ease;
        }

        input:focus {
            border-color: #0d6efd;
            background: #ffffff;
            box-shadow: 0 0 0 2px rgba(13,110,253,0.15);
        }

        button {
            width: 100%;
            padding: 13px;
            font-size: 17px;
            font-weight: 500;
            background: #0d6efd;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.25s ease-in-out;
        }

        button:hover {
            background: #0650c7;
            transform: translateY(-2px);
            box-shadow: 0px 6px 14px rgba(0,0,0,0.15);
        }

        .login-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #0d6efd;
            font-weight: 500;
            text-decoration: none;
        }

        .login-link:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="reg-box">
    <h2>Job Seeker Registration</h2>

    <form action="../JobSeekerRegisterServlet" method="post">

        <label>Name</label>
        <input type="text" name="name" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Register</button>
    </form>

    <a href="jobSeekerLogin.jsp" class="login-link">Already registered? Login here</a>
</div>

</body>
</html>
