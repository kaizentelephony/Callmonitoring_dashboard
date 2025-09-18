package database;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Delete
 */
public class Delete extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public Delete() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			
		
		PrintWriter out=response.getWriter();
		Connection conn=null;
		PreparedStatement pst=null;
		ResultSet rs=null;
	    int row;
		
		String jdbc="jdbc:sqlserver://192.168.5.57:1433;database=DIALER_V2";
		String jdbcUsername="sa";
		String jdbcPassword="Muruga275";
		String empid =request.getParameter("column2");
		System.out.print(empid);
		try {
			Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
			
			conn=DriverManager.getConnection(jdbc, jdbcUsername, jdbcPassword);
			
			//pst=conn.prepareStatement("Insert into  Agent_Login(Agent_NO,VAR_Name,VAR_Password,VAR_SuperID,STATUS) values ('"+AgentNo+"','"+AgentName+"','"+Password+"','"+Superviser+"','"+Status+"')");
			pst=conn.prepareStatement("delete  from  Agent_Login where Agent_NO=?");
			pst.setString(1, empid);
			  row = pst.executeUpdate();
			  out.println("<script type=\"text/javascript\">");
		       out.println("alert('Deleted Successfully!!!');");
		       out.println("</script>");
			 RequestDispatcher s1=request.getRequestDispatcher("Modifyagent.jsp");
			 s1.include(request, response);
			 
	     } catch (ClassNotFoundException ex) {
	          System.out.println(ex);
	        } catch (SQLException ex) {
	        	System.out.println(ex);
	           
	             out.println("<font color='red'>  Record Failed   </font>");

	        }
	    
	    
	    }
	    
	}
			
				
		
		