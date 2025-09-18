package session;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class logout1
 */
public class logout1 extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public logout1() {
        // TODO Auto-generated constructor stub
    }
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

/*
 * HttpSession session = request.getSession(false); if (session != null) {
 * session.invalidate(); } response.sendRedirect("Login2.jsp");
 * 
 * 
 * PrintWriter out=response.getWriter(); out.write("Hiii"); }
 * 
 * }
 */
		
HttpSession session = request.getSession();
        
        // Get the user email (if you are storing it in the session)
        String uemail = (String) session.getAttribute("VAR_USERNAME");
        System.out.println(uemail);
        // Invalidate session
        session.invalidate();
        
        // Update the user's logout time in the database
      
            try {
                // Database connection details
            	Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                String db_Host = "192.168.5.57";
                String db_Port = "1433";
                String db_User = "sa";
                String db_Password = "Muruga275";
                String db_Database = "DIALER_V2";

                // Establishing the connection to the database
                Connection conn = DriverManager.getConnection("jdbc:sqlserver://"+db_Host+":"+db_Port+";user="+db_User+";password="+db_Password+";database="+db_Database);

                // Prepare the SQL query to update logout time for the user
                PreparedStatement pst2 = conn.prepareStatement("UPDATE TBL_SUPERVISOR SET VAR_LOGOUT_TIME = GETDATE(),VAR_STATUS='0' WHERE VAR_USERNAME = ?");
                PreparedStatement pst3 = conn.prepareStatement("UPDATE TBL_SUPERVISOR SET VAR_DURATION=DATEDIFF(SECOND,VAR_LOGIN_TIME,VAR_LOGOUT_TIME) where VAR_USERNAME= ? ");
                pst2.setString(1, uemail);
                pst3.setString(1, uemail);
                
                
               // Execute the update
                pst2.executeUpdate();
                pst3.executeUpdate();
                // Close the statement and connection
                pst2.close();
                pst3.close();
                conn.close();
            } catch (Exception e) {
                // Handle exception properly (you can log the exception for internal tracking)
                e.printStackTrace();
            }
        
        
        // Redirect to login page after logout
        response.sendRedirect("Login2.jsp");
    }
}
