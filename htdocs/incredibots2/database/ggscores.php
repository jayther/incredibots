<?php
   include "common.php";

   ##  Check if QUERY_STRING has been specified
   if ($_SERVER[QUERY_STRING] == "") {
      logmsg("sql","",$LOG_CODE[QS_EMPTY],$db);
      die("ERROR$LOG_CODE[QS_EMPTY]");
   }

   ## Decrypt and assign QUERY_STRING variables
   if ($ENCRYPT_ENABLE == 1) {
      #$decrypted_qs = decrypt($_SERVER[QUERY_STRING], $db);
   } else {
      $decrypted_qs = $_SERVER[QUERY_STRING];
   }

   ## Rebuild query string
   $qs = rebuild_qs($decrypted_qs, $db);

   if ($qs[version] != $EXPECTED_VERSION && $qs[op] != "downloadReplay") {
      die("ERROR$LOG_CODE[WRONG_VERSION]");
   }

   switch($qs[op]) {
      case "addUser":
         include "ggscores_add_user.php";
         break;

      case "login":
         include "ggscores_login_user.php";
         break;

      case "goldLogin":
         include "ggscores_login_gold_user.php";
         break;

      case "uploadRobot":
         include "ggscores_upload_robot.php";
         break;

      case "getRobots":
         include "ggscores_get_robots.php";
         break;

      case "downloadRobot":
         include "ggscores_download_robot.php";
         break;

      case "deleteRobot":
         include "ggscores_delete_robot.php";
         break;

      case "uploadReplay":
         include "ggscores_upload_replay.php";
         break;

      case "getReplays":
         include "ggscores_get_replays.php";
         break;

      case "downloadReplay":
         include "ggscores_download_replay.php";
         break;

      case "deleteReplay":
         include "ggscores_delete_replay.php";
         break;

      case "uploadChallenge":
         include "ggscores_upload_challenge.php";
         break;

      case "getChallenges":
         include "ggscores_get_challenges.php";
         break;

      case "downloadChallenge":
         include "ggscores_download_challenge.php";
         break;

      case "deleteChallenge":
         include "ggscores_delete_challenge.php";
         break;

      case "getScores":
         include "ggscores_get_scores.php";
         break;

      case "commentRobot":
         include "ggscores_comment_robot.php";
         break;

      case "commentReplay":
         include "ggscores_comment_replay.php";
         break;

      case "commentChallenge":
         include "ggscores_comment_challenge.php";
         break;

      case "reportRobot":
         include "ggscores_report_robot.php";
         break;

      case "reportReplay":
         include "ggscores_report_replay.php";
         break;

      case "reportChallenge":
         include "ggscores_report_challenge.php";
         break;

      case "rateRobot":
         include "ggscores_rate_robot.php";
         break;

      case "rateReplay":
         include "ggscores_rate_replay.php";
         break;

      case "rateChallenge":
         include "ggscores_rate_challenge.php";
         break;

      case "featureRobot":
         include "ggscores_feature_robot.php";
         break;

      case "featureReplay":
         include "ggscores_feature_replay.php";
         break;

      case "featureChallenge":
         include "ggscores_feature_challenge.php";
         break;

      default:
         die("ERROR$LOG_CODE[QS_OP]");
   }
?>
