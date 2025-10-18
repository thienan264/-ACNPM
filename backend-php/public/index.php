<?php
declare(strict_types=1);
require __DIR__.'/../vendor/autoload.php';
$dotenv = Dotenv\Dotenv::createImmutable(__DIR__.'/..'); $dotenv->safeLoad();

require __DIR__.'/../src/Db.php';
require __DIR__.'/../src/Json.php';
require __DIR__.'/../src/Auth.php';



$method = $_SERVER['REQUEST_METHOD'];
$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

require_once __DIR__ . '/../routes/vocab_quiz.php';
// handle preflight CORS
if ($method === 'OPTIONS') { Json::send(['ok'=>true]); exit; }

if ($path === '/health' && $method === 'GET') {
  Json::send(['status'=>'ok']); exit;
}

if ($path === '/auth/register' && $method === 'POST') {
  $input = json_decode(file_get_contents('php://input'), true) ?? [];
  $email = trim(strtolower($input['email'] ?? ''));
  $password = $input['password'] ?? '';

  // validate`
  if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    Json::send(['error'=>'Invalid email'], 400); exit;
  }
  if (strlen($password) < 8) {
    Json::send(['error'=>'Password must be at least 8 chars'], 400); exit;
  }

  $pdo = Db::pdo();
  // check duplicate
  $stmt = $pdo->prepare('SELECT id FROM users WHERE email=:email');
  $stmt->execute([':email'=>$email]);
  if ($stmt->fetch()) { Json::send(['error'=>'Email already exists'], 400); exit; }

  $hash = Auth::hashPassword($password);
  $stmt = $pdo->prepare('INSERT INTO users(email, password_hash) VALUES(:email, :hash) RETURNING id, email, role, created_at');
  $stmt->execute([':email'=>$email, ':hash'=>$hash]);
  $user = $stmt->fetch(PDO::FETCH_ASSOC);
  Json::send(['id'=>$user['id'], 'email'=>$user['email']]); exit;
}

if ($path === '/auth/login' && $method === 'POST') {
  $input = json_decode(file_get_contents('php://input'), true) ?? [];
  $email = trim(strtolower($input['email'] ?? ''));
  $password = $input['password'] ?? '';

  $pdo = Db::pdo();
  $stmt = $pdo->prepare('SELECT id, email, password_hash, role FROM users WHERE email=:email');
  $stmt->execute([':email'=>$email]);
  $user = $stmt->fetch(PDO::FETCH_ASSOC);
  if (!$user || !Auth::verifyPassword($password, $user['password_hash'])) {
    Json::send(['error'=>'Invalid credentials'], 401); exit;
  }
  $token = Auth::generateToken($user);
  Json::send([
    'token' => $token,
    'user' => ['id'=>$user['id'], 'email'=>$user['email'], 'role'=>$user['role']]
  ]); exit;
}

if ($path === '/me' && $method === 'GET') {
  $auth = $_SERVER['HTTP_AUTHORIZATION'] ?? '';
  if (!preg_match('/Bearer\s+(.+)/', $auth, $m)) {
    Json::send(['error' => 'No token'], 401);
    exit;
  }
  try {
    $payload = Auth::verifyToken($m[1]);
    Json::send([
      'sub' => $payload['sub'],
      'email' => $payload['email'],
      'role' => $payload['role']
    ]);
  } catch (Throwable $e) {
    Json::send(['error' => 'Invalid token'], 401);
  }
  exit;
}

if ($path === '/admin/vocab/topics' && $method === 'POST') {
  $input = json_decode(file_get_contents('php://input'), true);
  $name = trim($input['name'] ?? '');
  $level = $input['level'] ?? 'Beginner';

  if ($name === '') { Json::send(['error'=>'Name required'], 400); exit; }

  $pdo = Db::pdo();
  $stmt = $pdo->prepare('INSERT INTO vocab_topics(name, level) VALUES(:name,:level) RETURNING id,name,level');
  $stmt->execute([':name'=>$name, ':level'=>$level]);
  $topic = $stmt->fetch(PDO::FETCH_ASSOC);
  Json::send($topic, 201); exit;
}

if ($path === '/admin/vocab/words' && $method === 'POST') {
  $input = json_decode(file_get_contents('php://input'), true);
  $topic_id = (int)($input['topic_id'] ?? 0);
  $word = trim($input['word'] ?? '');
  $meaning = trim($input['meaning'] ?? '');
  $example = $input['example'] ?? null;

  if ($topic_id<=0 || $word==='' || $meaning==='') { 
    Json::send(['error'=>'Missing fields'],400); exit; 
  }

  $pdo = Db::pdo();
  $stmt=$pdo->prepare('INSERT INTO vocabulary(topic_id,word,meaning,example) VALUES(:tid,:w,:m,:e) RETURNING id,word,meaning,example');
  $stmt->execute([':tid'=>$topic_id,':w'=>$word,':m'=>$meaning,':e'=>$example]);
  Json::send($stmt->fetch(PDO::FETCH_ASSOC),201); exit;
}

if ($path === '/vocab/topics' && $method === 'GET') {
  $pdo = Db::pdo();
  $stmt=$pdo->query('SELECT id,name,level,created_at FROM vocab_topics ORDER BY id');
  Json::send($stmt->fetchAll(PDO::FETCH_ASSOC));
  exit;
}
if (preg_match('#^/vocab/by-topic/(\d+)$#',$path,$m) && $method==='GET') {
  $tid=(int)$m[1];
  $pdo=Db::pdo();
  $stmt=$pdo->prepare('SELECT id, word, meaning, example, part_of_speech, phonetic, image_url FROM vocabulary WHERE topic_id=:tid');
  $stmt->execute([':tid'=>$tid]);
  Json::send($stmt->fetchAll(PDO::FETCH_ASSOC));
  exit;
}

if ($path==='/vocab/quiz/submit' && $method==='POST') {
  $input=json_decode(file_get_contents('php://input'),true);
  $user_id=1; // TODO: lấy từ JWT sau
  $topic_id=(int)$input['topic_id'];
  $answers=$input['answers'] ?? [];
  $score=0;
  foreach($answers as $ans){ if($ans['correct']??false) $score++; }

  $pdo=Db::pdo();
  $stmt=$pdo->prepare('INSERT INTO vocab_results(user_id,topic_id,score,detail_json) VALUES(:uid,:tid,:score,:detail) RETURNING id,score');
  $stmt->execute([':uid'=>$user_id,':tid'=>$topic_id,':score'=>$score,':detail'=>json_encode($answers)]);
  $res=$stmt->fetch(PDO::FETCH_ASSOC);
  Json::send(['score'=>$res['score']],201); exit;
}

// 404
Json::send(['error'=>'Not found'], 404);
