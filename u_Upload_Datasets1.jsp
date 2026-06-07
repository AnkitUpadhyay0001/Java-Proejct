<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Upload Datasets</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/droid_sans_400-droid_sans_700.font.js"></script>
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
      <h1 align="center" class="style2">Datasets Uploaded Details !!! </h1>
      <div class="mainbar">
        <div class="article1">          		  		  
		  
		  <%@page import="java.util.*"%>
<%@ include file="connect.jsp"%>
<%@page
	import="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page
	import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream"%>
<%@ page
	import="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page
	import="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
 
 
    <%@ page import ="java.io.FileNotFoundException" %>  
    <%@ page import ="java.io.IOException" %>  
    <%@ page import ="java.util.Iterator" %>  
    <%@ page import ="java.util.ArrayList" %> 
    <%@ page import="org.apache.poi.xssf.usermodel.*" %>
    <%@ page import ="org.apache.poi.hssf.usermodel.HSSFCell" %>  
    <%@ page import ="org.apache.poi.hssf.usermodel.HSSFRow" %>  
    <%@ page import ="org.apache.poi.hssf.usermodel.HSSFSheet" %>  
    <%@ page import ="org.apache.poi.hssf.usermodel.HSSFWorkbook" %>  
    <%@ page import ="org.apache.poi.poifs.filesystem.POIFSFileSystem" %>
    <%@ page import="org.apache.poi.ss.usermodel.Cell" %>
    <%@ page import ="org.apache.poi.ss.usermodel.Row"%>
    <%@ page import="org.apache.poi.ss.usermodel.Sheet" %>
    <%@ page import="org.apache.poi.ss.usermodel.Workbook" %>
    <%@ page import ="org.apache.poi.xssf.usermodel.XSSFWorkbook" %>
    <%@ page import="com.oreilly.servlet.MultipartRequest" %>
	
	
 
	
    <%
    try{
	
   	    String fname=request.getParameter("fname");
				
		String sql="delete from dsdetails";
		Statement stmt = connection.createStatement();
		stmt.executeUpdate(sql);	
		
	   String RID,Distributer,Agricultural_Products,City,Address,Locality,Locality_Verbose,Longitude,Latitude,Distributeion_Type;
       connection.setAutoCommit(false);
       PreparedStatement pstm = null ;
       FileInputStream input = new FileInputStream(getServletContext().getRealPath("/")+"//"+fname);
	  
	  
       POIFSFileSystem fs = new POIFSFileSystem(input); //creating a new poi reference to the given excel file
       HSSFWorkbook wb = new HSSFWorkbook(fs);
       HSSFSheet sheet = wb.getSheetAt(0);
       Row row;
       Statement st=connection.createStatement();
       for(int i=1; i<=sheet.getLastRowNum(); i++){  //points to the starting of excel i.e excel first row
           row = (Row) sheet.getRow(i);  //sheet number
 
				 if( row.getCell(0)==null) { RID = "0";}  //suppose excel cell is empty then its set to 0 the variable
                  else RID = row.getCell(0).toString();   //else copies cell data to name variable
				  
                  if( row.getCell(1)==null) { Distributer = "0";}  //suppose excel cell is empty then its set to 0 the variable
                  else Distributer = row.getCell(1).toString();   //else copies cell data to name variable
				  
				  if( row.getCell(2)==null) { Agricultural_Products = "0";}
				  else Agricultural_Products = row.getCell(2).toString();
				  
				   if( row.getCell(3)==null) { City = "0";}  
                  else City = row.getCell(3).toString();   
				  
				  if( row.getCell(4)==null) { Address = "0";}
				  else Address= row.getCell(4).toString();
				  
				  if( row.getCell(5)==null) { Locality= "0";}
				  else Locality = row.getCell(5).toString();
				  
				  if( row.getCell(6)==null) { Locality_Verbose = "0";}
				  else Locality_Verbose = row.getCell(6).toString();
				  
				  if( row.getCell(7)==null) { Longitude = "0";}
				  else Longitude= row.getCell(7).toString();
				  
				  if( row.getCell(8)==null) {Latitude= "0";}
				  else Latitude= row.getCell(8).toString();
				  
				   if( row.getCell(9)==null) {Distributeion_Type= "0";}
				  else Distributeion_Type= row.getCell(9).toString();
				  
				 
				 
				 			  
				    String filename="filename.txt";
      				PrintStream p = new PrintStream(new FileOutputStream(filename));
					p.print(new String(Distributeion_Type));
			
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
					String h1 = bi1.toString(16);
					
					
			    Statement stss=connection.createStatement();
			
				stss.executeUpdate("insert into dsdetails 		(RID,Distributer,Agricultural_Products,City,Address,Locality,Locality_Verbose,Longitude,Latitude,Distributeion_Type,hcode) values ('"+RID+"','"+Distributer+"','"+Agricultural_Products+"','"+City+"','"+Address+"','"+Locality+"','"+Locality_Verbose+"','"+Longitude+"','"+Latitude+"','"+Distributeion_Type+"','"+h1+"') "); 
			
				
       }
       connection.commit();
       pstm.close();
       connection.close();
       input.close();
 
   }catch(Exception e){
       
   }
 
 
%>
		  <h2>Datasets Imported Successfully !!!</h2
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		  
		 ><p align="center"><a href="u_main.jsp" class="style9 style6">Back</a></p>
        </div>
      </div>
</div>
</body>
</html>
