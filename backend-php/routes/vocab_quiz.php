<?php
// 👇 Thêm dòng này ở đầu tiên
global $path, $method;

require_once __DIR__ . '/../src/Db.php';
require_once __DIR__ . '/../src/Json.php';

// ======================================================
// 📘 B1. Lấy câu hỏi Quiz theo topic_id
// ======================================================
if ($path === '/vocab/quiz' && $method === 'GET') {
    $topicId = $_GET['topic_id'] ?? null;
    if (!$topicId) Json::send(['error' => 'Missing topic_id'], 400);

    $db = Db::pdo();
    $stmt = $db->prepare("
        SELECT id, word, meaning, example 
        FROM vocabulary 
        WHERE topic_id = :tid 
        ORDER BY RANDOM() 
        LIMIT 10
    ");
    $stmt->execute([':tid' => $topicId]);
    $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Sinh 4 lựa chọn ngẫu nhiên cho mỗi câu hỏi
    foreach ($rows as &$r) {
        $opts = $db->query("
            SELECT meaning 
            FROM vocabulary 
            ORDER BY RANDOM() 
            LIMIT 3
        ")->fetchAll(PDO::FETCH_COLUMN);
        $opts[] = $r['meaning'];
        shuffle($opts);
        $r['options'] = $opts;
    }

    Json::send($rows);
    exit;
}

// ======================================================
// 📗 B2. Lưu kết quả quiz vào bảng vocab_results
// ======================================================
if ($path === '/vocab/submit' && $method === 'POST') {
    $data = json_decode(file_get_contents('php://input'), true);
    $userId = $data['user_id'] ?? null;
    $topicId = $data['topic_id'] ?? null;
    $score = $data['score'] ?? null;
    $detail = json_encode($data['detail'] ?? []);

    if (!$userId || !$topicId || $score === null) {
        Json::send(['error' => 'Missing fields'], 400);
        exit;
    }

    $db = Db::pdo();
    $stmt = $db->prepare("
        INSERT INTO vocab_results(user_id, topic_id, score, detail_json)
        VALUES (:u, :t, :s, :d)
    ");
    $stmt->execute([
        ':u' => $userId,
        ':t' => $topicId,
        ':s' => $score,
        ':d' => $detail
    ]);

    Json::send(['message' => 'Result saved']);
    exit;
}
