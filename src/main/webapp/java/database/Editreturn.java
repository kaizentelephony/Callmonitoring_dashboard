package database;

import java.io.IOException;
import java.io.PrintWriter;
import java.lang.System.Logger.Level;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Logger;

import com.jcraft.jsch.Session;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import session.Addagent;

/**
 * Servlet implementation class Editreturn
 */
public class Editreturn extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * Default constructor.
	 */
	public Editreturn() {
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub

		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		Connection conn = null;
		PreparedStatement pst = null;
		ResultSet rs = null;
		String eid = request.getParameter("column2");
		System.out.println("Column2:" + eid);

		String jdbc = "jdbc:sqlserver://192.168.5.57:1433;database=DIALER_V2";
		String jdbcUsername = "sa";
		String jdbcPassword = "Muruga275";

		try {
			Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

			conn = DriverManager.getConnection(jdbc, jdbcUsername, jdbcPassword);

			// pst=conn.prepareStatement("Insert into
			// Agent_Login(Agent_NO,VAR_Name,VAR_Password,VAR_SuperID,STATUS) values
			// ('"+AgentNo+"','"+AgentName+"','"+Password+"','"+Superviser+"','"+Status+"')");
			/*
			 * pst=conn.prepareStatement("select * from Agent_Login where Agent_NO =?");
			 * pst.setString(1, eid); System.out.println("underdb");System.out.println(pst);
			 * 
			 * rs=pst.executeQuery();
			 * 
			 * System.out.println(rs);
			 * 
			 * System.out.print("resultset"+rs);
			 */

			pst = conn.prepareStatement("SELECT * FROM Agent_Login WHERE Agent_NO = ?");
			pst.setString(1, eid);
			System.out.println("Executing Query: " + pst);

			rs = pst.executeQuery();

			if (rs.next())

			{ // Check if there's at least one record
				

	
				String Agent=rs.getString("Agent_NO");
				String name=rs.getString("VAR_Name");
				String pass=rs.getString("VAR_Password");
				String superid=rs.getString("VAR_SuperID");
				String status=rs.getString("STATUS");
				
				request.setAttribute("Agent", Agent);
				request.setAttribute("name", name);
				request.setAttribute("pass", pass);
				request.setAttribute("superid", superid);
				request.setAttribute("status", status);

					System.out.println(Agent+name+pass+superid+status);
				
			
				// System.out.print(rs.getString("column1"));
				//out.print("<form action='EditServlet' method='POST'");

				
               
				  
                  
				

				/*
				 * out.
				 * print("<tr> <td>SNO</td>    <td> <input type='text' name ='sno' id='empid' value= '"
				 * + rs.getString("SNO") + "'/> </td> </tr>");
				 * 
				 * out.
				 * print("<tr> <td>Agent_No</td>    <td> <input type='text' name ='agent' id='fname' value= '"
				 * + rs.getString("Agent_NO") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>Var_Name</td>    <td> <input type='text' name ='name' id='lname' value= '"
				 * + rs.getString("column3") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>Var_Password</td>    <td> <input type='text' name ='pass' id='empid' value= '"
				 * + rs.getString("column4") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>VAR_SuperID</td>    <td> <input type='text' name ='superid' id='fname' value= '"
				 * + rs.getString("column5") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>STATUS</td>    <td> <input type='text' name ='status' id='lname' value= '"
				 * + rs.getString("column6") + "'/> </td> </tr>");
				 * 
				 * out.
				 * print("<tr>  <td colspan ='2'> <input type='submit'  value= 'Edit'/> </td> </tr>"
				 * ); out.print("</table"); out.print("</form");
				 */
					 RequestDispatcher s1=request.getRequestDispatcher("Editagent.jsp");
					 s1.include(request, response);
			}
			

			else {
				System.out.println("No records found.");
			}

//			while (rs.next()) {
				/*
				 * System.out.print(rs.getString("column1"));
				 * out.print("<form action='EditServlet' method='POST'"); out.print("<table");
				 * 
				 * out.
				 * print("<tr> <td>SNO</td>    <td> <input type='text' name ='sno' id='empid' value= '"
				 * + rs.getString("column1") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>Agent_No</td>    <td> <input type='text' name ='agent' id='fname' value= '"
				 * + rs.getString("column2") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>Var_Name</td>    <td> <input type='text' name ='name' id='lname' value= '"
				 * + rs.getString("column3") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>Var_Password</td>    <td> <input type='text' name ='pass' id='empid' value= '"
				 * + rs.getString("column4") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>VAR_SuperID</td>    <td> <input type='text' name ='superid' id='fname' value= '"
				 * + rs.getString("column5") + "'/> </td> </tr>"); out.
				 * print("<tr> <td>STATUS</td>    <td> <input type='text' name ='status' id='lname' value= '"
				 * + rs.getString("column6") + "'/> </td> </tr>");
				 * 
				 * out.
				 * print("<tr>  <td colspan ='2'> <input type='submit'  value= 'Edit'/> </td> </tr>"
				 * ); out.print("</table"); out.print("</form");
				 */

//			}

		} catch (ClassNotFoundException ex) {
			System.out.println(ex);
		} catch (SQLException ex) {
			System.out.print(ex);
			out.println("<font color='red'>  Edit is Failed   </font>");

		}
	}

}
