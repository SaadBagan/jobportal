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
    <title>Post Job</title>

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

        .error-msg {
            text-align: center;
            font-size: 16px;
            color: #d90429;
            background: #ffe5e8;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-weight: 500;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-size: 15px;
            color: #334155;
            font-weight: 500;
        }

        input, textarea, select {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            margin-bottom: 18px;
            outline: none;
            background: #f8fafc;
            transition: 0.2s ease;
        }

        input:focus, textarea:focus, select:focus {
            border-color: #0d6efd;
            background: #ffffff;
            box-shadow: 0 0 0 2px rgba(13,110,253,0.15);
        }

        textarea {
            height: 140px;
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

    <h2>Post a Job</h2>

    <% if (company == null) { %>

        <div class="error-msg">
            Please add your company profile before posting a job.
        </div>

    <% } else { %>

    <form action="../PostJobServlet" method="post">

        <input type="hidden" name="companyId" value="<%= company.getId() %>">

        <label>Job Title</label>
        <input type="text" name="title" required>

        <label>Description</label>
        <textarea name="description" required></textarea>

        <label>Location</label>
        <input type="text" name="location" required>

        <label>Job Type</label>
        <select name="type" required>
            <option>Full-time</option>
            <option>Part-time</option>
            <option>Internship</option>
        </select>

        <button type="submit">Submit</button>
    </form>

    <% } %>

</div>

</body>
</html>
