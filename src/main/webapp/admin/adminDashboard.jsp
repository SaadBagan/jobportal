<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            background: #eef2f7;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        /* Header Bar */
        .header {
            width: 100%;
            background: #0d6efd;
            color: white;
            padding: 18px 40px;
            font-size: 24px;
            font-weight: 600;
            letter-spacing: 0.5px;
            box-shadow: 0px 2px 10px rgba(0,0,0,0.1);
        }

        /* Card Container */
        .container {
            width: 90%;
            max-width: 900px;
            margin: 50px auto;
            text-align: center;
        }

        h2 {
            color: #1e293b;
            margin-bottom: 25px;
            font-size: 28px;
            font-weight: 600;
        }

        /* Dashboard Button Style */
        .btn {
            display: inline-block;
            width: 260px;
            padding: 16px;
            margin: 18px;
            background: #0d6efd;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: 500;
            transition: 0.25s ease-in-out;
            box-shadow: 0px 3px 10px rgba(0,0,0,0.08);
        }

        .btn:hover {
            background: #0650c7;
            transform: translateY(-3px);
            box-shadow: 0px 6px 18px rgba(0,0,0,0.15);
        }

        /* Responsive */
        @media (max-width: 600px) {
            .btn {
                width: 90%;
                margin: 12px auto;
            }

            .header {
                font-size: 20px;
                padding: 16px 20px;
            }
        }
    </style>
</head>

<body>

    <div class="header">Admin Dashboard</div>

    <div class="container">
        <h2>Manage Portal</h2>

        <!-- View Employers -->
        <a href="../ViewEmployersServlet" class="btn">View Employers</a>

        <!-- View Job Seekers -->
        <a href="../ViewJobSeekersServlet" class="btn">View Job Seekers</a>

        <!-- Manage / Approve Jobs -->
        <a href="../AdminViewJobsServlet" class="btn">Manage Jobs</a>
    </div>

</body>
</html>
