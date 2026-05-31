<?php
   $ip       = $_SERVER[$REMOTE_ADDR];
   $id       = $qs[id];
   $user     = urldecode($qs[user]);
   $password = $qs[password];

   ## Init S3 service
   require_once('Amazon/S3.php');
   if ($s3 == "") {
      $s3 = new S3(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once('Amazon/SimpleDB/Model/GetAttributesRequest.php');
   require_once('Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once('Amazon/SimpleDB/Model/PutAttributesRequest.php');

   if (isBannedSimple($service)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","challengedownload:  ($user,$type_id)  ip = $ip",$LOG_CODE[IP_BANNED],$db);
   } else {
      $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
      $request->setDomainName('challenges2');
      $request->setItemName($id);
      $result = invokeGetAttributes($service, $request);
      $aList = $result->getAttribute();

      if (count($aList) == 0) die(" ERROR$LOG_CODE[CHALLENGE_NO_EXIST]");

      foreach ($aList as $a) {
         if ($a->getName() == 'user') $robotUser = $a->GetValue();
         if ($a->getName() == 'shared') $shared = $a->GetValue();
         if ($a->getName() == 'allowEdits') $allowEdits = $a->GetValue();
         if ($a->getName() == 'view_count') $views = intval($a->GetValue());
      }
      if ($robotUser == $user) $allowEdits = '1';
      if ($shared == '1' || $robotUser == $user) {
         $views++;
         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a->withName('view_count')->withValue(str_pad("$views", 10, "0", STR_PAD_LEFT))->withReplace(true);
         $request->withDomainName('challenges2')->withItemName($id)->withAttribute($a);
         invokePutAttributes($service, $request);

         echo("$allowEdits");
         $response = $s3->getObject('incredibots2challenges', "$id");
         $data = $response->body;
         echo("$data");
      } else {
         echo("ERROR$LOG_CODE[PERMISSION]"); 
      }
   }

?>
