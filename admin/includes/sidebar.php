<?php
// Get the current page from URL
$current_page = isset($_GET['page']) ? $_GET['page'] : 'dashboard';
?>

<div class="col-md-2 sidebar p-0">
    <ul class="nav flex-column nav-pills p-3" style="background-color: #ffffff; border-radius: 0 15px 15px 0; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);">
        <li class="nav-item mb-2">
            <a class="nav-link d-flex align-items-center rounded-3 px-3 py-2 <?php echo ($current_page == 'dashboard') ? 'active' : 'text-dark'; ?>"
                href="index.php?page=dashboard"
                style="transition: all 0.3s ease;">
                <i class="bi bi-speedometer2 me-2"></i>Dashboard
                <?php if ($current_page == 'dashboard'): ?>
                <span class="ms-auto"><i class="bi bi-chevron-right"></i></span>
                <?php endif; ?>
            </a>
        </li>

        <li class="nav-item mb-2">
            <a class="nav-link d-flex align-items-center rounded-3 px-3 py-2 <?php echo ($current_page == 'allblog') ? 'active' : 'text-dark'; ?>"
                href="index.php?page=allblog"
                style="transition: all 0.3s ease;">
                <i class="bi bi-journal-text me-2"></i>Blogs
                <?php if ($current_page == 'allblog'): ?>
                <span class="ms-auto"><i class="bi bi-chevron-right"></i></span>
                <?php endif; ?>
            </a>
        </li>

        <li class="nav-item mb-2">
            <a class="nav-link d-flex align-items-center rounded-3 px-3 py-2 <?php echo ($current_page == 'allportfolio') ? 'active' : 'text-dark'; ?>"
                href="index.php?page=allportfolio"
                style="transition: all 0.3s ease;">
                <i class="bi bi-collection me-2"></i>Portfolio
                <?php if ($current_page == 'allportfolio'): ?>
                <span class="ms-auto"><i class="bi bi-chevron-right"></i></span>
                <?php endif; ?>
            </a>
        </li>
        
        <li class="nav-item mb-2">
            <a class="nav-link d-flex align-items-center rounded-3 px-3 py-2 <?php echo ($current_page == 'message') ? 'active' : 'text-dark'; ?>"
                href="index.php?page=message"
                style="transition: all 0.3s ease;">
                <i class="bi bi-envelope me-2"></i>Message
                <?php if ($current_page == 'message'): ?>
                <span class="ms-auto"><i class="bi bi-chevron-right"></i></span>
                <?php endif; ?>
            </a>
        </li>

        <li class="nav-item mb-2">
            <a class="nav-link d-flex align-items-center rounded-3 px-3 py-2 <?php echo ($current_page == 'category') ? 'active' : 'text-dark'; ?>"
                href="index.php?page=category"
                style="transition: all 0.3s ease;">
                <i class="bi bi-tags me-2"></i>Categories
                <?php if ($current_page == 'category'): ?>
                <span class="ms-auto"><i class="bi bi-chevron-right"></i></span>
                <?php endif; ?>
            </a>
        </li>

        <li class="nav-item mb-2">
            <a class="nav-link d-flex align-items-center rounded-3 px-3 py-2 <?php echo ($current_page == 'profile') ? 'active' : 'text-dark'; ?>"
                href="index.php?page=profile"
                style="transition: all 0.3s ease;">
                <i class="bi bi-person me-2"></i>Profile
                <?php if ($current_page == 'profile'): ?>
                <span class="ms-auto"><i class="bi bi-chevron-right"></i></span>
                <?php endif; ?>
            </a>
        </li>
    </ul>
</div>

<style>
.sidebar .nav-link {
    transition: all 0.3s ease;
    background-color: transparent !important;
}
.sidebar .nav-link:hover {
    background-color: #f0f2f5 !important;
    transform: translateX(5px);
}
.sidebar .nav-link.active {
    background-color: #e9f5ff !important;
    color: #0d6efd !important;
    border-left: 3px solid #0d6efd;
    transform: translateX(0);
}
.sidebar .nav-link.active .bi {
    color: #0d6efd !important;
}
.sidebar .bi {
    color: #6c757d;
}
</style>