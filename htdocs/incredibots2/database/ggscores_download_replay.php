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
   require_once('Amazon/SimpleDB/Model/QueryWithAttributesRequest.php');

   if (isBannedSimple($service)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","scoredownload:  ($user,$type_id)  ip = $ip",$LOG_CODE[IP_BANNED],$db);
   } else {
      $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
      $request->setDomainName('replays2');
      $request->setItemName($id);
      $result = invokeGetAttributes($service, $request);
      $aList = $result->getAttribute();
      if (count($aList) == 0) {
         die("ERROR$LOG_CODE[REPLAY_NO_EXIST]");
      }
      foreach ($aList as $a) {
         if ($a->getName() == 'user') $replayUser = $a->GetValue();
         if ($a->getName() == 'shared') $shared = $a->GetValue();
         if ($a->getName() == 'robot') $robotID = $a->GetValue();
         if ($a->getName() == 'view_count') $views = intval($a->GetValue());
      }

      if ($shared == '1' || $replayUser == $user) {
         $views++;
         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a->withName('view_count')->withValue(str_pad("$views", 10, "0", STR_PAD_LEFT))->withReplace(true);
         $request->withDomainName('replays2')->withItemName($id)->withAttribute($a);
         invokePutAttributes($service, $request);

         $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();         $request->setDomainName('scores2');
         $request->setQueryExpression("['replay' = '$id']");
         $result = invokeQueryWithAttributes($service, $request);
         $itemList = $result->getItem();
         if (count($itemList) > 0) {
            $row = $itemList[0];
            $scoreID = $row->getName();
            $aList = $row->getAttribute();
            foreach ($aList as $a) {
               if ($a->getName() == "view_count") $views = intval($a->GetValue());
            }
            $views++;
            $request = new Amazon_SimpleDB_Model_PutAttributesRequest();            $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a->withName('view_count')->withValue(str_pad("$views", 10, "0", STR_PAD_LEFT))->withReplace(true);
            $request->withDomainName('scores2')->withItemName($scoreID)->withAttribute($a);
            invokePutAttributes($service, $request);
         }

         $response = $s3->getObject('incredibots2replays', "$id");
         $data = $response->body;
         $response = $s3->getObject('incredibots2robots', "$robotID");
         $robotData = $response->body;
         echo strlen($data) . "\n\n\n\n\n$data$robotData";
      } else {
         echo("ERROR$LOG_CODE[PERMISSION]"); 
      }
   }

?>
