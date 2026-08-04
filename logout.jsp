<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout - Online Results</title>
    <style>
        /* Basic reset and styling */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }
        
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #ffffd9;
            color: #333;
        }
        
        /* Container styling */
        .container {
            text-align: center;
            padding: 40px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            max-width: 400px;
            width: 100%;
        }

        h1 {
            font-size: 24px;
            color: #666666;
            margin-bottom: 20px;
        }
        
        p {
            font-size: 16px;
            color: #666;
            margin-bottom: 30px;
        }
        
        /* Sign-in button */
        .signin-btn {
            display: inline-block;
            text-decoration: none;
            color: #fff;
            background-color: #999999;
            padding: 12px 24px;
            font-weight: bold;
            font-size: 16px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        
        .signin-btn:hover {
            background-color: #777777;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>You have successfully logged out</h1>
        <p>Thank you for using the Online Results System.</p>
        <a href="./welcome.jsp" class="signin-btn">Sign In</a>
    </div>
</body>
</html>
