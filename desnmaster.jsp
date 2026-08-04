<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Department and Designation Master</title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
    <style>
        body {
            background-color: #f4f7fa;
            font-family: Arial, sans-serif;
            color: #333;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background-color: #fff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-align: center;
            max-width: 400px;
            width: 100%;
        }
        h1 {
            font-size: 1.8em;
            color: #444;
            margin-bottom: 20px;
        }
        p {
            font-size: 1em;
            color: #555;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            color: white;
            background-color: #4CAF50;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            margin-top: 20px;
        }
        .btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Department and Designation Master</h1>
        <p>
            <% 
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/payroll", "root", "root");
                
                PreparedStatement pst = con.prepareStatement("INSERT INTO desnmaster (deptcode, desncode, desndesc) VALUES (?, ?, ?)");
                pst.setString(1, request.getParameter("deptcode"));
                pst.setString(2, request.getParameter("desncode"));
                pst.setString(3, request.getParameter("desndesc"));
                
                int result = pst.executeUpdate();
                if(result > 0) {
                    out.println("Data inserted successfully!");
                } else {
                    out.println("Data insertion failed.");
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
            %>
        </p>
        <a href="./registration.jsp" class="btn">Back</a>
    </div>
</body>
</html>
