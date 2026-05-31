<?php
   ## Open database
   if ($db == "") {
      $db = mysql_connect($DATABASE_SERVER,$DATABASE_USER,$DATABASE_PASS);
      mysql_select_db($DATABASE,$db);
   }

   $ip       = $_SERVER[$REMOTE_ADDR];
   $id       = $qs[id];
   $user     = mysql_real_escape_string(urldecode($qs[user]));
   $password = mysql_real_escape_string($qs[password]);

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once ('Amazon/SimpleDB/Model/GetAttributesRequest.php');
   require_once ('Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once ('Amazon/SimpleDB/Model/PutAttributesRequest.php');

   if (isBanned($db)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","robotdelete:  ($user,$password)  ip = $ip",$LOG_CODE[IP_BANNED],$db);

   } else if ($user == $PUBLIC_USER) {
      echo("ERROR$LOG_CODE[PERMISSION]");
      logmsg("sql","robotdelete:  ($user,$password)  ip = $ip",$LOG_CODE[PERMISSION],$db);
   } else if (!validateUser($user,$password,$db)) {
      echo("ERROR$LOG_CODE[PASSWORD_MISMATCH]");
      logmsg("sql","robotdelete:  ($user,$password)  ip = $ip",$LOG_CODE[PASSWORD_MISMATCH],$db);
   } else {
      $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
      $request->setDomainName('challenges2');
      $request->setItemName($id);
      $result = invokeGetAttributes($service, $request);
      $aList = $result->getAttribute();
      foreach ($aList as $a) {
         if ($a->getName() == 'user') $robotUser = $a->GetValue();
      }
      if (count($aList) == 0) {
         die(" ERROR$LOG_CODE[CHALLENGE_NO_EXIST]");
      }

      if ($user != $robotUser && !isAdminUser($user)) {
         echo("ERROR$LOG_CODE[PERMISSION]");
      } else {
         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('name')->withValue($DEFAULT_CHALLENGE_NAME)->withReplace(true);
         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('invisible')->withValue('1')->withReplace(true);
         $aList = array($a1, $a2);
         $request->withDomainName('challenges2')->withItemName($id)->setAttribute($aList);
         invokePutAttributes($service, $request);
         echo "0";
      }
   }

?>
