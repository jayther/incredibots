<?php include "../../common.php" ?>

<?php
   ## Open database
   if ($db == "") {
      $db = mysql_connect($DATABASE_SERVER,$DATABASE_USER,$DATABASE_PASS);
      mysql_select_db($DATABASE,$db);
   }

   if ($_POST['Username'] != "") {
      $user = urldecode($_POST['Username']);
      $query = "UPDATE phpbb_users SET subscription_expiry=ADDDATE(ADDDATE(NOW(), INTERVAL 6 MONTH), INTERVAL 1 DAY) WHERE username LIKE BINARY \"$user\"";
      $result = querySQL($query,$db,"adminSubscribeUser UPDATE users");
   }
?>
