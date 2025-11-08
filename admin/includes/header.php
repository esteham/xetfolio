<?php
require_once __DIR__ . '/../class.user.php';

$user = new USER();

$id = $_SESSION['userSession'];

$stmt = "select id, pic from admin where id = :id";
$stmt = $user->runQuery($stmt);
$stmt->execute([':id' => $id]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);
$img = $user['pic'];

?>
<!DOCTYPE html>
<html>

<head>
    <title>Admin Panel</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Modern CSS and JS libraries -->
    <script src="https://unpkg.com/@popperjs/core@2"></script>
    <script src="https://cdn.jsdelivr.net/npm/feather-icons/dist/feather.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="icon" type="image/x-icon" href="../images/fabicon.png">
    
    <style type="text/css">
        :root {
            --sidebar-width: 280px;
            --navbar-height: 60px;
            --primary-color: #6366f1;
            --dark-color: #1e293b;
        }
        
        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: #f8fafc;
        }
        
        .navbar {
            height: var(--navbar-height);
            background-color: white;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            padding: 0 1.5rem;
        }
        
        .navbar-brand {
            font-weight: 600;
            color: var(--dark-color);
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        /*.search-box {*/
        /*    width: 320px;*/
        /*    position: relative;*/
        /*}*/
        
        /*.search-box input {*/
        /*    padding-left: 2.5rem;*/
        /*    border-radius: 6px;*/
        /*    border: 1px solid #e2e8f0;*/
        /*    background-color: #f8fafc;*/
        /*    transition: all 0.2s;*/
        /*}*/
        
        /*.search-box input:focus {*/
        /*    background-color: white;*/
        /*    border-color: var(--primary-color);*/
        /*    box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.1);*/
        /*}*/
        
        /*.search-box i {*/
        /*    position: absolute;*/
        /*    left: 1rem;*/
        /*    top: 50%;*/
        /*    transform: translateY(-50%);*/
        /*    color: #94a3b8;*/
        /*}*/
        
        .user-dropdown {
            display: flex;
            align-items: center;
            gap: 12px;
            cursor: pointer;
        }
        
        .user-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #e2e8f0;
        }
        
        .user-name {
            font-weight: 500;
            color: var(--dark-color);
        }
        
        .dropdown-menu {
            border: none;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            border-radius: 8px;
            padding: 0.5rem;
        }
        
        .dropdown-item {
            border-radius: 6px;
            padding: 0.5rem 1rem;
            font-size: 0.875rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .dropdown-item:hover {
            background-color: #f1f5f9;
        }
        
        .dropdown-divider {
            border-color: #f1f5f9;
            margin: 0.25rem 0;
        }
        
        .logout-item {
            color: #ef4444;
        }
        
        .logout-item:hover {
            background-color: #fee2e2;
        }
    </style>
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-white">
        <a href="index.php" class="navbar-brand">
            <i class="bi bi-speedometer2"></i>
            <span>Admin Dashboard</span>
        </a>
        
        <div class="d-flex align-items-center w-100">
            <div class="dropdown ms-auto">
                <div class="user-dropdown" data-bs-toggle="dropdown" aria-expanded="false">
                    <img src="assets/images/<?= $img ?>" alt="admin" class="user-avatar">
                    <span class="user-name">Admin</span>
                    <i class="bi bi-chevron-down"></i>
                </div>
                <ul class="dropdown-menu dropdown-menu-end">
                    <li>
                        <a class="dropdown-item" href="index.php?page=profile">
                            <i class="bi bi-person"></i> Profile
                        </a>
                    </li>
                    <li><hr class="dropdown-divider"></li>
                    <li>
                        <a class="dropdown-item logout-item" href="logout.php">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>

    </nav>

    <div class="container-fluid">
        <div class="row">