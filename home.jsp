<%@ page language="java" import="java.sql.*" errorPage="" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payroll Management System</title>
    <style>
        /* Reset some default browser styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f2f6fc;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            color: #333;
        }

        .container {
            max-width: 600px;
            width: 100%;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            text-align: center;
        }

        .title {
            font-size: 28px;
            color: #4a90e2;
            margin-bottom: 20px;
        }

        .title span {
            color: #333;
        }

        hr {
            border: 1px solid #4a90e2;
            margin: 20px 0;
        }

        .nav-links {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 20px;
        }

        .nav-links a {
            display: block;
            background-color: #4a90e2;
            color: white;
            text-decoration: none;
            font-size: 18px;
            font-weight: bold;
            padding: 12px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }

        .nav-links a:hover {
            background-color: #357abd;
        }

        .close-btn {
            margin-top: 30px;
            padding: 10px 20px;
            font-size: 16px;
            color: #333;
            background-color: #eee;
            border: 1px solid #ddd;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .close-btn:hover {
            background-color: #ccc;
        }

        /* Responsive styles */
        @media (max-width: 600px) {
            .container {
                padding: 15px;
            }

            .title {
                font-size: 24px;
            }

            .nav-links a {
                font-size: 16px;
                padding: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1 class="title">Payroll <span>Management System</span></h1>
        <hr>
        <div class="nav-links">
            <a href="./registration.jsp">Registration</a>
            <a href="./reports.htm">Reports</a>
        </div>
        <button class="close-btn" onclick="window.close()">Close</button>
    </div>
</body>
</html>
