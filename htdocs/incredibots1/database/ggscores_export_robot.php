<?php
   $ip = $_SERVER[$REMOTE_ADDR];
   $id = $qs[id];

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   ## Init S3 service
   require_once('Amazon/S3.php');
   if ($s3 == "") {
      $s3 = new S3(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   $response = $s3->getObject('incredibots2robots', "$id");
   $data = $response->body;
   if (strlen($data) != 0) {
      die(" 1");
   }

   $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
   $request->setDomainName('robots');
   $request->setItemName($id);
   $result = invokeGetAttributes($service, $request);
   $aList = $result->getAttribute();
   if (count($aList) == 0) {
      die(" ERROR$LOG_CODE[ROBOT_NO_EXIST]");
   }

   $user = "";
   $name = "";
   $description = "";
   $shared = "";
   $allowEdits = "";
   $thread_id = "";
   $view_count = "";
   $edit_time = "";
   $creation_time = "";
   $rating = "";
   $numRatings = "";
   $reported = "";
   $inappropriateFlag = "";
   $prop = "";
   $invisible = "";
   foreach ($aList as $a) {
      if ($a->getName() == 'user') $user = $a->GetValue();
      if ($a->getName() == 'name') $name = $a->GetValue();
      if ($a->getName() == 'description') $description = $a->GetValue();
      if ($a->getName() == 'shared') $shared = $a->GetValue();
      if ($a->getName() == 'allowEdits') $allowEdits = $a->GetValue();
      if ($a->getName() == 'thread_id') $thread_id =$a->GetValue();
      if ($a->getName() == 'view_count') $view_count = $a->GetValue();
      if ($a->getName() == 'edit_time') $edit_time = $a->GetValue();
      if ($a->getName() == 'creation_time') $creation_time = $a->GetValue();
      if ($a->getName() == 'rating') $rating = $a->GetValue();
      if ($a->getName() == 'numRatings') $numRatings = $a->GetValue();
      if ($a->getName() == 'reported') $reported = $a->GetValue();
      if ($a->getName() == 'inappropriateFlag') $inappropriateFlag = $a->GetValue();
      if ($a->getName() == 'prop') $prop = $a->GetValue();
      if ($a->getName() == 'invisible') $invisible = $a->GetValue();
   }
   $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a1->withName('user')->withValue("$user");   $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a2->withName('name')->withValue("$name");   $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a3->withName('description')->withValue("$description");   $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a4->withName('numReplays')->withValue("0");   $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a5->withName('shared')->withValue("$shared");   $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a6->withName('allowEdits')->withValue("$allowEdits");   $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a7->withName('featured')->withValue("0");
   $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a8->withName('thread_id')->withValue("$thread_id");
   $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a9->withName('view_count')->withValue("$view_count");
   $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a10->withName('edit_time')->withValue("$edit_time");
   $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a11->withName('creation_time')->withValue("$creation_time");
   $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a12->withName('rating')->withValue("$rating");
   $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a13->withName('numRatings')->withValue("$numRatings");
   $a14 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a14->withName('reported')->withValue("0");
   $a15 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a15->withName('inappropriateFlag')->withValue("$inappropriateFlag");
   $a16 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a16->withName('prop')->withValue("$prop");
   $a17 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a17->withName('invisible')->withValue("$invisible");
   $a18 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a18->withName('challenge')->withValue("");   $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13, $a14, $a15, $a16, $a17, $a18);

   $request = new Amazon_SimpleDB_Model_PutAttributesRequest();
   $request->withDomainName('robots2')->withItemName($id)->setAttribute($aList);
   invokePutAttributes($service, $request);

   $response = $s3->getObject('incredibotsrobots', "$id");
   $data = $response->body;
   $s3->putObject($data, 'incredibots2robots', "$id", S3::ACL_PUBLIC_READ);
   echo("0");
?>
