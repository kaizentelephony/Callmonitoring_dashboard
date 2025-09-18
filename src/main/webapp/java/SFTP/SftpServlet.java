//package SFTP;

//import com.jcraft.jsch.*;
//import jakarta.servlet.*;
//import jakarta.servlet.http.*;
//import java.io.*;
//import jakarta.*;
//
//
//public class SftpServlet extends HttpServlet {
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
//        throws ServletException, IOException {
//
//        // SFTP credentials (replace with your values)
//        String host = "192.168.5.56";
//        int port = 22;
//        String username = "root";
//        String password = "root@123";
//        String remoteDir = "/var/spool/asterisk/voicemail/default/1234/INBOX";
//        String localFilePath = "D:\\source file\\predictive.xlsx"; // File to upload
//
//        JSch jsch = new JSch();
//        Session session = null;
//        ChannelSftp channelSftp = null;
//
//        try {
//            // Create SSH session
//            session = jsch.getSession(username, host, port);
//            session.setPassword(password);
//            session.setConfig("StrictHostKeyChecking", "yes"); // For testing only
//            session.connect();
//
//            // Open SFTP channel
//            channelSftp = (ChannelSftp) session.openChannel("sftp");
//            channelSftp.connect();
//            System.out.print("connect");
//
//            // Upload file
//            channelSftp.put(localFilePath, remoteDir);
//
//            // Success response
//            response.getWriter().write("File uploaded to SFTP successfully!");
//
//        } catch (JSchException | SftpException e) {
//            // Handle errors
//            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
//                "SFTP Error: " + e.getMessage());
//        } finally {
//            // Close connections
//            if (channelSftp != null && channelSftp.isConnected()) {
//                channelSftp.exit();
//            }
//            if (session != null && session.isConnected()) {
//                session.disconnect();
//            }
//        }
//    }
//}
//package SFTP;
//
//import org.apache.logging.log4j.Logger;
//import org.apache.logging.log4j.LogManager;
//import org.apache.commons.compress.archivers.dump.InvalidFormatException;
//import org.apache.poi.ss.usermodel.*;
//import com.jcraft.jsch.*;
//import jakarta.servlet.*;
//import jakarta.servlet.annotation.*;
//import jakarta.servlet.http.*;
//import java.io.*;
//import java.lang.System.Logger.Level;
//import java.lang.System.LoggerFinder;
//import java.nio.file.*;
//
//@WebServlet("/UploadServlet")
//@MultipartConfig
//public class SftpServlet extends HttpServlet {
//    // SFTP Configuration (should be in config/properties)
//    private static final String SFTP_HOST = "192.168.5.56";
//    private static final int SFTP_PORT = 22;
//    private static final String SFTP_USER = "root";
//    private static final String SFTP_PASS = "root@123";
//    private static final String SFTP_DIR = "/var/spool/asterisk/outgoing/";
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        response.setContentType("text/plain");
//        
//        try {
//            Part filePart = request.getPart("file");
//            if (filePart == null || filePart.getSize() == 0) {
//                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "No file uploaded");
//                return;
//            }
//
//            // Validate Excel file
//            if (!isValidExcelFile(filePart)) {
//                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid Excel file");
//                return;
//            }
//
//            // Process file
//            try (InputStream fileContent = filePart.getInputStream();
//                 Workbook workbook = WorkbookFactory.create(fileContent)) {
//                
//                String mobileNumber = extractMobileNumber(workbook);
//                logger.info("Extracted mobile number: " + mobileNumber);
//                
//                File tempFile = convertToCallFile(fileContent, mobileNumber);
//                logger.info("Created temporary file: " + tempFile.getAbsolutePath());
//                
//                uploadToSFTP(tempFile, mobileNumber + ".call");
//                logger.info("SFTP upload completed successfully");
//                
//                response.getWriter().write("Success! File uploaded as: " + mobileNumber + ".call");
//            }
//        } catch (Exception e) {
//            LoggerFinder.log(Level.SEVERE, "Processing failed", e);
//            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
//        }
//    }
//
//    private boolean isValidExcelFile(Part filePart) {
//        String contentType = filePart.getContentType();
//        return contentType != null && 
//              (contentType.equals("application/vnd.ms-excel") ||
//               contentType.equals("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"));
//    }
//
//    private String extractMobileNumber(Workbook workbook) throws IOException {
//        Sheet sheet = workbook.getSheetAt(0);
//        if (sheet == null) throw new IOException("Excel file contains no sheets");
//        
//        Row row = sheet.getRow(0);
//        if (row == null) throw new IOException("First row is empty");
//        
//        Cell cell = row.getCell(0);
//        if (cell == null) throw new IOException("First cell is empty");
//        
//        String mobileNumber;
//        switch (cell.getCellType()) {
//            case STRING:
//                mobileNumber = cell.getStringCellValue().trim();
//                break;
//            case NUMERIC:
//                mobileNumber = String.format("%.0f", cell.getNumericCellValue());
//                break;
//            default:
//                throw new IOException("Unsupported cell type in first cell");
//        }
//        
//        if (!mobileNumber.matches("^\\d{10}$")) {
//            throw new IOException("Invalid mobile number format: " + mobileNumber);
//        }
//        return mobileNumber;
//    }
//
//    private File convertToCallFile(InputStream is, String mobileNumber) throws IOException {
//        File tempFile = File.createTempFile(mobileNumber + "_", ".call");
//        try (FileOutputStream fos = new FileOutputStream(tempFile)) {
//            byte[] buffer = new byte[1024];
//            int bytesRead;
//            while ((bytesRead = is.read(buffer)) != -1) {
//                fos.write(buffer, 0, bytesRead);
//            }
//        }
//        return tempFile;
//    }
//
//    private void uploadToSFTP(File file, String remoteFileName) throws JSchException, SftpException, IOException {
//        Session session = null;
//        ChannelSftp channel = null;
//        
//        try {
//            JSch jsch = new JSch();
//            session = jsch.getSession(SFTP_USER, SFTP_HOST, SFTP_PORT);
//            session.setPassword(SFTP_PASS);
//            session.setConfig("StrictHostKeyChecking", "no");
//            session.connect();
//            
//            channel = (ChannelSftp) session.openChannel("sftp");
//            channel.connect();
//            channel.cd(SFTP_DIR);
//            
//            try (InputStream is = new FileInputStream(file)) {
//                channel.put(is, remoteFileName);
//            }
//        } finally {
//            if (channel != null && channel.isConnected()) {
//                channel.disconnect();
//            }
//            if (session != null && session.isConnected()) {
//                session.disconnect();
//            }
//        }
//    }
//}


package SFTP;

import com.jcraft.jsch.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 5, maxFileSize = 1024 * 1024 * 50)
public class SftpServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get uploaded file
        Part filePart = request.getPart("file");
        if (filePart == null || filePart.getSize() == 0) {
            response.getWriter().write("No file uploaded!");
            return;
        }

        // Save uploaded file temporarily
        String uploadDir = getServletContext().getRealPath("/") + "uploads";
        File uploadFolder = new File(uploadDir);
        if (!uploadFolder.exists()) uploadFolder.mkdirs();

        String fileName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();
        File uploadedFile = new File(uploadDir, fileName);
        try (InputStream fileContent = filePart.getInputStream()) {
            Files.copy(fileContent, uploadedFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }

        // Extract mobile number from Excel file
        String mobileNumber = readMobileNumberFromExcel(uploadedFile.getAbsolutePath());
        if (mobileNumber == null) {
            response.getWriter().write("Failed to extract mobile number.");
            return;
        }

        // Rename file to {mobile_number}.call
        File renamedFile = new File(uploadDir, mobileNumber + ".call");
        if (!uploadedFile.renameTo(renamedFile)) {
            response.getWriter().write("File renaming failed!");
            return;
        }

        // Upload file to SFTP server
        boolean uploadSuccess = uploadToSFTP(renamedFile.getAbsolutePath(), "/var/spool/asterisk/voicemail/default/1234/INBOX/");
        if (uploadSuccess) {
            response.getWriter().write("File uploaded successfully as: " + mobileNumber + ".call");
        } else {
            response.getWriter().write("SFTP Upload Failed!");
        }
    }

    // Read Mobile Number from Excel (First Row, First Column)
    private String readMobileNumberFromExcel(String filePath) {
        try (FileInputStream fis = new FileInputStream(filePath);
             Workbook workbook = new XSSFWorkbook(fis)) {
            
            Sheet sheet = workbook.getSheetAt(0);
            Row row = sheet.getRow(0);
            if (row != null) {
                Cell cell = row.getCell(0);
                if (cell != null) {
                    return cell.toString().replaceAll("\\.0$", ""); // Handle number format issues
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Upload file to SFTP server
    private boolean uploadToSFTP(String filePath, String remoteDir) {
        // SFTP Credentials
        String host = "192.168.5.56";
        int port = 22;
        String username = "root";
        String password = "root@123";

        JSch jsch = new JSch();
        Session session = null;
        ChannelSftp channelSftp = null;

        try {
            // Connect to SFTP
            session = jsch.getSession(username, host, port);
            session.setPassword(password);
            session.setConfig("StrictHostKeyChecking", "no"); 
            session.connect();

            // Open SFTP channel
            channelSftp = (ChannelSftp) session.openChannel("sftp");
            channelSftp.connect();
            System.out.println("Connected to SFTP.");

            // Upload File
            channelSftp.put(filePath, remoteDir);
            System.out.println("File uploaded successfully to: " + remoteDir);
            return true;

        } catch (JSchException | SftpException e) {
            e.printStackTrace();
            return false;
        } finally {
            // Close connections
            if (channelSftp != null && channelSftp.isConnected()) {
                channelSftp.exit();
            }
            if (session != null && session.isConnected()) {
                session.disconnect();
            }
        }
    }
}
