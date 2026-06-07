<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ include file="connect.jsp" %>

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
    <h2 align="center">Find Distribution Type ..!!! </h2>
    <div class="mainbar">
      <div class="article">
        <form name="s"  action="U_Find_Distribution_Type1.jsp" method="post" >
          <table>
            <tr>
              <td><label for="">Enter RID Number</label> </td>
              <td><input name="RID" class="text" type="text" value="" /></td>
            </tr>
            <tr>
              <td><label for="">Enter Distributer</label></td>
              <td><input type="text" class="text" name="Distributer" /></td>
            </tr>
            <tr>
              <td><label for="">Enter Agricultural_Products </label></td>
              <td><input name="Agricultural_Products" class="text" type="text" value="" /></td>
          </tr>
          <tr>
            <td><label for="">Enter City</label></td>
            <td><input name="City" class="text" type="text" value="" /></td>
          </tr>
          <tr>
            <td><label for="">Enter Address</label> </td>
            <td><input type="text" class="text" name="Address" /></td>
          </tr>
          <tr>
            <td><label for="">Enter Locality</label> </td>
            <td><input type="text" class="text" name="Locality" /></td>
          </tr>
          <tr>
            <td><label for="">Enter Locality_Verbose</label></td>
            <td><input type="text" class="text" name="Locality_Verbose" /></td>
          </tr>
          <tr>
            <td><label for="">Enter Longitude</label></td>
            <td><input type="text" class="text" name="Longitude" /></td>
          </tr>
          <tr>
            <td><label for="">Enter Latitude</label> </td>
            <td><input type="text" class="text" name="Latitude" /></td>
          </tr>
       </table>
       <p align="center"><input name="submit" type="submit" class="LOGIN" value="Find Distribution Type"/></p>
       <p align="center"><a href="u_main.jsp">Back</a></p>
      </form>
		</div>
  </div>
</div>
</body>
</html>