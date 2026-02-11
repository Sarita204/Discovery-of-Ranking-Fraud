
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%
String userActivate=request.getParameter("userAct");

System.out.println(" user name"+ userActivate);
Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile","root","root");
            Statement st = con.createStatement();

int i = st.executeUpdate("update pregister set status='Active' where user='"+userActivate+"'");
            if (i != 0) {

               response.sendRedirect("adminpage1.jsp?message=User Activated");

                
            } else {
               response.sendRedirect("provactivate.jsp?message=Not Activated");
            }                                             
                    
            con.close();
                       
                    
                    %>