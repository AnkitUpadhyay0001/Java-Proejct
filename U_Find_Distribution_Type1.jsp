<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>U_Find_Distribution_Type1</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-quicksand.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
</head>
<body>
  <div class="main">
    <div class="header">
      <div class="logo">
        <h1><a href="index.html" class="style1">Effective transportation of organic crop goods in the urban smart city.</a></h1>
      </div>
      <div class="menu_nav">
        <ul>
          <li><a href="u_profile.jsp"><span>View Profile</span></a></li>
          <li><a href="u_Upload_Datasets.jsp"><span>Upload Datasets</span></a></li>
          <li><a href="u_view_all_datasets.jsp"><span>View  Datasets</span></a></li>
          <li><a href="U_Find_Distribution_Type.jsp"><span>Find Distribution Type</span></a></li>
          <li><a href="u_Find_Distribution_Type_By_Hashcode.jsp"><span>Find Distribution Type By Hashcode</span></a></li>
          <li><a href="u_login.jsp"><span>Log Out</span></a></li>
        </ul>
      </div>  
    </div>
  <div class="content">
    <h2 align="center">Found Distribution Type ..!!! </h2>
    <div class="mainbar">
      <div class="article1">
					
					 <%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>
 <%@ page import ="java.security.Key" %>
 
 <%@ page import ="javax.crypto.Cipher" %> 
 
 <%@ page import ="java.math.BigInteger" %>
 
 <%@ page import ="javax.crypto.spec.SecretKeySpec" %>
 
 <%@ page import ="org.bouncycastle.util.encoders.Base64" %>
 
 <%@ page import ="java.security.MessageDigest,java.security.DigestInputStream" %>
 
 <%@ page import ="java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.io.BufferedInputStream" %>
 
					<%
String s1,s2,s3,s4,s5,s6,s7,s8,s9;
int i=0,count=0;
try 
{
 String RID=request.getParameter("RID");
 String Distributer=request.getParameter("Distributer");	
 String Agricultural_Products=request.getParameter("Agricultural_Products");
 String City=request.getParameter("City");	
 String Address=request.getParameter("Address");	
 String Locality=request.getParameter("Locality");
 String Locality_Verbose=request.getParameter("Locality_Verbose");	
 String Longitude=request.getParameter("Longitude");	
 String Latitude=request.getParameter("Latitude");
   
 
	String query="select * from dsdetails where rid='"+RID+"' "; 
	Statement st=connection.createStatement();
	ResultSet rs=st.executeQuery(query);
	while ( rs.next() )
	{
	
		
		s2=rs.getString(11);
				
			
		%>
											
							  
							   
							      <h2 align="center">
							        <%out.println(s2);%>
                    </h2>
                    <p align="center"><a href="U_Find_Distribution_Type.jsp">Back</a></p>
								
					<%
						
					}
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
          
		  </div>
        </div>
      </div>
</body>
</html>