<%@page import="com.oreilly.servlet.*,java.sql.*,databaseconnection.*,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*"%>
<%@ page import="java.sql.*,databaseconnection.*"%>
<%


String apps =(String)session.getAttribute("rateapp");


System.out.println(apps);
String a= request.getParameter("rating");
System.out.println (a);
session.setAttribute("myrateapp", apps);

 try
{           
 Connection con3= databasecon.getconnection();
                         Statement st2= con3.createStatement();
            	         String sss="Update upload set ratings=ratings+'"+a+"' where appname='"+apps+"'" ;
                         int rs2=st2.executeUpdate(sss);
                           response.sendRedirect("rate2.jsp");
                                               }
catch(Exception e)
	{
	System.out.println(e);
	}
%>
