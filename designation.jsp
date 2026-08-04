<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" %>
<!DOCTYPE HTML>
<html>
<head>
    <title>Department Master</title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
    <style>
        body {
            background-color: #f9f9fc;
            font-family: Arial, sans-serif;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            width: 50%;
            background-color: #fff;
            padding: 20px 40px;
            border-radius: 10px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        h1 {
            color: #444;
            font-size: 1.8em;
            margin-bottom: 5px;
        }
        h3 {
            color: #666;
            font-size: 1.2em;
            margin-top: 0;
            font-weight: normal;
        }
        hr {
            border: 0.5px solid #ddd;
            margin: 20px 0;
        }
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: separate;
            border-spacing: 0 10px;
        }
        td {
            padding: 10px;
            text-align: left;
            font-weight: bold;
            color: #555;
        }
        input[type="text"], select {
            width: 100%;
            padding: 8px;
            border-radius: 5px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }
        .btn {
            width: 100px;
            padding: 10px;
            margin: 10px 5px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }
        .btn-save { background-color: #4CAF50; color: white; }
        .btn-reset { background-color: #f0ad4e; color: white; }
        .btn-back { background-color: #5bc0de; color: white; }
    </style>
    <script>
        function back() {
            document.dept1.action = "./registration.jsp";
            document.dept1.submit();
        }
        function validateDeptCode() {
            var deptCode = document.dept1.deptcode.value;
            if (!isNaN(deptCode)) {
                alert("Please enter a valid department code.");
                document.dept1.deptcode.focus();
                document.dept1.deptcode.value = "";
            }
        }
        function validateDeptDesc() {
            var deptDesc = document.dept1.deptdesc.value;
            if (!isNaN(deptDesc)) {
                alert("Please enter a valid department description.");
                document.dept1.deptdesc.focus();
                document.dept1.deptdesc.value = "";
            }
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Payroll Management System</h1>
        <hr>
        <h3>Designation Master</h3>

        <form action="./desnmaster.jsp" name="dept1" method="post">
            <% 
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/payroll", "root", "root");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("select deptcode from deptmaster");
            %>
            <table>
                <tr>
                    <td>Dept Code:</td>
                    <td>
                        <select name="deptcode" onchange="validateDeptCode()">
                            <option value="">-- Select --</option>
                            <% while(rs.next()) { %>
                                <option value="<%= rs.getString(1) %>"><%= rs.getString(1) %></option>
                            <% } %>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Designation Code:</td>
                    <td><input type="text" name="desncode"></td>
                </tr>
                <tr>
                    <td>Designation Description:</td>
                    <td><input type="text" name="desndesc" onblur="validateDeptDesc()"></td>
                </tr>
            </table>
            
            <div>
                <button type="submit" class="btn btn-save">SAVE</button>
                <button type="reset" class="btn btn-reset">ADD NEW</button>
                <button type="button" class="btn btn-back" onclick="back()">BACK</button>
            </div>
            <% 
            } catch (Exception e) {
                out.println("Database connection error: " + e.getMessage());
            } %>
        </form>
    </div>
</body>
</html>
