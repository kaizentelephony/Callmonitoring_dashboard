package session;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

import com.jcraft.jsch.ChannelSftp;
import com.jcraft.jsch.JSch;
import com.jcraft.jsch.JSchException;
import com.jcraft.jsch.Session;
import com.jcraft.jsch.SftpException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 5, maxFileSize = 1024 * 1024 * 50)
/**
 * Servlet implementation class progressive
 */
public class progressive extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public progressive() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    final long serialVersionUID = 1L;
		PrintWriter out=response.getWriter();
		String MobileNumber=request.getParameter("Mobile Number");
		String field1=request.getParameter("endpoint");
		String field2=request.getParameter("channel");
		System.out.println(field2);
		System.out.println(MobileNumber);
		String field4=request.getParameter("field4");
		String field5=request.getParameter("field5");
		String field6=request.getParameter("field6");
		String field7=request.getParameter("field7");
		String field8=request.getParameter("field8");
		String field9=request.getParameter("field9");
		
		
		  if (MobileNumber == null || MobileNumber.isEmpty()) {
		  response.getWriter().write("Mobile number is required!");
		  return;
		  }
		  
		 
		try (FileWriter fw = new FileWriter("D:\\source file\\output.txt")) {  
//		  fw.write("MobileNumber:"+MobileNumber+"\n");
           fw.write("End Point :" + field1 + "\n");
           fw.write("Channel:PJSIP/" +MobileNumber+"@out \n");
           fw.write("WaitTime :" +field4 + "\n");
           fw.write("MaxRetries :" +field5 + "\n");
           fw.write("RetryTime :" + field6+ "\n");
           fw.write("Context :" + field7+ "\n");
           fw.write("Priority:" + field8+ "\n");
           fw.write("Extension:" + field9+ "\n");
           fw.write("setvar:caller_id=out"+MobileNumber+"\n");
           fw.write("Archive:yes");
           
		  fw.close();
		 // fw.write(field1);
		  //fw.write(field2);
//		  fw.write(field4);
//		  fw.write(field5);
//		  fw.write(field6);
//		  fw.write(field7);
//		  fw.write(field8);
//		  fw.write(field9);
//		  fw.close();
//		  
		}
		catch(Exception e) {
			System.out.print(e);
		}
		
		 
//		Part filePart = request.getPart("file");
//        System.out.println(filePart);
//        if (filePart == null || filePart.getSize() == 0) {
//            response.getWriter().write("No file uploaded!");
//            return;
//        }

        String uploadDir = getServletContext().getRealPath("/") + "uploads";
        System.out.print("uploadfile="+uploadDir);
        File uploadFolder = new File(uploadDir);
        if (!uploadFolder.exists()) uploadFolder.mkdirs();

        //String fileName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();
        //File uploadedFile = new File(uploadDir, fileName);

        //try (InputStream fileContent = filePart.getInputStream()) {
        //    Files.copy(fileContent, uploadedFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
       // }

        File finalFile = new File(uploadDir, MobileNumber + ".call");
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(finalFile))) {
//            writer.write("Mobile Number: " + MobileNumber + "\n");
//            writer.write("End Point:" + field1 + "\n");
//            writer.write("Channel:" + field2+ "\n");
//            writer.write("WaitTime:" +field4 + "\n");
//            writer.write("MaxRetries:" +field5 + "\n");
//            writer.write("RetryTime:" + field6+ "\n");
//            writer.write("Context:" + field7+ "\n");
//            writer.write("Priority:" + field8+ "\n");
//            writer.write("Extension:" + field9+ "\n");
            
            
            writer.write("Mobile Number: " + MobileNumber + "\n");
            //writer.write("End Point:" + field1 + "\n");
            writer.write("Channel:PJSIP/" +MobileNumber+"@out   \n");
            writer.write("WaitTime:" +field4 + "\n");
            writer.write("MaxRetries:" +field5 + "\n");
            writer.write("RetryTime:" + field6+ "\n");
            writer.write("Context:" + field7+ "\n");
            writer.write("Priority:" + field8+ "\n");
            writer.write("Extension:" + field9+ "\n");
            writer.write("setvar:caller_id="+MobileNumber+"\n");
            writer.write("Archive:yes");
        }
	
        catch(Exception e) {
        	System.out.println(e);
        }

        boolean uploadSuccess = uploadToSFTP(finalFile.getAbsolutePath(), "/var/spool/asterisk/outgoing");
      request.setAttribute("successMessage", "Sent successfully!");
		 RequestDispatcher dispatcher = request.getRequestDispatcher("result.jsp");
		    dispatcher.forward(request, response);
       // response.getWriter().write(uploadSuccess ? "File uploaded successfully: " + MobileNumber + ".call" : "SFTP Upload Failed!");
		
	}
	

    private boolean uploadToSFTP(String filePath, String remoteDir) {
        String host = "192.168.5.56";
        int port = 22;
        String username = "root";
        String password = "root@123";

        JSch jsch = new JSch();
        Session session = null;
        ChannelSftp channelSftp = null;

        try {
            session = jsch.getSession(username, host, port);
            session.setPassword(password);
            session.setConfig("StrictHostKeyChecking", "no");
            session.connect();

            channelSftp = (ChannelSftp) session.openChannel("sftp");
            channelSftp.connect();

            channelSftp.put(filePath, remoteDir);
            return true;

        } catch (JSchException | SftpException e) {
            ((Throwable) e).printStackTrace();
            return false;
        } finally {
            if (channelSftp != null && channelSftp.isConnected()) {
                channelSftp.exit();
            }
            if (session != null && session.isConnected()) {
                session.disconnect();
            }
        }
    }
}