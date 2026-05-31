<?php
/** 
 *  PHP Version 5
 *
 *  @category    Amazon
 *  @package     Amazon_SimpleDB
 *  @copyright   Copyright 2008 Amazon Technologies, Inc.
 *  @link        http://aws.amazon.com
 *  @license     http://aws.amazon.com/apache2.0  Apache License, Version 2.0
 *  @version     2007-11-07
 */
/******************************************************************************* 
 *    __  _    _  ___ 
 *   (  )( \/\/ )/ __)
 *   /__\ \    / \__ \
 *  (_)(_) \/\/  (___/
 * 
 *  Amazon Simple DB PHP5 Library
 *  Generated: Thu Aug 28 06:20:51 PDT 2008
 * 
 */

set_include_path(get_include_path() . PATH_SEPARATOR . "/home/incredibots/htdocs/incredibots2/");
include_once ('.config.inc.php');

/************************************************************************
 * Instantiate Implementation of Amazon SimpleDB
 * 
 * AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY constants 
 * are defined in the .config.inc.php located in the same 
 * directory as this sample
 ***********************************************************************/
 $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, 
                                       AWS_SECRET_ACCESS_KEY);

$nextToken = "";
do {
$request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();$request->setDomainName('robots2');
$request->setMaxNumberOfItems(250);
if ($nextToken != "") $request->setNextToken($nextToken);
$request->setQueryExpression("['featured' = '1']");
$result = invokeQueryWithAttributes($service, $request);
$itemList = $result->getItem();
if ($result->isSetNextToken()) $nextToken = $result->getNextToken();
else $nextToken = "";
foreach ($itemList as $item) {
   $id = $item->getName();
   $aList = $item->getAttribute();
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
      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a1->withName('user')->withValue($user)->withReplace(true);      $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a2->withName('name')->withValue($name)->withReplace(true);      $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a3->withName('description')->withValue("$desc")->withReplace(true);      $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a4->withName('shared')->withValue($shared)->withReplace(true);      $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a5->withName('allowEdits')->withValue($edits)->withReplace(true);      $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a6->withName('featured')->withValue("1")->withReplace(true);
      $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a7->withName('view_count')->withValue($viewCount)->withReplace(true);
      $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a8->withName('edit_time')->withValue($editTime)->withReplace(true);
      $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a9->withName('creation_time')->withValue($createTime)->withReplace(true);
      $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a10->withName('rating')->withValue($rating)->withReplace(true);
      $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a11->withName('numRatings')->withValue($numRatings)->withReplace(true);
      $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a12->withName('inappropriateFlag')->withValue($inappropriate)->withReplace(true);
      $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a13->withName('prop')->withValue($prop)->withReplace(true);
      $a14 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a14->withName('invisible')->withValue($invisible)->withReplace(true);      $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13, $a14);      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $request->withDomainName('featuredrobots2')->withItemName($id)->setAttribute($aList);
      invokePutAttributes($service, $request);
}
} while ($nextToken != "");


$nextToken = "";
do {
$request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();$request->setDomainName('replays2');
$request->setMaxNumberOfItems(250);
if ($nextToken != "") $request->setNextToken($nextToken);
$request->setQueryExpression("['featured' = '1']");
$result = invokeQueryWithAttributes($service, $request);
$itemList = $result->getItem();
if ($result->isSetNextToken()) $nextToken = $result->getNextToken();
else $nextToken = "";
foreach ($itemList as $item) {
   $id = $item->getName();
   $aList = $item->getAttribute();
   foreach ($aList as $a) {
            if ($a->getName() == "name") $name = $a->GetValue();
            if ($a->getName() == "description") $desc = $a->GetValue();
            if ($a->getName() == "user") $user = $a->GetValue();
            if ($a->getName() == "shared") $shared = $a->GetValue();
            if ($a->getName() == "view_count") $viewCount = $a->GetValue();
            if ($a->getName() == "creation_time") $createTime = $a->GetValue();
            if ($a->getName() == "edit_time") $editTime = $a->GetValue();
            if ($a->getName() == "rating") $rating = $a->GetValue();
            if ($a->getName() == "numRatings") $numRatings = $a->GetValue();
            if ($a->getName() == "inappropriateFlag") $inappropriate = $a->GetValue();
            if ($a->getName() == "invisible") $invisible = $a->GetValue();
   }
      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a1->withName('user')->withValue($user)->withReplace(true);      $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a2->withName('name')->withValue($name)->withReplace(true);      $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a3->withName('description')->withValue("$desc")->withReplace(true);      $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a4->withName('shared')->withValue($shared)->withReplace(true);      $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a5->withName('featured')->withValue("1")->withReplace(true);
      $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a6->withName('view_count')->withValue($viewCount)->withReplace(true);
      $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a7->withName('edit_time')->withValue($editTime)->withReplace(true);
      $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a8->withName('creation_time')->withValue($createTime)->withReplace(true);
      $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a9->withName('rating')->withValue($rating)->withReplace(true);
      $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a10->withName('numRatings')->withValue($numRatings)->withReplace(true);
      $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a11->withName('inappropriateFlag')->withValue($inappropriate)->withReplace(true);
      $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a12->withName('invisible')->withValue($invisible)->withReplace(true);      $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12);      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $request->withDomainName('featuredreplays2')->withItemName($id)->setAttribute($aList);
      invokePutAttributes($service, $request);
}
} while ($nextToken != "");


$nextToken = "";
do {
$request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();$request->setDomainName('challenges2');
$request->setMaxNumberOfItems(250);
if ($nextToken != "") $request->setNextToken($nextToken);
$request->setQueryExpression("['featured' = '1']");
$result = invokeQueryWithAttributes($service, $request);
$itemList = $result->getItem();
if ($result->isSetNextToken()) $nextToken = $result->getNextToken();
else $nextToken = "";
foreach ($itemList as $item) {
   $id = $item->getName();
   $aList = $item->getAttribute();
   foreach ($aList as $a) {
            if ($a->getName() == "name") $name = $a->GetValue();
            if ($a->getName() == "description") $desc = $a->GetValue();
            if ($a->getName() == "user") $user = $a->GetValue();
            if ($a->getName() == "shared") $shared = $a->GetValue();
            if ($a->getName() == "view_count") $viewCount = $a->GetValue();
            if ($a->getName() == "creation_time") $createTime = $a->GetValue();
            if ($a->getName() == "edit_time") $editTime = $a->GetValue();
            if ($a->getName() == "rating") $rating = $a->GetValue();
            if ($a->getName() == "numRatings") $numRatings = $a->GetValue();
            if ($a->getName() == "inappropriateFlag") $inappropriate = $a->GetValue();
            if ($a->getName() == "invisible") $invisible = $a->GetValue();
   }
      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a1->withName('user')->withValue($user)->withReplace(true);      $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a2->withName('name')->withValue($name)->withReplace(true);      $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a3->withName('description')->withValue("$desc")->withReplace(true);      $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a4->withName('shared')->withValue($shared)->withReplace(true);      $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a5->withName('featured')->withValue("1")->withReplace(true);
      $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a6->withName('view_count')->withValue($viewCount)->withReplace(true);
      $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a7->withName('edit_time')->withValue($editTime)->withReplace(true);
      $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a8->withName('creation_time')->withValue($createTime)->withReplace(true);
      $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a9->withName('rating')->withValue($rating)->withReplace(true);
      $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a10->withName('numRatings')->withValue($numRatings)->withReplace(true);
      $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a11->withName('inappropriateFlag')->withValue($inappropriate)->withReplace(true);
      $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a12->withName('invisible')->withValue($invisible)->withReplace(true);      $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12);      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $request->withDomainName('featuredchallenges2')->withItemName($id)->setAttribute($aList);
      invokePutAttributes($service, $request);
}
} while ($nextToken != "");


  function invokeQueryWithAttributes(Amazon_SimpleDB_Interface $service, $request) 
  {
      try {
              $response = $service->queryWithAttributes($request);
              return $response->getQueryWithAttributesResult();
     } catch (Amazon_SimpleDB_Exception $ex) {
         echo("Caught Exception: " . $ex->getMessage() . "\n");
         echo("Response Status Code: " . $ex->getStatusCode() . "\n");
         echo("Error Code: " . $ex->getErrorCode() . "\n");
         echo("Error Type: " . $ex->getErrorType() . "\n");
         echo("Request ID: " . $ex->getRequestId() . "\n");
         echo("XML: " . $ex->getXML() . "\n");
     }
 }
    
  function invokePutAttributes(Amazon_SimpleDB_Interface $service, $request) 
  {
      try {
              return $service->putAttributes($request);
     } catch (Amazon_SimpleDB_Exception $ex) {
         echo("Caught Exception: " . $ex->getMessage() . "\n");
         echo("Response Status Code: " . $ex->getStatusCode() . "\n");
         echo("Error Code: " . $ex->getErrorCode() . "\n");
         echo("Error Type: " . $ex->getErrorType() . "\n");
         echo("Request ID: " . $ex->getRequestId() . "\n");
         echo("XML: " . $ex->getXML() . "\n");
     }
 }
