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
        <title><h3> Apps </h3></title>
	
	<meta name="author" content="www.micansinfotech.com">
	
    <!-- Mobile Specific Metas
  ================================================== -->
	<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    
    <!-- CSS
  ================================================== -->
  	<link rel="stylesheet" href="css/zerogrid.css">
	<link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/responsive.css">
     <link rel="stylesheet" href="jquery.rating.css">
	<script src="jquery.js"></script>
        <script src="jquery.rating.js"></script>
	
	<!--[if lt IE 8]>
       <div style=' clear: both; text-align:center; position: relative;'>
         <a href="http://windows.microsoft.com/en-US/internet-explorer/products/ie/home?ocid=ie6_countdown_bannercode">
           <img src="http://storage.ie6countdown.com/assets/100/images/banners/warning_bar_0000_us.jpg" border="0" height="42" width="820" alt="You are using an outdated browser. For a faster, safer browsing experience, upgrade for free today." />
        </a>
      </div>
    <![endif]-->
    <!--[if lt IE 9]>
		<script src="js/html5.js"></script>
		<script src="js/css3-mediaqueries.js"></script>
	<![endif]-->
	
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
					<ul>
						<li><a href="index.jsp">HOME</a></li>
					
				              <li><a href="adminpage1.jsp">admin view</a></li>
					     <li><a href="">App Provider</a></li>
						<li><a href="index.jsp">LOG OUT</a></li>
                                               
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
								<div class="content">&nbsp;
									
                                                                    
                                       <br>
                                                                <br>
                                                                
		 <h3>All  Evidence  For  Frauds</h3>
                 <br>
<%

String id=null,user=null,mail=null,appsoft=null,IPAddress=null,HostName=null,date=null;
try
{
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select * from fraud where count >= 5 ";
ResultSet rs=st.executeQuery(sss);
while(rs.next())
{
       id=rs.getString("id");
	user=rs.getString("user");
      
      
         appsoft=rs.getString("upload");
       
	 IPAddress=rs.getString("IPAddress");
        HostName=rs.getString("HostName");
         date=rs.getString("date");
       
       
       
%>

	


          <p><font color="drak green">USER ID</font> &nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;<%=id%></p>
	  <p><font color="drak green">USER NAME</font>&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;<%=user%></p>
          <p><font color="drak green">APP SOFTWARE</font> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;<%=appsoft%></p>
          <p><font color="drak green">IP ADDRESS</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;   <%=IPAddress%></p>
         <p><font color="drak green">HOST NAME</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;   <%=HostName%></p>
          <p><font color="drak green">DATE</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;   <%=date%></p>
            <p>----------------------------------------------------------------------------------------------</p>
	  <%

}
}
catch(Exception e)
	{
	System.out.println(e);
	}

%>
<br>                             
                                                                    
                                                                    
								</div>
								
							</article>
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
								<a href="#"><img src="images/socials/facebook-icon.png" title="facebook"/></a><a href="#"><img src="images/socials/google-plus-icon.png" title="google plus"/></a><a href="#"><img src="images/socials/twitter-icon.png" title="twitter" /></a><a href="#"><img src="images/socials/pinterest-icon.png" title="pin"/></a><a href="#"><img src="images/socials/rss-icon.png" title="rss"/></a>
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
		<p>Copyright @ 2015 </p>
	</div>
</footer>

</div>
</body></html>