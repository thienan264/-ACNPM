<?php
declare(strict_types=1);

class Json {
  public static function send($data, int $code = 200): void {
    http_response_code($code);
    header('Content-Type: application/json');
    // CORS dev
    header('Access-Control-Allow-Origin: *');
    header('Access-Control-Allow-Headers: Content-Type, Authorization');
    header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
    echo json_encode($data);
  }
}
