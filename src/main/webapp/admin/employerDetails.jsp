<%@ page import="java.util.*, dao.CompanyDao, dao.JobDao, entity.Company, entity.Job" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employer Details</title>

    <style>
        * {
            box-sizing: border-box;
        }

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
            font-weight: 600;
            margin-bottom: 25px;
        }

        .section-title {
            margin-top: 35px;
            text-align: left;
            font-size: 22px;
            color: #334155;
            font-weight: 600;
            padding-bottom: 8px;
            border-bottom: 2px solid #e2e8f0;
        }

        .info-box {
            margin-top: 18px;
            padding: 20px;
            background: #f8fafc;
            border-left: 4px solid #0d6efd;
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
            padding: 20px;
            text-align: center;
            color: #64748b;
            font-size: 15px;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    CompanyDao cdao = new CompanyDao();
    Company company = cdao.getCompanyByUserId(id);

    JobDao jdao = new JobDao();
    List<Job> jobs = (company != null) ? jdao.getJobsByCompany(company.getId()) : null;
%>

<div class="container">

    <h2>Employer Details</h2>

    <% if (company != null) { %>

        <div class="section-title">Basic Information</div>

        <div class="info-box">
            <div class="info-item"><strong>Employer Name:</strong> <%= company.getUser().getName() %></div>
            <div class="info-item"><strong>Company Name:</strong> <%= company.getName() %></div>
            <div class="info-item"><strong>Description:</strong> <%= company.getDescription() %></div>
        </div>

        <div class="section-title">Jobs Posted</div>

        <table>
            <tr>
                <th>Job Title</th>
                <th>Description</th>
                <th>Location</th>
                <th>Status</th>
            </tr>

            <% if (jobs != null && !jobs.isEmpty()) { 
                   for (Job j : jobs) { %>

                <tr>
                    <td><%= j.getTitle() %></td>
                    <td><%= j.getDescription() %></td>
                    <td><%= j.getLocation() %></td>
                    <td><%= j.getStatus() %></td>
                </tr>

            <% } } else { %>

                <tr>
                    <td colspan="4" class="no-data">No jobs posted by this employer</td>
                </tr>

            <% } %>
        </table>

    <% } else { %>

        <h3 style="text-align:center; color:#d90429;">Employer not found!</h3>

    <% } %>

</div>

</body>
</html>
