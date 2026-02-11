<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%@ page import="java.io.*, java.util.*, javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<!DOCTYPE html>
<!--[if lt IE 7 ]><html class="ie ie6" lang="en"> <![endif]-->
<!--[if IE 7 ]><html class="ie ie7" lang="en"> <![endif]-->
<!--[if IE 8 ]><html class="ie ie8" lang="en"> <![endif]-->
<!--[if (gte IE 9)|!(IE)]><!--><html lang="en"> <!--<![endif]-->
<head>

    <!-- Basic Page Needs
  ================================================== -->
	<meta charset="utf-8">
	<title>Apps</title>
	
      <link rel="stylesheet" href="css/style3.css" type="text/css">
       
	
	<style>
.zoom_img img{
margin:20px;
height:50px;
width:600px;
-moz-transition:-moz-transform 0.5s ease-in; 
-webkit-transition:-webkit-transform 0.5s ease-in; 
-o-transition:-o-transform 0.5s ease-in;
}

.zoom_img img:hover{
-moz-transform:scale(2); 
-webkit-transform:scale(2);
-o-transform:scale(2);
}

</style> 
<style>
   body {

-moz-background-size: cover;
-webkit-background-size: cover;
background-size: cover;
background-position: top center !important;
background-repeat: no-repeat !important;
background-attachment: fixed;
}</style>


    
</head>
<body>
    


<!--------------Content--------------->
<p>&nbsp;</p>
<p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="search.jsp">BACK</a></p>
       <h1 align="center" style="font-family: Console, 'Hoefler Text', 'Liberation Serif', Times, 'Times New Roman', serif; font-size: 24px; color:green">&nbsp;&nbsp;Impact &nbsp;Of &nbsp;API &nbsp;Change- &nbsp;and&nbsp; Fault-&nbsp;Proneness
&nbsp;on&nbsp; the&nbsp; User&nbsp; Ratings &nbsp;of &nbsp;Android &nbsp;Apps </h1>                                                     
<fieldset style="width:1200px;border: 4px #FF9900 solid;" >
      <legend><font color="green" size="4"><strong>View Details</strong></font></legend>
 <div  style="width:20px; float:right; padding: 0px 400px 0px 0px;"><a>
                    <img alt="image" src="images/download.png" width="300" height="300"/></a></div>
<table align="center">
<%

String username = request.getParameter("username");
session.setAttribute("username",username);
String app= request.getParameter("app");
    session.setAttribute("app", app);
String appid=null,appname=null,appdesc=null,mobiletype=null,appsoft=null;
try
{
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select * from upload where appname='"+app+"' ";
ResultSet rs=st.executeQuery(sss);
while(rs.next())
{
        appid=rs.getString("appid");
	app=rs.getString("appname");
        appdesc=rs.getString("appdesc");
        mobiletype=rs.getString("mobiletype");
         appsoft=rs.getString("upload");
       String aptype=rs.getString("type");
        session.setAttribute("aptype", aptype);
	  session.setAttribute("my_appsoft", appsoft);
           System.out.println(appsoft);
       
%>

	


          <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">APP ID</font> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;<strong><%=appid%></strong></p>
	  <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">APP NAME</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;<strong><%=app%></strong></p>
         <!-- <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">&nbsp;&nbsp;APP DESC</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;<%=appdesc%></p>-->
          <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">MOBILE TYPE</font> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;<strong><%=mobiletype%></strong></p>
           <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">APP SOFT</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp; <strong> <%=appsoft%></strong></p>
         
           
           <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">DOWNLOAD APP</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong><a href="downloadnew.jsp"><u>Click Here To Download</u></a></strong></p>
          <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">VIEWERS</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp; <strong><%=rs.getString(7)%> </strong></p>
      <p><font color="drak green" style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple">RATINGS</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;
           <%



//session.setAttribute("ases",a);
try
{
Connection con1 = databasecon.getconnection();
Statement st1 = con.createStatement();
String sss1 = "select * from upload where appname='"+app+"' ";
ResultSet rs1=st1.executeQuery(sss1);
while(rs1.next())
       {
        int n=rs1.getInt("count");
        
	if(n<=5)
         {
          %>
         <img src="star.png"> 
         <%
                 }
                 else if((n>=6)&&(n<=10))
                                         {
                %>
         <img src="star.png"> <img src="star.png">
         <%     
        }
        else if((n>=11)&&(n<=15))
                       {
             %>
         <img src="star.png"> <img src="star.png"><img src="star.png">
         <%     
        }
        else if((n>=16)&&(n<=20))
                       {
             %>
         <img src="star.png"> <img src="star.png"><img src="star.png"><img src="star.png">
         <%     
        }
       else if((n>=21)&&(n<=25))
                       {
             %>
         <img src="star.png"> <img src="star.png"><img src="star.png"><img src="star.png"><img src="star.png">
         <%     
        }
         
%>

             
        <%

}
}
catch(Exception e)
	{
	System.out.println(e);
	}

%>
          
 
	  <%

}
}
catch(Exception e)
	{                                                                                           
	System.out.println(e);
	}

%>
</table>
                 </fieldset>
</body></html>