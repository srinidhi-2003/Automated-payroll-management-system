<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payroll Management System</title>
    <style>
        body {
            background-color: #f0f4f8;
            font-family: Arial, sans-serif;
            color: #333;
            margin: 0;
            padding: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
        .welcome-container {
            text-align: center;
            background-color: #ffffff;
            padding: 50px;
            border-radius: 10px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
            width: 80%;
            max-width: 600px;
        }
        .logo {
            width: 100px;
            height: 100px;
            background-image: url('logo-placeholder.png'); /* Replace with your actual logo path */
            background-size: cover;
            margin: 0 auto;
            border-radius: 50%;
        }
        h1 {
            color: #007bff;
            font-size: 2.5rem;
            margin: 20px 0;
            font-weight: bold;
        }
        p {
            font-size: 1.2rem;
            color: #555;
            margin-top: 10px;
        }
        .divider {
            width: 80%;
            height: 2px;
            background-color: #007bff;
            margin: 30px auto;
        }
        .loading-text {
            font-size: 1rem;
            color: #777;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <div class="welcome-container">
        <div class="logo"></div>
        <h1>Welcome to the Payroll Management System</h1>
        <p>Manage your payroll efficiently and effortlessly</p>
        <div class="divider"></div>
        <p class="loading-text">Redirecting to the home page...</p>
    </div>
    <%
        response.setHeader("refresh", "3;url=./home.jsp");
    %>
</body>
</html>
