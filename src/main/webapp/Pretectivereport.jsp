<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="org.json.JSONObject" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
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
   <link rel="stylesheet" href="https://cdn.datatables.net/1.10.24/css/jquery.dataTables.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/buttons/1.7.1/css/buttons.dataTables.min.css">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/1.7.1/js/dataTables.buttons.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.1.3/jszip.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/1.7.1/js/buttons.html5.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/1.7.1/js/buttons.print.min.js"></script>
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
 /* Center align the date picker form */
.date-picker-container {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 15px;
    margin: 5px auto;
    padding: 5px;
    background-color: #f8f9fa;
    border-radius: 0px;
    box-shadow: 0px 0px rgb(204 201 201 / 10%);
}

/* Style for labels */
.date-picker-container label {
    font-weight: bold;
    text-align: center;
}

/* Style for input fields */
.date-picker-container input {
    padding: 8px;
    width: 150px;
    border: 1px solid #ced4da;
    border-radius: 5px;
    text-align: center;
    outline: none;
    transition: 0.3s;
}

/* Input hover effect */
.date-picker-container input:hover {
    border-color: #007bff;
}

/* Style for submit button */
.filter-btn {
    padding: 8px 15px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: 0.3s;
    text-align: center;
}

/* Button hover effect */
.filter-btn:hover {
    background-color: #0056b3;
}

/* Responsive adjustments */
@media (max-width: 768px) {
    .date-picker-container {
        flex-direction: column;
        text-align: center;
        width: 100%;
    }
}
 
.table-containerdata {
            background-color: #ffffff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            width: 100%;
            margin: auto;
        }
        table.dataTable {
            width: 100%;
        }
        table.dataTable thead {
            background-color: #f0f8ff; /* AliceBlue */
            color: #00008b;           /* DarkBlue */
        }
        table.dataTable tbody tr:nth-child(even) {
            background-color: #e6f7ff; /* Light cyan */
        }
        table.dataTable tbody tr:nth-child(odd) {
            background-color: #ffffff; /* White */
        }
        .btn-custom {
            background-color: #4CAF50; /* Green */
            color: white;
        }
        .dataTables_wrapper {
            overflow: auto;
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
   
       
        
    </ul>

        <!-- Right navbar links -->
    <ul class="navbar-nav ml-auto">
      <!-- Navbar Search -->
     <!--  <li class="nav-item">
        <a class="nav-link" data-widget="navbar-search" href="#" role="button">
          <i class="fas fa-search"></i>
        </a>
        <div class="navbar-search-block">
          <form class="form-inline">
            <div class="input-group input-group-sm">
              <input class="form-control form-control-navbar" type="search" placeholder="Search" aria-label="Search">
              <div class="input-group-append">
                <button class="btn btn-navbar" type="submit">
                  <i class="fas fa-search"></i>
                </button>
                <button class="btn btn-navbar" type="button" data-widget="navbar-search">
                  <i class="fas fa-times"></i>
                </button>
              </div>
            </div>
          </form>
        </div> -->
      </li>

      <!-- Messages Dropdown Menu -->
      <li class="nav-item dropdown">
       <!--  <a class="nav-link" data-toggle="dropdown" href="#">
          <i class="far fa-comments"></i>
          <span class="badge badge-danger navbar-badge">3</span>
        </a>
        <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right"> -->
         <!--  <a href="#" class="dropdown-item">
            Message Start
          <div class="media">
              <img src="../../dist/img/user1-128x128.jpg" alt="User Avatar" class="img-size-50 mr-3 img-circle">
              <div class="media-body">
                <h3 class="dropdown-item-title">
                  Brad Diesel
                  <span class="float-right text-sm text-danger"><i class="fas fa-star"></i></span>
                </h3>
                <p class="text-sm">Call me whenever you can...</p>
                <p class="text-sm text-muted"><i class="far fa-clock mr-1"></i> 4 Hours Ago</p>
              </div>
            </div>
            Message End
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item">
            Message Start
            <div class="media">
              <img src="../../dist/img/user8-128x128.jpg" alt="User Avatar" class="img-size-50 img-circle mr-3">
              <div class="media-body">
                <h3 class="dropdown-item-title">
                  John Pierce
                  <span class="float-right text-sm text-muted"><i class="fas fa-star"></i></span>
                </h3>
                <p class="text-sm">I got your message bro</p>
                <p class="text-sm text-muted"><i class="far fa-clock mr-1"></i> 4 Hours Ago</p>
              </div>
            </div>
            Message End
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item">
            Message Start
            <div class="media">
              <img src="../../dist/img/user3-128x128.jpg" alt="User Avatar" class="img-size-50 img-circle mr-3">
              <div class="media-body">
                <h3 class="dropdown-item-title">
                  Nora Silvester
                  <span class="float-right text-sm text-warning"><i class="fas fa-star"></i></span>
                </h3>
                <p class="text-sm">The subject goes here</p>
                <p class="text-sm text-muted"><i class="far fa-clock mr-1"></i> 4 Hours Ago</p>
              </div>
            </div>
            Message End
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item dropdown-footer">See All Messages</a>
        </div> -->
      </li>
      <!-- Notifications Dropdown Menu -->
     <!--  <li class="nav-item dropdown">
      
           <a class="nav-link" data-toggle="dropdown" href="#">
          <i class="far fa-bell"></i>
          <span class="badge badge-warning navbar-badge">15</span>
        </a>
        <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right">
          <span class="dropdown-item dropdown-header">15 Notifications</span>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item">
            <i class="fas fa-envelope mr-2"></i> 4 new messages
            <span class="float-right text-muted text-sm">3 mins</span>
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item">
            <i class="fas fa-users mr-2"></i> 8 new details 
            <span class="float-right text-muted text-sm">12 hours</span>
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item">
            <i class="fas fa-file mr-2"></i> 3 new reports
            <span class="float-right text-muted text-sm">2 days</span>
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item dropdown-footer">See All Notifications</a>
        </div>
      </li> -->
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
                <a href="Console.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Console</p>
                </a>
                </li>
              </ul>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="Charts.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Charts</p>
                </a>
                </li>
              </ul>
        <!--   <li class="nav-item">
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
              <li class="breadcrumb-item"><a href="#">Outbound</a></li>
              <li class="breadcrumb-item"><a href="#">Report</a></li>
              <li class="breadcrumb-item"><a href="#">Call Details</a></li>
              
             
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>
   <div class="container" style="margin-top: 0px;">
        <div class="row">
            <div class="col-md-12 table-containerdata">
                <h2>Agent  Call Details</h2>
                  <!-- Date Picker Form -->
    <form method="get" class="date-picker-container">
        <div class="date-picker-container">
    <label for="fromDate">From Date:</label>
    <input type="date" id="fromDate" name="fromDate">
    
    <label for="toDate">To Date:</label>
    <input type="date" id="toDate" name="toDate">
    
    <button class="filter-btn">Filter</button>
</div>
        
    </form>

     <div class="table-responsive">
                    <table id="dataTable" class="display table table-striped table-bordered">
                        <thead>
                            <tr>
                            <th>SNO</th>
                           	<th>CALLERID</th>
                           	<th>UNIQUEID</th>
                           	<th>CONTRACTNO</th>
                           	<th>CONVERSATIONID</th>
                           	<th>CALLED DATE</th>
                           	<th>CALL START TIME</th>
                           	<th>DURATION</th>
                           	<th>DNIS</th>
                           	<th>CHANNELID</th>
                           	<th>REGISTEREDSTATUS</th>
                           	<th>LANGUAGE</th>
                           	</tr>
                           	</thead>
                           	</thead>
                           	<tbody>
                           	
                           	
		<%
            String jdbcURL = "jdbc:sqlserver://localhost:1433;databaseName=BENZ_DB";
            String jdbcUsername = "sa";
            String jdbcPassword = "yogesh";

            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                // Load the JDBC driver
                Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

                // Establish the connection
                conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

                // Create a statement
                stmt = conn.createStatement();
                

                // Execute a query
                String sql = "SELECT SNO as column1 ,VAR_CALLERID as column2,VAR_UNIQUEID as column3,VAR_CONTRACTNO as column4,VAR_CONVERSATIONID as column5,VAR_CALLED_DATE as column6,VAR_CALL_START_TIME as column7,VAR_CALL_END_TIME as column8,VAR_DURATION as column9,VAR_DNIS as column10, VAR_CHANNELID as column11,VAR_REGISTEREDSTATUS as column12, var_LANGUAGE as column 13 FROM TBL_CALLDETAILS";
               
                rs = stmt.executeQuery(sql);
                
             	
              
                while (rs.next()) {
                    String column1 = rs.getString("column1");
                    String column2 = rs.getString("column2");
                    String column3 = rs.getString("column3");
                    String column4 = rs.getString("column4");
                    String column5 = rs.getString("column5");
                    String column6 = rs.getString("column6");
                    String column7 = rs.getString("column7");
                    String column8 = rs.getString("column8");
                    String column9 = rs.getString("column9");
                    String column10 = rs.getString("column10");
                    String column11 = rs.getString("column11");
                    String column12 = rs.getString("column12");
                    String column13 = rs.getString("column13");
                    
                    out.println("<tr>");
                    out.println("<td>" + column1 + "</td>");
                    out.println("<td>" + column2 + "</td>");
                    out.println("<td>" + column3 + "</td>");
                    out.println("<td>" + column4 + "</td>");
                    out.println("<td>" + column5 + "</td>");
                    out.println("<td>" + column6 + "</td>");
                    out.println("<td>" + column7 + "</td>");
                    out.println("<td>" + column8 + "</td>");
                    out.println("<td>" + column9 + "</td>");
                    out.println("<td>" + column10 + "</td>");
                    out.println("<td>" + column11 + "</td>");
                    out.println("<td>" + column12 + "</td>");
                    out.println("<td>" + column13 + "</td>");
                    out.println("</tr>");
                } 
                out.println("</table>");
            } catch (Exception e) {
                e.printStackTrace();
                out.println("An error occurred while connecting to the database or retrieving data.");
            } finally 
            	{
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        %>
        </tbody>
        </table>    </div>
</div>

<script>
    $(document).ready(function() {
        $('#dataTable').DataTable({
            "paging": true,
            "pageLength": 20,
            "searching": true,
            "scrollX": true,
            "scrollY": 400,
            "dom": 'Bfrtip',
            "buttons": [
                'excelHtml5',
                'pdfHtml5'
            ],
        });
    });
</script>
      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFY5mUHB+pUu33D5Roh7YvvAEO3sY3z9ZZTtmI3Qf5CX0LRN5q+8nbTov4" crossorigin="anonymous"></script>
     
                </div>
            </div>
        </div>
    </div>
<script src="js/js/demo.js"></script>
<script src="plugins/overlayScrollbars/js/jquery.overlayScrollbars.min.js"></script>
<!-- AdminLTE App -->
<script src="css/css/js/adminlte.min.js"></script>
<script src="plugins/jquery/jquery.min.js"></script>
 <script src="plugins/jquery-ui/jquery.ui.min.js"></script>
<script src="plugins/jquery-ui/jquery-ui.min.js"></script>
<script>
  $.widget.bridge('uibutton', $.ui.button)
</script>
<script src="plugins/datatables/jquery.dataTables.min.js"></script>
<script src="plugins/datatables-bs4/js/dataTables.bootstrap4.min.js"></script>
<script src="plugins/datatables-responsive/js/dataTables.responsive.min.js"></script>
<script src="plugins/datatables-responsive/js/responsive.bootstrap4.min.js"></script>
<script src="plugins/datatables-buttons/js/dataTables.buttons.min.js"></script>
<script src="plugins/datatables-buttons/js/buttons.bootstrap4.min.js"></script>
<script src="plugins/pdfmake/pdfmake.min.js"></script>
<script src="plugins/pdfmake/vfs_fonts.js"></script>
<script src="plugins/datatables-buttons/js/buttons.html5.min.js"></script>
<script src="plugins/datatables-buttons/js/buttons.print.min.js"></script>
<script src="plugins/datatables-buttons/js/buttons.colVis.min.js"></script>

    
   
    
</body>
</html>
   
  