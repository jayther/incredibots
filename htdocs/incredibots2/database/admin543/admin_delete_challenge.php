<?php include "../common.php" ?>

<?php

   set_include_path(get_include_path() . PATH_SEPARATOR . "../");

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once ('../Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once ('../Amazon/SimpleDB/Model/PutAttributesRequest.php');

   if ($_SERVER[QUERY_STRING] != "") {
      $qs = explode('=', $_SERVER[QUERY_STRING]);
      $encryptedID = $qs[1];
      $challengeID = simple_decrypt($encryptedID);

      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a->withName('inappropriateFlag')->withValue("1")->withReplace(true);
      $request->withDomainName('challenges2')->withItemName($challengeID)->withAttribute($a);
      invokePutAttributes($service, $request);
      echo("The specified challenge has been deleted.");
   }
?>
