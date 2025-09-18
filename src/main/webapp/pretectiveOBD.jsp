<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<!-- <meta http-equiv="refresh" content="10"> -->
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
  .container {
            max-width: 510px;
            margin: 0 auto;
            padding: 7px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
        }
card {
    /* border-radius: 10px; */
    box-shadow: 0 5px 10px 0 rgba(0, 0, 0, 0.3);
    width: 612px;
 
    /* height: 260px; */
    /* background-color: #4c606f; */
	position: relative;
    display: -ms-flexbox;
    display: flex;
    -ms-flex-direction: column;
    flex-direction: column;
    min-width: 0;
    word-wrap: break-word;
    background-color: #f8d4ff;
    background-clip: border-box;
    border: 1px solid rgba(0, 0, 0, .125);
    border-radius: .25rem
    }
    
.drop_box {
    margin: 10px 0;
    padding: 30px;
    display: flex
;
    align-items: center;
    justify-content: center;
    flex-direction: column;
    /* border: 3px dotted #a3a3a3; */
    border-radius: 5px;
}
.btn {
    text-decoration: none;
    background-color: #000102;
    color: #ffffff;
    padding: 10px 20px;
    border: none;
    outline: none;
    transition: 0.3s;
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
   <!--    <li>
      <form action="logout" method="POST">
            
            <input type="submit" value="Logout"> Button text is "Login"
        </form>
        </li> -->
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
          <li class="nav-item">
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
            <a href="#" class="nav-link">
              <i class=""></i>
              <p>Predictive
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            
         	 <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="Pretectivereport.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Call Details</p>
                </a>
              </li>
              <li class="nav-item">
                <a href="Calltransfer(Predictive).jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Call Transfer</p>
                </a>
              </li>
              </ul>
              </li>
              </ul>
              <ul class="nav nav-treeview">            
              <li class="nav-item">
            <a href="#" class="nav-link">
              <i class=""></i>
              <p> Campaign
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            
         	 <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="campaign(calldetails).jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Call Details</p>
                </a>
              </li>
              <li class="nav-item">
                <a href="campaign(CallTransfer).jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Call Transfer</p>
                </a>
              </li>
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
              <li class="breadcrumb-item"><a href="Index.jsp">Home</a></li>
              <li class="breadcrumb-item"><a href="#">Dashboard</a></li>
              <li class="breadcrumb-item"><a href="#">OUTBOUND</a></li>
                   <li class="breadcrumb-item"><a href="#">Pretective</a></li>
                        <li class="breadcrumb-item"><a href="#">Initiate OBD</a></li>
              
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
    <!-- Main content -->
    <section class="content">
     <div class="container">
 		<form action="SftpServlet1" method=post enctype="multipart/form-data">
            <div class="text-center bold mb-2">Please upload File here</div>
                <div class="card">
                    <h3 class="text-center"></h3>

                <div class="drop_box">
                        <header>
                            <h4>Select File here</h4>
                        </header>
                        <p>Files Supported:EXCEL</p>

                        <!-- The file input is hidden and triggered by the button -->
                        <input type="file" hidden="" accept=".doc,.docx,.pdf,.xlsx" id="fileID" name="file" style="display:none;" onchange="updateFileName()">

                        <!-- The button now triggers the file input click -->
                        <button type="button" class="btn" onclick="document.getElementById('fileID').click();">Choose File</button>

                        <!-- Display the selected file name (optional) -->
                        <p id="fileName" style="margin-top: 10px;"></p>
                        
                    </div>
                
                    <button type="submit" value="submit" id="uploadbtn" class="btn btn-primary btn-md btn-block waves-effect text-center m-b-20">Upload File</button>
                </form>
                </div>
          
                
            </div>
            <script>
            
            function updateFileName() {
                var fileInput = document.getElementById('fileID');
                var fileName = fileInput.files.length > 0 ? fileInput.files[0].name : 'No file selected';
                document.getElementById('fileName').textContent = fileName;
            }
            </script>
      
      
      <script>
      swal("Success!", "${successMessage}", "success")
      .then(() => {
          // Redirect to another page after success
          window.location.href = "pretectiveOBD.jsp"; 
      });
      </script>
       </div><!-- /.container-fluid -->
     </section>



  <!-- Control Sidebar -->
  <aside class="control-sidebar control-sidebar-dark">
    <!-- Control sidebar content goes here -->
  </aside>
  <!-- /.control-sidebar -->

<!-- ./wrapper -->


  
    
    
    </div>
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
</script>
</body>
</html>