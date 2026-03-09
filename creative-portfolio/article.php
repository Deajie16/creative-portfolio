<?php
require 'config/database.php';
require 'includes/functions.php';
include 'includes/header.php';

$id = $_GET['id'] ?? 0;
$article = getArticle($pdo, $id);

if (!$article) {
    echo "<p>Article not found.</p>";
    include 'includes/footer.php';
    exit;
}
?>

<h2><?php echo htmlspecialchars($article['title']); ?></h2>
<div class="meta-badge big">
    🌸 Published: <?php echo date("F d, Y", strtotime($article['created'])); ?>
    <br>
    💖 Last Updated: <?php echo date("F d, Y", strtotime($article['updated'])); ?>
    <br>
    ✨ Author: <?php echo $article['forename'] . " " . $article['surname']; ?>
</div>
<?php if (!empty($article['file'])): ?>
    <img src="img/<?php echo $article['file']; ?>" width="400">
    <p class="credit">
📷 Photo by 
<a href="<?php echo $article['source']; ?>" target="_blank">
<?php echo $article['author']; ?>
</a>
<br>
🗓 Taken on <?php echo date("F d, Y", strtotime($article['real_date'])); ?>
</p>
<?php endif; ?>

<p><?php echo htmlspecialchars($article['content']); ?></p>

<?php include 'includes/footer.php'; ?>