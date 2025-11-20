<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employer Dashboard</title>

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            padding: 40px 0;
            background: #eef2f7;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        .container {
            width: 90%;
            max-width: 700px;
            background: #ffffff;
            margin: auto;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.10);
            animation: fadeIn 0.6s ease-out;
            text-align: center;
        }

        h2 {
            color: #1e293b;
            font-size: 30px;
            margin-bottom: 30px;
            font-weight: 600;
        }

        .menu-link {
            display: block;
            width: 100%;
            padding: 15px;
            margin: 12px 0;
            background: #0d6efd;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 500;
            transition: 0.25s ease-in-out;
        }

        .menu-link:hover {
            background: #0650c7;
            transform: translateY(-2px);
            box-shadow: 0px 6px 14px rgba(0,0,0,0.15);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Employer Dashboard</h2>

    <a href="addCompany.jsp" class="menu-link">Add / Update Company Profile</a>
    <a href="postJob.jsp" class="menu-link">Post a New Job</a>
    <a href="viewJobs.jsp" class="menu-link">View Posted Jobs</a>
</div>

</body>
</html>
