<!DOCTYPE html>
<html>
<head>
    <title>Add Employer</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f6f9;
            padding: 40px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .form-box {
            width: 40%;
            background: white;
            padding: 25px;
            margin: auto;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
            border-radius: 6px;
        }
        input {
            width: 90%;
            padding: 10px;
            margin-bottom: 15px;
            margin-left: 5%;
        }
        button {
            width: 95%;
            padding: 12px;
            background: #28a745;
            color: white;
            border: none;
            border-radius: 6px;
            margin-left: 2.5%;
            font-size: 16px;
        }
        button:hover {
            background: #1e7e34;
        }
    </style>
</head>
<body>

<h2>Add Employer</h2>

<div class="form-box">

    <form action="../AddEmployerServlet" method="post">

        <input type="text" name="name" placeholder="Employer Name" required><br>

        <input type="email" name="email" placeholder="Email" required><br>

        <input type="password" name="password" placeholder="Password" required><br>

        <button type="submit">Add Employer</button>

    </form>

</div>

</body>
</html>
