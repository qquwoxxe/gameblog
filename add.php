<?php

require_once 'vendor/autoload.php';
require_once 'config/database.php';
require_once 'config/upload.php';

$smarty = new Smarty\Smarty();

$smarty->setTemplateDir(__DIR__ . '/templates');
$smarty->setCompileDir(__DIR__ . '/templates_c');
$smarty->setCacheDir(__DIR__ . '/cache');

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $title = trim($_POST['title'] ?? '');
    $content = trim($_POST['content'] ?? '');

    try {
        if ($title === '' || $content === '') {
            throw new RuntimeException('Заполните все поля!');
        }

        $mainImage = null;

        if (
            isset($_FILES['main_image']) &&
            $_FILES['main_image']['error'] !== UPLOAD_ERR_NO_FILE
        ) {
            $mainImage = uploadImage($_FILES['main_image'], 'posts');
        }

        $stmt = $pdo->prepare(
            "INSERT INTO posts (title, content, main_image)
             VALUES (:title, :content, :main_image)"
        );

        $stmt->execute([
            'title' => $title,
            'content' => $content,
            'main_image' => $mainImage
        ]);

        $postId = $pdo->lastInsertId();

        if (isset($_FILES['gallery'])) {

            foreach ($_FILES['gallery']['tmp_name'] as $key => $tmpName) {

                if ($_FILES['gallery']['error'][$key] === UPLOAD_ERR_NO_FILE) {
                    continue;
                }

                $file = [
                    'name' => $_FILES['gallery']['name'][$key],
                    'type' => $_FILES['gallery']['type'][$key],
                    'tmp_name' => $tmpName,
                    'error' => $_FILES['gallery']['error'][$key],
                    'size' => $_FILES['gallery']['size'][$key]
                ];

                $galleryImage = uploadImage($file, 'gallery');

                $galleryStmt = $pdo->prepare(
                    "INSERT INTO gallery (post_id, image)
                     VALUES (:post_id, :image)"
                );

                $galleryStmt->execute([
                    'post_id' => $postId,
                    'image' => $galleryImage
                ]);
            }
        }

        header('Location: index.php');
        exit;

    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}

$smarty->assign('error', $error);
$smarty->display('add_post.tpl');
