<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Редактирование — GameBlog</title>

    <style>
        body {
            margin: 0;
            padding: 40px 20px;
            background: #100d1c;
            color: #f5f3ff;
            font-family: Arial, sans-serif;
        }

        .container {
            max-width: 800px;
            margin: auto;
            padding: 35px;
            background: #1d1830;
            border-radius: 18px;
        }

        h1, h2 {
            color: #c4b5fd;
        }

        label {
            display: block;
            margin: 20px 0 8px;
        }

        input[type="text"], textarea {
            width: 100%;
            box-sizing: border-box;
            padding: 13px;
            border: 1px solid #51436e;
            border-radius: 8px;
            background: #100d1c;
            color: white;
            font-size: 15px;
        }

        textarea {
            min-height: 220px;
            resize: vertical;
        }

        input[type="file"] {
            margin-top: 10px;
            color: #ddd;
        }

        .current-image {
            max-width: 100%;
            max-height: 250px;
            margin-top: 10px;
            border-radius: 10px;
        }

        .gallery {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }

        .gallery-item {
            padding: 10px;
            background: #29213e;
            border-radius: 10px;
        }

        .gallery-item img {
            width: 100%;
            height: 150px;
            object-fit: cover;
            border-radius: 8px;
        }

        .gallery-item label {
            font-size: 13px;
            color: #fca5a5;
        }

        button {
            margin-top: 25px;
            padding: 13px 22px;
            background: #8b5cf6;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background: #7c3aed;
        }

        .back-link {
            display: inline-block;
            margin-left: 15px;
            color: #c4b5fd;
            text-decoration: none;
        }

        .error {
            padding: 12px;
            margin-bottom: 20px;
            background: #582d3b;
            color: #fecaca;
            border-radius: 8px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Редактирование публикации</h1>

    {if $error}
        <div class="error">{$error|escape}</div>
    {/if}

    <form action="edit.php?id={$post.id}" method="POST" enctype="multipart/form-data">

        <label>Заголовок</label>
        <input
            type="text"
            name="title"
            value="{$post.title|escape}"
            required
        >

        <label>Текст публикации</label>
        <textarea name="content" required>{$post.content|escape}</textarea>

        <h2>Основное изображение</h2>

        {if $post.main_image}
            <img
                class="current-image"
                src="{$post.main_image|escape}"
                alt="Основное изображение"
            >
        {/if}

        <label>Заменить основное изображение</label>
        <input type="file" name="main_image" accept="image/jpeg,image/png,image/webp">

        <h2>Галерея фотографий</h2>

        {if $gallery}
            <div class="gallery">
                {foreach $gallery as $image}
                    <div class="gallery-item">
                        <img
                            src="{$image.image|escape}"
                            alt="Фотография галереи"
                        >

                        <label>
                            <input
                                type="checkbox"
                                name="remove_images[]"
                                value="{$image.id}"
                            >
                            Удалить фотографию
                        </label>
                    </div>
                {/foreach}
            </div>
        {else}
            <p>Дополнительных фотографий пока нет.</p>
        {/if}

        <label>Добавить новые фотографии</label>
        <input
            type="file"
            name="gallery[]"
            accept="image/jpeg,image/png,image/webp"
            multiple
        >

        <br>

        <button type="submit">Сохранить изменения</button>

        <a class="back-link" href="post.php?id={$post.id}">
            Отмена
        </a>

    </form>

</div>

</body>
</html>
