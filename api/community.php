<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') { http_response_code(200); exit; }
require_once __DIR__ . '/config.php';

function getRequestData()
{
    $contentType = $_SERVER['CONTENT_TYPE'] ?? '';

    // Handle multipart/form-data (FormData with or without file)
    if (stripos($contentType, 'multipart/form-data') !== false) {
        return $_POST;
    }

    // Handle application/json
    if (stripos($contentType, 'application/json') !== false) {
        $raw = file_get_contents('php://input');
        $data = json_decode($raw, true);
        if (is_array($data)) {
            return $data;
        }
    }

    // Handle application/x-www-form-urlencoded
    if (stripos($contentType, 'application/x-www-form-urlencoded') !== false) {
        return $_POST;
    }

    // Fallback: try $_POST first, then try JSON
    if (!empty($_POST)) {
        return $_POST;
    }
    $raw = file_get_contents('php://input');
    $data = json_decode($raw, true);
    if (is_array($data)) {
        return $data;
    }
    return [];
}

function saveUploadedFile($fileField)
{
    if (!isset($_FILES[$fileField]) || $_FILES[$fileField]['error'] !== UPLOAD_ERR_OK) {
        return null;
    }
    $file = $_FILES[$fileField];
    $allowedTypes = ['image/jpeg', 'image/png', 'image/gif', 'image/webp'];
    $maxSize = 5 * 1024 * 1024; // 5MB

    if (!in_array($file['type'], $allowedTypes)) {
        jsonResponse(['success' => false, 'message' => 'Only JPG, PNG, GIF, and WebP images are allowed.'], 400);
    }
    if ($file['size'] > $maxSize) {
        jsonResponse(['success' => false, 'message' => 'Image must be under 5MB.'], 400);
    }

    $ext = pathinfo($file['name'], PATHINFO_EXTENSION);
    $filename = 'community_' . time() . '_' . bin2hex(random_bytes(4)) . '.' . strtolower($ext);
    $uploadDir = dirname(__DIR__) . '/asset/recipes/';

    if (!is_dir($uploadDir)) {
        mkdir($uploadDir, 0755, true);
    }

    $dest = $uploadDir . $filename;
    if (move_uploaded_file($file['tmp_name'], $dest)) {
        return $filename;
    }
    return null;
}

function jsonResponse($payload, $statusCode = 200)
{
    http_response_code($statusCode);
    echo json_encode($payload, JSON_UNESCAPED_UNICODE);
    exit;
}

$method = $_SERVER['REQUEST_METHOD'];
$action = $_GET['action'] ?? $_POST['action'] ?? '';

// ===== GET: Fetch community posts or comments =====
if ($method === 'GET') {
    if ($action === 'comments') {
        $recipeId = intval($_GET['recipe_id'] ?? 0);
        if ($recipeId <= 0) {
            jsonResponse(['success' => false, 'message' => 'Invalid recipe ID.'], 400);
        }

        $stmt = $conn->prepare("SELECT c.comment_id, c.comment, c.comment_date, c.user_id,
                                      COALESCE(u.first_name, 'Anonymous') AS author_name
                               FROM comments c
                               LEFT JOIN users u ON c.user_id = u.user_id
                               WHERE c.recipe_id = ?
                               ORDER BY c.comment_date DESC
                               LIMIT 20");
        $stmt->bind_param('i', $recipeId);
        $stmt->execute();
        $result = $stmt->get_result();
        $comments = [];
        while ($row = $result->fetch_assoc()) {
            $comments[] = $row;
        }
        $stmt->close();

        jsonResponse(['success' => true, 'comments' => $comments]);
        exit;
    }

    if ($action === 'posts' || $action === '') {
        $category = $_GET['category'] ?? '';
        $search = $_GET['search'] ?? '';

        $sql = "SELECT cc.post_id, cc.user_id, cc.recipe_id, cc.cooking_tip, cc.experience,
                       cc.post_date, r.recipe_title, r.ingredients, r.instructions, r.image,
                       ct.category_name, cu.cuisine_name,
                       COALESCE(like_count.cnt, 0) AS like_count,
                       COALESCE(comment_count.cnt, 0) AS comment_count
                FROM community_cookbook cc
                LEFT JOIN recipes r ON cc.recipe_id = r.recipe_id
                LEFT JOIN categories ct ON r.category_id = ct.category_id
                LEFT JOIN cuisine_types cu ON r.cuisine_id = cu.cuisine_id
                LEFT JOIN (
                    SELECT recipe_id, COUNT(*) AS cnt FROM recipe_likes GROUP BY recipe_id
                ) like_count ON r.recipe_id = like_count.recipe_id
                LEFT JOIN (
                    SELECT recipe_id, COUNT(*) AS cnt FROM comments GROUP BY recipe_id
                ) comment_count ON r.recipe_id = comment_count.recipe_id";

        $conditions = [];
        $params = [];
        $types = '';

        if ($category !== '' && $category !== 'all') {
            $conditions[] = "ct.category_name = ?";
            $params[] = $category;
            $types .= 's';
        }

        if ($search !== '') {
            $conditions[] = "(r.recipe_title LIKE ? OR r.ingredients LIKE ? OR cc.cooking_tip LIKE ?)";
            $searchTerm = "%$search%";
            $params[] = $searchTerm;
            $params[] = $searchTerm;
            $params[] = $searchTerm;
            $types .= 'sss';
        }

        if (!empty($conditions)) {
            $sql .= " WHERE " . implode(' AND ', $conditions);
        }

        $sql .= " ORDER BY cc.post_date DESC";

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

        $posts = [];
        while ($row = $result->fetch_assoc()) {
            // Get user name
            if ($row['user_id']) {
                $uStmt = $conn->prepare("SELECT first_name, last_name FROM users WHERE user_id = ?");
                $uStmt->bind_param('i', $row['user_id']);
                $uStmt->execute();
                $uResult = $uStmt->get_result();
                $uRow = $uResult->fetch_assoc();
                $uStmt->close();
                $row['author_name'] = $uRow['first_name'] . ' ' . $uRow['last_name'];
            } else {
                $row['author_name'] = 'Anonymous';
            }

            // Get tags
            $tags = [];
            if ($row['category_name']) $tags[] = $row['category_name'];
            if ($row['cuisine_name']) $tags[] = $row['cuisine_name'];
            $row['tags'] = $tags;

            $posts[] = $row;
        }

        jsonResponse(['success' => true, 'posts' => $posts]);
    }
    exit;
}

// ===== POST: Submit a new community post =====
if ($method === 'POST') {
    $data = getRequestData();
    $action = $data['action'] ?? '';

    if ($action === 'share') {
        $name = trim($data['name'] ?? '');
        $recipeName = trim($data['recipeName'] ?? $data['recipe_name'] ?? '');
        $category = trim($data['category'] ?? '');
        $ingredients = trim($data['ingredients'] ?? '');
        $instructions = trim($data['instructions'] ?? '');

        // If data is empty, the form data wasn't parsed — return clear error
        if ($recipeName === '' && $ingredients === '' && $instructions === '' && $name === '') {
            jsonResponse(['success' => false, 'message' => 'Form data was not received by the server. Please try again.'], 400);
        }

        // Validate ALL required fields
        $missing = [];
        if ($name === '') $missing[] = 'Your Name';
        if ($recipeName === '') $missing[] = 'Recipe Name';
        if ($category === '') $missing[] = 'Category';
        if ($ingredients === '') $missing[] = 'Ingredients';
        if ($instructions === '') $missing[] = 'Instructions';

        if (!empty($missing)) {
            jsonResponse(['success' => false, 'message' => 'Please fill in: ' . implode(', ', $missing)], 400);
        }

        // Handle photo upload (optional)
        $imageFilename = null;
        if (isset($_FILES['recipePhoto']) && $_FILES['recipePhoto']['error'] === UPLOAD_ERR_OK && $_FILES['recipePhoto']['size'] > 0) {
            $file = $_FILES['recipePhoto'];
            $allowedTypes = ['image/jpeg', 'image/png', 'image/gif', 'image/webp'];
            if (!in_array($file['type'], $allowedTypes)) {
                jsonResponse(['success' => false, 'message' => 'Only JPG, PNG, GIF, and WebP images are allowed.'], 400);
            }
            if ($file['size'] > 5 * 1024 * 1024) {
                jsonResponse(['success' => false, 'message' => 'Image must be under 5MB.'], 400);
            }
            $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
            if (empty($ext)) $ext = 'jpg';
            $imageFilename = 'community_' . time() . '_' . bin2hex(random_bytes(4)) . '.' . $ext;
            $uploadDir = dirname(__DIR__) . '/asset/recipes/';
            if (!is_dir($uploadDir)) {
                @mkdir($uploadDir, 0755, true);
            }
            // Ensure trailing slash
            $uploadDir = rtrim($uploadDir, '/\\') . '/';
            $targetPath = $uploadDir . $imageFilename;

            $uploaded = false;
            // Try move_uploaded_file first
            if (function_exists('move_uploaded_file')) {
                $uploaded = @move_uploaded_file($file['tmp_name'], $targetPath);
            }
            // Fallback: copy
            if (!$uploaded) {
                $uploaded = @copy($file['tmp_name'], $targetPath);
            }
            // Fallback: read and write
            if (!$uploaded) {
                $content = @file_get_contents($file['tmp_name']);
                if ($content !== false) {
                    $uploaded = @file_put_contents($targetPath, $content) !== false;
                }
            }
            if (!$uploaded) {
                error_log("Community photo upload failed: {$file['tmp_name']} -> {$targetPath}");
                jsonResponse(['success' => false, 'message' => 'Failed to save photo. Please try again.'], 500);
            }
        }

        // Get user_id (required)
        $userId = isset($data['user_id']) ? intval($data['user_id']) : 0;
        if (!$userId) {
            jsonResponse(['success' => false, 'message' => 'You must be logged in to share recipes.'], 401);
        }

        // Get category_id
        $categoryId = null;
        if ($category !== '') {
            $catStmt = $conn->prepare("SELECT category_id FROM categories WHERE category_name = ?");
            $catStmt->bind_param('s', $category);
            $catStmt->execute();
            $catResult = $catStmt->get_result();
            $catRow = $catResult->fetch_assoc();
            $catStmt->close();
            if ($catRow) {
                $categoryId = $catRow['category_id'];
            }
        }

        // Build INSERT dynamically based on available values
        $columns = ['recipe_title', 'ingredients', 'instructions'];
        $placeholders = ['?', '?', '?'];
        $values = [$recipeName, $ingredients, $instructions];
        $types = 'sss';

        $columns[] = 'user_id';
        $placeholders[] = '?';
        $values[] = $userId;
        $types .= 'i';

        if ($categoryId !== null) {
            $columns[] = 'category_id';
            $placeholders[] = '?';
            $values[] = $categoryId;
            $types .= 'i';
        }
        if ($imageFilename !== null) {
            $columns[] = 'image';
            $placeholders[] = '?';
            $values[] = $imageFilename;
            $types .= 's';
        }

        $sql = "INSERT INTO recipes (" . implode(', ', $columns) . ") VALUES (" . implode(', ', $placeholders) . ")";
        $recStmt = $conn->prepare($sql);
        $recStmt->bind_param($types, ...$values);

        if ($recStmt->execute()) {
            $recipeId = $recStmt->insert_id;
            $recStmt->close();

            // Insert into community_cookbook
                $cbStmt = $conn->prepare("INSERT INTO community_cookbook (user_id, recipe_id) VALUES (?, ?)");
                $cbStmt->bind_param('ii', $userId, $recipeId);

            if ($cbStmt->execute()) {
                $postId = $cbStmt->insert_id;
                $cbStmt->close();
                jsonResponse([
                    'success' => true,
                    'message' => 'Recipe shared with the community!',
                    'post_id' => $postId
                ]);
            } else {
                $cbStmt->close();
                jsonResponse(['success' => false, 'message' => 'Failed to create community post: ' . $cbStmt->error], 500);
            }
        } else {
            jsonResponse(['success' => false, 'message' => 'Failed to save recipe: ' . $recStmt->error], 500);
        }
        exit;
    }

    if ($action === 'like') {
        $recipeId = intval($data['recipe_id'] ?? 0);
        $userId = isset($data['user_id']) ? intval($data['user_id']) : 0;

        if ($recipeId <= 0) {
            jsonResponse(['success' => false, 'message' => 'Invalid recipe ID.'], 400);
        }
        if (!$userId) {
            jsonResponse(['success' => false, 'message' => 'You must be logged in to like recipes.'], 401);
        }

        // Check for duplicate like
        $check = $conn->prepare("SELECT like_id FROM recipe_likes WHERE recipe_id = ? AND user_id = ?");
        $check->bind_param('ii', $recipeId, $userId);
        $check->execute();
        $checkResult = $check->get_result();
        $check->close();

        if ($checkResult->num_rows > 0) {
            jsonResponse(['success' => false, 'message' => 'Already liked.'], 409);
        }

        // Insert like
        $ins = $conn->prepare("INSERT INTO recipe_likes (recipe_id, user_id) VALUES (?, ?)");
        $ins->bind_param('ii', $recipeId, $userId);

        if ($ins->execute()) {
            $ins->close();
            // Get updated count
            $cntStmt = $conn->prepare("SELECT COUNT(*) AS cnt FROM recipe_likes WHERE recipe_id = ?");
            $cntStmt->bind_param('i', $recipeId);
            $cntStmt->execute();
            $cntResult = $cntStmt->get_result();
            $cntRow = $cntResult->fetch_assoc();
            $cntStmt->close();

            jsonResponse(['success' => true, 'like_count' => intval($cntRow['cnt'])]);
        } else {
            jsonResponse(['success' => false, 'message' => 'Failed to like: ' . $ins->error], 500);
        }
        exit;
    }

    if ($action === 'comment') {
        $recipeId = intval($data['recipe_id'] ?? 0);
        $commentText = trim($data['comment'] ?? '');
        $userId = isset($data['user_id']) ? intval($data['user_id']) : 0;

        if ($recipeId <= 0 || $commentText === '') {
            jsonResponse(['success' => false, 'message' => 'Recipe ID and comment are required.'], 400);
        }
        if (!$userId) {
            jsonResponse(['success' => false, 'message' => 'You must be logged in to comment.'], 401);
        }

        $stmt = $conn->prepare("INSERT INTO comments (recipe_id, user_id, comment) VALUES (?, ?, ?)");
        $stmt->bind_param('iis', $recipeId, $userId, $commentText);

        if ($stmt->execute()) {
            $stmt->close();

            // Get updated comment count
            $cntStmt = $conn->prepare("SELECT COUNT(*) AS cnt FROM comments WHERE recipe_id = ?");
            $cntStmt->bind_param('i', $recipeId);
            $cntStmt->execute();
            $cntResult = $cntStmt->get_result();
            $cntRow = $cntResult->fetch_assoc();
            $cntStmt->close();

            // Get latest comments for this recipe
            $comStmt = $conn->prepare("SELECT c.comment_id, c.comment, c.comment_date, c.user_id,
                                              COALESCE(u.first_name, 'Anonymous') AS author_name
                                       FROM comments c
                                       LEFT JOIN users u ON c.user_id = u.user_id
                                       WHERE c.recipe_id = ?
                                       ORDER BY c.comment_date DESC
                                       LIMIT 10");
            $comStmt->bind_param('i', $recipeId);
            $comStmt->execute();
            $comResult = $comStmt->get_result();
            $comments = [];
            while ($comRow = $comResult->fetch_assoc()) {
                $comments[] = $comRow;
            }
            $comStmt->close();

            jsonResponse([
                'success' => true,
                'comment_count' => intval($cntRow['cnt']),
                'comments' => $comments
            ]);
        } else {
            jsonResponse(['success' => false, 'message' => 'Failed to post comment: ' . $stmt->error], 500);
        }
        exit;
    }

    jsonResponse(['success' => false, 'message' => 'Invalid action.'], 400);
    exit;
}

jsonResponse(['success' => false, 'message' => 'Method not allowed.'], 405);
?>
