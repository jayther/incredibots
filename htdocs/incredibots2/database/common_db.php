<?php

///////////////////////////////////////////////////////////////////////
// UTILITY FUNCTIONS
///////////////////////////////////////////////////////////////////////

function GenerateID($user)
{
   $spaceIndex = strpos($user, " ");
   if ($spaceIndex === false) {
      return uniqid($user, true);
   } else {
      return uniqid(substr($user, 0, $spaceIndex), true);
   }
}

function CurrentTime()
{
   return strftime("%Y-%m-%dT%T");
}

function invokePutAttributes(Amazon_SimpleDB_Interface $service, $request, $comment = "") 
{
   try {
      return ($service->putAttributes($request));
   } catch (Amazon_SimpleDB_Exception $ex) {
      return HandleException($ex, $comment, $service);
   }
}

function invokeGetAttributes(Amazon_SimpleDB_Interface $service, $request, $comment = "") 
{
   try {
      $response = $service->getAttributes($request);
      return ($response->getGetAttributesResult());
   } catch (Amazon_SimpleDB_Exception $ex) {
      return HandleException($ex, $comment, $service);
   }
}

function invokeDeleteAttributes(Amazon_SimpleDB_Interface $service, $request, $comment = "") 
{
   try {
      return ($service->deleteAttributes($request));
   } catch(Amazon_SimpleDB_Exception $ex) {
      return HandleException($ex, $comment, $service);
   }
}

function invokeQuery(Amazon_SimpleDB_Interface $service, $request, $comment = "") 
{
   try {
      $response = $service->query($request);
      return ($response->getQueryResult());
   } catch (Amazon_SimpleDB_Exception $ex) {
      return HandleException($ex, $comment, $service);
   }
}

function invokeQueryWithAttributes(Amazon_SimpleDB_Interface $service, $request, $comment = "") 
{
   try {
      $response = $service->queryWithAttributes($request);
      return ($response->getQueryWithAttributesResult());
   } catch (Amazon_SimpleDB_Exception $ex) {
      return HandleException($ex, $comment, $service);
   }
}

function invokeSelect(Amazon_SimpleDB_Interface $service, $request) 
{
   try {
      $response = $service->select($request);
      return ($response->getSelectResult());
   } catch (Amazon_SimpleDB_Exception $ex) {
      return HandleException($ex, $comment, $service);
   }
}

function HandleException(Amazon_SimpleDB_Exception $ex, $comment, $service) {
   global $LOG_CODE;
   die("ERROR$LOG_CODE[SQL_QUERY] $ex");
   return "";
}

?>

