<?php
// API del quiz sul Sistema Solare (MySQL). Metti questo file nella stessa cartella di index.html.
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

const DB_HOST = '';               //inserire il nome host o il numero IP del server MySQL
const DB_PORT = 0;                //inserire la porta di servizio del servizio MySQL (normalmente 3306)   
const DB_NAME = '';                //inserire il nome del database
const DB_USER = '';                //inserire il nome utente dell'account di servizio database
const DB_PASS = '';                //inserire la password dell'utente dell'account di servizio database

function rispondi($dati, $codice = 200) {
    http_response_code($codice);
    echo json_encode($dati, JSON_UNESCAPED_UNICODE);
    exit;
}

try {
    $pdo = new PDO(
        'mysql:host=' . DB_HOST . ';port=' . DB_PORT . ';dbname=' . DB_NAME . ';charset=utf8mb4',
        DB_USER, DB_PASS,
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]
    );
    $azione = $_GET['azione'] ?? '';

    if ($azione === 'domande' && $_SERVER['REQUEST_METHOD'] === 'GET') {
        // 5 domande a caso, con le risposte in ordine casuale
        $domande = $pdo->query('SELECT id, testo, suggerimento, alt, svg, spiegazione FROM domande ORDER BY RAND() LIMIT 5')->fetchAll();
        $st = $pdo->prepare('SELECT testo, corretta FROM risposte WHERE domanda_id = ? ORDER BY RAND()');
        foreach ($domande as &$d) {
            $st->execute([$d['id']]);
            $d['risposte'] = $st->fetchAll();
            foreach ($d['risposte'] as &$r) { $r['corretta'] = (int)$r['corretta']; }
            unset($r);
        }
        unset($d);
        rispondi($domande);
    }

    if ($azione === 'classifica' && $_SERVER['REQUEST_METHOD'] === 'GET') {
        $righe = $pdo->query(
            'SELECT x.g, x.p, x.n, t.titolo
             FROM (SELECT MAX(giocatore) AS g, MAX(punti) AS p, COUNT(*) AS n
                   FROM classifica GROUP BY LOWER(giocatore)) x
             JOIN titoli t ON t.punti = x.p
             ORDER BY x.p DESC, x.n ASC, x.g LIMIT 30'
        )->fetchAll();
        foreach ($righe as &$r) { $r['p'] = (int)$r['p']; $r['n'] = (int)$r['n']; }
        unset($r);
        rispondi($righe);
    }

    if ($azione === 'salva' && $_SERVER['REQUEST_METHOD'] === 'POST') {
        $in = json_decode(file_get_contents('php://input'), true);
        $nome = trim((string)($in['giocatore'] ?? ''));
        $nome = mb_substr($nome, 0, 30);
        $punti = filter_var($in['punti'] ?? null, FILTER_VALIDATE_INT);
        if ($nome === '' || $punti === false || $punti < 0 || $punti > 5) {
            rispondi(['errore' => 'Dati non validi'], 400);
        }
        $pdo->prepare('INSERT INTO classifica (giocatore, punti) VALUES (?, ?)')->execute([$nome, $punti]);
        $t = $pdo->prepare('SELECT titolo FROM titoli WHERE punti = ?');
        $t->execute([$punti]);
        rispondi(['ok' => true, 'titolo' => $t->fetchColumn()]);
    }

    rispondi(['errore' => 'Richiesta non valida'], 400);
} catch (Throwable $e) {
    error_log('quiz api: ' . $e->getMessage());
    rispondi(['errore' => 'Errore del server'], 500);
}
