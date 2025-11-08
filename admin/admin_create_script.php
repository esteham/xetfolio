<?php

try 
{
	$conn = new PDO("mysql:host=localhost;dbname=","","");
	$conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

	$password = password_hash('', PASSWORD_DEFAULT);

	$sql = "INSERT INTO admin (username, email, pass, status) VALUES (:uname, :email, :pass, 'active')";

	$stmt = $conn->prepare($sql);
	$stmt->execute([

		':uname' => '',
		':email' => '',
		':pass' => $password
	]);

	echo "Admin user created successfully";
} 
catch (PDOException $e) 
{
	echo "DB Error:".$e->getMessage();
}

?>