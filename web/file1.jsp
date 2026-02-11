<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*"  errorPage="Error.jsp"%>
<%@page import=" java.security.MessageDigest"%>
<%@page import=" java.security.*"%>
<%@page import="javax.crypto.*"%>






<html>
<head>
</head>
<body>
<%
               java.util.Date now = new java.util.Date();
		String date=now.toString();
	 	String DATE_FORMAT = "dd-MM-yyyy";
	 	SimpleDateFormat sdf = new SimpleDateFormat(DATE_FORMAT);
     	         String str = sdf.format(now) ;

                ArrayList list = new ArrayList();
		ServletContext context = getServletContext();

		String dirName =context.getRealPath("\\Gallery");
		String paramname=null;
		String file=null,size=null;
                int appid=(Integer)(session.getAttribute( "appid" ));
                
                 String appname = request.getParameter("appname");
                 session.setAttribute("appname",appname);
                 System.out.println(appname);
                 
                 String uploadfile = request.getParameter("uploadfile");
                // session.setAttribute("uploadfile",uploadfile);
                 System.out.println(uploadfile);
                 
		String  appdesc=null,mobiletype=null,upload=null,type=null;
	String bin = "";
	long size_kb=0;
		FileInputStream fs=null;
 
		File file1 = null;
			
		
		try 
		{
			
			MultipartRequest multi = new MultipartRequest(request, dirName,	40 * 1024 * 1024); // 10MB

			Enumeration params = multi.getParameterNames();
			while (params.hasMoreElements()) 
			{
				paramname = (String) params.nextElement();
			
				
				
				if(paramname.equalsIgnoreCase("appname"))
				{
					appname=multi.getParameter(paramname);
				}
                                if(paramname.equalsIgnoreCase("appdesc"))
				{
					appdesc=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("mobiletype"))
				{
					mobiletype=multi.getParameter(paramname);
				}
                                
                                if(paramname.equalsIgnoreCase("upload"))
				{
					upload=multi.getParameter(paramname);
				}
                                if(paramname.equalsIgnoreCase("type"))
				{
					type=multi.getParameter(paramname);
				}
				
			}
					
			int f = 0;
	Enumeration files = multi.getFileNames();	
	while (files.hasMoreElements()) 
	{
		paramname = (String) files.nextElement();
		if(paramname.equals("d1"))
		{
			paramname = null;
		}
		
		if(paramname != null)
		{
			f = 1;
			upload = multi.getFilesystemName(paramname);
			String fPath = context.getRealPath("\\Gallery\\"+upload);
			file1 = new File(fPath);
			fs = new FileInputStream(file1);
			list.add(fs);
			
			
				
		
		}		
	}
	
	
    Connection con = databasecon.getconnection();
    Statement stmt=con.createStatement();
    String strQuery = "select appname,upload  from upload where appname='"+appname+"'&& upload='"+upload+"'";
    ResultSet rs = stmt.executeQuery(strQuery);
		if(rs.next())
		{
			
		response.sendRedirect("dublicatiomsg.jsp?message=Success");
		
		}
		else
		{
		
	       FileInputStream fs1 = null;
            //name=dirName+"\\Gallery\\"+image;
			int count=0,ratings=0; 
			
			
	 
			
			
			Class.forName("com.mysql.jdbc.Driver");	
			Connection con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobile","root","root"); 

			PreparedStatement ps=con1.prepareStatement("INSERT INTO upload VALUES(?,?,?,?,?,?,?,?)");
				//ps.setString(1,userid);
				//ps.setString(2,username);
				
               	                ps.setInt(1,appid);
				ps.setString(2,appname);
                                ps.setString(3,appdesc);
       			        ps.setString(4,mobiletype);
		                ps.setString(5,upload);
                                ps.setString(6,type);
                                ps.setInt(7,count);
			    	ps.setInt(8,ratings);			
				
       if(f == 0)
			ps.setObject(1,null);
		else if(f == 1)
		{
			//fs1 = (FileInputStream)list.get(0);
			//ps.setBinaryStream(1,fs1,fs1.available());
		}	
			int x=ps.executeUpdate();
		
			if(x!=0)
			{
				response.sendRedirect("appview.jsp?message=Success");
			}
			else
			{
				response.sendRedirect("appview.jsp?message=error");
			}
				
		} 
       }
		catch (Exception e) 
		{
			out.println(e.getMessage());
		}
	
 %>
</body>
</html>