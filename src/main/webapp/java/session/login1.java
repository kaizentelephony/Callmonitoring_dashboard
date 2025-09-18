package session;

import java.io.IOException;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

/**
 * Servlet implementation class login1
 */
public class login1 extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public login1() {
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String uemail = request.getParameter("username");
		System.out.println(uemail);
		String upwd = request.getParameter("password");
				
		HttpSession session =request.getSession();
		
		RequestDispatcher dispatcher = null;
		 try {
	            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
	            String db_Host = "192.168.5.57";
	            String db_Port = "1433";
	            String db_User = "sa";
	            String db_Password = "Muruga275";
	            String db_Database = "DIALER_V2";

	            java.sql.Connection conn = DriverManager.getConnection("jdbc:sqlserver://"+db_Host+":"+db_Port+";user="+db_User+";password="+db_Password+";database="+db_Database);
	            // Check if user is not already logged in
	            PreparedStatement pst2 = conn.prepareStatement(
	                "SELECT * FROM TBL_SUPERVISOR WHERE VAR_STATUS = 0 AND VAR_USERNAME= ?");
	            pst2.setString(1, uemail);
	            ResultSet rs1 = pst2.executeQuery();

	            if (!rs1.next()) {
	                // User is already logged in
	                request.setAttribute("status", "already_logged_in");
	                dispatcher = request.getRequestDispatcher("Login2.jsp");
	            } else {
	                // User is not logged in, proceed to check credentials
	                PreparedStatement pst = conn.prepareStatement(
	                    "SELECT * FROM TBL_SUPERVISOR WHERE VAR_USERNAME = ? AND VAR_PASSWORD = ? AND VAR_STATUS = 0");
	                pst.setString(1, uemail);
	                pst.setString(2, upwd);
	                ResultSet rs = pst.executeQuery();

	                if (rs.next()) {
	                    // Successful login, update status and login time
	                    PreparedStatement pst1 = conn.prepareStatement(
	                        "UPDATE TBL_SUPERVISOR SET VAR_STATUS = 1, VAR_LOGIN_TIME = GETDATE() WHERE VAR_USERNAME = ?");
	                    pst1.setString(1, uemail);
	                    pst1.executeUpdate();
	                    

	                    session.setAttribute("VAR_USERNAME", uemail);
	                    dispatcher = request.getRequestDispatcher("Index.jsp");
	                } else {
	                    // Incorrect credentials
	                    request.setAttribute("status", "failed");
	                    dispatcher = request.getRequestDispatcher("Login2.jsp");
	                }
	            }

	            dispatcher.forward(request, response);
	        } catch (Exception e) 
		
		{
		
			System.out.println(e);
			
		}
	}
}