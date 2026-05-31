<?php
	$pagenum = 1;
	include("../includes/header.php");
?>
        <head><meta http-equiv="Expires" content="Mon, 04 Dec 1999 21:29:02 GMT"></head>
	<div align="center">
		<?php StartBox() ?>
			<div align="center">
				Your robots can now be moved from IncrediBots to IncrediBots 2!<br/>Simply log in to IncrediBots 1 and on the load robot screen, click "Export to IB2."
			</div>
		<?php EndBox() ?><br>

		<table border="0" cellspacing="0" cellpadding="0" align="center" valign="top">
			<tr>
				<td><img src="/images/framebox_corner_TL.gif" width="4" height="4" border="0"></td>
				<td background="/images/framebox_horiz_top.gif" height="4"></td>
				<td><img src="/images/framebox_corner_TR.gif" width="4" height="4" border="0"></td>
			</tr>
			<tr>
				<td background="/images/framebox_vert_left.gif" width="4"></td>
				<td>
					
					<script src="AC_OETags.js" language="javascript"></script>

					<script language="JavaScript" type="text/javascript">
					<!--
					var requiredMajorVersion = 9;
					var requiredMinorVersion = 0;
					var requiredRevision = 28;
					// -->
					</script>

					<script language="JavaScript" type="text/javascript">
					<!--
					// Version check for the Flash Player that has the ability to start Player Product Install (6.0r65)
					var hasProductInstall = DetectFlashVer(6, 0, 65);

					// Version check based upon the values defined in globals
					var hasRequestedVersion = DetectFlashVer(requiredMajorVersion, requiredMinorVersion, requiredRevision);

					if ( hasProductInstall && !hasRequestedVersion ) {
						// DO NOT MODIFY THE FOLLOWING FOUR LINES
						// Location visited after installation is complete if installation is required
						var MMPlayerType = (isIE == true) ? "ActiveX" : "PlugIn";
						var MMredirectURL = window.location;
    						document.title = document.title.slice(0, 47) + " - Flash Player Installation";
   						var MMdoctitle = document.title;

						AC_FL_RunContent(
							"src", "playerProductInstall",
							"FlashVars", "MMredirectURL="+MMredirectURL+'&MMplayerType='+MMPlayerType+'&MMdoctitle='+MMdoctitle+"",
							"width", "800",
							"height", "600",
							"align", "middle",
							"id", "Main",
							"quality", "high",
							"bgcolor", "#999999",
							"name", "Main",
							"allowScriptAccess","sameDomain",
							"type", "application/x-shockwave-flash",
							"pluginspage", "http://www.adobe.com/go/getflashplayer");
					} else if (hasRequestedVersion) {
						// if we've detected an acceptable version
						// embed the Flash Content SWF when all tests are passed
						AC_FL_RunContent(
							"src", "https://s3.amazonaws.com/GrubbyGames/incredibots2",
							"FlashVars", document.location.toString().split("?")[1],
							"width", "800",
							"height", "600",
							"align", "middle",
							"id", "incredibots2",
							"quality", "high",
							"bgcolor", "#999999",
							"name", "incredibots2",
							"allowScriptAccess","always",
							"type", "application/x-shockwave-flash",
							"pluginspage", "http://www.adobe.com/go/getflashplayer");
  					} else {  // flash is too old or we can't detect the plugin
    						var alternateContent = 'This game requires the Adobe Flash Player. <a href=http://www.adobe.com/go/getflash/>Get Flash</a>';
    						document.write(alternateContent);  // insert non-flash content
  					}
					// -->
					</script>
					<noscript>
  						<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=9,0,0,0" width="800" height="600" id="preloader" align="middle">
							<param name="allowScriptAccess" value="always" />
							<param name="movie" value="https://s3.amazonaws.com/GrubbyGames/incredibots2.swf" />
							<param name="quality" value="high" />
							<param name="bgcolor" value="#999999" />
							<param name="FlashVars" value="<?php
								$tempReplayID = $_GET['replayID'];
								$tempRobotID = $_GET['robotID'];
								$tempChallengeID = $_GET['robotID'];
								if ($tempReplayID != '') echo("replayID=$tempReplayID");
								else if ($tempRobotID != '') echo("robotID=$tempRobotID");
								else if ($tempChallengeID != '') echo("challengeID=$tempChallengeID");
							?>" />
							<embed src="https://s3.amazonaws.com/GrubbyGames/incredibots2.swf" FlashVars="<?php
								$tempReplayID = $_GET['replayID'];
								$tempRobotID = $_GET['robotID'];
								$tempChallengeID = $_GET['robotID'];
								if ($tempReplayID != '') echo("replayID=$tempReplayID");
								else if ($tempRobotID != '') echo("robotID=$tempRobotID");
								else if ($tempChallengeID != '') echo("challengeID=$tempChallengeID");
							?>" quality="high" bgcolor="#999999" width="800" height="600" name="preloader" align="middle" allowScriptAccess="always" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" />
						</object>
					</noscript>
				</td>
				<td background="/images/framebox_vert_right.gif" width="4"></td>
			</tr>
			<tr>
				<td><img src="/images/framebox_corner_BL.gif" width="4" height="4" border="0"></td>
				<td background="/images/framebox_horiz_bot.gif" height="4"></td>
				<td><img src="/images/framebox_corner_BR.gif" width="4" height="4" border="0"></td>
			</tr>
		</table>
		<br><br>
	</div>
<?php
	include("../includes/footer.php");
?>