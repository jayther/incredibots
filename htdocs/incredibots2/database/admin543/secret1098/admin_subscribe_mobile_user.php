<?php 
   if ($_REQUEST['type'] == "billing_success" || $_REQUEST['type'] == "billing_status_update") {
      if ($_REQUEST['clientref'] != "") {
         if ($_REQUEST['user'] == "MO096512" && $_REQUEST['pass'] == "mp8kfgtlb0tctrt9") {
            echo("OK $_REQUEST[user_id]/$_REQUEST[request_id]");

            $user = urldecode($_REQUEST['clientref']);
            $user = str_replace("_", " ", $user);
            if ($db == "") {
               $db = mysql_connect('ec2-75-101-208-106.compute-1.amazonaws.com:3306','incredibot','12Incredibots!@');
               mysql_select_db('IncredibotsData_live',$db);
            }
            $query = "UPDATE phpbb_users SET subscription_expiry=ADDDATE(ADDDATE(NOW(), INTERVAL 6 MONTH), INTERVAL 1 DAY) WHERE username LIKE BINARY \"$user\"";
            mysql_query($query,$db);
         } else {
            echo("ERROR auth_failed credentials incorrect");
         }
      } else {
         echo("ERROR field_missing clientref field is not set");
      }
   }
?>