<?php
   $ip       = $_SERVER[$REMOTE_ADDR];
   $replayID = $qs[id];

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   require_once ('Amazon/SimpleDB/Model/ReplaceableAttribute.php');
   require_once ('Amazon/SimpleDB/Model/GetAttributesRequest.php');
   require_once ('Amazon/SimpleDB/Model/PutAttributesRequest.php');
   require_once ('Amazon/SimpleDB/Model/QueryWithAttributesRequest.php');

   $request = new Amazon_SimpleDB_Model_GetAttributesRequest();
   $request->setDomainName('replays2');
   $request->setItemName($replayID);
   $result = invokeGetAttributes($service, $request);
   $aList = $result->getAttribute();
   if (count($aList) == 0) {
      die(" ERROR$LOG_CODE[REPLAY_NO_EXIST]");
   }
   foreach ($aList as $a) {
      if ($a->getName() == 'user') $user = mysql_real_escape_string($a->GetValue());
      if ($a->getName() == 'name') $name = mysql_real_escape_string($a->GetValue());
      if ($a->getName() == 'description') mysql_real_escape_string($desc = $a->GetValue());
      if ($a->getName() == 'thread_id') $threadID = $a->GetValue();
      if ($a->getName() == 'creation_time') $date = $a->GetValue();
   }

   if ($threadID == 0) {
      ## Open database
      if ($db == "") {
         $db = mysql_connect($DATABASE_SERVER,$DATABASE_USER,$DATABASE_PASS);
         mysql_select_db($DATABASE,$db);
      }

      $hasScore = false;
      $anonymous = false;

      $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();      $request->setDomainName('scores2');
      $request->setQueryExpression("['replay' = '$replayID']");
      $result = invokeQueryWithAttributes($service, $request);
      $itemList = $result->getItem();
      if (count($itemList) > 0) {
         $hasScore = true;
         $row = $itemList[0];
         $aList = $row->getAttribute();
         foreach ($aList as $a) {
            if ($a->getName() == "score") $score = intval($a->GetValue());
            if ($a->getName() == "challenge") $challenge = $a->GetValue();
         }
         $request = new Amazon_SimpleDB_Model_GetAttributesRequest();         $request->setDomainName('challenges2');
         $request->setItemName("$challenge");
         $result = invokeGetAttributes($service, $request);
         $aList = $result->getAttribute();
         foreach ($aList as $a) {
            if ($a->getName() == 'name') $challenge = $a->GetValue();
         }
         if ($name == $DEFAULT_REPLAY_NAME) {
            $anonymous = true;
            $name = "$user/$challenge/$score";
         }
      }

      if ($name == $DEFAULT_REPLAY_NAME) {
         $anonymous = true;
         $name = "Anonymous";
      }

      $commentForum = $COMMENT_REPLAY_FORUM;
      if ($anonymous) $commentForum = $COMMENT_SCORE_FORUM;

      $query = "INSERT INTO phpbb_topics (topic_title, topic_poster, topic_time, forum_id) VALUES ('$name', $COMMENT_USERID, " . time() . ", $commentForum)";
      $result = querySQL($query,$db,"commentReplay INSERT topic");

      $query = "SELECT LAST_INSERT_ID()";
      $result = querySQL($query,$db,"commentReplay SELECT");
      $row = mysql_fetch_array($result);
      $threadID = $row[0];
   
      $query = "INSERT INTO phpbb_posts (topic_id, forum_id, poster_id, post_username, post_time, enable_html) VALUES ($threadID, $commentForum, $COMMENT_USERID, 'Incredibot', " . time() . ", 1)";
      $result = querySQL($query,$db,"commentReplay INSERT post");

      $query = "SELECT LAST_INSERT_ID()";
      $result = querySQL($query,$db,"commentReplay SELECT");
      $row = mysql_fetch_array($result);
      $postID = $row[0];
   
      $query = "INSERT INTO phpbb_posts_text (post_id, post_subject, bbcode_uid, post_text) VALUES ($postID, '$name', 0, '<iframe src=\"http://www.incredibots2.com/incredibots.php?replayID=$replayID\" width=\"800\" height=\"600\" align=\"middle\" frameborder=\"0\" marginwidth=\"0\" marginheight=\"0\" scrolling=\"no\"></iframe>";
      if (!$anonymous) {
         $query .= "Replay Name: $name\n";
      }
      $query .= "Submitted by: $user";
      if ($hasScore) {
         $query .= "\nChallenge: $challenge\nScore: $score";
      }
      $query .= "\nCreation Date: " . strftime("%B %e, %Y", strtotime($date));
      if (!$anonymous) {
         $query .= "\n\n$desc";
      }
      $query .=  "')";
      $result = querySQL($query,$db,"commentReplay INSERT post_text");
      
      $query = "UPDATE phpbb_topics SET topic_first_post_id='$postID', topic_last_post_id='$postID' WHERE topic_id=$threadID";
      $result = querySQL($query,$db,"commentReplay UPDATE topic");

      $query = "UPDATE phpbb_forums SET forum_posts=forum_posts+1, forum_topics=forum_topics+1, forum_last_post_id='$postID' WHERE forum_id=$commentForum";
      $result = querySQL($query,$db,"commentReplay UPDATE forum");

      $query = "UPDATE phpbb_users SET user_posts=user_posts+1 WHERE user_id=$COMMENT_USERID";
      $result = querySQL($query,$db,"commentReplay UPDATE user");

      $request = new Amazon_SimpleDB_Model_PutAttributesRequest();      $a = new Amazon_SimpleDB_Model_ReplaceableAttribute();      $a->withName('thread_id')->withValue("$threadID")->withReplace(true);
      $request->withDomainName('replays2')->withItemName($replayID)->withAttribute($a);
      invokePutAttributes($service, $request);
   
      echo "$threadID";
   } else {
      echo "$threadID";
   }

?>
