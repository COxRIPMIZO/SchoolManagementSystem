<%@page import="java.util.logging.Logger"%>
<%@page import="javax.servlet.ServletException" %>
<%@page import="java.sql.*" %>
<%@page import="db_connection.db_connection" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/sync.svg"/>
        <title>User Info Update-STD 12</title>
    </head>
    <body>
        <%@include file="admin_header.jsp" %>
        <h1 align="center" class="fonts">Hello Admin u can edit info of User of STD 12 from here.</h1>

        <%
            
            HttpSession hs = request.getSession();
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");
            
            if (hs != null) {
                
                if (email == null && pass == null) {
                    
                    response.sendRedirect("index.jsp?msg=Exception");
                    
                } 
                
            }
            
            String id = request.getParameter("id");
            String q = "Select * from std_12 where id = '" + id + "'";
            
            db_connection db = new db_connection();
            Connection con = db.getCon();
            Statement stmt = con.createStatement();
            
            try {
                
                ResultSet rs = stmt.executeQuery(q);
                while (rs.next()) {

        %>

        <form action="admin_update_std_12" method="post">

            <input type="hidden" id="student_id" name="student_id" value="<%=rs.getString("id")%>"><!-- comment -->
            <label for="name">Student Name:</label>
            <br><!-- comment -->
            <input type="text" id="student_name" name="student_name" value="<%=rs.getString("name")%>"><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="email">Student Email:</label><!-- comment -->
            <br><!-- comment -->
            <input type="email" id="student_email" name="student_email" value="<%=rs.getString("email")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="mobile">Student Mobile No.:</label><!-- comment -->
            <br><!-- comment -->
            <input type="phone" id="student_mobile" name="student_mobile" value="<%=rs.getString("mobile")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="date">Date:</label><!-- comment -->
            <br><!-- comment -->
            <input type="text" id="student_date" name="student_date" value="<%=rs.getString("date")%>">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="gender">Select Gender:</label><!-- comment -->
            <br><!-- comment -->
            <input type="radio" id="student_gender_male" name="student_gender" value="<%=rs.getString("gender")%>" checked="">No Change
            <input type="radio" id="student_gender_male" name="student_gender" value="Male">Male
            <input type="radio" id="student_gender_female" name="student_gender" value="Female">Female
            <input type="radio" id="student_gender_others" name="student_gender" value="Others">Others
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="class">Select Standard</label>
            <select id="student_std" name="student_std">
                <option value="<%=rs.getString("standard")%>">No Change</option>
                <optgroup label="School"> 
                    <option value="Std 8">Std 8</option>
                    <option value="Std 9">Std 9</option>
                    <option value="Std 10">Std 10</option>
                </optgroup>
                <optgroup label="College">
                    <option value="Std 11">Std 11</option>
                    <option value="Std 12">Std 12</option>
                </optgroup>
            </select>
            <br><!-- 9695835187 --> 
            <br><!-- comment -->
            <label for="address">Student Address:</label>
            <br><!-- comment -->
            <input type="text" id="student_address" name="student_address" value="<%=rs.getString("adderess")%>"><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="time">Time:</label>
            <br><!-- comment -->
            <input type="text" id="time" name="time" value="<%=rs.getString("time")%>"><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit" name="student_btn" value="Update INFO">
            <input type="submit" name="student_btn" value="Delete INFO">  


        </form>

        <%                
                }
                out.print(id);


            } catch (Exception ex) {
                
                out.print(ex);
                
            }
            

        %>

<%@include file="footer.jsp" %>
    </body>
</html>
