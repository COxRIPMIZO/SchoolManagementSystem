<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="db_connection.db_connection"%> 
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Other Standard Update</title>
    </head>
    <body>
        <%@include file="admin_header.jsp"%>
        <h2 class="fonts" align="center">Other Standard Update</h2>

        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String password = (String) hs.getAttribute("password");

            if (hs != null) {

                if (email == null && password == null) {

                    response.sendRedirect("index.jsp");
                }
            } else {

                response.sendRedirect("index.jsp");
            }

            //taking user input from previous JSP
            String id = request.getParameter("id");

            //db query
            String q = "SELECT * FROM other_standard where id = ?";

            //db variables
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            //db connection 
            db_connection db = new db_connection();
            con = db.getCon();

            //feching data
            try {

                ps = con.prepareStatement(q);

                //giving user value i.e id
                ps.setString(1, id);

                //excuting query
                rs = ps.executeQuery();

                //feching data using next method
                while (rs.next()) {

        %>

        <form action="admin_update_other_standard" method="post">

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
                    <option value="Std 1">Std 1</option>
                    <option value="Std 2">Std 2</option>
                    <option value="Std 3">Std 3</option>
                    <option value="Std 4">Std 4</option>
                    <option value="Std 5">Std 5</option>
                    <option value="Std 6">Std 6</option>
                    <option value="Std 7">Std 7</option>
                    <option value="Std 8">Std 8</option>
                    <option value="Std 9">Std 9</option>
                    <option value="Std 10">Std 10</option>
                </optgroup>
                <optgroup label="College">
                    <option value="Std 11">Std 11</option>
                    <option value="Std 12">Std 12</option>
                </optgroup>
            </select>
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="address" class="fonts">Address:</label>
            <br><!-- comment -->
            <textarea name="student_address" placeholder="<%=rs.getString("address")%>" style="width: 300px; height: 100px"><%=rs.getString("address")%></textarea>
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

            } catch (Exception ex) {

                out.print(ex + "Something Went Wrong...");
            }

        %>

        <%@include file="footer.jsp"%>

    </body>
</html>
