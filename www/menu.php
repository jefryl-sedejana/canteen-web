<?php
$c = new mysqli("db", "root", "rootpass", "campus_bites");
if ($c->connect_error) { die("DB failed: " . $c->connect_error); }
$c->set_charset("utf8mb4");
$res = $c->query("SELECT id, name, category, price, image_path, available, stock FROM food_items ORDER BY id");
$menu = [];
while ($row = $res->fetch_assoc()) { $menu[$row['category']][] = $row; }
function h($s) { return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>USTP Campus Bites - Menu</title>
<style>
*{box-sizing:border-box}
body{margin:0;font-family:Arial,sans-serif;background:#f4f4f4;color:#151515}
header{background:#1a1851;color:#fcb315;padding:18px 24px}
header h1{margin:0;font-size:26px}
header p{margin:4px 0 0;color:#b3b3b3;font-size:14px}
main{padding:20px 24px;max-width:1100px;margin:0 auto}
h2{color:#1a1851;border-bottom:3px solid #fcb315;padding-bottom:6px;margin-top:32px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:16px}
.card{background:#fff;border-radius:10px;overflow:hidden;box-shadow:0 1px 4px rgba(0,0,0,.15)}
.card img{width:100%;height:130px;object-fit:cover;background:#eee;display:block}
.info{padding:12px}
.name{font-weight:bold;margin-bottom:6px}
.price{color:#1a1851;font-size:18px;font-weight:bold}
.stock{font-size:12px;color:#555;margin-top:4px}
.badge{display:inline-block;margin-top:6px;padding:3px 8px;border-radius:10px;font-size:12px}
.ok{background:#fcb315;color:#1a1851}
.out{background:#b3b3b3;color:#151515}
</style>
</head>
<body>
<header>
  <h1>USTP Campus Bites</h1>
    <p><a href="menu.php" style="color:#fff">Menu</a> &nbsp; <a href="order.php" style="color:#fff">Take Order</a> &nbsp; <a href="sales.php" style="color:#fff">Sales History</a></p>
</header>
<main>
<?php foreach ($menu as $cat => $items): ?>
  <h2><?= h($cat) ?></h2>
  <div class="grid">
  <?php foreach ($items as $f): $ok = ($f['available'] && $f['stock'] > 0); ?>
    <div class="card">
      <img src="images/<?= h($f['image_path']) ?>" alt="" onerror="this.style.display='none'">
      <div class="info">
        <div class="name"><?= h($f['name']) ?></div>
        <div class="price">&#8369;<?= number_format($f['price'], 2) ?></div>
        <div class="stock">Stock: <?= h($f['stock']) ?></div>
        <span class="badge <?= $ok ? 'ok' : 'out' ?>"><?= $ok ? 'Available' : 'Sold out' ?></span>
      </div>
    </div>
  <?php endforeach; ?>
  </div>
<?php endforeach; ?>
</main>
</body>
</html>