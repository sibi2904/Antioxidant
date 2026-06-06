<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="database.db"%>
<%@ page  import="java.sql.*,java.util.*,java.io.*"%>
<%@ page import="java.io.*,java.util.*,javax.mail.*"%>
<%@ page import="javax.mail.internet.*,javax.activation.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String id[] = request.getParameterValues("id");
String sts = request.getParameter("sts");
System.out.println(id);
ResultSet rs = null;
try {
	if(sts.equalsIgnoreCase("Approved")){
	for(String cid:id) {
		System.out.println(sts);
		
	String s = "update sus_calc set  status='"+sts+"' where id='"+cid+"'";
	int r1 = db.getconnection().prepareStatement(s).executeUpdate();
	System.out.println("asasasasasasasa"+id);
	
	 String s1 = "select * from sus_calc where id='"+cid+"'";
	 rs=db.getconnection().createStatement().executeQuery(s1); 
    
	}
	}
	else{
   	 for(String cid:id) {
   		 
   		String s = "update sus_calc set  status='"+sts+"' where id='"+cid+"'";
   		int r1 = db.getconnection().prepareStatement(s).executeUpdate();
   		
		}
	}
	%>
<script>
alert("Report status checked successfully");
window.location="ad_viewsus.jsp";

</script>

<%
   	   	 
}
catch (Exception err) {

out.println("message not successfully sended"); // assume it’s a fail
} 


%>

</body>
</html>