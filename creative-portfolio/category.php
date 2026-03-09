<?php
require 'config/database.php';
require 'includes/functions.php';
include 'includes/header.php';

$category_id = $_GET['id'];
$articles = getArticlesByCategory($pdo, $category_id);
?>

<h2>Category</h2>
<h2 class="section-title">🌸 Category Gallery 🌸</h2>

<div class="gallery">

<?php foreach ($articles as $article): ?>
    
    <div class="card">
        <a href="article.php?id=<?php echo $article['id']; ?>">
            
            <?php if (!empty($article['file'])): ?>
                <img src="img/<?php echo $article['file']; ?>" class="gallery-img">
            <?php endif; ?>

            <div class="card-content">
                <h3><?php echo htmlspecialchars($article['title']); ?></h3>
                <p><?php echo htmlspecialchars($article['summary']); ?></p>
            </div>

        </a>
    </div>

<?php endforeach; ?>

</div>