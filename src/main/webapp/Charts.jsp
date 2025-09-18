<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat, org.json.JSONArray, org.json.JSONObject,java.util.*,java.util.stream.Collectors" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="icon" href="images/favicon (1).ico">
<!-- <meta http-equiv="refresh" content="10">  -->
<title>BENZ_DEMO_Dashboard</title>
   <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
 
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- ApexCharts JS -->
    <script src="https://cdn.jsdelivr.net/npm/apexcharts"></script>
 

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
   .chart-container {
            width: 100%;
            height: 414px;
            background: #f8f9fa;
            border-radius: 10px;
            padding: 10px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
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
            </li> -->
            
           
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
<div class="content-wrapper" style="min-height: 79.6666px;">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
       <div class="row">
        <!-- Chart 1 -->
        <div class="col-md-6">
            <div id="chart1" class="chart-container" style="min-height: 415px;"></div>
        </div>

        <!-- Chart 2 -->
        <div class="col-md-6">
            <div id="chart2" class="chart-container" style="min-height:415px;"></div>
        </div>
    </div>
    <div class="row mt-3">
        <!-- Chart 3 -->
        <div class="col-md-6">
            <div id="chart3" class="chart-container"></div>
        </div>

        <!-- Chart 4 -->
        <div class="col-md-6">
            <div id="chart4" class="chart-container"></div>
        </div>
    </div>
</div>
       </section></div>
<!-- 
<script>
    function createChart(container, data) {
        var options = {
            chart: {
                type: "bar",
                height: 250
            },
            series: [{
                name: "Sales",
                data: data
            }],
            xaxis: {
                categories: ["Jan", "Feb", "Mar", "Apr", "May"]
            }
        };

        var chart = new ApexCharts(document.querySelector(container), options);
        chart.render();
    }

    // Render charts
  //  createChart("#chart1", [10, 20, 30, 40, 50]);
    createChart("#chart2", [50, 40, 30, 20, 10]);
    createChart("#chart3", [15, 25, 35, 45, 55]);
    createChart("#chart4", [5, 15, 25, 35, 45]);
</script>
 -->
<%
    // MSSQL Database connection
    String dbURL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
    String user = "sa";
    String password = "Muruga275";

    int zeroToSixty = 0, sixtyToOneTwenty = 0, oneTwentyToThreeHundred = 0, aboveThreeHundred = 0;

    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        Connection conn = DriverManager.getConnection(dbURL, user, password);
        Statement stmt = conn.createStatement();

        String sql = "SELECT " +
                     "COUNT(CASE WHEN VAR_DURATION BETWEEN 0 AND 60 THEN 1 END) AS zeroToSixty, " +
                     "COUNT(CASE WHEN VAR_DURATION BETWEEN 61 AND 120 THEN 1 END) AS sixtyToOneTwenty, " +
                     "COUNT(CASE WHEN VAR_DURATION BETWEEN 121 AND 300 THEN 1 END) AS oneTwentyToThreeHundred, " +
                     "COUNT(CASE WHEN VAR_DURATION > 300 THEN 1 END) AS aboveThreeHundred " +
                     "FROM TBL_CALLDETAILS";

        ResultSet rs = stmt.executeQuery(sql);

        if (rs.next()) {
            zeroToSixty = rs.getInt("zeroToSixty");
            sixtyToOneTwenty = rs.getInt("sixtyToOneTwenty");
            oneTwentyToThreeHundred = rs.getInt("oneTwentyToThreeHundred");
            aboveThreeHundred = rs.getInt("aboveThreeHundred");
        }

        rs.close();
        stmt.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        let callData = {
            zeroToSixty: <%= zeroToSixty %>,
            sixtyToOneTwenty: <%= sixtyToOneTwenty %>,
            oneTwentyToThreeHundred: <%= oneTwentyToThreeHundred %>,
            aboveThreeHundred: <%= aboveThreeHundred %>
        };

        var options = {
            series: [{
                name: "Answered Calls",
                data: [
                    callData.zeroToSixty,
                    callData.sixtyToOneTwenty,
                    callData.oneTwentyToThreeHundred,
                    callData.aboveThreeHundred
                ]
            }],
            chart: {
                type: "bar",
                height: 400,
                toolbar: {
                    show: false
                }
            },
            colors: ["#3498db", "#2ecc71", "#f1c40f", "#e74c3c"], // Different colors for bars
            plotOptions: {
                bar: {
                    horizontal: false,
                    columnWidth: "60%",  // Adjust bar thickness
                    endingShape: "rounded"
                }
            },
            dataLabels: {
                enabled: true
            },
            xaxis: {
                categories: ["0-60 sec", "61-120 sec", "121-300 sec", "Above 300 sec"]
            },
            yaxis: {
                title: {
                    text: "Number of Calls"
                }
            },
            tooltip: {
                y: {
                    formatter: function (val) {
                        return val + " calls";
                    }
                }
            }
        };

        var chart = new ApexCharts(document.querySelector("#chart1"), options);
        chart.render();

        // Refresh data every 5 seconds
        function fetchUpdatedData() {
            location.reload();
        }

    });
</script>


 <%
    // Database Connection
    String dbL = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
    String user1 = "sa";
    String passord = "Muruga275";

    JSONObject donutData = new JSONObject();

    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        Connection conn01 = DriverManager.getConnection(dbL, user1, passord);

        // Queries
        String queryDial = "SELECT COUNT(*) AS count FROM TBL_CALLDISCONNECT WHERE VAR_MENU=?";
        String queryAnsweredCalls = "SELECT COUNT(*) AS count FROM TBL_CALLDETAILS";

        // Prepared Statements
        PreparedStatement psDial = conn01.prepareStatement(queryDial);
        PreparedStatement psAnsweredCalls = conn01.prepareStatement(queryAnsweredCalls);

        // Initialize values with 0
        donutData.put("Dial", 0);
        donutData.put("ProgressiveDial", 0);
        donutData.put("DialSubRoutine", 0);
        donutData.put("AnsweredCalls", 0);

        // Execute queries with different values for VAR_MENU
        String[] menus = { "Dial", "PROGRESSIVE DIAL", "DIAL SUB ROUTINE" };
        String[] jsonKeys = { "Dial", "ProgressiveDial", "DialSubRoutine" };

        for (int i = 0; i < menus.length; i++) {
            psDial.setString(1, menus[i]);
            ResultSet rs4 = psDial.executeQuery();
            if (rs4.next()) {
                donutData.put(jsonKeys[i], rs4.getInt("count"));
            }
            rs4.close();
        }

        ResultSet rs4 = psAnsweredCalls.executeQuery();
        if (rs4.next()) {
            donutData.put("AnsweredCalls", rs4.getInt("count"));
        }
        rs4.close();

        // Close connections
        psDial.close();
        psAnsweredCalls.close();
        conn01.close();

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<script>
    var labels = ["Dial", "Progressive Dial", "Dial Sub Routine", "Answered Calls"];
    var dataValues = [
        <%= donutData.getInt("Dial") %>,
        <%= donutData.getInt("ProgressiveDial") %>,
        <%= donutData.getInt("DialSubRoutine") %>,
        <%= donutData.getInt("AnsweredCalls") %>
    ];

    var options = {
        series: dataValues,
        chart: { type: "donut", height: 350 },
        labels: labels,
        colors: ["#008FFB", "#00E396", "#FEB019", "#FF4560"],
        title: { text: "Call Disconnect & Answered Calls", align: "center" },
        dataLabels: { enabled: true },
        legend: { position: "bottom" }
    };

    var chart = new ApexCharts(document.querySelector("#chart2"), options);
    chart.render();
</script>


<%
        // Database connection setup
        Connection conn= null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        List<Integer> totalCallsList = new ArrayList<>();
        List<Integer> averageCallsList = new ArrayList<>();
        List<String> monthsList = new ArrayList<>();
        
        try {
        	 	String dbU = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
        	    String use = "sa";
        	    String passw = "Muruga275";
        	    Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            	conn = DriverManager.getConnection(dbU, use, passw);

            // SQL query to get total and average calls per month
            String sql = "SELECT " +
                         "YEAR(VAR_CALLED_DATE) AS year, " +
                         "MONTH(VAR_CALLED_DATE) AS month, " +
                         "COUNT(*) AS total_calls, " +
                         "AVG(COUNT(*)) OVER () AS average_calls_per_month " +
                         "FROM TBL_CALLDETAILS " +
                         "WHERE VAR_CALLED_DATE >= DATEADD(MONTH, -12, GETDATE()) " +
                         "GROUP BY YEAR(VAR_CALLED_DATE), MONTH(VAR_CALLED_DATE) " +
                         "ORDER BY year ASC, month ASC";
                         
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();

            // Loop to extract data from ResultSet and add to lists
            while (rs.next()) {
                int totalCalls = rs.getInt("total_calls");
                int averageCalls = rs.getInt("average_calls_per_month");
                String month = rs.getString("month");
                
                totalCallsList.add(totalCalls);
                averageCallsList.add(averageCalls);
                monthsList.add(month);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        // Convert Integer lists to String for JavaScript
        String totalCallsStr = totalCallsList.stream()
                                              .map(String::valueOf)
                                              .collect(Collectors.joining(","));
        String averageCallsStr = averageCallsList.stream()
                                                  .map(String::valueOf)
                                                  .collect(Collectors.joining(","));
        String monthsStr = String.join(",", monthsList);
    %>

    <!-- ApexCharts Script -->
    <script type="text/javascript">
        var options = {
            chart: {
                type: 'line',
                height: 350,
                stacked: false
            },
            series: [{
                name: 'Total Calls',
                type: 'column',
                data: [<%= totalCallsStr %>]
            }, {
                name: 'Average Calls per Month',
                type: 'line',
                data: [<%= averageCallsStr %>]
            }],
            colors: ['#FF5733', '#33B5FF'], // Multiple colors for line and column
            stroke: {
                width: [0, 4] // For line chart to have thicker line
            },
            title: {
                text: 'Monthly Call Data(Total & Avg)',
                align: 'center'
            },
            xaxis: {
                categories: [<%= monthsStr %>],
                title: {
                    text: 'Month'
                }
            },
            yaxis: [{
                title: {
                    text: 'Total Calls'
                }
            }, {
                opposite: true,
                title: {
                    text: 'Average Calls'
                }
            }],
            tooltip: {
                shared: true,
                intersect: false
            }
        };

        var chart = new ApexCharts(document.querySelector("#chart3"), options);
        chart.render();
    </script>
    
    
  
<%
	// Database connection setup
	Connection conn03= null;
	PreparedStatement stmt01 = null;
	ResultSet rs1 = null;

    String db = "jdbc:sqlserver://192.168.5.57:1433;databaseName=DIALER";
    String usr = "sa";
    String passwod = "Muruga275";

    JSONArray data = new JSONArray();
    JSONArray dates = new JSONArray();
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd");  // Format as "Feb 25", "Jan 10"
	
    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
     	conn03 = DriverManager.getConnection(db, usr, passwod);

     

        String sql = "SELECT CONVERT(date, VAR_CALLED_DATE) AS day, COUNT(*) AS total_calls " +
                     "FROM TBL_CALLDETAILS " +
                     "WHERE VAR_CALLED_DATE >= DATEADD(MONTH, -12, GETDATE()) " +
                     "GROUP BY CONVERT(date, VAR_CALLED_DATE) " +
                     "ORDER BY day ASC";

                     
                     stmt01 = conn03.prepareStatement(sql);
                     rs1 = stmt01.executeQuery();

        while (rs1.next()) {
            String formattedDate = dateFormat.format(rs1.getDate("day")); // Format to "MMM dd"
            dates.put(formattedDate);
            data.put(rs1.getInt("total_calls"));
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (rs1 != null) rs.close();
            if (stmt01 != null) stmt01.close();
            if (conn03!= null) conn03.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

%>

<script>
    var dates = <%= dates.toString() %>;
    var data = <%= data.toString() %>;

    function refreshCharts() {
        fetch("Charts.jsp")
            .then(response => response.text())
            .then(html => {
                var parser = new DOMParser();
                var doc = parser.parseFromString(html, 'text/html');
                var newDates = JSON.parse(doc.querySelector("script").textContent.match(/\[.*?\]/g)[0]);
                var newData = JSON.parse(doc.querySelector("script").textContent.match(/\[.*?\]/g)[1]);

                lineChart.updateSeries([{ name: "Calls", data: newData }]);
                barChart.updateSeries([{ name: "Calls", data: newData }]);
                areaChart.updateSeries([{ name: "Calls", data: newData }]);
                pieChart.updateSeries([{ data: newData }]);

                lineChart.updateOptions({ xaxis: { categories: newDates } });
                barChart.updateOptions({ xaxis: { categories: newDates } });
                areaChart.updateOptions({ xaxis: { categories: newDates } });
            })
            .catch(error => console.error("Error refreshing charts:", error));
    }

    var lineChart = new ApexCharts(document.querySelector("#chart4"), {
        series: [{ name: "Calls", data: data }],
        chart: { type: "line", height: 300 },
        xaxis: { categories: dates }
    });
    lineChart.render();
    
    setInterval(refreshCharts, 10000);
    </script>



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

</body>
</html>