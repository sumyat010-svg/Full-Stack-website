<?php
header('Content-Type: application/json');
require_once __DIR__ . '/config.php';

function jsonResponse($payload, $statusCode = 200)
{
    http_response_code($statusCode);
    echo json_encode($payload, JSON_UNESCAPED_UNICODE);
    exit;
}

$method = $_SERVER['REQUEST_METHOD'];

if ($method !== 'GET') {
    jsonResponse(['success' => false, 'message' => 'Method not allowed.'], 405);
}

$type = $_GET['type'] ?? '';

$sql = "SELECT resource_id, title, resource_type, file_path, description FROM culinary_resources";
$params = [];
$types = '';

if ($type !== '' && $type !== 'all') {
    $sql .= " WHERE resource_type = ?";
    $params[] = $type;
    $types .= 's';
}

$sql .= " ORDER BY resource_type, title";

if (!empty($params)) {
    $stmt = $conn->prepare($sql);
    $stmt->bind_param($types, ...$params);
    $stmt->execute();
    $result = $stmt->get_result();
    $stmt->close();
} else {
    $result = $conn->query($sql);
}

if ($result === false) {
    jsonResponse(['success' => false, 'message' => 'Query failed', 'error' => $conn->error], 500);
}

$resources = [];
while ($row = $result->fetch_assoc()) {
    $resources[] = $row;
}

// Group by resource_type for easy frontend rendering
$grouped = [];
foreach ($resources as $r) {
    $grouped[$r['resource_type']][] = $r;
}

jsonResponse([
    'success' => true,
    'resources' => $resources,
    'grouped' => $grouped
]);

$conn->close();
?>
