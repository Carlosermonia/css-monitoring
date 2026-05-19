<?php
session_start();
require 'db_connect.php';

// ── LEADERBOARD ──
$leaderboard = $pdo->query("
    SELECT 
        u.first_name, u.last_name, u.id_number, u.course, u.course_level, u.profile_picture,
        COUNT(s.id) AS total_sessions,
        ROUND(SUM(TIMESTAMPDIFF(MINUTE, s.login_time, IFNULL(s.logout_time, NOW()))) / 60.0, 1) AS total_hours,
        COUNT(DISTINCT DATE(s.login_time)) AS total_points,
        ROUND(
            (COUNT(DISTINCT DATE(s.login_time)) * 0.50) +
            (SUM(TIMESTAMPDIFF(MINUTE, s.login_time, IFNULL(s.logout_time, NOW()))) / 60.0 * 0.30) +
            (COUNT(s.id) * 0.20),
        2) AS score
    FROM users u
    JOIN sit_in_records s ON u.id_number = s.id_number
    WHERE s.status = 'completed'
    GROUP BY u.id
    ORDER BY score DESC
    LIMIT 5
")->fetchAll();

// ── STATS ──
$total_students  = $pdo->query("SELECT COUNT(*) FROM users")->fetchColumn();
$currently_sitin = $pdo->query("SELECT COUNT(*) FROM sit_in_records WHERE status = 'active'")->fetchColumn();
$total_sitin     = $pdo->query("SELECT COUNT(*) FROM sit_in_records")->fetchColumn();
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>UC CCS SIT-IN Monitoring System</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="login.css"/>
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --purple:    #4a1e8a;
      --purple-dk: #2d1b4e;
      --purple-md: #3d2b5e;
      --gold:      #c9a227;
      --bg:        #f0eef8;
      --white:     #ffffff;
      --border:    #e8e6f0;
      --muted:     #8b84a0;
      --dark:      #1e1b2e;
      --mid:       #4a4560;
    }

    body {
      font-family: 'DM Sans', sans-serif;
      background: var(--bg);
      color: var(--dark);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    /* ─────────────────────────────
       SPLIT PAGE — mirrors login.php
    ───────────────────────────── */
    .page {
      display: flex;
      flex: 1;
      min-height: calc(100vh - 64px); /* subtract nav height */
    }

    /* ── LEFT PANEL (leaderboard) — same dark purple as login left panel ── */
    .left-panel {
      width: 420px;
      flex-shrink: 0;
      background: linear-gradient(170deg, var(--purple-dk) 0%, var(--purple) 100%);
      display: flex;
      flex-direction: column;
      padding: 2.5rem 1.8rem 2rem;
      position: relative;
      overflow: hidden;
    }

    /* hex grid texture — same as login.php */
    .left-panel::before {
      content: '';
      position: absolute;
      inset: 0;
      opacity: 0.06;
      background-image:
        repeating-linear-gradient(60deg, transparent, transparent 28px, rgba(255,255,255,.7) 28px, rgba(255,255,255,.7) 30px),
        repeating-linear-gradient(120deg, transparent, transparent 28px, rgba(255,255,255,.7) 28px, rgba(255,255,255,.7) 30px);
      pointer-events: none;
    }

    .lb-title {
      display: flex;
      align-items: center;
      gap: 0.5rem;
      color: #fff;
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem;
      font-weight: 700;
      margin-bottom: 0.3rem;
      position: relative;
      z-index: 1;
    }
    .lb-subtitle {
      color: rgba(255,255,255,.5);
      font-size: 0.77rem;
      margin-bottom: 1.5rem;
      position: relative;
      z-index: 1;
    }

    /* stat row inside left panel */
    .lb-stats-strip {
      display: flex;
      gap: 0.6rem;
      margin-bottom: 1.5rem;
      position: relative;
      z-index: 1;
      flex-wrap: wrap;
    }
    .lb-stat-chip {
      background: rgba(255,255,255,.1);
      border: 1px solid rgba(255,255,255,.15);
      border-radius: 50px;
      padding: 0.35rem 0.9rem;
      color: rgba(255,255,255,.85);
      font-size: 0.75rem;
      font-weight: 500;
    }
    .lb-stat-chip strong {
      font-weight: 800;
      color: #fff;
      font-family: 'Playfair Display', serif;
      font-size: 0.95rem;
    }

    /* leaderboard rows */
    .lb-list {
      display: flex;
      flex-direction: column;
      gap: 0.55rem;
      position: relative;
      z-index: 1;
      flex: 1;
    }

    .lb-row {
      display: flex;
      align-items: center;
      gap: 0.85rem;
      background: rgba(255,255,255,.07);
      border: 1px solid rgba(255,255,255,.1);
      border-radius: 12px;
      padding: 0.75rem 0.9rem;
      transition: background .18s, transform .15s;
      position: relative;
      overflow: hidden;
    }
    .lb-row:hover {
      background: rgba(255,255,255,.13);
      transform: translateX(3px);
    }

    /* gold/silver/bronze left stripe */
    .lb-row::before {
      content: '';
      position: absolute;
      left: 0; top: 0; bottom: 0;
      width: 4px;
      border-radius: 4px 0 0 4px;
    }
    .lb-row.r1::before { background: #FFD700; }
    .lb-row.r2::before { background: #C0C0C0; }
    .lb-row.r3::before { background: #CD7F32; }
    .lb-row.r4::before, .lb-row.r5::before { background: rgba(255,255,255,.2); }

    /* rank badge */
    .lb-rank {
      width: 28px;
      text-align: center;
      font-size: 1.2rem;
      flex-shrink: 0;
      line-height: 1;
    }
    .lb-row.r4 .lb-rank,
    .lb-row.r5 .lb-rank {
      font-size: 0.85rem;
      font-weight: 800;
      color: rgba(255,255,255,.45);
    }

    /* avatar */
    .lb-avatar {
      width: 42px; height: 42px;
      border-radius: 50%;
      object-fit: cover;
      flex-shrink: 0;
      border: 2.5px solid rgba(255,255,255,.2);
      background: rgba(255,255,255,.1);
    }
    .lb-row.r1 .lb-avatar { border-color: #FFD700; box-shadow: 0 0 0 2px rgba(255,215,0,.25); }
    .lb-row.r2 .lb-avatar { border-color: #C0C0C0; }
    .lb-row.r3 .lb-avatar { border-color: #CD7F32; }

    /* info */
    .lb-info { flex: 1; min-width: 0; }
    .lb-name {
      font-weight: 700;
      font-size: 0.86rem;
      color: #fff;
      white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
    }
    .lb-sub {
      font-size: 0.71rem;
      color: rgba(255,255,255,.5);
      white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
    }

    /* score pill */
    .lb-score {
      font-weight: 800;
      font-size: 0.82rem;
      padding: 4px 12px;
      border-radius: 50px;
      flex-shrink: 0;
      letter-spacing: .01em;
    }
    .lb-row.r1 .lb-score { background: linear-gradient(135deg, #c9a227, #f0c040); color: #1a1200; }
    .lb-row.r2 .lb-score { background: rgba(192,192,192,.25); color: #e8e8e8; border: 1px solid rgba(192,192,192,.4); }
    .lb-row.r3 .lb-score { background: rgba(205,127,50,.25); color: #e8b880; border: 1px solid rgba(205,127,50,.4); }
    .lb-row.r4 .lb-score,
    .lb-row.r5 .lb-score { background: rgba(255,255,255,.1); color: rgba(255,255,255,.7); border: 1px solid rgba(255,255,255,.15); }

    /* legend at bottom */
    .lb-legend {
      margin-top: 1.2rem;
      color: rgba(255,255,255,.3);
      font-size: 0.68rem;
      line-height: 1.5;
      position: relative;
      z-index: 1;
    }

    .lb-empty {
      color: rgba(255,255,255,.5);
      font-size: 0.9rem;
      text-align: center;
      padding: 2rem 0;
      position: relative;
      z-index: 1;
    }

    /* ── RIGHT PANEL (hero + info) ── */
    .right-panel {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 2.5rem 2rem;
      background: var(--bg);
    }

    .right-inner {
      max-width: 440px;
      width: 100%;
    }

    /* CCS shield / logo block */
    .right-logo {
      display: flex;
      align-items: center;
      gap: 1rem;
      margin-bottom: 2rem;
    }
    .right-logo img {
      height: 70px;
    }
    .right-logo .logo-sep {
      width: 1px; height: 56px;
      background: var(--border);
    }
    .right-logo-text h2 {
      font-family: 'Playfair Display', serif;
      font-size: 1rem;
      color: var(--dark);
      line-height: 1.3;
    }
    .right-logo-text p {
      font-size: 0.78rem;
      color: var(--muted);
      margin-top: 0.2rem;
    }

    /* welcome text */
    .right-heading {
      font-family: 'Playfair Display', serif;
      font-size: 1.7rem;
      color: var(--dark);
      margin-bottom: 0.5rem;
      line-height: 1.25;
    }
    .right-heading span { color: var(--purple); }
    .right-sub {
      color: var(--muted);
      font-size: 0.88rem;
      line-height: 1.6;
      margin-bottom: 2rem;
    }

    /* feature list */
    .feature-list {
      display: flex;
      flex-direction: column;
      gap: 0.7rem;
      margin-bottom: 2rem;
    }
    .feature-item {
      display: flex;
      align-items: flex-start;
      gap: 0.75rem;
      font-size: 0.87rem;
      color: var(--mid);
    }
    .feature-icon {
      width: 32px; height: 32px;
      border-radius: 9px;
      background: var(--purple);
      display: flex; align-items: center; justify-content: center;
      flex-shrink: 0;
      font-size: 0.9rem;
    }
    .feature-item-text strong {
      display: block;
      font-weight: 700;
      color: var(--dark);
      font-size: 0.87rem;
      margin-bottom: 1px;
    }
    .feature-item-text span {
      font-size: 0.78rem;
      color: var(--muted);
    }

    /* CTA buttons */
    .cta-row {
      display: flex;
      gap: 0.75rem;
      flex-wrap: wrap;
    }
    .btn-primary {
      background: var(--purple);
      color: #fff;
      font-family: 'DM Sans', sans-serif;
      font-weight: 700;
      font-size: 0.9rem;
      padding: 0.75rem 1.8rem;
      border-radius: 12px;
      text-decoration: none;
      transition: background .18s, transform .15s, box-shadow .15s;
      box-shadow: 0 4px 14px rgba(74,30,138,.3);
    }
    .btn-primary:hover {
      background: #5a2ea0;
      transform: translateY(-1px);
      box-shadow: 0 6px 18px rgba(74,30,138,.4);
    }
    .btn-secondary {
      background: var(--white);
      color: var(--purple);
      font-family: 'DM Sans', sans-serif;
      font-weight: 700;
      font-size: 0.9rem;
      padding: 0.75rem 1.8rem;
      border-radius: 12px;
      text-decoration: none;
      border: 1.5px solid var(--border);
      transition: border-color .18s, background .18s;
    }
    .btn-secondary:hover {
      border-color: var(--purple);
      background: #faf8ff;
    }

    /* ── FOOTER ── */
    footer {
      background: var(--purple-dk);
      color: rgba(255,255,255,.4);
      text-align: center;
      padding: 0.9rem;
      font-size: 0.77rem;
    }

    /* ── RESPONSIVE ── */
    @media (max-width: 768px) {
      .page { flex-direction: column; }
      .left-panel { width: 100%; min-height: auto; }
      .right-panel { padding: 2rem 1.25rem; }
    }
  </style>
</head>
<body>

<!-- NAVBAR — using login.css nav, no logo duplication here -->
<nav>
  <a href="index.php" class="nav-brand">
    <img src="UClogo.png" alt="UC Logo">
    <span class="nav-title">College of Computer Studies<br>SIT-IN Monitoring System</span>
  </a>
  <ul class="nav-links">
    <li><a href="index.php" class="active">Home</a></li>
    
    <li><a href="login.php">Login</a></li>
    <li><a href="Register.php" class="btn-nav">Register</a></li>
  </ul>
</nav>

<!-- SPLIT PAGE -->
<div class="page">

  <!-- ════ LEFT: LEADERBOARD ════ -->
  <div class="left-panel">

    <div class="lb-title">🏆 Leaderboards</div>
    <div class="lb-subtitle">Top students this semester</div>

    <!-- live stats -->
    <div class="lb-stats-strip">
      <div class="lb-stat-chip"><strong><?= number_format($total_students) ?></strong> Students</div>
      <div class="lb-stat-chip"><strong><?= number_format($currently_sitin) ?></strong> In Lab Now</div>
      <div class="lb-stat-chip"><strong><?= number_format($total_sitin) ?></strong> Sessions</div>
    </div>

    <!-- rows -->
    <div class="lb-list">
      <?php if (empty($leaderboard)): ?>
        <div class="lb-empty">No records yet. Be the first! 🎯</div>
      <?php else: ?>
        <?php
          $rClass    = ['r1','r2','r3','r4','r5'];
          $medalIcon = ['🥇','🥈','🥉','4','5'];
        ?>
        <?php foreach ($leaderboard as $i => $row):
          $rc  = $rClass[$i] ?? 'r5';
          $pic = (!empty($row['profile_picture']) && file_exists('uploads/'.$row['profile_picture']))
                 ? 'uploads/'.$row['profile_picture'] : 'Studentlogo.png';
          $courseYear = trim(($row['course']??'').' '.($row['course_level']??''));
        ?>
        <div class="lb-row <?= $rc ?>">
          <div class="lb-rank"><?= $medalIcon[$i] ?></div>
          <img class="lb-avatar"
               src="<?= htmlspecialchars($pic) ?>"
               alt=""
               onerror="this.src='Studentlogo.png'">
          <div class="lb-info">
            <div class="lb-name"><?= htmlspecialchars($row['first_name'].' '.$row['last_name']) ?></div>
            <div class="lb-sub"><?= htmlspecialchars($courseYear ?: $row['id_number']) ?></div>
          </div>
          <div class="lb-score"><?= $row['score'] ?></div>
        </div>
        <?php endforeach; ?>
      <?php endif; ?>
    </div>

    <div class="lb-legend">
      Score = (Unique Days × 0.5) + (Hours × 0.3) + (Sessions × 0.2)
    </div>

  </div><!-- /left-panel -->

  <!-- ════ RIGHT: HERO + INFO ════ -->
  <div class="right-panel">
    <div class="right-inner">

      <!-- Logo block — only appears here, NOT in the nav -->
      <div class="right-logo">
        <img src="Css_logo-removebg-preview.png" alt="CCS Logo">
        <div class="logo-sep"></div>
        <div class="right-logo-text">
          <h2>College of Computer Studies</h2>
          <p>University of Cebu · SIT-IN Program</p>
        </div>
      </div>

      <h1 class="right-heading">Welcome to the<br><span>Sit-In</span> Monitoring System</h1>
      <p class="right-sub">
        Use CCS computer labs for free study time. Each student gets
        <strong>30 sessions</strong> per semester — earn points for bonus sessions.
      </p>

      <div class="feature-list">
        <div class="feature-item">
          <div class="feature-icon">🖥️</div>
          <div class="feature-item-text">
            <strong>Lab Access</strong>
            <span>Labs 524, 526, 528, 530, 542 available</span>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">⭐</div>
          <div class="feature-item-text">
            <strong>Reward Points</strong>
            <span>Earn points for good conduct — 3 pts = +1 session</span>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">📋</div>
          <div class="feature-item-text">
            <strong>Reserve a Slot</strong>
            <span>Request a reservation in advance</span>
          </div>
        </div>
      </div>

      <div class="cta-row">
        <a href="login.php"    class="btn-primary">Sign In</a>
        <a href="Register.php" class="btn-secondary">Create Account</a>
      </div>

    </div>
  </div><!-- /right-panel -->

</div><!-- /page -->

<footer>
  &copy; <?= date('Y') ?> University of Cebu — College of Computer Studies &nbsp;|&nbsp; SIT-IN Monitoring System
</footer>

</body>
</html>