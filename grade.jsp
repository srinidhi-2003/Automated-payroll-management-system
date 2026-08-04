<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payroll System - Grade Master</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            color: #333;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 60%;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-top: 40px;
        }
        h1, h3 {
            text-align: center;
            color: #333;
        }
        table {
            width: 100%;
            margin-top: 20px;
        }
        td {
            padding: 8px;
        }
        td div {
            text-align: right;
            margin-right: 10px;
            font-weight: bold;
        }
        input[type="text"], input[type="textfield"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .button-container {
            text-align: center;
            margin-top: 20px;
        }
        input[type="submit"], input[type="reset"] {
            width: 100px;
            padding: 8px;
            margin: 5px;
            border: none;
            border-radius: 4px;
            color: #fff;
            cursor: pointer;
            font-size: 16px;
        }
        input[type="submit"] { background-color: #4CAF50; }
        input[type="reset"] { background-color: #00bcd4; }
        .delete-btn { background-color: #f44336; }
        .back-btn { background-color: #555; }
        input[type="submit"]:hover, input[type="reset"]:hover {
            opacity: 0.9;
        }
    </style>
    <script language="JavaScript">
        function back() {
            document.grade.action="./registration.jsp";
            document.grade.submit();
        }
        function delgrd() {
            document.grade.action="./deletegrade.jsp";
            document.grade.submit();
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Payroll System</h1>
        <hr>
        <h3>Grade Master</h3>
        <form action="./grademaster.jsp" name="grade">
            <table>
                <tr>
                    <td><div>Grade Code:</div></td>
                    <td><input type="text" name="gcode" placeholder="Enter grade code" required></td>
                </tr>
                <tr>
                    <td><div>Grade Description:</div></td>
                    <td><input type="text" name="gdesc" placeholder="Enter grade description" required></td>
                </tr>
                <tr>
                    <td><div>Starting Basic:</div></td>
                    <td><input type="text" name="sbasic" placeholder="Enter starting basic" required></td>
                </tr>
                <tr>
                    <td><div>Ending Basic:</div></td>
                    <td><input type="text" name="ebasic" placeholder="Enter ending basic" required></td>
                </tr>
                <tr>
                    <td><div>HRA Percentage:</div></td>
                    <td><input type="text" name="hra" placeholder="Enter HRA percentage" required></td>
                </tr>
                <tr>
                    <td><div>Conveyance Percentage:</div></td>
                    <td><input type="text" name="con" placeholder="Enter conveyance percentage" required></td>
                </tr>
            </table>
            <div class="button-container">
                <input type="submit" value="SAVE">
                <input type="reset" value="ADD NEW">
                <input type="submit" value="DELETE" class="delete-btn" onClick="delgrd()">
                <input type="submit" value="BACK" class="back-btn" onClick="back()">
            </div>
        </form>
    </div>
</body>
</html>
