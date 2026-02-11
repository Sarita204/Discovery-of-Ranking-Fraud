<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%@ page import="java.io.*,java.util.*, javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="org.apache.commons.fileupload.*" %>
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
						<li><a href="index.html">ADMIN</a></li>
					<li><a href="Userview.jsp">PROVIDER APPROVAL</a></li>
						<li><a href="provactivate.jsp">USER VIEWS</a></li>
						<li><a href="index.jsp">LOGOUT</a></li>
						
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
			<div align="center" class="heading"><div class="zoom_img"><h4><img src="images/dis2.png" alt=""/></h4></div></div>

								
							<img src="images/img44.jpg"/>
                                                                <br>
                                                                <br>
		 <h3>User Details</h3>
                                                                <br>
                                                                
							
                            <table>
                             <tr>
                            <td>ID</td>
                            <td>NAME</td>
                            <td>GENDER</td>
                            <td>DATE OF BIRTH</td>
                            <td>MAIL ID</td>
                            <td>LOCATION</td>
                            <td>CONTACT NO</td>
                            <td>STATUS</td>
                            <td>ACTIVATE</td>
                          </tr>
                         
<%   
String id=null, n=null,g=null,dob=null,m=null,l=null,c=null,st=null;
try
               {
 Connection con = databasecon.getconnection();
Statement stt = con.createStatement();
String sss="select * from regpage1 ";//where status='Inactive' ";
ResultSet rstt = stt.executeQuery(sss);
while(rstt.next())
{
id= rstt.getString("id");
n = rstt.getString("user");
g = rstt.getString("gender");
dob = rstt.getString("dob");
m = rstt.getString("mail");
l = rstt.getString("location");
c = rstt.getString("contactno");
%>
<tr> 
    <td><%=id%></td></tr>

       <td><%=n%></td>
        <td><%=g%></td>
        <td><%=dob%></td>
        <td><%=m%></td>
        <td><%=l%></td>
        <td><%=c%></td>
        
       
  </tr>
        <%

}
}
catch(Exception e)
	{
	System.out.println(e);
	}

%>                                                       
     
                            </table>


																  </div>
								
							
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
			<!--<div id="sidebar" class="col-1-3">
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
		</div>-->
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