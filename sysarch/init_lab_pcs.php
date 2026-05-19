<?php
// Initialize lab_pcs table with 50 PCs per lab
require 'db_connect.php';

$all_labs = ['524', '526', '528', '530', '542'];

foreach ($all_labs as $lab) {
    for ($pc = 1; $pc <= 50; $pc++) {
        try {
            $pdo->prepare("INSERT IGNORE INTO lab_pcs (lab_number, pc_number, status) VALUES (?, ?, 'available')")
                ->execute([$lab, $pc]);
        } catch (Exception $e) {
            echo "Error for Lab $lab, PC $pc: " . $e->getMessage() . "\n";
        }
    }
    echo "✓ Initialized Lab $lab with 50 PCs\n";
}

// Verify
$count = $pdo->query("SELECT COUNT(*) FROM lab_pcs")->fetchColumn();
echo "\nTotal PCs in database: $count\n";
?>
