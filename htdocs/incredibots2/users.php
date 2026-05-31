<?php
	$pagenum = 4;
	include("../includes/header.php");
	include("data/common_variables.php");

	$qs = explode('=', $_SERVER[QUERY_STRING]);
	$username = urldecode($qs[1]);

	## Get robot data
	$query = urlencode("['shared' = '1'] intersection ['inappropriateFlag' = '0'] intersection ['invisible' = '0'] intersection ['user' = '$username'] intersection ['view_count' starts-with ''] sort 'view_count' desc");
	$request = fopen("http://ec2-75-101-208-106.compute-1.amazonaws.com/incredibots2/Amazon/SimpleDB/Samples/QueryWithAttributesSample.php?domain=robots2&query=$query", "r");
	$result = "";	while (!feof($request)) {
		$result .= fread($request, 8192);	}
	$result = substr($result, strpos($result, "\n") + 1);
	$result = substr($result, strpos($result, "\n") + 1);
	$robotResult = array();
	while(strlen($result) > 0) {
		$item = substr($result, 6, strpos($result, "\n"));
		$pairs = explode(" ", $item);
		$aList = array();
		foreach ($pairs as $assignment) {
			list($var, $val) = explode("=",$assignment);
			$aList[$var] = urldecode($val);
		}
		$result = substr($result, strpos($result, "\n") + 1);
		array_push($robotResult, $aList);
        }
        $numRobots = count($robotResult);
	fclose($request);

	## Get replay data
	$query = urlencode("['shared' = '1'] intersection ['inappropriateFlag' = '0'] intersection ['invisible' = '0'] intersection ['user' = '$username'] intersection ['view_count' starts-with ''] sort 'view_count' desc");
	$request = fopen("http://ec2-75-101-208-106.compute-1.amazonaws.com/incredibots2/Amazon/SimpleDB/Samples/QueryWithAttributesSample.php?domain=replays2&query=$query", "r");
	$result = "";	while (!feof($request)) {
		$result .= fread($request, 8192);	}
	$result = substr($result, strpos($result, "\n") + 1);
	$result = substr($result, strpos($result, "\n") + 1);
	$replayResult = array();
	while(strlen($result) > 0) {
		$item = substr($result, 6, strpos($result, "\n"));
		$pairs = explode(" ", $item);
		$aList = array();
		foreach ($pairs as $assignment) {
			list($var, $val) = explode("=",$assignment);
			$aList[$var] = urldecode($val);
		}
		$result = substr($result, strpos($result, "\n") + 1);
		array_push($replayResult, $aList);
        }
        $numReplays = count($replayResult);
	fclose($request);

	## Get challenge data
	$query = urlencode("['shared' = '1'] intersection ['inappropriateFlag' = '0'] intersection ['invisible' = '0'] intersection ['user' = '$username'] intersection ['view_count' starts-with ''] sort 'view_count' desc");
	$request = fopen("http://ec2-75-101-208-106.compute-1.amazonaws.com/incredibots2/Amazon/SimpleDB/Samples/QueryWithAttributesSample.php?domain=challenges2&query=$query", "r");
	$result = "";	while (!feof($request)) {
		$result .= fread($request, 8192);	}
	$result = substr($result, strpos($result, "\n") + 1);
	$result = substr($result, strpos($result, "\n") + 1);
	$challengeResult = array();
	while(strlen($result) > 0) {
		$item = substr($result, 6, strpos($result, "\n"));
		$pairs = explode(" ", $item);
		$aList = array();
		foreach ($pairs as $assignment) {
			list($var, $val) = explode("=",$assignment);
			$aList[$var] = urldecode($val);
		}
		$result = substr($result, strpos($result, "\n") + 1);
		array_push($challengeResult, $aList);
        }
        $numChallenges = count($challengeResult);
	fclose($request);

	## Output data in HTML
	echo("<h2>IncrediBots 2 User Profile of: $username</h2>");
	echo("<h3>Click <a href=\"http://incredibots.com/users.php?user=$username\">here</a> to view $username's IncrediBots 1 Robots!</h3>");

	echo("Robots Uploaded: $numRobots<br/>Replays Uploaded: $numReplays<br/>Challenges Uploaded: $numChallenges");

	echo("<h3>$username's Robots</h3>");	echo("<table border=\"0\" cellspacing=\"2\" cellpadding=\"2\" align=\"center\" valign=\"top\">");
	echo("<tr align=\"left\" bgcolor=\"#9ABEC5\"><th width=\"120\" align=\"center\">Robot Name</th><th width=\"370\" align=\"center\">Description</th><th width=\"180\" align=\"center\">Date</th><th width=\"80\" align=\"center\">View Count</th><th width=\"80\" align=\"center\">Rating</th></tr>");
	$shaded = true;
	for ($i = 0; $i < $numRobots; $i++) {
		$row = $robotResult[$i];
		$views = $row[view_count];
                while (ord($views) == 48) {
			$views = substr($views, 1);
		}
		if ($views == "") $views = "0";
		$rating = (float)$row[rating];
		if ($rating != 0) $rating = sprintf("%01.2f", $rating);		echo("<tr align=\"left\" ");
		if ($shaded) echo("bgcolor=\"#BEC5D7\"");
		echo("><td width=\"120\" align=\"center\"><a href=\"http://incredibots2.com/?robotID=$row[id]\">$row[name]</a></td>");
		echo("<td width=\"370\" align=\"center\">$row[description]</td><td width=\"180\" align=\"center\">" . strftime("%B %e, %Y", strtotime($row[edit_time])) . "</td><td width=\"80\" align=\"center\">$views</td><td width=\"80\" align=\"center\">$rating</td></tr>");
		$shaded = !$shaded;
	}
	echo("</table><br><h3>$username's Replays</h3>");
	echo("<table border=\"0\" cellspacing=\"2\" cellpadding=\"2\" align=\"center\" valign=\"top\">");
	echo("<tr align=\"left\" bgcolor=\"#9ABEC5\"><th width=\"120\" align=\"center\">Replay Name</th><th width=\"370\" align=\"center\">Description</th><th width=\"180\" align=\"center\">Date</th><th width=\"80\" align=\"center\">View Count</th><th width=\"80\" align=\"center\">Rating</th></tr>");
	$shaded = true;
	for ($i = 0; $i < $numReplays; $i++) {
		$row = $replayResult[$i];
		$views = $row[view_count];
                while (ord($views) == 48) {
			$views = substr($views, 1);
		}
		if ($views == "") $views = "0";
		$rating = (float)$row[rating];
		if ($rating != 0) $rating = sprintf("%01.2f", $rating);		echo("<tr align=\"left\" ");
		if ($shaded) echo("bgcolor=\"#BEC5D7\"");
		echo("><td width=\"120\" align=\"center\"><a href=\"http://incredibots2.com/?replayID=$row[id]\">$row[name]</a></td>");
		echo("<td width=\"370\" align=\"center\">$row[description]</td><td width=\"180\" align=\"center\">" . strftime("%B %e, %Y", strtotime($row[edit_time])) . "</td><td width=\"80\" align=\"center\">$views</td><td width=\"80\" align=\"center\">$rating</td></tr>");
		$shaded = !$shaded;
	}

	echo("</table><br><h3>$username's Challenges</h3>");
	echo("<table border=\"0\" cellspacing=\"2\" cellpadding=\"2\" align=\"center\" valign=\"top\">");
	echo("<tr align=\"left\" bgcolor=\"#9ABEC5\"><th width=\"120\" align=\"center\">Challenge Name</th><th width=\"370\" align=\"center\">Description</th><th width=\"180\" align=\"center\">Date</th><th width=\"80\" align=\"center\">View Count</th><th width=\"80\" align=\"center\">Rating</th></tr>");
	$shaded = true;
	for ($i = 0; $i < $numChallenges; $i++) {
		$row = $challengeResult[$i];
		$views = $row[view_count];
                while (ord($views) == 48) {
			$views = substr($views, 1);
		}
		if ($views == "") $views = "0";
		$rating = (float)$row[rating];
		if ($rating != 0) $rating = sprintf("%01.2f", $rating);		echo("<tr align=\"left\" ");
		if ($shaded) echo("bgcolor=\"#BEC5D7\"");
		echo("><td width=\"120\" align=\"center\"><a href=\"http://incredibots2.com/?challengeID=$row[id]\">$row[name]</a></td>");
		echo("<td width=\"370\" align=\"center\">$row[description]</td><td width=\"180\" align=\"center\">" . strftime("%B %e, %Y", strtotime($row[edit_time])) . "</td><td width=\"80\" align=\"center\">$views</td><td width=\"80\" align=\"center\">$rating</td></tr>");
		$shaded = !$shaded;
	}
        echo("</table>");

	include("../includes/footer.php");
?>