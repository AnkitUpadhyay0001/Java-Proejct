<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Profile</title>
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
    <h1 align="center" class="style2">User PROFILE</h1>
    <div class="mainbar">
        <div class="article">
<table width="547" border="1.5" align="center"  cellpadding="0" cellspacing="0"  >

        <%@ include file="connect.jsp" %>
        <%@ page import="org.bouncycastle.util.encoders.Base64"%>
        <%
						
						String user=(String )request.getParameter("type1");
						
						String s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,s11,s12;
						int i=0;
						try 
						{
						   	String query="select * from user where name='"+user+"'"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() )
					   		{
								i=rs.getInt(1);
								s2=rs.getString(2);//name
								s4=rs.getString(4);//email
								s5=rs.getString(5);
								s6=rs.getString(6);
								s7=rs.getString(7);//dob
								s8=rs.getString(8);
								s9=rs.getString(9);
								s10=rs.getString(10);//loc
								s11=rs.getString(11);//image
								s12=rs.getString(12);
								
								
								
								
								
					%>
          <p align="center"><input  name="image" type="image" src="u_Pic.jsp?id=<%=i%>" style="width:200px; height:200px;"></p>
        
        <tr>
          <td  width="145" height="40" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>Name</strong></div></td>
          <td  width="164" valign="middle" height="40" style="color:#000000;"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s2);%>
          </div></td>
        </tr>
		<tr>
          <td  width="145" height="40" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>E-Mail</strong></div></td>
          <td  width="164" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s4);%>
          </div></td>
        </tr>
        <tr>
          <td  width="145" height="40" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>Mobile</strong></div></td>
          <td  width="164" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s5);%>
          </div></td>
        </tr>
        <tr>
          <td  width="145" height="40" align="left" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>Location</strong></div></td>
          <td  width="164" align="left" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s10);%>
          </div></td>
        </tr>
        <tr>
          <td  width="145" height="40" align="left" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>Date of Birth</strong></div></td>
          <td  width="164" align="left" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s7);%>
          </div></td>
        </tr>
         <tr>
          <td  width="145" height="40" align="left" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>Address</strong></div></td>
          <td  width="164" align="left" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s6);%>
          </div></td>
        </tr>
		<tr>
          <td  width="145" height="40" align="left" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>Gender</strong></div></td>
          <td  width="164" align="left" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s8);%>
          </div></td>
        </tr>
		<tr>
          <td  width="145" height="40" align="left" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style4 style5 style6 style9 style12 style13" style="margin-left:20px;"><strong>Pincode</strong></div></td>
          <td  width="164" align="left" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s9);%>
          </div></td>
        </tr>
		
		<tr>
          <td  width="145" height="40" align="left" valign="middle" bgcolor="#95c234" style="color: brown;"><div align="left" class="style14 style15 style20 style9 style4 style5 style6 style12 style13" style="margin-left:20px;"><strong>Status</strong></div></td>
          <td  width="164" align="left" valign="middle" height="40"><div align="left" class="style23 style6 style11 style12 style13" style="margin-left:20px;">
            <%out.println(s12);%>
          </div></td>
        </tr>
        <%
						}
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
      </table>

		  <p align="center"><a href="u_recommeded_to_u.jsp">Back</a></p>
        </div>
      </div>
      </div>
</body>
</html>
