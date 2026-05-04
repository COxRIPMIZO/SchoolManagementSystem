<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title></title>
    </head>
    <body>
        <h1>Hello World</h1>
        <script async src="https://cse.google.com/cse.js?cx=422f43ad114fd5260"></script>
<div class="gcse-search"></div>

<form action="Other_Standard_Home_Page.jsp" method="post">
<input type="text" name="url">
<input type="submit" value="submit">
</form>
<%

String url = request.getParameter("url");

String new_url = url.replace("https://youtu.be/" , "");                                  

out.print(new_url);

if(url != null){

%>

<iframe width="200" height="200" src="https://www.youtube.com/embed/<%=new_url%>"></iframe>

<%

    }
%>

    </body>
</html>
