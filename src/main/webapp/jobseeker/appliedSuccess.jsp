<!DOCTYPE html>
<html>
<head>
<title>Application Submitted</title>
<style>
body {
    font-family: Segoe UI, Arial;
    background: #eef2f7;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}
.box {
    background: #fff;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    text-align: center;
}
button {
    margin-top: 15px;
    padding: 10px 18px;
    background: #0d6efd;
    color: #fff;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}
button:hover {
    background: #0650c7;
}
</style>
</head>
<body>
<div class="box">
    <h2>Applied Successfully!</h2>
    <p>Your application has been submitted.</p>

    <button onclick="window.location.href='jobList.jsp'">Back to Jobs</button>
</div>
</body>
</html>
