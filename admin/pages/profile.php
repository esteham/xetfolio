<?php
session_start();

// Database connection
$db = new mysqli('127.0.0.1:3306', 'u975049586_xetroot', 'Dipannita.6jet', 'u975049586_portfolio');

// Check connection
if ($db->connect_error) {
    die("Connection failed: " . $db->connect_error);
}

// Get admin data
$admin_id = 5; // The ID from your database
$query = "SELECT * FROM admin WHERE id = ?";
$stmt = $db->prepare($query);
$stmt->bind_param("i", $admin_id);
$stmt->execute();
$result = $stmt->get_result();
$admin = $result->fetch_assoc();

// Available roles from your database enum
$available_roles = ['Admin', 'Author', 'Editor', 'Guest'];

// Handle form submissions
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Update profile information
    if (isset($_POST['update_profile'])) {
        $username = trim($_POST['username']);
        $email = trim($_POST['email']);
        $role = $_POST['role'];
        
        // Validate role
        if (!in_array($role, $available_roles)) {
            $profile_error = "Invalid role selected";
        } else {
            $update_query = "UPDATE admin SET username = ?, email = ?, type = ? WHERE id = ?";
            $stmt = $db->prepare($update_query);
            $stmt->bind_param("sssi", $username, $email, $role, $admin_id);
            
            if ($stmt->execute()) {
                $profile_success = "Profile updated successfully!";
                // Refresh admin data
                $admin['username'] = $username;
                $admin['email'] = $email;
                $admin['type'] = $role;
            } else {
                $profile_error = "Error updating profile: " . $db->error;
            }
        }
    }
    
    // Change password
    if (isset($_POST['change_password'])) {
        $current_pass = $_POST['current_pass'];
        $new_pass = $_POST['new_pass'];
        $confirm_pass = $_POST['confirm_pass'];
        
        // Verify current password
        if (password_verify($current_pass, $admin['pass'])) {
            if ($new_pass === $confirm_pass) {
                if (strlen($new_pass) >= 8) {
                    $hashed_pass = password_hash($new_pass, PASSWORD_DEFAULT);
                    $update_pass = "UPDATE admin SET pass = ? WHERE id = ?";
                    $stmt = $db->prepare($update_pass);
                    $stmt->bind_param("si", $hashed_pass, $admin_id);
                    if ($stmt->execute()) {
                        $password_success = "Password changed successfully!";
                    } else {
                        $password_error = "Error updating password: " . $db->error;
                    }
                } else {
                    $password_error = "Password must be at least 8 characters long";
                }
            } else {
                $password_error = "New passwords don't match!";
            }
        } else {
            $password_error = "Current password is incorrect!";
        }
    }
    
    // Upload profile picture
    if (isset($_POST['upload_pic']) && !empty($_FILES['profile_pic']['name'])) {
        $target_dir = "images/uploads/profile_pics/";
        $imageFileType = strtolower(pathinfo($_FILES["profile_pic"]["name"], PATHINFO_EXTENSION));
        
        // Check if image file is actual image
        $check = getimagesize($_FILES["profile_pic"]["tmp_name"]);
        if ($check !== false) {
            // Generate unique filename
            $new_filename = "admin_" . $admin_id . "_" . uniqid() . "." . $imageFileType;
            $target_file = $target_dir . $new_filename;
            
            // Check file size (max 2MB)
            if ($_FILES["profile_pic"]["size"] <= 2000000) {
                // Allow certain file formats
                if ($imageFileType == "jpg" || $imageFileType == "png" || $imageFileType == "jpeg" || $imageFileType == "webp") {
                    if (move_uploaded_file($_FILES["profile_pic"]["tmp_name"], $target_file)) {
                        // Delete old picture if exists
                        if (!empty($admin['pic']) && file_exists($target_dir . $admin['pic'])) {
                            unlink($target_dir . $admin['pic']);
                        }
                        
                        // Update database with new picture path
                        $update_pic = "UPDATE admin SET pic = ? WHERE id = ?";
                        $stmt = $db->prepare($update_pic);
                        $stmt->bind_param("si", $new_filename, $admin_id);
                        if ($stmt->execute()) {
                            $pic_success = "Profile picture updated successfully!";
                            $admin['pic'] = $new_filename;
                        } else {
                            $pic_error = "Error updating profile picture in database";
                            unlink($target_file); // Remove uploaded file if DB update fails
                        }
                    } else {
                        $pic_error = "Sorry, there was an error uploading your file.";
                    }
                } else {
                    $pic_error = "Sorry, only JPG, JPEG, PNG & WEBP files are allowed.";
                }
            } else {
                $pic_error = "Sorry, your file is too large (max 2MB).";
            }
        } else {
            $pic_error = "File is not an image.";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en" class="h-full bg-gray-100">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="h-full">
    <div class="min-h-full">
        <!-- Modern navigation would go here -->
        
        <main class="py-10">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                <div class="flex justify-between items-center mb-8">
                    <h1 class="text-3xl font-bold text-gray-900">Admin Profile</h1>
                </div>
                
                <div class="grid grid-cols-1 gap-6 lg:grid-cols-3">
                    <!-- Profile Card -->
                    <div class="bg-white shadow rounded-lg overflow-hidden lg:col-span-1">
                        <div class="p-6">
                            <div class="flex flex-col items-center">
                                <div class="relative">
                                    <img class="h-32 w-32 rounded-full object-cover border-4 border-indigo-100" 
                                         src="<?php echo !empty($admin['pic']) ? 'images/uploads/profile_pics/' . htmlspecialchars($admin['pic']) : 'https://ui-avatars.com/api/?name=' . urlencode($admin['username']) . '&background=random'; ?>" 
                                         alt="Profile Picture">
                                    <div class="absolute bottom-0 right-0 bg-indigo-600 rounded-full p-2 cursor-pointer" 
                                         onclick="document.getElementById('profile_pic').click()">
                                        <i class="fas fa-camera text-white text-sm"></i>
                                    </div>
                                </div>
                                <h2 class="mt-4 text-xl font-semibold text-gray-800"><?php echo htmlspecialchars($admin['username']); ?></h2>
                                <p class="text-gray-600"><?php echo htmlspecialchars($admin['email']); ?></p>
                                
                                <div class="mt-4 flex space-x-2">
                                    <span class="px-3 py-1 bg-<?php echo $admin['status'] == 'active' ? 'green' : 'red'; ?>-100 text-<?php echo $admin['status'] == 'active' ? 'green' : 'red'; ?>-800 text-xs font-medium rounded-full">
                                        <?php echo ucfirst($admin['status']); ?>
                                    </span>
                                    <span class="px-3 py-1 bg-indigo-100 text-indigo-800 text-xs font-medium rounded-full">
                                        <?php echo htmlspecialchars($admin['type']); ?>
                                    </span>
                                </div>
                            </div>
                            
                            <!-- Hidden file input for profile picture -->
                            <form method="post" enctype="multipart/form-data" class="hidden">
                                <input type="file" name="profile_pic" id="profile_pic" accept="image/*" onchange="this.form.submit()">
                            </form>
                        </div>
                    </div>
                    
                    <!-- Profile Settings -->
                    <div class="bg-white shadow rounded-lg overflow-hidden lg:col-span-2">
                        <div class="p-6">
                            <h2 class="text-xl font-semibold text-gray-800 mb-6">Profile Settings</h2>
                            
                            <?php if (isset($profile_success)): ?>
                                <div class="mb-6 p-4 bg-green-50 text-green-700 rounded-lg">
                                    <i class="fas fa-check-circle mr-2"></i><?php echo $profile_success; ?>
                                </div>
                            <?php endif; ?>
                            <?php if (isset($profile_error)): ?>
                                <div class="mb-6 p-4 bg-red-50 text-red-700 rounded-lg">
                                    <i class="fas fa-exclamation-circle mr-2"></i><?php echo $profile_error; ?>
                                </div>
                            <?php endif; ?>
                            
                            <form method="post">
                                <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
                                    <div>
                                        <label for="username" class="block text-sm font-medium text-gray-700 mb-1">Username</label>
                                        <input type="text" name="username" id="username" 
                                               class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-indigo-500 focus:border-indigo-500" 
                                               value="<?php echo htmlspecialchars($admin['username']); ?>">
                                    </div>
                                    
                                    <div>
                                        <label for="email" class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                                        <input type="email" name="email" id="email" 
                                               class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-indigo-500 focus:border-indigo-500" 
                                               value="<?php echo htmlspecialchars($admin['email']); ?>">
                                    </div>
                                    
                                    <div>
                                        <label for="role" class="block text-sm font-medium text-gray-700 mb-1">Role</label>
                                        <select name="role" id="role" class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-indigo-500 focus:border-indigo-500">
                                            <?php foreach ($available_roles as $role): ?>
                                                <option value="<?php echo $role; ?>" <?php echo $admin['type'] == $role ? 'selected' : ''; ?>>
                                                    <?php echo $role; ?>
                                                </option>
                                            <?php endforeach; ?>
                                        </select>
                                    </div>
                                </div>
                                
                                <div class="mt-6 flex justify-end">
                                    <button type="submit" name="update_profile" 
                                            class="px-4 py-2 bg-indigo-600 text-white rounded-md hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500">
                                        Save Changes
                                    </button>
                                </div>
                            </form>
                            
                            <hr class="my-8 border-gray-200">
                            
                            <!-- Password Change Section -->
                            <h2 class="text-xl font-semibold text-gray-800 mb-6">Change Password</h2>
                            
                            <?php if (isset($password_success)): ?>
                                <div class="mb-6 p-4 bg-green-50 text-green-700 rounded-lg">
                                    <i class="fas fa-check-circle mr-2"></i><?php echo $password_success; ?>
                                </div>
                            <?php endif; ?>
                            <?php if (isset($password_error)): ?>
                                <div class="mb-6 p-4 bg-red-50 text-red-700 rounded-lg">
                                    <i class="fas fa-exclamation-circle mr-2"></i><?php echo $password_error; ?>
                                </div>
                            <?php endif; ?>
                            
                            <form method="post">
                                <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
                                    <div>
                                        <label for="current_pass" class="block text-sm font-medium text-gray-700 mb-1">Current Password</label>
                                        <div class="relative">
                                            <input type="password" name="current_pass" id="current_pass" 
                                                   class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-indigo-500 focus:border-indigo-500" 
                                                   required>
                                            <button type="button" class="absolute right-3 top-2 text-gray-400 hover:text-gray-500" 
                                                    onclick="togglePasswordVisibility('current_pass')">
                                                <i class="far fa-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                    
                                    <div>
                                        <label for="new_pass" class="block text-sm font-medium text-gray-700 mb-1">New Password</label>
                                        <div class="relative">
                                            <input type="password" name="new_pass" id="new_pass" 
                                                   class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-indigo-500 focus:border-indigo-500" 
                                                   required>
                                            <button type="button" class="absolute right-3 top-2 text-gray-400 hover:text-gray-500" 
                                                    onclick="togglePasswordVisibility('new_pass')">
                                                <i class="far fa-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                    
                                    <div>
                                        <label for="confirm_pass" class="block text-sm font-medium text-gray-700 mb-1">Confirm New Password</label>
                                        <div class="relative">
                                            <input type="password" name="confirm_pass" id="confirm_pass" 
                                                   class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-indigo-500 focus:border-indigo-500" 
                                                   required>
                                            <button type="button" class="absolute right-3 top-2 text-gray-400 hover:text-gray-500" 
                                                    onclick="togglePasswordVisibility('confirm_pass')">
                                                <i class="far fa-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="mt-6 flex justify-end">
                                    <button type="submit" name="change_password" 
                                            class="px-4 py-2 bg-indigo-600 text-white rounded-md hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500">
                                        Change Password
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script>
        function togglePasswordVisibility(fieldId) {
            const field = document.getElementById(fieldId);
            const icon = field.nextElementSibling.querySelector('i');
            
            if (field.type === 'password') {
                field.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                field.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        }
        
        // Show file name when profile picture is selected
        document.getElementById('profile_pic').addEventListener('change', function(e) {
            if (this.files.length > 0) {
                // You could show the filename here if needed
                this.form.submit();
            }
        });
    </script>
</body>
</html>