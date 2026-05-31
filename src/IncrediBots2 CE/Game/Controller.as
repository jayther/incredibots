package Game
{
	import flash.display.Sprite;
	import flash.errors.IllegalOperationError;
	import flash.events.*;

	public class Controller extends Sprite
	{
		public virtual function Update():void {
			throw new IllegalOperationError("abstract function Controller.Update() called");
		}
		
		public virtual function ShowDialog(msg:String):void {
			
		}
		
		public virtual function ShowDialog2(msg:String):void {
			
		}
		
		public virtual function ShowDialog3(msg:String):void {
			
		}
		
		public virtual function ShowLinkDialog(msg1:String, msg2:String, isEmbedReplay:Boolean = false, id:String = "", isEmbedChallenge:Boolean = false):void {
			
		}
		
		public virtual function HideDialog(e:Event):void {
			
		}
		
		public virtual function HideLinkDialog(e:Event):void {

		}
		
		public virtual function HideExportDialog(e:Event):void {

		}
		
		public virtual function HideImportDialog(e:Event):void {
			
		}
		
		public virtual function ShowImportWindow(type:int):void {
			
		}
		
		public virtual function ShowConfirmDialog(msg:String, type:int):void {
			
		}
		
		public virtual function HideConfirmDialog(e:Event):void {
			
		}
		
		public virtual function ConfirmDeleteRobot(e:MouseEvent):void {
			
		}
		
		public virtual function ConfirmDeleteReplay(e:MouseEvent):void {
			
		}
		
		public virtual function ConfirmDeleteChallenge(e:MouseEvent):void {
			
		}

		public virtual function ConfirmLogout(e:MouseEvent):void {
			
		}
		
		public virtual function DialogOK(e:Event):void {
			
		}
		
		public virtual function finishGettingLoadRobotData(e:Event):void {

		}
		
		public virtual function finishGettingLoadReplayData(e:Event):void {

		}
		
		public virtual function finishGettingLoadChallengeData(e:Event):void {

		}
		
		public virtual function finishGettingLoadChallengeForScoreData(e:Event):void {

		}
		
		public virtual function finishGettingScoreData(e:Event):void {
			
		}
		
		public virtual function finishLoading(e:Event):void {
			
		}
		
		public virtual function finishLoadingReplay(e:Event):void {
			
		}
		
		public virtual function finishLoadingChallenge(e:Event):void {
			
		}
		
		public virtual function finishDeleting(e:Event):void {
			
		}
		
		public virtual function finishDeletingReplay(e:Event):void {
			
		}
		
		public virtual function finishDeletingChallenge(e:Event):void {
			
		}
		
		public virtual function loginButton(e:MouseEvent, displayMessage:Boolean = false, backToSave:Boolean = false, saveLoadWindowOpen:Boolean = false):void {
			
		}
		
		public virtual function finishLoggingIn(e:Event):void {
			
		}
		
		public virtual function finishAddingUser(e:Event):void {
			
		}
		
		public virtual function finishExporting(exportStr:String, robotStr:String):void {
			
		}
		
		public virtual function commentButton(e:MouseEvent, robotID:String = "", robotPublic:Boolean = false):void {
			
		}
		
		public virtual function linkButton(e:MouseEvent, robotID:String = "", robotPublic:Boolean = false):void {
			
		}
		
		public virtual function embedButton(e:MouseEvent, robotID:String = "", robotPublic:Boolean = false):void {
			
		}
		
		public virtual function commentReplayButton(e:MouseEvent, replayID:String = "", replayPublic:Boolean = false):void {
			
		}
		
		public virtual function linkReplayButton(e:MouseEvent, replayID:String = "", replayPublic:Boolean = false):void {
			
		}
		
		public virtual function embedReplayButton(e:MouseEvent, replayID:String = "", replayPublic:Boolean = false):void {
			
		}

		public virtual function commentChallengeButton(e:MouseEvent, challengeID:String = "", challengePublic:Boolean = false):void {
			
		}
		
		public virtual function linkChallengeButton(e:MouseEvent, challengeID:String = "", challengePublic:Boolean = false):void {
			
		}
		
		public virtual function embedChallengeButton(e:MouseEvent, challengeID:String = "", challengePublic:Boolean = false):void {
			
		}

		public virtual function processLoadedRobot(robot:Robot):void {
			
		}

		public virtual function processLoadedReplay(replayAndRobot:Array):void {
			
		}

		public virtual function processLoadedChallenge(challenge:Challenge):void {
			
		}

		public virtual function GuiCallback(index:int):void {

		}
		
		public virtual function IsPaused():Boolean {
			return false;
		}
		
		public virtual function GetPhysScale():Number {
			return 30;
		}
		
		public virtual function GetMinX():Number {
			return -25;
		}
		
		public virtual function GetMaxX():Number {
			return 25;
		}
		
		public virtual function GetMinY():Number {
			return -25;
		}
		
		public virtual function GetMaxY():Number {
			return 25;
		}
		
		public virtual function World2ScreenX(x:Number):Number {
			return x * 40;
		}
		
		public virtual function World2ScreenY(y:Number):Number {
			return y * 40;
		}
		
		public virtual function keyInput(key:int, up:Boolean):void {
			
		}
		
		public virtual function SyncReplay(syncPoint:Object):void {

		}

		public virtual function SyncReplay2(syncPoint1:Object, syncPoint2:Object):void {

		}

		public virtual function MoveCameraForReplay(cameraMovement:Object):void {

		}
	}
}