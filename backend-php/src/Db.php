<?php
declare(strict_types=1);

class Db {
  public static function pdo(): PDO {
    static $pdo = null;
    if ($pdo) return $pdo;
    $host = $_ENV['DB_HOST'] ?? 'localhost';
    $port = $_ENV['DB_PORT'] ?? '5432';
    $db   = $_ENV['DB_NAME'] ?? 'engdb';
    $user = $_ENV['DB_USER'] ?? 'enguser';
    $pass = $_ENV['DB_PASS'] ?? 'engpass';
    $dsn = "pgsql:host=$host;port=$port;dbname=$db;options='--client_encoding=UTF8'";
    $pdo = new PDO($dsn, $user, $pass, [ PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION ]);
    return $pdo;
  }
}
