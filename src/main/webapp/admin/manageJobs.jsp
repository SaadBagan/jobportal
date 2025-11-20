<%@ page import="java.util.*, entity.Job" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Jobs</title>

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

        /* Buttons */
        .btn {
            padding: 9px 16px;
            border-radius: 6px;
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            margin-right: 6px;
            display: inline-block;
            transition: 0.25s ease;
        }

        .approve { background: #16a34a; }
        .approve:hover { background: #12893e; }

        .reject { background: #dc2626; }
        .reject:hover { background: #b31f1f; }

        .no-data {
            text-align: center;
            padding: 20px;
            color: #64748b;
        }

        /* Fade animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Manage Job Postings</h2>

    <table>
        <tr>
            <th>Title</th>
            <th>Company</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>

        <%
            List<Job> jobs = (List<Job>) request.getAttribute("jobs");

            if (jobs != null && !jobs.isEmpty()) {
                for (Job j : jobs) {
        %>

        <tr>
            <td><%= j.getTitle() %></td>
            <td><%= j.getCompany().getName() %></td>
            <td><%= j.getStatus() %></td>
            <td>
                <a class="btn approve"
                   href="<%= request.getContextPath() %>/ApproveJobServlet?id=<%= j.getId() %>">
                    Approve
                </a>

                <a class="btn reject"
                   href="<%= request.getContextPath() %>/RejectJobServlet?id=<%= j.getId() %>">
                    Reject
                </a>
            </td>
        </tr>

        <% 
                }
            } else { %>

        <tr>
            <td colspan="4" class="no-data">No jobs found</td>
        </tr>

        <% } %>

    </table>

</div>

</body>
</html>
