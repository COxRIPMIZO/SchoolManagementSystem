<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Thank You For Admission</title>
    </head>
    <body>
        <%

            HttpSession hs = request.getSession(false);
            String name = (String) hs.getAttribute("name");
            String email = (String) hs.getAttribute("email");

            if (hs == null) {

                response.sendRedirect("admission.jsp");
            } 
        %>
        
        <h2>Hello <%=name%> Thank You For Taking Admission </h2>
        <p>We Contact You. If you are select in this process.</p>
        <p>We send message to respected <%=email%> Address.</p>
        <span>Thank You 😊😊.</span>
    </body>
</html>
