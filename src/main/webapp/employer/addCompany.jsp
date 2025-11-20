<%@ page import="dao.CompanyDao, entity.Company, entity.User" %>

<%
    User emp = (User) session.getAttribute("employer");
    CompanyDao dao = new CompanyDao();
    Company company = dao.getCompanyByUserId(emp.getId());
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Company Profile</title>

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
            max-width: 550px;
            background: #ffffff;
            margin: auto;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.10);
            animation: fadeIn 0.6s ease-out;
        }

        h2 {
            text-align: center;
            color: #1e293b;
            font-size: 28px;
            margin-bottom: 25px;
            font-weight: 600;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-size: 15px;
            color: #334155;
            font-weight: 500;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            margin-bottom: 18px;
            outline: none;
            transition: 0.2s ease;
            background: #f8fafc;
        }

        input:focus, textarea:focus {
            border-color: #0d6efd;
            background: #ffffff;
            box-shadow: 0 0 0 2px rgba(13,110,253,0.15);
        }

        textarea {
            height: 120px;
            resize: none;
        }

        button {
            width: 100%;
            padding: 14px;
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

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Company Profile</h2>

    <form action="../AddCompanyServlet" method="post">

        <input type="hidden" name="userId" value="<%= emp.getId() %>">

        <label>Company Name</label>
        <input type="text" name="name"
               value="<%= (company != null) ? company.getName() : "" %>"
               required>

        <label>Description</label>
        <textarea name="description"><%= (company != null) ? company.getDescription() : "" %></textarea>

        <button type="submit">Save</button>

    </form>

</div>

</body>
</html>
