<?php
header('Content-Type: application/json');
require_once __DIR__ . '/config.php';

function getRequestData()
{
    $contentType = $_SERVER['CONTENT_TYPE'] ?? '';
    if (stripos($contentType, 'application/json') !== false) {
        $raw = file_get_contents('php://input');
        $data = json_decode($raw, true);
        if (is_array($data)) {
            return $data;
        }
    }

    return $_POST;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['success' => false, 'message' => 'Method not allowed.']);
    exit;
}

$data = getRequestData();
$email = trim($data['email'] ?? '');
$password = $data['password'] ?? '';

if ($email === '' || $password === '') {
    echo json_encode(['success' => false, 'message' => 'Please enter both email and password.']);
    exit;
}

$stmt = $conn->prepare('SELECT user_id, first_name, last_name, password FROM users WHERE email = ?');
$stmt->bind_param('s', $email);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows === 0) {
    echo json_encode(['success' => false, 'message' => 'User not found.']);
    $stmt->close();
    $conn->close();
    exit;
}

$row = $result->fetch_assoc();
if (password_verify($password, $row['password'])) {
    echo json_encode([
        'success' => true,
        'message' => 'Login successful.',
        'user' => [
            'id' => $row['user_id'],
            'firstName' => $row['first_name'],
            'lastName' => $row['last_name'],
            'email' => $email
        ]
    ]);
} else {
    echo json_encode(['success' => false, 'message' => 'Wrong password.']);
}

$stmt->close();
$conn->close();
?>