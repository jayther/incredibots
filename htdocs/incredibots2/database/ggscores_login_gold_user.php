<?php
   ## Open database
   if ($db == "") {
      $db = mysql_connect($DATABASE_SERVER,$DATABASE_USER,$DATABASE_PASS);
      mysql_select_db($DATABASE,$db);
   }

   $user    = mysql_real_escape_string(urldecode($qs[user]));
   $password= mysql_real_escape_string($qs[password]);
   $ip      = $_SERVER[$REMOTE_ADDR];

   if (isBanned($db)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","loginUser:  ($user,$version)  ip = $ip",$LOG_CODE[IP_BANNED],$db);
   } else {
      $query = "SELECT user_id, user_password, subscription_expiry FROM $TBL[USERS] WHERE username LIKE BINARY \"$user\"";
      $result = querySQL($query,$db,"loginuser SELECT $TBL[USERS]");

      if (mysql_num_rows($result) > 0) {
         $row = mysql_fetch_array($result);
         $userID = $row[0];
	 $dbPassword = $row[1];
         $subDate = strtotime($row[2]);
         if (strcmp($password, $dbPassword) == 0) {
            if ($subDate > time()) {
                $ip = encode_ip($ip);
               $sessID = md5(randString());
               $query = "SELECT * FROM phpbb_banlist WHERE ban_ip = '$ip'";
               $result = querySQL($query,$db,"loginuser SELECT banlist");
               if (mysql_num_rows($result) == 0) {
                  $query = "INSERT INTO phpbb_sessions (session_id, session_user_id, session_start, session_time, session_ip, session_logged_in, session_admin) VALUES ('$sessID', $userID, " . time() . ", " . time() . ", '$ip', 1, 0)";
                  $result = querySQL($query,$db,"loginuser INSERT session");
               }
               echo("user: $user password: $password session: $sessID");
            } else if ($subDate > 630720000) {
               echo("ERROR$LOG_CODE[SUBSCRIPTION_EXPIRED]");
            } else {
               echo("ERROR$LOG_CODE[NO_SUBSCRIPTION]");
            }
         } else {
            echo("ERROR$LOG_CODE[WRONG_PASSWORD]");
         }
      } else {
         echo("ERROR$LOG_CODE[USER_NO_EXIST]");
      }
   }
?>
