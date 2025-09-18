<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="icon" href="images/favicon (1).ico">
<!-- <meta http-equiv="refresh" content="10"> -->
<title>BENZ_DEMO_Dashboard</title>
   <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
 
 <link href="https://fonts.googleapis.com/css?family=Material+Icons|Material+Icons+Outlined" rel="stylesheet">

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
 /*  body {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Montserrat', sans-serif;
}
.form-container {
	width: 100%;
	display: flex;
   	justify-content: center;
	align-items: center;
}
.upload-files-container {
margin-bottom: 37px;
	background-color: #ffffff;
    width: 555px;
    padding: 36px 57px;
    border-radius: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-direction: column;
    box-shadow: rgba(0, 0, 0, 0.24) 0px 10px 20px, rgba(0, 0, 0, 0.28) 0px 6px 6px;
	}
.drag-file-area {
	border: 2px dashed #7b2cbf;
	border-radius: 40px;
	margin: 10px 0 20px;
	padding: 30px 50px;
	width: 476px;
	text-align: center;
}
.drag-file-area .upload-icon {
	font-size: 50px;
}
.drag-file-area h3 {
	font-size: 26px;
	margin: 15px 0;
}
.drag-file-area label {
	font-size: 19px;
}
.drag-file-area label .browse-files-text {
	color: #7b2cbf;
	font-weight: bolder;
	cursor: pointer;
}
.browse-files span {
	position: relative;
	top: -25px;
}
.default-file-input {
	opacity: 0;
}
.cannot-upload-message {
	background-color: #ffc6c4;
	font-size: 17px;
	display: flex;
	align-items: center;
	margin: 5px 0;
	padding: 5px 10px 5px 30px;
	border-radius: 5px;
	color: #BB0000;
	display: none;
}
@keyframes fadeIn {
  0% {opacity: 0;}
  100% {opacity: 1;}
}
.cannot-upload-message span, .upload-button-icon {
	padding-right: 10px;
}
.cannot-upload-message span:last-child {
	padding-left: 20px;
	cursor: pointer;
}
.file-block {
	color: #f7fff7;
	background-color: #7b2cbf;
  	transition: all 1s;
	width: 390px;
	position: relative;
	display: none;
	flex-direction: row;
	justify-content: space-between;
	align-items: center;
	margin: 10px 0 15px;
	padding: 10px 20px;
	border-radius: 25px;
	cursor: pointer;
}
.file-info {
	display: flex;
	align-items: center;
	font-size: 15px;
}
.file-icon {
	margin-right: 10px;
}
.file-name, .file-size {
	padding: 0 3px;
}
.remove-file-icon {
	cursor: pointer;
}
.progress-bar {
	display: flex;
	position: absolute;
	bottom: 0;
	left: 4.5%;
	width: 0;
	height: 5px;
	border-radius: 25px;
	background-color: #4BB543;
}
.upload-button {
	font-family: 'Montserrat';
	background-color: #7b2cbf;
	color: #f7fff7;
	display: flex;
	align-items: center;
	font-size: 18px;
	border: none;
	border-radius: 20px;
	margin: 10px;
	padding: 7.5px 50px;
	cursor: pointer;
} */
<!-- 
/*  body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        } */
  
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
    
    .button:active
     {
  box-shadow: 0px 2px 0px #bf2fad ;
  position: relative;
  top: 2px;}
  
        .upload-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            width: 100%;
            margin-left: 267px;
            max-width: 400px;
            position: relative;
        }

        h2 {
            margin-bottom: 15px;
            font-size: 20px;
            color: #333;
        }

        .drop-area {
            border: 2px dashed #007bff;
            padding: 30px;
            cursor: pointer;
            border-radius: 10px;
            transition: 0.3s;
            background: #f9f9f9;
        }

        .drop-area:hover {
            background: #e3f2fd;
        }

        .drop-area.dragover {
            background: #cde8ff;
            border-color: #0056b3;
        }

        .drop-area p {
            margin: 0;
            font-size: 16px;
            color: #555;
        }

        input[type="file"] {
            display: none;
        }

        .upload-btn {
            background: #007bff;
            color: white;
            border: none;
            padding: 10px 15px;
            margin-top: 15px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
            transition: 0.3s;
        }

        .upload-btn:hover {
            background: #0056b3;
        }

        .loader {
            display: none;
            margin: 15px auto;
            width: 40px;
            height: 40px;
            border: 5px solid #ccc;
            border-top: 5px solid #007bff;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        .selected-file {
            margin-top: 10px;
            font-size: 14px;
            color: #333;
            font-weight: bold;
        }

        @media (max-width: 500px) {
            .upload-container {
                width: 90%;
            }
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
        <button class="button">Logout
				  <img src="images/logout (2).png" alt="Benz Logo" class="navbar-logo" style="
    width: 25px;">
    </button>      
        </form>
        </div>
        
    </ul>

    <!-- Right navbar links -->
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
              <li class="breadcrumb-item"><a href="#">Outbound</a></li>
              <li class="breadcrumb-item"><a href="#">Progressive</a></li>
              
              
              
              
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>
    <!-- <div class="form-container" enctype="multipart/form-data">
	<form action="Exceldata" method="post" enctype="multipart/form-data">
	<div class="upload-files-container">
		<div class="drag-file-area">
			<span class="material-icons-outlined upload-icon"> file_upload </span>
			<h3 class="dynamic-message"> Drag & drop any file here </h3>
			<label class="label"> or <span class="browse-files"> <input type="file" class="default-file-input"/> <span class="browse-files-text">browse file</span> <span>from device</span> </span> </label>
		</div>
		<span class="cannot-upload-message"> <span class="material-icons-outlined">error</span> Please select a file first <span class="material-icons-outlined cancel-alert-button">cancel</span> </span>
		<div class="file-block">
			<div class="file-info"> <span class="material-icons-outlined file-icon">description</span> <span class="file-name"> </span> | <span class="file-size">  </span> </div>
			<span class="material-icons remove-file-icon">delete</span>
			<div class="progress-bar"> </div>
		</div>
		<button type="button" class="upload-button"> Upload </button>
	</div>
	</form>
	</div> -->
	
	 <div class="upload-container">
        <h2>Upload Excel File</h2>
        <form id="uploadForm" action="Exceldata" method="post" enctype="multipart/form-data">
            <label class="drop-area" id="dropArea">
                <p>Drag & Drop or Click to Select File</p>
                <input type="file" name="file" id="fileInput" accept=".xlsx,.xls" required>
            </label>
            <div class="selected-file" id="selectedFile"></div>
            <div class="loader" id="loader"></div>
            <button type="submit" class="upload-btn">Upload</button>
        </form>
    </div>

    <script>
        const dropArea = document.getElementById('dropArea');
        const fileInput = document.getElementById('fileInput');
        const selectedFile = document.getElementById('selectedFile');
        const loader = document.getElementById('loader');
        const uploadForm = document.getElementById('uploadForm');

        dropArea.addEventListener('dragover', (event) => {
            event.preventDefault();
            dropArea.classList.add('dragover');
        });

        dropArea.addEventListener('dragleave', () => {
            dropArea.classList.remove('dragover');
        });

        dropArea.addEventListener('drop', (event) => {
            event.preventDefault();
            dropArea.classList.remove('dragover');
            let files = event.dataTransfer.files;
            if (files.length > 0) {
                fileInput.files = files;
                selectedFile.innerText = "Selected File: " + files[0].name;
            }
        });

        fileInput.addEventListener('change', (event) => {
            let files = event.target.files;
            if (files.length > 0) {
                selectedFile.innerText = "Selected File: " + files[0].name;
            }
        });

        uploadForm.addEventListener('submit', () => {
            loader.style.display = 'block'; 
        });
    </script>

<aside class="control-sidebar control-sidebar-dark">
    <!-- Control sidebar content goes here -->
  </aside>
  <!-- /.control-sidebar -->
</div>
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
let fileInput = document.querySelector(".default-file-input");
let uploadButton = document.querySelector(".upload-button");
let progressBar = document.querySelector(".progress-bar");
let fileName = document.querySelector(".file-name");
let fileSize = document.querySelector(".file-size");
let uploadedFile = document.querySelector(".file-block");
let cannotUploadMessage = document.querySelector(".cannot-upload-message");
let cancelAlertButton = document.querySelector(".cancel-alert-button");
let fileFlag = 0;

uploadButton.addEventListener("click", () => {
    let isFileUploaded = fileInput.files.length > 0;
    
    if (isFileUploaded) {
        if (fileFlag === 0) {
            fileFlag = 1;
            let width = 0;
            let id = setInterval(frame, 50);

            function frame() {
                if (width >= 390) {
                    clearInterval(id);
                    uploadButton.innerHTML = `<span class="material-icons-outlined upload-button-icon"> check_circle </span> Uploaded`;

                    // After progress completes, send the file to the Servlet
                    sendFileToServlet();
                } else {
                    width += 5;
                    progressBar.style.width = width + "px";
                }
            }
        }
    } else {
        cannotUploadMessage.style.cssText = "display: flex; animation: fadeIn linear 1.5s;";
    }
});

function sendFileToServlet() {
    let formData = new FormData();
    formData.append("file", fileInput.files[0]);

    fetch("Exceldata", { // Change to your actual Servlet URL
        method: "POST",
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Server Response:", data);
        alert("File uploaded successfully!");
    })
    .catch(error => {
        console.error("Upload failed:", error);
        alert("File upload failed. Please try again.");
    });
}
</script>
</body>
</html>