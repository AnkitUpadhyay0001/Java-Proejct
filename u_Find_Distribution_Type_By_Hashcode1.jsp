<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>View Distribution Type</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-quicksand.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<style>
  /* Make article1 take full viewport height and allow scrolling */
  .article {
    height: 100vh; /* 100% of the viewport height */
    overflow-y: auto; /* Enables vertical scrolling if content overflows */
    padding: 20px;
    font-size: 18px;
  }

  /* Make the table inside article1 more readable */
  table {
    width: 100%;
    border-collapse: collapse;
  }

  table td {
    padding: 12px;
    border: 1px solid #ddd;
    text-align: center;
  }
</style>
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
    <h2 align="center">Distribution Type Results By HashCode!!! </h2>
    <p align="center"><a href="u_Find_Distribution_Type_By_Hashcode1.jsp"></a></p>
    <div class="mainbar">
      <div class="article">
					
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
 
        <table>
          <tr>
          <td  bgcolor="#95c234" style="color: #a52a2a;"> Reading Number</td>
			   <td bgcolor="#95c234" style="color: #a52a2a;">Distributor</td>
			    <td bgcolor="#95c234" style="color: #a52a2a;">Agricultural_Products</td>
              <td bgcolor="#95c234" style="color: #a52a2a;">Distribution  Type</td>
        </tr>
 
 
 
					<%
String s1,s2,s3,s4,s5,s6,s7,s8,s9;
int i=0,count=0;
try 
{

   String Type=request.getParameter("type");
  out.print(Type);
  
 
  
   					 String filename="filename.txt";
      				PrintStream p = new PrintStream(new FileOutputStream(filename));
					p.print(new String(Type));
			
					MessageDigest md = MessageDigest.getInstance("SHA1");
					FileInputStream fis11 = new FileInputStream(filename);
					DigestInputStream dis1 = new DigestInputStream(fis11, md);
					BufferedInputStream bis1 = new BufferedInputStream(dis1);
					//Read the bis so SHA1 is auto calculated at dis
					while (true) {
						int b1 = bis1.read();
						if (b1 == -1)
							break;
					}
 
					BigInteger bi1 = new BigInteger(md.digest());
					String spl1 = bi1.toString();
					String h1= bi1.toString(16);
					
				
  
 
	String query="select * from dsdetails where Distributeion_Type='"+Type+"' "; 
	Statement st=connection.createStatement();
	ResultSet rs=st.executeQuery(query);
	while ( rs.next() )
	{
	
		s1=rs.getString(2);
		s3=rs.getString(3);
		s4=rs.getString(4);
		s2=rs.getString(11);
				
			
		%>
					
							 <tr>
			  
              <td  width="94" height="60" align="center" valign="middle" >
                <%out.println(s1);%>
              </td>
			   <td  width="79" height="60" align="center" valign="middle">
                <%out.println(s3);%>
              </td>
			   <td  width="189" height="60" align="center" valign="middle">
                <%out.println(s4);%>
              </td>
              <td  width="155" height="60" align="center" valign="middle">
                <%out.println(s2);%>
              </td>
            </tr>
					<%
						
					}
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
</table>
          
		  </div>
        </div>
      </div>
</body>
</html>