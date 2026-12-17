<?php

require_once 'config/database.php';

$id = filter_input(INPUT_POST, 'id', FILTER_VALIDATE_INT);

if (!$id || $id < 1) {
    header('Location: index.php');
    exit;
}

$stmt = $pdo->prepare("SELECT main_image FROM posts WHERE id = :id");
$stmt->execute(['id' => $id]);
$post = $stmt->fetch();

if ($post) {

    $galleryStmt = $pdo->prepare(
        "SELECT image FROM gallery WHERE post_id = :id"
    );
    $galleryStmt->execute(['id' => $id]);
    $gallery = $galleryStmt->fetchAll();

    if (!empty($post['main_image'])) {
        $path = __DIR__ . '/uploads/posts/' . basename($post['main_image']);

        if (is_file($path)) {
            unlink($path);
        }
    }

    foreach ($gallery as $photo) {
        $path = __DIR__ . '/uploads/gallery/' . basename($photo['image']);

        if (is_file($path)) {
            unlink($path);
        }
    }


    $deleteStmt = $pdo->prepare("DELETE FROM posts WHERE id = :id");
    $deleteStmt->execute(['id' => $id]);
}

header('Location: index.php');
exit;
