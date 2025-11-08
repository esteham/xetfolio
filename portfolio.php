<?php
session_start();
require "config/dbCon.php";

$cl = new Confi();
$pdo = $cl->dbConnection();

$serverdown = $cl->serverdown;

if (!$serverdown) {
    // Single portfolio item
    if (isset($_GET['p'])) {
        $id = $_GET['p'];
        $stmt = $pdo->prepare("SELECT * FROM portfolio WHERE id = ?");
        $stmt->execute([$id]);
        $portfolio = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if (!$portfolio) {
            header("Location: portfolio.php");
            exit();
        }
    } 
    // All portfolios
    else {
        $stmt = $pdo->prepare("SELECT * FROM portfolio ORDER BY created_at DESC");
        $stmt->execute();
        $portfolios = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <!----------
Project Name: Modern Portfolio Website
Description: A complete responsive modern portfolio website design
             by using HTML CSS and Vanilla JavaScript from scratch.
Author: Esteham H. Zihad Ansari
Github: https://github.com/esteham
License: MIT License
Copyright: 2025 ©esteham 
---------->



    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Esteham H. Zihad Ansari - <?= $blog['blog_title'] ?></title>

    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Bengali&display=swap" rel="stylesheet">


    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/portfolio.css" />
    <link rel="stylesheet" href="css/blog-single.css">
    <link rel="stylesheet" href="css/skins/color-1.css" />
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css" />
    <!-- Style Switcher -->
    <link rel="stylesheet" href="css/skins/color-1.css" class="alternate-style" title="color-1" disabled />
    <link rel="stylesheet" href="css/skins/color-2.css" class="alternate-style" title="color-2" disabled />
    <link rel="stylesheet" href="css/skins/color-3.css" class="alternate-style" title="color-3" disabled />
    <link rel="stylesheet" href="css/skins/color-4.css" class="alternate-style" title="color-4" disabled />
    <link rel="stylesheet" href="css/skins/color-5.css" class="alternate-style" title="color-5" disabled />

    <link rel="stylesheet" href="css/style-switcher.css" />
    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="images/fabicon.png" />
</head>
<body>
  <!-- Header/Navigation -->
  <header>
    <div class="top-row">
                <div class="logo">
                    <a href="index.php"><span>Xet</span>SpiDer</a>
                </div>
                <div class="back-btn">
                    <a href="index.php" class="btn">GO BACK</a>
                </div>
            </div>
  </header>

  <main class="container">
    <?php if (isset($portfolio)): ?>
      <!-- Single Portfolio View -->
      <article class="portfolio-single">
        <h1><?= htmlspecialchars($portfolio['port_name']) ?></h1>
        
        <div class="portfolio-meta">
          <span class="category">
            <?php 
            $cats = explode(',', $portfolio['port_cat']);
            foreach ($cats as $cat): 
              if (!empty(trim($cat))): ?>
                <span><?= htmlspecialchars(trim($cat)) ?></span>
              <?php endif;
            endforeach; 
            ?>
          </span>
          <?php if (!empty($portfolio['port_url'])): ?>
            <a href="<?= htmlspecialchars($portfolio['port_url']) ?>" target="_blank" class="btn">Visit Project</a>
          <?php endif; ?>
        </div>
        
        <div class="portfolio-image">
          <img src="images/portfolio/<?= htmlspecialchars($portfolio['port_uploaded_name']) ?>" alt="<?= htmlspecialchars($portfolio['port_name']) ?>" style="width: 250px; height: auto;">
        </div>
        
        <div class="portfolio-content">
          <h2>Project Details</h2>
          <p><?= nl2br(htmlspecialchars($portfolio['port_desc'])) ?></p>
          
          <?php if (!empty($portfolio['port_features'])): ?>
            <h3>Key Features</h3>
            <ul>
              <?php 
              $features = explode("\n", $portfolio['port_features']);
              foreach ($features as $feature): 
                if (!empty(trim($feature))): ?>
                  <li><?= htmlspecialchars(trim($feature)) ?></li>
                <?php endif;
              endforeach; 
              ?>
            </ul>
          <?php endif; ?>
        </div>
        
        <a href="portfolio.php" class="btn back-btn">&larr; Back to Portfolio</a>
      </article>
      
    <?php else: ?>
      <!-- Portfolio Grid View -->
      <section class="portfolio-grid">
        <h1>My Portfolio</h1>
        
        <?php if (!$serverdown && !empty($portfolios)): ?>
          <div class="grid">
            <?php foreach ($portfolios as $port): ?>
              <div class="portfolio-item">
                <a href="portfolio.php?p=<?= $port['id'] ?>">
                  <img src="images/portfolio/<?= htmlspecialchars($port['port_uploaded_name']) ?>" alt="<?= htmlspecialchars($port['port_name']) ?>">
                  <div class="overlay">
                    <h3><?= htmlspecialchars($port['port_name']) ?></h3>
                    <p><?= substr(htmlspecialchars($port['port_desc']), 0, 100) ?>...</p>
                    <span class="btn">View Details</span>
                  </div>
                </a>
              </div>
            <?php endforeach; ?>
          </div>
        <?php else: ?>
          <p class="error">The server is experiencing downtime, the portfolio can't be loaded right now.</p>
        <?php endif; ?>
      </section>
    <?php endif; ?>
  </main>

  <footer>
    <div class="container">
      <p>&copy; <?= date('Y') ?> Esteham H. Zihad Ansari. All rights reserved.</p>
    </div>
  </footer>
</body>
</html>