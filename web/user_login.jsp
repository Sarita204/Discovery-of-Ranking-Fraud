<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%

String username = request.getParameter("username");
String password = request.getParameter("password");
session.setAttribute("loguser", username);
       
       System.out.println(username);
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile", "root", "root");
            Statement st = con.createStatement();
            String Q = "select * from regpage1 where user= '"+username+"'   ";                    
                    ResultSet rs = st.executeQuery(Q);                      
                    if(rs.next())
                    {                        
         
                        if((rs.getString("user").equals(username))&&(rs.getString("pass").equals(password))){
                        String uid=rs.getString("id");  
                        session.setAttribute("me", username);
                        session.setAttribute( "myid", uid);
                               System.out.println("uid: "+uid);
                        response.sendRedirect("search.jsp?message=Success");            
                        
                    }
                    else
                    {
                      response.sendRedirect("userlogin.jsp?message=error");
                    }
            
                    }
                    else
                    {
                        response.sendRedirect("userlogin.jsp?message=error");
                        }
           
       %>