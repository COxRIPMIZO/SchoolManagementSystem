<%@page import="db_connection.db_connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%

    HttpSession staff_session_profile = request.getSession(false);
    String login_email = (String) staff_session_profile.getAttribute("email");
    String profile_email = (String) staff_session_profile.getAttribute("profile_email");
    String name = (String) staff_session_profile.getAttribute("profile_name");
    String id = (String) staff_session_profile.getAttribute("profile_id");
    String std = (String) staff_session_profile.getAttribute("profile_std");

    if (staff_session_profile != null) {
        if (login_email == null) {
            response.sendRedirect("index.jsp");
        } else if (login_email.equals(profile_email)) {

%>
<!DOCTYPE html>
<html>
    <head>

        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
         <link rel="icon" href="Images/Profile.svg">
        <title><%=name.toUpperCase()%> Profile</title>

    </head>
    <body>


        <%

            switch (std) {

                case "Std 8":
        %>

        <%@include file="staff_header_for_std_8.jsp"%>

        <%
                break;
            case "Std 9":
        %>
        
        <%@include file="staff_header_for_std_9.jsp"%>

        <%
                break;
            case "Std 10":

        %>

        <%@include file="staff_header_for_std_10.jsp"%>
        
        <%               
            break;
            case "Std 11":

        %>

        <%@include file="staff_header_for_std_11.jsp"%>

        <%               
            break;
            case "Std 12":

        %>

        <%@include file="staff_header_for_std_12.jsp"%>

        <%                  
            break;
            }

        %>

        <h3 class="fonts" align="center">Welcome <%=name%></h3>
        <%

            //database variables
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            //query
            String q = "SELECT * FROM staff where id=? and email=?";

            //Connection 
            db_connection db = new db_connection();
            con = db.getCon();

            try {

                ps = con.prepareStatement(q);

                //giveing input of user
                ps.setString(1, id);
                ps.setString(2, profile_email);

                //resultset
                rs = ps.executeQuery();

                //feching
                while (rs.next()) {

        %>
        <form action="Staff_Profile_Update" method="post">
            <input type="hidden" value="<%=rs.getString("id")%>" name="id">
            <label for="name" class="fonts">Name:</label>
            <br><!-- comment -->
            <input type="text" value="<%=rs.getString("name")%>" name="name" placeholder="<%=rs.getString("name")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="email" class="fonts">Email:</label>
            <br><!-- comment -->
            <input type="email" readonly="" value="<%=rs.getString("email")%>" name="email" placeholder="<%=rs.getString("email")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="password" class="fonts">Password:</label>
            <br><!-- comment -->
            <input type="password" value="<%=rs.getString("password")%>" name="password" placeholder="Enter Your Password">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="mobile" class="fonts">Mobile:</label>
            <br>    
            <input type="phone" value="<%=rs.getString("mobile")%>" name="mobile" placeholder="<%=rs.getString("mobile")%>"><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="gender" class="fonts">Gender:</label>
            <br><!-- comment -->
            <input type="radio" value="<%=rs.getString("gender")%>" name="gender" checked="">No Change
            <input type="radio" value="Male" name="gender">Male
            <input type="radio" value="Female" name="gender">Female
            <input type="radio" value="Male" name="gender">Others
            <br><!-- comment -->
            <br>
            <label for="std" class="fonts">Standard:</label>
            <select name="std">
                <option value="<%=rs.getString("standard")%>"><%=rs.getString("standard")%></option>
            </select>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="subject" class="fonts">Subject</label>
            <br>
            <select name="subject">
                <option value="<%=rs.getString("subject")%>"><%=rs.getString("subject")%></option>
            </select>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="address" class="fonts">Address:</label>
            <br><!-- comment -->
            <textarea name="address" placeholder="<%=rs.getString("adderess")%>" style="width: 300px; height: 100px"><%=rs.getString("adderess")%></textarea>
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit" value="Update" class="btns">
        </form>

        <%

                }

            } catch (Exception ex) {

                out.print(ex);
            } finally {

                try {
                    con.close();
                    rs.close();
                    ps.close();

                } catch (Exception ex) {
                    out.print(ex);
                }
            }
        %>

        <%@include file="footer.jsp"%>
    </body>
</html>

<%
        }
    } else {

        response.sendRedirect("index.jsp");
    }

%>

