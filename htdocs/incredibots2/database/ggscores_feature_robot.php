<?php
   $ip       = $_SERVER[$REMOTE_ADDR];
   $robotID  = $qs[id];
   $featured = $qs[featured];

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once ('Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once ('Amazon/SimpleDB/Model/PutAttributesRequest.php');
   require_once ('Amazon/SimpleDB/Model/GetAttributesRequest.php');
   require_once ('Amazon/SimpleDB/Model/DeleteAttributesRequest.php');

   $request = new Amazon_SimpleDB_Model_PutAttributesRequest();   $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a->withName('featured')->withValue("$featured")->withReplace(true);
   $request->withDomainName('robots2')->withItemName($robotID)->withAttribute($a);
   invokePutAttributes($service, $request);

   if ($featured == 1) {
      $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
      $request->setDomainName('robots2');      $request->setItemName($robotID);

      $result = invokeGetAttributes($service, $request);
      $aList = $result->getAttribute();
      foreach ($aList as $a) {
            if ($a->getName() == "name") $name = $a->GetValue();
            if ($a->getName() == "description") $desc = $a->GetValue();
            if ($a->getName() == "user") $user = $a->GetValue();
            if ($a->getName() == "allowEdits") $edits = $a->GetValue();
            if ($a->getName() == "shared") $shared = $a->GetValue();
            if ($a->getName() == "view_count") $viewCount = $a->GetValue();
            if ($a->getName() == "creation_time") $createTime = $a->GetValue();
            if ($a->getName() == "edit_time") $editTime = $a->GetValue();
            if ($a->getName() == "rating") $rating = $a->GetValue();
            if ($a->getName() == "numRatings") $numRatings = $a->GetValue();
            if ($a->getName() == "inappropriateFlag") $inappropriate = $a->GetValue();
            if ($a->getName() == "invisible") $invisible = $a->GetValue();
            if ($a->getName() == "prop") $prop = $a->GetValue();
         }

      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a1->withName('user')->withValue($user);      $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a2->withName('name')->withValue($name);      $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a3->withName('description')->withValue("$desc");      $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a4->withName('shared')->withValue($shared);      $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a5->withName('allowEdits')->withValue($edits);      $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a6->withName('featured')->withValue("1");
      $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a7->withName('view_count')->withValue($viewCount);
      $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a8->withName('edit_time')->withValue($editTime);
      $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a9->withName('creation_time')->withValue($createTime);
      $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a10->withName('rating')->withValue($rating);
      $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a11->withName('numRatings')->withValue($numRatings);
      $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a12->withName('inappropriateFlag')->withValue($inappropriate);
      $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a13->withName('prop')->withValue($prop);
      $a14 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a14->withName('invisible')->withValue($invisible);      $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13, $a14);      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $request->withDomainName('featuredrobots2')->withItemName($robotID)->setAttribute($aList);
      invokePutAttributes($service, $request);
   } else {
      $request = new Amazon_SimpleDB_Model_DeleteAttributesRequest();
      $request->setDomainName('featuredrobots2');      $request->setItemName($robotID);
      $result = invokeDeleteAttributes($service, $request);
   }

   echo "1";
?>
