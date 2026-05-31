<?php include "../common.php" ?>

<?php

   set_include_path(get_include_path() . PATH_SEPARATOR . "../");

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   ## Open database
   if ($db == "") {
      $db = mysql_connect($DATABASE_SERVER,$DATABASE_USER,$DATABASE_PASS);
      mysql_select_db($DATABASE,$db);
   }

   require_once ('../Amazon/SimpleDB/Model/GetAttributesRequest.php');
   require_once ('../Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once ('../Amazon/SimpleDB/Model/PutAttributesRequest.php');

   if ($_SERVER[QUERY_STRING] != "") {
      $qs = explode('=', $_SERVER[QUERY_STRING]);
      $encryptedID = $qs[1];
      $challengeID = simple_decrypt($encryptedID);

      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a->withName('inappropriateFlag')->withValue("1")->withReplace(true);
      $request->withDomainName('challenges2')->withItemName($challengeID)->withAttribute($a);
      invokePutAttributes($service, $request);

      $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
      $request->setDomainName('challenges2');
      $request->setItemName($challengeID);
      $result = invokeGetAttributes($service, $request);
      $aList = $result->getAttribute();
      foreach ($aList as $a) {
         if ($a->getName() == 'user') $user = $a->GetValue();
      }

      $query = "UPDATE phpbb_users SET inappropriateFlag=1 WHERE username LIKE BINARY \"$user\"";
      $result = querySQL($query,$db,"adminChallengeDelete UPDATE users");
      echo("The specified challenge has been deleted, and the user has been banned from saving things publicly.");
   }
?>
