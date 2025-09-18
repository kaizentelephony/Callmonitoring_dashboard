<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Dashboard with Grid Containers</title>
  <style>
    /* Reset and base */
    * {
      box-sizing: border-box;
    }
    body {
      margin: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f4f6f8;
      color: #333;
      padding-top: 60px; /* space for fixed navbar */
    }

    /* ===== Top Navigation Bar ===== */
    .topbar {
      width: 100%;
      background-color: #1e1e2f;
      box-shadow: 0 2px 8px rgba(0,0,0,0.3);
      position: fixed;
      top: 0;
      left: 0;
      z-index: 1000;
      height: 60px;
      display: flex;
      align-items: center;
      padding: 0 20px;
    }
    .topnav .menu {
      list-style: none;
      display: flex;
      align-items: center;
      height: 100%;
      margin: 0;
      padding: 0;
    }
    .menu-item {
      position: relative;
    }
    .menu-item > a {
      display: flex;
      align-items: center;
      padding: 0 15px;
      height: 60px;
      color: #ccc;
      text-decoration: none;
      font-size: 15px;
      transition: all 0.3s ease;
      border-radius: 6px;
      white-space: nowrap;
    }
    .menu-item .icon {
      margin-right: 8px;
      font-size: 18px;
    }
    .menu-item.has-submenu > a .arrow {
      margin-left: 6px;
      font-size: 12px;
      transition: transform 0.3s ease;
      color: #888;
    }
    .submenu {
      position: absolute;
      top: 60px;
      left: 0;
      background-color: #2a2a40;
      border-radius: 6px;
      list-style: none;
      padding: 10px 0;
      min-width: 160px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.4);
      opacity: 0;
      pointer-events: none;
      transform: translateY(10px);
      transition: opacity 0.3s ease, transform 0.3s ease;
      z-index: 1000;
    }
    .submenu li a {
      display: block;
      padding: 10px 20px;
      color: #bbb;
      font-size: 14px;
      text-decoration: none;
      transition: background-color 0.3s ease, box-shadow 0.3s ease;
      border-radius: 4px;
    }
    .submenu li a:hover {
      background-color: #444466;
      box-shadow: 0 0 8px #66ccff;
      color: #e0f7ff;
    }
    .menu-item.has-submenu:hover > .submenu,
    .menu-item.has-submenu.active > .submenu {
      opacity: 1;
      pointer-events: auto;
      transform: translateY(0);
    }
    .menu-item.has-submenu.active > a .arrow,
    .menu-item.has-submenu:hover > a .arrow {
      transform: rotate(180deg);
      color: #66ccff;
    }
    .menu-item.active > a {
      background-color: #004466;
      color: #66ccff;
      box-shadow: 0 0 12px #66ccff;
    }
    .menu-item > a:hover {
      box-shadow: 0 0 12px #66ccff;
      color: #99ddff;
      background-color: #003355;
      cursor: pointer;
    }

    /* ===== Containers ===== */
    .container {
      max-width: 1200px;
      margin: 30px auto;
      padding: 0 20px;
    }

    /* 3x3 Grid Container */
    .grid-3x3 {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      grid-template-rows: repeat(3, auto);
      gap: 20px;
    }

    /* 2-row Container (flexbox) */
    .two-row-container {
      display: flex;
      flex-wrap: wrap;
      gap: 20px;
      margin-top: 50px;
    }
    /* Each card in two-row container will take 48% width to form 2 rows */
    .two-row-container .card {
      flex: 1 1 calc(50% - 20px);
      min-width: 280px;
    }

    /* ===== Card Styling ===== */
    .card {
      background-color: #fff;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      padding: 20px;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      transition: box-shadow 0.3s ease, transform 0.2s ease;
      cursor: pointer;
    }
    .card:hover {
      box-shadow: 0 8px 20px rgba(0,102,204,0.3);
      transform: translateY(-5px);
    }
    .card h3 {
      margin-bottom: 10px;
      color: #004466;
    }
    .card p {
      color: #666;
      font-size: 14px;
      line-height: 1.4;
    }

    /* Responsive adjustments */
    @media (max-width: 900px) {
      .grid-3x3 {
        grid-template-columns: repeat(2, 1fr);
        grid-template-rows: auto;
      }
      .two-row-container .card {
        flex: 1 1 100%;
      }
    }
    @media (max-width: 500px) {
      .grid-3x3 {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>

<!-- Top Navigation Bar -->
<header class="topbar">
  <nav class="topnav">
    <ul class="menu">
      <li class="menu-item active">
        <a href="#">
          <span class="icon">🏠</span>
          <span class="text">Dashboard</span>
        </a>
      </li>
      <li class="menu-item has-submenu">
        <a href="#" class="submenu-toggle">
          <span class="icon">📁</span>
          <span class="text">Projects</span>
          <span class="arrow">▼</span>
        </a>
        <ul class="submenu">
          <li><a href="#">Project A</a></li>
          <li><a href="#">Project B</a></li>
          <li><a href="#">Project C</a></li>
        </ul>
      </li>
      <li class="menu-item has-submenu">
        <a href="#" class="submenu-toggle">
          <span class="icon">⚙️</span>
          <span class="text">Settings</span>
          <span class="arrow">▼</span>
        </a>
        <ul class="submenu">
          <li><a href="#">Profile</a></li>
          <li><a href="#">Security</a></li>
        </ul>
      </li>
      <li class="menu-item">
        <a href="#">
          <span class="icon">❓</span>
          <span class="text">Help</span>
        </a>
      </li>
    </ul>
  </nav>
</header>

<!-- Main Content -->
<main class="container">

  <!-- 3x3 Grid Container -->
  <section class="grid-3x3">
    <div class="card">
      <h3>Card 1</h3>
      <p>This is a professional card layout example.</p>
    </div>
    <div class="card">
      <h3>Card 2</h3>
      <p>Clean design with shadows and hover effect.</p>
    </div>
    <div class="card">
      <h3>Card 3</h3>
      <p>Equal gaps and balanced grid layout.</p>
    </div>
    <div class="card">
      <h3>Card 4</h3>
      <p>Responsive and modern styling.</p>
    </div>
    <div class="card">
      <h3>Card 5</h3>
      <p>Use CSS Grid for precise control.</p>
    </div>
    <div class="card">
      <h3>Card 6</h3>
      <p>Hover lifts the card with shadow.</p>
    </div>
    <div class="card">
      <h3>Card 7</h3>
      <p>Cards adapt on smaller screens.</p>
    </div>
    <div class="card">
      <h3>Card 8</h3>
      <p>Easy to customize and extend.</p>
    </div>
    <div class="card">
      <h3>Card 9</h3>
      <p>Professional and clean UI.</p>
    </div>
  </section>

  <!-- 2-row Container -->
  <section class="two-row-container">
    <div class="card">
      <h3>Row Card 1</h3>
      <p>Flexible two-row layout using flexbox.</p>
    </div>
    <div class="card">
      <h3>Row Card 2</h3>
      <p>Cards take half the width with gaps.</p>
    </div>
    <div class="card">
      <h3>Row Card 3</h3>
      <p>Clean and professional card design.</p>
    </div>
    <div class="card">
      <h3>Row Card 4</h3>
      <p>Responsive and easy to maintain.</p>
    </div>
  </section>

</main>

<script>
  // Toggle submenu on click for touch devices
  document.querySelectorAll('.submenu-toggle').forEach(toggle => {
    toggle.addEventListener('click', e => {
      e.preventDefault();
      const parent = toggle.parentElement;
      const isActive = parent.classList.contains('active');

      // Close other open submenus
      document.querySelectorAll('.menu-item.has-submenu.active').forEach(item => {
        if (item !== parent) item.classList.remove('active');
      });

      // Toggle current submenu
      if (isActive) {
        parent.classList.remove('active');
      } else {
        parent.classList.add('active');
      }
    });
  });

  // Active menu highlight on click (optional)
  document.querySelectorAll('.menu-item > a').forEach(link => {
    link.addEventListener('click', e => {
      // Remove active from all menu items
      document.querySelectorAll('.menu-item').forEach(item => item.classList.remove('active'));
      // Add active to clicked item's parent
      link.parentElement.classList.add('active');
    });
  });
</script>

</body>
</html>
