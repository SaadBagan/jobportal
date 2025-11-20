<%@ page import="java.util.*, entity.User, dao.CompanyDao, entity.Company" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employers List</title>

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
            text-align: left;
            border: none;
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

        /* View link */
        .view-link {
            color: #0d6efd;
            text-decoration: none;
            font-weight: 500;
        }

        .view-link:hover {
            text-decoration: underline;
        }

        /* Add Employer Button */
        .btn-add {
            display: block;
            width: 220px;
            margin: 30px auto 0;
            padding: 14px;
            background: #16a34a;
            color: white;
            text-decoration: none;
            text-align: center;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            transition: 0.25s ease;
        }

        .btn-add:hover {
            background: #12893e;
            transform: translateY(-2px);
            box-shadow: 0px 6px 14px rgba(0,0,0,0.15);
        }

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

    <h2>Employers List</h2>

    <table>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Company</th>
            <th>Details</th>
        </tr>

        <%
            List<User> list = (List<User>) request.getAttribute("employers");
            CompanyDao cdao = new CompanyDao();

            if (list != null && !list.isEmpty()) {
                for (User u : list) {
                    Company comp = cdao.getCompanyByUserId(u.getId());
        %>

        <tr>
            <td><%= u.getName() %></td>
            <td><%= u.getEmail() %></td>
            <td><%= (comp != null) ? comp.getName() : "No Company Added" %></td>
            <td>
                <a class="view-link" href="admin/employerDetails.jsp?id=<%= u.getId() %>">View</a>
            </td>
        </tr>

        <% 
                }
            } else { %>

        <tr>
            <td colspan="4" class="no-data">No Employers Found</td>
        </tr>

        <% } %>

    </table>

    <a href="<%= request.getContextPath() %>/admin/addEmployer.jsp" class="btn-add">Add Employer</a>

</div>

</body>
</html>
