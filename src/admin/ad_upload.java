package admin;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
/**
 * Servlet implementation class ad_upload
 */
@WebServlet("/ad_upload")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
maxFileSize = 10737418240L,     // 10 GB
maxRequestSize = 10737418240L   // 100 gb
)
public class ad_upload extends HttpServlet {
	private static final long serialVersionUID = 1L;
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("file");
		PrintWriter out=response.getWriter();
		Part part=request.getPart("file");
		//D:\Antioxidant\Antioxidant\WebContent\dataset
		String csvFilePath="D:/Antioxidant/Antioxidant/WebContent/dataset"+ part.getSubmittedFileName();
		part.write(csvFilePath);
		try {
			String qur1= "LOAD DATA INFILE '"+csvFilePath+"'" + 
	   	 		        "INTO TABLE ad_upload FIELDS TERMINATED BY ','" + 
	   	 		        "OPTIONALLY ENCLOSED by '\"' LINES TERMINATED BY '\r\n' ignore 1 LINES";			
		   int i = database.db.getconnection().prepareStatement(qur1).executeUpdate();
		   
			if(i>0) {
				out.print("<html><body><script>alert('Uploaded Successfully')</script></body></html>");
				RequestDispatcher rd = request.getRequestDispatcher("ad_pg.jsp");
				rd.include(request,response);
			}
			
			else {
				out.print("<html><body><script>alert('Data has been not Uploaded')</script></body></html>");
				RequestDispatcher rd = request.getRequestDispatcher("ad_upload.jsp");
				rd.include(request, response);
			}
		}catch(Exception e) {
			e.printStackTrace();;
		}
	}

}
