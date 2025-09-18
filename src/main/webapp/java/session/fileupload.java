package session;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class fileupload
 */
public class fileupload extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public fileupload() {
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	PrintWriter out=response.getWriter();
	
	String jdbcURL="jdbc:sqlserver://192.168.5.57:1433;database=DIALER_V2";
	String jdbcUsername="sa";
	String jdbcPassword="Murugan275";
	Connection conn=null;
	 Statement stmt = null;
     ResultSet rs = null;

	
	try {
		Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
		conn=DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
		stmt=conn.createStatement();
		String sql="Insert into ";
		rs=stmt.executeQuery(sql);
		
		if(rs.next()) {
			out.write("<script>alert('Submitted Successfully')</script>");
			  response.sendRedirect("pretectiveOBD.jsp");
			
		}
		else {
			out.println("<script>alert('Check the File')</script>");
			  RequestDispatcher s1=request.getRequestDispatcher("pretectiveOBD.jsp");
			 s1.include(request, response);

		}
		
	} catch (ClassNotFoundException | SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	
	
		
		
	}

}
