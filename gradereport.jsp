<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Grade Report</title>
    <style>
        body {
            background-color: #f4f6f9;
            font-family: Arial, sans-serif;
            color: #333;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 80%;
            margin: 50px auto;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            font-size: 2rem;
            color: #007bff;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        table, th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        th {
            background-color: #007bff;
            color: white;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .button-container {
            text-align: center;
            margin-top: 20px;
        }
        .button-container input {
            width: 100px;
            height: 35px;
            font-size: 1rem;
            color: white;
            background-color: #007bff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .button-container input:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Grade Report</h2>
    <table>
        <thead>
            <tr>
                <th>Grade Code</th>
                <th>Grade Desc</th>
                <th>Starting Basic</th>
                <th>Ending Basic</th>
                <th>HRA</th>
                <th>Con Per</th>
            </tr>
        </thead>
        <tbody>
            <% 
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/payroll", "root", "root");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("select * from grade order by gcode");
            while(rs.next()) { %>
            <tr>
                <td><%= rs.getString(1) %></td>
                <td><%= rs.getString(2) %></td>
                <td><%= rs.getDouble(3) %></td>
                <td><%= rs.getDouble(4) %></td>
                <td><%= rs.getDouble(5) %></td>
                <td><%= rs.getDouble(6) %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <div class="button-container">
        <input type="button" value="BACK" onclick="history.back()">
    </div>
</div>

</body>
</html>
