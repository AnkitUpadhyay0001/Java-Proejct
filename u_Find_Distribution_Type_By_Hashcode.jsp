<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ include file="connect.jsp" %>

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
      <h1 align="center" class="style2">Find Distribution Type By Hashcode</h1>
      <div class="mainbar">
        <div class="article1">
          <form name="s"  action="u_Find_Distribution_Type_By_Hashcode1.jsp" method="post" >
          <table>
            <tr>
              <td><label for="">Select Distribution Type with</label> </td>
              <td><select name="type" class="text">
                <option>---Select---</option>
                <option>Reduced Distribution Cost</option>
                <option>Increased Customer Satisfaction</option>
                </select>
              </td>
            </tr>
          </table>
        <p align="center"><input type="submit" value="Find Distribution Type" class="LOGIN" /></p>
        <p align="center"><a href="u_main.jsp">Back</a></p>
		  </form>
		</div>
  </div>
</div>
</body>
</html>