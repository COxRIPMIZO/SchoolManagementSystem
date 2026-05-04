<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/online-form.svg">
        <title>Student SignUp</title>
    </head>
    <body>

        <%@include file="index_header.jsp"%>
      
        <form action="Servlet" method="post">

            <label for="name" class="fonts">Enter Your Full Name:</label>
            <br><!-- comment -->
            <input type="text" id="student_name" name="student_name" required="" placeholder="Enter Your Name"><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="email" class="fonts">Enter Your Email:</label><!-- comment -->
            <br><!-- comment -->
            <input type="email" id="student_email" name="student_email" required="" placeholder="Enter Your Email">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="password" class="fonts">Enter Your Password:</label><!-- comment -->
            <br><!-- comment -->
            <input type="password" id="student_password" name="student_password" required="" placeholder="Enter Your Password">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="mobile" class="fonts">Enter Your Mobile No.:</label><!-- comment -->
            <br><!-- comment -->
            <input type="phone" id="student_mobile" name="student_mobile" required="" placeholder="Enter Your Number">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="date" class="fonts">Enter Date:</label><!-- comment -->
            <br><!-- comment -->
            <input type="date" id="student_date" name="student_date" required="" placeholder="Enter Date">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="gender" class="fonts">Select Gender:</label><!-- comment -->
            <br><!-- comment -->
            <input type="radio" id="student_gender_male" name="student_gender" required="" value="Male">Male
            <input type="radio" id="student_gender_female" name="student_gender" required="" value="Female">Female
            <input type="radio" id="student_gender_others" name="student_gender" required="" value="Others">Others
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="class" class="fonts">Select Standard</label>
             <select id="student_std" name="student_std" required="">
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
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit" value="Signup" class="btns">

        </form>

        <%
            String msg = request.getParameter("msg");
            if ("Error".equals(msg)) {

        %>

        <h2 align="center">This email is already taken.</h2>
        <% }%>

        <%@include file="footer.jsp"%>
    </body>
</html>
