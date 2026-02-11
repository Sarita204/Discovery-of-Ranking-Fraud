<%@ page import="java.text.ParseException.*"%>
<%@ page import="java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import = "java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
 <%
 int n=0,s=0;
 Connection con=null;
	Statement st=null;
	ResultSet rs=null;
	String sql="select max(appid) from upload ";
	try
	{

			Class.forName("com.mysql.jdbc.Driver");	
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile","root","root");
	                st=con.createStatement();
		rs=st.executeQuery(sql);
		if(rs.next())
		{
		if(rs.getInt(1)==0)
		n=1;
		else
		n=rs.getInt(1)+1;
		session.setAttribute( "appid", n );
		
		}
	//out.print(n);
	
	%>
        <%
}
catch(Exception e)
	{
		System.out.println(e);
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
					<ul>
						<li><a href="index.jsp">Home</a></li>
						<li><a href="applogin.jsp">App Login</a></li>
					         <li><a href="appview.jsp">App View</a></li>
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
		<div class="content">&nbsp;<h3><span style="font-size: medium"><h3>APPS Upload</h3></span>
                    <span style="font-size: medium"><br>
                    </br>
                    </span>
                    <form action="file1.jsp" enctype="multipart/form-data" method="post" name="form" onsubmit="return validation();">
                      
                      <!--<p><span style="font-size: medium"><strong>APP ID</strong> &nbsp; &nbsp;&nbsp;&nbsp;    &nbsp;
                        <input type="text" name="appid" id="appid" style="font-family: fantasy;width: 180px;height: 25px "/>
                      </span></p>-->
                      <table>
                          
                          
                           <tr>
                              
                         <td> <p> <span style="font-size: medium"><strong>APP NAME</strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                                      <td><input type="text" id="appname" name="appname"   style="font-family: fantasy;width: 180px;height: 25px"/>
                      </span></p></td>
                          </tr>
                          <tr>
                          <td><p> <span style="font-size: medium"><strong>APP DESC</strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;   &nbsp;  </td>
                          <td> <input type="text" name="appdesc"  style="font-family: fantasy;width: 180px;height: 25px"/>
                             <!-- <td width="200" class="appdesc"  name="appdesc"><textarea rows="2" cols="22" name="desc"></textarea></td>-->
                      </span></p></td>
                      
                          </tr>
                          <tr>
                          <td> <p><span style="font-size: medium"><strong>MOBILE TYPE</strong> &nbsp;&nbsp;&nbsp;&nbsp;</td> 
                          <td><select name="mobiletype" style="font-family: fantasy;width: 180px;height: 25px "/>
                          <option>--Select Mobile Type--</option>
                          <option>Apple</option>
                          <option>Java</option>
                          <option>Windows</option>
                          <option>Android</option>
                          <option>Blackberry</option>
                          </select>
                        </span></p></td>
                          </tr>
                          <tr>
                        
                          <td><p  class="uploadfile"><span style="font-size: medium">APP SOFTWARE   <strong></td>
                                          <td> <input type="file" id="uploadfile"  name="uploadfile"   style="font-family: fantasy;width: 180px;height: 25px"/>
                        </strong></span></p></td>
                          </tr>
                         <tr>
                          <td> <p><span style="font-size: medium"><strong>APP FILETYPE </strong> &nbsp;&nbsp;&nbsp;&nbsp;</td> 
                          <td><select name="type" style="font-family: fantasy;width: 180px;height: 25px "/>
                          <option>--Select File Type--</option>
                          <option>exe</option>
                          <option>html</option>
                          <option>txt</option>
                        
                          </select>
                        </span></p></td>
                          </tr>
                      <!-- <tr>
                        
                          <td><p><span style="font-size: medium">APP FILETYPE  <strong></td>
                                          <td> <input type="text"  name="type"   style="font-family: fantasy;width: 180px;height: 25px"/>
                        </strong></span></p></td>
                     </tr>-->
                          <tr>
                              <td></td>
                              <td><input type="submit" name="upload" value="upload" style="font-family: fantasy;width: 80px;height: 25px; background-color: #33ffff" />
                        <input type="reset" name="cancel" style="font-family: fantasy;width: 80px;height: 25px; background-color: red"/></td>
                      </tr>
                      </table>
                    </form
                    
                                
                                                                    <p>&nbsp;        </p>									</div>
								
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