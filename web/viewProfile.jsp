<%@ page import="java.sql.*" %>
<html>
<head>
    <title>All Profiles</title>
</head>
<body>
    <h2>All Student Profiles</h2>
    <table border="1">
        <tr>
            <th>Student ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Programme</th>
            <th>Hobby</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_profiles","root","");
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM profiles");
                while(rs.next()){
        %>
        <tr>
            <td><%= rs.getString("student_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("programme") %></td>
            <td><%= rs.getString("hobby") %></td>
        </tr>
        <%      
                }
                rs.close();
                stmt.close();
                conn.close();
            } catch(Exception e){ out.println("Error: " + e.getMessage()); }
        %>
    </table>
    <br>
    <a href="index.html">Back to Form</a>
</body>
</html>
