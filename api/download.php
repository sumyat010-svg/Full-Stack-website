<?php
/**
 * File Download Handler
 * Serves files from the asset/recources/ directory.
 * DB stores paths like "resources/xxx.pdf" → maps to "asset/recources/xxx.pdf"
 */

$filePath = $_GET['file'] ?? '';

if ($filePath === '') {
    http_response_code(400);
    echo 'No file specified.';
    exit;
}

// Decode URL-encoded path
$filePath = urldecode($filePath);

// Normalize: trim leading/trailing slashes and backslashes
$filePath = trim($filePath, '/\\');

// Map DB path "resources/..." to actual disk path "asset/recources/..."
// The DB uses "resources" but the folder is named "recources" (typo in original project)
if (strpos($filePath, 'resources/') === 0) {
    $relativePath = 'asset/recources/' . substr($filePath, 10); // strip "resources/"
} elseif (strpos($filePath, 'recources/') === 0) {
    $relativePath = 'asset/recources/' . substr($filePath, 10);
} else {
    // Try both directories
    $relativePath = 'asset/recources/' . $filePath;
}

// Build absolute path relative to the project root (one level up from api/)
$basePath = dirname(__DIR__);
$absolutePath = $basePath . '/' . $relativePath;

// Normalize the path (resolve .. and .)
$absolutePath = realpath($absolutePath);

// Security: ensure the resolved path is within the project directory
if ($absolutePath === false || strpos($absolutePath, realpath($basePath)) !== 0) {
    http_response_code(403);
    echo 'Access denied.';
    exit;
}

// Check if file exists
if (!file_exists($absolutePath) || !is_file($absolutePath)) {
    http_response_code(404);
    echo 'File not found.';
    exit;
}

// Determine content type from extension
$ext = strtolower(pathinfo($absolutePath, PATHINFO_EXTENSION));
$mimeTypes = [
    'pdf'  => 'application/pdf',
    'png'  => 'image/png',
    'jpg'  => 'image/jpeg',
    'jpeg' => 'image/jpeg',
    'gif'  => 'image/gif',
    'mp4'  => 'video/mp4',
    'webm' => 'video/webm',
    'webp' => 'image/webp',
    'svg'  => 'image/svg+xml',
    'txt'  => 'text/plain',
    'html' => 'text/html',
    'css'  => 'text/css',
    'js'   => 'application/javascript',
];

$contentType = $mimeTypes[$ext] ?? 'application/octet-stream';
$fileSize = filesize($absolutePath);

// Set headers
header('Content-Type: ' . $contentType);
header('Content-Length: ' . $fileSize);
header('Content-Disposition: inline; filename="' . basename($absolutePath) . '"');
header('Cache-Control: public, max-age=3600');
header('Accept-Ranges: bytes');

// Clear output buffer
if (ob_get_level()) {
    ob_end_clean();
}

// Serve the file
readfile($absolutePath);
exit;
?>
