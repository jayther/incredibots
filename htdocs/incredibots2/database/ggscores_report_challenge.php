<?php
   $ip       = $_SERVER[$REMOTE_ADDR];
   $challengeID  = $qs[id];
   $reportingUser = urldecode($qs[user]);
   $reportMsg = urldecode($qs[desc]);

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once ('Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once ('Amazon/SimpleDB/Model/GetAttributesRequest.php');
   require_once ('Amazon/SimpleDB/Model/PutAttributesRequest.php');

   $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
   $request->setDomainName('challenges2');
   $request->setItemName($challengeID);
   $result = invokeGetAttributes($service, $request);
   $aList = $result->getAttribute();
   if (count($aList) == 0) {
      die(" ERROR$LOG_CODE[CHALLENGE_NO_EXIST]");
   }
   foreach ($aList as $a) {
      if ($a->getName() == 'user') $user = mysql_real_escape_string($a->GetValue());
      if ($a->getName() == 'name') $name = mysql_real_escape_string($a->GetValue());
      if ($a->getName() == 'description') $desc = mysql_real_escape_string($a->GetValue());
      if ($a->getName() == 'reported') $reported = $a->GetValue();
   }

   if ($reported == $PUBLIC_USER) {
      echo "1";
   } else if ($reported != '') {
      if ($reported != $reportingUser) {
      ## Open database
      if ($db == "") {
         $db = mysql_connect($DATABASE_SERVER,$DATABASE_USER,$DATABASE_PASS);
         mysql_select_db($DATABASE,$db);
      }

      $query = "INSERT INTO phpbb_topics (topic_title, topic_poster, topic_time, forum_id) VALUES ('$name', $COMMENT_USERID, " . time() . ", $REPORT_FORUM)";
      $result = querySQL($query,$db,"reportChallenge INSERT topic");

      $query = "SELECT LAST_INSERT_ID()";
      $result = querySQL($query,$db,"reportChallenge SELECT");
      $row = mysql_fetch_array($result);
      $threadID = $row[0];
   
      $query = "INSERT INTO phpbb_posts (topic_id, forum_id, poster_id, post_username, post_time, enable_html) VALUES ($threadID, $REPORT_FORUM, $COMMENT_USERID, 'Incredibot', " . time() . ", 1)";
      $result = querySQL($query,$db,"reportChallenge INSERT post");

      $query = "SELECT LAST_INSERT_ID()";
      $result = querySQL($query,$db,"reportChallenge SELECT");
      $row = mysql_fetch_array($result);
      $postID = $row[0];
   
      $query = "INSERT INTO phpbb_posts_text (post_id, post_subject, bbcode_uid, post_text) VALUES ($postID, '$name', 0, '<iframe src=\"http://www.incredibots2.com/incredibots.php?challengeID=$challengeID\" width=\"800\" height=\"600\" align=\"middle\" frameborder=\"0\" marginwidth=\"0\" marginheight=\"0\" scrolling=\"no\"></iframe>";
      $query .= "Challenge Name: $name\n";
      $query .= "Submitted by: $user";
      $query .= "\n\n$desc\n\n<a href=\"http://ec2-75-101-208-106.compute-1.amazonaws.com/incredibots2/admin543/admin_delete_challenge.php?challengeID=" . simple_encrypt($challengeID) . "\">Delete Challenge</a>";
      $query .= "\n\n<a href=\"http://ec2-75-101-208-106.compute-1.amazonaws.com/incredibots2/admin543/admin_delete_challenge_ban_user.php?challengeID=" . simple_encrypt($challengeID) . "\">Delete Challenge and ban user from saving things publicly</a>\n\nReported by: $reported and $reportingUser\n\n$reportMsg";
      $query .=  "')";
      $result = querySQL($query,$db,"reportChallenge INSERT post_text");
      
      $query = "UPDATE phpbb_topics SET topic_first_post_id='$postID', topic_last_post_id='$postID' WHERE topic_id=$threadID";
      $result = querySQL($query,$db,"reportChallenge UPDATE topic");

      $query = "UPDATE phpbb_forums SET forum_posts=forum_posts+1, forum_topics=forum_topics+1, forum_last_post_id='$postID' WHERE forum_id=$REPORT_FORUM";
      $result = querySQL($query,$db,"reportChallenge UPDATE forum");

      $query = "UPDATE phpbb_users SET user_posts=user_posts+1 WHERE user_id=$COMMENT_USERID";
      $result = querySQL($query,$db,"reportChallenge UPDATE user");

      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a->withName('reported')->withValue("$PUBLIC_USER")->withReplace(true);
      $request->withDomainName('challenges2')->withItemName($challengeID)->withAttribute($a);
      invokePutAttributes($service, $request);

      echo "$threadID";
      } else {
      echo "1";
      }
   } else {
      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a->withName('reported')->withValue("$reportingUser")->withReplace(true);
      $request->withDomainName('challenges2')->withItemName($challengeID)->withAttribute($a);
      invokePutAttributes($service, $request);
      echo "1";
   }
?>
