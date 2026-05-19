<?php
/**
 * approve_reservation.php
 * ────────────────────────────────────────────────────────────
 * Called by the ADMIN when approving a pending reservation.
 *
 * Sets status = 'approved'  ← NOT 'active'
 *
 * 'approved' means: admin said yes, but the student has NOT
 * physically checked in yet. The student's dashboard will show
 * "Reservation Approved" in the bell notification, and when
 * their time is within 1 hour, a reminder notification appears.
 *
 * The status only becomes 'active' when the student actually
 * arrives and the admin/system checks them in via process_sitin.php.
 * ────────────────────────────────────────────────────────────
 * Expects POST JSON: { "id": <sit_in_records.id> }
 */

session_start();
require 'db_connect.php';

header('Content-Type: application/json');

if (!isset($_SESSION['admin_id'])) {
    echo json_encode(['success' => false, 'error' => 'Unauthorized']);
    exit;
}

$data = json_decode(file_get_contents('php://input'), true);
$id   = isset($data['id']) ? (int)$data['id'] : 0;

if (!$id) {
    echo json_encode(['success' => false, 'error' => 'Missing reservation ID']);
    exit;
}

try {
    $stmt = $pdo->prepare("
        UPDATE sit_in_records
           SET status      = 'approved',
               approved_at = NOW()
         WHERE id     = ?
           AND status  = 'pending'
    ");
    $stmt->execute([$id]);

    if ($stmt->rowCount() === 0) {
        echo json_encode(['success' => false, 'error' => 'Not found or already processed']);
        exit;
    }

    $row = $pdo->query("SELECT * FROM sit_in_records WHERE id = $id")->fetch();

    echo json_encode([
        'success'          => true,
        'id'               => $id,
        'student'          => $row['id_number'],
        'lab'              => $row['lab_number'],
        'purpose'          => $row['purpose'],
        'reservation_date' => $row['reservation_date'],
        'time'             => date('h:i A', strtotime($row['login_time'])),
    ]);

} catch (PDOException $e) {
    echo json_encode(['success' => false, 'error' => $e->getMessage()]);
}