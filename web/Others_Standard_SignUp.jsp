<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/library.svg">
        <title>SignUp For Other Standards</title>
    </head>
    <body>
        <%

            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");

        %>
        <%@include  file="index_header.jsp"%>

        <h3 align="center" class="fonts">SignUp From Here.</h3>
        <h3 align="center" class="fonts" id="msg"><%=email%> Please SignUp First.</h3>

        <form action="SignUp_For_Other_Standard" method="post">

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
                <optgroup label="Standards"> 
                    <option value="Std 1">Std 1</option>
                    <option value="Std 2">Std 2</option>
                    <option value="Std 3">Std 3</option>
                    <option value="Std 4">Std 4</option>
                    <option value="Std 5">Std 5</option>
                    <option value="Std 6">Std 6</option>
                    <option value="Std 7">Std 7</option>
                </optgroup>
            </select>
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit" value="Signup" class="btns">
            <button class="btns"><a href="Login_For_Other_Standard.jsp">Login</a></button>

        </form>

        <%
            String msg = request.getParameter("msg");
            if ("Error".equals(msg)) {

        %>

        <h2 align="center">This email is already taken.</h2>
        <% }%>


        <%@include file="footer.jsp"%>  

        <script>

            $(function () {
                setTimeout(function () {
                    $("#msg").fadeOut(1500);
                }, 5000);
            });
        </script>
    </body>
</html>
