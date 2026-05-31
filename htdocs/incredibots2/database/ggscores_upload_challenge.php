<?php
   ## Open database
   if ($db == "") {
      $db = mysql_connect($DATABASE_SERVER,$DATABASE_USER,$DATABASE_PASS);
      mysql_select_db($DATABASE,$db);
   }

   $ip       = $_SERVER[$REMOTE_ADDR];
   $user     = mysql_real_escape_string(urldecode($qs[user]));
   $password = mysql_real_escape_string($qs[password]);
   $name     = makeAscii(urldecode($qs[name]));
   $desc     = makeAscii(urldecode($qs[desc]));
   $data     = $HTTP_RAW_POST_DATA;
   $shared   = $qs[shared];
   $allowEdit= $qs[allowEdit];

   ## Init S3 service
   require_once('Amazon/S3.php');
   if ($s3 == "") {
      $s3 = new S3(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once('Amazon/SimpleDB/Model/QueryWithAttributesRequest.php');
   require_once('Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once('Amazon/SimpleDB/Model/PutAttributesRequest.php');

   if (isBanned($db)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","challengeupload:  ip = $ip  (U=$user,IP=$ip)",$LOG_CODE[IP_BANNED],$db);

   } elseif (!validateUser($user,$password,$db)) {
      echo("ERROR$LOG_CODE[PASSWORD_MISMATCH]");
      logmsg("sql","challengeupload:  ($user,$password)  ip = $ip",$LOG_CODE[PASSWORD_MISMATCH],$db);

   } elseif (!isProfaneUser(mysql_real_escape_string($name), $db) || !isProfaneUser(mysql_real_escape_string($desc), $db)) {
      echo("ERROR$LOG_CODE[USER_PROFANE]");
      logmsg("sql","challengeupload:  name = $name  (U=$user,IP=$ip)",$LOG_CODE[USER_PROFANE],$db);

   } else {
      $inappropriate = 0;
      $query = "SELECT inappropriateFlag FROM phpbb_users WHERE username LIKE BINARY \"$user\"";
      $result = querySQL($query,$db,"challengeupload SELECT users");
      if (mysql_num_rows($result) > 0) {
	 $row = mysql_fetch_array($result);
	 $inappropriate = $row[0];
      }

      $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();
      $request->setDomainName('challenges2');
      $request->setQueryExpression("['user' = '$user'] intersection ['name' = '$name']");
      $result = invokeQueryWithAttributes($service, $request);
      $itemList = $result->getItem();

      $id = -1;
      $overwrite = false;
      $views = str_pad("0", 10, "0", STR_PAD_LEFT);
      $featured = '0';
      $rating = '0';
      $numRatings = str_pad("0", 10, "0", STR_PAD_LEFT);
      $createTime = CurrentTime();
      if (count($itemList) > 0) {
         $row = $itemList[0];
	 $id = $row->getName();

         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('description')->withValue($desc)->withReplace(true);
         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('shared')->withValue("$shared")->withReplace(true);
         $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a3->withName('allowEdits')->withValue("$allowEdit")->withReplace(true);
         $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a4->withName('edit_time')->withValue(CurrentTime())->withReplace(true);
         if ($inappropriate == 1) {
            $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a5->withName('inappropriateFlag')->withValue('1')->withReplace(true);
            $aList = array($a1, $a2, $a3, $a4, $a5);
         } else {
            $aList = array($a1, $a2, $a3, $a4);
         }
         $request->withDomainName('challenges2')->withItemName($id)->setAttribute($aList);
         invokePutAttributes($service, $request);

         $s3->putObject($data, 'incredibots2challenges', "$id", S3::ACL_PUBLIC_READ);
         echo($id);

         $nextToken = "";
         do {
            $request = new Amazon_SimpleDB_Model_QueryRequest();            $request->setDomainName('scores2');
            $request->setMaxNumberOfItems(250);
            $request->setQueryExpression("['challenge' = '$id']");
            if ($nextToken != "") $request->setNextToken($nextToken);
            $result = invokeQuery($service, $request);
            $nextToken = $result->getNextToken();
            $itemList = $result->getItemName();
            for ($i = 0; $i < count($itemList); $i++) {
	       $scoreID = $itemList[$i];
               $request = new Amazon_SimpleDB_Model_DeleteAttributesRequest();
               $request->setDomainName('scores2');               $request->setItemName($scoreID);
               $result = invokeDeleteAttributes($service, $request);
            }
         } while (count($itemList) > 0);
      } else {         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();
         $itemName = GenerateID($user);         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('user')->withValue($user);         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('name')->withValue($name);         $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a3->withName('description')->withValue($desc);         $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a4->withName('shared')->withValue("$shared");         $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a5->withName('allowEdits')->withValue("$allowEdit");         $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a6->withName('featured')->withValue($featured);
         $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a7->withName('thread_id')->withValue('0');
         $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a8->withName('view_count')->withValue($views);
         $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a9->withName('edit_time')->withValue(CurrentTime());
         $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a10->withName('creation_time')->withValue($createTime);
         $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a11->withName('rating')->withValue($rating);
         $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a12->withName('numRatings')->withValue($numRatings);
         $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a13->withName('reported')->withValue('');
         $a14 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a14->withName('inappropriateFlag')->withValue("$inappropriate");
         $a15 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a15->withName('invisible')->withValue('0');         $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13, $a14, $a15);         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $request->withDomainName('challenges2')->withItemName($itemName)->setAttribute($aList);
         invokePutAttributes($service, $request);

         $s3->putObject($data, 'incredibots2challenges', "$itemName", S3::ACL_PUBLIC_READ);
         echo($itemName);
      }
   }
?>
