<?php
header("Content-Type: application/json; charset=UTF-8");

require_once __DIR__ . "/db.php";
$pdo = getPDO();

echo json_encode(["ok" => true, "message" => "DB connected using db.php"]);
exit;
