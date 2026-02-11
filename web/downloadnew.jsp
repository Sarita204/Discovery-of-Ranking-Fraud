<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.net.InetAddress"%>

<%@ page import="java.sql.*,java.io.*"  %>
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,java.text.SimpleDateFormat,java.util.*" %>
<%@ page import = "java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
<%@page import="java.io.OutputStream"%>
<%@ page  import="java.sql.*" import="databaseconnection.*,java.util.*,java.awt.*,java.io.*"%>
<html>

    <body>
        <%
           
            String uid = (String) session.getAttribute("myid");
               String aptype = (String) session.getAttribute("aptype");

           

                                                       if(aptype.equalsIgnoreCase("html"))
                                                       {
                                                             out.println("<script>alert('LINK SPAN IDENTIFIED..!')</script>");
                                                              // out.println("<font color='red'><blink>Your username and password is incorrect !</blink></font>");
                                                       }

            String app = request.getParameter("app");
            session.setAttribute("app", app);

            String user = (String) session.getAttribute("loguser");

            System.out.println(user);
        
            String apps = (String) session.getAttribute("my_appsoft");

            System.out.println(apps);
            //String apps = request.getParameter("apps");
            
               // System.out.println(apps);
        
            String filename = request.getParameter("filename");


            java.util.Date now = new java.util.Date();
            String DATE_FORMAT1 = "dd/MM/yyyy hh:mm:ss a";
            SimpleDateFormat sdf1 = new SimpleDateFormat(DATE_FORMAT1);
            String strDateNew1 = sdf1.format(now);

            Blob b = null;

            System.out.println("in");
            if(aptype.equals("html"))
            {
                //html
      try {
                Connection con = databasecon.getconnection();
                PreparedStatement ps = con.prepareStatement("select * from upload where upload='" + apps + "' and type='html'");//or type='html'
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {

                    System.out.println("Fraud Count");
                    Connection con1 = databasecon.getconnection();
                    Statement st = con1.createStatement();
                    //ResultSet rs1 = st.executeQuery("select * from regaction1");
                    //System.out.println(site);
                    int count = 1;


                    InetAddress addr = InetAddress.getLocalHost();

                    String ipAddress = addr.getHostAddress();
                    System.out.println("IP address of localhost from Java Program: " + ipAddress);
                    session.setAttribute("ipAddress", ipAddress);

                    String hostname = addr.getHostName();
                    System.out.println("Name of hostname : " + hostname);
                    session.setAttribute("hostname", hostname);

                    System.out.println("appssoft: " + apps);
                    Connection con4 = databasecon.getconnection();
                    Statement st4 = con4.createStatement();
                    String sss4 = "select * from fraud where user='" + user + "' and  upload='" + apps + "'";
                    ResultSet rs4 = st4.executeQuery(sss4);
                    if (rs4.next()) {
                        String ct = rs4.getString("count");
                        System.out.println("count:" + ct);
                        int cnt = Integer.parseInt(ct);
                        if (cnt >= 6) {
                            
                            out.println("<script type=\"text/javascript\">");
                               out.println("alert('You are Blocked for Missusing the Application and You are Fraud Know......!');");
                               out.println("location='search.jsp';");
                               out.println("</script>"); 
                        } else {
                            Connection con3 = databasecon.getconnection();
                            Statement st2 = con3.createStatement();
                            String sss = "Update fraud set count=count+1 where upload='" + apps + "' and user='" + user + "' ";
                            String ass = "Update upload set count=count+1 where upload='" + apps + "' and type='exe' ";
                               //String sss = "update fraud set a.count= count+1, b.count=count+1 from fraud a, upload b where upload='" + apps + "' and b.upload =a.upload";
                            //String sss = "Update fraud  INNER JOIN upload  on (fraud.upload =upload.upload)  set  fraud. count=count+1 , upload.count=count+1 where  upload='" + apps + "' " ;
                            int rs2 = st2.executeUpdate(sss);
                            int rs3 = st2.executeUpdate(ass);
                            System.out.println("html");
                            
                            File path = new File("D://PROJECT FINAL//Mobileapp//html");
String htmlFilePath=path + "/" +"htmltest.html";
//String htmlFilePath="D://Suganthi Completed Project/COMPLETED/A Profit Maximization Scheme/SOURCE CODE FINAL/profitmax/web/uploads/"+fnm;
//String htmlFilePath=path + "/" +fnm;
//String htmlFilePath="D://"+fnm;
//String htmlFilePath="D://ssss.html";
//String htmlFilePath = "webapps/Dynamic resource allocation/index.jsp"; // path to your new file
File htmlFile = new File(htmlFilePath);
System.out.println(htmlFilePath);

                            //open the default web browser for the HTML page

                            //Desktop.getDesktop().browse(htmlFile.toURI());
                          
                            Desktop.getDesktop().open(htmlFile);
                           
                        }
                    } else {
                        System.out.println("user");
                        Connection con3 = databasecon.getconnection();
                        Statement st2 = con3.createStatement();
                        String sql2 = "insert into fraud values('" + uid + "','" + user + "','" + apps + "','" + count + "','" + ipAddress + "','" + hostname + "','" + strDateNew1 + "')";

                        int j = st2.executeUpdate(sql2);
                         System.out.println("html");
                            
                            File path = new File("D://PROJECT FINAL//Mobileapp//html");
String htmlFilePath=path + "/" +"htmltest.html";
//String htmlFilePath="D://Suganthi Completed Project/COMPLETED/A Profit Maximization Scheme/SOURCE CODE FINAL/profitmax/web/uploads/"+fnm;
//String htmlFilePath=path + "/" +fnm;
//String htmlFilePath="D://"+fnm;
//String htmlFilePath="D://ssss.html";
//String htmlFilePath = "webapps/Dynamic resource allocation/index.jsp"; // path to your new file
File htmlFile = new File(htmlFilePath);
System.out.println(htmlFilePath);

                            //open the default web browser for the HTML page

                            //Desktop.getDesktop().browse(htmlFile.toURI());
                          
                            Desktop.getDesktop().open(htmlFile);
                           
                    }


                } 
                else {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('CLICK SPAM IDENTIFIED......!');");
                    out.println("location='search.jsp';");
                    out.println("</script>"); 
                }
            } catch (Exception e) {
                System.out.println(e);
            }
                        
            }
            else
                               {
            
            try {
                Connection con = databasecon.getconnection();
                PreparedStatement ps = con.prepareStatement("select * from upload where upload='" + apps + "' and  (type='exe' or type='html') ");//or type='html'
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {

                    System.out.println("Fraud Count");
                    Connection con1 = databasecon.getconnection();
                    Statement st = con1.createStatement();
                    //ResultSet rs1 = st.executeQuery("select * from regaction1");
                    //System.out.println(site);
                    int count = 1;


                    InetAddress addr = InetAddress.getLocalHost();

                    String ipAddress = addr.getHostAddress();
                    System.out.println("IP address of localhost from Java Program: " + ipAddress);
                    session.setAttribute("ipAddress", ipAddress);

                    String hostname = addr.getHostName();
                    System.out.println("Name of hostname : " + hostname);
                    session.setAttribute("hostname", hostname);

                    System.out.println("appssoft: " + apps);
                    Connection con4 = databasecon.getconnection();
                    Statement st4 = con4.createStatement();
                    String sss4 = "select * from fraud where user='" + user + "' and  upload='" + apps + "'";
                    ResultSet rs4 = st4.executeQuery(sss4);
                    if (rs4.next()) {
                        String ct = rs4.getString("count");
                        System.out.println("count:" + ct);
                        int cnt = Integer.parseInt(ct);
                        if (cnt >= 6) {
                            
                            out.println("<script type=\"text/javascript\">");
                               out.println("alert('You are Blocked for Missusing the Application and You are Fraud Know......!');");
                               out.println("location='search.jsp';");
                               out.println("</script>"); 
                        } else {
                            Connection con3 = databasecon.getconnection();
                            Statement st2 = con3.createStatement();
                            String sss = "Update fraud set count=count+1 where upload='" + apps + "' and user='" + user + "' ";
                            String ass = "Update upload set count=count+1 where upload='" + apps + "' and type='exe' ";
                               //String sss = "update fraud set a.count= count+1, b.count=count+1 from fraud a, upload b where upload='" + apps + "' and b.upload =a.upload";
                            //String sss = "Update fraud  INNER JOIN upload  on (fraud.upload =upload.upload)  set  fraud. count=count+1 , upload.count=count+1 where  upload='" + apps + "' " ;
                            int rs2 = st2.executeUpdate(sss);
                            int rs3 = st2.executeUpdate(ass);
                            System.out.println("Download");
                            b = rs.getBlob(1);
                            String appssoft = null;
                            appssoft += ".doc";
                            byte[] ba = b.getBytes(1, (int) b.length());
                            response.setContentType("application/zip");
                            response.setHeader("Content-Disposition", "attachment;  filename=" + rs.getString(5));
                            OutputStream os = response.getOutputStream();
                            os.write(ba);
                            os.close();
                            ba = null;
                        }
                    } else {
                        System.out.println("user");
                        Connection con3 = databasecon.getconnection();
                        Statement st2 = con3.createStatement();
                        String sql2 = "insert into fraud values('" + uid + "','" + user + "','" + apps + "','" + count + "','" + ipAddress + "','" + hostname + "','" + strDateNew1 + "')";

                        int j = st2.executeUpdate(sql2);
                        System.out.println("insr");
                        System.out.println("Download");
                        b = rs.getBlob(1);
                        String appssoft = null;
                        appssoft += ".doc";
                        byte[] ba = b.getBytes(1, (int) b.length());
                        response.setContentType("application/zip");
                        response.setHeader("Content-Disposition", "attachment;  filename=" + rs.getString(5));
                        OutputStream os = response.getOutputStream();
                        os.write(ba);
                        os.close();
                        ba = null;
                    }


                } 
                else {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('CLICK SPAM IDENTIFIED......!');");
                    out.println("location='search.jsp';");
                    out.println("</script>"); 
                }
            } catch (Exception e) {
                System.out.println(e);
            }
                       }



        %>
    </body>
</html>