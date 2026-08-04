<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payroll Report</title>
    <style>
        body {
            background-color: #f4f6f9;
            font-family: Arial, sans-serif;
            color: #333;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 85%;
            margin: 30px auto;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            color: #007bff;
            font-size: 2rem;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            padding: 10px;
            text-align: center;
            border: 1px solid #ddd;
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
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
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
    <h2>Payroll Report</h2>
    <table>
        <thead>
            <tr>
                <th>EmpCode</th>
                <th>Name</th>
                <th>Address</th>
                <th>DeptCode</th>
                <th>DesnCode</th>
                <th>Grade</th>
                <th>Basic</th>
                <th>Year</th>
                <th>Month</th>
                <th>OE-1</th>
                <th>OE-2</th>
                <th>IT</th>
                <th>OD-1</th>
                <th>OD-2</th>
                <th>OD-3</th>
            </tr>
        </thead>
        <tbody>
            <% 
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/payroll", "root", "root");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM employee, deductions WHERE employee.empid = deductions.empid");
            while(rs.next()) { %>
            <tr>
                <td><%= rs.getString(1) %></td>
                <td><%= rs.getString(2) %></td>
                <td><%= rs.getString(5) %></td>
                <td><%= rs.getString(6) %></td>
                <td><%= rs.getString(7) %></td>
                <td><%= rs.getString(8) %></td>
                <td><%= rs.getInt(9) %></td>
                <td><%= rs.getInt(15) %></td>
                <td><%= rs.getInt(16) %></td>
                <td><%= rs.getInt(21) %></td>
                <td><%= rs.getInt(22) %></td>
                <td><%= rs.getInt(23) %></td>
                <td><%= rs.getInt(24) %></td>
                <td><%= rs.getInt(25) %></td>
                <td><%= rs.getInt(26) %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <div class="button-container">
        <input type="button" value="Back" onclick="history.back()">
    </div>
</div>

</body>
</html>
