<?php
require_once __DIR__ . "/config.php";
require_once __DIR__ . "/db.php";

$barcode = isset($_GET["barcode"]) ? trim($_GET["barcode"]) : "";

if ($barcode === "") {
  http_response_code(400);
  echo json_encode(["found" => false, "message" => "barcode is required"]);
  exit;
}

$pdo = getPDO();
$stmt = $pdo->prepare("SELECT id, barcode, name, description, price, quantity, created_at FROM products WHERE barcode = ? LIMIT 1");
$stmt->execute([$barcode]);
$product = $stmt->fetch();

if ($product) {
  echo json_encode(["found" => true, "product" => $product]);
} else {
  echo json_encode(["found" => false, "message" => "Not found"]);
}
