<?php
header('Content-Type: application/json');
require_once __DIR__ . '/config.php';

function getRequestData() {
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

function jsonResponse($payload, $statusCode = 200) {
    http_response_code($statusCode);
    echo json_encode($payload, JSON_UNESCAPED_UNICODE);
    exit;
}

function getRecipeList($conn) {
    $sql = "SELECT r.recipe_id,
                   r.recipe_title,
                   r.ingredients,
                   r.instructions,
                   r.image,
                   c.cuisine_name,
                   d.diet_name,
                   diff.difficulty_name,
                   cat.category_name,
                   COALESCE(like_counts.like_count, 0) AS like_count,
                   COALESCE(view_counts.view_count, 0) AS view_count,
                   COALESCE(comment_counts.comment_count, 0) AS comment_count
            FROM recipes r
            LEFT JOIN cuisine_types c ON r.cuisine_id = c.cuisine_id
            LEFT JOIN dietary_preferences d ON r.diet_id = d.diet_id
            LEFT JOIN cooking_difficulty diff ON r.difficulty_id = diff.difficulty_id
            LEFT JOIN categories cat ON r.category_id = cat.category_id
            LEFT JOIN community_cookbook cc ON r.recipe_id = cc.recipe_id
            LEFT JOIN (
                SELECT recipe_id, COUNT(*) AS like_count
                FROM recipe_likes
                GROUP BY recipe_id
            ) AS like_counts ON r.recipe_id = like_counts.recipe_id
            LEFT JOIN (
                SELECT recipe_id, COUNT(*) AS view_count
                FROM recipe_views
                GROUP BY recipe_id
            ) AS view_counts ON r.recipe_id = view_counts.recipe_id
            LEFT JOIN (
                SELECT recipe_id, COUNT(*) AS comment_count
                FROM comments
                GROUP BY recipe_id
            ) AS comment_counts ON r.recipe_id = comment_counts.recipe_id
            WHERE cc.post_id IS NULL
            ORDER BY r.created_at DESC";

    $result = $conn->query($sql);
    if ($result === false) {
        jsonResponse(['success' => false, 'message' => 'Database query failed.', 'error' => $conn->error], 500);
    }

    $recipes = [];
    while ($row = $result->fetch_assoc()) {
        $recipes[] = $row;
    }
    jsonResponse(['success' => true, 'recipes' => $recipes]);
}

function getRecipeDetail($conn, $recipeId) {
    $stmt = $conn->prepare("SELECT r.recipe_id,
                                   r.recipe_title,
                                   r.ingredients,
                                   r.instructions,
                                   r.image,
                                   c.cuisine_name,
                                   d.diet_name,
                                   diff.difficulty_name,
                                   cat.category_name,
                                   COALESCE(like_counts.like_count, 0) AS like_count,
                                   COALESCE(view_counts.view_count, 0) AS view_count,
                                   COALESCE(comment_counts.comment_count, 0) AS comment_count
                            FROM recipes r
                            LEFT JOIN cuisine_types c ON r.cuisine_id = c.cuisine_id
                            LEFT JOIN dietary_preferences d ON r.diet_id = d.diet_id
                            LEFT JOIN cooking_difficulty diff ON r.difficulty_id = diff.difficulty_id
                            LEFT JOIN categories cat ON r.category_id = cat.category_id
                            LEFT JOIN (
                                SELECT recipe_id, COUNT(*) AS like_count
                                FROM recipe_likes
                                GROUP BY recipe_id
                            ) AS like_counts ON r.recipe_id = like_counts.recipe_id
                            LEFT JOIN (
                                SELECT recipe_id, COUNT(*) AS view_count
                                FROM recipe_views
                                GROUP BY recipe_id
                            ) AS view_counts ON r.recipe_id = view_counts.recipe_id
                            LEFT JOIN (
                                SELECT recipe_id, COUNT(*) AS comment_count
                                FROM comments
                                GROUP BY recipe_id
                            ) AS comment_counts ON r.recipe_id = comment_counts.recipe_id
                            WHERE r.recipe_id = ?");
    $stmt->bind_param('i', $recipeId);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result === false || $result->num_rows === 0) {
        jsonResponse(['success' => false, 'message' => 'Recipe not found.'], 404);
    }

    $recipe = $result->fetch_assoc();
    $stmt->close();

    $commentStmt = $conn->prepare('SELECT comment_id, user_id, comment, comment_date FROM comments WHERE recipe_id = ? ORDER BY comment_date DESC');
    $commentStmt->bind_param('i', $recipeId);
    $commentStmt->execute();
    $commentResult = $commentStmt->get_result();
    $comments = [];
    while ($commentRow = $commentResult->fetch_assoc()) {
        $comments[] = $commentRow;
    }
    $commentStmt->close();

    jsonResponse(['success' => true, 'recipe' => $recipe, 'comments' => $comments]);
}

function addRecipeLike($conn, $recipeId, $userId = null) {
    if ($userId === null) {
        $stmt = $conn->prepare('INSERT INTO recipe_likes (recipe_id) VALUES (?)');
        $stmt->bind_param('i', $recipeId);
    } else {
        $stmt = $conn->prepare('INSERT INTO recipe_likes (recipe_id, user_id) VALUES (?, ?)');
        $stmt->bind_param('ii', $recipeId, $userId);
    }
    if (!$stmt->execute()) {
        jsonResponse(['success' => false, 'message' => 'Unable to save like.', 'error' => $stmt->error], 500);
    }
    $stmt->close();

    $result = $conn->query('SELECT COUNT(*) AS like_count FROM recipe_likes WHERE recipe_id = ' . intval($recipeId));
    $row = $result->fetch_assoc();
    jsonResponse(['success' => true, 'like_count' => intval($row['like_count'])]);
}

function addRecipeView($conn, $recipeId, $userId = null) {
    if ($userId === null) {
        $stmt = $conn->prepare('INSERT INTO recipe_views (recipe_id) VALUES (?)');
        $stmt->bind_param('i', $recipeId);
    } else {
        $stmt = $conn->prepare('INSERT INTO recipe_views (recipe_id, user_id) VALUES (?, ?)');
        $stmt->bind_param('ii', $recipeId, $userId);
    }
    if (!$stmt->execute()) {
        jsonResponse(['success' => false, 'message' => 'Unable to save view.', 'error' => $stmt->error], 500);
    }
    $stmt->close();

    $result = $conn->query('SELECT COUNT(*) AS view_count FROM recipe_views WHERE recipe_id = ' . intval($recipeId));
    $row = $result->fetch_assoc();
    jsonResponse(['success' => true, 'view_count' => intval($row['view_count'])]);
}

function addRecipeComment($conn, $recipeId, $commentText, $userId = null) {
    if ($commentText === '') {
        jsonResponse(['success' => false, 'message' => 'Comment text is required.'], 400);
    }

    if ($userId === null) {
        $stmt = $conn->prepare('INSERT INTO comments (recipe_id, comment) VALUES (?, ?)');
        $stmt->bind_param('is', $recipeId, $commentText);
    } else {
        $stmt = $conn->prepare('INSERT INTO comments (recipe_id, user_id, comment) VALUES (?, ?, ?)');
        $stmt->bind_param('iis', $recipeId, $userId, $commentText);
    }
    if (!$stmt->execute()) {
        jsonResponse(['success' => false, 'message' => 'Unable to save comment.', 'error' => $stmt->error], 500);
    }
    $stmt->close();

    $comments = [];
    $commentStmt = $conn->prepare('SELECT comment_id, user_id, comment, comment_date FROM comments WHERE recipe_id = ? ORDER BY comment_date DESC');
    $commentStmt->bind_param('i', $recipeId);
    $commentStmt->execute();
    $commentResult = $commentStmt->get_result();
    while ($commentRow = $commentResult->fetch_assoc()) {
        $comments[] = $commentRow;
    }
    $commentStmt->close();

    $result = $conn->query('SELECT COUNT(*) AS comment_count FROM comments WHERE recipe_id = ' . intval($recipeId));
    $row = $result->fetch_assoc();

    jsonResponse(['success' => true, 'comment_count' => intval($row['comment_count']), 'comments' => $comments]);
}

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    if (isset($_GET['id'])) {
        getRecipeDetail($conn, intval($_GET['id']));
    }
    getRecipeList($conn);
}

if ($method === 'POST') {
    $data = getRequestData();
    $action = $data['action'] ?? '';
    $recipeId = isset($data['recipe_id']) ? intval($data['recipe_id']) : 0;
    $userId = isset($data['user_id']) && $data['user_id'] !== null ? intval($data['user_id']) : null;

    if ($recipeId <= 0) {
        jsonResponse(['success' => false, 'message' => 'Invalid recipe ID.'], 400);
    }

    if ($action === 'like') {
        addRecipeLike($conn, $recipeId, $userId);
    }

    if ($action === 'view') {
        addRecipeView($conn, $recipeId, $userId);
    }

    if ($action === 'comment') {
        $commentText = trim($data['comment'] ?? '');
        addRecipeComment($conn, $recipeId, $commentText, $userId);
    }

    jsonResponse(['success' => false, 'message' => 'Invalid recipe action.'], 400);
}

jsonResponse(['success' => false, 'message' => 'Invalid request method.'], 405);
