package centrifugation;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import database.db;

/**
 * Servlet implementation class cn_log
 */
@WebServlet("/cn_log")
public class cn_log extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		String email=request.getParameter("email");
		System.out.println(email);
		String pass=request.getParameter("pass");
		
		String s="Accepted";
		ResultSet rs1 = null;
		
		try {
			
			String qur="select * from cn_reg where email = '"+email+"' and pass = '"+pass+"' and sts ='"+s+"'";
			rs1 = db.getconnection().createStatement().executeQuery(qur);
		    			
			if(rs1.next()) {
				out.print("<html><body><script>alert('Login Successfully') </script></body></html>");
				RequestDispatcher rd = request.getRequestDispatcher("cn_pg.jsp");
				rd.include(request, response);
			}
			else {
				out.print("<html><body><script>alert('Incorrect email and password') </script></body></html>");
				RequestDispatcher rd = request.getRequestDispatcher("cn_log.jsp");
				rd.include(request, response);
			}
		}catch(Exception E) {
			System.out.println(E);
		}
	}

}
