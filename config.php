<?php
// config.php

// Configuration de la base de données
$host = 'localhost';       // Hôte de la base de données
$dbname = 'BoutiqueEnLigne';  // Nom de la base de données
$user = 'root'; // Nom d'utilisateur
$pass = '';    // Mot de passe
$charset = 'utf8mb4';      // Jeu de caractères

// DSN (Data Source Name)
$dsn = "mysql:host=$host;dbname=$dbname;charset=$charset";

// Options PDO
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, // Affiche les erreurs
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC, // Mode de récupération par défaut
    PDO::ATTR_EMULATE_PREPARES => false, // Utilise les vraies requêtes préparées
];

try {
    // Création de la connexion PDO
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
    // Gestion des erreurs
    echo "Erreur de connexion : " . $e->getMessage();
    exit;
}
?>
