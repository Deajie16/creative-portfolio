<?php

function getAllArticles($pdo) {
    $stmt = $pdo->query("
        SELECT article.*, 
               image.file, 
               image.author, 
               image.source, 
               image.real_date,
               member.forename, 
               member.surname
        FROM article
        LEFT JOIN image ON article.image_id = image.id
        LEFT JOIN member ON article.member_id = member.id
        ORDER BY article.id DESC
    ");
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

function getArticle($pdo, $id) {
    $stmt = $pdo->prepare("
        SELECT article.*, 
               image.file, 
               image.author, 
               image.source, 
               image.real_date,
               member.forename, 
               member.surname
        FROM article
        LEFT JOIN image ON article.image_id = image.id
        LEFT JOIN member ON article.member_id = member.id
        WHERE article.id = ?
    ");
    $stmt->execute([$id]);
    return $stmt->fetch(PDO::FETCH_ASSOC);
}

function getArticlesByCategory($pdo, $category_id) {
    $stmt = $pdo->prepare("
        SELECT article.*, 
               image.file, 
               image.author, 
               image.source, 
               image.real_date,
               member.forename, 
               member.surname
        FROM article
        LEFT JOIN image ON article.image_id = image.id
        LEFT JOIN member ON article.member_id = member.id
        WHERE article.category_id = ?
        ORDER BY article.id DESC
    ");
    $stmt->execute([$category_id]);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}