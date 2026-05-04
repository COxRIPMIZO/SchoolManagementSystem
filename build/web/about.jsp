<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0"> 

        <link rel="icon" href="Images/users.svg">
        <title>About Us</title>
    </head>
    <body>
        <%@include file="index_header.jsp"%>
        <h1 class="fonts" align="center">About Us</h1>

        <div class="container">
            <div class="row align-items-center">
                <div class="col" align="center">
                        <p style="color:black">Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.
                        </p>
                        <button class="btns">More...</button>
                </div>
                <div  align="center" class="col">
                    <figure>
                        <img src="Images/about_us.jpg" width="500" height="300" alt="About Us"/> 
                    </figure>
                </div>
            </div>
        </div>

        <%@include file="footer.jsp"%>
    </body>
</html>
