<%@ page import="java.text.ParseException.*"%>
<%@ page import="java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import = "java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
  <% 
	
	 
	Statement st = null;
	ResultSet rs1=null;
	int n=0;
	try{
		
		Class.forName("com.mysql.jdbc.Driver");	
	        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile","root","root");
		st=con.createStatement();
		String sql1="select max(id) from regpage1";
		
		rs1=st.executeQuery(sql1);
		if(rs1.next())
		{
		if(rs1.getInt(1)==0)
		n=1;
		else
		n=rs1.getInt(1)+1;
		
		}
%>
<!DOCTYPE html>
<!--[if lt IE 7 ]><html class="ie ie6" lang="en"> <![endif]-->
<!--[if IE 7 ]><html class="ie ie7" lang="en"> <![endif]-->
<!--[if IE 8 ]><html class="ie ie8" lang="en"> <![endif]-->
<!--[if (gte IE 9)|!(IE)]><!--><html lang="en"> <!--<![endif]-->
<head>

    <!-- Basic Page Needs
  ================================================== -->
	<meta charset="utf-8">
	<title><h3>Apps</h3></title>
	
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
	
<script type="text/javascript" src="js/jquery-1.3.2.min.js"></script>
<script type="text/javascript" src="js/jquery.cycle.all.min.js"></script>
<!--<script type="text/javascript">
$(document).ready(function(){
    $('#slideshow').cycle({
        fx:     'fade',
        speed:  'slow',
        timeout: 5000,
        pager:  '#slider_nav',
        pagerAnchorBuilder: function(idx, slide) {
            // return sel string for existing anchor
            return '#slider_nav li:eq(' + (idx) + ') a';
        }
    });
});
</script>-->
 <script language="JavaScript">

     <%--function checkEmail() {
    var x = document.forms["f"]["mail"].value;
    var atpos = x.indexOf("@");
    var dotpos = x.lastIndexOf(".");
    if (atpos < 1 || dotpos < atpos + 2 || dotpos + 2 >= x.length) {
        alert("Not a valid e-mail address");
        return false;
    }
} --%>



    function validation()
{

               var us = document.f.user.value;
                var pa = document.f.pass.value;
                var ge=  document.f.gender.value;
                var da = document.f.date.value;
                var em = document.f.mail.value;
                var mo = document.f.contactno.value;
                var pl = document.f.location.value;
               
               
               var phoneNo = document.getElementById('contactno');
                
                
               if(us==0){
                   alert('plz enter user name');
                   document.f.user.focus();
                   return false;
               }if(pa==0){
                   alert('plz enter password');
                   document.f.pass.focus();
                   return false;
               } if(ge==0){
                   alert('plz enter your gender');
                   document.f.gender.focus();
                   return false;
               } if(da==0){
                   alert('plz enter your date of birth');
                   document.f.date.focus();
                   return false;
               } if(em==0){
                   alert('plz enter your mailid');
                   document.f.mail.focus();
                   return false;
               }  if(pl==0){
                   alert('plz enter your location');
                   document.f.location.focus();
                   return false;
               }
                 if(mo==0){
                   alert('plz enter user mobile no');
                   document.f.contactno.focus();
                   return false;
               }   

     var x = document.forms["f"]["mail"].value;
    var atpos = x.indexOf("@");
    var dotpos = x.lastIndexOf(".");
    if (atpos < 1 || dotpos < atpos + 2 || dotpos + 2 >= x.length) {
        alert("Not a valid e-mail address");
        return false;
    }
    
    if (phoneNo.value == "" || phoneNo.value == null) {
            alert("Please enter your Mobile No.");
            return false;
        }
        if (phoneNo.value.length < 10 || phoneNo.value.length > 10) {
            alert("Mobile No. is not valid, Please Enter 10 Digit Mobile No.");
            return false;
        }
}
  
                    
                    
                    
        
   
 </script>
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
                                                            <div class="content">&nbsp;
                                <h3>Registration</h3>                                
                    <form action="regaction1.jsp" name="f" method="post" onsubmit="return validation();">                                                </br>
								
        <table width="337" align="center" cellpadding="10" cellspacing="10" >
              
              <tr> 
                 <td width="137"><font face="Courier New" size="+1"><strong>User Id</strong></font></td>
                <td width="248"> <input type="text"  name="id"  class="b" value="<%=n%>" ></td>
              </tr>
             <tr> 
                 <td width="137"><font face="Courier New" size="+1"><strong>User Name</strong></font></td>
                <td width="248"> <input type="text" name="user" class="b"></td>
              </tr>
              
              <tr> 
                <td><font face="Courier New" size="+1"><strong>Password</strong></font></td>
                <td><input type="password" name="pass" class="b"></td>
              </tr>
              <tr> 
                <td><font face="Courier New" size="+1"><strong>Gender</strong></font></td>
                <td>  <input type="radio" name="gender" value= "Male" id="gender" >Male
                      <input type="radio" name="gender" value="Female" id="gender">Female</td>
              </tr>
              <tr> 
                <td><font face="Courier New" size="+1"><strong>DOB</strong></font></td>
                <td><input type="date" name="date" class="b"></td>
              </tr>
              <tr> 
                <td><font face="Courier New" size="+1"><strong>Email ID</strong></font></td>
                <td><input type="text" name="mail" class="b"></td>
              </tr>
              <tr> 
                <td><font face="Courier New" size="+1"><strong>Location</strong></font></td>
                <td><input type="text" name="location" class="b"></td>
              </tr>
              <tr> 
                <td><font face="Courier New" size="+1"><strong>MobileNo</strong></font></td>
                <td><input type="text" name="contactno" id="contactno"class="b" onkeypress="return isNumber(event)"></td>
              </tr>
              <tr>
                  <td></td>
                  <td><input type="submit" name="registration" value="SignUp" style="font-family: fantasy;width: 70px;height: 25px; background-color: #33ffff" />
          <input type="reset" name="cancel" style="font-family: fantasy;width: 70px;height: 25px; background-color: red"/></td>
       
              
              </tr>
              
             </table>
              
              <script type="text/javascript"> 
               function isNumber(evt) {
        evt = (evt) ? evt : window.event;
        var charCode = (evt.which) ? evt.which : evt.keyCode;
        if (charCode > 31 && (charCode < 48 || charCode > 57)) {
            alert("Please enter only Numbers.");
            return false;
        }

        return true;
    }
    </script>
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
					<%
}
catch(Exception e)
	{
		System.out.println(e);
	}
	  

  %>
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