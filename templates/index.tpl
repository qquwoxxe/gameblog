<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GameBlog — игровой мир</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #10101a;
            color: #fff;
            font-family: Arial, sans-serif;
        }

        header {
            padding: 25px 8%;
            background: #191927;
            border-bottom: 1px solid #29293c;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 28px;
            font-weight: bold;
            color: #a78bfa;
        }

        nav a {
            color: #ddd;
            text-decoration: none;
            margin-left: 25px;
        }

        nav a:hover {
            color: #a78bfa;
        }

        .hero {
            padding: 75px 8%;
            background: linear-gradient(120deg, #292044, #151525);
        }

        .hero h1 {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .hero p {
            color: #c4c4d4;
            font-size: 17px;
        }

        .container {
            padding: 45px 8%;
        }

        .container h2 {
            margin-bottom: 25px;
            font-size: 28px;
        }

        .posts {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 25px;
            align-items: stretch;
        }

        .post {
            background: #1b1b2b;
            border: 1px solid #303047;
            border-radius: 14px;
            overflow: hidden;
            padding: 25px;
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .post img {
            width: calc(100% + 50px);
            height: 190px;
            margin: -25px -25px 22px;
            object-fit: cover;
        }

        .post h3 {
            color: #c4b5fd;
            margin-bottom: 15px;
            font-size: 20px;
        }

        .post p {
            color: #b5b5c7;
            line-height: 1.6;
            flex-grow: 1;
        }

        .date {
            color: #8888a0;
            font-size: 13px;
            margin-top: 18px;
        }

        .read-more {
            display: inline-block;
            margin-top: 18px;
            color: #c4b5fd;
            text-decoration: none;
            font-weight: bold;
        }

        .read-more:hover {
            color: #fff;
        }

        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 12px;
            margin-top: 40px;
            flex-wrap: wrap;
        }

        .pagination a {
            padding: 11px 17px;
            border-radius: 8px;
            background: #2d2545;
            color: #fff;
            text-decoration: none;
            transition: 0.2s;
        }

        .pagination a:hover,
        .pagination a.active {
            background: #8b5cf6;
        }

        .empty {
            color: #aaa;
            padding: 25px;
            background: #1b1b2b;
            border-radius: 12px;
        }

        footer {
            padding: 30px;
            text-align: center;
            color: #888;
            border-top: 1px solid #29293c;
        }

        @media (max-width: 900px) {
            .posts {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 600px) {
            .posts {
                grid-template-columns: 1fr;
            }

            header {
                flex-direction: column;
                gap: 20px;
            }

            nav a {
                margin: 0 8px;
            }

            .hero h1 {
                font-size: 30px;
            }
        }

        .search-form {
            display: flex;
            gap: 10px;
            margin: 25px 0;
            flex-wrap: wrap;
        }

        .search-form input {
            flex: 1;
            min-width: 180px;
            padding: 12px 15px;
            border: 1px solid #62518b;
            border-radius: 8px;
            background: #241d33;
            color: white;
            font-size: 15px;
        }

        .search-form button {
            padding: 12px 22px;
            border: none;
            border-radius: 8px;
            background: #7655c7;
            color: white;
            cursor: pointer;
        }

        .search-form button:hover {
            background: #8969dc;
        }

        .clear-search {
            display: inline-flex;
            align-items: center;
            padding: 0 15px;
            color: #c4b5fd;
            text-decoration: none;
        }

        .search-info {
            color: #c4b5fd;
            margin-bottom: 20px;
        }

        .post-title-link {
            color: inherit;
            text-decoration: none;
            transition: 0.2s;
        }

        .post-title-link:hover {
            color: #c4b5fd;
            text-decoration: underline;
        }
    </style>
</head>

<body>

<header>
    <div class="logo">🎮 GameBlog</div>

    <nav>
        <a href="index.php">Главная</a>
        <a href="add.php">Добавить запись</a>
    </nav>
</header>

<section class="hero">
    <h1>Добро пожаловать в GameBlog!</h1>
    <p>Новости, обзоры и интересные материалы из мира видеоигр.</p>
</section>

<section class="container">

<form action="index.php" method="GET" class="search-form">
    <input
        type="text"
        name="q"
        placeholder="Найти игру или публикацию..."
        value="{$query|escape}"
    >
    <button type="submit">Найти</button>

    {if $query !== ''}
        <a href="index.php" class="clear-search">Сбросить</a>
    {/if}
</form>

{if $query !== ''}
    <p class="search-info">
        Результаты поиска по запросу:
        <strong>«{$query|escape}»</strong>
        — найдено: {$totalPosts}
    </p>
{/if}

    <h2>Последние публикации</h2>

    {if $posts}

        <div class="posts">

            {foreach $posts as $post}

                <article class="post">

                    {if $post.main_image}
                        <img
                            src="{$post.main_image|escape}"
                            alt="{$post.title|escape}"
                        >
                    {/if}

                    <h3>
                        <a href="post.php?id={$post.id}" class="post-title-link">
                            {$post.title|escape}
                        </a>
                    </h3>

                    <p>{$post.content|truncate:180|escape}</p>

                    <div class="date">
                        {$post.created_at|escape}
                    </div>

                    <a class="read-more"
                       href="post.php?id={$post.id}">
                        Читать далее →
                    </a>

                </article>

            {/foreach}

        </div>


        {if $totalPages > 1}
            <div class="pagination">

                {if $currentPage > 1}
                    <a href="index.php?page={$currentPage - 1}&q={$query|escape:'url'}">
                        ← Назад
                    </a>
                {/if}

                {for $i = 1 to $totalPages}
                    <a
                        href="index.php?page={$i}&q={$query|escape:'url'}"
                        class="{if $i == $currentPage}active{/if}"
                    >
                        {$i}
                    </a>
                {/for}

                {if $currentPage < $totalPages}
                    <a href="index.php?page={$currentPage + 1}&q={$query|escape:'url'}">
                        Вперёд →
                    </a>
                {/if}

            </div>
        {/if}
    {else}

        <div class="empty">
            По вашему запросу ничего не найдено.
        </div>

    {/if}

</section>

<footer>
    © 2026 GameBlog. Все права защищены.
</footer>

</body>
</html>
