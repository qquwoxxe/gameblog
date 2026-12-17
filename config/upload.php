<?php

function uploadImage(array $file, string $folder): ?string
{
    if (
        !isset($file['error']) ||
        $file['error'] !== UPLOAD_ERR_OK
    ) {
        return null;
    }

    if ($file['size'] > 5 * 1024 * 1024) {
        throw new RuntimeException('Размер изображения не должен превышать 5 МБ.');
    }

    $imageInfo = getimagesize($file['tmp_name']);

    if ($imageInfo === false) {
        throw new RuntimeException('Загруженный файл не является изображением.');
    }

    $mime = $imageInfo['mime'];

    $types = [
        'image/jpeg' => 'jpg',
        'image/png'  => 'png',
        'image/webp' => 'webp'
    ];

    if (!isset($types[$mime])) {
        throw new RuntimeException('Разрешены только JPG, PNG и WebP.');
    }

    switch ($mime) {
        case 'image/jpeg':
            $image = imagecreatefromjpeg($file['tmp_name']);
            break;
        case 'image/png':
            $image = imagecreatefrompng($file['tmp_name']);
            break;
        case 'image/webp':
            $image = imagecreatefromwebp($file['tmp_name']);
            break;
    }

    if (!$image) {
        throw new RuntimeException('Не удалось обработать изображение.');
    }

    
    
    $text = 'GAMEBLOG';
    $font = 5;
    $scale = 3;

    $smallWidth = imagefontwidth($font) * strlen($text) + 6;
    $smallHeight = imagefontheight($font) + 6;

    $stamp = imagecreatetruecolor($smallWidth, $smallHeight);
    imagealphablending($stamp, false);
    imagesavealpha($stamp, true);

    $transparent = imagecolorallocatealpha($stamp, 0, 0, 0, 127);
    imagefill($stamp, 0, 0, $transparent);

    $white = imagecolorallocatealpha($stamp, 255, 255, 255, 0);
    $shadow = imagecolorallocatealpha($stamp, 0, 0, 0, 65);

    imagestring($stamp, $font, 3, 3, $text, $shadow);
    imagestring($stamp, $font, 1, 1, $text, $white);

    $stampWidth = $smallWidth * $scale;
    $stampHeight = $smallHeight * $scale;

    $largeStamp = imagecreatetruecolor($stampWidth, $stampHeight);
    imagealphablending($largeStamp, false);
    imagesavealpha($largeStamp, true);

    $transparentLarge = imagecolorallocatealpha($largeStamp, 0, 0, 0, 127);
    imagefill($largeStamp, 0, 0, $transparentLarge);

    imagecopyresampled(
        $largeStamp,
        $stamp,
        0, 0, 0, 0,
        $stampWidth, $stampHeight,
        $smallWidth, $smallHeight
    );

    $x = max(5, imagesx($image) - $stampWidth - 25);
    $y = max(5, imagesy($image) - $stampHeight - 25);

    imagealphablending($image, true);
    imagecopy($image, $largeStamp, $x, $y, 0, 0, $stampWidth, $stampHeight);

    imagedestroy($stamp);
    imagedestroy($largeStamp);


    $filename = bin2hex(random_bytes(16)) . '.' . $types[$mime];
    $path = __DIR__ . '/../uploads/' . $folder . '/' . $filename;

    switch ($mime) {
        case 'image/jpeg':
            imagejpeg($image, $path, 90);
            break;
        case 'image/png':
            imagepng($image, $path);
            break;
        case 'image/webp':
            imagewebp($image, $path, 90);
            break;
    }

    imagedestroy($image);

    return 'uploads/' . $folder . '/' . $filename;
}
