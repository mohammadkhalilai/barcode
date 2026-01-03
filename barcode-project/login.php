<?php
require_once __DIR__ . "/config.php";
require_once __DIR__ . "/db.php";

$data = json_decode(file_get_contents("php://input"), true);

$email = trim($data["email"] ?? "");
$password = $data["password"] ?? "";

if ($email === "" || $password === "") {
  http_response_code(400);
  echo json_encode(["success" => false, "message" => "Email and password are required"]);
  exit;
}

$pdo = getPDO();
$stmt = $pdo->prepare("SELECT id, name, email, password_hash FROM users WHERE email = ? LIMIT 1");
$stmt->execute([$email]);
$user = $stmt->fetch();

if (!$user || !password_verify($password, $user["password_hash"])) {
  http_response_code(401);
  echo json_encode(["success" => false, "message" => "Invalid email or password"]);
  exit;
}

echo json_encode([
  "success" => true,
  "user" => [
    "id" => $user["id"],
    "name" => $user["name"],
    "email" => $user["email"]
  ]
]);
