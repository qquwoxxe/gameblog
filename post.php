<?php

require_once 'vendor/autoload.php';
require_once 'config/database.php';

$smarty = new Smarty\Smarty();

$smarty->setTemplateDir(__DIR__ . '/templates');
$smarty->setCompileDir(__DIR__ . '/templates_c');
$smarty->setCacheDir(__DIR__ . '/cache');

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if (!$id || $id < 1) {
    http_response_code(404);
    exit('Публикация не найдена');
}

$stmt = $pdo->prepare("SELECT * FROM posts WHERE id = :id");
$stmt->execute(['id' => $id]);

$post = $stmt->fetch();

if (!$post) {
    http_response_code(404);
    exit('Публикация не найдена');
}

$galleryStmt = $pdo->prepare(
    "SELECT * FROM gallery WHERE post_id = :post_id"
);

$galleryStmt->execute(['post_id' => $id]);

$gallery = $galleryStmt->fetchAll();

$prevStmt = $pdo->prepare(
    "SELECT id, title FROM posts WHERE id < :id ORDER BY id DESC LIMIT 1"
);
$prevStmt->execute(['id' => $id]);
$prevPost = $prevStmt->fetch();

$nextStmt = $pdo->prepare(
    "SELECT id, title FROM posts WHERE id > :id ORDER BY id ASC LIMIT 1"
);
$nextStmt->execute(['id' => $id]);
$nextPost = $nextStmt->fetch();

$smarty->assign('prevPost', $prevPost);
$smarty->assign('nextPost', $nextPost);

$smarty->assign('post', $post);
$smarty->assign('gallery', $gallery);

$smarty->display('post.tpl');

