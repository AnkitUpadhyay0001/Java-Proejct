<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Register</title>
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
alert("Please Enter User Name");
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

var na6=document.s.email.value;
if(na6=="")

{
alert("Please Enter the Email");
document.s.email.focus();
return false;
}

if (na6.indexOf("@", 0) < 0)
{
alert("Please enter a valid e-mail address.");
document.s.T3.focus();
return false;
}

if (na6.indexOf(".", 0) < 0)
{
alert("Please enter a valid e-mail address.");
document.s.T3.focus();
return false;
}	


var na7=document.s.mobile.value;
if(na7.length!=10)

{
alert("Please Enter Valid Mobile number or Enter 10 Digit number");
document.s.mobile.focus();
return false;
}

if(na7=="")

{
alert("Please Enter  Mobile number");
document.s.mobile.focus();
return false;
}


var na5=document.s.location.value;
if(na5=="")

{
alert("Please Enter Your location");
document.s.location.focus();
return false;
}

var dob=document.s.dob.value;
if(dob=="")

{
alert("please Enter Your Date Of Birth");
document.s.dob.focus();
return false;
}

var na9=document.s.gender.value;
if(na9=="--Select--")

{
alert("Please Enter Your Gender");
document.s.gender.focus();
return false;
}

var na10=document.s.pincode.value;
if(na10=="")

{
alert("please Enter Your Pincode");
document.s.pincode.focus();
return false;
}

var na11=document.s.pic.value;
if(na11=="")

{
alert("please Select Picture");
document.s.pic.focus();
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
    <h1 align="center">USER REGISTRATION</h1>		  
    <div class="mainbar">
      <div class="article">		  
        <form name="s" action="u_RegIns.jsp" method="post" enctype="multipart/form-data" onSubmit="return valid()"  ons target="_top">
		      <table>
            <tr>
              <td><label for="name">User Name (required)</label></td>
              <td><input id="name" name="userid" class="text" /></td>
            </tr>
            <tr>
              <td><label for="password">Password (required)</label></td>
              <td><input type="password" id="password" name="pass" class="text" /></td>
            </tr>
            <tr>
              <td><label for="email">Email Address (required)</label></td>
              <td><input id="email" name="email" class="text" /></td>
            </tr>
            <tr>
              <td><label for="mobile">Mobile Number (required)</label></td>
              <td><input id="mobile" name="mobile" class="text" /></td>
            </tr>
            <tr>
              <td><label for="address">Your Address</label></td>
              <td><textarea name="address" class="text" cols="50" id="address"></textarea></td>
            </tr>
            <tr>
              <td><label for="dob">Date of Birth (required)</label></td>
              <td><input id="dob" name="dob" class="text" /></td>
            </tr>
            <tr>
              <td><label for="gender">Select Gender (required)</td>
                <td><select id="s1" name="gender" class="text">
                  <option>-Select-</option>
                  <option>Male</option>
                  <option>Female</option>
                </select></td>
            </tr>
            <tr>
              <td><label for="pincode">Enter Pincode (required)</label></td>
              <td><input id="pincode" name="pincode" class="text" /></td>
            </tr>
            <tr>
              <td><label for="location">Enter Location (required)</label></td>
              <td><input id="loc" name="location" class="text" /></td>
            </tr>
            <tr>
              <td><label for="pic">Select Profile Picture (required)</label></td>
              <td><input type="file" id="pic" name="pic" class="text" /></td>
            </tr>
          </table>
          <p align="center"><input name="submit" type="submit" class="LOGIN" value="REGISTER" /></p>
          <p align="center"><a href="u_login.jsp">Back</a></p>
        </form>
      </div>
    </div>
  </div>
</body>
</html>
