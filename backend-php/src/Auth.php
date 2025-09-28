<?php
declare(strict_types=1);

use Firebase\JWT\JWT;
use Firebase\JWT\Key;

class Auth {
  public static function hashPassword(string $password): string {
    return password_hash($password, PASSWORD_BCRYPT);
  }

  public static function verifyPassword(string $password, string $hash): bool {
    return password_verify($password, $hash);
  }

  public static function generateToken(array $user): string {
    $secret = $_ENV['JWT_SECRET'] ?? 'changeme';
    $now = time();
    $payload = [
      'sub' => $user['id'],
      'email' => $user['email'],
      'role' => $user['role'],
      'iat' => $now,
      'exp' => $now + 24*60*60 // 24h
    ];
    return JWT::encode($payload, $secret, 'HS256');
  }

  public static function verifyToken(string $token): array {
    $secret = $_ENV['JWT_SECRET'] ?? 'changeme';
    $decoded = JWT::decode($token, new Key($secret, 'HS256'));
    // convert to array
    return (array)$decoded;
  }
}
