<?php
require 'config/database.php';
require 'includes/functions.php';
include 'includes/header.php';

$articles = getAllArticles($pdo);
?>

<h2 class="section-title">✨ My Creative Gallery ✨</h2>

<div class="gallery">

<?php foreach ($articles as $article): ?>
    
    <div class="card">
        <a href="article.php?id=<?php echo $article['id']; ?>">
            
            <?php if (!empty($article['file'])): ?>
                <img src="img/<?php echo $article['file']; ?>" class="gallery-img">
            <?php endif; ?>

            <div class="card-content">
                <h3><?php echo htmlspecialchars($article['title']); ?></h3>

<div class="meta-badge">
    🌸 <?php echo date("F d, Y", strtotime($article['created'])); ?>
    <span class="author">
        ✨ <?php echo $article['forename'] . " " . $article['surname']; ?>
    </span>
</div>

<p><?php echo htmlspecialchars($article['summary']); ?></p>
            </div>

        </a>
    </div>

<?php endforeach; ?>

</div>

<?php include 'includes/footer.php'; ?>