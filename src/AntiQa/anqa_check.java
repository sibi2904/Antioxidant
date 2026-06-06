package AntiQa;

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

@WebServlet("/anqa_check")
public class anqa_check extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();		
		String id = request.getParameter("id");
	     String id1 ="";
	     String ph ="";
	     String mois ="";
	     String anti ="";
	     String acid ="";
	     String totalphenolic ="";
	     String proteincontent ="";
	     String carbohydrate ="";
	     String nitrogen ="";
	     String organic ="";
	     
		String sts = "QA Processed";
        ResultSet rs1 =null;
		ResultSet rs2=null;
		int count=0;
		 //System.out.println(id + " iiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
		try {
			
			 String qry3 = "update sus_calc set status='"+sts+"' where  id = '"+id+"'";
	         PreparedStatement ps3 = db.getconnection().prepareStatement(qry3);
			 ps3.executeUpdate();
			
			 String qry2 = "Select * from sus_calc where id='"+id+"'";
	         rs2 = db.getconnection().createStatement().executeQuery(qry2);	
	         
	         if(rs2.next()) {
	        	 
	        	 id1 = rs2.getString(1);
			     ph = rs2.getString(2);
			     mois = rs2.getString(3);
			     anti = rs2.getString(4);
			     acid = rs2.getString(5);
			     totalphenolic = rs2.getString(6);
			     proteincontent = rs2.getString(7);
			     carbohydrate = rs2.getString(8);
			     nitrogen = rs2.getString(9); 
			     organic = rs2.getString(10);
	        	        
	        // System.out.println(pheno + " ppppppppppp");
			 String qry1 = "Select * from anqa_upload where proteincontent='"+proteincontent+"' or carbohydrate='"+carbohydrate+"'";
	         PreparedStatement pst = db.getconnection().prepareStatement(qry1);
	         rs1= pst.executeQuery();
	        // String totalphen = rs1.getString(10);
	         if(rs1.next()) {
	        	 count++;   
	     	 
			        	//System.out.println("aaaaaaaaaaaaaaaa " + pheno);
			        	String str ="insert into anqa_calc values(?,?,?,?,?,?,?,?,?,?,?,?)";
			        	PreparedStatement ps1 = db.getconnection().prepareStatement(str);
			        	ps1.setString(1,id1);
			 			ps1.setString(2,ph);			
			 			ps1.setString(3,mois);
			 			ps1.setString(4,anti);
			 			ps1.setString(5,acid);
			 			ps1.setString(6,totalphenolic);
			 			ps1.setString(7,proteincontent);
			 			ps1.setString(8,carbohydrate);
			 			ps1.setString(9,nitrogen);
			 			ps1.setString(10,organic);
			 			ps1.setString(11,sts);
			 			ps1.setString(12,"Quality Analysis");
			 			ps1.executeUpdate();	
			 			
			         }
		 }
	        
			 
			        if(count==0) {      
			        
			        	   //System.out.println("bbbbbbbbbbbbbbbbbb "+pheno );
			        	    String str ="insert into anqa_calc values(?,?,?,?,?,?,?,?,?,?,?,?)";
				        	PreparedStatement ps1 = db.getconnection().prepareStatement(str);
				        	ps1.setString(1,id1);
				 			ps1.setString(2,ph);			
				 			ps1.setString(3,mois);
				 			ps1.setString(4,anti);
				 			ps1.setString(5,acid);
				 			ps1.setString(6,totalphenolic);
				 			ps1.setString(7,proteincontent);
				 			ps1.setString(8,carbohydrate);
				 			ps1.setString(9,nitrogen);
				 			ps1.setString(10,organic);
				 			ps1.setString(11,sts);
				 			ps1.setString(12,"Quality Analysis");
				 			ps1.executeUpdate();	  
			         }		 
			   out.print("<html><body><script>alert('Quality Analysis process success')</script></body></html>");
			   RequestDispatcher rd = request.getRequestDispatcher("anqa_viewdata.jsp");
			   rd.include(request,response);
		}
		catch (Exception e) {
			e.printStackTrace();
		}
	}

}
