
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%

String user = request.getParameter("user");
            String pass = request.getParameter("pass");
            String gender = request.getParameter("gender");
            String dob = request.getParameter("date");
            String mail = request.getParameter("mail");
            String location = request.getParameter("location");
            String contactno = request.getParameter("contact");   
            String status = request.getParameter("status");
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile", "root", "root");
            Statement st = con.createStatement();
            //int i = st.executeUpdate("insert into pregister(user,pass,gender,dob,mail,location,contactno,status)values('"+user+"','"+pass+"','"+gender+"','"+dob+"','"+mail+"','"+location+"','"+contactno+"','"+status+"')");
int i = st.executeUpdate("insert into pregister (user,pass,gender,dob,mail,location,contactno,status) values('"+user+"','"+pass+"','"+gender+"','"+dob+"','"+mail+"','"+location+"','"+contactno+"','Inactive')");           
            if(i!=0){
                //out.println("<script>alert('Register sucess!!')</script>");
                response.sendRedirect("Plogin.jsp?msg=register sucess");
                               }
                       else{
               // out.println("<script>alert('Register sucess!!')</script>");
                response.sendRedirect("Plogin.jsp?msgr=register fails");
                       }


%>