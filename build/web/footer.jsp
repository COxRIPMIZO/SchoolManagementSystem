<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width= device-width , initial-scale=1.0">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <link href="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
        <script src="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>
        <script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>

        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css"
              integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous">
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.2.0/css/all.css"
              integrity="sha384-hWVjflwFxL6sNzntih27bfxkr27PmbbK/iSvJ+a4+0owXq79v+lsFkW54bOGbiDQ" crossorigin="anonymous">

        <link rel="stylesheet" href="css/footer.css">

    </head>
    <body>

        <hr style="width:1000px; margin-left: auto; margin-right:auto;"></hr>

        <footer class="footer">

            <div class="container">

                <div class="row align-items-center">
                    <div class="col">
                        <ul class="foote_bottom_ul_amrc" style="font-family: none;-webkit-text-stroke: thin;">
                            <li><a href="index.jsp">Home</a></li>
                            <li><a href="about.jsp">About</a></li>
                            <li><a href="contact.jsp">Contact</a></li>
                        </ul>
                    </div>
                    <div class="col">

                        <form action="student_login_servlet" method="post">
                            <label for="email" class="fonts">Enter Your Email:</label><!-- comment -->
                            <br><!-- comment -->
                            <input type="email" class="inputs" id="student_login_email" required="" placeholder="Enter Your Email" name="student_login_email">
                            <br><!-- comment -->
                            <label for="password" class="fonts">Enter Your Password:</label><!-- comment -->
                            <br><!-- comment -->
                            <input type="password" class="inputs" id="student_login_password" required="" placeholder="Enter Your Password" name="student_login_password">
                            <br><!-- comment -->
                            <label for="class" class="fonts">Select Standard:</label>
                            <select id="student_std" class="inputs" name="student_login_std">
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
                            <br>
                            <input type="submit" class="btns" value="Log In">
                            <button class="btns"><a href="Login_For_Other_Standard.jsp">Other Std</a></button>
                        </form>
                    </div>
                </div>
                <br>
                <p class="text-center" align="center">Copyright COxRIPMIZO @2022 | Designed by COxRIPMIZO.</p>
                <br>

                <div class="container">

                    <div class="row align-items-center">
                        <div class="col">
                            <a href="#"><i class="fab fa-facebook" style="color: skyblue"></i>&nbsp;&nbsp;COxRIPMIZO</a>
                        </div>
                        <div class="col">
                            <a href="#"><i class="fab fa-twitter" style="color: skyblue"></i>&nbsp;&nbsp;COxRIPMIZO</a>
                        </div>
                        <div class="col">
                            <a href="#"><i class="fab fa-linkedin" style="color: skyblue"></i>&nbsp;&nbsp;COxRIPMIZO</a>
                        </div>
                        <div class="col">
                            <a href="#"><i class="fab fa-instagram" style="color: skyblue"></i>&nbsp;&nbsp;COxRIPMIZO</a>
                        </div>
                    </div>

                </div>

        </footer>

    </body>
</html>
