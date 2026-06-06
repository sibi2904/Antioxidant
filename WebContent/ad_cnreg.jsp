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
	if(sts.equalsIgnoreCase("Accepted")){
	for(String cid:id) {
		System.out.println(sts);	
	String s = "update cn_reg set  sts='"+sts+"' where id='"+cid+"'";
	int r1 = db.getconnection().prepareStatement(s).executeUpdate();
	System.out.println("asasasasasasasa"+id);
	
	 String s1 = "select * from cn_reg where id='"+cid+"'";
	 rs=db.getconnection().createStatement().executeQuery(s1); 
    
        while (rs.next()){
    	// String id1 = rs.getString(1);
    	String email = rs.getString(3);
		String pw = rs.getString(4);     

		String fname = "status";

		String message1="Your Profile Accepted Successfully";

		String host="", user="", pass="";

		host ="smtp.gmail.com"; //"smtp.gmail.com";

		user ="sibi.palanisamy294@gmail.com"; //"YourEmailId@gmail.com" // email id to send the emails

		pass ="qgiugsqmnowzvkrs"; //Your gmail password

		String SSL_FACTORY = "javax.net.ssl.SSLSocketFactory";

		String to = "sibi.palanisamy294@gmail.com"; // out going email id


		String from = "sibi.palanisamy294@gmail.com"; //Email id of the recipient
		     
		String subject="Registration process";
		//String subject ="welcome";

		String messageText =message1;


		//session.setAttribute("emailid",emailid);
		boolean sessionDebug = true;

		Properties props = System.getProperties();
		props.put("mail.host", host);
		props.put("mail.transport.protocol.", "smtp");
		props.put("mail.smtp.auth", "true");
		props.put("mail.smtp.", "true");
		props.put("mail.smtp.port", "465");
		props.put("mail.smtp.socketFactory.fallback", "false");
		props.put("mail.smtp.socketFactory.class", SSL_FACTORY);
		Session mailSession = Session.getDefaultInstance(props, null);
		mailSession.setDebug(sessionDebug);
		Message msg = new MimeMessage(mailSession);
		msg.setFrom(new InternetAddress(from));
		InternetAddress[] address = {new InternetAddress(to)};
		msg.setRecipients(Message.RecipientType.TO, address);
		msg.setSubject(subject);
		MimeBodyPart messageBodyPart = new MimeBodyPart();

		Multipart multipart = new MimeMultipart();

		MimeBodyPart attachmentPart = new MimeBodyPart();

		MimeBodyPart textPart = new MimeBodyPart();


		textPart.setText("Your registration has been accepted successfully. Your password is:'"+pw+"'");
		multipart.addBodyPart(textPart);
		msg.setContent(multipart);
		 // use setText if you want to send text
		Transport transport = mailSession.getTransport("smtp");
		transport.connect(host, user, pass);

			
		transport.sendMessage(msg, msg.getAllRecipients());
		transport.close();
		     }
     
	}
	}
	else{
   	 for(String cid:id) {
   		 
   		String s = "update cn_reg set  sts='"+sts+"' where id='"+cid+"'";
   		int r1 = db.getconnection().prepareStatement(s).executeUpdate();
   		System.out.println("asasasasasasasa"+id);
			
   		String fname = "Status";

   		String message1="Your Profile Accepted Successfully";

   		String host="", user="", pass="";

   		host ="smtp.gmail.com"; //"smtp.gmail.com";

   		user ="meenakshisundaram.r.surya@gmail.com"; //"YourEmailId@gmail.com" // email id to send the emails

   		pass ="mkpbsbzfkigwqsgn"; //Your gmail password

   		String SSL_FACTORY = "javax.net.ssl.SSLSocketFactory";

   		String to = "meenakshisundaram.r.surya@gmail.com"; // out going email id


   		String from = "meenakshisundaram.r.surya@gmail.com"; //Email id of the recipient
   		     
   		String subject="Registration process";
   		//String subject ="welcome";

   		String messageText =message1;


   		//session.setAttribute("emailid",emailid);
   		boolean sessionDebug = true;

   		Properties props = System.getProperties();
   		props.put("mail.host", host);
   		props.put("mail.transport.protocol.", "smtp");
   		props.put("mail.smtp.auth", "true");
   		props.put("mail.smtp.", "true");
   		props.put("mail.smtp.port", "465");
   		props.put("mail.smtp.socketFactory.fallback", "false");
   		props.put("mail.smtp.socketFactory.class", SSL_FACTORY);
   		Session mailSession = Session.getDefaultInstance(props, null);
   		mailSession.setDebug(sessionDebug);
   		Message msg = new MimeMessage(mailSession);
   		msg.setFrom(new InternetAddress(from));
   		InternetAddress[] address = {new InternetAddress(to)};
   		msg.setRecipients(Message.RecipientType.TO, address);
   		msg.setSubject(subject);
   		MimeBodyPart messageBodyPart = new MimeBodyPart();

   		Multipart multipart = new MimeMultipart();

   		MimeBodyPart attachmentPart = new MimeBodyPart();

   		MimeBodyPart textPart = new MimeBodyPart();


   		textPart.setText("Your registration has been Cancel");
   		multipart.addBodyPart(textPart);
   		msg.setContent(multipart);
   		 // use setText if you want to send text
   		Transport transport = mailSession.getTransport("smtp");
   		transport.connect(host, user, pass);
 		transport.sendMessage(msg, msg.getAllRecipients());
   		transport.close();
		}
	}
	%>
<script>
alert("Registration checked successfully");
window.location="ad_viewcnreg.jsp";

</script>

<%
   	   	 
}
catch (Exception err) {

out.println("message not successfully sended"); // assume it’s a fail
} 


%>

</body>
</html>