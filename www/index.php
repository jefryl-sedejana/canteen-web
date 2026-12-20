<?php
$c = new mysqli("db", "root", "rootpass", "campus_bites");
echo "<h1>USTP Campus Bites is online!</h1>";
if ($c->connect_error) {
  echo "DB failed: " . $c->connect_error;
} else {
  $r = $c->query("SELECT COUNT(*) AS n FROM food_items")->fetch_assoc();
  echo "Database connected! Food items: " . $r['n'];
}