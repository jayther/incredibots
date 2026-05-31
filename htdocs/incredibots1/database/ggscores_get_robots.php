<?php
   $ip         = $_SERVER[$REMOTE_ADDR];
   $user       = urldecode($qs[user]);
   $sortType   = $qs[sortType];
   $sortPeriod = $qs[sortPeriod];
   $page       = $qs[page];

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
         $query = "";
      } else if ($sortPeriod == 1) {
         $query = "['creation_time' > '" . strftime("%Y-%m-%dT%T", time() - 24 * 60 * 60) . "'] intersection ";
      } else if ($sortPeriod == 2) {
         $query = "['creation_time' > '" . strftime("%Y-%m-%dT%T", time() - 7 * 24 * 60 * 60) . "'] intersection ";
      } else if ($sortPeriod == 3) {
         $query = "['creation_time' > '" . strftime("%Y-%m-%dT%T", time() - 30 * 24 * 60 * 60) . "'] intersection ";
      } else if ($sortPeriod == 4) {
         $query = "['prop' = '1'] intersection ";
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
         //$query .= "['numRatings' > '" . str_pad("4", 10, "0", STR_PAD_LEFT) . "'] intersection ['rating' starts-with ''] ";
         $query .= "['numRatings' > '" . str_pad("4", 10, "0", STR_PAD_LEFT) . "'] ";
      }

      if ($user == $PUBLIC_USER) {
         $query .= "intersection ['shared' = '1'] intersection ['invisible' = '0'] intersection ['inappropriateFlag' = '0'] ";
      } else {
         $query .= "intersection ['user' = '$user'] intersection ['invisible' = '0'] ";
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
         //$query .= "sort 'rating' desc";
      }

      if ($sortType == 4) {
         $resultsLeft = $page * 50;
         $resultsToIgnore = -1;
         $curRating = 10;
         $itemList = array();
         $unsortedItems = array();
         do {
            $lowRating = $curRating - 1;
            $newQuery = $query . "intersection ['rating' <= '" . str_pad("$curRating", 2, "0", STR_PAD_LEFT) . "' and 'rating' > '" . str_pad("$lowRating", 2, "0", STR_PAD_LEFT) . "']";
            $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();            if ($sortPeriod == -1) $request->setDomainName('featuredrobots');
            else $request->setDomainName('robots');
            $request->setMaxNumberOfItems(250);
            $request->setQueryExpression($newQuery);
            if ($nextToken != "") $request->setNextToken($nextToken);
            $result = invokeQueryWithAttributes($service, $request);
            $nextToken = $result->getNextToken();
            $items = $result->getItem();
            if ($resultsLeft >= count($items) + 50) {
               $resultsLeft -= count($items);
            } else {
               if ($resultsToIgnore == -1) $resultsToIgnore = $resultsLeft - 50;
               for ($i = 0; $i < count($items); $i++) {
                  $temp = array();
                  $temp[0] = $items[$i];
                  $aList = $items[$i]->getAttribute();
                  foreach ($aList as $a) {
                     if ($a->getName() == "rating") $temp[1] = $a->GetValue() + 0;
                  }
                  array_push($unsortedItems, $temp);
                  $resultsLeft--;
               }
            }

            if (count($items) != 250) {
               $curRating--;
               $nextToken = "";
            } else {
               if ($resultsLeft <= 0) $resultsLeft = 1;
            }
         } while ($resultsLeft > 0 && $curRating > 0);

         // sort the items by rating
         $highest = 0;
         while ($highest != -1) {
            $highest = -1;
            $highestIndex = -1;
            for ($i = 0; $i < count($unsortedItems); $i++) {
               if ($unsortedItems[$i][1] > $highest) {
                  $highest = $unsortedItems[$i][1];
                  $highestIndex = $i;
               }
            }
            if ($highestIndex != -1) {
               array_push($itemList, $unsortedItems[$highestIndex][0]);
               $unsortedItems[$highestIndex][1] = -1;
            }
         }

         while ($resultsToIgnore > 0) {
            unset($itemList[0]);
            $itemList = array_values($itemList);
            $resultsToIgnore--;
         }
         while (count($itemList) > 50) {
            unset($itemList[count($itemList) - 1]);
            $itemList = array_values($itemList);
         }

         $page = 1;
      } else {
         do {
            $request = new Amazon_SimpleDB_Model_QueryWithAttributesRequest();            if ($sortPeriod == -1) $request->setDomainName('featuredrobots');
            else $request->setDomainName('robots');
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
      }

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
         }
         if ($user == $robotUser) $edits = "1";
         echo "$id\t" . urlencode($robotUser) . "\t" . urlencode($name) . "\t" . urlencode($desc) . "\t$edits\t$shared\t$viewCount\t$createTime\t$editTime\t$rating\t$numRatings\t$featured\t$prop\n";
      }
   }

?>
