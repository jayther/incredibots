<?php
   $ip         = $_SERVER[$REMOTE_ADDR];
   $user       = urldecode($qs[user]);
   $sortType   = $qs[sortType];
   $sortPeriod = $qs[sortPeriod];
   $page       = $qs[page];
   $search     = urldecode($qs[search]);

   ## Open SimpleDB service
   if ($service == "") {
      $service = new Amazon_SimpleDB_Client(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY);
   }

   if (isBannedSimple($service)) {
      echo("ERROR$LOG_CODE[IP_BANNED]");
      logmsg("sql","scoredownload:  ($user,$type_id)  ip = $ip",$LOG_CODE[IP_BANNED],$db);

   } else {
      $query = "";
      if ($sortPeriod == -1) {
         $countQuery = "select count(*) from featuredrobots2 where ";
      } else {
         $countQuery = "select count(*) from robots2 where ";
      }
      if ($search != "") {
         if (substr($search, 0, 4) == "user") {
            $search = substr($search, 5);
            $query .= "['user' >= '$search' and 'user' <= '$search" . "zz" . "'] intersection ";
            $countQuery .= "user >= '$search' and user <= '$search" . "zz" . "' and ";
         } else {
            $search = substr($search, 5);
            $query .= "['name' >= '$search' and 'name' <= '$search" . "zz" . "'] intersection ";
            $countQuery .= "name >= '$search' and name <= '$search" . "zz" . "' and ";
         }
      }
      if ($sortPeriod == -1) {
         $query .= "['featured' = '1'] intersection ";
         $countQuery .= "featured = '1' and ";
      } else if ($sortPeriod == 1) {
         $query .= "['creation_time' > '" . strftime("%Y-%m-%dT%T", time() - 24 * 60 * 60) . "'] intersection ";
         $countQuery .= "creation_time > '" . strftime("%Y-%m-%dT%T", time() - 24 * 60 * 60) . "' and ";
      } else if ($sortPeriod == 2) {
         $query .= "['creation_time' > '" . strftime("%Y-%m-%dT%T", time() - 7 * 24 * 60 * 60) . "'] intersection ";
         $countQuery .= "creation_time > '" . strftime("%Y-%m-%dT%T", time() - 7 * 24 * 60 * 60) . "' and ";
      } else if ($sortPeriod == 3) {
         $query .= "['creation_time' > '" . strftime("%Y-%m-%dT%T", time() - 30 * 24 * 60 * 60) . "'] intersection ";
         $countQuery .= "creation_time > '" . strftime("%Y-%m-%dT%T", time() - 30 * 24 * 60 * 60) . "' and ";
      } else if ($sortPeriod == 4) {
         $query .= "['prop' = '1'] intersection ";
         $countQuery .= "prop = '1' and ";
      }
      if ($sortType == 0) {
         $query .= "['view_count' starts-with ''] ";
      } else if ($sortType == 1) {
         $query .= "['creation_time' starts-with ''] ";
      } else if ($sortType == 2) {
         $query .= "['edit_time' starts-with ''] ";
      } else if ($sortType == 3) {
         $query .= "['name' starts-with ''] ";
      } else if ($sortType == 4) {
         $query .= "['numRatings' > '" . str_pad("4", 10, "0", STR_PAD_LEFT) . "'] intersection ['rating' starts-with ''] ";
         $countQuery .= "numRatings > '" . str_pad("4", 10, "0", STR_PAD_LEFT) . "' and ";
      }

      if ($user == $PUBLIC_USER) {
         $query .= "intersection ['shared' = '1'] intersection ['invisible' = '0'] intersection ['inappropriateFlag' = '0'] ";
         $countQuery .= "shared = '1' and invisible = '0' and inappropriateFlag = '0'";
      } else {
         $query .= "intersection ['user' = '$user'] intersection ['invisible' = '0'] ";
         $countQuery .= "user = '$user' and invisible = '0'";
      }
      if ($sortType == 0) {
         $query .= "sort 'view_count' desc";
      } else if ($sortType == 1) {
         $query .= "sort 'creation_time' desc";
      } else if ($sortType == 2) {
         $query .= "sort 'edit_time' desc";
      } else if ($sortType == 3) {
         $query .= "sort 'name' asc";
      } else if ($sortType == 4) {
         $query .= "sort 'rating' desc";
      }

      $nextToken = "";
      do {
         $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();         if ($sortPeriod == -1) $request->setDomainName('featuredrobots2');
         else $request->setDomainName('robots2');
         if ($page < 5) $request->setMaxNumberOfItems($page * 50);
         else $request->setMaxNumberOfItems(250);
         $request->setQueryExpression($query);
         if ($nextToken != "") $request->setNextToken($nextToken);
         $result = invokeQueryWithAttributes($service, $request);
         $nextToken = $result->getNextToken();
         $itemList = $result->getItem();
         if ($page > 5 && count($itemList) < 250) die();
         $page -= 5;
      } while ($page > 0);
      $page += 5;

      $request = new Amazon_SimpleDB_Model_SelectRequest();
      $request->setSelectExpression($countQuery);
      $result = invokeSelect($service, $request);
      $numResults = $result->getItem();
      $numResults = $numResults[0]->getAttribute();
      $numResults = $numResults[0]->getValue();
      echo (int)(($numResults - 1) / 50) + 1 . "\n";

      $count = count($itemList);
      for ($i = ($page - 1) * 50; $i < $count; $i++) {
         $row = $itemList[$i];
	 $id = $row->getName();
         $aList = $row->getAttribute();
         foreach ($aList as $a) {
            if ($a->getName() == "name") $name = $a->GetValue();
            if ($a->getName() == "description") $desc = $a->GetValue();
            if ($a->getName() == "user") $robotUser = $a->GetValue();
            if ($a->getName() == "allowEdits") $edits = $a->GetValue();
            if ($a->getName() == "shared") $shared = $a->GetValue();
            if ($a->getName() == "view_count") $viewCount = intval($a->GetValue());
            if ($a->getName() == "creation_time") $createTime = $a->GetValue();
            if ($a->getName() == "edit_time") $editTime = $a->GetValue();
            if ($a->getName() == "rating") $rating = floatval($a->GetValue());
            if ($a->getName() == "numRatings") $numRatings = intval($a->GetValue());
            if ($a->getName() == "featured") $featured = $a->GetValue();
            if ($a->getName() == "prop") $prop = $a->GetValue();
            if ($a->getName() == "challenge") $challenge = $a->GetValue();
         }
         if ($user == $robotUser) $edits = "1";
         echo "$id\t" . urlencode($robotUser) . "\t" . urlencode($name) . "\t" . urlencode($desc) . "\t$edits\t$shared\t$viewCount\t$createTime\t$editTime\t$rating\t$numRatings\t$featured\t$prop\t$challenge\n";
      }
   }

?>
