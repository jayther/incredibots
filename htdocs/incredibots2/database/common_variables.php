<?php
$ENCRYPT_ENABLE   = 0;

## General Information
$WEBMASTER        = "oliver@grubbygames.com";
$EXPECTED_VERSION = "0.03";

## Game Information
$GAME          = "Incredibots";
$SCORE_LIMIT   = 10;
$LEVEL_OVERALL = 99999;
$DEFAULT_ROBOT_NAME = "_ReplayRobot";
$DEFAULT_REPLAY_NAME = "_ScoreReplay";
$DEFAULT_CHALLENGE_NAME = "_DefaultChallenge";
$PUBLIC_USER = "_Public";
$RESULTS_PER_PAGE = 50;
$RATING_FEATURED_THRESHOLD = 8.0;
$RATING_NUM_VOTES_THRESHOLD = 10;

# Amazon credentials
define('AWS_ACCESS_KEY_ID', '*****');
define('AWS_SECRET_ACCESS_KEY', '*****');
$TBL[BANNED]     = "banned";
$TBL[LOG]        = "log";
$TBL[ROBOTS]     = "robots2";
$TBL[ROBOT_DATA] = "robot_data";
$TBL[REPLAYS]    = "replays2";
$TBL[REPLAY_DATA]= "replay_data";
$TBL[CHALLENGES] = "challenges2";
$TBL[SCORES]     = "scores2";
$TBL[PROFANITY]  = "profanity";

## Database Information (for phpbb_users table)
$DATABASE_SERVER = "localhost:3306";
$DATABASE        = "IncredibotsData";
$DATABASE_USER   = "incredibot";
$DATABASE_PASS   = "*****";
$TBL[USERS]      = "phpbb_users";

## Username Constants
$MIN_USER_LENGTH = 1;
$MAX_USER_LENGTH = 25;
$MAX_USER_SUGGESTIONS = 3;
$MAX_USER_INDEX_SIZE = 9;

## Use REMOTE_ADDR when not on a cached webserver
#$REMOTE_ADDR     = "HTTP_X_FORWARDED_FOR";
$REMOTE_ADDR     = "REMOTE_ADDR";

$LOG_ENABLE[s] = true;     # SERVER
$LOG_ENABLE[h] = true;     # HTML
$LOG_ENABLE[n] = true;
#$LOG_ENABLE[d] = true;
$LOG_ENABLE[e] = true;
$LOG_PREFIX[s] = "";
$LOG_PREFIX[h] = "";
$LOG_PREFIX[n] = "<B>NOTE:</B>  ";
$LOG_PREFIX[d] = "<B>DEBUG:</B>  ";
$LOG_PREFIX[e] = "<B>ERROR:</B>  ";

$VALID_QS_ARGS[0]  = "op";
$VALID_QS_ARGS[1]  = "user";
$VALID_QS_ARGS[2]  = "version";
$VALID_QS_ARGS[3]  = "score";
$VALID_QS_ARGS[4]  = "name";
$VALID_QS_ARGS[5]  = "desc";
$VALID_QS_ARGS[6]  = "data";
$VALID_QS_ARGS[7]  = "challenge";
$VALID_QS_ARGS[8]  = "robot";
$VALID_QS_ARGS[9]  = "id";
$VALID_QS_ARGS[10] = "replayLength";
$VALID_QS_ARGS[11] = "cs";
$VALID_QS_ARGS[12] = "r";
$VALID_QS_ARGS[13] = "password";
$VALID_QS_ARGS[14] = "shared";
$VALID_QS_ARGS[15] = "wclass";
$VALID_QS_ARGS[16] = "daily";
$VALID_QS_ARGS[17] = "personal";
$VALID_QS_ARGS[18] = "sortType";
$VALID_QS_ARGS[19] = "sortPeriod";
$VALID_QS_ARGS[20] = "allowEdit";
$VALID_QS_ARGS[21] = "page";
$VALID_QS_ARGS[22] = "rating";
$VALID_QS_ARGS[23] = "featured";
$VALID_QS_ARGS[24] = "prop";
$VALID_QS_ARGS[25] = "challenge";
$VALID_QS_ARGS[26] = "search";

$CHALLENGES[0] = "Sandbox Mode";
$CHALLENGES[1] = "Off Road";
$CHALLENGES[2] = "Long Jump";
$CHALLENGES[3] = "Hurdles";
$CHALLENGES[4] = "Monkey Bars";
$CHALLENGES[5] = "Dump";
$CHALLENGES[6] = "Climb";
$CHALLENGES[7] = "Fish";
$CHALLENGES[8] = "Archery";
$CHALLENGES[9] = "Obstacle Course";

$DIFFICULTIES[0] = "Regular";
$DIFFICULTIES[1] = "Hard";
$DIFFICULTIES[2] = "Advanced";

$NUM_ADMINS = 28;
$ADMIN_USERS[0] = "Oliver";
$ADMIN_USERS[1] = "Ryan Clark";
$ADMIN_USERS[2] = "aaaaajon";
$ADMIN_USERS[3] = "andreas002";
$ADMIN_USERS[4] = "BillyJimBob";
$ADMIN_USERS[5] = "EMDF";
$ADMIN_USERS[6] = "fighterlegend";
$ADMIN_USERS[7] = "Sruixan";
$ADMIN_USERS[8] = "Illume";
$ADMIN_USERS[9] = "Cheeseyx";
$ADMIN_USERS[10] = "Leafsnail";
$ADMIN_USERS[11] = "bigjohnpalmer";
$ADMIN_USERS[12] = "jayther";
$ADMIN_USERS[13] = "Spedione";
$ADMIN_USERS[14] = "Thax";
$ADMIN_USERS[15] = "b0tman";
$ADMIN_USERS[16] = "zom";
$ADMIN_USERS[17] = "KyuubisSlave";
$ADMIN_USERS[18] = "Redstater";
$ADMIN_USERS[19] = "rutgersemp";
$ADMIN_USERS[20] = "Euphrates";
$ADMIN_USERS[21] = "lakeeriesuperstar";
$ADMIN_USERS[22] = "SilverGun";
$ADMIN_USERS[23] = "mattbob";
$ADMIN_USERS[24] = "bowman9898";
$ADMIN_USERS[25] = "pandm";
$ADMIN_USERS[26] = "dark dan21";
$ADMIN_USERS[27] = "willempiee";

# COMMENT FORUM INFO
$COMMENT_ROBOT_FORUM = 2;
$COMMENT_REPLAY_FORUM = 7;
$COMMENT_SCORE_FORUM = 8;
$COMMENT_CHALLENGE_FORUM = 24;
$COMMENT_USERID = 7;
$REPORT_FORUM = 5;

# ERROR CODES
$LOG_CODE[QS_EMPTY]           = 15;
$LOG_CODE[QS_LENGTH]          = 1;
$LOG_CODE[QS_CS_MISMATCH]     = 2;
$LOG_CODE[QS_ARG]             = 3;
$LOG_CODE[QS_OP]              = 4;
$LOG_CODE[PERMISSION]         = 5;
$LOG_CODE[ROBOT_NO_EXIST]     = 6;
$LOG_CODE[IP_BANNED]          = 7;
$LOG_CODE[WRONG_PASSWORD]     = 8;
$LOG_CODE[USER_EXISTS]        = 9;
$LOG_CODE[USER_NO_EXIST]      = 10;
$LOG_CODE[USER_LENGTH]        = 11;
$LOG_CODE[USER_CHARS]         = 12;
$LOG_CODE[USER_PROFANE]       = 13;
$LOG_CODE[PASSWORD_MISMATCH]  = 14;
$LOG_CODE[SQL_QUERY]          = 16;
$LOG_CODE[WRONG_VERSION]      = 17;
$LOG_CODE[REPLAY_NO_EXIST]    = 18;
$LOG_CODE[NO_SUBSCRIPTION]    = 19;
$LOG_CODE[SUBSCRIPTION_EXPIRED]= 20;
$LOG_CODE[CHALLENGE_NO_EXIST] = 21;
$LOG_CODE[BUG_OVERALL_SB]     = 22;
$LOG_CODE[IP_NO_COUNTRY]      = 23;

function __autoload($className) {
    $filePath = str_replace('_', DIRECTORY_SEPARATOR, $className) . '.php';
    $includePaths = explode(PATH_SEPARATOR, get_include_path());
    foreach($includePaths as $includePath){
        if(file_exists($includePath . DIRECTORY_SEPARATOR . $filePath)){
            require_once $filePath;
            return;
        }
    }
}


?>

