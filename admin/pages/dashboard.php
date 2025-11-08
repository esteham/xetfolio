<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Portfolio Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3f37c9;
            --accent-color: #4cc9f0;
            --dark-color: #1a1a2e;
            --light-color: #f8f9fa;
            --success-color: #4ade80;
            --warning-color: #fbbf24;
            --danger-color: #f87171;
        }
        
        body {
            background-color: #f5f7fb;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 15px rgba(0, 0, 0, 0.1);
        }
        
        .stat-card .icon {
            font-size: 2.5rem;
            opacity: 0.8;
        }
        
        .stat-card .count {
            font-size: 1.8rem;
            font-weight: 700;
        }
        
        .stat-card .label {
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        .project-card .progress {
            height: 8px;
            border-radius: 4px;
        }
        
        .recent-activity .activity-item {
            border-left: 3px solid var(--primary-color);
            padding-left: 15px;
            margin-bottom: 20px;
        }
        
        .recent-activity .activity-time {
            font-size: 0.8rem;
            color: #6c757d;
        }
        
        .portfolio-img {
            height: 150px;
            object-fit: cover;
            border-radius: 8px 8px 0 0;
        }
        
        @media (max-width: 768px) {
            .sidebar {
                margin-left: -250px;
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .sidebar.active {
                margin-left: 0;
            }
            
            .main-content.active {
                margin-left: 250px;
            }
        }
    </style>
</head>
<body>
    <div class="container-fluid py-4">
        <!-- Main Content -->
        <div class="main-content" id="mainContent">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="h4 mb-0">Portfolio Dashboard</h2>
                    <p class="text-muted mb-0">Welcome back, <span id="adminUsername">Admin</span>!</p>
                </div>
                <button class="btn btn-primary d-md-none" id="sidebarToggle">
                    <i class="bi bi-list"></i>
                </button>
            </div>
            
            <!-- Stats Cards -->
            <div class="row mb-4">
                <div class="col-md-3 mb-3">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="count" id="blogCount">0</div>
                                    <div class="label">Total Blog Posts</div>
                                </div>
                                <div class="icon text-primary">
                                    <i class="bi bi-file-earmark-text"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="count" id="portfolioCount">0</div>
                                    <div class="label">Portfolio Items</div>
                                </div>
                                <div class="icon text-success">
                                    <i class="bi bi-briefcase"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="count" id="messageCount">0</div>
                                    <div class="label">New Messages</div>
                                </div>
                                <div class="icon text-warning">
                                    <i class="bi bi-envelope"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="card stat-card bg-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <div class="count" id="categoryCount">0</div>
                                    <div class="label">Categories</div>
                                </div>
                                <div class="icon text-info">
                                    <i class="bi bi-tags"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Recent Portfolio Items -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="card bg-white">
                        <div class="card-header bg-white border-0">
                            <h5 class="mb-0">Recent Portfolio Items</h5>
                        </div>
                        <div class="card-body">
                            <div class="row" id="portfolioItems">
                                <!-- Portfolio items will be loaded here -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Recent Blog Posts and Activity -->
            <div class="row">
                <div class="col-lg-8 mb-4">
                    <div class="card bg-white">
                        <div class="card-header bg-white border-0">
                            <h5 class="mb-0">Recent Blog Posts</h5>
                        </div>
                        <div class="card-body" id="blogPosts">
                            <!-- Blog posts will be loaded here -->
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4 mb-4">
                    <div class="card bg-white">
                        <div class="card-header bg-white border-0">
                            <h5 class="mb-0">Recent Messages</h5>
                        </div>
                        <div class="card-body recent-activity" id="recentMessages">
                            <!-- Recent messages will be loaded here -->
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Sample data - in a real application, this would come from your database via PHP
        // For demonstration, I'm using the structure from your SQL file
        
        // Function to fetch data (in a real app, this would be an AJAX call to a PHP endpoint)
        function fetchDashboardData() {
            // Simulate fetching data from database
            setTimeout(() => {
                // Admin data
                const adminData = {
                    username: "xetfolio",
                    email: "eshasan1287005@gmail.com"
                };
                
                // Count data
                const counts = {
                    blogs: 1,
                    portfolio: 4,
                    messages: 17,
                    categories: 4
                };
                
                // Portfolio items
                const portfolioItems = [
                    {
                        id: 25,
                        name: "Xet Aviation",
                        url: "https://aviation.xetroot.com",
                        category: "PHP",
                        image: "port_6863884e325360.39743401.gif",
                        desc: "Aviation is a custom dynamic website developed using core PHP..."
                    },
                    {
                        id: 26,
                        name: "Xetshop",
                        url: "https://eshop.xetroot.com/",
                        category: "PHP",
                        image: "port_6864cf4e4cab7.gif",
                        desc: "eShop is a fully custom e-commerce website developed using core PHP..."
                    },
                    {
                        id: 27,
                        name: "Xetout",
                        url: "https://xetout.xetroot.com/",
                        category: "Wordpress",
                        image: "port_687b5b372803f0.15989271.gif",
                        desc: "Xetout is a fully custom WordPress theme that I designed and developed from scratch..."
                    },
                    {
                        id: 28,
                        name: "Xetlab",
                        url: "https://xetlab.xetroot.com/",
                        category: "wordpress",
                        image: "port_687b5dedbf38c4.64295480.gif",
                        desc: "Xelab is a customized WordPress website built using the Astra theme as a base..."
                    }
                ];
                
                // Blog posts
                const blogPosts = [
                    {
                        id: 34,
                        title: "Childrens are playing football on a sunny beach",
                        category: "News",
                        short_desc: "Two children play football on a sandy beach, laughing as they chase the ball barefoot under the warm sun...",
                        views: 841,
                        date: "2025-06-30 13:25:24",
                        image: "thumb_68623be4cc62b.jpg"
                    }
                ];
                
                // Recent messages
                const recentMessages = [
                    {
                        id: 17,
                        name: "Jodie Fison",
                        email: "hacked@xetroot.com",
                        subject: "Your WebSite Has Been Hacked",
                        date: "2025-07-19 11:34:01",
                        excerpt: "We have hacked your website https://xetroot.com and extracted your databases..."
                    },
                    {
                        id: 16,
                        name: "AhmetAlode",
                        email: "morrismi1@outlook.com",
                        subject: "Choice",
                        date: "2025-07-14 12:23:26",
                        excerpt: "I'm Ahmet, a bank staff in a Turkish bank. I've been looking for someone who has the same nationality as you..."
                    },
                    {
                        id: 15,
                        name: "Mike Patrick Taylor",
                        email: "info@strictlydigital.net",
                        subject: "Semrush links for xetroot.com",
                        date: "2025-07-13 21:41:14",
                        excerpt: "Getting some collection of links linking to xetroot.com could have zero worth or harmful results for your business..."
                    },
                    {
                        id: 14,
                        name: "Manshi Dubey",
                        email: "manshidubey028@gmail.com",
                        subject: "Re: New Message !!",
                        date: "2025-07-11 16:10:24",
                        excerpt: "I checked your website. You have an impressive site but ranking is not good on Google, Yahoo and Bing..."
                    }
                ];
                
                // Update the UI with the fetched data
                updateDashboard(adminData, counts, portfolioItems, blogPosts, recentMessages);
            }, 500);
        }
        
        // Function to update the UI with data
        function updateDashboard(adminData, counts, portfolioItems, blogPosts, recentMessages) {
            // Update admin info
            document.getElementById('adminUsername').textContent = adminData.username;
            
            // Update counts
            document.getElementById('blogCount').textContent = counts.blogs;
            document.getElementById('portfolioCount').textContent = counts.portfolio;
            document.getElementById('messageCount').textContent = counts.messages;
            document.getElementById('categoryCount').textContent = counts.categories;
            
            // Render portfolio items
            const portfolioContainer = document.getElementById('portfolioItems');
            portfolioContainer.innerHTML = portfolioItems.map(item => `
                <div class="col-md-6 col-lg-3 mb-4">
                    <div class="card h-100">
                        <img src="https://xetroot.com/images/portfolio/${item.image}" class="card-img-top portfolio-img" alt="${item.name}">
                        <div class="card-body">
                            <h5 class="card-title">${item.name}</h5>
                            <span class="badge bg-primary mb-2">${item.category}</span>
                            <p class="card-text text-muted small">${item.desc.substring(0, 100)}...</p>
                            <a href="${item.url}" target="_blank" class="btn btn-sm btn-outline-primary">View Project</a>
                        </div>
                    </div>
                </div>
            `).join('');
            
            // Render blog posts
            const blogContainer = document.getElementById('blogPosts');
            blogContainer.innerHTML = blogPosts.map(post => `
                <div class="blog-post mb-4 p-3 border rounded">
                    <div class="row">
                        <div class="col-md-3">
                            <img src="https://xetroot.com/images/blog/${post.image}" class="img-fluid rounded" alt="${post.title}">
                        </div>
                        <div class="col-md-9">
                            <h5>${post.title}</h5>
                            <span class="badge bg-secondary">${post.category}</span>
                            <span class="text-muted small ms-2"><i class="bi bi-eye"></i> ${post.views} views</span>
                            <p class="mt-2">${post.short_desc}</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <small class="text-muted">Posted: ${formatDate(post.date)}</small>
                                <a href="#" class="btn btn-sm btn-outline-primary">View Post</a>
                            </div>
                        </div>
                    </div>
                </div>
            `).join('');
            
            // Render recent messages
            const messagesContainer = document.getElementById('recentMessages');
            messagesContainer.innerHTML = recentMessages.slice(0, 2).map(msg => `
                <div class="activity-item">
                    <h6 class="mb-1">${msg.subject}</h6>
                    <p class="small mb-1">From: ${msg.name} &lt;${msg.email}&gt;</p>
                    <p class="small mb-2 text-muted">${msg.excerpt.substring(0, 80)}...</p>
                    <div class="activity-time">${formatDate(msg.date)}</div>
                </div>
            `).join('');
        }
        
        // Helper function to format dates
        function formatDate(dateString) {
            const options = { year: 'numeric', month: 'short', day: 'numeric' };
            return new Date(dateString).toLocaleDateString(undefined, options);
        }
        
        // Toggle sidebar on mobile
        document.getElementById('sidebarToggle').addEventListener('click', function() {
            document.getElementById('sidebar').classList.toggle('active');
            document.getElementById('mainContent').classList.toggle('active');
        });
        
        // Fetch and display data when page loads
        document.addEventListener('DOMContentLoaded', fetchDashboardData);
    </script>
</body>
</html>