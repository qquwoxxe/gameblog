<?php

require_once 'vendor/autoload.php';
require_once 'config/database.php';

$smarty = new Smarty\Smarty();

$smarty->setTemplateDir(__DIR__ . '/templates');
$smarty->setCompileDir(__DIR__ . '/templates_c');
$smarty->setCacheDir(__DIR__ . '/cache');

$query = trim($_GET['q'] ?? '');

$perPage = 6;

$page = filter_input(INPUT_GET, 'page', FILTER_VALIDATE_INT);

if (!$page || $page < 1) {
    $page = 1;
}

if ($query !== '') {

    $search = '%' . $query . '%';

    $countStmt = $pdo->prepare(
        "SELECT COUNT(*) FROM posts
         WHERE title LIKE :title OR content LIKE :content"
    );

    $countStmt->execute([
        'title' => $search,
        'content' => $search
    ]);

    $totalPosts = (int) $countStmt->fetchColumn();

} else {

    $totalStmt = $pdo->query("SELECT COUNT(*) FROM posts");
    $totalPosts = (int) $totalStmt->fetchColumn();
}

$totalPages = max(1, (int) ceil($totalPosts / $perPage));
$page = min($page, $totalPages);

$offset = ($page - 1) * $perPage;

if ($query !== '') {

    $stmt = $pdo->prepare(
        "SELECT * FROM posts
         WHERE title LIKE :title OR content LIKE :content
         ORDER BY created_at DESC
         LIMIT :limit OFFSET :offset"
    );

    $stmt->bindValue(':title', $search, PDO::PARAM_STR);
    $stmt->bindValue(':content', $search, PDO::PARAM_STR);

} else {

    $stmt = $pdo->prepare(
        "SELECT * FROM posts
         ORDER BY created_at DESC
         LIMIT :limit OFFSET :offset"
    );
}

$stmt->bindValue(':limit', $perPage, PDO::PARAM_INT);
$stmt->bindValue(':offset', $offset, PDO::PARAM_INT);
$stmt->execute();

$posts = $stmt->fetchAll();

$smarty->assign('posts', $posts);
$smarty->assign('currentPage', $page);
$smarty->assign('totalPages', $totalPages);
$smarty->assign('query', $query);
$smarty->assign('totalPosts', $totalPosts);

$smarty->display('index.tpl');
