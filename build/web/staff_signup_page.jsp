<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="icon" href="Images/join.svg">
        <title>Staff Sign In</title>
    </head>
    <body>

        <%@include file="index_header.jsp"%>

        <h2 align="center" class="fonts">Welcome To School.😊 </h2>
        <%
            HttpSession hs = request.getSession(false);
            String email = (String) hs.getAttribute("email");
            String password = (String) hs.getAttribute("password");
            
            if (hs != null) {
                
                if ("staffsignup@school.com".equals(email) && "school@12345".equals(password)) {
                    

        %>

        <form action="staff_signup" method="post">

            <label for="name" class="fonts">Enter Your Full Name:</label>
            <br><!-- comment -->
            <input type="text" id="staff_name" name="staff_name" placeholder="Enter Your Name" required=""><!-- comment -->
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="email" class="fonts">Enter Your Email:</label><!-- comment -->
            <br><!-- comment -->
            <input type="email" id="staff_email" name="staff_email" placeholder="Enter Your Email" required="">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="password" class="fonts">Enter Your Password:</label><!-- comment -->
            <br><!-- comment -->
            <input type="password" id="staff_password" name="staff_password" placeholder="Enter Your Password" required="">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="mobile" class="fonts">Enter Your Mobile No.:</label><!-- comment -->
            <br><!-- comment -->
            <input type="phone" id="staff_mobile" name="staff_mobile" placeholder="Enter Your Number" required="">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="date" class="fonts">Enter Date:</label><!-- comment -->
            <br><!-- comment -->
            <input type="date" id="staff_date" name="staff_date" required="">
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="gender" class="fonts">Select Gender:</label><!-- comment -->
            <br><!-- comment -->
            <input type="radio" id="staff_gender_male" name="staff_gender" value="Male">Male
            <input type="radio" id="staff_gender_female" name="staff_gender" value="Female">Female
            <input type="radio" id="staff_gender_others" name="staff_gender" value="Others">Others
            <br><!-- comment -->
            <br><!-- comment -->
            <label for="class" class="fonts">Select Standard Of Teaching:</label>
            <br>
            <select id="staff_std" name="staff_std" required="">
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
            <label for="class" class="fonts">Select Your Teaching Subject:</label>
            <br>
            <select id="staff_subject" name="staff_subject" required="">
                <optgroup label="School Subject"> 
                    <option value="Hindi">Hindi</option>
                    <option value="English">English</option>
                    <option value="Marathi">Marathi</option>
                    <option value="Science">Science</option>
                    <option value="Mathematics">Mathematics</option>
                    <option value="History">History</option>
                    <option value="Geography">Geography</option>
                    <option value="Others">Others...</option>
                </optgroup>
                <optgroup label="College Subject">
                    <option value="Hindi">Hindi</option>
                    <option value="English">English</option>
                    <option value="Physics">Physics</option>
                    <option value="Chemistry">Chemistry</option>
                    <option value="Mathematics">Mathematics</option>
                    <option value="Others">Others...</option>
                </optgroup>
            </select>
            <br><!-- comment -->
            <br><!-- comment -->
            <input type="submit" value="Signup" class="btns">
            <button class="btns"><a href="staff_login.jsp">Login</a></button>
            
        </form>

        <%            
            String msg = request.getParameter("msg");
            
            if ("error".equals(msg)) {
        %>
        <h3>Please SignUp!</h3>

        <%                
                    }
                } else {
                    response.sendRedirect("index.jsp");
                }
                
            } else {
                
                response.sendRedirect("index.jsp");
            }
        %>

        <%@include file="footer.jsp"%>

    </body>
</html>
