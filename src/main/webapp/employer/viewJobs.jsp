<%@ page import="java.util.*, dao.CompanyDao, dao.JobDao, entity.Company, entity.Job, entity.User" %>

<%
    User emp = (User) session.getAttribute("employer");
    CompanyDao cdao = new CompanyDao();
    Company company = cdao.getCompanyByUserId(emp.getId());

    JobDao jdao = new JobDao();
    List<Job> jobs = (company != null) ? jdao.getJobsByCompany(company.getId()) : null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Jobs</title>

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
            max-width: 1100px;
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

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
            border-radius: 8px;
            overflow: hidden;
        }

        th {
            background: #0d6efd;
            color: white;
            padding: 14px;
            font-size: 15px;
            font-weight: 500;
            border: none;
            text-align: left;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 15px;
            color: #334155;
        }

        tr:hover {
            background: #f1f5f9;
        }

        .view-link {
            color: #0d6efd;
            text-decoration: none;
            font-weight: 500;
        }

        .view-link:hover {
            text-decoration: underline;
        }

        .no-data {
            text-align: center;
            padding: 20px;
            color: #64748b;
            font-size: 15px;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Your Posted Jobs</h2>

    <table>
        <tr>
            <th>Title</th>
            <th>Description</th>
            <th>Location</th>
            <th>Status</th>
            <th>Applicants</th>
        </tr>

        <% 
            if (jobs != null && !jobs.isEmpty()) {
                for (Job j : jobs) { 
        %>

        <tr>
            <td><%= j.getTitle() %></td>
            <td><%= j.getDescription() %></td>
            <td><%= j.getLocation() %></td>
            <td><%= j.getStatus() %></td>
            <td>
                <a class="view-link" href="applicants.jsp?jobId=<%= j.getId() %>">View</a>
            </td>
        </tr>

        <% 
                }
            } else { 
        %>

        <tr>
            <td colspan="5" class="no-data">No jobs posted yet</td>
        </tr>

        <% } %>

    </table>

</div>

</body>
</html>
