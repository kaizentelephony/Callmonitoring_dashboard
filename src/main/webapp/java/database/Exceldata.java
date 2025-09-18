package database;

//package database;
//
//import java.io.IOException;
//import java.io.InputStream;
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.PreparedStatement;
//import java.sql.SQLException;
//
//import org.apache.poi.ss.usermodel.Cell;
//import org.apache.poi.ss.usermodel.Row;
//import org.apache.poi.ss.usermodel.Sheet;
//import org.apache.poi.ss.usermodel.Workbook;
//import org.apache.poi.xssf.usermodel.XSSFWorkbook;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.MultipartConfig;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.Part;
//
///**
// * Servlet implementation class Exceldata
// */
//
//@MultipartConfig(
//	    fileSizeThreshold = 1024 * 1024 * 2, // 2MB before writing to disk
//	    maxFileSize = 1024 * 1024 * 10, // 10MB max file size
//	    maxRequestSize = 1024 * 1024 * 50 // 50MB max request size
//	)
//
//public class Exceldata extends HttpServlet {
//	private static final long serialVersionUID = 1L;
//	
//    /**
//     * Default constructor. 
//     */
//    public Exceldata() {
//        // TODO Auto-generated constructor stub
//    }
//
//	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		
//		 Part filePart = request.getPart("file");
//	        InputStream fileContent = filePart.getInputStream();
//
//	        Connection conn = null;
//	        PreparedStatement pst = null;
//
//	        try {
//	            // Database Connection
//	            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
//	            conn = DriverManager.getConnection("jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER_V2", "sa", "Muruga275");
//
//	            // Read Excel File
//	            Workbook workbook = new XSSFWorkbook(fileContent);
//	            Sheet sheet = workbook.getSheetAt(0);
//
//	            String sql = "INSERT INTO  VAR_PREDICTIVE (Number, Extension, Agent_NO) VALUES (?, ?, ?)";
//	            pst = conn.prepareStatement(sql);
//
//	            for (Row row : sheet) {
//	                if (row.getRowNum() == 0) continue; // Skip header row
//
//	                pst.setString(1, row.getCell(1).getStringCellValue()); // agent_no
//	                Cell cell=row.getCell(1);
//	                System.out.println(cell);
//	                Cell cell1=row.getCell(2);
//	                System.out.println(cell1);
//	                Cell file=row.getCell(3);
//	                
//	                
//	                pst.setString(1, "cell");
//	                pst.setString(2, "cell1");
//	                pst.setString(3,"file");// first_name
//	               // pst.setString(3, row.getCell(2).getStringCellValue()); // last_name
//
//	                pst.addBatch();
//	            }
//
//	            pst.executeBatch();
//	            workbook.close();
//	            
//	          	response.getWriter().println("File uploaded and data stored successfully!");
//
//	        } catch (Exception e) {
//	            e.printStackTrace();
//	            response.getWriter().println("Error: " + e.getMessage());
//	        } finally {
//	            try { if (pst != null) pst.close(); if (conn != null) conn.close(); 
//	            } catch (SQLException e)
//	            {
//	            	e.printStackTrace();
//	            	}
//	        }
//	    }
//	}
//		
//		
//	


import java.io.*;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.Date;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

@WebServlet("/upload")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 20    // 20MB
)
public class Exceldata extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        Part filePart = request.getPart("file");
        InputStream fileContent = filePart.getInputStream();

        Connection conn = null;
        String jdbcUrl = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER_V2";
        String jdbcUsername = "sa";
        String jdbcPassword = "Muruga275";

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(jdbcUrl, jdbcUsername, jdbcPassword);

            Workbook workbook = new XSSFWorkbook(fileContent);
            Sheet sheet = workbook.getSheetAt(0);

            String sql = "INSERT INTO VAR_PREDICTIVE (Number, Extension, Agent_No,upload_time) VALUES (?, ?, ?,?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            Timestamp uploadTime = new Timestamp(System.currentTimeMillis());
            
            System.out.println(uploadTime);
            for (Row row : sheet) {
                if (row.getRowNum() == 0) continue; // Skip header row

                String col1 = getCellValueAsString(row.getCell(0)); // Mobile Number
                String col2 = getCellValueAsString(row.getCell(1)); // Extension
                String col3 = getCellValueAsString(row.getCell(2));  // Agent_No (Integer)
                
                System.out.println(col3); 

                // ✅ Debugging: Print values before inserting
                System.out.println("Row " + row.getRowNum() + " -> Col1: " + col1 + ", Col2: " + col2 + ", Col3: " + col3+", Col4:"+uploadTime);

                // ✅ Check if values are valid before inserting
                if (col1 == null || col2 == null || col3 == null) {
                    System.out.println("Skipping row: " + row.getRowNum() + " (Invalid data)");
                    continue;
                }

                pstmt.setString(1, col1);  // Mobile Number as String
                pstmt.setString(2, col2);  // Extension as String
                pstmt.setString(3, col3);     // Agent Number as Integer
                pstmt.setTimestamp(4, uploadTime); // Upload time


                try {
                    pstmt.executeUpdate();
                } catch (SQLIntegrityConstraintViolationException e) {
                    System.out.println("Skipping duplicate entry for key: " + col1);
                }
            }


            workbook.close();
            pstmt.close();
            conn.close();
            request.setAttribute("successMessage", "Upload successfully!");
            RequestDispatcher dispatcher = request.getRequestDispatcher("excelresult.jsp");
            dispatcher.forward(request, response);
            response.getWriter().println("<h3>File uploaded and processed successfully!</h3>");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }

    private Integer getCellValueAsInt(Cell cell) {
		// TODO Auto-generated method stub
		return null;
	}

	// ✅ Improved getCellValueAsInt() function
    private String getCellValueAsString(Cell cell) {
        if (cell == null) {
            System.out.println("Cell is null");
            return null;
        }

        switch (cell.getCellType()) {
            case STRING:
                String cellValue = cell.getStringCellValue().trim();
                System.out.println("String cell value: " + cellValue);
                return cellValue; // Return the string as it is

            case NUMERIC:
                // Handle numeric values properly (convert to string without decimals)
                long numericValue = (long) cell.getNumericCellValue();
                String numericString = String.valueOf(numericValue);
                System.out.println("Numeric cell value converted to string: " + numericString);
                return numericString;

            case BLANK:
                System.out.println("Blank cell");
                return null;

            default:
                System.out.println("Unsupported cell type: " + cell.getCellType());
                return null;
        }
    }
}