<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*"  errorPage="Error.jsp"%>
<%@ page import="java.sql.*,databaseconnection.*"%>

<html>
<head><title>Registration Insert Page</title>
</head>
<body>
<%

 try
 {
    

          //int n=(Integer)(session.getAttribute( "id" ));
          String id = request.getParameter("id");
           String user = request.getParameter("user");
            String pass = request.getParameter("pass");
            String gender = request.getParameter("gender");
            String dob = request.getParameter("date");
            String mail = request.getParameter("mail");
            String location = request.getParameter("location");
            String contactno = request.getParameter("contactno"); 
            
            
            session.setAttribute("user", user);
            //session.setAttribute("mail", mail);
            Connection con=databasecon.getconnection();
        Statement st=con.createStatement();
        
            int i = st.executeUpdate("insert into regpage1 (id,user,pass,gender,dob,mail,location,contactno)values('"+id+"','"+user+"','"+pass+"','"+gender+"','"+dob+"','"+mail+"','"+location+"','"+contactno+"')");
            if(i!=0){
                
                response.sendRedirect("userlogin.jsp?message=Success");
                               }
                       else{
               
                response.sendRedirect("userlogin.jsp?message=error");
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