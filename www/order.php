<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
$c = new mysqli("db", "root", "rootpass", "campus_bites");
$c->set_charset("utf8mb4");
$c->query("SET time_zone = '+08:00'");
function h($s) { return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }

$error = "";
$receipt = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $qty = $_POST['qty'] ?? [];
    $payment = (float)($_POST['payment'] ?? 0);
    $lines = [];
    $total = 0;
    $c->begin_transaction();
    try {
        foreach ($qty as $id => $q) {
            $id = (int)$id;
            $q = (int)$q;
            if ($q <= 0) continue;
            $st = $c->prepare("SELECT name, price, stock, available FROM food_items WHERE id = ? FOR UPDATE");
            $st->bind_param("i", $id);
            $st->execute();
            $f = $st->get_result()->fetch_assoc();
            if (!$f || !$f['available'] || $f['stock'] < $q) {
                throw new Exception("Not enough stock for " . ($f['name'] ?? "item #$id"));
            }
            $sub = round($f['price'] * $q, 2);
            $lines[] = ['id' => $id, 'name' => $f['name'], 'qty' => $q, 'sub' => $sub];
            $total += $sub;
        }
        if (!$lines) throw new Exception("Please choose at least one item.");
        $total = round($total, 2);
        if ($payment < $total) throw new Exception("Payment is less than the total.");
        $change = round($payment - $total, 2);

        $last = $c->query("SELECT user_id, status FROM orders WHERE cancelled_at IS NULL ORDER BY id DESC LIMIT 1")->fetch_assoc();
        $uid = $last ? (int)$last['user_id'] : (int)$c->query("SELECT id FROM users LIMIT 1")->fetch_row()[0];
        $status = $last ? $last['status'] : 'Completed';

        $st = $c->prepare("INSERT INTO orders (user_id, order_date, total, payment, change_amount, status) VALUES (?, NOW(), ?, ?, ?, ?)");
        $st->bind_param("iddds", $uid, $total, $payment, $change, $status);
        $st->execute();
        $oid = $c->insert_id;

        foreach ($lines as $l) {
            $st = $c->prepare("INSERT INTO order_items (order_id, food_id, quantity, subtotal) VALUES (?, ?, ?, ?)");
            $st->bind_param("iiid", $oid, $l['id'], $l['qty'], $l['sub']);
            $st->execute();
            $st = $c->prepare("UPDATE food_items SET stock = stock - ? WHERE id = ?");
            $st->bind_param("ii", $l['qty'], $l['id']);
            $st->execute();
        }
        $c->commit();
        $receipt = ['id' => $oid, 'lines' => $lines, 'total' => $total, 'payment' => $payment, 'change' => $change];
    } catch (Throwable $e) {
        $c->rollback();
        $error = $e->getMessage();
    }
}

$res = $c->query("SELECT id, name, category, price, stock, available FROM food_items ORDER BY id");
$menu = [];
while ($r = $res->fetch_assoc()) { $menu[$r['category']][] = $r; }
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>USTP Campus Bites - Take Order</title>
<style>
*{box-sizing:border-box}
body{margin:0;font-family:Arial,sans-serif;background:#f4f4f4;color:#151515;padding-bottom:80px}
header{background:#1a1851;color:#fcb315;padding:18px 24px}
header h1{margin:0;font-size:26px}
nav a{color:#fff;margin-right:16px;font-size:14px}
main{max-width:900px;margin:0 auto;padding:20px 24px}
h2{color:#1a1851;border-bottom:3px solid #fcb315;padding-bottom:6px;margin-top:28px}
table{width:100%;border-collapse:collapse;background:#fff}
td{padding:10px;border-bottom:1px solid #ddd}
input[type=number]{width:80px;padding:6px}
.bar{position:fixed;left:0;right:0;bottom:0;background:#1a1851;color:#fcb315;padding:14px 24px;display:flex;gap:16px;align-items:center;flex-wrap:wrap}
.bar button{background:#fcb315;color:#1a1851;border:0;padding:10px 20px;font-weight:bold;border-radius:6px;cursor:pointer}
.err{background:#ffe3e3;color:#a00;padding:12px;border-radius:6px;margin-bottom:12px}
.receipt{background:#fff;border-left:6px solid #fcb315;padding:14px 18px;margin-bottom:16px}
</style>
</head>
<body>
<header>
  <h1>USTP Campus Bites</h1>
  <nav><a href="menu.php">Menu</a><a href="order.php">Take Order</a><a href="sales.php">Sales History</a></nav>
</header>
<main>
<?php if ($error): ?><div class="err"><?= h($error) ?></div><?php endif; ?>
<?php if ($receipt): ?>
<div class="receipt">
  <h2>Order #<?= (int)$receipt['id'] ?> saved</h2>
  <table>
  <?php foreach ($receipt['lines'] as $l): ?>
    <tr><td><?= h($l['name']) ?> x<?= (int)$l['qty'] ?></td><td>&#8369;<?= number_format($l['sub'], 2) ?></td></tr>
  <?php endforeach; ?>
  </table>
  <p>Total: <b>&#8369;<?= number_format($receipt['total'], 2) ?></b> |
     Payment: &#8369;<?= number_format($receipt['payment'], 2) ?> |
     Change: <b>&#8369;<?= number_format($receipt['change'], 2) ?></b></p>
</div>
<?php endif; ?>
<form method="post">
<?php foreach ($menu as $cat => $items): ?>
  <h2><?= h($cat) ?></h2>
  <table>
  <?php foreach ($items as $f): $ok = ($f['available'] && $f['stock'] > 0); ?>
    <tr>
      <td><?= h($f['name']) ?></td>
      <td>&#8369;<?= number_format($f['price'], 2) ?></td>
      <td>Stock: <?= (int)$f['stock'] ?></td>
      <td>
      <?php if ($ok): ?>
        <input type="number" name="qty[<?= (int)$f['id'] ?>]" value="0" min="0" max="<?= (int)$f['stock'] ?>" data-price="<?= h($f['price']) ?>">
      <?php else: ?>Sold out<?php endif; ?>
      </td>
    </tr>
  <?php endforeach; ?>
  </table>
<?php endforeach; ?>
<div class="bar">
  <span>Total: &#8369;<b id="total">0.00</b></span>
  <span>Payment: <input type="number" name="payment" min="0" step="0.01" required></span>
  <button type="submit">Place order</button>
</div>
</form>
</main>
<script>
const inputs = document.querySelectorAll('input[data-price]');
function calc() {
  let t = 0;
  inputs.forEach(i => t += i.dataset.price * (parseInt(i.value) || 0));
  document.getElementById('total').textContent = t.toFixed(2);
}
inputs.forEach(i => i.addEventListener('input', calc));
</script>
</body>
</html>
