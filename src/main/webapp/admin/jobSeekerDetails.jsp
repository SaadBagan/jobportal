<%@ page import="java.util.*, dao.UserDao, dao.ApplicationDao, entity.User, entity.Application" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Seeker Details</title>

    <style>
        * { box-sizing: border-box; }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: #eef2f7;
            margin: 0;
            padding: 40px 0;
        }

        .container {
            width: 90%;
            max-width: 950px;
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
            margin-bottom: 25px;
            font-weight: 600;
        }

        .section-title {
            margin-top: 30px;
            margin-bottom: 12px;
            font-size: 22px;
            font-weight: 600;
            color: #334155;
            border-bottom: 2px solid #e2e8f0;
            padding-bottom: 6px;
        }

        .info-box {
            margin-top: 18px;
            background: #f8fafc;
            border-left: 4px solid #0d6efd;
            padding: 20px;
            border-radius: 8px;
        }

        .info-item {
            margin-bottom: 10px;
            font-size: 16px;
            color: #475569;
        }

        /* Table */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th {
            background: #0d6efd;
            color: white;
            padding: 14px;
            font-size: 15px;
            font-weight: 500;
            border: none;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 15px;
            color: #334155;
            text-align: center;
        }

        tr:hover {
            background: #f1f5f9;
        }

        .no-data {
            text-align: center;
            padding: 20px;
            color: #64748b;
        }

        /* Smooth load animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    UserDao udao = new UserDao();
    User user = udao.getUserById(id);

    ApplicationDao adao = new ApplicationDao();
    List<Application> apps = adao.getApplicationsByUser(id);
%>

<div class="container">

    <h2>Job Seeker Details</h2>

    <% if (user != null) { %>

        <div class="section-title">Basic Information</div>

        <div class="info-box">
            <div class="info-item"><strong>Name:</strong> <%= user.getName() %></div>
            <div class="info-item"><strong>Email:</strong> <%= user.getEmail() %></div>
        </div>

        <div class="section-title">Applications Submitted</div>

        <table>
            <tr>
                <th>Job Title</th>
                <th>Status</th>
                <th>Applied On</th>
            </tr>

            <% if (apps != null && !apps.isEmpty()) {
                   for (Application a : apps) { %>

                <tr>
                    <td><%= a.getJob().getTitle() %></td>
                    <td><%= a.getStatus() %></td>
                    <td><%= a.getAppliedDate() %></td>
                </tr>

            <% } } else { %>

                <tr>
                    <td colspan="3" class="no-data">No applications found</td>
                </tr>

            <% } %>
        </table>

    <% } else { %>

        <h3 style="text-align:center; color:#d90429;">User not found!</h3>

    <% } %>

</div>

</body>
</html>
