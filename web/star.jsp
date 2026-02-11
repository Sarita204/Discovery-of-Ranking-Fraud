<%-- 
    Document   : star
    Created on : 17 Nov, 2015, 3:36:34 PM
    Author     : senthilkumar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <%
   String message=request.getParameter("message");
                                                       if(message.equalsIgnoreCase("2"))
                                                       {
                                                           %>
                                                           
                                                           <img src="star.png"> <img src="star.png">
                                                           <%
                                                            // out.println("<script>alert('KEY SEND TO USER..!')</script>");
                                                              // out.println("<font color='red'><blink>Your username and password is incorrect !</blink></font>");
                                                       }
   else
        if(message.equalsIgnoreCase("4"))
       {
                %>
                                                           
                                                           <img src="star.png"> <img src="star.png"> <img src="star.png"> <img src="star.png">
                                                           <%
            }        
   %>
    </body>
</html>
