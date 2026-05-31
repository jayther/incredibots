<?php
   $ip       = $_SERVER[$REMOTE_ADDR];
   $user     = urldecode($qs[user]);
   $challenge= $qs[challenge];
   $wclass   = $qs[wclass];
   $daily    = $qs[daily];
   $personal = $qs[personal];
   $sortType = $qs[sortType];
   $page     = $qs[page];

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   if (isBannedSimple($service)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","scoredownload:  ($user,$type_id)  ip = $ip",$LOG_CODE[IP_BANNED],$db);
   } else {
      $query = "['score' starts-with ''] ";
      if ($daily == 1) {
         $query .= "intersection ['last_updated' > '" . strftime("%Y-%m-%dT%T", time() - 24 * 60 * 60) . "'] ";
      } else if ($personal == 1) {
         $query .= "intersection ['user' = '$user'] ";
      }
      if ($challenge > 0) {
         $query .= "intersection ['challenge' = '$challenge'] ";
      }
      if ($wclass >= 0) {
         $query .= "intersection ['weightclass' = '$wclass'] ";
      }
      if ($sortType == -1) {
         $query .= "sort 'score' desc";
      } else if ($sortType == 0) {
         $query .= "intersection ['view_count' starts-with ''] sort 'view_count' desc";
      } else {
         $query .= "intersection ['last_updated' starts-with ''] sort 'last_updated' desc";
      }

      require_once ('Amazon/SimpleDB/Model/QueryWithAttributesRequest.php');
      $nextToken = "";
      do {
         $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();         $request->setDomainName('scores');
         if ($page < 5) $request->setMaxNumberOfItems($page * 50);
         else $request->setMaxNumberOfItems(250);
         $request->setQueryExpression($query);
         if ($nextToken != "") $request->setNextToken($nextToken);
         $result = invokeQueryWithAttributes($service, $request);
         $nextToken = $result->getNextToken();
         $itemList = $result->getItem();
         if ($page > 5 && count($itemList) < 250) die();
         if ($page > 5) $page -= 5;
      } while ($page > 5);

      $count = count($itemList);
      for ($i = ($page - 1) * 50; $i < $count; $i++) {
         $row = $itemList[$i];
         $aList = $row->getAttribute();
         foreach ($aList as $a) {
            if ($a->getName() == "user") $user = $a->GetValue();
            if ($a->getName() == "score") $score = intval($a->GetValue());
            if ($a->getName() == "challenge") $challenge = $a->GetValue();
            if ($a->getName() == "weightclass") $weightclass = $a->GetValue();
            if ($a->getName() == "replay") $replay = $a->GetValue();
            if ($a->getName() == "robot") $robot = $a->GetValue();
         }
         echo urlencode($user) . "\t$score\t$challenge\t$weightclass\t$replay\t$robot\n";
      }
   }

?>
