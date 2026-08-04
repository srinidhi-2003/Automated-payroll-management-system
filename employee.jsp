<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*, java.io.*, javax.servlet.*, javax.servlet.http.*" errorPage="" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Personal Master</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        /* General reset and styling */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f4f8ff;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            max-width: 800px;
            width: 100%;
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        h1, h2 {
            color: #0073e6;
            margin-bottom: 20px;
        }

        hr {
            border: 1px solid #0073e6;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            margin: 10px 0;
        }

        td {
            padding: 10px;
        }

        label {
            color: #555;
            font-weight: bold;
        }

        input[type="text"], select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .btn {
            margin-top: 20px;
            display: flex;
            justify-content: center;
            gap: 10px;
        }

        .btn input[type="submit"],
        .btn input[type="reset"] {
            width: 100px;
            padding: 10px;
            border: none;
            background-color: #0073e6;
            color: #fff;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn input[type="submit"]:hover,
        .btn input[type="reset"]:hover {
            background-color: #005bb5;
        }

        /* Responsive design */
        @media (max-width: 600px) {
            .container {
                padding: 15px;
            }

            h1, h2 {
                font-size: 18px;
            }

            td {
                padding: 5px;
            }

            .btn input[type="submit"],
            .btn input[type="reset"] {
                width: 80px;
                padding: 8px;
            }
        }
    </style>
    <script>
        function back() {
            document.employee.action = "";
            document.employee.submit();
        }

        function empsave() {
            document.employee.action = "";
            document.employee.submit();
        }

        function delete1() {
            document.employee.action = "";
            document.employee.submit();
        }

        function idcheck() {
            var id = document.employee.empid.value;
            if (!isNaN(id)) {
                alert("Please enter a value that starts with a string.");
                document.employee.empid.focus();
                document.employee.empid.value = "";
            }
        }

        function namecheck() {
            var name = document.employee.empname.value;
            if (!isNaN(name)) {
                alert("Please enter a value that starts with a string.");
                document.employee.empname.focus();
                document.employee.empname.value = "";
            }
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>PAYROLL SYSTEM</h1>
        <hr>
        <h2>Employee Personal Master</h2>

        <form name="employee" method="post">
            <table>
                <tr>
                    <td><label>Employee Code:</label></td>
                    <td><input type="text" name="empid" id="empid" onclick="idcheck()" required></td>
                    <td><label>Employee Name:</label></td>
                    <td><input type="text" name="empname" onclick="namecheck()" required></td>
                </tr>
                <tr>
                    <td><label>Date of Joining:</label></td>
                    <td><input type="text" name="jdate" placeholder="DD-MM-YYYY"></td>
                    <td><label>Date of Birth:</label></td>
                    <td><input type="text" name="dob" placeholder="DD-MM-YYYY"></td>
                </tr>
                <tr>
                    <td><label>Address:</label></td>
                    <td><input type="text" name="address"></td>
                    <td><label>Dept Code:</label></td>
                    <td>
                        <select name="dept">
                            <% 
                                Class.forName("com.mysql.jdbc.Driver");
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/payroll", "root", "root");
                                Statement st = con.createStatement();
                                ResultSet rs = st.executeQuery("select deptcode from deptmaster");
                                while(rs.next()) {
                            %>
                                <option><%= rs.getString(1) %></option>
                            <% } %>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td><label>Desn Code:</label></td>
                    <td>
                        <select name="desn">
                            <% 
                                ResultSet rs2 = st.executeQuery("select desncode from desnmaster");
                                while(rs2.next()) {
                            %>
                                <option><%= rs2.getString(1) %></option>
                            <% } %>
                        </select>
                    </td>
                    <td><label>Grade Code:</label></td>
                    <td>
                        <select name="grade">
                            <% 
                                ResultSet rs1 = st.executeQuery("select gcode from grade");
                                while(rs1.next()) {
                            %>
                                <option><%= rs1.getString(1) %></option>
                            <% } %>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td><label>Salary:</label></td>
                    <td><input type="text" name="salary"></td>
                    <td><label>PF Indicator (Yes/No):</label></td>
                    <td><input type="text" name="pfindicator"></td>
                </tr>
                <tr>
                    <td><label>PF Number:</label></td>
                    <td><input type="text" name="pfnumber"></td>
                    <td><label>Casual Leaves:</label></td>
                    <td><input type="text" name="cleaves"></td>
                </tr>
                <tr>
                    <td><label>Earned Leaves:</label></td>
                    <td><input type="text" name="eleaves"></td>
                    <td><label>Sick Leaves:</label></td>
                    <td><input type="text" name="sleaves"></td>
                </tr>
            </table>

            <!-- Display Form Submission Results -->
            <%
                if ("POST".equalsIgnoreCase(request.getMethod())) {
                    // Get form data from request
                    String empid = request.getParameter("empid");
                    String empname = request.getParameter("empname");
                    String jdate = request.getParameter("jdate");
                    String dob = request.getParameter("dob");
                    String address = request.getParameter("address");
                    String deptcode = request.getParameter("dept");
                    String desncode = request.getParameter("desn");
                    String gradecode = request.getParameter("grade");
                    String salary = request.getParameter("salary");
                    String pfindicator = request.getParameter("pfindicator");
                    String pfnumber = request.getParameter("pfnumber");
                    String casualleaves = request.getParameter("cleaves");
                    String earnedleaves = request.getParameter("eleaves");
                    String sickleaves = request.getParameter("sleaves");

                    // Example of saving the data (you can modify this as per your database logic)
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/payroll", "root", "root");
                    PreparedStatement ps = con.prepareStatement("INSERT INTO employee (empid, empname, jdate, dob, address, deptcode, desncode, gradecode, salary, pfindicator, pfnumber, casualleaves, earnedleaves, sickleaves) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
                    ps.setString(1, empid);
                    ps.setString(2, empname);
                    ps.setString(3, jdate);
                    ps.setString(4, dob);
                    ps.setString(5, address);
                    ps.setString(6, deptcode);
                    ps.setString(7, desncode);
                    ps.setString(8, gradecode);
                    ps.setString(9, salary);
                    ps.setString(10, pfindicator);
                    ps.setString(11, pfnumber);
                    ps.setString(12, casualleaves);
                    ps.setString(13, earnedleaves);
                    ps.setString(14, sickleaves);
                    ps.executeUpdate();

                    out.println("<p>Employee added successfully!</p>");
                }
            %>

            <div class="btn">
                <input type="submit" value="Save" onclick="empsave()">
                <input type="reset" value="Reset">
               <%-- <input type="submit" value="DELETE" onclick="delete1()">  --%>
		<button type="button" onclick="history.back()">BACK</button>


            </div>
        </form>
    </div>
</body>
</html>
