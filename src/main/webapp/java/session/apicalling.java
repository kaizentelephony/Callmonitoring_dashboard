package session;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.io.PrintWriter;

/**
 * Servlet implementation class apicalling
 */
public class apicalling extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public apicalling() {
        super();
        // TODO Auto-generated constructor stub
    }
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		 String digit= request.getParameter("digit");
		 System.out.println(digit);
		String recieve;
	       String buffer=null;
	       
//	       URL jsonpage = new URL("http://192.168.5.57:8080/app/rest/api/v2/outdial/08489850074/09677020603");
	  	       
         URL jsonpage = new URL("http://192.168.5.57:8080/app/rest/api/v2/outdial/0"+digit+"/09677020603");
         
	     HttpURLConnection urlcon = (HttpURLConnection) jsonpage.openConnection();
	     urlcon.setRequestMethod("POST"); 
	     urlcon.setRequestProperty("Accept", "application/json");
	     System.out.println(urlcon.getResponseCode());
	     if (urlcon.getResponseCode() != 200) {
	         throw new RuntimeException("Failed : HTTP Error code : "
	                 + urlcon.getResponseCode());
	     }
	     BufferedReader buffread = new BufferedReader(new InputStreamReader(urlcon.getInputStream()));

	       while ((recieve = buffread.readLine()) != null)
	        buffer += recieve;
	       buffread.close();

	       System.out.println(buffer);
	       JsonObject json = new JsonObject();
	       json.addProperty("Message", "Success");
	       response.setContentType("text/json");
	        PrintWriter out = response.getWriter();
	        out.println(json.toString());
	}

}
