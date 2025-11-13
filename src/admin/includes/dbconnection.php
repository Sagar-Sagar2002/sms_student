<?php 
// DB credentials.
define('DB_HOST','mysql');
define('DB_USER','sagar');
define('DB_PASS','sagar');
define('DB_NAME','studentmsdb');
// Establish database connection.
try
{
$dbh = new PDO("mysql:host=".DB_HOST.";dbname=".DB_NAME,DB_USER, DB_PASS,array(PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES 'utf8'"));
}
catch (PDOException $e)
{
exit("Error: " . $e->getMessage());
}
?>
