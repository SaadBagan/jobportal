<%@ page import="dao.JobDao, entity.Job, entity.User" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    JobDao dao = new JobDao();
    Job job = dao.getJobById(id);

    User user = (User) session.getAttribute("jobseeker");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Details</title>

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
            max-width: 750px;
            background: #ffffff;
            margin: auto;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
            animation: fadeIn 0.6s ease-out;
        }

        h2 {
            text-align: center;
            color: #1e293b;
            font-size: 30px;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .section-title {
            font-size: 20px;
            font-weight: 600;
            color: #334155;
            margin-top: 20px;
            margin-bottom: 6px;
        }

        p, .info-line {
            font-size: 16px;
            color: #475569;
            line-height: 1.6;
        }

        .info-line b {
            color: #1e293b;
        }

        textarea {
            white-space: pre-wrap;
        }

        button {
            width: 100%;
            padding: 15px;
            background: #0d6efd;
            color: white;
            font-size: 17px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin-top: 25px;
            transition: 0.25s ease-in-out;
            font-weight: 500;
        }

        button:hover {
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

    <h2>Job Details</h2>

    <div class="info-line"><b>Job Title:</b> <%= job.getTitle() %></div>
    <div class="info-line"><b>Company:</b> <%= job.getCompany().getName() %></div>

    <div class="section-title">Description</div>
    <p><%= job.getDescription() %></p>

    <div class="section-title">Job Information</div>
    <p class="info-line"><b>Location:</b> <%= job.getLocation() %></p>
    <p class="info-line"><b>Type:</b> <%= job.getType() %></p>

    <form action="../ApplyJobServlet" method="post">
        <input type="hidden" name="jobId" value="<%= job.getId() %>">
        <input type="hidden" name="userId" value="<%= user.getId() %>">
        <button type="submit">Apply Now</button>
    </form>

</div>

</body>
</html>
