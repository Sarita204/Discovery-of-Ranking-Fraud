<%@ page import="java.sql.*" import="databaseconnection.*"%>
<%@ page import="java.sql.*" import="databaseconnection.*"%>
<!DOCTYPE HTML>
<!-- Website Template by freewebsitetemplates.com -->
<html>
<head>
	<meta charset="UTF-8">
	 <title><h3> Apps </h3></title>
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
.zoom_img1 img{
margin:20px;
height:300px;
width:300px;
-moz-transition:-moz-transform 0.5s ease-in; 
-webkit-transition:-webkit-transform 0.5s ease-in; 
-o-transition:-o-transform 0.5s ease-in;
}

.zoom_img1 img:hover{
-moz-transform:scale(2); 
-webkit-transform:scale(2);
-o-transform:scale(2);
}
</style> 
<style>
   body {
background-image: url(images/backg2.jpg); /*You will specify your image path here.*/

-moz-background-size: cover;
-webkit-background-size: cover;
background-size: cover;
background-position: top center !important;
background-repeat: no-repeat !important;
background-attachment: fixed;
}</style>

</head>
<body>
    <form>

<!--------------Content--------------->
<p>&nbsp;</p>
<p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="adminpage1.jsp">BACK</a></p>
                                                            <h1 align="center" style="font-family: Console, 'Hoefler Text', 'Liberation Serif', Times, 'Times New Roman', serif; font-size: 24px; color:green">&nbsp;&nbsp;Impact &nbsp;Of &nbsp;API &nbsp;Change- &nbsp;and&nbsp; Fault-&nbsp;Proneness
&nbsp;on&nbsp; the&nbsp; User&nbsp; Ratings &nbsp;of &nbsp;Android &nbsp;Apps </h1>
<div class="zoom_img1" style="width:20px; float:right; padding: 0px 450px 0px 0px;"><a>
         <img alt="image" src="images/graph1.png" width="300" height="300"/></a></div>
<p style="font-family:'console'; font-weight: bold;font-size: 25px;color:white" ><strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRAPH &nbsp;FOR&nbsp; RANKING&nbsp; APPS&nbsp; BASED&nbsp; ON&nbsp; RATINGS</strong></p>
 
<table align="center">
                                            <% 
int s=0;
int i=0;
	Connection con = null,con1 = null;
	Statement st = null,st1 = null;
	ResultSet rs = null,rs1 = null;
	String ratings =null;
        String type=request.getParameter("type");
    
             
             
String cnt=null,cnt1=null,appname = null;
	try{
		con=databasecon.getconnection();
		st=con.createStatement();
		String sql="select * from upload where type='"+type+"'";
		rs=st.executeQuery(sql);
			
		 while(rs.next())
		
       {
	     
		cnt=rs.getString("count");
			 
	        i=Integer.parseInt(cnt);
		
		
		s=s+i;
		
	   }
	  
	 }
	   catch(Exception e2)
	   {
	     out.println(e2.getMessage());
	   }
	   
	   try{
	   		con1=databasecon.getconnection();
		st1=con1.createStatement();
		
		String sql1="select * from upload where type='"+type+"'";
		rs1=st1.executeQuery(sql1);
			
		 while(rs1.next())
		
       {
	        appname=rs1.getString("appname");           
		cnt1=rs1.getString("count");
		int cnt2=Integer.parseInt(cnt1);
	     
		int d=cnt2*s/100*10;
                
	%>
		<tr align="left">
                    <td><font color="white" size="+1">&nbsp;&nbsp;&nbsp;&nbsp;<%=appname%> </td>
                    <td width="10" align="left"> <img src="images/blue.png" width="<%=d%>" height="20"></td></tr>	
                    
                <td><font color="white" size="+1">&nbsp;&nbsp;&nbsp;&nbsp;<%=cnt1%>% </td>
	
       
	<%
		
		
		 }
	    
	 }
	   catch(Exception e1)
	   {
	     out.println(e1.getMessage());
	   }
	   
	    
%>

</table>
<br><p style="font-family:'Monotype corsiva'; font-weight: bold;font-size: 32px;color:purple" ><strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Number of Leadings Apps(in MobileApp)</strong></p>
    </form>
</body></html>