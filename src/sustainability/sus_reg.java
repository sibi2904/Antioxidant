package sustainability;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.PreparedStatement;
import java.util.Random;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import database.db;

/**
 * Servlet implementation class sus_reg
 */
@WebServlet("/sus_reg")
public class sus_reg extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		
		int min = 10000; 
	    int max = 99999; 
	    int ss = (int)Math.floor(Math.random() * (max - min + 1) + min);
	    String id = ""+ss+"";
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		
		String s="";
		char []in1 = new char[] {'2','b','4','r','5','l','1','s','7','9','v','k','n','6','p'}; 
		Random r= new Random();	
		for(int j=0;j<5;j++) 
		{
		int p = r.nextInt(10);
		char randomChar = in1[p];
		s=s+randomChar; 
		}
		String mob=request.getParameter("mob");	
		String add=request.getParameter("add");
		String sts="Requested";
		try {
			String qur="insert into sus_reg values(?,?,?,?,?,?,?)";
			PreparedStatement ps1 = db.getconnection().prepareStatement(qur);
			ps1.setString(1,id);
			ps1.setString(2,name);			
			ps1.setString(3,email);
			ps1.setString(4,s);
			ps1.setString(5,mob);
			ps1.setString(6,add);
			ps1.setString(7,sts);
			int i=ps1.executeUpdate();
			
			if(i>0) {
				out.print("<html><body><script>alert('Register Successfully')</script></body></html>");
				RequestDispatcher rd = request.getRequestDispatcher("sus_log.jsp");
				rd.include(request,response);
			}
			else {
				out.print("<html><body><script>alert('your not registered')</script></body></html>");
				RequestDispatcher rd = request.getRequestDispatcher("sus_reg.jsp");
				rd.include(request, response);
			}
		}catch(Exception e) {
			System.out.println(e);
		}
	}
}
