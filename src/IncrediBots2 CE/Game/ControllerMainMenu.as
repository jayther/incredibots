package Game
{
	import Box2D.Collision.b2AABB;
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.b2World;
	
	import Game.Graphics.Resource;
	import Game.Graphics.Sky;
	
	import General.*;
	
	import Gui.*;
	
	import Parts.*;
	
	import flash.display.*;
	import flash.events.*;
	import flash.geom.Matrix;
	import flash.media.Sound;
	import flash.media.SoundChannel;
	import flash.media.SoundTransform;
	import flash.text.*;
	import flash.utils.ByteArray;
	import flash.utils.getTimer;
	
	import mx.core.BitmapAsset;

	public class ControllerMainMenu extends Controller
	{
		private static const LOGO_STRETCH_WIDTHS:Array = [101.2, 101, 100.7, 100.5, 100.2, 100, 99.7, 99.4, 99.1, 98.9, 98.6, 98.4, 98.2, 98, 97.8, 97.7, 97.5, 97.5, 97.4, 97.4, 97.4, 97.5, 97.6, 97.8, 98.1, 98.3, 98.6, 99, 99.3, 99.6, 100, 100.3, 100.7, 101, 101.3, 101.6, 101.8, 102, 102.1, 102.2, 102.3, 102.2, 102.2, 102.1, 102, 101.8, 101.6, 101.4];
		private static const LOGO_STRETCH_HEIGHTS:Array = [97.7, 97.6, 97.7, 97.7, 97.7, 97.8, 97.9, 98, 98.2, 98.4, 98.7, 99, 99.3, 99.6, 100, 100.3, 100.6, 100.9, 101.2, 101.5, 101.7, 101.8, 101.9, 102, 102, 101.9, 101.8, 101.7, 101.5, 101.3, 101.1, 100.8, 100.6, 100.3, 100.1, 99.8, 99.5, 99.3, 99, 98.8, 98.5, 98.4, 98.2, 98, 97.9, 97.8, 97.8, 97.7];
	
		static public const ZOOM_FOCUS_X:Number = 440;
		static public const ZOOM_FOCUS_Y:Number = 280;	
		
		private static var firstLoad:Boolean = true;
		
		private var replay:Replay;
		private var frameCounter:int = 0;
		private var cameraPart:ShapePart;
		private var hasPanned:Boolean;
		private var m_physScale:Number = 30;
		private var replaySplineXs:Array;
		private var replaySplineYs:Array;
		private var replaySplineAngles:Array;
		
		private var sSky:Sky;
		private var sGround:Sprite;
		private var sCanvas:Sprite;
		private var sLogo:BitmapAsset;
		private var playButton:GuiButton;
		private var gamesButton:GuiButton = null;
		private var subscribeButton:GuiButton = null;
		private var logInButton:GuiButton;
		private var logOutButton:GuiButton;
		private var enableSoundButton:GuiButton;
		private var disableSoundButton:GuiButton;
		private var fader:Sprite;
		public var fader2:Sprite;
		private var logoFrame:int = 0;
		private var versionText:TextField;
		private var userText:TextField;

		private var levelSelectGui:Sprite;
		private var startHereText:BitmapAsset = null;
		private var startHereArrow:BitmapAsset = null;

		private var windowL:DisplayObject;
		private var windowR:DisplayObject;
		private var windowC:Sprite;
		private var forumPostText:TextField;
		private var forumPostButton:GuiButton;

		private var arrowX:Number;
		private var arrowVel:Number = 0;
		private var arrowAccel:Number = 0;
		private var logoShrinking:Boolean = false;
		private var saveLoadOpen:Boolean;

		private var m_progressDialog:DialogWindow = null;
		private var m_linkDialog:LinkWindow = null;
		private var m_exportDialog:ExportWindow = null;
		private var m_importDialog:ImportWindow = null;
		public var m_loadWindow:SaveLoadWindow = null;
		public var m_loginWindow:LoginWindow = null;
		public var m_newUserWindow:NewUserWindow = null;
		private var m_goldLoginWindow:GoldLoginWindow = null;
		private var m_sandboxWindow:AdvancedSandboxWindow = null;
		private var m_tutorialWindow:TutorialSelectWindow = null;
		private var m_challengeWindow:ChooseChallengeWindow = null;
		
		public var backToSaveWindow:Boolean = false;
		
		public static var introSong:Sound = new Resource.cIntro();
		public static var channel:SoundChannel;
		
		private var draw:Draw = new Draw();
		private var world:b2World;
		private var allParts:Array = new Array();
		public static var cannonballs:Array = new Array();

		public function ControllerMainMenu(straightToLevelSelect:Boolean = false)
		{
			sSky = new Sky(this, 1);
			cannonballs = new Array();

			if (Main.enableSound) {
				ControllerGame.introVolume = (straightToLevelSelect ? 0.4 : 0.5);
				channel = introSong.play();
				var st:SoundTransform = new SoundTransform(ControllerGame.introVolume);
				channel.soundTransform = st;
			}

			var b:ByteArray = new Resource.cReplay();
			b.uncompress();
			replay = Database.ExtractReplayFromByteArray(b);
			replay.cont = this;
			b = new Resource.cRobot();
			b.uncompress();
			var robot:Robot = Database.ExtractRobotFromByteArray(b);
			allParts = robot.allParts;
			replaySplineXs = ComputeReplaySplines(0);
			replaySplineYs = ComputeReplaySplines(1);
			replaySplineAngles = ComputeReplaySplines(2);

			sGround = new Sprite();
			DrawGroundOutlineCircle(0, 0, 150);
			DrawGroundOutlineCircle(4000, 0, 150);
			m = new Matrix();
			m.createGradientBox(1, 300, Math.PI / 2, 0, 0);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [Util.HexColour(177, 102, 46), Util.HexColour(171, 59, 34)], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(144, -6, 4012, 312);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [Util.HexColour(249, 172, 101), Util.HexColour(240, 70, 45)], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(150, 0, 4000, 300);
			sGround.graphics.endFill();
			DrawGroundCircle(0, 0, 150);
			DrawGroundCircle(4000, 0, 150);
			DrawRock(0, 169, 200, 40);
			DrawRock(0, 318, 44, 48);
			DrawRock(2, 795, 195, 28);
			DrawRock(0, 1110, 120, 40);
			DrawRock(2, 1440, 121, 69);
			DrawRock(0, 1762, 68, 57);
			DrawRock(1, 2082, 11, 68);
			DrawRock(0, 2395, 192, 51);
			DrawRock(0, 2727, 152, 39);
			DrawRock(0, 3032, 74, 61);
			DrawRock(1, 3196, 18, 46);
			DrawRock(0, 3527, 197, 28);
			DrawRock(0, 3842, 168, 18);
			addChild(sGround);
			sGround.width = World2ScreenX(85) - World2ScreenX(0);
			sGround.scaleY = sGround.scaleX;

			sCanvas = new Sprite();
			draw.m_sprite = sCanvas;
			addChild(sCanvas);
			
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.align = TextFormatAlign.RIGHT;
			versionText = new TextField();
			versionText.x = 700;
			versionText.y = 580;
			versionText.width = 100;
			versionText.selectable = false;
			versionText.text = "Version " + Main.VERSION_STRING;
			versionText.setTextFormat(format);
			addChild(versionText);
			
			/*windowL = new Resource.cLevelSelectBox1L();
			windowL.x = 226;
			windowL.y = 300;
			addChild(windowL);
			windowR = new Resource.cLevelSelectBox1R();
			windowR.x = 550;
			windowR.y = 300;
			addChild(windowR);
			windowC = new Sprite();
			var m:Matrix = new Matrix();
			m.translate(0, 300);
			windowC.graphics.beginBitmapFill(new Resource.cLevelSelectBox1M().bitmapData, m);
			windowC.graphics.drawRect(250, 300, 300, 135);
			addChild(windowC);
			format = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.align = TextFormatAlign.CENTER;
			forumPostText = new TextField();
			forumPostText.x = 245;
			forumPostText.y = 310;
			forumPostText.width = 300;
			forumPostText.selectable = false;
			forumPostText.text = "The IncrediBots servers will be shut down soon.\nSaving has now been disabled, and instead\n\"Export\" and \"Import\" features are available.\nExport everything you want to keep so it won't be lost!";
			forumPostText.setTextFormat(format);
			addChild(forumPostText);
			format = new TextFormat();
			format.size = 16;
			forumPostButton = new GuiButton("More Info", 315, 365, 160, 55, forumPostButtonPressed, GuiButton.ORANGE, format);
			addChild(forumPostButton);*/
			
			fader = new Sprite();
			fader.graphics.beginFill(0, 0.2);
			fader.graphics.lineStyle(0, 0, 0.2);
			fader.graphics.moveTo(0, 0);
			fader.graphics.lineTo(800, 0);
			fader.graphics.lineTo(800, 600);
			fader.graphics.lineTo(0, 600);
			fader.graphics.lineTo(0, 0);
			fader.graphics.endFill();
			fader.visible = (straightToLevelSelect || Main.premiumMode);
			addChild(fader);
			
			sLogo = new Resource.cMainMenuLogo();
			sLogo.smoothing = true;
			if (straightToLevelSelect) {
				sLogo.width = sLogo.measuredWidth * 0.6;
				sLogo.height = sLogo.measuredHeight * 0.6;
				sLogo.x = 215;
				sLogo.y = 10;
			}
			addChild(sLogo);
			
			if (!straightToLevelSelect) {
				format = new TextFormat();
				format.size = 24;
				playButton = new GuiButton("Play!", 320, 184, 160, 70, playButtonPressed, GuiButton.PLAY, format);
				addChild(playButton);
			}
			
			if (Main.premiumMode && firstLoad) {
				m_goldLoginWindow = new GoldLoginWindow(this);
				addChild(m_goldLoginWindow);
				playButton.visible = false;
			}
			firstLoad = false;
			
			levelSelectGui = new Sprite();
			levelSelectGui.visible = straightToLevelSelect;
			var img:BitmapAsset = new Resource.cLevelSelectBox1L();
			img.x = 210;
			img.y = 105;
			levelSelectGui.addChild(img);
			img = new Resource.cLevelSelectBox1R();
			img.x = 576;
			img.y = 105;
			levelSelectGui.addChild(img);
			var m:Matrix = new Matrix();
			m.translate(0, 105);
			levelSelectGui.graphics.beginBitmapFill(new Resource.cLevelSelectBox1M().bitmapData, m);
			levelSelectGui.graphics.drawRect(234, 105, 342, 135);
			img = new Resource.cLevelSelectBox2L();
			img.x = 315;
			img.y = 260;
			levelSelectGui.addChild(img);
			img = new Resource.cLevelSelectBox2R();
			img.x = 472;
			img.y = 260;
			levelSelectGui.addChild(img);
			m = new Matrix();
			m.translate(0, 260);
			levelSelectGui.graphics.beginBitmapFill(new Resource.cLevelSelectBox2M().bitmapData, m);
			levelSelectGui.graphics.drawRect(339, 260, 133, 194);
			img = new Resource.cLevelSelectOtherBoxL();
			img.x = 617;
			img.y = 449;
			levelSelectGui.addChild(img);
			img = new Resource.cLevelSelectOtherBoxR();
			img.x = 763;
			img.y = 449;
			levelSelectGui.addChild(img);
			m = new Matrix();
			m.translate(0, 449);
			levelSelectGui.graphics.beginBitmapFill(new Resource.cLevelSelectOtherBoxM().bitmapData, m);
			levelSelectGui.graphics.drawRect(641, 449, 122, 144);
			
			format = new TextFormat();
			format.size = 17;
			var button:GuiButton = new GuiButton("Tutorial Levels", 210, 109, 200, 65, tutorialButton, GuiButton.PINK, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Sandbox Mode", 390, 109, 200, 65, sandboxButton, GuiButton.PINK, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Challenge Editor", 210, 158, 200, 65, editorButton, GuiButton.PINK, format);
			levelSelectGui.addChild(button);
			button = new GuiButton(" Advanced Sandbox ", 390, 158, 200, 65, advancedButton, GuiButton.PINK, format);
			levelSelectGui.addChild(button);
			logInButton = new GuiButton("Log In", 675, -5, 120, 60, loginButton, GuiButton.BLUE, format);
			logInButton.visible = (ControllerGame.userName == "_Public");
			levelSelectGui.addChild(logInButton);
			logOutButton = new GuiButton("Log Out", 675, -5, 120, 60, logout, GuiButton.BLUE, format);
			logOutButton.visible = (ControllerGame.userName != "_Public");
			levelSelectGui.addChild(logOutButton);
			enableSoundButton = new GuiButton("Enable Sound", 5, 535, 150, 60, enableSoundButtonPressed, GuiButton.BLUE, format);
			enableSoundButton.visible = !Main.enableSound;
			disableSoundButton = new GuiButton("Disable Sound", 5, 535, 150, 60, disableSoundButtonPressed, GuiButton.BLUE, format);
			disableSoundButton.visible = Main.enableSound;
			if (straightToLevelSelect) {
				levelSelectGui.addChild(enableSoundButton);
				levelSelectGui.addChild(disableSoundButton);
			} else {
				addChild(enableSoundButton);
				addChild(disableSoundButton);
			}
			
			button = new GuiButton("Load Challenge", 315, 263, 171, 59, loadChallengeButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Load Replay", 315, 303, 171, 59, loadReplayButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Load Bot", 315, 343, 171, 59, loadRobotButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("High Scores", 315, 383, 171, 59, highScoresButton, GuiButton.RED, format);
			levelSelectGui.addChild(button);
			
			button = new GuiButton("Import Challenge", 145, 263, 171, 59, importChallengeButton, GuiButton.ORANGE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Import Replay", 145, 303, 171, 59, importReplayButton, GuiButton.ORANGE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Import Bot", 145, 343, 171, 59, importRobotButton, GuiButton.ORANGE, format);
			levelSelectGui.addChild(button);
			
			button = new GuiButton("Instructions", 620, 454, 153, 50, instructionsButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Credits", 620, 489, 153, 50, creditsButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Suggestions?", 620, 524, 153, 50, suggestionsButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			
			format = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.color = 0xFFFFFF;
			format.size = 12;
			userText = new TextField();
			userText.x = 10;
			userText.y = 20;
			userText.width = 200;
			userText.selectable = false;
			userText.text = "Welcome, " + (ControllerGame.userName == "_Public" ? "Guest" : ControllerGame.userName);
			userText.setTextFormat(format);
			levelSelectGui.addChild(userText);
			
			if (!LSOManager.IsAnythingDone()) {
				startHereArrow = new Resource.cLevelSelectStartHereArrow();
				startHereArrow.smoothing = true;
				startHereArrow.x = 130;
				startHereArrow.y = 117;
				levelSelectGui.addChild(startHereArrow);
				arrowX = 130;
				startHereText = new Resource.cLevelSelectStartHereText();
				startHereText.smoothing = true;
				startHereText.x = 75;
				startHereText.y = 145;
				levelSelectGui.addChild(startHereText);
			}
			addChild(levelSelectGui);
			
			fader2 = new Sprite();
			fader2.graphics.beginFill(0, 0.2);
			fader2.graphics.lineStyle(0, 0, 0.2);
			fader2.graphics.moveTo(0, 0);
			fader2.graphics.lineTo(800, 0);
			fader2.graphics.lineTo(800, 600);
			fader2.graphics.lineTo(0, 600);
			fader2.graphics.lineTo(0, 0);
			fader2.graphics.endFill();
			fader2.visible = false;
			addChild(fader2);
			
			draw.m_drawScale = 23.73;
			var aabb:b2AABB = new b2AABB();
			aabb.lowerBound.Set(-100.0, -100.0);
			aabb.upperBound.Set(100.0, 100.0);
			world = new b2World(aabb, new b2Vec2(0.0, 15.0), true);
			var filter:ContactFilter = new ContactFilter();
			world.SetContactFilter(filter);
			
			for (var i:int = 0; i < allParts.length; i++) {
				if (allParts[i] is ShapePart && allParts[i].isCameraFocus) cameraPart = allParts[i];
			}
			
			for (i = 0; i < allParts.length; i++) {
				allParts[i].checkedCollisionGroup = false;
			}
			for (i = 0; i < allParts.length; i++) {
				if (allParts[i] is ShapePart) allParts[i].SetCollisionGroup(-(i + 1));
			}
			
			for (i = allParts.length; i >= 0; i--) {
				if (allParts[i] is ShapePart) allParts[i].Init(world);
			}
			for (i = 0; i < allParts.length; i++) {
				if (allParts[i] is JointPart || allParts[i] is Thrusters) allParts[i].Init(world);
			}
			
			ControllerGame.curRobotID = "";
			ControllerGame.curReplayID = "";
			ControllerGame.curChallengeID = "";
			
			Update();
		}
		
		private function DrawGroundOutlineCircle(xPos:Number, yPos:Number, radius:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(1, radius * 2, Math.PI / 2, 0, 0);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [Util.HexColour(177, 102, 46), Util.HexColour(171, 59, 34)], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius + 6);
			sGround.graphics.endFill();
		}
		
		private function DrawGroundCircle(xPos:Number, yPos:Number, radius:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(1, radius * 2, Math.PI / 2, 0, 0);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [Util.HexColour(249, 172, 101), Util.HexColour(240, 70, 45)], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		private function DrawRock(type:int, xPos:Number, yPos:Number, radius:Number, outlineThickness:Number = 6):void {
			sGround.graphics.lineStyle(outlineThickness, 0xBA643D);
			var m:Matrix = new Matrix();
			m.createGradientBox(radius * 2, radius * 2, Math.PI / 2, xPos, yPos);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, (type == 0 ? [Util.HexColour(194, 130, 87), Util.HexColour(172,	114,	77)] : (type == 1 ? [Util.HexColour(197,	115,	66), Util.HexColour(175,	103,	58)] : [Util.HexColour(198,	121,	69), Util.HexColour(179,	105,	57)])), [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		private function loadRobotButton(e:MouseEvent):void {
			Database.GetRobotData(ControllerGame.userName, ControllerGame.password, Database.curShared, Database.curSortType, Database.curSortPeriod, (Database.curShared ? Database.curRobotPage : 1), "", finishGettingLoadRobotData);
			ShowDialog("Getting robots...");
			Main.ShowHourglass();
			fader2.visible = true;
		}
		
		private function loadReplayButton(e:MouseEvent):void {
			if (Database.curSortPeriod == Database.SORT_PERIOD_PROP) Database.curSortPeriod = Database.SORT_PERIOD_ALLTIME;
			Database.GetReplayData(ControllerGame.userName, ControllerGame.password, Database.curShared, Database.curSortType, Database.curSortPeriod, (Database.curShared ? Database.curReplayPage : 1), "", finishGettingLoadReplayData);
			ShowDialog("Getting replays...");
			Main.ShowHourglass();
			fader2.visible = true;
		}

		private function loadChallengeButton(e:MouseEvent):void {
			if (Database.curSortPeriod == Database.SORT_PERIOD_PROP) Database.curSortPeriod = Database.SORT_PERIOD_ALLTIME;
			Database.GetChallengeData(ControllerGame.userName, ControllerGame.password, Database.curShared, Database.curSortType, Database.curSortPeriod, (Database.curShared ? Database.curChallengePage : 1), "", finishGettingLoadChallengeData);
			ShowDialog("Getting challenges...");
			Main.ShowHourglass();
			fader2.visible = true;
		}

		private function importRobotButton(e:MouseEvent):void {
			ShowImportWindow(ImportWindow.TYPE_ROBOT);
		}

		private function importReplayButton(e:MouseEvent):void {
			ShowImportWindow(ImportWindow.TYPE_REPLAY);
		}
		
		private function importChallengeButton(e:MouseEvent):void {
			ShowImportWindow(ImportWindow.TYPE_CHALLENGE);
		}

		private function highScoresButton(e:MouseEvent):void {
			Database.GetChallengeData(ControllerGame.userName, ControllerGame.password, true, Database.curSortType, Database.curSortPeriod, Database.curChallengePage, "", finishGettingLoadChallengeForScoreData);
			ShowDialog("Getting challenges...");
			Main.ShowHourglass();
			fader2.visible = true;
		}

		public override function finishGettingLoadRobotData(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_GET_ROBOT_DATA) return;
			if (Database.FinishGettingRobotData(e)) {
				m_progressDialog.visible = false;
				if (m_loadWindow) removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.LOAD_ROBOT_TYPE);
				addChild(m_loadWindow);
			}
		}
		
		public override function finishGettingLoadReplayData(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_GET_REPLAY_DATA) return;
			if (Database.FinishGettingReplayData(e)) {
				m_progressDialog.visible = false;
				if (m_loadWindow) removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.LOAD_REPLAY_TYPE);
				addChild(m_loadWindow);
			}
		}
		
		public override function finishGettingLoadChallengeData(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_GET_CHALLENGE_DATA) return;
			if (Database.FinishGettingChallengeData(e)) {
				m_progressDialog.visible = false;
				if (m_loadWindow) removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.LOAD_CHALLENGE_TYPE);
				addChild(m_loadWindow);
			}
		}
		
		public override function finishGettingLoadChallengeForScoreData(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_GET_CHALLENGE_DATA) return;
			if (Database.FinishGettingChallengeData(e)) {
				m_progressDialog.visible = false;
				if (m_challengeWindow) removeChild(m_challengeWindow);
				m_challengeWindow = new ChooseChallengeWindow(this);
				addChild(m_challengeWindow);
			}
		}
		
		public override function finishGettingScoreData(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_GET_SCORE_DATA) return;
			if (Database.FinishGettingScoreData(e)) {
				m_progressDialog.visible = false;
				if (m_loadWindow) removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.HIGH_SCORE_TYPE);
				addChild(m_loadWindow);
			}
		}
		
		public override function processLoadedRobot(robot:Robot):void {
			var loadedParts:Array = robot.allParts;
			var hasThrusters:Boolean = false;
			for (var i:int = 0; i < loadedParts.length; i++) {
				if (loadedParts[i] is Thrusters || loadedParts[i] is Cannon) hasThrusters = true;
			}
			ControllerGame.loadedParts = loadedParts;
			ControllerGame.curRobotID = ControllerGame.potentialRobotID;
			ControllerGame.ratedCurRobot = false;
			ControllerGame.curRobotEditable = (ControllerGame.potentialRobotEditable/* && (!hasThrusters || Main.premiumMode)*/);
			ControllerGame.curRobotPublic = ControllerGame.potentialRobotPublic;
			ControllerGame.curRobotFeatured = ControllerGame.potentialRobotFeatured;
			ControllerGame.curReplayID = "";
			ControllerGame.initX = robot.cameraX;
			ControllerGame.initY = robot.cameraY;
			ControllerGame.initZoom = robot.zoomLevel;
			Main.changeControllers = true;
			if (robot.challenge) {
				Main.nextControllerType = 1;
				ControllerChallenge.challenge = robot.challenge;
				ControllerChallenge.playChallengeMode = true;
				ControllerChallenge.playOnlyMode = true;
				ControllerSandbox.settings = robot.challenge.settings;
				ControllerGame.curChallengeID = ControllerGame.potentialChallengeID;
				ControllerGame.ratedCurChallenge = false;
				ControllerGame.curChallengePublic = false;
				ControllerGame.curChallengeFeatured = false;
				ControllerGame.justLoadedRobotWithChallenge = true;
			} else {
				Main.nextControllerType = 0;
				ControllerSandbox.settings = robot.settings;
				ControllerGame.curChallengeID = "";
			}
		}
		
		public override function finishLoading(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_LOAD_ROBOT) return;
			var robot:Robot = Database.FinishLoadingRobot(e);
			if (robot) {
				var loadedParts:Array = robot.allParts;
				var hasThrusters:Boolean = false;
				for (var i:int = 0; i < loadedParts.length; i++) {
					if (loadedParts[i] is Thrusters || loadedParts[i] is Cannon) hasThrusters = true;
				}
				ControllerGame.loadedParts = loadedParts;
				ControllerGame.curRobotID = ControllerGame.potentialRobotID;
				ControllerGame.ratedCurRobot = false;
				ControllerGame.curRobotEditable = (ControllerGame.potentialRobotEditable/* && (!hasThrusters || Main.premiumMode)*/);
				ControllerGame.curRobotPublic = ControllerGame.potentialRobotPublic;
				ControllerGame.curRobotFeatured = ControllerGame.potentialRobotFeatured;
				ControllerGame.curReplayID = "";
				ControllerGame.initX = robot.cameraX;
				ControllerGame.initY = robot.cameraY;
				ControllerGame.initZoom = robot.zoomLevel;
				Main.changeControllers = true;
				if (robot.challenge) {
					Main.nextControllerType = 1;
					ControllerChallenge.challenge = robot.challenge;
					ControllerChallenge.playChallengeMode = true;
					ControllerChallenge.playOnlyMode = true;
					ControllerSandbox.settings = robot.challenge.settings;
					ControllerGame.curChallengeID = ControllerGame.potentialChallengeID;
					ControllerGame.ratedCurChallenge = false;
					ControllerGame.curChallengePublic = false;
					ControllerGame.curChallengeFeatured = false;
					ControllerGame.justLoadedRobotWithChallenge = true;
				} else {
					Main.nextControllerType = 0;
					ControllerSandbox.settings = robot.settings;
					ControllerGame.curChallengeID = "";
				}
			}
		}
		
		public override function finishLoadingReplay(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_LOAD_REPLAY) return;
			var replayAndRobot:Array = Database.FinishLoadingReplay(e);
			if (replayAndRobot) {
				ControllerGame.replay = replayAndRobot[0];
				if (ControllerGame.replay.version != Database.VERSION_STRING_FOR_REPLAYS) {
					ShowConfirmDialog("This replay was saved using an older version of IncrediBots.  Redirect there now?", 6);
					Main.ShowMouse();
				} else {
					var robot:Robot = replayAndRobot[1];
					ControllerGame.replayParts = robot.allParts;
					ControllerSandbox.settings = robot.settings;					
					ControllerGame.playingReplay = true;
					Main.changeControllers = true;
					Main.nextControllerType = 0;
					ControllerGame.curRobotID = ControllerGame.potentialRobotID;
					ControllerGame.ratedCurRobot = false;
					ControllerGame.curReplayID = ControllerGame.potentialReplayID;
					ControllerGame.ratedCurReplay = false;
					ControllerGame.curReplayPublic = ControllerGame.potentialReplayPublic;
					ControllerGame.curReplayFeatured = ControllerGame.potentialReplayFeatured;
					ControllerGame.curChallengeID = "";
					ControllerGame.curChallengePublic = false;
					ControllerGame.curChallengeFeatured = false;
				}
			}
		}
		
		public override function processLoadedReplay(replayAndRobot:Array):void {
			ControllerGame.replay = replayAndRobot[0];
			if (ControllerGame.replay.version != Database.VERSION_STRING_FOR_REPLAYS) {
				ShowConfirmDialog("This replay was saved using an older version of IncrediBots.  Redirect there now?", 6);
				Main.ShowMouse();
			} else {
				var robot:Robot = replayAndRobot[1];
				ControllerGame.replayParts = robot.allParts;
				ControllerSandbox.settings = robot.settings;					
				ControllerGame.playingReplay = true;
				Main.changeControllers = true;
				Main.nextControllerType = 0;
				ControllerGame.curRobotID = ControllerGame.potentialRobotID;
				ControllerGame.ratedCurRobot = false;
				ControllerGame.curReplayID = ControllerGame.potentialReplayID;
				ControllerGame.ratedCurReplay = false;
				ControllerGame.curReplayPublic = ControllerGame.potentialReplayPublic;
				ControllerGame.curReplayFeatured = ControllerGame.potentialReplayFeatured;
				ControllerGame.curChallengeID = "";
				ControllerGame.curChallengePublic = false;
				ControllerGame.curChallengeFeatured = false;
			}
		}

		public override function processLoadedChallenge(challenge:Challenge):void {
			Main.changeControllers = true;
			Main.nextControllerType = 1;
			
			ControllerChallenge.challenge = challenge;
			ControllerChallenge.playChallengeMode = !ControllerGame.potentialChallengeEditable;
			ControllerChallenge.playOnlyMode = !ControllerGame.potentialChallengeEditable;
			ControllerSandbox.settings = challenge.settings;
			ControllerGame.curChallengeID = ControllerGame.potentialChallengeID;
			ControllerGame.ratedCurChallenge = false;
			ControllerGame.curChallengePublic = ControllerGame.potentialChallengePublic;
			ControllerGame.curChallengeFeatured = ControllerGame.potentialChallengeFeatured;
			ControllerGame.curRobotID = "";
			ControllerGame.curReplayID = "";
			ControllerGame.loadedParts = challenge.allParts;
			ControllerGame.initX = challenge.cameraX;
			ControllerGame.initY = challenge.cameraY;
			ControllerGame.initZoom = challenge.zoomLevel;
		}
		
		public override function finishLoadingChallenge(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_LOAD_CHALLENGE) return;
			var challenge:Challenge = Database.FinishLoadingChallenge(e);
			if (challenge) {
				Main.changeControllers = true;
				Main.nextControllerType = 1;
				
				ControllerChallenge.challenge = challenge;
				ControllerChallenge.playChallengeMode = !ControllerGame.potentialChallengeEditable;
				ControllerChallenge.playOnlyMode = !ControllerGame.potentialChallengeEditable;
				ControllerSandbox.settings = challenge.settings;
				ControllerGame.curChallengeID = ControllerGame.potentialChallengeID;
				ControllerGame.ratedCurChallenge = false;
				ControllerGame.curChallengePublic = ControllerGame.potentialChallengePublic;
				ControllerGame.curChallengeFeatured = ControllerGame.potentialChallengeFeatured;
				ControllerGame.curRobotID = "";
				ControllerGame.curReplayID = "";
				ControllerGame.loadedParts = challenge.allParts;
				ControllerGame.initX = challenge.cameraX;
				ControllerGame.initY = challenge.cameraY;
				ControllerGame.initZoom = challenge.zoomLevel;
			}
		}
		
		public override function finishDeleting(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_DELETE_ROBOT) return;
			var id:String = Database.FinishDeletingRobot(e);
			if (id != "") {
				m_progressDialog.SetMessage("Delete successful!");
				m_progressDialog.HideInXSeconds(1);
				removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.LOAD_ROBOT_TYPE);
				addChild(m_loadWindow);
				removeChild(m_progressDialog);
				addChild(m_progressDialog);
			}
		}
		
		public override function finishDeletingReplay(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_DELETE_REPLAY) return;
			if (Database.FinishDeletingReplay(e)) {
				m_progressDialog.SetMessage("Delete successful!");
				m_progressDialog.HideInXSeconds(1);
				removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.LOAD_REPLAY_TYPE);
				addChild(m_loadWindow);
				removeChild(m_progressDialog);
				addChild(m_progressDialog);
			}
		}
		
		public override function finishDeletingChallenge(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_DELETE_CHALLENGE) return;
			if (Database.FinishDeletingChallenge(e)) {
				m_progressDialog.SetMessage("Delete successful!");
				m_progressDialog.HideInXSeconds(1);
				removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.LOAD_CHALLENGE_TYPE);
				addChild(m_loadWindow);
				removeChild(m_progressDialog);
				addChild(m_progressDialog);
			}
		}
		
		public function enableSoundButtonPressed(e:Event):void {
			Main.enableSound = true;
			enableSoundButton.visible = false;
			disableSoundButton.visible = true;
			ControllerGame.introVolume = 0.4;
			if (channel) channel.stop();
			channel = introSong.play();
			var st:SoundTransform = new SoundTransform(ControllerGame.introVolume);
			channel.soundTransform = st;
		}
		
		public function disableSoundButtonPressed(e:Event):void {
			Main.enableSound = false;
			enableSoundButton.visible = true;
			disableSoundButton.visible = false;
		}
		
		public override function loginButton(e:MouseEvent, displayMessage:Boolean = false, backToSave:Boolean = false, saveLoadWindowOpen:Boolean = false):void {
			saveLoadOpen = saveLoadWindowOpen;
			if (m_loginWindow) removeChild(m_loginWindow);
			m_loginWindow = new LoginWindow(this);
			if (displayMessage) m_loginWindow.displayMessage();
			addChild(m_loginWindow);
			fader2.visible = true;
			backToSaveWindow = backToSave;
		}

		public function finishLoggingInGold(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_LOGIN_GOLD) return;
			var retVal:String = Database.FinishLoggingIn(e);
			if (retVal != "") {
				m_progressDialog.SetMessage("Success!");
				m_progressDialog.HideInXSeconds(1);
				m_goldLoginWindow.visible = false;
				ControllerGame.userName = retVal.substring(retVal.indexOf("user: ") + 6, retVal.indexOf("password: ") - 1);
				ControllerGame.password = retVal.substring(retVal.indexOf("password: ") + 10, retVal.indexOf("session: ") - 1); 
				ControllerGame.sessionID = retVal.substr(retVal.indexOf("session: ") + 9);
				fader.visible = false;
				playButton.visible = true;
				logInButton.visible = false;
				logOutButton.visible = true;
			}
			Main.ShowMouse();
			
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.color = 0xFFFFFF;
			userText.text = "Welcome, " + (ControllerGame.userName == "_Public" ? "Guest" : ControllerGame.userName);
			userText.setTextFormat(format);
		}

		public override function finishLoggingIn(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_LOGIN) return;
			var retVal:String = Database.FinishLoggingIn(e);
			if (retVal != "") {
				m_progressDialog.SetMessage("Success!");
				m_progressDialog.HideInXSeconds(1);
				if (m_loginWindow) m_loginWindow.visible = false;
				if (retVal.indexOf("premium") == 0) Main.premiumMode = true;
				else Main.premiumMode = false;
				ControllerGame.userName = retVal.substring(retVal.indexOf("user: ") + 6, retVal.indexOf("password: ") - 1);
				ControllerGame.password = retVal.substring(retVal.indexOf("password: ") + 10, retVal.indexOf("session: ") - 1); 
				ControllerGame.sessionID = retVal.substr(retVal.indexOf("session: ") + 9);
				if (m_loadWindow && m_loadWindow.visible) {
					m_loadWindow.HideFader();
					m_loadWindow.reportClicked(new MouseEvent(""));
				}
				if (saveLoadOpen) ReloadLoadWindow();
				else fader2.visible = false;
				logInButton.visible = false;
				logOutButton.visible = true;
			}
			Main.ShowMouse();
			
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.color = 0xFFFFFF;
			userText.text = "Welcome, " + (ControllerGame.userName == "_Public" ? "Guest" : ControllerGame.userName);
			userText.setTextFormat(format);
		}
		
		public override function finishAddingUser(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_ADD_USER) return;
			var retVal:String = Database.FinishAddingUser(e);
			if (retVal != "") {
				m_progressDialog.SetMessage("Success!");
				m_progressDialog.HideInXSeconds(1);
				if (m_loginWindow) m_loginWindow.visible = false;
				m_newUserWindow.visible = false;
				Main.premiumMode = false;
				ControllerGame.userName = retVal.substring(retVal.indexOf("user: ") + 6, retVal.indexOf("password: ") - 1);
				ControllerGame.password = retVal.substring(retVal.indexOf("password: ") + 10, retVal.indexOf("session: ") - 1); 
				ControllerGame.sessionID = retVal.substr(retVal.indexOf("session: ") + 9);
				if (m_loadWindow && m_loadWindow.visible) {
					m_loadWindow.HideFader();
					m_loadWindow.reportClicked(new MouseEvent(""));
				}
				if (saveLoadOpen) ReloadLoadWindow();
				else fader2.visible = false;
				logInButton.visible = false;
				logOutButton.visible = true;
			}
			
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.color = 0xFFFFFF;
			userText.text = "Welcome, " + (ControllerGame.userName == "_Public" ? "Guest" : ControllerGame.userName);
			userText.setTextFormat(format);
		}
		
		public function ReloadLoadWindow():void {
			m_loadWindow.visible = true;
			if (m_loadWindow.dataType != SaveLoadWindow.HIGH_SCORE_TYPE && m_loadWindow.yourRobotsBox.selected) {
				if (m_loadWindow.dataType == SaveLoadWindow.LOAD_ROBOT_TYPE) {
					Database.GetRobotData(ControllerGame.userName, ControllerGame.password, false, Database.SORT_BY_EDIT_TIME, Database.SORT_PERIOD_ALLTIME, 1, "", finishGettingLoadRobotData);
					ShowDialog("Getting robots...");
				} else if (m_loadWindow.dataType == SaveLoadWindow.LOAD_REPLAY_TYPE) {
					Database.GetReplayData(ControllerGame.userName, ControllerGame.password, false, Database.SORT_BY_EDIT_TIME, Database.SORT_PERIOD_ALLTIME, 1, "", finishGettingLoadReplayData);
					ShowDialog("Getting replays...");
				} else {
					Database.GetChallengeData(ControllerGame.userName, ControllerGame.password, false, Database.SORT_BY_EDIT_TIME, Database.SORT_PERIOD_ALLTIME, 1, "", finishGettingLoadChallengeData);
					ShowDialog("Getting challenges...");
				}
				m_loadWindow.ShowFader();
				Main.ShowHourglass();
			} else if (m_loadWindow.dataType == SaveLoadWindow.HIGH_SCORE_TYPE) {
				Database.GetScoreData(ControllerGame.userName, ControllerGame.password, Database.highScoresChallenge, m_loadWindow.m_scoreTypeBox.selectedIndex == 1, m_loadWindow.m_scoreTypeBox.selectedIndex == 2, Database.SORT_BY_SCORE, 1, "", finishGettingScoreData);
				ShowDialog("Getting high scores...");
				m_loadWindow.ShowFader();
				Main.ShowHourglass();
			}
		}
		
		public override function commentButton(e:MouseEvent, robotID:String = "", robotPublic:Boolean = false):void {
			if (robotPublic) {
				Database.CommentOnRobot(robotID, finishCommenting);
				ShowDialog("Connecting to forum...");
				Main.ShowHourglass();
			} else {
				ShowDialog3("You need to save your robot publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public function finishCommenting(e:Event):void {
			if (!Database.waitingForResponse || (Database.curTransactionType != Database.ACTION_COMMENT_ROBOT && Database.curTransactionType != Database.ACTION_COMMENT_REPLAY && Database.curTransactionType != Database.ACTION_COMMENT_CHALLENGE)) return;
			var threadID:int = Database.FinishCommenting(e);
			if (threadID != -1) {
				m_loadWindow.HideFader();
				m_progressDialog.visible = false;
				Main.BrowserRedirect("http://incredibots.com/forums/posting.php?mode=reply&t=" + threadID + (ControllerGame.userName == "_Public" ? "" : "&sid=" + ControllerGame.sessionID), true);
				Main.ShowMouse();
			}
		}
		
		public override function finishExporting(exportStr:String, robotStr:String):void {
			m_loadWindow.visible = false;
			if (m_exportDialog) removeChild(m_exportDialog);
			m_exportDialog = new ExportWindow(this, exportStr, robotStr);
			fader2.visible = true;
			addChild(m_exportDialog);
		}
		
		public override function linkButton(e:MouseEvent, robotID:String = "", robotPublic:Boolean = false):void {
			if (robotPublic) {
				ShowLinkDialog("     Use the link below to\n        link to this robot.", "http://incredibots2.com/?robotID=" + robotID);
			} else {
				ShowDialog3("You need to save your robot publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function embedButton(e:MouseEvent, robotID:String = "", robotPublic:Boolean = false):void {
			if (robotPublic) {
				ShowLinkDialog("Copy the HTML below into your\n  website to embed this robot.", null, false, robotID);
			} else {
				ShowDialog3("You need to save your robot publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function commentReplayButton(e:MouseEvent, replayID:String = "", replayPublic:Boolean = false):void {
			if (replayPublic) {
				Database.CommentOnReplay(replayID, finishCommenting);
				ShowDialog("Connecting to forum...");
				Main.ShowHourglass();
			} else {
				ShowDialog3("You need to save your replay publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function linkReplayButton(e:MouseEvent, replayID:String = "", replayPublic:Boolean = false):void {
			if (replayPublic) {
				ShowLinkDialog("     Use the link below to\n       link to this replay.", "http://incredibots2.com/?replayID=" + replayID);
			} else {
				ShowDialog3("You need to save your replay publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function embedReplayButton(e:MouseEvent, replayID:String = "", replayPublic:Boolean = false):void {
			if (replayPublic) {
				ShowLinkDialog("Copy the HTML below into your\n  website to embed this replay.", null, false, replayID, true);
			} else {
				ShowDialog3("You need to save your replay publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function commentChallengeButton(e:MouseEvent, challengeID:String = "", challengePublic:Boolean = false):void {
			if (challengePublic) {
				Database.CommentOnChallenge(challengeID, finishCommenting);
				ShowDialog("Connecting to forum...");
				Main.ShowHourglass();
			} else {
				ShowDialog3("You need to save your challenge publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function linkChallengeButton(e:MouseEvent, challengeID:String = "", challengePublic:Boolean = false):void {
			if (challengePublic) {
				ShowLinkDialog("     Use the link below to\n       link to this challenge.", "http://incredibots2.com/?challengeID=" + challengeID);
			} else {
				ShowDialog3("You need to save your challenge publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function embedChallengeButton(e:MouseEvent, challengeID:String = "", challengePublic:Boolean = false):void {
			if (challengePublic) {
				ShowLinkDialog("Copy the HTML below into your\n  website to embed this challenge.", null, true, challengeID);
			} else {
				ShowDialog3("You need to save your challenge publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function ShowDialog(msg:String):void {
			if (m_progressDialog) removeChild(m_progressDialog);
			m_progressDialog = new DialogWindow(this, msg);
			addChild(m_progressDialog);
		}
		
		public override function ShowDialog2(msg:String):void {
			if (m_progressDialog) removeChild(m_progressDialog);
			m_progressDialog = new DialogWindow(this, msg, true, true);
			addChild(m_progressDialog);
		}
		
		public override function ShowDialog3(msg:String):void {
			if (m_progressDialog) removeChild(m_progressDialog);
			m_progressDialog = new DialogWindow(this, msg, true);
			addChild(m_progressDialog);
		}
		
		public override function ShowLinkDialog(msg1:String, msg2:String, isEmbedReplay:Boolean = false, id:String = "", isEmbedChallenge:Boolean = false):void {
			if (m_linkDialog) removeChild(m_linkDialog);
			m_linkDialog = new LinkWindow(this, msg1, msg2, isEmbedReplay, id, isEmbedChallenge);
			addChild(m_linkDialog);
		}
		
		public override function HideDialog(e:Event):void {
			Database.nonfatalErrorOccurred = false;
			if (m_loadWindow) m_loadWindow.HideFader();
			if (m_challengeWindow) m_challengeWindow.HideFader();
			if (m_newUserWindow && m_newUserWindow.visible) m_newUserWindow.HideFader();
			else if (m_loginWindow) m_loginWindow.HideFader();
			else if (m_goldLoginWindow) m_goldLoginWindow.HideFader();
			m_progressDialog.visible = false;
			if ((!m_loadWindow || !m_loadWindow.visible) && (!m_newUserWindow || !m_newUserWindow.visible) && (!m_loginWindow || !m_loginWindow.visible) && (!m_challengeWindow || !m_challengeWindow.visible)) {
				fader2.visible = false;
			}
		}
		
		public override function HideLinkDialog(e:Event):void {
			m_linkDialog.visible = false;
			m_loadWindow.HideFader();
		}
		
		public override function HideExportDialog(e:Event):void {
			m_exportDialog.visible = false;
			if (m_loadWindow && m_loadWindow.visible) {
				m_loadWindow.HideFader();
			}
			fader2.visible = false;
		}
		
		public override function HideImportDialog(e:Event):void {
			m_importDialog.visible = false;
			fader2.visible = false;
		}
		
		public override function ShowImportWindow(type:int):void {
			if (m_importDialog) removeChild(m_importDialog);
			m_importDialog = new ImportWindow(this, type);
			fader2.visible = true;
			addChild(m_importDialog);
		}
		
		public override function ShowConfirmDialog(msg:String, type:int):void {
			if (m_progressDialog) removeChild(m_progressDialog);
			m_progressDialog = new DialogWindow(this, msg, true);
			addChild(m_progressDialog);
			m_progressDialog.ShowOKAndCancelButton(type);
		}
		
		public override function HideConfirmDialog(e:Event):void {
			m_progressDialog.visible = false;
			if (m_loadWindow) m_loadWindow.HideFader();
			else fader2.visible = false;
		}
		
		public override function DialogOK(e:Event):void {
			m_progressDialog.visible = false;
			if (m_loadWindow && m_loadWindow.visible) m_loadWindow.HideFader();
			if (m_challengeWindow && m_challengeWindow.visible) m_challengeWindow.HideFader();
			if (m_loginWindow && m_loginWindow.visible) m_loginWindow.HideFader();
			if (m_goldLoginWindow && m_goldLoginWindow.visible) m_goldLoginWindow.HideFader();
			if (m_newUserWindow && m_newUserWindow.visible) m_newUserWindow.HideFader();
		}
		
		public override function ConfirmDeleteRobot(e:MouseEvent):void {
			m_loadWindow.deleteRobotButtonPressed(e, true);
		}
		
		public override function ConfirmDeleteReplay(e:MouseEvent):void {
			m_loadWindow.deleteReplayButtonPressed(e, true);
		}
		
		public override function ConfirmDeleteChallenge(e:MouseEvent):void {
			m_loadWindow.deleteChallengeButtonPressed(e, true);
		}
		
		private function playButtonPressed(e:MouseEvent):void {
			if (!Main.premiumMode || ControllerGame.userName != "") {
				playButton.visible = false;
				fader.visible = true;
				levelSelectGui.visible = true;
				logoShrinking = true;
				if (subscribeButton) subscribeButton.visible = false;
				if (gamesButton) gamesButton.visible = false;
				/*windowL.visible = false;
				windowR.visible = false;
				windowC.visible = false;
				forumPostText.visible = false;
				forumPostButton.visible = false;*/
				removeChild(enableSoundButton);
				removeChild(disableSoundButton);
				levelSelectGui.addChild(enableSoundButton);
				levelSelectGui.addChild(disableSoundButton);
			}
		}
		
		private function contestButtonPressed(e:MouseEvent):void {
			Main.BrowserRedirect("http://incredibots.com/forums/viewtopic.php?t=119105", true);
		}
		
		private function forumPostButtonPressed(e:MouseEvent):void {
			Main.BrowserRedirect("http://incredibots.com/forums/viewtopic.php?p=1269792", true);
		}
		
		private function tankButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 10;
		}
		
		private function shapeButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 11;
		}
		
		private function carButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 12;
		}
		
		private function jumpBotButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 13;
		}
		
		private function dumpBotButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 14;
		}
		
		private function catapultButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 15;
		}
		
		private function homeMovieButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 16;
		}
		
		private function rubeGoldbergButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 17;
		}
		
		private function tutorialButton(e:MouseEvent):void {
			if (m_tutorialWindow) removeChild(m_tutorialWindow);
			m_tutorialWindow = new TutorialSelectWindow(this);
			fader2.visible = true;
			addChild(m_tutorialWindow);
		}
		
		private function sandboxButton(e:MouseEvent):void {
			var settings:SandboxSettings = new SandboxSettings(15.0, 1, 0, 0, 0);
			ControllerSandbox.settings = settings;
			Main.changeControllers = true;
			Main.nextControllerType = 0;
		}
		
		private function advancedButton(e:MouseEvent):void {
			Main.nextControllerType = 0;
			m_sandboxWindow = new AdvancedSandboxWindow(this);
			fader2.visible = true;
			addChild(m_sandboxWindow);
		}
		
		private function editorButton(e:MouseEvent):void {
			ControllerChallenge.challenge = null;
			ControllerChallenge.playChallengeMode = false;
			ControllerChallenge.playOnlyMode = false;
			Main.nextControllerType = 1;
			m_sandboxWindow = new AdvancedSandboxWindow(this);
			fader2.visible = true;
			addChild(m_sandboxWindow);
		}

		public function logout(e:MouseEvent):void {
			fader2.visible = true;
			ShowConfirmDialog("Are you sure you want to log " + ControllerGame.userName +  " out?", 12);
		}

		public override function ConfirmLogout(e:MouseEvent):void {
			Main.premiumMode = false;
			ControllerGame.userName = "_Public";
			logInButton.visible = true;
			logOutButton.visible = false;
			ShowDialog3("You are now logged out.");
			m_progressDialog.ShowOKButton();
			m_progressDialog.StopTimer();
			fader2.visible = true;
			
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.color = 0xFFFFFF;
			userText.text = "Welcome, Guest";
			userText.setTextFormat(format);
		}
		
		private function instructionsButton(e:MouseEvent):void {
			Main.BrowserRedirect("http://www.incredifriends.com/", true);
		}
		
		private function creditsButton(e:MouseEvent):void {
			Main.BrowserRedirect("http://www.incredifriends.com/", true);
		}
		
		private function suggestionsButton(e:MouseEvent):void {
			Main.BrowserRedirect("http://www.incredifriends.com/", true);
		}

		public override function Update():void {
			if (channel && !Main.enableSound) {
				ControllerGame.introVolume -= 0.01;
				var st:SoundTransform = new SoundTransform(ControllerGame.introVolume);
				channel.soundTransform = st;
				if (ControllerGame.introVolume <= 0) {
					channel.stop();
					channel = null;
				}
			}
			
			var physStart:uint = getTimer();
			
			HandleCamera();
			for (var i:int = 0; i < allParts.length; i++) {
				allParts[i].Update(world);
			}
			
			if (replay.Update(frameCounter)) {
				frameCounter = 0;
				replay.syncPointIndex = 0;
				replay.cameraMovementIndex = 0;
				replay.keyPressIndex = 0;
				cannonballs = new Array();
				for (i = 0; i < allParts.length; i++) {
					allParts[i].UnInit(world);
				}
				for (i = allParts.length; i >= 0; i--) {
					if (allParts[i] is ShapePart) allParts[i].Init(world);
				}
				for (i = 0; i < allParts.length; i++) {
					if (allParts[i] is JointPart || allParts[i] is Thrusters) allParts[i].Init(world);
				}
			} else {
				frameCounter++;
			}
			sCanvas.graphics.clear();
			draw.DrawWorld(allParts, new Array(), world, false, false, false, true);
			sSky.Update(false, hasPanned);
			//Main.m_fpsCounter.updatePhys(physStart);
			
			if (!levelSelectGui.visible) {
				sLogo.width = sLogo.measuredWidth * LOGO_STRETCH_WIDTHS[logoFrame] / 100.0;
				sLogo.height = sLogo.measuredHeight * LOGO_STRETCH_HEIGHTS[logoFrame] / 100.0;
				sLogo.x = 400 - sLogo.width / 2;
				sLogo.y = 92.5 - sLogo.height / 2;
				logoFrame = (logoFrame + 1) % 48;
			} else {
				if (logoShrinking) {
					logoShrinking = false;
					if (sLogo.scaleX != sLogo.scaleY) {
						sLogo.scaleX = Math.min(sLogo.scaleX, sLogo.scaleY);
						sLogo.scaleY = sLogo.scaleX;
						logoShrinking = true;
					} else if (sLogo.scaleX > 0.6) {
						sLogo.width -= 25;
						if (sLogo.scaleX < 0.6) sLogo.scaleX = 0.6;
						sLogo.scaleY = sLogo.scaleX;
						logoShrinking = true;
					}
					if (sLogo.x < 215) {
						sLogo.x += 11.7;
						if (sLogo.x > 215) sLogo.x = 215;
						logoShrinking = true;
					}
					if (sLogo.y > 10) {
						sLogo.y -= 2;
						if (sLogo.y < 10) sLogo.y = 10;
						logoShrinking = true;
					}
				}
				if (startHereArrow) {
					arrowAccel = (118 - arrowX) * 0.12;
					arrowVel += arrowAccel;
					arrowX += arrowVel;
					startHereArrow.x = arrowX;
				}
			}
			
			if (Database.errorOccurred) {
				m_progressDialog.StopTimer();
				m_progressDialog.SetMessage(Database.lastErrorMsg, true);
				Database.errorOccurred = false;
				if (Database.versionErrorOccurred) {
					Database.versionErrorOccurred = false;
					m_progressDialog.ShowOKAndCancelButton(5);
				} else {
					m_progressDialog.ShowOKButton();
				}
				removeChild(m_progressDialog);
				addChild(m_progressDialog);
				Main.ShowMouse();
			}
		}
		
		public override function keyInput(key:int, up:Boolean):void {
			var recorded:Boolean = false;
			for (var i:int = 0; i < allParts.length; i++) {
				allParts[i].KeyInput(key, up, true);
			}
		}
		
		public override function SyncReplay(syncPoint:Object):void {
			var bodiesUsed:Array = new Array();
			var curIndex:int = 0;
			for (var i:int = 0; i < allParts.length; i++) {
				if (allParts[i] is ShapePart && !allParts[i].isStatic && !Util.ObjectInArray(allParts[i].GetBody(), bodiesUsed)) {
					allParts[i].GetBody().SetXForm(Util.Vector(syncPoint.positions[curIndex].x, syncPoint.positions[curIndex].y), syncPoint.angles[curIndex]);
					curIndex++;
					bodiesUsed.push(allParts[i].GetBody());
				}
			}
			for (i = 0; i < cannonballs.length; i++) {
				cannonballs[i].SetXForm(syncPoint.cannonballPositions[i], 0);
			}
		}

		public override function SyncReplay2(syncPoint1:Object, syncPoint2:Object):void {
			var syncPointIndex:int = replay.syncPoints.indexOf(syncPoint1);
			var bodiesUsed:Array = new Array();
			var curIndex:int = 0;
			for (var i:int = 0; i < allParts.length; i++) {
				if (allParts[i] is ShapePart && !allParts[i].isStatic && !Util.ObjectInArray(allParts[i].GetBody(), bodiesUsed)) {
					allParts[i].GetBody().SetXForm(Util.Vector(replaySplineXs[0][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * (replaySplineXs[1][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * (replaySplineXs[2][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * replaySplineXs[3][syncPointIndex][curIndex])), replaySplineYs[0][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * (replaySplineYs[1][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * (replaySplineYs[2][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * replaySplineYs[3][syncPointIndex][curIndex]))), replaySplineAngles[0][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * (replaySplineAngles[1][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * (replaySplineAngles[2][syncPointIndex][curIndex] + (frameCounter - syncPoint1.frame) * replaySplineAngles[3][syncPointIndex][curIndex])));
					curIndex++;
					bodiesUsed.push(allParts[i].GetBody());
				}
			}
			for (i = 0; i < cannonballs.length; i++) {
				if (syncPoint1.cannonballPositions.length > i) {
					var frameDiff:int = syncPoint2.frame - syncPoint1.frame;
					var newX:Number = (syncPoint1.cannonballPositions[i].x * (syncPoint2.frame - frameCounter) + syncPoint2.cannonballPositions[i].x * (frameCounter - syncPoint1.frame)) / frameDiff;
					var newY:Number = (syncPoint1.cannonballPositions[i].y * (syncPoint2.frame - frameCounter) + syncPoint2.cannonballPositions[i].y * (frameCounter - syncPoint1.frame)) / frameDiff;
					cannonballs[i].SetXForm(Util.Vector(newX, newY), 0);
				} else {
					cannonballs[i].SetXForm(syncPoint2.cannonballPositions[i], 0);
				}
			}
		}

		public override function MoveCameraForReplay(cameraMovement:Object):void {

		}

		public override function World2ScreenX(x:Number):Number {
			return x * m_physScale - draw.m_drawXOff;
		}
		
		public override function World2ScreenY(y:Number):Number {
			return y * m_physScale - draw.m_drawYOff;
		}

		private function HandleCamera():void {
			if (cameraPart) {
				var oldX:Number = draw.m_drawXOff;
				var oldY:Number = draw.m_drawYOff;
				draw.m_drawXOff = cameraPart.GetBody().GetWorldCenter().x * m_physScale - ZOOM_FOCUS_X;
				draw.m_drawYOff = cameraPart.GetBody().GetWorldCenter().y * m_physScale - ZOOM_FOCUS_Y;
				if (draw.m_drawYOff < -760) draw.m_drawYOff = -760;
				if (oldX != draw.m_drawXOff || oldY != draw.m_drawYOff) {
					hasPanned = true;
					sGround.x = World2ScreenX(-42.36);
					sGround.y = World2ScreenY(9.55);
				}
			}
		}
		
		private function ComputeReplaySplines(type:int):Array {
			// Compute the h and b
			var h:Array = new Array();
			var b:Array = new Array();
			for (var i:int = 0; i < replay.syncPoints.length - 1; i++) { 
				h.push(replay.syncPoints[i + 1].frame - replay.syncPoints[i].frame);
				var inner:Array = new Array();
				for (var j:int = 0; j < replay.syncPoints[0].positions.length; j++) {
					if (type == 0) inner.push((replay.syncPoints[i + 1].positions[j].x - replay.syncPoints[i].positions[j].x) / h[i]);
					else if (type == 1) inner.push((replay.syncPoints[i + 1].positions[j].y - replay.syncPoints[i].positions[j].y) / h[i]);
					else {
						var deltaAngle:Number = replay.syncPoints[i + 1].angles[j] - replay.syncPoints[i].angles[j];
						if (Math.abs(deltaAngle) > 300) {
							var a1:Number = Util.NormalizeAngle(replay.syncPoints[i].angles[j]);
							var a2:Number = Util.NormalizeAngle(replay.syncPoints[i + 1].angles[j]);
							if (Math.abs(a1 - a2) < Math.PI) {
								deltaAngle = a2 - a1;
							} else if (a1 > a2) {
								deltaAngle = a2 + 2 * Math.PI - a1;
							} else {
								deltaAngle = a2 - (a1 + 2 * Math.PI);
							}
						}
						inner.push(deltaAngle / h[i]);
					}
				}
				b.push(inner);
			}

			// Gaussian Elimination
			var u:Array = new Array();
			var v:Array = new Array();
			u.push(0);
			u.push(2 * (h[0] + h[1]));
			inner = new Array();
			for (j = 0; j < replay.syncPoints[0].positions.length; j++) {
				inner.push(0);
			}
			v.push(inner);
			inner = new Array();
			for (j = 0; j < replay.syncPoints[0].positions.length; j++) {
				inner.push(6 * (b[1][j] - b[0][j]));
			}
			v.push(inner);
			for (i = 2; i < replay.syncPoints.length - 1; i++) {
				u.push(2 * (h[i - 1] + h[i]) - h[i - 1] * h[i - 1] / u[i - 1]);
				inner = new Array();
				for (j = 0; j < replay.syncPoints[0].positions.length; j++) {
					inner.push(6 * (b[i][j] - b[i - 1][j]) - h[i - 1] * v[i - 1][j] / u[i - 1]);
				}
				v.push(inner);
			}

			// Back-substitution
			var z:Array = new Array();
			inner = new Array();
			for (j = 0; j < replay.syncPoints[0].positions.length; j++) {
				inner.push(0);
			}
			z[replay.syncPoints.length - 1] = inner;
			for (i = replay.syncPoints.length - 2; i > 0; i--) {
				inner = new Array();
				for (j = 0; j < replay.syncPoints[0].positions.length; j++) {
					inner.push((v[i][j] - h[i] * z[i + 1][j]) / u[i]);
				}
				z[i] = inner;
			}
			inner = new Array();
			for (j = 0; j < replay.syncPoints[0].positions.length; j++) {
				inner.push(0);
			}
			z[0] = inner;
			
			var S:Array = new Array();
			var As:Array = new Array();
			var Bs:Array = new Array();
			var Cs:Array = new Array();
			var Ds:Array = new Array();
			for (i = 0; i < replay.syncPoints.length - 1; i++) {
				var innerA:Array = new Array();
				var innerB:Array = new Array();
				var innerC:Array = new Array();
				var innerD:Array = new Array();
				for (j = 0; j < replay.syncPoints[0].positions.length; j++) {
					innerA.push(type == 0 ? replay.syncPoints[i].positions[j].x : (type == 1 ? replay.syncPoints[i].positions[j].y : replay.syncPoints[i].angles[j]));
					deltaAngle = replay.syncPoints[i + 1].angles[j] - replay.syncPoints[i].angles[j];
					if (Math.abs(deltaAngle) > 300) {
						a1 = Util.NormalizeAngle(replay.syncPoints[i].angles[j]);
						a2 = Util.NormalizeAngle(replay.syncPoints[i + 1].angles[j]);
						if (Math.abs(a1 - a2) < Math.PI) {
							deltaAngle = a2 - a1;
						} else if (a1 > a2) {
							deltaAngle = a2 + 2 * Math.PI - a1;
						} else {
							deltaAngle = a2 - (a1 + 2 * Math.PI);
						}
					}
					innerB.push(-h[i] * z[i + 1][j] / 6 - h[i] * z[i][j] / 3 + (type == 0 ? replay.syncPoints[i + 1].positions[j].x - innerA[j] : (type == 1 ? replay.syncPoints[i + 1].positions[j].y - innerA[j] : deltaAngle)) / h[i]);
					innerC.push(z[i][j] / 2);
					innerD.push((z[i + 1][j] - z[i][j]) / (6 * h[i]));
				}
				As.push(innerA);
				Bs.push(innerB);
				Cs.push(innerC);
				Ds.push(innerD);
			}
			S.push(As);
			S.push(Bs);
			S.push(Cs);
			S.push(Ds);
			return S;
		}
	}
}