<?php
$c = new mysqli("db", "root", "rootpass", "campus_bites");
if ($c->connect_error) { die("DB failed: " . $c->connect_error); }
$res = $c->query("SELECT * FROM food_items");
?>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>USTP Campus Bites - Menu</title>
<style>
body{font-family:Arial,sans-serif;background:#f4f4f4;margin:0;padding:20px}
h1{color:#1a1851}
table{border-collapse:collapse;width:100%;background:#fff}
th{background:#1a1851;color:#fcb315;padding:10px;text-align:left}
td{padding:10px;border-bottom:1px solid #ddd}
</style>
</head>
<body>
<h1>USTP Campus Bites - Menu</h1>
<table>
<tr>
<?php foreach ($res->fetch_fields() as $f) echo "<th>" . htmlspecialchars($f->name) . "</th>"; ?>
</tr>
<?php
while ($row = $res->fetch_assoc()) {
  echo "<tr>";
  foreach ($row as $v) echo "<td>" . htmlspecialchars((string)$v) . "</td>";
  echo "</tr>";
}
?>
</table>
</body>
</html>