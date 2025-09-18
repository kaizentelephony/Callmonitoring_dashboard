package database;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import session.Addagent;

/**
 * Servlet implementation class EditServlet
 */
public class EditServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public EditServlet() {
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		String AgentNo=request.getParameter("number");
		String AgentName=request.getParameter("name");
		String Password=request.getParameter("password");
		String Superviser=request.getParameter("superviserID");
		String Status=request.getParameter("status");
		
		System.out.println(AgentNo);	
		System.out.println(AgentName);
		System.out.println(Password);
		System.out.println(Superviser);
		System.out.println(Status);
		
		
		Connection conn=null;
		PreparedStatement pst=null;
		ResultSet rs=null;
		
		
		String jdbc="jdbc:sqlserver://192.168.5.57:1433;database=DIALER_V2";
		String jdbcUsername="sa";
		String jdbcPassword="Muruga275";

		try {
			Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
			
			conn=DriverManager.getConnection(jdbc, jdbcUsername, jdbcPassword);
			
			//pst=conn.prepareStatement("Insert into  Agent_Login(Agent_NO,VAR_Name,VAR_Password,VAR_SuperID,STATUS) values ('"+AgentNo+"','"+AgentName+"','"+Password+"','"+Superviser+"','"+Status+"')");
			pst=conn.prepareStatement("update Agent_Login set VAR_Name = ?, VAR_Password = ? , VAR_SuperID =? , STATUS =? where Agent_NO = ?");
				
				
				pst.setString(1,AgentName); 
				pst.setString(2,Password);
				pst.setString(3,Superviser);
				pst.setString(4,Status);
				pst.setString(5,AgentNo);
				
				int i=pst.executeUpdate();  
				 
				 request.setAttribute("successMessage", "Agent Edited successfully!");
				 RequestDispatcher s1=request.getRequestDispatcher("Editresult.jsp");
				 s1.include(request, response);
				 
	              //out.println("<font color='green'>  Record Updateeeedd   </font>");
	   
	        } catch (ClassNotFoundException ex) {
	        	 Logger.getLogger(Addagent.class.getName()).log( null);
	        } catch (SQLException ex) {
	        	System.out.println("error "+ex);
	           
	             out.println("<font color='red'>  Record Failed   </font>");
	 
	        }

	    }
	  
	}