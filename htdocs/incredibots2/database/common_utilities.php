<?php

// /////////////////////////////////////////////////////////////////////
// UTILITY FUNCTIONS
// /////////////////////////////////////////////////////////////////////

function logmsg($type,$msg,$code=0,$db="") {
   global $LOG_ENABLE;
   global $LOG_PREFIX;
   global $TBL;
   global $REMOTE_ADDR;

   if ($type == "sql") {
      $query = "INSERT INTO $TBL[LOG] SET ip='$_SERVER[$REMOTE_ADDR]', entry=\"$msg\", code=$code";
      $result = querySQL($query,$db,"logmsg");

   } elseif ($LOG_ENABLE[$type]) {
      echo("$LOG_PREFIX[$type]$msg\n");
   }

   return 1;
}

function logmsgSimple($msg,$code=0,$service="") {
   global $REMOTE_ADDR;

   $query = "INSERT INTO $TBL[LOG] SET ip='$_SERVER[$REMOTE_ADDR]', entry=\"$msg\", code=$code";
   $result = querySQL($query,$db,"logmsg");

   return 1;
}

function querySQL($query,$db,$comment="") {
   global $LOG_CODE;

   if ($db == "") {
      die("ERROR$LOG_CODE[SQL_QUERY]");
   } else {
      $result = mysql_query($query,$db)
         or logmsg("sql","querySQL:  $comment",$LOG_CODE[SQL_QUERY],$db)
            and die("ERROR$LOG_CODE[SQL_QUERY]");

      return $result;
   }
}

function encode_ip($dotquad_ip)
{
	$ip_sep = explode('.', $dotquad_ip);
	return sprintf('%02x%02x%02x%02x', $ip_sep[0], $ip_sep[1], $ip_sep[2], $ip_sep[3]);
}

function decode_ip($int_ip)
{
	$hexipbang = explode('.', chunk_split($int_ip, 2, '.'));
	return hexdec($hexipbang[0]). '.' . hexdec($hexipbang[1]) . '.' . hexdec($hexipbang[2]) . '.' . hexdec($hexipbang[3]);
}

function randString($length = 8){  $str = "";  $possible = "0123456789abcdefghijklmnopqrstuvwxyz";   $i = 0;       while ($i < $length) {     $char = substr($possible, mt_rand(0, strlen($possible)-1), 1);    $str .= $char;    $i++;  }  return $str;}

function rebuild_qs($query_string,$db) {
   global $VALID_QS_ARGS;
   global $LOG_CODE;

   $qs = array();
   $pairs = explode("&", $query_string);
   foreach ($pairs as $assignment) {
      list($var,$val) = explode("=",$assignment);
      $qs[$var] = $val;

      if (array_search($var,$VALID_QS_ARGS) === false) {
         logmsg("sql","rebuild:  Argument = '$var'",$LOG_CODE[QS_ARG],$db);
         die("ERROR$LOG_CODE[QS_ARG]");
      }
   }
   return $qs;
}

function print_qs($qs) {
   printf("Query String Arguments:<BR>");
   foreach ($qs as $var=>$val) {
      printf("%-10s = %s<BR>\n", $var, $val);
   }
}

// /////////////////////////////////////////////////////////////////////
// GENERAL ACCESSORS
// /////////////////////////////////////////////////////////////////////


// /////////////////////////////////////////////////////////////////////
// BOOLEAN ACCESSORS
// /////////////////////////////////////////////////////////////////////
function hasSQLData($query,$db) {
   logmsg("d","Query String = $query<BR>\n");
   $result = querySQL($query,$db,"hasSQLData");
   return (mysql_num_rows($result) > 0);
}

function isValidTimestamp($timestamp) {
   // Right-pad timestamp with zeroes
   $timestamp = sprintf("%-014s", $timestamp);

   // Extract each value from date
   $year  = substr($timestamp,0,4);
   $month = substr($timestamp,4,2);
   $day   = substr($timestamp,6,2);
   $hour  = substr($timestamp,8,2);
   $min   = substr($timestamp,10,2);
   $sec   = substr($timestamp,12,2);

   // Determine equivalent date
   $expected = date("YmdHis",mktime($hour,$min,$sec,$month,$day,$year));

   return ($timestamp == $expected);
}

function isValidBannedIP($ip,$db) {
   global $TBL;
   logmsg("d","<I>Checking if IP exists...</I><BR>");

   $query  = "SELECT ip FROM $TBL[BANNED] WHERE ip=\"$ip\"";
   return (hasSQLData($query,$db));
}

function isValidProfanity($profanity,$db) {
   global $TBL;
   logmsg("d","<I>Checking if profanity exists...</I><BR>");

   $query  = "SELECT profanity FROM $TBL[PROFANITY] WHERE profanity=\"$profanity\"";
   return (hasSQLData($query,$db));
}

function isValidType($type_id,$db) {
   global $TBL;
   logmsg("d","<I>Checking if type exists...</I><BR>");

   $query  = "SELECT type_id FROM $TBL[TYPES] WHERE type_id=$type_id";
   return (hasSQLData($query,$db));
}

function isValidLevel($type_id,$level_id,$db) {
   global $TBL;
   logmsg("d","<I>Checking if type exists...</I><BR>");

   $query = sprintf("SHOW TABLE STATUS LIKE \"score_details_${type_id}_%05d\"", $level_id);
   return (hasSQLData($query,$db));
}

function isValidVersion($version,$db) {
   global $TBL;
   logmsg("d","<I>Checking if version exists...</I><BR>");

   $query  = "SELECT version FROM $TBL[VERSIONS] WHERE version=\"$version\"";
   return (hasSQLData($query,$db));
}

function isBanned($db) {
   global $TBL;
   global $REMOTE_ADDR;
   logmsg("d","<I>Checking if IP is banned...</I><BR>");

   $query  = "SELECT ip FROM $TBL[BANNED] WHERE ip=\"$_SERVER[$REMOTE_ADDR]\"";
   return (hasSQLData($query,$db));
}

function isBannedSimple($service) {
   global $REMOTE_ADDR;
   $ip = $_SERVER[$REMOTE_ADDR];
   logmsg("d","<I>Checking if IP is banned...</I><BR>");

   require_once ('Amazon/SimpleDB/Model/QueryRequest.php');
   $request = new Amazon_SimpleDB_Model_QueryRequest();   $request->setDomainName('banned');
   $request->setQueryExpression("['ip' = '$ip']");
   $result = invokeQuery($service, $request);
   $itemList = $result->getItemName();
   return (count($itemList) > 0);
}

function makeAscii($str) {
   $len = strlen($str);   for($i = 0; $i < $len; $i++){       $c = ord($str[$i]);       if($c > 128) {          $str[$i] = chr(35);       }   }
   return str_replace("'", "", $str);
}

function isNewUser($user,$db) {
   global $TBL;
   logmsg("d","<I>Checking if new user...</I><BR>");

   $query  = "SELECT username FROM $TBL[USERS] WHERE username LIKE BINARY \"$user\"";
   return !(hasSQLData($query,$db));
}

function isAdminUser($user) {
   global $NUM_ADMINS;
   global $ADMIN_USERS;
   for ($i = 0; $i < $NUM_ADMINS; $i++) {
      if (strcmp($user, $ADMIN_USERS[$i]) == 0) return true;
   }
   return false;
}

function validateUser($user, $pass, $db) {
   global $TBL;
   logmsg("d","<I>Validating user...</I><BR>");

   $query = "SELECT user_password FROM $TBL[USERS] WHERE username LIKE BINARY \"$user\"";
   $result = querySQL($query, $db, "util SELECT $TBL[USERS]");
   if (mysql_num_rows($result) > 0) {
      $row = mysql_fetch_array($result);
      $dbPassword = $row[0];
      if (strcmp($pass, $dbPassword) == 0) {
         return true;
      } else {
         return false;
      }
   } else {
      return false;
   }
}

function getNewUser($user,$db) {
   global $TBL;
   global $MAX_USER_LENGTH;
   global $MAX_USER_SUGGESTIONS;
   global $MAX_USER_INDEX_SIZE;

   $found = 0;
   $found_users = array();
   $size  = 1;

   logmsg("d","<I>Finding non-existent user...</I><BR>");

   while (($found < $MAX_USER_SUGGESTIONS) && ($size <= $MAX_USER_INDEX_SIZE)) {
      $current_max = $MAX_USER_LENGTH - $size;
      $index = rand(0,str_repeat(9,$size));
      $newuser = substr($user,0,$current_max) . "$index";

      if (array_search($newuser,$found_users) !== false) {
         logmsg("d","<I>Suggested user already suggested.  Increasing size to $size...</I><BR>");
         $size++;
      } else {
         $query = "SELECT username FROM $TBL[USERS] WHERE username=\"$newuser\"";
         if (!hasSQLData($query,$db)) {
            logmsg("s","$newuser");
            $found++;
            $found_users[$found] = $newuser;
         } else {
            $size++;
            logmsg("d","<I>Suggested user already exists.  Increasing size to $size...</I><BR>");
         }
      }
   }
}

function isValidUserLength($user) {
   global $MIN_USER_LENGTH;
   global $MAX_USER_LENGTH;
   logmsg("d","<I>Checking if valid user length...</I><BR>");

   // Check for string length
   if ((strlen($user) < $MIN_USER_LENGTH) || (strlen($user) > $MAX_USER_LENGTH)) {
      return false;
   } else {
      return true;
   }
}

function isValidUserCharacters($user) {
   global $MIN_USER_LENGTH;
   global $MAX_USER_LENGTH;
   logmsg("d","<I>Checking if valid user characters...</I><BR>");

   // Check for alphanumeric and space characters
   if (ereg('[^A-Za-z0-9 ]', $user)) {
      return false;
   } else {
      return true;
   }
}

function isProfaneUser($user,$db) {
   global $TBL;
   logmsg("d","<I>Checking if user contains profanity...</I><BR>");

   $query  = "SELECT profanity FROM $TBL[PROFANITY]";
   $result = querySQL($query,$db,"isProfaneUser SELECT $TBL[PROFANITY]");

   // Check user against each profane term
   while ($row = mysql_fetch_array($result)) {
      if (ereg(strtolower("$row[profanity]"),strtolower($user))) {
         return false;
      }
   }

   return true;
}

function isBeta($version,$db) {
   if (ereg("^0.", $version)) return true;
   return false;
}

function isV1OverallScoreBug($user,$type_id,$level_id,$score,$db) {
   global $TBL;
   global $LEVEL_OVERALL;
   
   if ($level_id != $LEVEL_OVERALL) return false;

   $queryV  = "SELECT version FROM $TBL[USERS] WHERE user=\"$user\"";
   $resultV = querySQL($queryV,$db,"isV1OverallScoreBug SELECT version");
   if (mysql_num_rows($resultV) > 0) {
      $row = mysql_fetch_array($resultV);
      if (!ereg("^1.00", $row[version])) return false;
   }

   // Check if score exists in regular set (and not submitting for regular set)
   $query0  = "SELECT score FROM score_details_0_overall WHERE user=\"$user\" AND score=$score";
   $result0 = querySQL($query0,$db,"isV1OverallScoreBug SELECT 0_overall");
   if ((mysql_num_rows($result0) != 0) && ($type_id != 0)) return true;

   // Check if score exists in advanced set (and not submitting for advanced set)
   $query1  = "SELECT score FROM score_details_1_overall WHERE user=\"$user\" AND score=$score";
   $result1 = querySQL($query1,$db,"isV1OverallScoreBug SELECT 1_overall");
   if ((mysql_num_rows($result1) != 0) && ($type_id != 1)) return true;

   // Check if score exists in kids set (and not submitting for kids set)
   $query2  = "SELECT score FROM score_details_2_overall WHERE user=\"$user\" AND score=$score";
   $result2 = querySQL($query2,$db,"isV1OverallScoreBug SELECT 2_overall");
   if ((mysql_num_rows($result2) != 0) && ($type_id != 2)) return true;

   return false;
}

?>

