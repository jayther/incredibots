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
 *  Generated: Wed Dec 17 20:45:22 PST 2008
 * 
 */

/**
 * Put Attributes  Sample
 */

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
 
/************************************************************************
 * Uncomment to try out Mock Service that simulates Amazon_SimpleDB
 * responses without calling Amazon_SimpleDB service.
 *
 * Responses are loaded from local XML files. You can tweak XML files to
 * experiment with various outputs during development
 *
 * XML files available under Amazon/SimpleDB/Mock tree
 *
 ***********************************************************************/
 // $service = new Amazon_SimpleDB_Mock();

/************************************************************************
 * Setup request parameters and uncomment invoke to try out 
 * sample for Put Attributes Action
 ***********************************************************************/

$request = new Amazon_SimpleDB_Model_GetAttributesRequest();
      $request->setDomainName('challenges2');      $request->setItemName("GunsRUs4a660329bac806.98334664");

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
         }

      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a1->withName('user')->withValue($user);      $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a2->withName('name')->withValue($name);      $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a3->withName('description')->withValue("$desc");      $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a4->withName('shared')->withValue($shared);      $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a5->withName('allowEdits')->withValue($edits);      $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a6->withName('featured')->withValue("1");
      $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a7->withName('view_count')->withValue($viewCount);
      $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a8->withName('edit_time')->withValue($editTime);
      $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a9->withName('creation_time')->withValue($createTime);
      $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a10->withName('rating')->withValue($rating);
      $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a11->withName('numRatings')->withValue($numRatings);
      $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a12->withName('inappropriateFlag')->withValue($inappropriate);
      $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a13->withName('invisible')->withValue($invisible);      $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13);      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $request->withDomainName('featuredchallenges2')->withItemName("GunsRUs4a660329bac806.98334664")->setAttribute($aList);
      invokePutAttributes($service, $request);



/*$request = new Amazon_SimpleDB_Model_PutAttributesRequest();
$a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();$a1->withName('robot')->withValue('bigboy1234a3c35f2b63985.54779469')->withReplace(true);
$aList = array($a1);
$request->withDomainName('scores2')->withItemName('bigboy1234a3c35f66b7428.77254529')->setAttribute($aList);
invokePutAttributes($service, $request);*/



function invokeGetAttributes(Amazon_SimpleDB_Interface $service, $request, $comment = "") 
{
   try {
      $response = $service->getAttributes($request);
      return ($response->getGetAttributesResult());
   } catch (Amazon_SimpleDB_Exception $ex) {
      return HandleException($ex, $comment, $service);
   }
}
                                        
/**
  * Put Attributes Action Sample
  * The PutAttributes operation creates or replaces attributes within an item. You specify new attributes
  * using a combination of the Attribute.X.Name and Attribute.X.Value parameters. You specify
  * the first attribute by the parameters Attribute.0.Name and Attribute.0.Value, the second
  * attribute by the parameters Attribute.1.Name and Attribute.1.Value, and so on.
  * Attributes are uniquely identified within an item by their name/value combination. For example, a single
  * item can have the attributes { "first_name", "first_value" } and { "first_name",
  * second_value" }. However, it cannot have two attribute instances where both the Attribute.X.Name and
  * Attribute.X.Value are the same.
  * Optionally, the requestor can supply the Replace parameter for each individual value. Setting this value
  * to true will cause the new attribute value to replace the existing attribute value(s). For example, if an
  * item has the attributes { 'a', '1' }, { 'b', '2'} and { 'b', '3' } and the requestor does a
  * PutAttributes of { 'b', '4' } with the Replace parameter set to true, the final attributes of the
  * item will be { 'a', '1' } and { 'b', '4' }, replacing the previous values of the 'b' attribute
  * with the new value.
  *   
  * @param Amazon_SimpleDB_Interface $service instance of Amazon_SimpleDB_Interface
  * @param mixed $request Amazon_SimpleDB_Model_PutAttributes or array of parameters
  */
  function invokePutAttributes(Amazon_SimpleDB_Interface $service, $request) 
  {
      try {
              $response = $service->putAttributes($request);
              
                echo ("Service Response\n");
                echo ("=============================================================================\n");

                echo("        PutAttributesResponse\n");
                if ($response->isSetResponseMetadata()) { 
                    echo("            ResponseMetadata\n");
                    $responseMetadata = $response->getResponseMetadata();
                    if ($responseMetadata->isSetRequestId()) 
                    {
                        echo("                RequestId\n");
                        echo("                    " . $responseMetadata->getRequestId() . "\n");
                    }
                    if ($responseMetadata->isSetBoxUsage()) 
                    {
                        echo("                BoxUsage\n");
                        echo("                    " . $responseMetadata->getBoxUsage() . "\n");
                    }
                } 

     } catch (Amazon_SimpleDB_Exception $ex) {
         echo("Caught Exception: " . $ex->getMessage() . "\n");
         echo("Response Status Code: " . $ex->getStatusCode() . "\n");
         echo("Error Code: " . $ex->getErrorCode() . "\n");
         echo("Error Type: " . $ex->getErrorType() . "\n");
         echo("Request ID: " . $ex->getRequestId() . "\n");
         echo("XML: " . $ex->getXML() . "\n");
     }
 }
                        