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
      logmsg("sql","addUser:  ($user,$version)  ip = $ip",$LOG_CODE[IP_BANNED],$db);

   } elseif (!isNewUser($user,$db) || $user == $PUBLIC_USER) {
      echo("ERROR$LOG_CODE[USER_EXISTS]");
      #getNewUser($user,$db);
#      logmsg("sql","addUser:  ($user,$version)",$LOG_CODE[USER_EXISTS],$db);

   } elseif (!isValidUserLength($user)) {
      echo("ERROR$LOG_CODE[USER_LENGTH]");
      logmsg("sql","addUser:  ($user,$version)",$LOG_CODE[USER_LENGTH],$db);

   } elseif (!isValidUserCharacters($user)) {
      echo("ERROR$LOG_CODE[USER_CHARS]");
      logmsg("sql","adduser:  ($user,$version)",$LOG_CODE[USER_CHARS],$db);

      // Suggest same name with all non-alphanumerics removed
      #$suggest = preg_replace("/[^A-Za-z0-9]/","",$user);
      #if ($suggest != "") { printf("SUGGESTIONS:  $suggest\n"); }

   } elseif (!isProfaneUser($user,$db)) {
      echo("ERROR$LOG_CODE[USER_PROFANE]");
      logmsg("sql","adduser:  ($user,$version)",$LOG_CODE[USER_PROFANE],$db);

   } else {
      $query = "SELECT MAX(user_id) AS total FROM $TBL[USERS]";
      $result = querySQL($query,$db,"adduser SELECT USERID $TBL[USERS]");
      $row = mysql_fetch_array($result);
      $userID = $row['total'] + 1;

      $query = "INSERT INTO $TBL[USERS] SET user_id=$userID,username=\"$user\",user_password=\"$password\",user_ip=\"$ip\",user_regdate=" . time();
      $result = querySQL($query,$db,"adduser INSERT $TBL[USERS]");

      $ip = encode_ip($ip);
      $sessID = md5(randString());
      $query = "SELECT * FROM phpbb_banlist WHERE ban_ip = '$ip'";
      $result = querySQL($query,$db,"adduser SELECT banlist");
      if (mysql_num_rows($result) == 0) {
         $query = "INSERT INTO phpbb_sessions (session_id, session_user_id, session_start, session_time, session_ip, session_logged_in, session_admin) VALUES ('$sessID', $userID, " . time() . ", " . time() . ", '$ip', 1, 0)";
         $result = querySQL($query,$db,"adduser INSERT session");
      }
      
      echo("user: $user password: $password session: $sessID");
   }
?>
