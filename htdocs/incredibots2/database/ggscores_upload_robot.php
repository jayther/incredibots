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
   $prop     = $qs[prop];
   $challenge= $qs[challenge];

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
      logmsg("sql","robotupload:  ip = $ip  (U=$user,IP=$ip)",$LOG_CODE[IP_BANNED],$db);

   } elseif (!validateUser($user,$password,$db)) {
      echo("ERROR$LOG_CODE[PASSWORD_MISMATCH]");
      logmsg("sql","robotupload:  ($user,$password)  ip = $ip",$LOG_CODE[PASSWORD_MISMATCH],$db);

   } elseif (!isProfaneUser(mysql_real_escape_string($name), $db) || !isProfaneUser(mysql_real_escape_string($desc), $db)) {
      echo("ERROR$LOG_CODE[USER_PROFANE]");
      logmsg("sql","robotupload:  name = $name  (U=$user,IP=$ip)",$LOG_CODE[USER_PROFANE],$db);

   } else {
      $inappropriate = 0;
      $query = "SELECT inappropriateFlag FROM phpbb_users WHERE username LIKE BINARY \"$user\"";
      $result = querySQL($query,$db,"robotupload SELECT users");
      if (mysql_num_rows($result) > 0) {
	 $row = mysql_fetch_array($result);
	 $inappropriate = $row[0];
      }

      $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();
      $request->setDomainName('robots2');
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
         $aList = $row->getAttribute();
         foreach ($aList as $a) {
            if ($a->getName() == "numReplays") $replays = $a->GetValue();
            if ($a->getName() == "view_count") $views = $a->GetValue();
            if ($a->getName() == "featured") $featured = $a->GetValue();
            if ($a->getName() == "rating") $rating = $a->GetValue();
            if ($a->getName() == "numRatings") $numRatings = $a->GetValue();
            if ($a->getName() == "creation_time") $createTime = $a->GetValue();
         }
         if ($replays == "0") {
            $overwrite = true;
         } else {
            $request = new Amazon_SimpleDB_Model_PutAttributesRequest();            $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a1->withName('name')->withValue($DEFAULT_ROBOT_NAME)->withReplace(true);
            $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a2->withName('invisible')->withValue('1')->withReplace(true);
            $aList = array($a1, $a2);
            $request->withDomainName('robots2')->withItemName($id)->setAttribute($aList);
            invokePutAttributes($service, $request);
         }
      }

      if ($overwrite) {
         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('description')->withValue($desc)->withReplace(true);
         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('shared')->withValue("$shared")->withReplace(true);
         $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a3->withName('allowEdits')->withValue("$allowEdit")->withReplace(true);
         $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a4->withName('prop')->withValue("$prop")->withReplace(true);
         $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a5->withName('edit_time')->withValue(CurrentTime())->withReplace(true);
         $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a6->withName('challenge')->withValue("$challenge")->withReplace(true);
         if ($inappropriate == 1) {
            $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a7->withName('inappropriateFlag')->withValue('1')->withReplace(true);
            $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7);
         } else {
            $aList = array($a1, $a2, $a3, $a4, $a5, $a6);
         }
         $request->withDomainName('robots2')->withItemName($id)->setAttribute($aList);
         invokePutAttributes($service, $request);

         $s3->putObject($data, 'incredibots2robots', "$id", S3::ACL_PUBLIC_READ);
         echo($id);
      } else {         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();
         $itemName = GenerateID($user);         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('user')->withValue($user);         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('name')->withValue($name);         $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a3->withName('description')->withValue($desc);         $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a4->withName('numReplays')->withValue('0');         $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a5->withName('shared')->withValue("$shared");         $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a6->withName('allowEdits')->withValue("$allowEdit");         $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a7->withName('featured')->withValue($featured);
         $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a8->withName('thread_id')->withValue('0');
         $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a9->withName('view_count')->withValue($views);
         $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a10->withName('edit_time')->withValue(CurrentTime());
         $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a11->withName('creation_time')->withValue($createTime);
         $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a12->withName('rating')->withValue($rating);
         $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a13->withName('numRatings')->withValue($numRatings);
         $a14 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a14->withName('reported')->withValue('');
         $a15 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a15->withName('inappropriateFlag')->withValue("$inappropriate");
         $a16 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a16->withName('prop')->withValue("$prop");
         $a17 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a17->withName('invisible')->withValue('0');
         $a18 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a18->withName('challenge')->withValue("$challenge");         $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13, $a14, $a15, $a16, $a17, $a18);         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $request->withDomainName('robots2')->withItemName($itemName)->setAttribute($aList);
         invokePutAttributes($service, $request);

         $s3->putObject($data, 'incredibots2robots', "$itemName", S3::ACL_PUBLIC_READ);
         echo($itemName);
      }
   }
?>
