<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Info</title>
</head>
<body>
    <h1>Student Info</h1>
    <a href="index.html">Add Data</a><br/><br/>

    <table border="1" width="100%" cellpadding="8">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Address</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/fsj", "root", "Bunny@0205");
                     Statement st = con.createStatement();
                     ResultSet rs = st.executeQuery("SELECT * FROM student")) {

                    while (rs.next()) {
        %>
                        <tr>
                            <td><%= rs.getInt("ide") %></td>
                            <td><%= rs.getString("StudentName") %></td>
                            <td><%= rs.getString("address") %></td>
                        </tr>
        <%
                    }
                }
            } catch (Exception ex) {
                out.println("<p style='color:red;'>Error: " + ex.getMessage() + "</p>");
            }
        %>
    </table>
</body>
</html>
