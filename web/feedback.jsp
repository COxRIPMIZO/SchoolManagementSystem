<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>FeedBack</title>
        <link rel="icon" href="Images/feedback.svg">
    </head>
    <body>

        <%@include file="header.jsp"%>
        <%

            //getting session  of user
            HttpSession hs = request.getSession(false);

            //getting session attributes
            String email = (String) hs.getAttribute("email");
            String pass = (String) hs.getAttribute("password");

            //checking whether session is empaty or not
            if (hs != null) {

                //cheking wether cratidetial of session is emapty or not 
                if (email == null && pass == null) {

        %>
        
        
        <h3>Please Login First.</h3>

        <%        } else {

        %>
        <div class="body">

            <form action="feedback_form" method="post" class="index_from">
                <span class="fonts"><%=email%></span>
                <br>
                <br>
                <label for="feedback_textarea" class="fonts">Feedback:</label>
                <br>
                <textarea id="feedback_textarea" name="user_feedback" style="width: 300px; height: 100px"></textarea>
                <br>
                <br>
                <input type="submit"  class="btns" value="Report">
                <input type="reset" class="btns" value="Reset">
            </form>
            <%

                String msg = request.getParameter("msg");

                if ("report".equals(msg)) {

            %>

            <span class="fonts hide_span"><%=email%> Your Report Successfully Send.</span>

            <%

            } else {

            %>

            <span class="fonts hide_span"><%=email%> Your Report Not Send Due to Some Reasons.</span>
        </div>
        <%

                  }

                }

            }
        %>

        <%@include file="footer.jsp" %>        
    </body>
</html>
