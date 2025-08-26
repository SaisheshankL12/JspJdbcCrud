<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Student</title>
</head>
<body>
<%
    int ide = Integer.parseInt(request.getParameter("stu_id"));
    String name = request.getParameter("stu_name");
    String address = request.getParameter("stu_adrs");

    String query = "INSERT INTO student(ide, StudentName, address) VALUES (?, ?, ?)";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/fsj", "root", "Bunny@0205");
             PreparedStatement pst = con.prepareStatement(query)) {

            pst.setInt(1, ide);
            pst.setString(2, name);
            pst.setString(3, address);

           pst.execute();
        }
    } catch (Exception ex) {
        out.println("Error: " + ex.getMessage() + "</p>");
    }
    response.sendRedirect("index.jsp");
%>
</body>
</html>
