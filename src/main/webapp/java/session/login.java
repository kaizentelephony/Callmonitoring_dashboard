package session;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class login
 */
public class login extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public login() {
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		
		PrintWriter out=response.getWriter();
		String uemail = request.getParameter("username");
		System.out.println(uemail);
		String upwd = request.getParameter("password");
				
		
		
		
		RequestDispatcher dispatcher = null;
		 try {
	            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
	            String db_Host = "192.168.5.57";
	            String db_Port = "1433";
	            String db_User = "sa";
	            String db_Password = "Muruga275";
	            String db_Database = "DIALER_V2";

	            java.sql.Connection conn = DriverManager.getConnection("jdbc:sqlserver://"+db_Host+":"+db_Port+";user="+db_User+";password="+db_Password+";database="+db_Database);
	            PreparedStatement pst2 = conn.prepareStatement(
		                "SELECT * FROM TBL_SUPERVISOR WHERE VAR_USERNAME ="+uemail+" and VAR_PASSWORD="+upwd+"");
	            ResultSet rs1 = pst2.executeQuery();

	            if (rs1.next()) {
	                // User is already logged in
	               System.out.println("Successfully Login");
	                dispatcher = request.getRequestDispatcher("Index.jsp");
	                dispatcher.forward(request, response);
	                
	                
	            }
	            else {
	            	 // Incorrect credentials
	            	
	            	out.println("<script>alert('Check the Username & Password')</script>");
	  			  RequestDispatcher s1=request.getRequestDispatcher("Login2.jsp");
	  			 s1.include(request, response);
	            }
		 } catch (Exception e) 
			
			{
			
				System.out.println(e);
				
			}
		}
	}

	            
	            
	            
		
	


