<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import = "java.io.*" %>
<%@ page import = "java.io.*, java.util.*,java.sql.*"%>
<%@ page isELIgnored="false"%>
<%@page import="database.db"%>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="fonts/icomoon/style.css">
    <link rel="stylesheet" href="css6/owl.carousel.min.css">
    <link rel="stylesheet" href="css6/bootstrap.min.css">
    <link rel="stylesheet" href="css6/style.css">
    <title>view anqa register</title>
  </head>
  <style>
body {
background-image: url("images/olive.jpg");
background-repeat: no-repeat, repeat;
background-size: cover;
}
</style>
  <body>
  <div class="content">
     <div class="container">
      <h2 class="mb-5" style='color:white;'>VIEW ANTIOXIDANT QA REGISTER</h2>
      <a href="ad_pg.jsp" class="btn btn-warning">HOME</a>
      <form action="ad_anqareg.jsp"  method="post">
      <div class="table-responsive" style='height:300px;'>

        <table class="table custom-table">
          <thead>
            <tr style='color:white;'>
              <th scope="col">
                <label class="control control--checkbox">
                  <input type="checkbox" class="js-check-all"/>
                  <div class="control__indicator"></div>
                </label>
              </th>
              <th scope="col">ID</th>
              <th scope="col">NAME</th>
              <th scope="col">EMAIL</th>
              <th scope="col">PASSWORD</th>
              <th scope="col">MOBILE NUMBER</th>
              <th scope="col">ADDRESS</th>
              <th scope="col">STATUS</th> 
            </tr>
          </thead>
          <tbody>
           <%
          ResultSet rs1=null;
          try{
			  String qry2 = "Select * from anqa_reg";
		      rs1 = db.getconnection().createStatement().executeQuery(qry2);
		    	while(rs1.next())
		    	{
		    		String sts=rs1.getString(7);
		    		if(sts.equalsIgnoreCase("Requested")){  
          %>
            <tr>
              <th scope="row">
                <label class="control control--checkbox">
                  <input type="checkbox" name="id" value="<%=rs1.getString(1)%>"/>
                  <div class="control__indicator"></div>
                </label>
              </th>
              <td><%=rs1.getString(1)%></td>
              <td><%=rs1.getString(2)%></td>
              <td><%=rs1.getString(3)%></td>
              <td><%=rs1.getString(4)%></td> 
              <td><%=rs1.getString(5)%></td>
              <td><%=rs1.getString(6)%></td>
              <td><%=rs1.getString(7)%></td>
              </tr>
                  <%                  }
                              }			
					   		} catch (SQLException e) {
					
					e.printStackTrace();
				}	
				%>      
          </tbody>
        </table>
      </div>
    </div>
 <button value="Accepted" name="sts" class="btn btn-primary" style='background-color:green;color:white;border:none;padding:7px 7px;margin-left:50%;font-family:normal;'>ACCEPT</button><br>
<br><button value="Reject" name="sts" class="btn btn-primary" style='background-color:red;color:white;border:none;padding:7px 7px;margin-left:50%;font-family:normal;'>REJECT</button>  
  </form>
  </div>
    <script src="js6/jquery-3.3.1.min.js"></script>
    <script src="js6/popper.min.js"></script>
    <script src="js6/bootstrap.min.js"></script>
    <script src="js6/main.js"></script>
  </body>
</html>