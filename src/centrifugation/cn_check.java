package centrifugation;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import database.db;

/**
 * Servlet implementation class cn_check
 */
@WebServlet("/cn_check")
public class cn_check extends HttpServlet {
	private static final long serialVersionUID = 1L;
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();		
		String id = request.getParameter("id");
		//String ph1 = request.getParameter("ph1");
	     String id1 ="";
	     String ph ="";
	     String mois ="";
	     String anti ="";
	     String acid ="";
	     String totalphenolic ="";
	     String prevalue ="";
	     String totalsolid ="";
	     String nitrogen ="";
	     String organic ="";
	     
		String sts = "Checked";
        ResultSet rs1 =null;
		ResultSet rs2=null;
		int count=0;
		 System.out.println(id + " iiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
		try {
			 String qry3 = "update ad_upload set status='"+sts+"'  where  id = '"+id+"'";
	         PreparedStatement ps3 = db.getconnection().prepareStatement(qry3);
			 ps3.executeUpdate();
			 
			 String qry2 = "Select * from ad_upload where id='"+id+"'";
	         rs2 = db.getconnection().createStatement().executeQuery(qry2);	
	         
	         if(rs2.next()) {
	        	 
	        	 id1 = rs2.getString(1);
			     ph = rs2.getString(2);
			     mois = rs2.getString(3);
			     anti = rs2.getString(4);
			     acid = rs2.getString(5);
			     totalphenolic = rs2.getString(6);
			     prevalue = rs2.getString(7);
			     totalsolid = rs2.getString(8);
			     nitrogen = rs2.getString(9);
			     organic = rs2.getString(10);
	        
	         String pheno = rs2.getString(2);
	        
	         System.out.println(pheno + " ppppppppppp");
			 String qry1 = "Select * from cn_upload where finalpH='"+pheno+"'";
	         PreparedStatement pst = db.getconnection().prepareStatement(qry1);
	         rs1= pst.executeQuery();
	         
	         if(rs1.next()) {
	        	 count++;   
	     	 
			        	System.out.println("aaaaaaaaaaaaaaaa " + pheno);
			        	String str ="insert into cn_calc values(?,?,?,?,?,?,?,?,?,?,?,?)";
			        	PreparedStatement ps1 = db.getconnection().prepareStatement(str);
			        	ps1.setString(1,id1);
			 			ps1.setString(2,ph);			
			 			ps1.setString(3,mois);
			 			ps1.setString(4,anti);
			 			ps1.setString(5,acid);
			 			ps1.setString(6,totalphenolic);
			 			ps1.setString(7,prevalue);
			 			ps1.setString(8,totalsolid);
			 			ps1.setString(9,nitrogen);
			 			ps1.setString(10,organic);
			 			ps1.setString(11,"Processed");
			 			ps1.setString(12,"Pre treatment");
			 			ps1.executeUpdate();	
			 			
			         }
		 }
	        
			 
			        if(count==0) {
			        double a=6.3,b=6.7,c=6.4;        
			          	   //System.out.println("bbbbbbbbbbbbbbbbbb "+pheno );
			        	    String str ="insert into cn_calc values(?,?,?,?,?,?,?,?,?,?,?,?)";
				        	PreparedStatement ps1 = db.getconnection().prepareStatement(str);
				        	ps1.setString(1,id1);
				 			ps1.setString(2,ph);			
				 			ps1.setString(3,mois);
				 			ps1.setString(4,anti);
				 			ps1.setString(5,acid);
				 			ps1.setString(6,totalphenolic);
				 			ps1.setString(7,prevalue);
				 			ps1.setString(8,totalsolid);
				 			ps1.setString(9,nitrogen);
				 			ps1.setString(10,organic);
				 			ps1.setString(11,"Processed");
				 			ps1.setString(12,"Pre treatment");
				 			ps1.executeUpdate();	  
			         
			        
			   }
			       
					 
			   out.print("<html><body><script>alert('Check Pre treatment process success')</script></body></html>");
			   RequestDispatcher rd = request.getRequestDispatcher("cn_dataview.jsp");
			   rd.include(request,response);
		}
		catch (Exception e) {
			e.printStackTrace();
		}
	
	}

}
