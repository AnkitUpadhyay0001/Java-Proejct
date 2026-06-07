<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">

<%@ include file="connect.jsp" %>
<%@ page import="java.io.*"%>
<%@ page import="java.util.*" %>
<%@ page import="java.util.Date" %>
<%@ page import="com.oreilly.servlet.*"%>
<%@ page import ="java.text.SimpleDateFormat" %>
<%@ page import ="javax.crypto.Cipher" %>
<%@ page import ="javax.crypto.spec.SecretKeySpec" %>
<%@ page import ="java.security.KeyPairGenerator,java.security.KeyPair,java.security.Key" %>
<%@ page import ="org.bouncycastle.util.encoders.Base64" %>

<head>
<title>User Main</title>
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
    <div class="slider">
      <h2 align="left" style="font-size:72px; margin-top:150px; margin-left: 100px;">WELCOME USER <span class="style8"><%=application.getAttribute("user")%></span></h2>
    </div>

</body>
</html>
          