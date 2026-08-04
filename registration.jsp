<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payroll Management System - Registration</title>
    <style>
        /* General reset and styling */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #e8f1fc;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            color: #333;
        }

        .container {
            max-width: 480px;
            width: 100%;
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
            padding: 25px 35px;
            text-align: center;
        }

        h1 {
            font-size: 1.8em;
            color: #2b78e4;
            margin-bottom: 10px;
        }

        hr {
            border: 0;
            height: 2px;
            background-color: #2b78e4;
            margin: 15px 0 25px;
        }

        .link-list {
            display: flex;
            flex-direction: column;
            gap: 12px;
            margin-top: 20px;
        }

        .link-list a {
            display: block;
            color: #fff;
            background-color: #2b78e4;
            text-decoration: none;
            font-weight: 600;
            font-size: 1em;
            padding: 12px;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }

        .link-list a:hover {
            background-color: #1e5fa3;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .back-btn {
            margin-top: 25px;
            padding: 12px 20px;
            font-size: 1em;
            background-color: #ddd;
            border: 1px solid #bbb;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .back-btn:hover {
            background-color: #bbb;
        }

        /* Responsive design */
        @media (max-width: 500px) {
            .container {
                padding: 20px;
            }

            h1 {
                font-size: 1.6em;
            }

            .link-list a {
                font-size: 0.9em;
                padding: 10px;
            }

            .back-btn {
                font-size: 0.9em;
                padding: 10px 16px;
            }
        }
    </style>
    <script>
        function back() {
            document.reg.action = "./home.jsp";
            document.reg.submit();
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Payroll Management System</h1>
        <hr>
        <form name="reg">
            <div class="link-list">
                <a href="./employee.jsp">Employee Master</a>
                <a href="./deductions.jsp">Deductions Master</a>
                <a href="./department.htm">Department Master</a>
                <a href="./designation.jsp">Designation Master</a>
                <a href="./grade.jsp">Grade Master</a>
            </div>
            <button type="button" class="back-btn" onclick="back()">Back</button>
        </form>
    </div>
</body>
</html>
