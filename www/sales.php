<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
$c = new mysqli("db", "root", "rootpass", "campus_bites");
$c->set_charset("utf8mb4");
$c->query("SET time_zone = '+08:00'");
function h($s) { return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }

$reasons = ['Change of mind', 'Ordered by mistake', 'Customer did not like the dish', 'Other'];
$error = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = (int)($_POST['order_id'] ?? 0);
    $reason = $_POST['reason'] ?? '';
    if ($reason === 'Other') $reason = trim($_POST['other'] ?? '');
    $reason = mb_strcut($reason, 0, 200, 'UTF-8');

    $c->begin_transaction();
    try {
        if ($reason === '') throw new Exception("Please give a reason for cancelling.");

        $st = $c->prepare("SELECT id FROM orders WHERE id = ? AND cancelled_at IS NULL AND DATE(order_date) = CURDATE() FOR UPDATE");
        $st->bind_param("i", $id);
        $st->execute();
        if (!$st->get_result()->fetch_assoc()) throw new Exception("Only today's active orders can be cancelled.");

        // return the items to stock
        $st = $c->prepare("UPDATE food_items f JOIN (SELECT food_id, SUM(quantity) q FROM order_items WHERE order_id = ? GROUP BY food_id) x ON x.food_id = f.id SET f.stock = f.stock + x.q");
        $st->bind_param("i", $id);
        $st->execute();

        $st = $c->prepare("UPDATE orders SET status = 'CANCELLED', cancel_reason = ?, cancelled_at = NOW() WHERE id = ?");
        $st->bind_param("si", $reason, $id);
        $st->execute();

        $c->commit();
        header("Location: sales.php");
        exit;
    } catch (Throwable $e) {
        $c->rollback();
        $error = $e->getMessage();
    }
}

$all = $c->query("SELECT COUNT(*) n, COALESCE(SUM(total),0) t FROM orders WHERE cancelled_at IS NULL")->fetch_assoc();
$today = $c->query("SELECT COUNT(*) n, COALESCE(SUM(total),0) t FROM orders WHERE cancelled_at IS NULL AND DATE(order_date) = CURDATE()")->fetch_assoc();
$orders = $c->query("SELECT o.id, o.order_date, o.total, o.payment, o.change_amount, o.status, o.cancel_reason, o.cancelled_at,
  DATE(o.order_date) = CURDATE() AS is_today,
  (SELECT GROUP_CONCAT(CONCAT(f.name, ' x', oi.quantity) SEPARATOR ', ')
   FROM order_items oi JOIN food_items f ON f.id = oi.food_id WHERE oi.order_id = o.id) AS items
  FROM orders o ORDER BY o.id DESC");
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>USTP Campus Bites - Sales History</title>
<style>
*{box-sizing:border-box}
body{margin:0;font-family:Arial,sans-serif;background:#f4f4f4;color:#151515}
header{background:#1a1851;color:#fcb315;padding:18px 24px}
header h1{margin:0;font-size:26px}
nav a{color:#fff;margin-right:16px;font-size:14px}
main{max-width:1100px;margin:0 auto;padding:20px 24px}
.cards{display:flex;gap:16px;flex-wrap:wrap;margin-bottom:20px}
.box{background:#fff;border-top:5px solid #fcb315;padding:14px 20px;border-radius:8px;min-width:200px}
.box b{display:block;font-size:24px;color:#1a1851}
.wrap{overflow-x:auto}
table{width:100%;border-collapse:collapse;background:#fff}
th{background:#1a1851;color:#fcb315;padding:10px;text-align:left}
td{padding:10px;border-bottom:1px solid #ddd;vertical-align:top}
tr.cancel td{color:#888;background:#f0f0f0}
.err{background:#ffe3e3;color:#a00;padding:12px;border-radius:6px;margin-bottom:12px}
select,input[type=text]{padding:6px;margin-bottom:6px;max-width:220px;display:block}
input[hidden]{display:none}
button{background:#fcb315;color:#1a1851;border:0;padding:8px 14px;font-weight:bold;border-radius:6px;cursor:pointer}
</style>
</head>
<body>
<header>
  <h1>USTP Campus Bites</h1>
  <nav><a href="menu.php">Menu</a><a href="order.php">Take Order</a><a href="sales.php">Sales History</a></nav>
</header>
<main>
<?php if ($error): ?><div class="err"><?= h($error) ?></div><?php endif; ?>
<div class="cards">
  <div class="box">Total sales<b>&#8369;<?= number_format($all['t'], 2) ?></b><?= (int)$all['n'] ?> orders</div>
  <div class="box">Today<b>&#8369;<?= number_format($today['t'], 2) ?></b><?= (int)$today['n'] ?> orders</div>
</div>
<div class="wrap">
<table>
<tr><th>Order #</th><th>Date</th><th>Items</th><th>Total</th><th>Payment</th><th>Change</th><th>Status</th><th>Action</th></tr>
<?php while ($o = $orders->fetch_assoc()): $cx = !empty($o['cancelled_at']); ?>
<tr class="<?= $cx ? 'cancel' : '' ?>">
  <td><?= (int)$o['id'] ?></td>
  <td><?= h($o['order_date']) ?></td>
  <td><?= h($o['items']) ?></td>
  <td>&#8369;<?= number_format($o['total'], 2) ?></td>
  <td>&#8369;<?= number_format($o['payment'], 2) ?></td>
  <td>&#8369;<?= number_format($o['change_amount'], 2) ?></td>
  <td><?= $cx ? 'Cancelled: ' . h($o['cancel_reason']) : h($o['status']) ?></td>
  <td>
  <?php if (!$cx && $o['is_today']): ?>
    <form method="post" onsubmit="return confirm('Cancel order #<?= (int)$o['id'] ?>?')">
      <input type="hidden" name="order_id" value="<?= (int)$o['id'] ?>">
      <select name="reason" required onchange="var t=this.form.other; t.hidden=this.value!=='Other'; t.required=!t.hidden;">
        <option value="">Choose reason</option>
        <?php foreach ($reasons as $r): ?><option><?= h($r) ?></option><?php endforeach; ?>
      </select>
      <input type="text" name="other" maxlength="200" placeholder="Type the reason" hidden>
      <button type="submit">Cancel order</button>
    </form>
  <?php endif; ?>
  </td>
</tr>
<?php endwhile; ?>
</table>
</div>
</main>
</body>
</html>