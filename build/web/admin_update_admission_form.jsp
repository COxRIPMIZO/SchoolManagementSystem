<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="db_connection.db_connection" %>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viweport" content="width=device-width, initial-scale=1.0">

        <title>Admission Info Update</title>
    </head>
    <body>
        <%@include file="admin_header.jsp" %>
        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            //checking session whether it is emapty or not
            if (hs != null) {

                if (email == null && pass == null) {

                    response.sendRedirect("index.jsp");
                }

            } 

            //initializing variables of databse
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
//-----------------------------------------------
            String id = request.getParameter("id");
            String q = " SELECT id, name , email , password, phone , address , date , gender , std , time FROM admission_form where id = ?";
            //making connection of database
            db_connection db = new db_connection();
            con = db.getCon();

            try {
                //creating statement for feching data
                ps = con.prepareStatement(q);

                //giving input value for specific user data
                ps.setString(1, id);

                //making ResultSet
                rs = ps.executeQuery();

                //feching data from resultset
                while (rs.next()) {

        %>
        <form action="admin_update_admission_form" method="post">

            <input type="hidden" name="id" value="<%=rs.getString("id")%>">
            <label for="name" class="fonts">User Name:</label>
            <br><!-- comment -->
            <input type="text" name="name" value="<%=rs.getString("name")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="email" class="fonts">User Email:</label>
            <br><!-- comment -->
            <input type="email" name="email" value="<%=rs.getString("email")%>" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="email" class="fonts">User Password:</label>
            <br><!-- comment -->
            <input type="password" name="password" value="<%=rs.getString("password")%>" >
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="phone" class="fonts">User Mobile</label>
            <br>
            <input type="phone" name="mobile" value="<%=rs.getString("phone")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="address" class="fonts">Address:</label>
            <br>
            <input type="textarea" name="address" value="<%=rs.getString("address")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="date" class="fonts">Date:</label>
            <br>
            <input type="text" name="date" value="<%=rs.getString("date")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="gender" class="fonts">Gender:</label>
            <br>
            <input type="radio" name="gender" value="<%=rs.getString("gender")%>" checked="">No Change
            <input type="radio" name="gender" value="Male" >Male
            <input type="radio" name="gender" value="Female" >Female
            <input type="radio" name="gender" value="Others" >Others
            <br>
            <br>
            <label for="standard" class="fonts">User Standard:</label>
            <br>
            <select name="std">
                <option value="<%=rs.getString("std")%>"><%=rs.getString("std")%></option>
            </select>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="time" class="fonts">User Time:</label>
            <br>
            <input type="text" name="time" value="<%=rs.getString("time")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit" value="Insert INFO" name="edit_btn">
            <input type="submit" value="Delete INFO" name="edit_btn">
        </form>


        <%
                }

            } catch (Exception ex) {

                ex.printStackTrace();
                out.print(ex + " Error ");
            } finally {

                try {
                    con.close();

                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
        %>

        <%@include file="footer.jsp"%>        
    </body>
</html>
