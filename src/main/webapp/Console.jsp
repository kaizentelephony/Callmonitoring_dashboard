<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="org.json.JSONObject" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="icon" href="images/favicon (1).ico">
<!-- <meta http-equiv="refresh" content="10">  -->
<title>BENZ_DEMO_Dashboard</title>
   <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
 
 

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,400i,700&display=fallback">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,400i,700&display=fallback">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Ionicons -->
  <link rel="stylesheet" href="https://code.ionicframework.com/ionicons/2.0.1/css/ionicons.min.css">
  <!-- Tempusdominus Bootstrap 4 -->
  <link rel="stylesheet" href="plugins/tempusdominus-bootstrap-4/css/tempusdominus-bootstrap-4.min.css">
  <!-- iCheck -->
  <link rel="stylesheet" href="plugins/icheck-bootstrap/icheck-bootstrap.min.css">
  <!-- JQVMap -->
  <link rel="stylesheet" href="plugins/jqvmap/jqvmap.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="css/css/adminlte.min.css">
  <!-- overlayScrollbars -->
  <link rel="stylesheet" href="plugins/overlayScrollbars/css/OverlayScrollbars.min.css">
  <!-- Daterange picker -->
  <link rel="stylesheet" href="plugins/daterangepicker/daterangepicker.css">
  <!-- summernote -->
  <link rel="stylesheet" href="plugins/summernote/summernote-bs4.min.css">
  
  <style>
    
    button.button 
    {
   color: #ffffff;
    margin-left: 106px;
    margin-top: 3px;
    font-size: 17px;
    background: linear-gradient(109deg, #bf2fad, #7633c1);
    border: 1px solid #e0e0e0;
    border-radius: 4px;
    cursor: pointer;
    padding: 3px;
    width: 89px;
    box-shadow: 0px 4px 0px #d8e7ff;
    transition: all 0.1s;
    }
    
    
        /* Ensure the chart container scales properly */
        .chart-container {
            position: relative;
            width: 100%;
            max-width: 650px; /* Adjust based on your layout */
            height: 400px;
            margin: auto;
        }

        canvas {
            width: 100% !important;
            height: 100% !important;
            display: block;
        }
    .button:active
     {
  box-shadow: 0px 2px 0px #bf2fad ;
  position: relative;
  top: 2px;
}
  
  </style>
</head>
<body class="hold-transition sidebar-mini layout-fixed">
<!-- Site wrapper -->

<div class="wrapper">
  <!-- Navbar -->
  <nav class="main-header navbar navbar-expand navbar-white navbar-light">
    <!-- Left navbar links -->
    <ul class="navbar-nav">
      <li class="nav-item">
        <a class="nav-link" data-widget="pushmenu" href="#" role="button"><i class="fas fa-bars"></i></a>
      </li>
      <li class="nav-item d-none d-sm-inline-block">
        <a href="#" class="nav-link">Home</a>
      </li>
      <li class="nav-item d-none d-sm-inline-block">
        <a href="#" class="nav-link"></a>
      </li>
     
      
        <div class="logout" style=" margin-left: 543px;">
      <form action="logout1" method="POST">
             <!--  <button type="submit" class="submit-btn">Logout</button>  Button text is "Login" -->
               <!-- From Uiverse.io by JasonMep --> 
             
				<button class="button">Logout
				  <img src="images/logout (2).png" alt="Benz Logo" class="navbar-logo" style="
    width: 25px;">
    </button>
               
        </form>
        </div>
       
        
    </ul>

        <!-- Right navbar links -->
    <ul class="navbar-nav ml-auto">

      </li>

      <!-- Messages Dropdown Menu -->
      <li class="nav-item dropdown">
       
      <li class="nav-item">
        <a class="nav-link" data-widget="fullscreen" href="#" role="button">
          <i class="fas fa-expand-arrows-alt"></i>
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" data-widget="control-sidebar" data-slide="true" href="#" role="button">
          <i class="fas fa-th-large"></i>
        </a>
      </li>
    </ul>
  </nav>
  
  <!-- /.navbar -->
  <!-- /.navbar -->

  <!-- Main Sidebar Container -->
  <aside class="main-sidebar sidebar-dark-primary elevation-4">
    <!-- Brand Logo --

    <!-- Sidebar -->
    <div class="sidebar">
      <!-- Sidebar user (optional) -->
      <div class="user-panel mt-3 pb-3 mb-3 d-flex">
        <div class="image">
         <img src="images/cropped-Kaizenvoiz-logo.png" alt="Benz Logo" class="navbar-logo" style="
    width: 227px;"> </div>
        <div class="info">
          <a href="#" class="d-block"></a>
        </div>
      </div>

      <!-- SidebarSearch Form -->
      <div class="form-inline">
        <div class="input-group" data-widget="sidebar-search">
          <input class="form-control form-control-sidebar" type="search" placeholder="Search" aria-label="Search">
          <div class="input-group-append">
            <button class="btn btn-sidebar">
              <i class="fas fa-search fa-fw"></i>
            </button>
          </div>
        </div>
      </div>

      <!-- Sidebar Menu -->
      <nav class="mt-2">
        <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
          <!-- Add icons to the links using the .nav-icon class
               with font-awesome or any other icon font library -->
          <li class="nav-item">
            <a href="Index.jsp" class="nav-link">
            <img src="images/dashboard_24dp_E8EAED_FILL0_wght400_GRAD0_opsz24.png" alt="dashboard Logo" class="navbar-logo" style="border-radius:10px;width:34px;">
              <p>
                DASHBOARD
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="Charts.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Charts</p>
                </a>
                </li>
              </ul>
         <!--  <li class="nav-item">
            <a href="#" class="nav-link">
           <img src="images/customer-support (1).png" alt="dashboard Logo" class="navbar-logo" style="border-radius:10px;width:37px;">
           
              <p>
                AGENT
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="newagent.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>ADD AGENTS</p>
                </a>
                </li>
              </ul>
              <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="Modifyagent.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Modify Agent</p>
                </a>
                </li>
              </ul>
            </li>
            
          
           <li class="nav-item">
            <a href="#" class="nav-link">
            <img src="images/outbound_24dp_E8EAED_FILL0_wght400_GRAD0_opsz24.png" alt="dashboard Logo" class="navbar-logo" style="border-radius:10px;width:37px;">
           
              <p>
                OUTBOUND
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">            
              <li class="nav-item">
            <a href="#" class="nav-link">
              <i class=""></i>
              <p>Predictive
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
       
              
               <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="pretectiveOBD.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Initiate OBD</p>
                </a>
              </li>
              </ul>
              </li>
              </ul>
              
               <ul class="nav nav-treeview">            
              <li class="nav-item">
            <a href="#" class="nav-link">
              <i class=""></i>
              <p>Progressive
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
         	 <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="Excelsheet.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Initiate OBD</p>
                </a>
              </li>
              
              
            </ul>
             </li>
              </ul>
               <ul class="nav nav-treeview">            
              <li class="nav-item">
            <a href="#" class="nav-link">
              <i class=""></i>
              <p>Campaign
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
         	 <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="campain.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>File Upload</p>
                </a>
              </li>
              
              
            </ul>
            </li>
            </ul>
            </li>
             -->
           
               <li class="nav-item">
            <a href="#" class="nav-link">
               <img src="images/database_24dp_E8EAED_FILL0_wght400_GRAD0_opsz24.png" alt="dashboard Logo" class="navbar-logo" style="border-radius:10px;width:37px;">
              <p>
             	Report
                <i class="fas fa-angle-left right"></i>
              </p>
            </a>
             
            
         	 <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="Pretectivereport.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Agent Details</p>
                </a>
              </li>
              <li class="nav-item">
                <a href="Calltransfer(Predictive).jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Call Details</p>
                </a>
              </li>
              
                <li class="nav-item">
                <a href="campaign(calldetails).jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Verification</p>
                </a>
              </li>
              <li class="nav-item">
                <a href="campaign(CallTransfer).jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Enrollment</p>
                </a>
              </li>
              </ul>
              </li>
              </ul>
             
            
         	 <ul class="nav nav-treeview">
            
                </ul>
              </li>
             
            
      </nav>
      <!-- /.sidebar-menu -->
    </div>
    <!-- /.sidebar -->
  </aside>
  <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1></h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item"><a href="#">Home</a></li>
              <li class="breadcrumb-item"><a href="#">Dashboard</a></li>
              
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

   
  <!--  Main content --> 
    <section class="content">
      <div class="container-fluid">
      <div class="card">
  <div class="card-header">
    SYSTEM CALLS
  </div>
      
         <div class="row" style="margin-top:10px;">
        
          <div class="col-lg-3 col-6">
    
            <div class="small-box bg-info">
              <div class="inner">
              
              
                <h3 id="hddd"></h3>
                <p>Total calls</p>
                
              </div>
              <div class="icon">
                <i class="fas fa-users"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          
          <div class="col-lg-3 col-6">
          
            <div class="small-box bg-success">
              <div class="inner">
               <h3 id="act"></h3>

                <p>Active Calls</p>
              </div>
              <div class="icon">
                <i class="fa fa-user"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
     
          <div class="col-lg-3 col-6">
           
            <div class="small-box bg-warning">
              <div class="inner">
              
                <h3 id="cha"></h3>

                <p>Active Channels</p>
              </div>
              <div class="icon">
                <i class="ion ion-person-add"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          
     
       
          <div class="col-lg-3 col-6">
          
            <div class="small-box bg-danger">
                         <div class="inner">
        <% 
    Connection conn9 = null;
    PreparedStatement  Ps8= null;
    ResultSet Rs8 = null;
    int count8 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn9 = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = "select COUNT(*) as DIALERDTMF from TBL_CALLDETAILS where VAR_REGISTEREDSTATUS='DIALER DTMF'";
        Ps8 = conn9.prepareStatement(query);
      

        // Execute the query
        Rs8 = Ps8.executeQuery();

        if (Rs8.next()) {
            count8 = Rs8.getInt("DIALERDTMF"); // Get the count result
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (Rs8 != null) Rs8.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (Ps8 != null) Ps8.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn9 != null) conn9.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>       
           
				<h3><%= count8 %> </h3>
				<p>Dialer Calls</p>
              </div>
              <div class="icon">
                <i class="ion ion-pie-graph"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
         
        </div>
       
        
        </div>
     
      
  		 <div class="container-fluid">
      <div class="card">
  <div class="card-header">
   AGENTS
  </div>
        <div class="row" style=" margin-top:10px;">
          <div class="col-lg-3 col-6">
            <div class="small-box bg-info">
              <div class="inner">
              
   	<% 
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int count1 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = "select COUNT(VAR_AGENTS_NAME) as user_count from VAR_AGENTS";
          ps = conn.prepareStatement(query);
        
      

        // Execute the query
        rs = ps.executeQuery();

        if (rs.next()) {
            count1 = rs.getInt("user_count"); // Get the count result
        	
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>
              
              
                <h3><%= count1 %> </h3>
                <p>Total Agents</p>
                
              </div>
              <div class="icon">
                <i class="fa fa-user-secret"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          <div class="col-lg-3 col-6">
           
            <div class="small-box bg-success">
              <div class="inner">
                
<% 
    Connection conn1 = null;
    PreparedStatement  ps1= null;
    ResultSet rs1 = null;
    int count = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = "select COUNT(VAR_AGENT_STATUS) as idle_count  from VAR_AGENTS where VAR_AGENT_STATUS='0'";
    
        ps1 = conn.prepareStatement(query);
      

        // Execute the query
        rs1 = ps1.executeQuery();
        

        if (rs1.next()) {
            count = rs1.getInt("idle_count"); // Get the count result
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs1 != null) rs1.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (ps1 != null) ps1.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn1!= null) conn1.close(); } catch (SQLException e) { e.printStackTrace(); }
    }

%> 
              
              
                <h3><%= count %> </h3>

                <p>AGENT IDLE</p>
              </div>
              <div class="icon">
                <i class="ion ion-stats-bars"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
        
          <div class="col-lg-3 col-6">
          
            <div class="small-box bg-warning">
              <div class="inner">
<% 
    Connection conn3 = null;
    PreparedStatement  Ps2= null;
    ResultSet Rs2 = null;
    int count2 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn3 = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = "select COUNT(VAR_AGENT_STATUS) as agent_status from VAR_AGENTS where VAR_AGENT_STATUS='1'";
        Ps2 = conn.prepareStatement(query);
      

        // Execute the query
        Rs2 = Ps2.executeQuery();

        if (Rs2.next()) {
            count2 = Rs2.getInt("agent_status"); // Get the count result
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (Rs2 != null) Rs2.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (Ps2 != null) Ps2.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn3 != null) conn3.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>       
           
				<h3><%= count2 %> </h3>
                <p>AGENT BUSY</p>
              </div>
              <div class="icon">
                <i class="fa fa-user-times"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
       
         <div class="col-lg-3 col-6">
            <!-- small box -->
            <div class="small-box bg-danger">
              <div class="inner">
        <% 
    Connection conn7 = null;
    PreparedStatement  Ps6= null;
    ResultSet Rs6 = null;
    int count6 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn7 = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = " select COUNT(*) AS PREDICTIVE   from TBL_CALLDETAILS where VAR_REGISTEREDSTATUS='PREDICTIVE DIALER_OUT';";
        Ps6 = conn.prepareStatement(query);
      

        // Execute the query
        Rs6 = Ps6.executeQuery();

        if (Rs6.next()) {
            count6 = Rs6.getInt("PREDICTIVE"); // Get the count result
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (Rs6 != null) Rs6.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (Ps6 != null) Ps6.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn7 != null) conn7.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>       
           
				<h3><%= count6 %> </h3>
				<p>Predictive calls</p>
              </div>
              <div class="icon">
                <i class="ion ion-pie-graph"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          </div>
          </div>
          <!-- ./col -->
        </div>
        <!-- /.row -->
        <!-- Main row -->
        
 <div class="container-fluid">
      <div class="card">
  <div class="card-header">
    DATABASE CALLS
  </div>
<div class="row" style=" margin-top:10px;">
          <div class="col-lg-3 col-6">
            <div class="small-box bg-info">
              <div class="inner">
              
              <% 
    Connection conn4 = null;
    PreparedStatement ps3 = null;
    ResultSet Rs3 = null;
    int count3 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn4 = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = "SElECT COUNT(*) as call_count from TBL_CALLDETAILS";
          ps3 = conn4.prepareStatement(query);
        
      

        // Execute the query
        Rs3 = ps3.executeQuery();
		
        if (Rs3.next()) 
        {
            count3 = Rs3.getInt("call_count"); // Get the count result
        	
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (Rs3 != null) Rs3.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (ps3 != null) ps3.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn4 != null) conn4.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>
              
           
                <h3><%= count3 %> </h3>
                <p>ANSWERED CALLS</p>
                
              </div>
              <div class="icon">
                <i class="fas fa-users"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          <div class="col-lg-3 col-6">
           
            <div class="small-box bg-success">
              <div class="inner">
                
<% 
    Connection conn5 = null;
    PreparedStatement  ps4= null;
    ResultSet rs4 = null;
    int count4 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = "select COUNT(VAR_TRANSFERSTATUS) as non_count from TBL_CALL_TRANSFER where VAR_TRANSFERSTATUS ='NOANSWER';";
    
        ps4 = conn.prepareStatement(query);
      

        // Execute the query
        rs4 = ps4.executeQuery();
      

        if (rs4.next()) {
            count4 = rs4.getInt("non_count"); // Get the count result
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs4 != null) rs4.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (ps4 != null) ps4.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn5!= null) conn5.close();} catch (SQLException e) { e.printStackTrace(); }
    }

	%> 
              
              
                <h3><%= count4 %> </h3>

                <p>NO ANSWER</p>
              </div>
              <div class="icon">
              <i class="fas fa-phone-slash"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
        
          <div class="col-lg-3 col-6">
          
            <div class="small-box bg-warning">
              <div class="inner">
<% 
    Connection conn6 = null;
    PreparedStatement  Ps5= null;
    ResultSet Rs5 = null;
    int count5 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn6 = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = "select COUNT(VAR_TRANSFERSTATUS) as transfer_status from TBL_CALL_TRANSFER where VAR_TRANSFERSTATUS ='ANSWER';";
        Ps5 = conn.prepareStatement(query);
      

        // Execute the query
        Rs5 = Ps5.executeQuery();

        if (Rs5.next()) {
            count5 = Rs5.getInt("transfer_status"); // Get the count result
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (Rs5 != null) Rs5.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (Ps5 != null) Ps5.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn5 != null) conn5.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>       
           
				<h3><%= count5 %> </h3>
                <p>TRANSFER CALLS</p>
              </div>
              <div class="icon">
               <i class="fa fa-share"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
       
        <div class="col-lg-3 col-6">
            <!-- small box -->
            <div class="small-box bg-danger">
                  <div class="inner">
        <% 
    Connection conn8 = null;
    PreparedStatement  Ps7= null;
    ResultSet Rs7 = null;
    int count7 = 0; // Initialize count variable

    try {
        // Database connection details
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        String dbUser = "sa";
        String dbPassword = "Muruga275";

        // Establish connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn8 = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Query to count users
        String query = " Select COUNT(*) as Progressive  from TBL_CALLDETAILS where VAR_REGISTEREDSTATUS='PROGRESSIVE DAILER';";
        Ps7 = conn.prepareStatement(query);
      

        // Execute the query
        Rs7 = Ps7.executeQuery();

        if (Rs7.next()) {
            count7 = Rs7.getInt("Progressive"); // Get the count result
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (Rs7 != null) Rs7.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (Ps7 != null) Ps7.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn8 != null) conn8.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>       
           
				<h3><%= count7 %> </h3>
				<p>Progressive calls</p>
              </div>
              <div class="icon">
                <i class="ion ion-pie-graph"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          </div>
          </div>
          <!-- ./col -->
        </div>
        <!-- /.row -->
        <!-- Main row -->
     
        
        
         <div class="container-fluid">
      <div class="card">
  <div class="card-header">
    QUEUE LIST
  </div>
         <div class="row" style="margin-top:10px;">
        
          <div class="col-lg-3 col-6">
            <!-- small box -->
            <div class="small-box bg-info">
              <div class="inner">
              
              
                <h3 id="que"></h3>
                <p>Missed </p>
                
              </div>
              <div class="icon">
            <i class="fa fa-times" aria-hidden="true"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          <!-- ./col -->
          <div class="col-lg-3 col-6">
            <!-- small box -->
            <div class="small-box bg-success">
              <div class="inner">
               <h3 id="ans"></h3>

                <p>ANSWERED</p>
              </div>
              <div class="icon">
                <i class="fa fa-user"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
          <!-- ./col -->
          <div class="col-lg-3 col-6">
            <!-- small box -->
            <div class="small-box bg-warning">
              <div class="inner">
              
                <h3 id="wai"></h3>

                <p>Waiting</p>
              </div>
              <div class="icon">
              <i class="fa fa-spinner" aria-hidden="true"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
    
         
          
          <div class="col-lg-3 col-6">
            <!-- small box -->
            <div class="small-box bg-danger">
              <div class="inner">
              
                <h3 id="avg"></h3>

                <p>AVERAGE</p>
              </div>
              <div class="icon">
                <i class="ion ion-pie-graph"></i>
              </div>
              <a href="#" class="small-box-footer"> <i class="fas fa-arrow-circle-right"></i></a>
            </div>
          </div>
        </div> 
        </div>
        </div>
        </div>
        </section>
   


       
             
             
             <div class="row">
    <!-- Left Column (Inbound Calls) -->
    <section class="col-md-6">
        <div class="card" id="inboundCallCard">
            <div class="card-header">
                <h3 class="card-title">
                    <i class="fas fa-phone-alt mr-1"></i> System Calls
                </h3>
                 <div class="card-tools">
                  <ul class="nav nav-pills ml-auto">
                    <li class="nav-item" id="fullscreen">
                      <a class="nav-link active" href="#revenue-chart" data-toggle="tab">Live</a>
                    </li>
                    
   
                    <li class="nav-item">
                      <a class="nav-link" href="#sales-chart" data-toggle="tab"></a>
                    </li>
                   <li class="nav-item">
    				<a class="nav-link" id="fullscreen-btn" href="#" role="button">
      	  			<i class="fas fa-expand-arrows-alt"></i>
    				</a>
					</li>
            </div>
            <div class="card-body">
                <canvas id="InboundChart" width="400" height="300"></canvas>
            </div>
        </div>
    </section>

    <!-- Right Column (Outbound Calls) -->
    <section class="col-md-6">
        <div class="card" id="outboundCallCard">
            <div class="card-header">
                <h3 class="card-title">
                    <i class="fas fa-phone-volume mr-1"></i> Active Calls
                </h3>
            </div>
            <div class="card-body">
                <canvas id="OutboundChart" width="400" height="300"></canvas>
            </div>
        </div>
    </section>
</div>      
     <script>
    var cardElem = document.getElementById("inboundCallCard"); // Selects the card

    document.getElementById("fullscreen-btn").addEventListener("click", function () {
        if (!document.fullscreenElement) {
            if (cardElem.requestFullscreen) {
                cardElem.requestFullscreen();
            } else if (cardElem.webkitRequestFullscreen) { // Safari
                cardElem.webkitRequestFullscreen();
            } else if (cardElem.msRequestFullscreen) { // IE11
                cardElem.msRequestFullscreen();
            }
        } else {
            if (document.exitFullscreen) {
                document.exitFullscreen();
            } else if (document.webkitExitFullscreen) {
                document.webkitExitFullscreen();
            } else if (document.msExitFullscreen) {
                document.msExitFullscreen();
            }
        }
    });
</script>
     

                  </ul>
                </div>
              </div><!-- /.card-header -->
                

<%
    response.setContentType("application/json");
    JSONObject jsonResponse = new JSONObject();

    Connection conn10 = null;
    PreparedStatement stmtInbound = null, stmtOutbound = null;
    ResultSet rsInbound = null, rsOutbound = null;

    try {
        // Load SQL Server driver
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

        // Database Connection
        String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER;user=sa;password=Muruga275";
        conn = DriverManager.getConnection(dbURL);

        // ✅ UPDATE THE COLUMN NAME IF NEEDED (E.g., 'direction' instead of 'call_type')
        String sqlInbound = "SELECT COUNT(VAR_STATUS) AS INBOUND FROM TBL_CALLDETAILS WHERE VAR_STATUS='1' AND VAR_CALL_TYPE='INBOUND'";
        stmtInbound = conn.prepareStatement(sqlInbound);
        rsInbound = stmtInbound.executeQuery();
        jsonResponse.put("INBOUND_CALLS", rsInbound.next() ? rsInbound.getInt("INBOUND") : 0);

        String sqlOutbound = "  Select COUNT(VAR_STATUS) as OUTBOUND from TBL_CALLDETAILS where VAR_STATUS='1' and VAR_CALL_TYPE='OUTBOUND'";
        stmtOutbound = conn.prepareStatement(sqlOutbound);
        rsOutbound = stmtOutbound.executeQuery();
        jsonResponse.put("OUTBOUND_CALLS", rsOutbound.next() ? rsOutbound.getInt("OUTBOUND") : 0);

        // Output JSON response
        //out.print(jsonResponse.toString());

    } catch (SQLException e) {
        jsonResponse.put("error", "SQL Error: " + e.getMessage());
        out.print(jsonResponse.toString());
    } catch (Exception e) {
        jsonResponse.put("error", "General Error: " + e.getMessage());
        out.print(jsonResponse.toString());
    } finally {
        try { if (rsInbound != null) rsInbound.close(); } catch (SQLException ignored) {}
        try { if (stmtInbound != null) stmtInbound.close(); } catch (SQLException ignored) {}
        try { if (rsOutbound != null) rsOutbound.close(); } catch (SQLException ignored) {}
        try { if (stmtOutbound != null) stmtOutbound.close(); } catch (SQLException ignored) {}
        try { if (conn10!= null) conn10.close(); } catch (SQLException ignored) {}
    }
%>


 



<script>
let callData = <%= jsonResponse.toString() %>;
console.log("Call Data from JSP:", callData);

document.addEventListener("DOMContentLoaded", function () {
    const ctx = document.getElementById('InboundChart').getContext('2d');

    let myChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Inbound Calls', 'Outbound Calls'], // Two bars
            datasets: [{
                label: 'Number of Calls',
                data: [callData.INBOUND_CALLS, callData.OUTBOUND_CALLS],  // ✅ Use JSON values
                backgroundColor: ['#28a745', '#dc3545'], // Green (Inbound), Red (Outbound)
                borderColor: '#ffffff',
                borderWidth: 5
            }]
        },
        options: {
            scales: {
                yAxes: [{
                    ticks: {
                        beginAtZero: true,
                        stepSize:2
                    }
                }]
            }
        }
    });
    // Function to fetch updated data from JSP
    function fetchUpdatedData() {
        fetch(window.location.href)  // Calls the same JSP file
            .then(response => response.text()) 
            .then(text => {
                // Extract JSON from the page
                const jsonMatch = text.match(/let callData = (.*?);/);
                if (jsonMatch) {
                    let updatedCallData = JSON.parse(jsonMatch[1]);
                    console.log("Updated Call Data:", updatedCallData);

                    // Update Chart Data
                    myChart.data.datasets[0].data = [updatedCallData.INBOUND_CALLS, updatedCallData.OUTBOUND_CALLS];
                    myChart.update();
                }
            })
            .catch(error => console.error("Error fetching updated data:", error));
    }

    // Refresh every second
    setInterval(fetchUpdatedData, 1000);
});
</script> 





<script>
document.addEventListener("DOMContentLoaded", function () {
    const ctx = document.getElementById('OutboundChart').getContext('2d');

    let colors = ['#3a3ab5', '#dc3545', '#28a745', '#ffcc00', '#17a2b8']; // Array of colors
    let colorIndex = 0; // Index to track current color

    const myChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Active Calls'],
            datasets: [{
                label: 'Number of Active Calls',
                data: [0],  // Initial value set to 0
                backgroundColor: colors[colorIndex],  // Set initial color
                borderColor: '#f5f5f5',
                borderWidth: 4
            }]
        },
        options: {
            scales: {
            	 yAxes: [{
                     ticks: {
                         beginAtZero: true,
                         stepSize:2
                     }
                 }]
            },
            barThickness: 50
        }
    });

    // Function to fetch data and update chart dynamically
    function fetchData() {
        $.ajax({
            url: 'http://192.168.5.57:8080/service/rest/api/v2/callinfo',
            type: 'GET',
            dataType: 'json',
            success: function (data) {
                console.log("API Response: ", data);

                const activeCallsCount = data.ACTIVE_CALLS;

                if (!isNaN(activeCallsCount)) {
                    // If call count changes, update color
                    if (myChart.data.datasets[0].data[0] !== activeCallsCount) {
                        colorIndex = (colorIndex + 1) % colors.length; // Cycle through colors
                    }

                    // Update chart data and color
                    myChart.data.datasets[0].data[0] = activeCallsCount;
                    myChart.data.datasets[0].backgroundColor = colors[colorIndex];

                    myChart.update();
                } else {
                    console.error("Invalid data received from API");
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                console.error('Error fetching data:', textStatus, errorThrown);
            }
        });
    }

    // Fetch new data every 1 second
    setInterval(fetchData, 1000);

    // Initial fetch
    fetchData();
});

            </script>
 
  
  
            </section>
  
          
          </section>
         
      </div><!-- /.container-fluid -->
  

             

  <!-- Control Sidebar -->
  <aside class="control-sidebar control-sidebar-dark">
    <!-- Control sidebar content goes here -->
  </aside>
  <!-- /.control-sidebar -->
</div>
<!-- ./wrapper -->



  
    
    
     
    
    <footer class="main-footer">
    <strong>Copyright &copy; 2023-2024 <a href="https://kaizenvoiz.com">Kaizenvoiz</a>.</strong>
    All rights reserved.
    <div class="float-right d-none d-sm-inline-block">
      <b>Version</b> 3.2.0
    </div>
  </footer>
   <!-- Control Sidebar -->
  <aside class="control-sidebar control-sidebar-dark">
    <!-- Control sidebar content goes here -->
  </aside>
<!-- jQuery -->
<%-- <script src="/plugins/bootstrap/js/bootstrap.bundle.min.js"></script> --%>
 
   <%-- <script src="/plugins/jquery-knob/jquery.knob.min.js"></script> --%>
   <script src="plugins/jquery-knob/jquery.knob.min.js"></script>
   <script src="css/css/js/pages/dashboard.js"></script> 
   <script src="js/js/demo.js"></script>
<!-- Bootstrap 4 -->

<!-- overlayScrollbars -->
<script src="plugins/overlayScrollbars/js/jquery.overlayScrollbars.min.js"></script>
<!-- AdminLTE App -->
<script src="css/css/js/adminlte.min.js"></script>
<script src="plugins/jquery/jquery.min.js"></script>
 <script src="plugins/jquery-ui/jquery.ui.min.js"></script>
<!-- AdminLTE for demo purposes -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- jQuery UI 1.11.4 -->
<script src="plugins/jquery-ui/jquery-ui.min.js"></script>
<!-- Resolve conflict in jQuery UI tooltip with Bootstrap tooltip -->
<script>
  $.widget.bridge('uibutton', $.ui.button)
</script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- ChartJS -->
<script src="plugins/chart.js/Chart.min.js"></script>
<!-- Sparkline -->

<script src="plugins/sparklines/sparkline.js"></script>
<!-- JQVMap -->
<script src="plugins/jqvmap/jquery.vmap.min.js"></script>
<script src="plugins/jqvmap/maps/jquery.vmap.usa.js"></script>
<!-- jQuery Knob Chart -->
<script src="plugins/jquery-knob/jquery.knob.min.js"></script>
<!-- daterangepicker -->
<script src="plugins/moment/moment.min.js"></script>
<script src="plugins/daterangepicker/daterangepicker.js"></script>
<!-- Tempusdominus Bootstrap 4 -->
<script src="plugins/tempusdominus-bootstrap-4/js/tempusdominus-bootstrap-4.min.js"></script>
<!-- Summernote -->
<script src="plugins/summernote/summernote-bs4.min.js"></script>
<!-- overlayScrollbars -->
<script src="plugins/overlayScrollbars/js/jquery.overlayScrollbars.min.js"></script>
<!-- AdminLTE App -->
<script src="css/css/js/adminlte.js"></script>
<!-- AdminLTE for demo purposes -->
<script src="css/css/js/demo.js"></script>
<!-- AdminLTE dashboard demo (This is only for demo purposes) -->
<script src="css/css/js/pages/dashboard.js"></script>


<script>
    $(document).ready(function() { 
        function fetchTotalCalls() {
            $.ajax({
                url: 'http://192.168.5.57:8080/app/rest/api/v2/callinfo',
                method: 'GET',
                success: function(data) {
                    console.log('API Response:', data);
                    $('#hddd').text(data.TOTAL_CALLS || 'N/A');
                },
                error: function(error) {
                    console.error('Error fetching API 1', error);
                    $('#hddd').text("");
                }
            });
        }

        function fetchActiveCalls() {
            $.ajax({
                url: 'http://192.168.5.57:8080/app/rest/api/v2/callinfo',
                method: 'GET',
                success: function(data) {
                    console.log('API 2 Response:', data);
                    $('#act').text(data.ACTIVE_CALLS || 'Data not available.');
                },
                error: function(error) {
                    console.error('Error fetching API 2', error);
                    $('#act').text('');
                }
            });
        }

        function fetchActiveChannels() {
            $.ajax({
                url: 'http://192.168.5.57:8080/app/rest/api/v2/callinfo',
                method: 'GET',
                success: function(data) {
                    console.log('API 3 Response:', data);
                    $('#cha').text(data.ACTIVE_CHANNELS || 'Data not available.');
                },
                error: function(error) {
                    console.error('Error fetching API 3', error);
                    $('#cha').text('');
                }
            });
        }

        function fetchMissedCalls() {
            $.ajax({
                url: 'http://192.168.5.57:8080/app/rest/api/v2/queuestatus',
                method: 'GET',
                success: function(data) {
                    console.log('API 4 Response:', data);
                    $('#que').text(data.Missed || 'Data not available.');
                },
                error: function(error) {
                    console.error('Error fetching API 4', error);
                    $('#que').text('');
                }
            });
        }

        function fetchAnsweredCalls() {
            $.ajax({
                url: 'http://192.168.5.57:8080/app/rest/api/v2/queuestatus',
                method: 'GET',
                success: function(data) {
                    console.log('API 5 Response:', data);
                    $('#ans').text(data.Answered || 'Data not available.');
                },
                error: function(error) {
                    console.error('Error fetching API 5', error);
                    $('#ans').text('');
                }
            });
        }

        function fetchWaitingCalls() {
            $.ajax({
                url: 'http://192.168.5.57:8080/app/rest/api/v2/queuestatus',
                method: 'GET',
                success: function(data) {
                    console.log('API 6 Response:', data);
                    $('#wai').text(data.Waiting || 'Data not available.');
                },
                error: function(error) {
                    console.error('Error fetching API 6', error);
                    $('#wai').text('');
                }
            });
        }

        function fetchAverageCalls() {
            $.ajax({
                url: 'http://192.168.5.57:8080/app/rest/api/v2/queuestatus',
                method: 'GET',
                success: function(data) {
                    console.log('API 7 Response:', data);
                    $('#avg').text(data.Average || 'Data not available.');
                },
                error: function(error) {
                    console.error('Error fetching API 7', error);
                    $('#avg').text('');
                }
            });
        }

        // Initial API calls
        fetchTotalCalls();
        fetchActiveCalls();
        fetchActiveChannels();
        fetchMissedCalls();
        fetchAnsweredCalls();
        fetchWaitingCalls();
        fetchAverageCalls();

        // Set intervals for each API refresh (in milliseconds)
        setInterval(fetchTotalCalls,  2000);     // Refresh every 1 sec
        setInterval(fetchActiveCalls, 2000);    // Refresh every  1 sec
        setInterval(fetchActiveChannels,2000); // Refresh every 1 sec
        setInterval(fetchMissedCalls, 3000);    // Refresh every  1 sec
        setInterval(fetchAnsweredCalls, 3000);  // Refresh every  1 sec
        setInterval(fetchWaitingCalls, 3000);   // Refresh every  1 sec
        setInterval(fetchAverageCalls, 3000);   // Refresh every  1 sec

    });
</script>

</body>
</html>