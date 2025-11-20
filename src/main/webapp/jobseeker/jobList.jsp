<%@ page import="dao.JobDao, entity.Job, java.util.*" %>

<%
    JobDao dao = new JobDao();
    List<Job> jobs = dao.getApprovedJobs();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Available Jobs</title>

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

    <h2>Available Jobs</h2>

    <table>
        <tr>
            <th>Title</th>
            <th>Location</th>
            <th>Company</th>
            <th>Details</th>
        </tr>

        <% if (jobs != null && !jobs.isEmpty()) {
               for (Job j : jobs) { %>

        <tr>
            <td><%= j.getTitle() %></td>
            <td><%= j.getLocation() %></td>
            <td><%= j.getCompany().getName() %></td>
            <td>
                <a class="view-link" href="jobDetails.jsp?id=<%= j.getId() %>">View</a>
            </td>
        </tr>

        <%   }
           } else { %>

        <tr>
            <td colspan="4" class="no-data">No jobs available</td>
        </tr>

        <% } %>

    </table>

</div>

</body>
</html>
