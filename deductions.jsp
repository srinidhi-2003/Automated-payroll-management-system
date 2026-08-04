<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" %>
<html>
<head>
    <title>Deductions Master</title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
    <style>
        body { 
            background-color: #f4f4f9; 
            font-family: Arial, sans-serif; 
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            width: 50%;
            background-color: #ffffff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        h1 {
            color: #444;
            font-size: 1.8em;
        }
        h2 {
            color: #666;
            font-size: 1.2em;
            margin-top: 10px;
            font-weight: normal;
        }
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }
        table td {
            padding: 10px;
        }
        table input[type="text"], 
        table select {
            width: 100%;
            padding: 8px;
            border-radius: 5px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }
        .btn {
            width: 100px;
            padding: 10px;
            margin: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-save { background-color: #4CAF50; color: white; }
        .btn-reset { background-color: #f0ad4e; color: white; }
        .btn-delete { background-color: #d9534f; color: white; }
        .btn-back { background-color: #5bc0de; color: white; }
    </style>
    <script>
        function checkMonth() {
            var monthField = document.deduct.month;
            var month = parseInt(monthField.value);
            if (isNaN(month) || month < 1 || month > 12) {
                alert("Month should be between 1 and 12");
                monthField.focus();
                monthField.value = "";
            }
        }
        function submitDeduction(actionUrl) {
            document.deduct.action = actionUrl;
            document.deduct.submit();
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Payroll Management System</h1>
        <hr>
        <h2>Deductions Master</h2>

        <form name="deduct" method="post">
            <% 
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/payroll", "root", "root");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("select * from employee");
            %>
            <table>
                <tr>
                    <td>Year:</td>
                    <td><input type="text" name="year"></td>
                    <td>Month:</td>
                    <td><input type="text" name="month" onblur="checkMonth()"></td>
                </tr>
                <tr>
                    <td>Employee Code:</td>
                    <td>
                        <select name="empid" onchange="submitDeduction('./deduction.jsp')">
                            <option value="">-- Select --</option>
                            <% while(rs.next()) { %>
                                <option value="<%= rs.getString(1) %>"><%= rs.getString(1) %></option>
                            <% } %>
                        </select>
                    </td>
                    <td>Employee Name:</td>
                    <td><input type="text" name="empname"></td>
                </tr>
                <tr>
                    <td>Department Code:</td><td><input type="text" name="deptcode"></td>
                    <td>Designation Code:</td><td><input type="text" name="desncode"></td>
                </tr>
                <tr>
                    <td>Other Earnings-I:</td><td><input type="text" name="oe1"></td>
                    <td>Other Earnings-II:</td><td><input type="text" name="oe2"></td>
                </tr>
                <tr>
                    <td>Income Tax:</td><td><input type="text" name="it"></td>
                    <td>Other Deductions-I:</td><td><input type="text" name="od1"></td>
                </tr>
                <tr>
                    <td>Other Deductions-II:</td><td><input type="text" name="od2"></td>
                    <td>Other Deductions-III:</td><td><input type="text" name="od3"></td>
                </tr>
            </table>
            
            <div>
                <button type="button" class="btn btn-save" onclick="submitDeduction('./save_deduct.jsp')">SAVE</button>
                <button type="reset" class="btn btn-reset">ADD NEW</button>
                <button type="button" class="btn btn-delete" onclick="submitDeduction('./del_deduct.jsp')">DELETE</button>
                <button type="button" class="btn btn-back" onclick="history.back()">BACK</button>
            </div>
            <% 
            } catch (Exception e) {
                out.println("Database connection error: " + e.getMessage());
            } %>
        </form>
    </div>
</body>
</html>
