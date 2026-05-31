<?php
   $ip      = $_SERVER[$REMOTE_ADDR];
   $challengeID = $qs[id];
   $rating  = intval($qs[rating]);

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once ('Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once ('Amazon/SimpleDB/Model/GetAttributesRequest.php');
   require_once ('Amazon/SimpleDB/Model/PutAttributesRequest.php');

   $request = new Amazon_SimpleDB_Model_QueryRequest();
   $request->setDomainName('ratings_by_ip2');
   $request->setMaxNumberOfItems(1);
   $request->setQueryExpression("['ip' = '$ip'] intersection ['id' = '$challengeID']");
   $result = invokeQuery($service, $request);
   $itemList = $result->getItemName();
   if (count($itemList) == 1) {
      die("1");
   }

   $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
   $request->setDomainName('challenges2');
   $request->setItemName($challengeID);
   $result = invokeGetAttributes($service, $request);
   $aList = $result->getAttribute();
   if (count($aList) == 0) {
      die(" ERROR$LOG_CODE[CHALLENGE_NO_EXIST]");
   }
   foreach ($aList as $a) {
      if ($a->getName() == 'rating') $oldRating = floatval($a->GetValue());
      if ($a->getName() == 'numRatings') $oldNumRatings = intval($a->GetValue());
   }

   $numRatings = $oldNumRatings + 1;
   $rating = ($oldRating * $oldNumRatings + $rating) / $numRatings;

   $request = new Amazon_SimpleDB_Model_PutAttributesRequest();   $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();
   if ($rating == 10) $a1->withName('rating')->withValue("$rating")->withReplace(true);
   else $a1->withName('rating')->withValue("0$rating")->withReplace(true);
   $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a2->withName('numRatings')->withValue(str_pad("$numRatings", 10, "0", STR_PAD_LEFT))->withReplace(true);
   $aList = array($a1, $a2);
   $request->withDomainName('challenges2')->withItemName($challengeID)->setAttribute($aList);
   invokePutAttributes($service, $request);

   $request = new Amazon_SimpleDB_Model_PutAttributesRequest();   $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();
   $a1->withName('ip')->withValue("$ip")->withReplace(true);
   $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();   $a2->withName('id')->withValue("$challengeID")->withReplace(true);
   $aList = array($a1, $a2);
   $request->withDomainName('ratings_by_ip2')->withItemName(GenerateID(""))->setAttribute($aList);
   invokePutAttributes($service, $request);

   echo "1";
?>
