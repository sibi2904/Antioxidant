<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import = "java.io.*" %>
<%@ page import = "java.io.*, java.util.*,java.sql.*"%>
<%@ page isELIgnored="false"%>
<%@page import="database.db"%>
<!doctype html>
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="fonts/icomoon/style.css">
    <link rel="stylesheet" href="css6/owl.carousel.min.css">
    <link rel="stylesheet" href="css6/bootstrap.min.css">
    <link rel="stylesheet" href="css6/style.css">
    <title>view data</title>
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
      <h2 class="mb-5" style='color:white;'>VIEW ANTIOXIDANT ISOLATION RESULT</h2>
      <a href="ad_pg.jsp" class="btn btn-warning">HOME</a>
       <form action="ad_anreport.jsp"  method="post">
      <div class="table-responsive" style='height:450px;'>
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
              <th scope="col">PH</th>
              <th scope="col">MOISTURE CONTENT</th>
              <th scope="col">ANTIOXIDANT CONTENT</th>
               <th scope="col">FREE FATTY ACID</th>
              <th scope="col">TOTAL PHENOLIC COMPOUND</th>
              <th scope="col">PROTEIN CONTENT</th>
              <th scope="col">CARBOHYDRATE CONTENT</th>
              <th scope="col">TOTAL NITROGEN CONTENT</th>
              <th scope="col">TOTAL ORGANIC CARBON</th>
              <th scope="col">STATUS</th>              
              <th scope="col">ISOLATION ACTION</th> 
              <!-- <th scope="col">ACTION</th>  -->
            </tr>
          </thead>
          <tbody>
           <%
          ResultSet rs1=null;
          try{
			  String qry2 = "Select * from an_calc";
		      rs1 = db.getconnection().createStatement().executeQuery(qry2);
		    	while(rs1.next())
		    	{
		    		 String sts=rs1.getString(11);
		    		if(sts.equalsIgnoreCase("Isolation Processed")){  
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
              <td><%=rs1.getString(8)%></td>
              <td><%=rs1.getString(9)%></td>
              <td><%=rs1.getString(10)%></td>
              <td><%=rs1.getString(11)%></td>
              <td><%=rs1.getString(12)%></td>
             <%--  <td>
              <form action="an_check" method="post">
              <input type="hidden" name="id" value="<%=rs1.getString(1)%>">     
              <input type="hidden" name="ph1" value="<%=rs1.getString(2)%>">      
              <button class="btn btn-success">SEND</button>
             </form>
             </td> --%>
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
 <button value="Requested" name="sts" class="btn btn-primary" style='background-color:green;color:white;border:none;padding:7px 7px;margin-left:50%;font-family:normal;'>ACCEPT</button><br>
<br><button value="Reject" name="sts" class="btn btn-primary" style='background-color:red;color:white;border:none;padding:7px 7px;margin-left:50%;font-family:normal;'>REJECT</button>  
  </form>
  </div>
    <script src="js6/jquery-3.3.1.min.js"></script>
    <script src="js6/popper.min.js"></script>
    <script src="js6/bootstrap.min.js"></script>
    <script src="js6/main.js"></script>
  </body>
</html>