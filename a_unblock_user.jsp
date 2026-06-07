<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>UnBlock Requests</title>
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
  <body>
    <div class="main">
      <div class="header">
        <div class="logo">
          <h1><a href="index.html" class="style1">Effective transportation of organic crop goods in the urban smart city.</a></h1>
        </div>
        <div class="menu_nav">
          <ul>
            <li><a href="a_main.jsp"><span>Home</span></a></li>
            <li class="dropdown">
              <a href="javascript:void(0)" class="dropbtn">View</a>
              <ul align="justify" class="dropdown-content">
                  <li><a href="a_all_users.jsp" >View All Users and Authorise</a></li>
                  <li><a href="a_view_all_datasets.jsp">View All Datasets </a></li>
                  <li><a href="a_view_all_datasets_by_chain.jsp">View All Datasets By Distribution Chain </a></li>
                  <li><a href="a_view_distribution_tyep_results.jsp">View Distribution Tyep Results in Chart</a></li>
                  <li><a href="a_view_distributor_results.jsp">View Distributor Name Results in Chart</a></li>
                  <li><a href="a_view_distribution_city_results.jsp">View Distribution City Results</a></li>
                </ul>
          </li>
            <li><a href="a_login.jsp"><span>Logout</span></a></li>
          </ul>
        </div>  
      </div>
  <div class="content">
    <h1 align="center" class="style2">VIEW ALL UNBLOCK USER REQUESTS AND UNBLOCK</h1>
    <div class="mainbar">
        <div class="article">

<table width="623" border="1" align="center"  cellpadding="0" cellspacing="0">
        <tr>
          <td  width="35" height="45" align="center" valign="middle" bgcolor="#95c234" style="color: #a52a2a;"><div align="center" class="style25 style15 style16 style10 style6 style14">Id</div></td>
          <td  width="111" height="45" align="center" valign="middle" bgcolor="#95c234" style="color: #a52a2a;"><div align="center" class="style25 style15 style16 style10 style6 style14">User Name</div></td>
          <td  width="153" align="center" valign="middle" bgcolor="#95c234" style="color: #a52a2a;"><div align="center" class="style25 style15 style16 style10 style6 style14">Requested Date
          </div></td>
		  <td  width="148" align="center" valign="middle" bgcolor="#95c234" style="color: #a52a2a;"><div align="center" class="style25 style15 style16 style10 style6 style14">Response Date</div></td>
		  <td  width="107" align="center" valign="middle" bgcolor="#95c234" style="color: #a52a2a;"><div align="center" class="style25 style15 style16 style10 style6 style14"> Status </div></td>
        </tr>
		
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>
        <%
					    
						String s1,s2,s3,s4,s5,s6;
						int i=0,j=1;
						try 
						{
								
								Statement stmt1=connection.createStatement();
								String strQuery1 = "select * from unblock_req ";
								ResultSet rs1 = stmt1.executeQuery(strQuery1);
												
								
					   			while ( rs1.next() )
								{
										 i=rs1.getInt(1);
										s2=rs1.getString(2);//rfrom
										s3=rs1.getString(3);
										s4=rs1.getString(4);//tn
										s5=rs1.getString(5);


					%>
        <tr>
                <p>&nbsp; </p>
          <td height="62" align="center"  valign="middle"><div align="center" class="style5 style26 style16 style12 style15">&nbsp;</p>
                <%out.println(j);%>
                <p>&nbsp; </p>
              </div></td>
          
			  
		  
		  
          <td height="62" align="center"  valign="middle"><div align="center" class="style5 style26 style16 style12 style15">&nbsp;</p>
                <a href="a_user_profile.jsp?type1=<%=s2%>&type=<%="six"%>"><%=s2%></a>
                <p>&nbsp; </p>
              </div></td>
		  
		  
		  <td height="62" align="center"  valign="middle"><div align="center" class="style5 style26 style16 style12 style15">&nbsp;</p>
		  <%out.println(s4);%>
              <p>&nbsp; </p>
              </div></td>
			  
		  <td height="62" align="center"  valign="middle"><div align="center" class="style5 style26 style16 style12 style15">&nbsp;</p>
		  <%out.println(s5);%>
              <p>&nbsp; </p>
              </div></td>
			  
		   <%
						if(s3.equalsIgnoreCase("Requested"))
						{
						
						%>
              <td  width="107" valign="baseline" height="62" style="color:#000000;"align="center"><div align="center" class="style22 style4 style8 style12 style15">
                  <p>&nbsp;</p>
                <a href="a_unblock_user1.jsp?id=<%=i%>&user=<%=s2%>" class="style8">Requested</a> </div></td>
              <%
						}
						else
						{
						%>
              <td width="55" height="62"  valign="baseline"><p class="style22 style4 style8 style12 style15">&nbsp;</p>
                <div align="center" class="style22 style4 style8 style12 style15">
                    <%out.println(s3);%>
                </div></td>
              <%
						}
						%>
            </tr>
        
		<%
                
				                
				j=j+1;

						}
				
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
  </table>		  
		  <p align="center"><a href="a_main.jsp">Back</a></p>
        </div>
      </div>
      </div>
</body>
</html>
