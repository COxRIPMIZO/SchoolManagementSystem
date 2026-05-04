<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="icon" href="Images/join.svg">
        <title>Staff-Login</title>
    </head>
    <body>

        <%@include file="index_header.jsp"%>
        <div class="body"> 
            <h2 align="center" class="fonts" style="color: white">Welcome To School.😊 </h2>
            <form action="staff_login_servlet" class="index_from" method="post">

                <label for="email" class="fonts">Enter Your Email:</label><!-- comment -->
                <br><!-- comment -->
                <input type="email" id="staff_login_email" placeholder="Enter Your Email" required="" name="staff_login_email">
                <br><!-- comment -->
                <br><!-- comment -->
                <label for="password" class="fonts">Enter Your Password:</label><!-- comment -->
                <br><!-- comment -->
                <input type="password" id="staff_login_password" placeholder="Enter Your Password" required="" name="staff_login_password">
                <br><!-- comment -->
                <br><!-- comment -->
                <label for="class" class="fonts">Select Standard:</label>
                <select id="student_std" name="staff_login_std" required="">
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
                <br>
                <input type="submit" value="Log In" class="btns">
                <button class="btns"><a href="staff_signup_page.jsp">Sign Up</a></button>
            </form>
        </div>

        <%@include file="footer.jsp"%>
    </body>
</html>
