<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Login</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/droid_sans_400-droid_sans_700.font.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script language="javascript" type="text/javascript">      
function valid()
{
var na3=document.s.userid.value;
if(na3=="")

{
alert("Please Enter Name");
document.s.userid.focus();
return false;
}
else
{

}
var na4=document.s.pass.value;
if(na4=="")

{
alert("Please Enter Password");
document.s.pass.focus();
return false;
}


}
</script>
</head>
<body>
    <div class="main">
      <div class="header">
        <div class="logo">
          <h1><a href="index.html" class="style1">Effective transportation of organic crop goods in the urban smart city.</a></h1>
        </div>
        <div class="menu_nav">
          <ul>
            <li><a href="index.html"><span>Home</span></a></li>
            <li><a href="a_login.jsp"><span>Admin</span></a></li>
            <li><a href="u_login.jsp"><span>User</span></a></li>
          </ul>
        </div>  
      </div>
    </div>
      <div class="content">
        <h1 align="center">USER LOGIN</h1>		  
        <div class="mainbar">
            <div class="article1">
<form name="s" action="u_authentication.jsp" method="post" onSubmit="return valid()"  ons target="_top">  
            
    <table >
      <tr>
        <td> <label for="">Name</label> </td>
        <td><input type="text" class="text" name="userid" size="15" /></td>
      </tr>
      <tr>
        <td><label for="">Pasword</label></td>
        <td><input type="password" class="text" name="pass" size="15" /></td>
      </tr>
    </table>
<p align="center"><input type="submit" class="LOGIN" value="Login" name="B1" /></p>
<p align="center"><input type="reset" class="LOGIN" value="Reset" name="B2" /></p>
<p align="center">New User?<a href="u_register.jsp" class="style6"> Register Here</a></p>
</form>
            </div>
        </div>
      </div>
</body>
</html>
