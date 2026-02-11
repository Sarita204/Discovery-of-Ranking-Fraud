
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
	
<script type="text/javascript" src="js/jquery-1.3.2.min.js"></script>
<script type="text/javascript" src="js/jquery.cycle.all.min.js"></script>

 <script language="JavaScript">
 function validation()
{
var a=document.s.username.value;
if(a=="")
{
alert("Enter User ID");
document.s.username.focus();
return false;
}
var b=document.s.password.value;
if(b=="")
{
alert("Enter Password");
document.s.password.focus();
return false;
}
}

</script>
</head>
<body>
    <%
   String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("Success"))
                                                       {
                                                             out.println("<script>alert('Registered Successfully..!')</script>");
                                                              // out.println("<font color='red'><blink>Your username and password is incorrect !</blink></font>");
                                                       }
   else
        if(message!=null && message.equalsIgnoreCase("error"))
       {
                out.println("<script>alert('Login Fails ..!')</script>");
            }   
%>       
<div class="wrap-body">
<!--------------Header--------------->
<header>
	<div class="wrap-header zerogrid">
	  <nav>
		  <div class="wrap-nav">
				<div class="menu">
					<ul>
						<li><a href="index.jsp">Home</a></li>
						<li><a href="userregister.jsp">Registration</a></li>
						<li><a href="userlogin.jsp">User Login</a></li>
					         <li><a href="index.jsp">Log out</a></li>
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
									
                                   
                                       
                                    <h3>User Login</h3>
                                    <span style="font-size: 18px"><br/>
                                    </span>
                                    <form name="s" action="user_login.jsp" method="post" onSubmit="return validation();">
                                        <table width="68%">
                                            
                        
                                            <tr style="height: 40px;"><td width="25%">USER NAME</td>
                                              <td width="75%">
                                                <span style="font-size: 15px">
                                                <input type="text" size="20" style="height: 20px;" id="username" name="username"/>
                                              </span></td>
                                            </tr>
                                            <tr style="height: 40px;"><td>PASSWORD</td>
                                              <td>
                                                <span style="font-size: 15px">
                                                <input type="password" size="20" style="height: 20px;" id="password" name="password"/>
                                              </span></td>
                                            </tr>                                

                                            <tr style="height: 70px;">
                                                <td></td><td>
                                                  <span style="font-size: 18px">
                                                  <input type="submit" value="Login" style="height: 25px;width: 70px; background-color: aqua;"/>
                                                   <input type="reset" name="cancel" style="font-family: fantasy;width: 70px;height: 25px; background-color: red"/>
                                                  </span></td>
                                            </tr>
                                             <tr style="height: 40px;"><td>&nbsp;</td><td><span style="font-size: 18px">&nbsp;</span>                                               <p>NEW USER? <a href="userregister.jsp">CLICK HERE</a></p></td></tr>   

                                        </table>
                                    </form>
                                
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
		<p>Copyright @ 2015  </p>
	</div>
</footer>

</div>
</body></html>