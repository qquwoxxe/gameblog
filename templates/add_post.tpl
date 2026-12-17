<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Новая публикация — GameBlog</title>

    <style>
        body {
            margin: 0;
            padding: 40px 20px;
            background: #100d1c;
            color: #f5f3ff;
            font-family: Arial, sans-serif;
        }

        .container {
            max-width: 700px;
            margin: auto;
            padding: 35px;
            background: #1d1830;
            border-radius: 18px;
        }

        h1 {
            color: #c4b5fd;
        }

        label {
            display: block;
            margin: 22px 0 8px;
            color: #ddd6fe;
        }

        input, textarea {
            box-sizing: border-box;
            width: 100%;
            padding: 13px;
            border: 1px solid #494064;
            border-radius: 8px;
            background: #100d1c;
            color: white;
        }

        textarea {
            min-height: 200px;
            resize: vertical;
        }

        button {
            margin-top: 25px;
            padding: 14px 25px;
            border: none;
            border-radius: 8px;
            background: #8b5cf6;
            color: white;
            cursor: pointer;
            font-size: 16px;
        }

        .error {
            padding: 12px;
            background: #7f1d1d;
            border-radius: 8px;
            color: white;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            color: #c4b5fd;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Создать публикацию</h1>

    {if $error}
        <p class="error">{$error|escape}</p>
    {/if}

    <form action="add.php" method="POST" enctype="multipart/form-data">

        <label>Заголовок публикации</label>
        <input type="text" name="title" required>

        <label>Текст публикации</label>
        <textarea name="content" required></textarea>

        <label>Главное изображение</label>
        <input type="file" name="main_image" accept="image/jpeg,image/png,image/webp">

        <label>Дополнительные фотографии галереи</label>
        <input type="file" name="gallery[]" accept="image/jpeg,image/png,image/webp" multiple>

        <button type="submit">Опубликовать</button>

    </form>

    <a href="index.php">← Вернуться на главную</a>

</div>

</body>
</html>
