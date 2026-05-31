package General
{
	import Box2D.Collision.b2AABB;
	import Box2D.Common.Math.b2Vec2;
	
	import Game.*;
	
	import Parts.*;
	
	import flash.events.*;
	import flash.net.*;
	import flash.utils.ByteArray;
	import flash.utils.Timer;
	
	import mx.utils.Base64Decoder;
	import mx.utils.Base64Encoder;

	public class Database
	{
		public static var waitingForResponse:Boolean = false;
		public static var curTransactionType:int = 0;
		public static var curAction:int;
		public static var deleteNumber:int;
		public static var errorOccurred:Boolean = false;
		public static var versionErrorOccurred:Boolean = false;
		public static var nonfatalErrorOccurred:Boolean = false;
		public static var lastErrorMsg:String;
		private static var timeoutTimer:Timer;
		
		private static var loader:URLLoader;
		private static var latestCompletionFunction:Function;
		
		public static var robotList:Array;
		public static var replayList:Array;
		public static var scoreList:Array;
		public static var challengeList:Array;

		public static var robotType:int;
		public static var replayType:int;
		public static var scoreType:int;
		public static var challengeType:int;
		public static var curRobotPage:int = 1;
		public static var curReplayPage:int = 1;
		public static var curScorePage:int = 1;
		public static var curChallengePage:int = 1;
		public static var numPages:int = -1;
		public static var highScoresChallenge:String = "";
		public static var highScoresChallengeName:String = "";
		public static var highScoresSortType:int = -1;
		public static var highScoresDaily:Boolean = false;
		public static var highScoresPersonal:Boolean = false;
		public static var curSortType:int = 1;
		public static var curSortPeriod:int = -1;
		public static var curShared:Boolean = true;
		public static var curSearch:String = "";
		
		public static const NORMAL:int = 0;
		public static const SHARED:int = 1;
		public static const ALLTIME:int = 2;
		public static const DAILY:int = 3;
		public static const PERSONAL:int = 4;
		
		public static const SORT_BY_SCORE:int = -1;
		public static const SORT_BY_VIEW_COUNT:int = 0;
		public static const SORT_BY_CREATION_TIME:int = 1;
		public static const SORT_BY_EDIT_TIME:int = 2;
		public static const SORT_ALPHABETICALLY:int = 3;
		public static const SORT_BY_RATING:int = 4;
		
		public static const SORT_PERIOD_FEATURED:int = -1;
		public static const SORT_PERIOD_ALLTIME:int = 0;
		public static const SORT_PERIOD_TODAY:int = 1;
		public static const SORT_PERIOD_7DAYS:int = 2;
		public static const SORT_PERIOD_30DAYS:int = 3;
		public static const SORT_PERIOD_PROP:int = 4;
		
		public static const NUM_ACTIONS:int = 28;
		public static const ACTION_SAVE_ROBOT:int = 0;
		public static const ACTION_GET_ROBOT_DATA:int = 1;
		public static const ACTION_LOAD_ROBOT:int = 2;
		public static const ACTION_DELETE_ROBOT:int = 3;
		public static const ACTION_SAVE_REPLAY:int = 4;
		public static const ACTION_GET_REPLAY_DATA:int = 5;
		public static const ACTION_LOAD_REPLAY:int = 6;
		public static const ACTION_DELETE_REPLAY:int = 7;
		public static const ACTION_GET_SCORE_DATA:int = 8;
		public static const ACTION_ADD_USER:int = 9;
		public static const ACTION_LOGIN:int = 10;
		public static const ACTION_COMMENT_ROBOT:int = 11;
		public static const ACTION_COMMENT_REPLAY:int = 12;
		public static const ACTION_REPORT_ROBOT:int = 13;
		public static const ACTION_REPORT_REPLAY:int = 14;
		public static const ACTION_RATE_ROBOT:int = 15;
		public static const ACTION_RATE_REPLAY:int = 16;
		public static const ACTION_FEATURE_ROBOT:int = 17;
		public static const ACTION_FEATURE_REPLAY:int = 18;
		public static const ACTION_LOGIN_GOLD:int = 19;
		public static const ACTION_SAVE_CHALLENGE:int = 20;
		public static const ACTION_GET_CHALLENGE_DATA:int = 21;
		public static const ACTION_LOAD_CHALLENGE:int = 22;
		public static const ACTION_DELETE_CHALLENGE:int = 23;
		public static const ACTION_COMMENT_CHALLENGE:int = 24;
		public static const ACTION_REPORT_CHALLENGE:int = 25;
		public static const ACTION_RATE_CHALLENGE:int = 26;
		public static const ACTION_FEATURE_CHALLENGE:int = 27;
		
		private static const WRONG_VERSION_CODE:int = 17;

		public static const VERSION_STRING_FOR_REPLAYS:String = "0.03";
		private static const BASE_URL:String = "http://localhost:8888/incredibots2/database/ggscores.php?version=" + VERSION_STRING_FOR_REPLAYS + "&";

		private static const UNKNOWN_MESSAGE:String = "UNKNOWN";
		private static const IO_MESSAGE:String = "An I/O error has occurred.";
		private static const SECURITY_MESSAGE:String = "A security error has occurred.";
		private static const NO_DATA_MESSAGE:String = "An unknown error has occurred.";
		private static const EXCEPTION_MESSAGE:String = "An error has occurred.";
		private static const ERROR_MESSAGES:Array = ["Failed to connect to the server.", 
													 "A URL error has occurred.",
													 "A URL error has occurred.",
													 "A URL error has occurred.",
													 "A URL error has occurred.",
													 "You don't have permission to access that robot.",
													 "An invalid robot ID was used.",
													 "An unknown error has occurred (code 7).",
													 "An incorrect password was used.",
													 "The given username is already in use.",
													 "An invalid username was used.",
													 "The given name is too long.",
													 "The given name contains invalid characters.",
													 "The given name contains profanity.",
													 "An unknown error has occurred (code 14).",
													 "A URL error has occurred.",
													 "A database error has occurred.",
													 "You are playing an old version of IncrediBots.  Click OK to redirect to the current version.",
													 "An invalid replay ID was used.",
													 "Sorry, that user is not an IncrediBots supporter. Click Subscribe to become one.",
													 "Your IncrediBots Gold subscription has expired.  Click Subscribe to renew.",
													 "An invalid challenge ID was used."];
				
		private static const TIMEOUT_SECONDS:int = 20;
		
		private static function Encrypt(str:String):String {
			// encryption algorithm removed
			return str;
		}
		
		public static function AddUser(username:String, password:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=addUser&user=" + escape(username) + "&password=" + MD5.encrypt(password)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_ADD_USER;
			nonfatalErrorOccurred = true;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function Login(username:String, password:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=login&user=" + escape(username) + "&password=" + MD5.encrypt(password)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOGIN;
			nonfatalErrorOccurred = true;
			latestCompletionFunction = completionFunction;
			StartTimer();
			waitingForResponse = true;
			curTransactionType = curAction;
		}

		public static function LoginGold(username:String, password:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=goldLogin&user=" + escape(username) + "&password=" + MD5.encrypt(password)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOGIN_GOLD;
			nonfatalErrorOccurred = true;
			latestCompletionFunction = completionFunction;
			StartTimer();
			waitingForResponse = true;
			curTransactionType = curAction;
		}

		public static function SaveRobot(user:String, password:String, robot:Robot, name:String, desc:String, shared:int, allowEdits:int, prop:int, challenge:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			var partData:ByteArray = PutRobotIntoByteArray(robot);
			partData.compress();
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=uploadRobot&user=" + escape(user) + "&password=" + password + "&shared=" + shared + "&allowEdit=" + allowEdits + "&prop=" + prop + (name == null ? "" : "&name=" + escape(name)) + (desc == null ? "" : "&desc=" + escape(desc)) + (challenge == "" ? "" : "&challenge=" + challenge)));
			request.data = partData;
			request.method = URLRequestMethod.POST;
			request.contentType = "application/octet-stream";
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_SAVE_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}

		public static function ExportRobot(robot:Robot, name:String, desc:String, shared:int, allowEdits:int, prop:int, completionFunction:Function):void {
			var partData:ByteArray = PutRobotIntoByteArray(robot);
			var exportData:ByteArray = new ByteArray();
			exportData.writeUTF(name);
			exportData.writeUTF(desc);
			exportData.writeInt(shared);
			exportData.writeInt(allowEdits);
			exportData.writeInt(prop);
			partData.position = 0;
			exportData.writeBytes(partData);
			exportData.compress();
			exportData.position = 0;
			
			var encoder:Base64Encoder = new Base64Encoder();
			encoder.encodeBytes(exportData);
			completionFunction(encoder.toString(), "robot");
		}

		public static function ExportReplay(replay:Replay, name:String, desc:String, robotID:String, robot:Robot, score:int, challenge:String, shared:int, completionFunction:Function):void {
			var robotData:ByteArray = PutRobotIntoByteArray(robot);
			robotData.compress();
			var replayData:ByteArray = PutReplayIntoByteArray(replay);
			replayData.compress();
			var exportData:ByteArray = new ByteArray();
			exportData.writeInt(replayData.length);
			exportData.writeInt(robotData.length);
			replayData.position = 0;
			while (replayData.position != replayData.length) {
				exportData.writeByte(replayData.readByte());
			}
			robotData.position = 0;
			while (robotData.position != robotData.length) {
				exportData.writeByte(robotData.readByte());
			}
			exportData.writeUTF(name);
			exportData.writeUTF(desc);
			exportData.writeUTF(robotID);
			exportData.writeInt(score);
			exportData.writeUTF(challenge);
			exportData.writeInt(shared);
			exportData.compress();
			exportData.position = 0;
			
			var encoder:Base64Encoder = new Base64Encoder();
			encoder.encodeBytes(exportData);
			completionFunction(encoder.toString(), "replay");
		}

		public static function ExportChallenge(challenge:Challenge, name:String, desc:String, shared:int, allowEdits:int, completionFunction:Function):void {
			var challengeData:ByteArray = PutChallengeIntoByteArray(challenge);
			var exportData:ByteArray = new ByteArray();
			exportData.writeUTF(name);
			exportData.writeUTF(desc);
			exportData.writeInt(shared);
			exportData.writeInt(allowEdits);
			challengeData.position = 0;
			exportData.writeBytes(challengeData);
			exportData.compress();
			exportData.position = 0;

			var encoder:Base64Encoder = new Base64Encoder();
			encoder.encodeBytes(exportData);
			completionFunction(encoder.toString(), "challenge");
		}

		public static function GetRobotData(user:String, password:String, shared:Boolean, sortType:int, sortPeriod:int, page:int, search:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			robotType = (shared ? SHARED : NORMAL);
			curShared = shared;
			curSortType = sortType;
			curSortPeriod = sortPeriod;
			curRobotPage = page;
			curSearch = search;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=getRobots&user=" + (shared ? "_Public" : escape(user)) + "&password=" + password + "&sortType=" + sortType + "&sortPeriod=" + sortPeriod + "&page=" + page + "&search=" + escape(search)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_GET_ROBOT_DATA;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function LoadRobot(user:String, password:String, number:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=downloadRobot&user=" + escape(user) + "&password=" + password + "&id=" + robotList[number].id));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.BINARY;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOAD_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function LoadRobotByID(robotID:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=downloadRobot&user=_Public&password=blah&id=" + robotID));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.BINARY;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOAD_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function DeleteRobot(user:String, password:String, number:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=deleteRobot&user=" + escape(user) + "&password=" + password + "&id=" + robotList[number].id));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_DELETE_ROBOT;
			deleteNumber = number;
			nonfatalErrorOccurred = true;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function SaveReplay(user:String, password:String, replay:Replay, name:String, desc:String, robotID:String, robot:Robot, score:int, challenge:String, shared:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			var replayAndRobot:ByteArray = new ByteArray();
			var replayData:ByteArray = PutReplayIntoByteArray(replay);
			replayData.compress();
			replayData.position = 0;
			while (replayData.position != replayData.length) {
				replayAndRobot.writeByte(replayData.readByte());
			}
			
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=uploadReplay&user=" + escape(user) + "&password=" + password + "&shared=" + shared + (name == null ? "" : "&name=" + escape(name)) + (desc == null ? "" : "&desc=" + escape(desc)) + "&robot=" + robotID + "&replayLength=" + replayAndRobot.length + "&score=" + score + "&challenge=" + challenge));
			
			if (robotID == "") {
				var robotData:ByteArray = PutRobotIntoByteArray(robot);
				robotData.compress();
				robotData.position = 0;
				while (robotData.position != robotData.length) {
					replayAndRobot.writeByte(robotData.readByte());
				}
			}
			
			request.data = replayAndRobot;
			request.method = URLRequestMethod.POST;
			request.contentType = "application/octet-stream";
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_SAVE_REPLAY;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function GetReplayData(user:String, password:String, shared:Boolean, sortType:int, sortPeriod:int, page:int, search:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			replayType = (shared ? SHARED : NORMAL);
			curShared = shared;
			curSortType = sortType;
			curSortPeriod = sortPeriod;
			curReplayPage = page;
			curSearch = search;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=getReplays&user=" + (shared ? "_Public" : escape(user)) + "&password=" + password + "&sortType=" + sortType + "&sortPeriod=" + sortPeriod + "&page=" + page + "&search=" + escape(search)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_GET_REPLAY_DATA;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function LoadReplay(user:String, password:String, number:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=downloadReplay&user=" + escape(user) + "&password=" + password + "&id=" + replayList[number].id + "&robot=" + replayList[number].robotID));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.BINARY;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOAD_REPLAY;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function LoadReplayByID(replayID:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=downloadReplay&user=_Public&password=blah&id=" + replayID + "&robot=-1"));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.BINARY;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOAD_REPLAY;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function LoadReplayFromScore(user:String, password:String, number:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=downloadReplay&user=" + escape(user) + "&password=" + password + "&id=" + scoreList[number].replayID + "&robot=" + scoreList[number].robotID));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.BINARY;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOAD_REPLAY;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function DeleteReplay(user:String, password:String, number:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=deleteReplay&user=" + escape(user) + "&password=" + password + "&id=" + replayList[number].id));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_DELETE_REPLAY;
			deleteNumber = number;
			nonfatalErrorOccurred = true;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function GetScoreData(user:String, password:String, challenge:String, daily:Boolean, personal:Boolean, sortType:int, page:int, search:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			highScoresChallenge = challenge;
			highScoresDaily = daily;
			highScoresPersonal = personal;
			scoreType = (daily ? DAILY : (personal ? PERSONAL : ALLTIME));
			highScoresSortType = sortType;
			curScorePage = page;
			curSearch = search;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=getScores&user=" + escape(user) + "&password=" + password + "&challenge=" + challenge + "&daily=" + (daily ? 1 : 0) + "&personal=" + (personal ? 1 : 0) + "&sortType=" + sortType + "&page=" + page + "&search=" + escape(search)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_GET_SCORE_DATA;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}

		public static function SaveChallenge(user:String, password:String, challenge:Challenge, name:String, desc:String, allParts:Array, shared:int, allowEdits:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			challenge.allParts = allParts;
			var challengeData:ByteArray = PutChallengeIntoByteArray(challenge);
			challengeData.compress();
			
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=uploadChallenge&user=" + escape(user) + "&password=" + password + "&shared=" + shared + "&allowEdit=" + allowEdits + (name == null ? "" : "&name=" + escape(name)) + (desc == null ? "" : "&desc=" + escape(desc))));
			
			request.data = challengeData;
			request.method = URLRequestMethod.POST;
			request.contentType = "application/octet-stream";
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_SAVE_CHALLENGE;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}

		public static function GetChallengeData(user:String, password:String, shared:Boolean, sortType:int, sortPeriod:int, page:int, search:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			challengeType = (shared ? SHARED : NORMAL);
			curShared = shared;
			curSortType = sortType;
			curSortPeriod = sortPeriod;
			curChallengePage = page;
			curSearch = search;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=getChallenges&user=" + (shared ? "_Public" : escape(user)) + "&password=" + password + "&sortType=" + sortType + "&sortPeriod=" + sortPeriod + "&page=" + page + "&search=" + escape(search)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_GET_CHALLENGE_DATA;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}

		public static function LoadChallenge(user:String, password:String, number:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=downloadChallenge&user=" + escape(user) + "&password=" + password + "&id=" + challengeList[number].id));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.BINARY;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOAD_CHALLENGE;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function LoadChallengeByID(challengeID:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=downloadChallenge&user=_Public&password=blah&id=" + challengeID));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.BINARY;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_LOAD_CHALLENGE;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}

		public static function DeleteChallenge(user:String, password:String, number:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=deleteChallenge&user=" + escape(user) + "&password=" + password + "&id=" + challengeList[number].id));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener("complete", completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_DELETE_CHALLENGE;
			deleteNumber = number;
			nonfatalErrorOccurred = true;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}

		public static function CommentOnRobot(robotID:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=commentRobot&id=" + robotID));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_COMMENT_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}

		public static function CommentOnReplay(replayID:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=commentReplay&id=" + replayID));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_COMMENT_REPLAY;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function CommentOnChallenge(challengeID:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=commentChallenge&id=" + challengeID));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_COMMENT_CHALLENGE;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function ReportRobot(robotID:String, user:String, msg:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=reportRobot&id=" + robotID + "&user=" + escape(user) + "&desc=" + escape(msg)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_REPORT_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function ReportReplay(replayID:String, user:String, msg:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=reportReplay&id=" + replayID + "&user=" + escape(user) + "&desc=" + escape(msg)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_REPORT_REPLAY;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function ReportChallenge(challengeID:String, user:String, msg:String, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=reportChallenge&id=" + challengeID + "&user=" + escape(user) + "&desc=" + escape(msg)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_REPORT_CHALLENGE;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function RateRobot(robotID:String, rating:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=rateRobot&id=" + robotID + "&rating=" + rating));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_RATE_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function RateReplay(replayID:String, rating:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=rateReplay&id=" + replayID + "&rating=" + rating));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_RATE_REPLAY;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function RateChallenge(challengeID:String, rating:int, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=rateChallenge&id=" + challengeID + "&rating=" + rating));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_RATE_CHALLENGE;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function FeatureRobot(robotID:String, feature:Boolean, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=featureRobot&id=" + robotID + "&featured=" + (feature ? 1 : 0)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_FEATURE_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function FeatureReplay(replayID:String, feature:Boolean, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=featureReplay&id=" + replayID + "&featured=" + (feature ? 1 : 0)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_FEATURE_ROBOT;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function FeatureChallenge(challengeID:String, feature:Boolean, completionFunction:Function):void {
			if (waitingForResponse) return;
			loader = new URLLoader();
			var request:URLRequest = new URLRequest(Encrypt(BASE_URL + "op=featureChallenge&id=" + challengeID + "&featured=" + (feature ? 1 : 0)));
			request.method = URLRequestMethod.GET;
			loader.dataFormat = URLLoaderDataFormat.TEXT;
			loader.addEventListener(Event.COMPLETE, completionFunction);
			loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.addEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			loader.load(request);
			curAction = ACTION_FEATURE_CHALLENGE;
			latestCompletionFunction = completionFunction;
			StartTimer();
		}
		
		public static function FinishFeaturing(e:Event):Boolean {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") == 0) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return false;
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return false;
			} else {
				try {
					nonfatalErrorOccurred = false;
					return (parseInt(response) == 1);
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function FinishRating(e:Event):Boolean {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") == 0) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return false;
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return false;
			} else {
				try {
					nonfatalErrorOccurred = false;
					return (parseInt(response) == 1);
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function FinishCommenting(e:Event):int {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") == 0) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return -1;
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return -1;
			} else {
				try {
					nonfatalErrorOccurred = false;
					return parseInt(response);
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return -1;
			}
		}
		
		public static function FinishReporting(e:Event):int {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") == 0) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return -1;
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return -1;
			} else {
				try {
					nonfatalErrorOccurred = false;
					return parseInt(response);
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return -1;
			}
		}
		
		public static function FinishAddingUser(e:Event):String {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") == 0) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return "";
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return "";
			} else {
				nonfatalErrorOccurred = false;
				return response;
			}
		}
		
		public static function FinishLoggingIn(e:Event):String {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") == 0) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return "";
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return "";
			} else {
				nonfatalErrorOccurred = false;
				return response;
			}
		}

		public static function FinishSavingRobot(e:Event):String {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") != -1) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return "";
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return "";
			} else {
				return response;
			}
		}
		
		public static function FinishGettingRobotData(e:Event):Boolean {
			StopTimer();
			var str:String = e.target.data.substring(4);
			if (str.search("ERROR") != -1 && str.search("ERROR") < 5) {
				str = str.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(str)]);
				return false;
			} else {
				try {
					numPages = parseInt(str.substr(0, str.indexOf("\n")));
					str = str.substr(str.indexOf("\n") + 1);
					robotList = new Array();
					while (str.length > 0) {
						var curRobot:* = new Object();
						curRobot.id = str.substr(0, str.indexOf("\t"));
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.user = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.name = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.description = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.editable = (parseInt(str.substr(0, str.indexOf("\t"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.shared = (parseInt(str.substr(0, str.indexOf("\t"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.viewCount = parseInt(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.createTime = ParseTimestamp(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.editTime = ParseTimestamp(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.rating = parseFloat(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.numRatings = parseInt(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.featured = (parseInt(str.substr(0, str.indexOf("\t"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.prop = (parseInt(str.substr(0, str.indexOf("\t"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\t") + 1);
						curRobot.challenge = str.substr(0, str.indexOf("\n"));
						str = str.substr(str.indexOf("\n") + 1);
						robotList.push(curRobot);
					}
					return true;
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function ImportRobot(robotStr:String):Robot {
			var decoder:Base64Decoder = new Base64Decoder();
			decoder.decode(robotStr);
			var b:ByteArray = decoder.toByteArray();
			b.uncompress();
			
			b.readUTF();
			b.readUTF();
			b.readInt();
			b.readInt();
			ControllerGame.potentialRobotPublic = true;
			ControllerGame.potentialRobotEditable = true;
			b.readInt();
			return ExtractRobotFromByteArray(b);
		}
		
		public static function ImportReplay(replayStr:String):Array {
			var decoder:Base64Decoder = new Base64Decoder();
			decoder.decode(replayStr);
			var b:ByteArray = decoder.toByteArray();
			b.uncompress();
			var replayLength:int = b.readInt();
			var robotLength:int = b.readInt();
			var replayData:ByteArray = new ByteArray();
			var robotData:ByteArray = new ByteArray();
			while (b.position < replayLength + 8) {
				replayData.writeByte(b.readByte());
			}
			replayData.uncompress();
			while (b.position < replayLength + robotLength + 8) {
				robotData.writeByte(b.readByte());
			}
			robotData.uncompress();
			var replay:Replay = ExtractReplayFromByteArray(replayData);
			var robot:Robot = ExtractRobotFromByteArray(robotData);
			
			b.readUTF();
			b.readUTF();
			b.readUTF();
			b.readInt();
			b.readUTF();
			ControllerGame.potentialReplayPublic = true;
			
			return [replay, robot];
		}
		
		public static function ImportChallenge(challengeStr:String):Challenge {
			var decoder:Base64Decoder = new Base64Decoder();
			decoder.decode(challengeStr);
			var b:ByteArray = decoder.toByteArray();
			b.uncompress();
			
			b.readUTF();
			b.readUTF();
			b.readInt();
			b.readInt();
			ControllerGame.potentialChallengePublic = true;
			ControllerGame.potentialChallengeEditable = true;
			return ExtractChallengeFromByteArray(b);
		}
		
		public static function FinishLoadingRobot(e:Event):Robot {
			StopTimer();
			var responseData:ByteArray = StripNewlinesAndExtractByte(e.target.data);
			if (responseData.length == 6 || responseData.length == 7) {
				var errorStr:String = responseData.readUTFBytes(5);
				if (errorStr == "ERROR") {
					ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(responseData.readUTFBytes(responseData.bytesAvailable))]);
					return null;
				} else {
					responseData.position = 0;
				}
			} else if (responseData.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return null;
			}
			try {
				var robotLengthStr:String = "";
				while (responseData.position != responseData.length) {
					var b:int = responseData.readByte();
					if (b == 10) break;
					else robotLengthStr = robotLengthStr.concat(String.fromCharCode(b));
				}
				var robotLength:int = parseInt(robotLengthStr);
				responseData = StripNewlines(responseData);
				
				var robotData:ByteArray = new ByteArray();
				for (var i:int = 0; i < robotLength; i++) {
					robotData.writeByte(responseData.readByte());
				}
				robotData.uncompress();
				robotData.position = 0;
				var robot:Robot = ExtractRobotFromByteArray(robotData);
				
				var challengeData:ByteArray = new ByteArray();
				while (responseData.position != responseData.length) {
					challengeData.writeByte(responseData.readByte());
				}
				if (challengeData.length > 0) {
					challengeData.uncompress();
					challengeData.position = 0;
					robot.challenge = ExtractChallengeFromByteArray(challengeData);
				}
				
				return robot;
			} catch (e:Error) {
				ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
			}
			return null;
		}
		
		public static function FinishDeletingRobot(e:Event):String {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") != -1) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return "";
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return "";
			} else {
				try {
					var id:String = robotList[deleteNumber].id;
					robotList = Util.RemoveFromArray(robotList[deleteNumber], robotList);
					nonfatalErrorOccurred = false;
					return id;
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return "";
			}
		}
		
		public static function FinishSavingReplay(e:Event):String {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") != -1) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return "";
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return "";
			} else {
				return response;
			}
		}
		
		public static function FinishGettingReplayData(e:Event):Boolean {
			StopTimer();
			var str:String = e.target.data.substring(4);
			if (str.search("ERROR") != -1 && str.search("ERROR") < 5) {
				str = str.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(str)]);
				return false;
			} else {
				try {
					numPages = parseInt(str.substr(0, str.indexOf("\n")));
					str = str.substr(str.indexOf("\n") + 1);
					replayList = new Array();
					while (str.length > 0) {
						var curReplay:* = new Object();
						curReplay.id = str.substr(0, str.indexOf("\t"));
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.user = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.name = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.description = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.robotID = str.substr(0, str.indexOf("\t"));
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.shared = (parseInt(str.substr(0, str.indexOf("\t"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.viewCount = parseInt(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.createTime = ParseTimestamp(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.editTime = ParseTimestamp(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.rating = parseFloat(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.numRatings = parseInt(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curReplay.featured = (parseInt(str.substr(0, str.indexOf("\n"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\n") + 1);
						replayList.push(curReplay);
					}
					return true;
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function FinishLoadingReplay(e:Event):Array {
			StopTimer();
			var responseData:ByteArray = StripNewlines(e.target.data);
			if (responseData.length == 6 || responseData.length == 7) {
				var errorStr:String = responseData.readUTFBytes(5);
				if (errorStr == "ERROR") {
					ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(responseData.readUTFBytes(responseData.bytesAvailable))]);
					return null;
				} else {
					responseData.position = 0;
				}
			} else if (responseData.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return null;
			}
			try {
				var replayLengthStr:String = "";
				while (responseData.position != responseData.length) {
					var b:int = responseData.readByte();
					if (b == 10) break;
					else replayLengthStr = replayLengthStr.concat(String.fromCharCode(b));
				}
				var replayLength:int = parseInt(replayLengthStr);
				responseData = StripNewlines(responseData);
				
				var replayData:ByteArray = new ByteArray();
				for (var i:int = 0; i < replayLength; i++) {
					replayData.writeByte(responseData.readByte());
				}
				replayData.uncompress();
				replayData.position = 0;
				
				// Uncomment the following code to print out the array of bytes
				/*var arr:Array = new Array();
				while (replayData.position != replayData.length) {
					arr.push(replayData.readByte());
				}
				replayData.position = 0;
				trace(arr);*/
				
				var replay:Replay = ExtractReplayFromByteArray(replayData);
				var robotData:ByteArray = new ByteArray();
				while (responseData.position != responseData.length) {
					robotData.writeByte(responseData.readByte());
				}
				robotData.uncompress();
				robotData.position = 0;
				
				// Uncomment the following code to print out the array of bytes
				/*arr = new Array();
				while (robotData.position != robotData.length) {
					arr.push(robotData.readByte());
				}
				robotData.position = 0;
				trace(arr);*/
				
				var robot:Robot = ExtractRobotFromByteArray(robotData);
				var replayAndRobot:Array = new Array();
				replayAndRobot.push(replay);
				replayAndRobot.push(robot);
				return replayAndRobot;
			} catch (e:Error) {
				ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
			}
			return null;
		}
		
		public static function FinishDeletingReplay(e:Event):Boolean {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") != -1) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return false;
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return false;
			} else {
				try {
					replayList = Util.RemoveFromArray(replayList[deleteNumber], replayList);
					nonfatalErrorOccurred = false;
					return true;
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function FinishSavingChallenge(e:Event):String {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") != -1) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return "";
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return "";
			} else {
				return response;
			}
		}
		
		public static function FinishGettingChallengeData(e:Event):Boolean {
			StopTimer();
			var str:String = e.target.data.substring(4);
			if (str.search("ERROR") != -1 && str.search("ERROR") < 5) {
				str = str.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(str)]);
				return false;
			} else {
				try {
					numPages = parseInt(str.substr(0, str.indexOf("\n")));
					str = str.substr(str.indexOf("\n") + 1);
					challengeList = new Array();
					while (str.length > 0) {
						var curChallenge:* = new Object();
						curChallenge.id = str.substr(0, str.indexOf("\t"));
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.user = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.name = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.description = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.editable = (parseInt(str.substr(0, str.indexOf("\t"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.shared = (parseInt(str.substr(0, str.indexOf("\t"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.viewCount = parseInt(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.createTime = ParseTimestamp(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.editTime = ParseTimestamp(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.rating = parseFloat(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.numRatings = parseInt(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curChallenge.featured = (parseInt(str.substr(0, str.indexOf("\n"))) == 1 ? true : false);
						str = str.substr(str.indexOf("\n") + 1);
						challengeList.push(curChallenge);
					}
					return true;
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function FinishLoadingChallenge(e:Event):Challenge {
			StopTimer();
			var responseData:ByteArray = StripNewlinesAndExtractByte(e.target.data);
			if (responseData.length == 6 || responseData.length == 7) {
				var errorStr:String = responseData.readUTFBytes(5);
				if (errorStr == "ERROR") {
					ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(responseData.readUTFBytes(responseData.bytesAvailable))]);
					return null;
				} else {
					responseData.position = 0;
				}
			} else if (responseData.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return null;
			}
			try {
				// Uncomment the following code to print out the array of bytes
				/*var arr:Array = new Array();
				while (responseData.position != responseData.length) {
					arr.push(responseData.readByte());
				}
				responseData.position = 0;
				trace(arr);*/

				responseData.uncompress();
				return ExtractChallengeFromByteArray(responseData);
			} catch (e:Error) {
				ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
			}
			return null;
		}
		
		public static function FinishDeletingChallenge(e:Event):Boolean {
			StopTimer();
			var response:String = e.target.data.substring(4);
			if (response.search("ERROR") != -1) {
				response = response.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(response)]);
				return false;
			} else if (response.length == 0) {
				ErrorHandler(new Event(""), NO_DATA_MESSAGE);
				return false;
			} else {
				try {
					challengeList = Util.RemoveFromArray(challengeList[deleteNumber], challengeList);
					nonfatalErrorOccurred = false;
					return true;
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function FinishGettingScoreData(e:Event):Boolean {
			StopTimer();
			var str:String = e.target.data.substring(4);
			if (str.search("ERROR") != -1 && str.search("ERROR") < 5) {
				str = str.substring(5);
				ErrorHandler(new Event(""), ERROR_MESSAGES[parseInt(str)]);
				return false;
			} else {
				try {
					numPages = parseInt(str.substr(0, str.indexOf("\n")));
					str = str.substr(str.indexOf("\n") + 1);
					highScoresChallengeName = str.substr(0, str.indexOf("\n"));
					str = str.substr(str.indexOf("\n") + 1);
					scoreList = new Array();
					while (str.length > 0) {
						var curScore:* = new Object();
						curScore.user = unescape(str.substr(0, str.indexOf("\t"))).replace(/\+/g, " ");
						str = str.substr(str.indexOf("\t") + 1);
						curScore.score = parseInt(str.substr(0, str.indexOf("\t")));
						str = str.substr(str.indexOf("\t") + 1);
						curScore.replayID = str.substr(0, str.indexOf("\t"));
						str = str.substr(str.indexOf("\t") + 1);
						curScore.robotID = str.substr(0, str.indexOf("\n"));
						str = str.substr(str.indexOf("\n") + 1);
						scoreList.push(curScore);
					}
					return true;
				} catch (e:Error) {
					ErrorHandler(new Event(""), EXCEPTION_MESSAGE);
				}
				return false;
			}
		}
		
		public static function StartTimer():void {
			timeoutTimer = new Timer(TIMEOUT_SECONDS * 1000);
			timeoutTimer.addEventListener(TimerEvent.TIMER, TimeoutHandler);
			timeoutTimer.start();
			waitingForResponse = true;
			curTransactionType = curAction;
		}
		
		public static function StopTimer():void {
			waitingForResponse = false;
			if (timeoutTimer) {
				timeoutTimer.stop();
				timeoutTimer.removeEventListener(TimerEvent.TIMER, TimeoutHandler);
			}
		}
		
		private static function TimeoutHandler(e:TimerEvent):void {
			loader.removeEventListener(Event.COMPLETE, latestCompletionFunction);
			loader.removeEventListener(SecurityErrorEvent.SECURITY_ERROR, ErrorHandler);
			loader.removeEventListener(IOErrorEvent.IO_ERROR, ErrorHandler);
			ErrorHandler(e, ERROR_MESSAGES[0]);
		}
		
		public static function ErrorHandler(e:Event, msg:String=UNKNOWN_MESSAGE):void {
			StopTimer();
			errorOccurred = true;
			if (msg == UNKNOWN_MESSAGE) {
				if (e is SecurityErrorEvent) {
					msg = SECURITY_MESSAGE;
				} else {
					msg = IO_MESSAGE;
				}
				lastErrorMsg = "Error: " + msg + "  Code: " + (e as ErrorEvent).text;
			} else {
				lastErrorMsg = "Error: " + msg;
			}
			if (msg == ERROR_MESSAGES[WRONG_VERSION_CODE]) {
				versionErrorOccurred = true;
			}
		}
		
		private static function IsPartOfRobot(p:Part, index:int, array:Array):Boolean {
			return p.drawAnyway;
		}
		
		private static function IsShape(p:Part, index:int, array:Array):Boolean {
			return (p is ShapePart);
		}
		
		private static function PutChallengeIntoByteArray(challenge:Challenge):ByteArray {
			var b:ByteArray = PutPartsIntoByteArray(challenge.allParts, new ByteArray());
			b.position = 0;
			var partData:Array = ExtractPartsFromByteArray(b);
			b.writeObject(challenge.settings);
			b.writeBoolean(challenge.circlesAllowed);
			b.writeBoolean(challenge.rectanglesAllowed);
			b.writeBoolean(challenge.trianglesAllowed);
			b.writeBoolean(challenge.fixedJointsAllowed);
			b.writeBoolean(challenge.rotatingJointsAllowed);
			b.writeBoolean(challenge.slidingJointsAllowed);
			b.writeBoolean(challenge.thrustersAllowed);
			b.writeBoolean(challenge.fixateAllowed);
			b.writeBoolean(challenge.mouseDragAllowed);
			b.writeBoolean(challenge.botControlAllowed);
			b.writeDouble(challenge.minDensity);
			b.writeDouble(challenge.maxDensity);
			b.writeDouble(challenge.maxRJStrength);
			b.writeDouble(challenge.maxRJSpeed);
			b.writeDouble(challenge.maxSJStrength);
			b.writeDouble(challenge.maxSJSpeed);
			b.writeDouble(challenge.maxThrusterStrength);
			b.writeObject(challenge.buildAreas);
			var allShapes:Array = partData.filter(IsShape);
			for (var i:int = challenge.winConditions.length - 1; i >= 0; i--) {
				if (challenge.winConditions[i].shape1) {
					for (var j:int = 0; j < allShapes.length; j++) {
						if (challenge.winConditions[i].shape1.equals(allShapes[j])) {
							challenge.winConditions[i].shape1Index = j;
						}
					}
				}
				if (challenge.winConditions[i].shape2) {
					for (j = 0; j < allShapes.length; j++) {
						if (challenge.winConditions[i].shape2.equals(allShapes[j])) {
							challenge.winConditions[i].shape2Index = j;
						}
					}
				}
				if ((challenge.winConditions[i].subject == 0 && challenge.winConditions[i].shape1Index == -1) || (challenge.winConditions[i].object > 4 && challenge.winConditions[i].shape2Index == -1)) {
					challenge.winConditions = Util.RemoveFromArray(challenge.winConditions[i], challenge.winConditions);
				}
			}
			for (i = challenge.lossConditions.length - 1; i >= 0; i--) {
				if (challenge.lossConditions[i].shape1) {
					for (j = 0; j < allShapes.length; j++) {
						if (challenge.lossConditions[i].shape1.equals(allShapes[j])) {
							challenge.lossConditions[i].shape1Index = j;
						}
					}
				}
				if (challenge.lossConditions[i].shape2) {
					for (j = 0; j < allShapes.length; j++) {
						if (challenge.lossConditions[i].shape2.equals(allShapes[j])) {
							challenge.lossConditions[i].shape2Index = j;
						}
					}
				}
				if ((challenge.lossConditions[i].subject == 0 && challenge.lossConditions[i].shape1Index == -1) || (challenge.lossConditions[i].object > 4 && challenge.lossConditions[i].shape2Index == -1)) {
					challenge.lossConditions = Util.RemoveFromArray(challenge.lossConditions[i], challenge.lossConditions);
				}
			}
			b.writeObject(challenge.winConditions);
			b.writeObject(challenge.lossConditions);
			for (i = 0; i < challenge.winConditions.length; i++) {
				challenge.winConditions[i].shape1Index = -1;
				challenge.winConditions[i].shape2Index = -1;
			}
			for (i = 0; i < challenge.lossConditions.length; i++) {
				challenge.lossConditions[i].shape1Index = -1;
				challenge.lossConditions[i].shape2Index = -1;
			}
			b.writeBoolean(challenge.winConditionsAnded);
			b.writeFloat(challenge.cameraX);
			b.writeFloat(challenge.cameraY);
			b.writeFloat(challenge.zoomLevel);
			b.writeBoolean(challenge.nonCollidingAllowed);
			b.writeBoolean(challenge.showConditions);
			b.writeBoolean(challenge.cannonsAllowed);
			return b;
		}
		
		public static function ExtractChallengeFromByteArray(data:ByteArray):Challenge {
			var partData:Array = ExtractPartsFromByteArray(data);
			var settings:Object = data.readObject();
			var c:Challenge = new Challenge(new SandboxSettings(settings.gravity, settings.size, settings.terrainType, settings.terrainTheme, settings.background, settings.backgroundR, settings.backgroundG, settings.backgroundB));
			c.allParts = partData;
			c.circlesAllowed = data.readBoolean();
			c.rectanglesAllowed = data.readBoolean();
			c.trianglesAllowed = data.readBoolean();
			c.fixedJointsAllowed = data.readBoolean();
			c.rotatingJointsAllowed = data.readBoolean();
			c.slidingJointsAllowed = data.readBoolean();
			c.thrustersAllowed = data.readBoolean();
			c.fixateAllowed = data.readBoolean();
			c.mouseDragAllowed = data.readBoolean();
			c.botControlAllowed = data.readBoolean();
			c.minDensity = data.readDouble();
			c.maxDensity = data.readDouble();
			c.maxRJStrength = data.readDouble();
			c.maxRJSpeed = data.readDouble();
			c.maxSJStrength = data.readDouble();
			c.maxSJSpeed = data.readDouble();
			c.maxThrusterStrength = data.readDouble();
			var buildAreas:Array = data.readObject();
			c.buildAreas = new Array();
			for (var i:int = 0; i < buildAreas.length; i++) {
				var area:b2AABB = new b2AABB();
				area.lowerBound = Util.Vector(buildAreas[i].lowerBound.x, buildAreas[i].lowerBound.y);
				area.upperBound = Util.Vector(buildAreas[i].upperBound.x, buildAreas[i].upperBound.y);
				c.buildAreas.push(area)
			}
			var conditions:Array = data.readObject();
			var allShapes:Array = partData.filter(IsShape);
			for (i = 0; i < conditions.length; i++) {
				var cond:WinCondition = new WinCondition(conditions[i].name, conditions[i].subject, conditions[i].object);
				cond.minX = conditions[i].minX;
				cond.maxX = conditions[i].maxX;
				cond.minY = conditions[i].minY;
				cond.maxY = conditions[i].maxY;
				if (conditions[i].shape1Index != -1) {
					cond.shape1 = allShapes[conditions[i].shape1Index];
				}
				if (conditions[i].shape2Index != -1) {
					cond.shape2 = allShapes[conditions[i].shape2Index];
				}
				c.winConditions.push(cond);
			}
			conditions = data.readObject();
			for (i = 0; i < conditions.length; i++) {
				var con:LossCondition = new LossCondition(conditions[i].name, conditions[i].subject, conditions[i].object, conditions[i].immediate);
				con.minX = conditions[i].minX;
				con.maxX = conditions[i].maxX;
				con.minY = conditions[i].minY;
				con.maxY = conditions[i].maxY;
				if (conditions[i].shape1Index != -1) {
					con.shape1 = allShapes[conditions[i].shape1Index];
				}
				if (conditions[i].shape2Index != -1) {
					con.shape2 = allShapes[conditions[i].shape2Index];
				}
				c.lossConditions.push(con);
			}
			c.winConditionsAnded = data.readBoolean();
			if (data.position != data.length) {
				c.cameraX = data.readFloat();
				c.cameraY = data.readFloat();
				c.zoomLevel = data.readFloat();
			}
			if (data.position != data.length) {
				c.nonCollidingAllowed = data.readBoolean();
				c.showConditions = data.readBoolean();
			}
			if (data.position != data.length) {
				c.cannonsAllowed = data.readBoolean();
			} else {
				c.cannonsAllowed = (c.rectanglesAllowed && c.slidingJointsAllowed && c.rotatingJointsAllowed && c.slidingJointsAllowed && c.thrustersAllowed);
			}
			return c;
		}
		
		private static function PutPartsIntoByteArray(parts:Array, b:ByteArray):ByteArray {
			parts = parts.filter(IsPartOfRobot);
			
			// we need to make sure all Shape definitions come earlier in the array than all Joint definitions
			var partsToStore:Array = new Array();
			for (var i:int = 0; i < parts.length; i++) {
				if (parts[i] is ShapePart || parts[i] is TextPart) {
					partsToStore.push(parts[i]);
				}
			}
			var numShapes:int = 0;
			for (i = 0; i < parts.length; i++) {
				if (parts[i] is JointPart || parts[i] is Thrusters) {
					partsToStore.push(parts[i]);
					if (parts[i] is PrismaticJoint) {
						parts[i].arrayIndex = numShapes;
						numShapes++;
					}
				} else {
					numShapes++;
				}
			}
			
			// since we can't store references to parts, store array indices for joints' references to their ShapeParts
			for (i = 0; i < partsToStore.length; i++) {
				if (partsToStore[i] is JointPart) {
					for (var j:int = 0; j < parts.length; j++) {
						if (partsToStore[j] == partsToStore[i].part1) partsToStore[i].part1Index = j;
						if (partsToStore[j] == partsToStore[i].part2) partsToStore[i].part2Index = j;
					}
				} else if (partsToStore[i] is Thrusters) {
					for (j = 0; j < parts.length; j++) {
						if (partsToStore[j] == partsToStore[i].shape) partsToStore[i].shapeIndex = j;
					}
				}
			}
			
			b.writeObject(partsToStore);
			return b;
		}
		
		private static function ExtractPartsFromByteArray(b:ByteArray):Array {
			var objectData:Array = (b.readObject() as Array);
			var partData:Array = new Array();
			
			// extract the data from the stored Object and recreate parts based on that
			for (var i:int = 0; i < objectData.length; i++) {
				if (objectData[i].type == "Circle" || objectData[i].type == "Rectangle" || objectData[i].type == "Triangle" || objectData[i].type == "Cannon") {
					var shape:ShapePart;
					if (objectData[i].type == "Circle") {
						shape = new Circle(objectData[i].centerX, objectData[i].centerY, objectData[i].radius, false);
					} else if (objectData[i].type == "Rectangle") {
						shape = new Rectangle(objectData[i].x, objectData[i].y, objectData[i].w, objectData[i].h, false);
					} else if (objectData[i].type == "Triangle") {
						shape = new Triangle(objectData[i].x1, objectData[i].y1, objectData[i].x2, objectData[i].y2, objectData[i].x3, objectData[i].y3);
					} else if (objectData[i].type == "Cannon") {
						shape = new Cannon(objectData[i].x, objectData[i].y, objectData[i].w);
						(shape as Cannon).fireKey = objectData[i].fireKey;
						(shape as Cannon).strength = objectData[i].strength;
					}
					shape.angle = objectData[i].angle;
					shape.density = objectData[i].density;
					shape.collide = objectData[i].collide;
					shape.isStatic = objectData[i].isStatic;
					shape.isCameraFocus = objectData[i].isCameraFocus;
					shape.red = objectData[i].red;
					shape.green = objectData[i].green;
					shape.blue = objectData[i].blue;
					shape.opacity = objectData[i].opacity;
					shape.outline = objectData[i].outline;
					if (objectData[i].hasOwnProperty("terrain")) {
						shape.terrain = objectData[i].terrain;
					}
					if (objectData[i].hasOwnProperty("undragable")) {
						shape.undragable = objectData[i].undragable;
					}
					partData.push(shape);
				} else if (objectData[i].type == "TextPart") {
					var text:TextPart = new TextPart((Main.m_curController as ControllerGame), objectData[i].x, objectData[i].y, objectData[i].w, objectData[i].h, objectData[i].text, objectData[i].inFront);
					text.inFront = objectData[i].inFront;
					text.scaleWithZoom = objectData[i].scaleWithZoom;
					text.alwaysVisible = objectData[i].alwaysVisible;
					text.displayKey = objectData[i].displayKey;
					text.red = objectData[i].red;
					text.green = objectData[i].green;
					text.blue = objectData[i].blue;
					text.size = objectData[i].size;
					partData.push(text);
				} else if (objectData[i].type == "Thrusters") {
					if (objectData[i].shapeIndex >= 0) {
						var t:Thrusters = new Thrusters(partData[objectData[i].shapeIndex], objectData[i].centerX, objectData[i].centerY);
						t.strength = objectData[i].strength;
						t.angle = objectData[i].angle;
						t.thrustKey = objectData[i].thrustKey;
						t.autoOn = objectData[i].autoOn;
						partData.push(t);
					}
				} else if (objectData[i].type == "FixedJoint" || objectData[i].type == "RevoluteJoint" || objectData[i].type == "PrismaticJoint") {
					if (objectData[i].part1Index >= 0 && objectData[i].part2Index >= 0) {
						var joint:JointPart;
						if (objectData[i].type == "FixedJoint") {
							joint = new FixedJoint(partData[objectData[i].part1Index], partData[objectData[i].part2Index], objectData[i].anchorX, objectData[i].anchorY);
						} else if (objectData[i].type == "RevoluteJoint") {
							joint = new RevoluteJoint(partData[objectData[i].part1Index], partData[objectData[i].part2Index], objectData[i].anchorX, objectData[i].anchorY);
							(joint as RevoluteJoint).enableMotor = objectData[i].enableMotor;
							(joint as RevoluteJoint).motorCWKey = objectData[i].motorCWKey;
							(joint as RevoluteJoint).motorCCWKey = objectData[i].motorCCWKey;
							(joint as RevoluteJoint).motorStrength = objectData[i].motorStrength;
							(joint as RevoluteJoint).motorSpeed = objectData[i].motorSpeed;
							(joint as RevoluteJoint).motorLowerLimit = objectData[i].motorLowerLimit;
							(joint as RevoluteJoint).motorUpperLimit = objectData[i].motorUpperLimit;
							(joint as RevoluteJoint).isStiff = objectData[i].isStiff;
							(joint as RevoluteJoint).autoCW = objectData[i].autoCW;
							(joint as RevoluteJoint).autoCCW = objectData[i].autoCCW;
						} else if (objectData[i].type == "PrismaticJoint") {
							joint = new PrismaticJoint(partData[objectData[i].part1Index], partData[objectData[i].part2Index], 0, 0, 1, 1);
							joint.anchorX = objectData[i].anchorX;
							joint.anchorY = objectData[i].anchorY;
							(joint as PrismaticJoint).axis = new b2Vec2(objectData[i].axis.x, objectData[i].axis.y);
							(joint as PrismaticJoint).enablePiston = objectData[i].enablePiston;
							(joint as PrismaticJoint).pistonUpKey = objectData[i].pistonUpKey;
							(joint as PrismaticJoint).pistonDownKey = objectData[i].pistonDownKey;
							(joint as PrismaticJoint).pistonStrength = objectData[i].pistonStrength;
							(joint as PrismaticJoint).pistonSpeed = objectData[i].pistonSpeed;
							(joint as PrismaticJoint).isStiff = objectData[i].isStiff;
							(joint as PrismaticJoint).autoOscillate = objectData[i].autoOscillate;
							(joint as PrismaticJoint).initLength = objectData[i].initLength;
							(joint as PrismaticJoint).red = objectData[i].red;
							(joint as PrismaticJoint).green = objectData[i].green;
							(joint as PrismaticJoint).blue = objectData[i].blue;
							(joint as PrismaticJoint).opacity = objectData[i].opacity;
							(joint as PrismaticJoint).outline = objectData[i].outline;
							(joint as PrismaticJoint).collide = objectData[i].collide;
							if (objectData[i].hasOwnProperty("arrayIndex")) {
								(joint as PrismaticJoint).arrayIndex = objectData[i].arrayIndex;
							}
						}
						partData.push(joint);
					}
				}
			}
			
			for (i = 0; i < partData.length; i++) {
				if (partData[i] is PrismaticJoint && partData[i].arrayIndex != -1) {
					var piston:PrismaticJoint = partData[i];
					partData = Util.RemoveFromArray(piston, partData);
					partData = Util.InsertIntoArray(piston, partData, piston.arrayIndex);
				}
			}
			
			return partData;
		}
		
		private static function PutRobotIntoByteArray(robot:Robot):ByteArray {
			var robotData:ByteArray = PutPartsIntoByteArray(robot.allParts, new ByteArray());
			robotData.writeObject(robot.settings);
			robotData.writeFloat(robot.cameraX);
			robotData.writeFloat(robot.cameraY);
			robotData.writeFloat(robot.zoomLevel);
			return robotData;
		}
		
		public static function ExtractRobotFromByteArray(data:ByteArray):Robot {
			var partData:Array = ExtractPartsFromByteArray(data);
			if (data.position == data.length) {
				return new Robot(partData, new SandboxSettings(15.0, 1, 0, 0, 0), Number.MAX_VALUE, Number.MAX_VALUE, Number.MAX_VALUE);
			} else {
				var settings:Object = data.readObject();
				var cameraX:Number = Number.MAX_VALUE;
				var cameraY:Number = Number.MAX_VALUE;
				var zoomLevel:Number = Number.MAX_VALUE;
				if (data.position != data.length) {
					cameraX = data.readFloat();
					cameraY = data.readFloat();
					zoomLevel = data.readFloat();
				}
				
				return new Robot(partData, new SandboxSettings(settings.gravity, settings.size, settings.terrainType, settings.terrainTheme, settings.background, settings.backgroundR, settings.backgroundG, settings.backgroundB), cameraX, cameraY, zoomLevel);
			}
		}
		
		private static function PutReplayIntoByteArray(replay:Replay):ByteArray {
			var b:ByteArray = new ByteArray();
			for (var i:int = 0; i < replay.cameraMovements.length; i++) {
				WriteInt(b, replay.cameraMovements[i].frame);
				WriteFloat(b, replay.cameraMovements[i].x / 100);
				WriteFloat(b, replay.cameraMovements[i].y / 100);
				WriteFloat(b, replay.cameraMovements[i].scale);
			}
			WriteInt(b, int.MIN_VALUE);
			WriteInt(b, int.MIN_VALUE);
			for (i = 0; i < replay.syncPoints.length; i++) {
				WriteInt(b, replay.syncPoints[i].frame);
				for (var j:int = 0; j < replay.syncPoints[i].positions.length; j++) {
					if (i == 0 || i == replay.syncPoints.length - 1 || replay.syncPoints[i].positions[j].x != replay.syncPoints[i - 1].positions[j].x || replay.syncPoints[i].positions[j].y != replay.syncPoints[i - 1].positions[j].y || replay.syncPoints[i].angles[j] != replay.syncPoints[i - 1].angles[j]) {
						WriteFloat(b, replay.syncPoints[i].positions[j].x);
						WriteFloat(b, replay.syncPoints[i].positions[j].y);
						if (replay.syncPoints[i].angles[j] <= -32.7 || replay.syncPoints[i].angles[j] >= 32.8) WriteFloat(b, NormalizeAngle(replay.syncPoints[i].angles[j]) * 10);
						else WriteFloat(b, replay.syncPoints[i].angles[j] * 10);
						WriteInt(b, j);
					}
				}
				WriteFloat(b, Number.NEGATIVE_INFINITY);
				if (replay.syncPoints[i].cannonballPositions.length > 0) {
					WriteInt(b, -1);
					for (j = 0; j < replay.syncPoints[i].cannonballPositions.length; j++) {
						WriteFloat(b, replay.syncPoints[i].cannonballPositions[j].x);
						WriteFloat(b, replay.syncPoints[i].cannonballPositions[j].y);
					}
					WriteFloat(b, Number.NEGATIVE_INFINITY);
				}
			}
			WriteInt(b, int.MIN_VALUE);
			b.writeObject(replay.version);
			WriteInt(b, replay.numFrames);
			for (i = 0; i < replay.keyPresses.length; i++) {
				WriteInt(b, replay.keyPresses[i].frame);
				WriteInt(b, replay.keyPresses[i].key);
			}
			WriteInt(b, int.MIN_VALUE);
			return b;
		}
		
		public static function ExtractReplayFromByteArray(data:ByteArray):Replay {
			var cameraMovements:Array = new Array();
			while (true) {
				var frame:int = ReadInt(data);
				if (frame == int.MIN_VALUE) break;
				var x:Number = ReadFloat(data) * 100;
				var y:Number = ReadFloat(data) * 100;
				var scale:Number = ReadFloat(data);
				cameraMovements.push(new CameraMovement(frame, x, y, scale));
			}
			var syncPoints:Array = new Array();
			
			var divideAngles:Boolean = false;
			var firstIter:Boolean = true;
			frame = ReadInt(data);
			if (frame == int.MIN_VALUE) {
				divideAngles = true;
				firstIter = false;
			}
			
			while (true) {
				if (!firstIter) frame = ReadInt(data);
				firstIter = false;
				if (frame == int.MIN_VALUE) break;
				else if (frame == -1) {
					while (true) {
						x = ReadFloat(data);
						if (x == Number.NEGATIVE_INFINITY) break;
						y = ReadFloat(data);
						syncPoints[syncPoints.length - 1].cannonballPositions.push(Util.Vector(x, y));
					}
				} else {
					var syncPoint:ReplaySyncPoint = new ReplaySyncPoint();
					syncPoint.frame = frame;
					var i:int = 0;
					while (true) {
						x = ReadFloat(data);
						if (x != Number.NEGATIVE_INFINITY) {
							y = ReadFloat(data);
							var angle:Number = ReadFloat(data);
							if (divideAngles) angle /= 10;
						}
						var nextI:int;
						if (x == Number.NEGATIVE_INFINITY) {
							if (syncPoints.length == 0) break;
							else nextI = syncPoints[syncPoints.length - 1].positions.length;
						} else {
							nextI = ReadInt(data);
						}
						while (i < nextI) {
							syncPoint.positions.push(syncPoints[syncPoints.length - 1].positions[i]);
							syncPoint.angles.push(syncPoints[syncPoints.length - 1].angles[i]);
							i++;
						}
						if (x != Number.NEGATIVE_INFINITY) {
							syncPoint.positions.push(Util.Vector(x, y));
							syncPoint.angles.push(angle);
						} else {
							break;
						}
						i++;
					}
					syncPoints.push(syncPoint);
				}
			}
			var version:String = data.readObject().toString();
			var numFrames:int = ReadInt(data);
			var keyPresses:Array = new Array();
			if (data.position != data.length) {
				while (true) {
					frame = ReadInt(data);
					if (frame == int.MIN_VALUE) break;
					var key:int = ReadInt(data);
					keyPresses.push(new KeyPress(frame, key));
				}
			}
			return new Replay(cameraMovements, syncPoints, keyPresses, numFrames, version);
		}
		
		private static function WriteFloat(b:ByteArray, n:Number):void {
			if (n == Number.NEGATIVE_INFINITY) {
				b.writeByte(-128);
				b.writeByte(-128);
				return;
			} else if (n == Number.POSITIVE_INFINITY) {
				b.writeByte(127);
				b.writeByte(127);
				return;
			}
			n += 327;
			n *= 100;
			var i:int = Util.NearestInt(n);
			var b1:int = i / 256;
			var b2:int = i % 256;
			b.writeByte(b1 - 128);
			b.writeByte(b2 - 128);
		}
		
		private static function WriteInt(b:ByteArray, i:int):void {
			if (i == int.MIN_VALUE) {
				b.writeByte(-1);
				b.writeByte(-1);
			} else if (i == -1) {
				b.writeByte(0);
				b.writeByte(-1);
			} else {
				b.writeByte(i / 128);
				b.writeByte(i % 128);
			}
		}
		
		private static function ReadFloat(b:ByteArray):Number {
			var b1:int = b.readByte() + 128;
			var b2:int = b.readByte() + 128;
			if (b1 == 0 && b2 == 0) return Number.NEGATIVE_INFINITY;
			if (b1 == 255 && b2 == 255) return Number.POSITIVE_INFINITY;
			var i:int = b1 * 256 + b2;
			var n:Number = Number(i);
			n /= 100;
			n -= 327;
			return n;
		}
		
		private static function ReadInt(b:ByteArray):int {
			var b1:int = b.readByte();
			var b2:int = b.readByte();
			if (b1 == -1 && b2 == -1) return int.MIN_VALUE;
			if (b1 == 0 && b2 == -1) return -1;
			else return (b1 * 128 + b2);
		}
		
		private static function NormalizeAngle(angle:Number):Number {
			while (angle >= 32.8) angle -= 10*Math.PI;
			while (angle <= -32.7) angle += 10*Math.PI;
			return angle;
		}
		
		private static function StripNewlines(byteArrayWithNewlines:ByteArray):ByteArray {
			// strip off 4 leading \n characters that always get returned
			var byteArray:ByteArray = new ByteArray();
			byteArrayWithNewlines.position += 4;
			while (byteArrayWithNewlines.position != byteArrayWithNewlines.length) {
				byteArray.writeByte(byteArrayWithNewlines.readByte());
			}
			byteArray.position = 0;
			return byteArray;
		}
		
		private static function StripNewlinesAndExtractByte(byteArrayWithNewlines:ByteArray):ByteArray {
			// strip off 4 leading \n characters that always get returned
			var byteArray:ByteArray = new ByteArray();
			byteArrayWithNewlines.position += 4;
			ControllerGame.potentialRobotEditable = (byteArrayWithNewlines.readByte() == 49);
			while (byteArrayWithNewlines.position != byteArrayWithNewlines.length) {
				byteArray.writeByte(byteArrayWithNewlines.readByte());
			}
			byteArray.position = 0;
			return byteArray;
		}
		
		private static function ParseTimestamp(timestamp:String):Number {
			var num:Number = Date.parse(timestamp.replace("-", "/").replace("-", "/").replace("T", " "));
			if (isNaN(num) && timestamp.length == 14) {
				timestamp = timestamp.substr(0, 4) + "/" + timestamp.substr(4, 2) + "/" + timestamp.substr(6, 2) + " " + timestamp.substr(8, 2) + ":" + timestamp.substr(10, 2) + ":" + timestamp.substr(12, 2);
				num = Date.parse(timestamp);
			}
			return num;
		}
	}
}