<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import = "java.io.*" %>
<%@ page import = "java.io.*, java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Antioxidant Isolation Upload</title>
<link href="css5/bootstrap.css" rel='stylesheet' type='text/css' />
<!-- Custom Theme files -->
<link href="css5/style.css" rel="stylesheet" type="text/css" media="all" />
<!-- Custom Theme files -->
<script src="js5/jquery.min.js"></script>
<!-- Custom Theme files -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="keywords" content="File Upload Widget Responsive web template, Bootstrap Web Templates, Flat Web Templates, Andriod Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, Sony Ericsson, Motorola web design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>

</head>
 <style>
body{
background-image: url("images/d1.jpg");
background-repeat: no-repeat, repeat;
background-size: 1500px 900px;
}
</style>
<body>
<br><a href="an_pg.jsp" style='background:white;text-decoration:none;padding:10px 10px;font-family:normal;font-weight:bold;'>BACK</a>
<h1 style='color:black;'>ANTIOXIDANT UPLOAD</h1>
<div class="upload">
			
		<div class="login-form">
		    	<form action="an_upload" method="post" enctype="multipart/form-data">
				<div id="drop">
				<a style='margin-left:38%;'>UPLOAD</a>
				<input type="file" name="file" multiple />	
						    
			</div>
           <div>
             <input type="submit" value="SUBMIT" style='margin-left:35%;'/>
           </div>
          
					<!-- <br><a href="cl_requirement.jsp" style='text-decoration:none;padding:10px 10px;font-family:normal;font-weight:bold;margin-left:35%;'>REQUIREMENT</a> -->
			</form>
		</div>
			
	<!-- JavaScript Includes -->
		<script src="js5/jquery.knob.js"></script>
	<!-- JavaScript Includes -->

	<!-- jQuery File Upload Dependencies -->
		<script src="js5/jquery.ui.widget.js"></script>
		<script src="js5/jquery.iframe-transport.js"></script>
		<script src="js5/jquery.fileupload.js"></script>
	<!-- jQuery File Upload Dependencies -->
		
	<!-- Main JavaScript file -->
		<script src="js5/script.js"></script>
	<!-- Main JavaScript file -->
	
</div>

<div class="footer">
    <!--  <p>Copyright &copy; 2015 File Upload Widget. All Rights Reserved | Design by <a href="http://w3layouts.com">W3layouts</a></p> -->
</div>
	
</body>
</html>