<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DEMO_Dashboard</title>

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
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

  <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
    
    <!-- Chart.js -->
    
  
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
        <a href="Index.jsp" class="nav-link">Home</a>
      </li>
      <li class="nav-item d-none d-sm-inline-block">
        <a href="#" class="nav-link"></a>
      </li>
    </ul>

    <!-- Right navbar links -->
    <ul class="navbar-nav ml-auto">
      <!-- Navbar Search -->
      <li class="nav-item">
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
        </div>
      </li>

      <!-- Messages Dropdown Menu -->
      <li class="nav-item dropdown">
        <a class="nav-link" data-toggle="dropdown" href="#">
          <i class="far fa-comments"></i>
          <span class="badge badge-danger navbar-badge">3</span>
        </a>
        <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right">
          <a href="#" class="dropdown-item">
            <!-- Message Start -->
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
            <!-- Message End -->
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item">
            <!-- Message Start -->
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
            <!-- Message End -->
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item">
            <!-- Message Start -->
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
            <!-- Message End -->
          </a>
          <div class="dropdown-divider"></div>
          <a href="#" class="dropdown-item dropdown-footer">See All Messages</a>
        </div>
      </li>
      <!-- Notifications Dropdown Menu -->
      <li class="nav-item dropdown">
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
            <i class="fas fa-users mr-2"></i> 8 friend requests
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
      </li>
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

      <nav class="mt-2">
        <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
          <!-- Add icons to the links using the .nav-icon class
               with font-awesome or any other icon font library -->
          <li class="nav-item">
            <a href="Index.jsp" class="nav-link">
              <i class="nav-icon fas fa-tachometer-alt"></i>
              <p>
                Dashboard
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
          <li class="nav-item">
            <a href="#" class="nav-link">
              <i class="nav-icon fas fa-chart-pie"></i>
              <p>
                Charts
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="Fourchart.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>ChartJS</p>
                </a>
                </li>
              </ul>
            </li>
               <li class="nav-item">
            <a href="#" class="nav-link">
              <i class="nav-icon fas fa-chart-pie"></i>
              <p> Tables
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
         	 <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="agent.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>AGENT</p>
                </a>
              </li>
              <li class="nav-item">
                <a href="call_detail.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Call_Details</p>
                </a>
              </li>
              <li class="nav-item">
                <a href="verify.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Verification</p>
                </a>
              </li>
                <li class="nav-item">
                <a href="enroll.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Enrollment</p>
                </a>
              </li>
            </ul>
         	 </li>
           <li class="nav-item">
            <a href="#" class="nav-link">
             <i class="fa fa-signal" aria-hidden="true"></i>
              <p>
                DialPlan
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="callapi.jsp" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Call</p>
                </a>
              </li>
              </ul>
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
            <h1>GRAPHS</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item"><a href="#">Home</a></li>
              <li class="breadcrumb-item active">Widgets</li>
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
   <div class="row">
  <div class="col-sm-6">
    <div class="card">
      <div class="card-header">Bar Chart</div>
      <div class="card-body" id="body">
      <canvas id="CALL_Details"></canvas>
     
       	
        </div>
    </div>
  </div>
  <div class="col-sm-6">
    <div class="card">
      <div class="card-header">Line chart</div>
      <div class="card-body">
         <canvas id="CALL_Details1"></canvas>
        </div>
    </div>
  </div>
</div>
<div class="row">
  <div class="col-sm-6">
    <div class="card">
      <div class="card-header"> Graph Chart</div>
      <div class="card-body">
        <canvas id="CALL_Details2"></canvas>
       </div>
    </div>
  </div>
  <div class="col-sm-6">
    <div class="card">
      <div class="card-header">Donut</div>
      <div class="card-body">
         <canvas id="CALL_Details3"></canvas>
        </div>
    </div>
  </div>
</div>
<!-- jQuery --> <script>
      const ctx1 = document.getElementById('CALL_Details').getContext('2d');

// Initialize the chart with empty data
const chart = new Chart(ctx1, {
    type: 'bar',
    data: {
        labels: [],  // Start with empty labels
        datasets: [{
            label: 'Calls',
            data: [],  // Start with empty data
            backgroundColor: '#FF4081',
            borderColor: '#FF4081',
            fill: false
        }]
    },
    options: {
        scales: {
            x: {
                type: 'linear',  // Use a linear scale for the x-axis
                min: 0,
                max: 24,
                ticks: {
                    stepSize: 1,  // Show labels for every hour
                    callback: function(value, index) {
                        return value;  // Display the raw value as the label
                    }
                },
                title: {
                    display: true,
                    text: 'Hours'
                }
            },
            y: {
                beginAtZero: true,
                title: {
                    display: true,
                    text: 'Number of Calls'
                },
                min: 0,
                max: 30  // Adjust max based on your data range
            }
        }
    }
});

// Function to fetch and update chart data
function updateChart() {
	
    fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
        .then(response => response.json())
        .then(data => {
            const chartData = data.map(item => item.Count);
            const labels = data.map(item => item.Hour);

            // Update chart labels and data
            chart.data.labels = labels;
            chart.data.datasets[0].data = chartData;

            // Update the chart to reflect new data
            chart.update();
        })
        .catch(error => console.error('Error fetching data:', error));
}

// Call the update function initially
updateChart();

// Set interval to update the chart every 5 seconds (5000 milliseconds)
setInterval(updateChart, 3000);
      </script> 
      
            
      
      
      
      
      
      
      
    
         <script>
         const ctx2 = document.getElementById('CALL_Details1').getContext('2d');

      // Initialize the chart with empty data
      const chart1 = new Chart(ctx2, {
          type: 'bar',
          data: {
              labels: [],  // Start with empty labels
              datasets: [{
                  label: 'Calls',
                  data: [],  // Start with empty data
                  backgroundColor: '#FF4081',
                  borderColor: '#FF4081',
                  fill: false
              }]
          },
          options: {
              scales: {
                  x: {
                      type: 'linear',  // Use a linear scale for the x-axis
                      min: 0,
                      max: 24,
                      ticks: {
                          stepSize: 1,  // Show labels for every hour
                          callback: function(value, index) {
                              return value;  // Display the raw value as the label
                          }
                      },
                      title: {
                          display: true,
                          text: 'Hours'
                      }
                  },
                  y: {
                      beginAtZero: true,
                      title: {
                          display: true,
                          text: 'Number of Calls'
                      },
                      min: 0,
                      max: 30  // Adjust max based on your data range
                  }
              }
          }
      });

      // Function to fetch and update chart data
      function updateChart() {
      	
          fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
              .then(response => response.json())
              .then(data => {
                  const chartData = data.map(item => item.Count);
                  const labels = data.map(item => item.Hour);

                  // Update chart labels and data
                  chart1.data.labels = labels;
                  chart1.data.datasets[0].data = chartData;

                  // Update the chart to reflect new data
                  chart1.update();
                  
                  
                  
              })
              .catch(error => console.error('Error fetching data:', error));
      }

      // Call the update function initially
      updateChart();

      // Set interval to update the chart every 5 seconds (5000 milliseconds)
      setInterval(updateChart, 3000);     
      </script>
     
      
      
      <script>
      const ctx3 = document.getElementById('CALL_Details2').getContext('2d');

   // Initialize the chart with empty data
   const chart2 = new Chart(ctx3, {
       type: 'scatter',
       data: {
           labels: [],  // Start with empty labels
           datasets: [{
               label: 'Calls',
               data: [],  // Start with empty data
               backgroundColor: '#FF4081',
               borderColor: '#FF4081',
               fill: false
           }]
       },
       options: {
           scales: {
               x: {
                   type: 'linear',  // Use a linear scale for the x-axis
                   min: 0,
                   max: 24,
                   ticks: {
                       stepSize: 1,  // Show labels for every hour
                       callback: function(value, index) {
                           return value;  // Display the raw value as the label
                       }
                   },
                   title: {
                       display: true,
                       text: 'Hours'
                   }
               },
               y: {
                   beginAtZero: true,
                   title: {
                       display: true,
                       text: 'Number of Calls'
                   },
                   min: 0,
                   max: 30  // Adjust max based on your data range
               }
           }
       }
   });

   // Function to fetch and update chart data
   function updateChart() {
   	
       fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
           .then(response => response.json())
           .then(data => {
               const chartData = data.map(item => item.Count);
               const labels = data.map(item => item.Hour);

               // Update chart labels and data
               chart2.data.labels = labels;
               chart2.data.datasets[0].data = chartData;

               // Update the chart to reflect new data
               chart2.update();
           })
           .catch(error => console.error('Error fetching data:', error));
   }

   // Call the update function initially
   updateChart();

   // Set interval to update the chart every 5 seconds (5000 milliseconds)
   setInterval(updateChart, 3000);
      
      </script>
      
      <script>
      const ctx4 = document.getElementById('CALL_Details3').getContext('2d');

   // Initialize the chart with empty data
   const chart3 = new Chart(ctx4, {
       type: 'polarArea',
       data: {
           labels: [],  // Start with empty labels
           datasets: [{
               label: 'Calls',
               data: [],  // Start with empty data
               backgroundColor: '#FF4081',
               borderColor: '#FF4081',
               fill: false
           }]
       },
       options: {
           scales: {
               x: {
                   type: 'linear',  // Use a linear scale for the x-axis
                   min: 0,
                   max: 24,
                   ticks: {
                       stepSize: 1,  // Show labels for every hour
                       callback: function(value, index) {
                           return value;  // Display the raw value as the label
                       }
                   },
                   title: {
                       display: true,
                       text: 'Hours'
                   }
               },
               y: {
                   beginAtZero: true,
                   title: {
                       display: true,
                       text: 'Number of Calls'
                   },
                   min: 0,
                   max: 30  // Adjust max based on your data range
               }
           }
       }
   });

   // Function to fetch and update chart data
   function updateChart() {
   	
       fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
           .then(response => response.json())
           .then(data => {
               const chartData = data.map(item => item.Count);
               const labels = data.map(item => item.Hour);

               // Update chart labels and data
               chart3.data.labels = labels;
               chart3.data.datasets[0].data = chartData;

               // Update the chart to reflect new data
               chart3.update();
           })
           .catch(error => console.error('Error fetching data:', error));
   }

   // Call the update function initially
   updateChart();

   // Set interval to update the chart every 5 seconds (5000 milliseconds)
   setInterval(updateChart, 3000);


      
      
      </script>
        
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<!-- <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script> -->

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
    
    <!-- Chart.js -->
    
    
    	
<script src="plugin/jquery/jquery.min.js"></script>

<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- AdminLTE App -->
<script src="css/css/js/adminlte.min.js"></script>
<script src="plugins/chart.js/Chart.min.js"></script>
<!-- AdminLTE for demo purposes -->
<script src="css/css/js/demo.js"></script>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    
</body>
</html>
