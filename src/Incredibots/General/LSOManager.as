package General
{
	import Parts.*;
	
	import flash.net.SharedObject;
	
	public class LSOManager
	{
		private static var obj:SharedObject = null;
		
		public static function Init():void {
			obj = SharedObject.getLocal("Incredibots");
			if (!obj.data.hasOwnProperty("levelCheckmarks")) {
				obj.data.levelCheckmarks = 0;
				obj.data.challengeCheckmarks = 0;
				obj.flush();
			}
			if (!obj.data.hasOwnProperty("robotsRated")) {
				obj.data.robotsRated = new Array();
				obj.data.replaysRated = new Array();
				obj.flush();
			}
			if (!obj.data.hasOwnProperty("readTerms2")) {
				obj.data.readTerms2 = false;
			}
		}
		
		public static function IsLevelDone(level:int):Boolean {
			return ((obj.data.levelCheckmarks & (0x00000001 << level)) != 0);
		}
		
		public static function IsChallengeDone(challenge:int):Boolean {
			return ((obj.data.challengeCheckmarks & (0x00000001 << challenge)) != 0);
		}
		
		public static function IsAnythingDone():Boolean {
			return (obj.data.levelCheckmarks != 0 || obj.data.challengeCheckmarks != 0);
		}
		
		public static function SetLevelDone(level:int):void {
			obj.data.levelCheckmarks |= (0x00000001 << level);
			obj.flush();
		}
		
		public static function SetChallengeDone(challenge:int):void {
			obj.data.challengeCheckmarks |= (0x00000001 << challenge);
			obj.flush();
		}
		
		public static function HasRatedRobot(robotID:String):Boolean {
			return Util.ObjectInArray(robotID, obj.data.robotsRated);
		}
		
		public static function HasRatedReplay(replayID:String):Boolean {
			return Util.ObjectInArray(replayID, obj.data.replaysRated);
		}
		
		public static function SetRobotRated(robotID:String):void {
			obj.data.robotsRated.push(robotID);
		}
		
		public static function SetReplayRated(replayID:String):void {
			obj.data.replaysRated.push(replayID);
		}
		
		public static function HasReadTerms():Boolean {
			return obj.data.readTerms2;
		}
		
		public static function SetTermsRead():void {
			obj.data.readTerms2 = true;
		}
	}
}