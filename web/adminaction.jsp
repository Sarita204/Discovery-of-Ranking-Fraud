<%
String username = request.getParameter("username");
String password = request.getParameter("password");    
 if(((username).equalsIgnoreCase("admin"))&&((password).equalsIgnoreCase("admin"))){
     response.sendRedirect("adminpage1.jsp?msg=admin logged");
 }
else{
 out.println("Error Found..!!");
 }
%>