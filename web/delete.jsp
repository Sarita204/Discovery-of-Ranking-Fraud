
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%
String userdelete =request.getParameter("userAct");
System.out.println(userdelete );
System.out.println(" user name"+ userdelete);
Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile","root","root");
            Statement st = con.createStatement();

              
              int i = st.executeUpdate("Delete from upload where appid='"+userdelete+"'");
             
            if (i != 0) {
               response.sendRedirect("adminpage1.jsp");

                
            } else {
               response.sendRedirect("adminpage1.jsp");
            }                                             
                    
            con.close();
                       
                    
                    %>
                    
                    
                  