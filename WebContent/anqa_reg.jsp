<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import = "java.io.*" %>
<%@ page import = "java.io.*, java.util.*"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="utf-8">
		<title>Register</title>
		<meta name="viewport" content="width=device-width, initial-scale=1.0">

		<!-- LINEARICONS -->
		<link rel="stylesheet" href="fonts/linearicons/style.css">
		
		<!-- STYLE CSS -->
		<link rel="stylesheet" href="css1/style.css">
	</head>
	<body>
		<div class="wrapper">
			<div class="inner">
				<img src="images/image-1.png" alt="" class="image-1">
				<a href="anqa_log.jsp">BACK</a>
				<form action="anqa_reg" method="post">
					<h3>New Account</h3>
					<div class="form-holder">
						<span class="lnr lnr-user"></span>
						<input type="text" name="name" class="form-control" placeholder="Username" required="required">
					</div>
					<div class="form-holder">
						<span class="lnr lnr-phone-handset"></span>
						<input type="email" name="email" class="form-control" placeholder="Email" required="required">
					</div>
					<div class="form-holder">
						<span class="lnr lnr-lock"></span>
						<input type="tel" name="mob" class="form-control" pattern="[6789][0-9]{9}" placeholder="Mobile Number" required="required">
					</div>
					<div class="form-holder">
						<span class="lnr lnr-lock"></span>
						<input type="text" name="add" class="form-control" placeholder="Address" required="required">
					</div>
					<button>
						<span>Register</span>
					</button>
				</form>
				<img src="images/image-2.png" alt="" class="image-2">
			</div>
			
		</div>
		
		<script src="js1/jquery-3.3.1.min.js"></script>
		<script src="js1/main.js"></script>
	</body><!-- This templates was made by Colorlib (https://colorlib.com) -->
</html>