<?php
$host = "localhost";
$user = "root";
$pass = "";
$db   = "creative_portfolio";

$pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $pass);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
?>