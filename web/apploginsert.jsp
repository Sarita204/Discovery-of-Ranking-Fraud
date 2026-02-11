

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String stat = "Active";
    //System.out.println(" user name" + username);
    //System.out.println(" user password" + password);
    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile", "root", "root");
    Statement st = con.createStatement();
    String Q = "select * from pregister where user= '" + username + "' and pass='" + password + "' ";
    ResultSet rs = st.executeQuery(Q);

    if (rs.next()) {

        if ((rs.getString("user").equals(username)) && (rs.getString("status").equals(stat))) {
            session.setAttribute("me", username);
            response.sendRedirect("appupload.jsp?msgs=Login Success");

        } else {
            response.sendRedirect("applogin.jsp?msgrr= User Not Activated..!");
        }
    } else {
        response.sendRedirect("applogin.jsp?msglr= login error..!");
    }



%>