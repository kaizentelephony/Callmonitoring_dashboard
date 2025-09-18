package session;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Addagent
 */
public class Addagent extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public Addagent() {
        // TODO Auto-generated constructor stub
    }
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	PrintWriter out=response.getWriter();
	String AgentNo=request.getParameter("number");
	System.out.println(AgentNo);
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
		pst=conn.prepareStatement("Insert into  Agent_Login(Agent_NO,VAR_Name,VAR_Password,VAR_SuperID,STATUS) values (?,?,?,?,?)");
			
			pst.setString(1,AgentNo);
			pst.setString(2,AgentName); 
			pst.setString(3,Password);
			pst.setString(4,Superviser);
			pst.setString(5,Status);
			
			int i=pst.executeUpdate();  
			if(i>0)  
				//out.write("<script>alert('Agent added Successfully')</script>");
				//RequestDispatcher s1=request.getRequestDispatcher("newagent.jsp");
				//s1.include(request, response);
				 request.setAttribute("successMessage", "Agent added successfully!");
			 RequestDispatcher dispatcher = request.getRequestDispatcher("Agentresult.jsp");
			    dispatcher.forward(request, response);
            
	} catch (ClassNotFoundException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	out.close();  
	
	}

}
