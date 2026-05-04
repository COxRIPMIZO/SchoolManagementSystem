<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet" %>
<%@page import="db_connection.db_connection" %> 

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin INFO Update-Staff</title>
    </head>
    <body>
        <%@include file="admin_header.jsp" %>
        <h2 align="center" class="fonts">Hello Admin U can Update User INFO From Here.</h2>

        <%

            HttpSession hs = request.getSession();
            String email = (String) hs.getAttribute("email");
            String password = (String) hs.getAttribute("password");

            if (hs != null) {

                if (email == null && password == null) {

                    response.sendRedirect("index.jsp?msg=exception");

                } 

            }

            String id = request.getParameter("id");

            db_connection db = new db_connection();
            Connection con = db.getCon();
            Statement stmt = con.createStatement();

            ResultSet rs = stmt.executeQuery("Select * from staff where id = '" + id + "'");

            while (rs.next()) {

        %>

        <form action="admin_update_staff" method="post">

           
            <input type="hidden" name="id" value="<%=rs.getString("id")%>">
            <label for="name">User Name</label>
            <br><!-- comment -->
            <input type="text" name="name" value="<%=rs.getString("name")%>" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="email">User Email</label>
            <br><!-- comment -->
            <input type="email" name="email" value="<%=rs.getString("email")%>" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="phone">User Mobile</label>
            <br>
            <input type="phone" name="mobile" value="<%=rs.getString("mobile")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="date">Date </label>
            <br>
            <input type="text" name="date" value="<%=rs.getString("date")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="gender">User Gender</label>
            <br>
            <input type="text" name="gender" value="<%=rs.getString("gender")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="standard">User Standard</label>
            <br>
            <input type="text" name="standard" value="<%=rs.getString("standard")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="subject">User Subject</label>
            <br>
            <input type="text" name="subject" value="<%=rs.getString("subject")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="adderess">User Address</label>
            <br>
            <input type="text" name="adderess" value="<%=rs.getString("adderess")%>" > 
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="time">User Time</label>
            <br>
            <input type="text" name="time" value="<%=rs.getString("time")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit" value="Update INFO" name="edit_btn">
            <input type="submit" value="Delet INFO" name="edit_btn">
        </form>


        <%
            }
        %>
        <%
        response.setHeader("Cache-Control", "no-cache");
        response.setHeader("Cache-Control", "no-store");
        response.setDateHeader("Expire", 0);
        response.setHeader("pragma", "no-cache");

        %>
<%@include file="footer.jsp" %>
    </body>
</html>
