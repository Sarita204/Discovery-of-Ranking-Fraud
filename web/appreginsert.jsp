
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*"  errorPage="Error.jsp"%>
<%@ page import="java.sql.*,databaseconnection.*"%>

<html>
<head><title>Registration Insert Page</title>
</head>
<body>
<%
      try
      {
               int a1=(Integer)(session.getAttribute( "appid" ));
      
            String user = request.getParameter("user");
            String pass = request.getParameter("pass");
            String gender = request.getParameter("gender");
            String dob = request.getParameter("date");
            String mail = request.getParameter("mail");
            String location = request.getParameter("location");
            String contactno = request.getParameter("contactno");   
            String status = request.getParameter("status");
            
            Connection con=databasecon.getconnection();
        Statement st=con.createStatement();
           
            int i = st.executeUpdate("insert into pregister (id,user,pass,gender,dob,mail,location,contactno,status)values('"+a1+"','"+user+"','"+pass+"','"+gender+"','"+dob+"','"+mail+"','"+location+"','"+contactno+"','Inactive')");           
            if(i!=0){
                //out.println("<script>alert('Register sucess!!')</script>");
                response.sendRedirect("applogin.jsp?msg=register sucess");
                               }
                       else{
               // out.println("<script>alert('Register sucess!!')</script>");
                response.sendRedirect("applogin.jsp?msgr=register fails");
                       }
con.close();
        st.close();
        }
        catch(Exception e)
                {
        out.println(e);
               }


%>
</body>
</html>