<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{$post.title|escape} — GameBlog</title>

    <style>
        body {
            margin: 0;
            padding: 40px 20px;
            background: #100d1c;
            color: #f5f3ff;
            font-family: Arial, sans-serif;
        }

        .container {
            max-width: 900px;
            margin: auto;
            padding: 35px;
            background: #1d1830;
            border-radius: 18px;
        }

        h1 {
            color: #c4b5fd;
        }

        .date {
            color: #a78bfa;
            margin-bottom: 25px;
        }

        .main-image {
            width: 100%;
            max-height: 500px;
            object-fit: contain;
            border-radius: 12px;
            margin-bottom: 25px;
        }

        .content {
            font-size: 17px;
            line-height: 1.8;
            white-space: pre-wrap;
        }

        .gallery {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
            margin-top: 25px;
        }

        .gallery img {
            width: 100%;
            aspect-ratio: 16 / 9;
            height: auto;
            object-fit: contain;
            background: #100d1c;
            border-radius: 14px;
            border: 1px solid #39304f;
            padding: 5px;
        }

        @media (max-width: 600px) {
            .gallery {
                grid-template-columns: 1fr;
            }
        }

        a {
            display: inline-block;
            margin-top: 30px;
            color: #c4b5fd;
            text-decoration: none;
        }

        
        .post-actions {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 12px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #39304f;
        }

        .post-actions form {
            margin: 0;
            padding: 0;
            display: flex;
            align-items: center;
        }

        .post-actions a {
            margin: 0;
            line-height: normal;
            box-sizing: border-box;
        }

        .post-actions button {
            margin: 0;
            line-height: normal;
            box-sizing: border-box;
        }

        .edit-button {
            display: inline-block;
            background: #30264a;
            color: #c4b5fd;
            border: 1px solid #62518b;
            padding: 10px 16px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
        }

        .edit-button:hover {
            background: #433363;
        }

        .delete-button {
            background: #3b2639;
            color: #fca5a5;
            border: 1px solid #75404b;
            padding: 10px 16px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
        }

        .delete-button:hover {
            background: #582d3b;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>{$post.title|escape}</h1>

    <div class="date">
        {$post.created_at|escape}
    </div>

    {if $post.main_image}
        <img
            class="main-image"
            src="{$post.main_image|escape}"
            alt="{$post.title|escape}"
        >
    {/if}

    <div class="content">
        {$post.content|escape}
    </div>

    {if $gallery}
        <h2>Галерея фотографий</h2>

        <div class="gallery">
            {foreach $gallery as $image}
                <img
                    src="{$image.image|escape}"
                    alt="Фотография публикации"
                >
            {/foreach}
        </div>
    {/if}

    <div class="post-actions">

        <a href="edit.php?id={$post.id}" class="edit-button">
            Редактировать
        </a>

        <form action="delete.php" method="POST"
            onsubmit="return confirm('Вы действительно хотите удалить эту публикацию?');">

            <input type="hidden" name="id" value="{$post.id}">

            <button type="submit" class="delete-button">
                Удалить публикацию
            </button>

        </form>

    </div>

    <div style="
        display:flex;
        justify-content:space-between;
        align-items:center;
        gap:20px;
        flex-wrap:wrap;
        margin-top:35px;
    ">

        <div>
            {if $prevPost}
                <a href="post.php?id={$prevPost.id}"
                style="
                    display:block;
                    color:#c4b5fd;
                    text-decoration:none;
                    margin-bottom:10px;
                ">
                    ← Предыдущая публикация
                </a>
                <span style="color:#8888a0;">
                    {$prevPost.title|escape}
                </span>
            {/if}
        </div>

        <a href="index.php"
        style="
            color:white;
            background:#8b5cf6;
            padding:12px 20px;
            border-radius:8px;
            text-decoration:none;
        ">
            На главную
        </a>

        <div style="text-align:right;">
            {if $nextPost}
                <a href="post.php?id={$nextPost.id}"
                style="
                    display:block;
                    color:#c4b5fd;
                    text-decoration:none;
                    margin-bottom:10px;
                ">
                    Следующая публикация →
                </a>
                <span style="color:#8888a0;">
                    {$nextPost.title|escape}
                </span>
            {/if}
        </div>

    </div>

</div>

</body>
</html>
