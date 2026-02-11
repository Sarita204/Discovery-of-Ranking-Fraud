<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%@ page import="java.io.*,java.util.*, javax.servlet.*" %>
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
	
	<meta name="author" content="www.micansinfotech.com">
	
    <!-- Mobile Specific Metas
  ================================================== -->
	<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    
    <!-- CSS
  ================================================== -->
  	<link rel="stylesheet" href="css/zerogrid.css">
	<link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/responsive.css">
	
	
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
    
</head>
<body>
    
<div class="wrap-body">
<!--------------Header--------------->
<header>
	<div class="wrap-header zerogrid">
	  <nav>
		  <div class="wrap-nav">
				<div class="menu">
					<ul><li><a href="index.jsp">HOME</a></li>
                                               <li><a href="search.jsp">SEARCH</a></li>
					        <li><a href="">RATINGS</a></li>
						<li><a href="index.jsp">Log Out</a></li>
						
					</ul>
				</div>
		</div>
	  </nav>
	</div>
</header>

<!--------------Content--------------->
<section id="content">
	<div class="wrap-content zerogrid">
		<div class="row block">
			<div id="main-content" class="col-2-3">
				<div class="row">
					<div class="col-full">
						<div class="wrap-col">
							<article>
                                                            <h1 align="center" style="font-family: Console, 'Hoefler Text', 'Liberation Serif', Times, 'Times New Roman', serif; font-size: 24px; color:green">&nbsp;&nbsp;Impact &nbsp;Of &nbsp;API &nbsp;Change- &nbsp;and&nbsp; Fault-&nbsp;Proneness
&nbsp;on&nbsp; the&nbsp; User&nbsp; Ratings &nbsp;of &nbsp;Android &nbsp;Apps </h1>
                                                            <img src="images/img44.jpg"/>
                                                                <br>
                                                                <br>
		 <h3>App Details</h3>
                                                                <br>
                                                                
     
         
<%
    String mt= request.getParameter("mobiletype1");
    session.setAttribute("mobiletype1", mt);
    String appid=null,appname=null,appdesc=null,mobiletype=null,appsoft=null;
    try
 {
Connection con4 = databasecon.getconnection();
Statement st4 = con4.createStatement();
String sss4 = "select * from upload where mobiletype='"+mt+"' ";
ResultSet rs4=st4.executeQuery(sss4);
if(rs4.next())
{
     try
 {
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select * from upload where mobiletype='"+mt+"' ";
ResultSet rs=st.executeQuery(sss);
while(rs.next())
{
        appid=rs.getString("appid");
	appname=rs.getString("appname");

             
%>

	
          <p>APP ID:&nbsp;&nbsp;&nbsp;&nbsp;<%=appid%></p>
	  
         <p>APP NAME:&nbsp;&nbsp;&nbsp;&nbsp;<a href="viewdetails1.jsp?app=<%=appname%>"><u><%=appname%></u></a></p>
         

         <p>---------------------------------------------------------------------------------------</p>
         
         
	<%

          }     
      
       
}


catch(Exception e)
	{
	System.out.println(e);
	}
  
  

}     
else
      {
     out.println("<script>alert('NO  SUCH  APPS  EXIST..!')</script>");
         //response.sendRedirect("search.jsp");
       }
} 
 
catch(Exception e4)
	{
	System.out.println(e4);
	}

     
%>  
<br>
                                                </div>
					</div>
				</div>
				<div class="row">
					
					<div class="col-1-2">
					
					</div>
				</div>
				<div class="row">
					<div class="col-1-2">
						<div class="wrap-col">
							<article>
								
								<img src="images/img4.jpg"/>
								
							</article>
						</div>
					</div>
					<div class="col-1-2">
						<div class="wrap-col">
							<article>
								
								<img src="images/img5.jpg"/>
								
							</article>
						</div>
					</div>
                    
				</div>
			</div>
			<div id="sidebar" class="col-1-3">
				<div class="wrap-col">
					<div class="box">
						<div class="heading">
						  <h4 class="title">Connect Us</h4></div>
						<div class="content">
							<div class="connect">
								<img src="images/socials/facebook-icon.png" title="facebook"/></a><a href="#"><img src="images/socials/google-plus-icon.png" title="google plus"/></a><a href="#"><img src="images/socials/twitter-icon.png" title="twitter" /></a><a href="#"><img src="images/socials/pinterest-icon.png" title="pin"/></a><a href="#"><img src="images/socials/rss-icon.png" title="rss"/></a>
							</div>
						</div>
					</div>
					<div class="box">
						
						<div class="content">
							<div class="post">
								<img src="images/img6.jpg"/>
								
							</div>
							<div class="post last">
								<img src="images/img1.png"/>
								
							</div>
						</div>
					</div>
					<div class="box">
						<div class="image"><img src="images/img2.jpg"/></div>
						
					</div>
					
				</div>
			</div>
		</div>
	</div>
</section>
<!--------------Footer--------------->
<footer>
	<div class="copyright">
		<p>Copyright @ 2015  </p>
	</div>
	
</footer>

</div>
</body></html>