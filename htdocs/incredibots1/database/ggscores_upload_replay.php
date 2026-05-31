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
   $robotID  = $qs[robot];
   $challenge= $qs[challenge];
   $wclass   = $qs[wclass];
   $score    = $qs[score];
   $length   = $qs[replayLength];
   $data     = $HTTP_RAW_POST_DATA;
   $shared   = $qs[shared];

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
   require_once('Amazon/SimpleDB/Model/GetAttributesRequest.php');

   if (isBanned($db)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","replayupload:  ip = $ip  (U=$user,IP=$ip)",$LOG_CODE[IP_BANNED],$db);

   } elseif (!validateUser($user,$password,$db)) {
      echo("ERROR$LOG_CODE[PASSWORD_MISMATCH]");
      logmsg("sql","replayupload:  ($user,$password)  ip = $ip",$LOG_CODE[PASSWORD_MISMATCH],$db);

   } elseif (!isProfaneUser($name, $db) || !isProfaneUser($desc, $db)) {
      echo("ERROR$LOG_CODE[USER_PROFANE]");
      logmsg("sql","replayupload:  name = $name  (U=$user,IP=$ip)",$LOG_CODE[USER_PROFANE],$db);

   } else {
      # Split data into robot data and replay data
      $robotData = substr($data, $length);
      $data = substr($data, 0, $length);

      if ($robotID == "") {
         # Insert a new robot?
         $robotID = GenerateID($user);         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('user')->withValue($user);         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('name')->withValue("$DEFAULT_ROBOT_NAME");         $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a3->withName('description')->withValue('');         $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a4->withName('numReplays')->withValue('1');         $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a5->withName('shared')->withValue('0');         $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a6->withName('allowEdits')->withValue('0');         $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a7->withName('featured')->withValue('0');
         $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a8->withName('thread_id')->withValue('0');
         $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a9->withName('view_count')->withValue(str_pad("0", 10, "0", STR_PAD_LEFT));
         $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a10->withName('edit_time')->withValue(CurrentTime());
         $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a11->withName('creation_time')->withValue(CurrentTime());
         $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a12->withName('rating')->withValue('0');
         $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a13->withName('numRatings')->withValue(str_pad("0", 10, "0", STR_PAD_LEFT));
         $a14 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a14->withName('reported')->withValue('0');
         $a15 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a15->withName('inappropriateFlag')->withValue('0');
         $a16 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a16->withName('prop')->withValue('0');
         $a17 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a17->withName('invisible')->withValue('1');         $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13, $a14, $a15, $a16, $a17);         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $request->withDomainName('robots')->withItemName($robotID)->setAttribute($aList);
         invokePutAttributes($service, $request);
         $s3->putObject($robotData, 'incredibotsrobots', "$robotID", S3::ACL_PUBLIC_READ);
      } else {
         $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
         $request->setDomainName('robots');
         $request->setItemName($robotID);
         $result = invokeGetAttributes($service, $request);
         $aList = $result->getAttribute();
         foreach ($aList as $a) {
            if ($a->getName() == 'numReplays') $numReplays = $a->GetValue();
         }
         $numReplays++;
         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a->withName('numReplays')->withValue("$numReplays")->withReplace(true);
         $request->withDomainName('robots')->withItemName($robotID)->withAttribute($a);
         invokePutAttributes($service, $request);
      }

      $inappropriate = 0;
      $query = "SELECT inappropriateFlag FROM phpbb_users WHERE username LIKE BINARY \"$user\"";
      $result = querySQL($query,$db,"replayupload SELECT users");
      if (mysql_num_rows($result) > 0) {
	 $row = mysql_fetch_array($result);
	 $inappropriate = $row[0];
      }

      $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();
      $request->setDomainName('replays');
      $request->setQueryExpression("['user' = '$user'] intersection ['name' = '$name']");
      $result = invokeQueryWithAttributes($service, $request);
      $itemList = $result->getItem();

      if (count($itemList) > 0 && $name != $DEFAULT_REPLAY_NAME) {
         $row = $itemList[0];
	 $id = $row->getName();
         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('description')->withValue($desc)->withReplace(true);
         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('shared')->withValue("$shared")->withReplace(true);
         $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a3->withName('robot')->withValue("$robotID")->withReplace(true);
         $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a4->withName('challenge')->withValue("$challenge")->withReplace(true);
         $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a5->withName('edit_time')->withValue(CurrentTime())->withReplace(true);
         if ($inappropriate == 1) {
            $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a6->withName('inappropriateFlag')->withValue('1')->withReplace(true);
            $aList = array($a1, $a2, $a3, $a4, $a5, $a6);
         } else {
            $aList = array($a1, $a2, $a3, $a4, $a5);
         }
         $request->withDomainName('replays')->withItemName($id)->setAttribute($aList);
         invokePutAttributes($service, $request);
         $s3->putObject($data, 'incredibotsreplays', "$id", S3::ACL_PUBLIC_READ);
      } else {
         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();
         $id = GenerateID($user);         $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a1->withName('user')->withValue($user);         $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a2->withName('name')->withValue($name);         $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a3->withName('description')->withValue($desc);         $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a4->withName('robot')->withValue("$robotID");         $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a5->withName('shared')->withValue("$shared");         $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a6->withName('challenge')->withValue("$challenge");         $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a7->withName('featured')->withValue('0');
         $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a8->withName('thread_id')->withValue('0');
         $a9 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a9->withName('view_count')->withValue(str_pad("0", 10, "0", STR_PAD_LEFT));
         $a10 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a10->withName('edit_time')->withValue(CurrentTime());
         $a11 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a11->withName('creation_time')->withValue(CurrentTime());
         $a12 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a12->withName('rating')->withValue('0');
         $a13 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a13->withName('numRatings')->withValue(str_pad("0", 10, "0", STR_PAD_LEFT));
         $a14 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a14->withName('reported')->withValue('0');
         $a15 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         $a15->withName('inappropriateFlag')->withValue("$inappropriate");
         $a16 = new Amazon_SimpleDB_Model_ReplaceableAttribute();         
         if ($name == $DEFAULT_REPLAY_NAME) {
            $a16->withName('invisible')->withValue('1');
         } else {
            $a16->withName('invisible')->withValue('0'); 
         } 
         $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $a10, $a11, $a12, $a13, $a14, $a15, $a16);         $request = new Amazon_SimpleDB_Model_PutAttributesRequest();         $request->withDomainName('replays')->withItemName($id)->setAttribute($aList);
         invokePutAttributes($service, $request);
         $s3->putObject($data, 'incredibotsreplays', "$id", S3::ACL_PUBLIC_READ);
      }

      if ($score != -1) {
         $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();
         $request->setDomainName('scores');
         $request->setQueryExpression("['user' = '$user'] intersection ['challenge' = '$challenge'] intersection ['weightclass' = '$wclass']");
         $result = invokeQueryWithAttributes($service, $request);
         $itemList = $result->getItem();
         if (count($itemList) > 0) {
            $row = $itemList[0];
            $scoreID = $row->getName();
            $aList = $row->getAttribute();
            foreach ($aList as $a) {
               if ($a->getName() == 'score') $oldScore = $a->GetValue();
            }
            if ($score > $oldScore) {
               $request = new Amazon_SimpleDB_Model_PutAttributesRequest();               $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();               $a1->withName('score')->withValue(str_pad("$score", 10, "0", STR_PAD_LEFT))->withReplace(true);
               $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();               $a2->withName('last_updated')->withValue(CurrentTime())->withReplace(true);
               $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();               $a3->withName('replay')->withValue("$id")->withReplace(true);
               $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();               $a4->withName('robot')->withValue("$robotID")->withReplace(true);
               $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();               $a5->withName('view_count')->withValue('0')->withReplace(true);
               $aList = array($a1, $a2, $a3, $a4, $a5);
               $request->withDomainName('scores')->withItemName($scoreID)->setAttribute($aList);
               invokePutAttributes($service, $request);
            }
         } else {
            $request = new Amazon_SimpleDB_Model_PutAttributesRequest();
            $scoreID = GenerateID($user);            $a1 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a1->withName('user')->withValue($user);            $a2 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a2->withName('score')->withValue(str_pad("$score", 10, "0", STR_PAD_LEFT));            $a3 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a3->withName('challenge')->withValue($challenge);            $a4 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a4->withName('weightclass')->withValue("$wclass");            $a5 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a5->withName('replay')->withValue("$id");            $a6 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a6->withName('robot')->withValue("$robotID");            $a7 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a7->withName('last_updated')->withValue(CurrentTime());
            $a8 = new Amazon_SimpleDB_Model_ReplaceableAttribute();            $a8->withName('view_count')->withValue('0');            $aList = array($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8);            $request = new Amazon_SimpleDB_Model_PutAttributesRequest();            $request->withDomainName('scores')->withItemName($scoreID)->setAttribute($aList);
            invokePutAttributes($service, $request);
         }
      }

      echo($robotID);
   }
?>
