
<%@ include file="connect.jsp"%>

<%
try
{
	 String query="select count(Distributeion_Type),Distributeion_Type from dsdetails group by Distributeion_Type";
	 Statement st=connection.createStatement();
	 ResultSet rs=st.executeQuery(query);
					
%>

<html>
<head>
<title>Account Type Results</title>
<script type="text/javascript" src="sources/jscharts.js"></script>
</head>
<body>
<div id="graph">Loading graph...</div>
<script type="text/javascript">
var myData=new Array();
var colors=[];

<%
	int i=0,count=0,count1=0,s2=0;
	String s1;

	while(rs.next())
	{
	  s1=rs.getString(2);
	  s2=rs.getInt(1);
	 
	%>
	
	myData["<%=i%>"]=["<%= s1%>",<%= s2%>];
        
	<%
	count=0;
	                
	i++;
	}                
					
	
	
	
	%>
	
	var myChart = new JSChart('graph', 'bar');
	myChart.setDataArray(myData);
	myChart.setBarColor('#a52a2a');
	myChart.setBarOpacity(0.8);
	myChart.setBarBorderColor('#000');
	myChart.setBarValues(true);
	myChart.setTitleColor('#000');
	myChart.setAxisColor('#000');
	myChart.setAxisValuesColor('#000');
	myChart.setSize(400,350);
	myChart.draw();
	
</script>

</body>
</html>
<%
}
catch(Exception e)
{
e.printStackTrace();
}
%>

