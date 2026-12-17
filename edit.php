<?php

require_once 'vendor/autoload.php';
require_once 'config/database.php';
require_once 'config/upload.php';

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

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $title = trim($_POST['title'] ?? '');
    $content = trim($_POST['content'] ?? '');

    try {
        if ($title === '' || $content === '') {
            throw new RuntimeException('Заполните все поля!');
        }

        $mainImage = $post['main_image'];

        if (
            isset($_FILES['main_image']) &&
            $_FILES['main_image']['error'] !== UPLOAD_ERR_NO_FILE
        ) {
            $newImage = uploadImage($_FILES['main_image'], 'posts');

            if ($newImage) {
                if (!empty($post['main_image'])) {
                    $oldPath = __DIR__ . '/uploads/posts/' . basename($post['main_image']);

                    if (is_file($oldPath)) {
                        unlink($oldPath);
                    }
                }

                $mainImage = $newImage;
            }
        }

        $updateStmt = $pdo->prepare(
            "UPDATE posts
             SET title = :title,
                 content = :content,
                 main_image = :main_image
             WHERE id = :id"
        );

        $updateStmt->execute([
            'title' => $title,
            'content' => $content,
            'main_image' => $mainImage,
            'id' => $id
        ]);

        $removeImages = $_POST['remove_images'] ?? [];

        foreach ($removeImages as $imageId) {

            $imageStmt = $pdo->prepare(
                "SELECT image FROM gallery
                 WHERE id = :image_id AND post_id = :post_id"
            );

            $imageStmt->execute([
                'image_id' => (int) $imageId,
                'post_id' => $id
            ]);

            $image = $imageStmt->fetch();

            if ($image) {
                $path = __DIR__ . '/uploads/gallery/' . basename($image['image']);

                if (is_file($path)) {
                    unlink($path);
                }

                $deleteStmt = $pdo->prepare(
                    "DELETE FROM gallery
                     WHERE id = :image_id AND post_id = :post_id"
                );

                $deleteStmt->execute([
                    'image_id' => (int) $imageId,
                    'post_id' => $id
                ]);
            }
        }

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

                if ($galleryImage) {
                    $galleryStmt = $pdo->prepare(
                        "INSERT INTO gallery (post_id, image)
                         VALUES (:post_id, :image)"
                    );

                    $galleryStmt->execute([
                        'post_id' => $id,
                        'image' => $galleryImage
                    ]);
                }
            }
        }

        header('Location: post.php?id=' . $id);
        exit;

    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}

$galleryStmt = $pdo->prepare(
    "SELECT * FROM gallery WHERE post_id = :post_id"
);

$galleryStmt->execute(['post_id' => $id]);
$gallery = $galleryStmt->fetchAll();

$smarty->assign('post', $post);
$smarty->assign('gallery', $gallery);
$smarty->assign('error', $error);

$smarty->display('edit_post.tpl');
