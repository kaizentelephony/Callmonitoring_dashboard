package SFTP;

import com.jcraft.jsch.*;
import jakarta.servlet.RequestDispatcher;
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
import java.util.ArrayList;
import java.util.List;

@MultipartConfig
public class SftpServlet1 extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get uploaded file
        Part filePart = request.getPart("file");
        if (filePart == null || filePart.getSize() == 0) {
            response.getWriter().write("No file uploaded!");
            return;
        }

        // Save uploaded file temporarily
        String uploadDir = getServletContext().getRealPath("/") + "uploads";
        System.out.println("Upload file:"+uploadDir);
        File uploadFolder = new File(uploadDir);
        System.out.println("Upload Folder:"+uploadFolder);
        if (!uploadFolder.exists()) uploadFolder.mkdirs();
        
        String fileName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();
        File uploadedFile = new File(uploadDir, fileName);
        
        try (InputStream fileContent = filePart.getInputStream()) {
            Files.copy(fileContent, uploadedFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }

        // Extract mobile numbers from Excel file
        List<String[]> mobileNumbers = readMobileNumbersFromExcel(uploadedFile.getAbsolutePath());
        if (mobileNumbers.isEmpty()) {
            response.getWriter().write("Failed to extract mobile numbers.");
            return;
        }

        List<File> callFiles = new ArrayList<>();

        for (String[] arr : mobileNumbers) {
            if (arr.length < 2) continue; // Skip invalid rows
            
            File callFile = new File(uploadDir, arr[0] + ".call");
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(callFile))) {
                writer.write("Channel:PJSIP/" + arr[0] + "@out\n");
                writer.write("WaitTime:30\n");
                writer.write("Maxretries:0\n");
                writer.write("RetryTime:0\n");
                writer.write("Context:from-interval\n");
                writer.write("Extension:" + arr[1] + "\n");
                writer.write("setvar:caller_id=out"+arr[0]+"\n");
                writer.write("Priority:1\n");
                writer.write("Archive:yes");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            
            callFiles.add(callFile);
        }

        // Upload files to SFTP
        boolean allFilesUploaded = true;
        for (File callFile : callFiles) {
            if (!uploadToSFTP(callFile.getAbsolutePath(), "/var/spool/asterisk/outgoing")) {
                allFilesUploaded = false;
                break;
            }
        }

        request.setAttribute("successMessage", allFilesUploaded ? "All files sent successfully!" : "Some files failed to upload.");
        RequestDispatcher dispatcher = request.getRequestDispatcher("pretectiveresult.jsp");
        dispatcher.forward(request, response);
    }

    // Read Mobile Numbers from Excel
    private List<String[]> readMobileNumbersFromExcel(String filePath) {
        List<String[]> mobileNumbers = new ArrayList<>();
        try (FileInputStream fis = new FileInputStream(filePath);
             Workbook workbook = new XSSFWorkbook(fis)) {

            Sheet sheet = workbook.getSheetAt(0); // Read first sheet
            for (int i = 1; i <= sheet.getLastRowNum(); i++) { // Iterate from the second row
                Row row = sheet.getRow(i);
                
                System.out.println(row);
                if (row != null) {
                    Cell cell = row.getCell(0);
                    Cell cell1 = row.getCell(1);
                    System.out.println("1st row="+cell);
                    System.out.println("2nd Row="+cell1);
                    if (cell != null && cell1 != null) {
                        mobileNumbers.add(new String[]{cell.toString(), cell1.toString()});
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return mobileNumbers;
    }

    // Upload file to SFTP server
    private boolean uploadToSFTP(String filePath, String remoteDir) {
        String host = "192.168.5.61";
        int port = 22;
        String username = "root";
        String password = "Kaizen%$#@!";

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
            e.printStackTrace();
            return false;
        } finally {
            if (channelSftp != null && channelSftp.isConnected()) channelSftp.exit();
            if (session != null && session.isConnected()) session.disconnect();
        }
    }
}