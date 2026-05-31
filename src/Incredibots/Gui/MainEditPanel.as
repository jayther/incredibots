package Gui
{
	import Game.Challenges.*;
	import Game.ControllerGame;
	import Game.Graphics.Resource;
	import Game.Tutorials.*;
	
	import General.Util;
	
	import Parts.*;
	
	import fl.controls.*;
	import fl.events.*;
	
	import flash.display.*;
	import flash.events.*;
	import flash.text.*;
	
	import mx.core.BitmapAsset;

	public class MainEditPanel extends GuiWindow
	{
		private var cont:ControllerGame;

		private var m_editPanel:Sprite;
		private var m_gamePanel:Sprite;
		private var m_pausePanel:Sprite;
		
		private var m_playButton:Button;
		private var m_pauseButton:Button;
		private var m_resetButton:Button;
		private var m_resetButton2:Button;
		private var m_rewindButton:Button = null;
		private var m_rewindButton2:Button = null;
		private var m_saveReplayButton:Button;
		private var m_saveReplayButton2:Button;
		private var m_saveButton:Button;
		private var m_loadButton:Button;
		private var m_loadReplayButton:Button;
		private var m_newButton:Button;
		private var m_pasteButton:Button;
		
		private var m_timer1:TextField;
		private var m_timer2:TextField;
		
		private var m_circleButton:GuiButton;
		private var m_rectButton:GuiButton;
		private var m_triangleButton:GuiButton;
		private var m_fixedJointButton:GuiButton;
		private var m_revoluteJointButton:GuiButton;
		private var m_prismaticJointButton:GuiButton;
		private var m_mainPasteButton:GuiButton;
		private var m_textButton:GuiButton;
		
		private var m_header:TextField;
		private var m_rateButton:Button;
		private var m_featureButton:Button;
		private var m_featureButton2:Button;
		private var m_commentButton:Button;
		private var m_commentButton2:Button;
		private var m_linkButton:Button;
		private var m_linkButton2:Button;
		private var m_embedButton:Button;
		private var m_embedButton2:Button;
		
		private var m_creditsLeftLabel:TextField;
		private var m_undoButton:Button;
		private var m_redoButton:Button;
		private var m_zoomInButton:Button;
		private var m_zoomOutButton:Button;
		
		private var m_tutorialButton:Button;
		
		public function MainEditPanel(contr:ControllerGame) {
			super(0, 5, 800, 95);
			cont = contr;

			m_editPanel = new Sprite();
			addChild(m_editPanel);
			m_gamePanel = new Sprite();
			m_gamePanel.visible = false;
			addChild(m_gamePanel);
			m_pausePanel = new Sprite();
			m_pausePanel.visible = false;
			addChild(m_pausePanel);
			
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			
			if (!Main.inIFrame) {
				m_circleButton = new GuiButton("Circle", 10, 15, 105, 35, cont.circleButton, GuiButton.BLUE);
				m_editPanel.addChild(m_circleButton);
				m_rectButton = new GuiButton("Rectangle", 110, 15, 105, 35, cont.rectButton, GuiButton.BLUE);
				m_editPanel.addChild(m_rectButton);
				m_triangleButton = new GuiButton("Triangle", 210, 15, 105, 35, cont.triangleButton, GuiButton.BLUE);
				m_editPanel.addChild(m_triangleButton);
				m_fixedJointButton = new GuiButton("Fixed Joint", 10, 45, 105, 35, cont.fjButton, GuiButton.BLUE);
				m_editPanel.addChild(m_fixedJointButton);
				m_revoluteJointButton = new GuiButton("Rotating Joint", 110, 45, 105, 35, cont.rjButton, GuiButton.BLUE);
				m_editPanel.addChild(m_revoluteJointButton);
				m_prismaticJointButton = new GuiButton("Sliding Joint", 210, 45, 105, 35, cont.pjButton, GuiButton.BLUE);
				m_editPanel.addChild(m_prismaticJointButton);
				m_textButton = new GuiButton("Text", 310, 45, 60, 35, cont.textButton, GuiButton.BLUE);
				m_editPanel.addChild(m_textButton);
				m_pasteButton = new GuiButton("Paste", 370, 45, 60, 35, cont.pasteButton, GuiButton.ORANGE);
				m_editPanel.addChild(m_pasteButton);
				m_undoButton = new GuiButton("Undo", 310, 15, 60, 35, cont.undoButton, GuiButton.ORANGE);
				m_editPanel.addChild(m_undoButton);
				m_redoButton = new GuiButton("Redo", 370, 15, 60, 35, cont.redoButton, GuiButton.ORANGE);
				m_editPanel.addChild(m_redoButton);
			}
			m_zoomInButton = new GuiButton("Zoom In", 430, 15, 80, 35, cont.zoomInButton, GuiButton.PINK);
			m_editPanel.addChild(m_zoomInButton);
			m_zoomInButton = new GuiButton("Zoom In", 430, 15, 80, 35, cont.zoomInButton, GuiButton.PINK);
			m_gamePanel.addChild(m_zoomInButton);
			m_zoomInButton = new GuiButton("Zoom In", 430, 15, 80, 35, cont.zoomInButton, GuiButton.PINK);
			m_pausePanel.addChild(m_zoomInButton);
			m_zoomOutButton = new GuiButton("Zoom Out", 430, 45, 80, 35, cont.zoomOutButton, GuiButton.PINK);
			m_editPanel.addChild(m_zoomOutButton);
			m_zoomOutButton = new GuiButton("Zoom Out", 430, 45, 80, 35, cont.zoomOutButton, GuiButton.PINK);
			m_gamePanel.addChild(m_zoomOutButton);
			m_zoomOutButton = new GuiButton("Zoom Out", 430, 45, 80, 35, cont.zoomOutButton, GuiButton.PINK);
			m_pausePanel.addChild(m_zoomOutButton);
			m_loadButton = new GuiButton("Load Robot", 520, 15, 95, 35, cont.loadButton, GuiButton.PURPLE);
			m_editPanel.addChild(m_loadButton);
			m_loadReplayButton = new GuiButton("Load Replay", 520, 45, 95, 35, cont.loadReplayButton, GuiButton.PURPLE);
			m_editPanel.addChild(m_loadReplayButton);
			m_saveButton = new GuiButton("Save...", 610, 15, 85, 35, cont.saveButton, GuiButton.PURPLE);
			m_editPanel.addChild(m_saveButton);
			m_newButton = new GuiButton("Main Menu", 610, 45, 85, 35, cont.newButton, GuiButton.PURPLE);
			m_editPanel.addChild(m_newButton);
			m_creditsLeftLabel = new TextField();
			if (ControllerGame.curWeightClass == 0) m_creditsLeftLabel.text = "Credits Left: ∞";
			else if (ControllerGame.curWeightClass == 1) m_creditsLeftLabel.text = "Credits Left: 5000";
			else m_creditsLeftLabel.text = "Credits Left: 2000";
			m_creditsLeftLabel.width = 100;
			m_creditsLeftLabel.height = 20;
			m_creditsLeftLabel.textColor = 0x242930;
			m_creditsLeftLabel.selectable = false;
			m_creditsLeftLabel.x = 695;
			m_creditsLeftLabel.y = 23;
			m_creditsLeftLabel.setTextFormat(format);
			m_editPanel.addChild(m_creditsLeftLabel);
			format = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.size = 15;
			m_playButton = new GuiButton("Play!", 700, 35, 85, 45, cont.playButton, GuiButton.PLAY, format);
			m_editPanel.addChild(m_playButton);
			m_playButton = new GuiButton("Resume", 705, 45, 75, 35, cont.playButton, GuiButton.RED);
			m_pausePanel.addChild(m_playButton);
			m_pauseButton = new GuiButton("Pause", 705, 45, 75, 35, cont.pauseButton, GuiButton.RED);
			m_gamePanel.addChild(m_pauseButton);
			m_resetButton = new GuiButton((ControllerGame.playingReplay ? "Rewind" : "Stop Simulation"), 558, 45, 120, 35, cont.resetButton, GuiButton.RED);
			m_gamePanel.addChild(m_resetButton);
			m_resetButton2 = new GuiButton((ControllerGame.playingReplay ? "Rewind" : "Stop Simulation"), 558, 45, 120, 35, cont.resetButton, GuiButton.RED);
			m_pausePanel.addChild(m_resetButton2);
			if (ControllerGame.playingReplay) {
				m_rewindButton = new GuiButton("Stop Replay", 558, 15, 120, 35, cont.rewindButton, GuiButton.RED);
				m_gamePanel.addChild(m_rewindButton);
				m_rewindButton2 = new GuiButton("Stop Replay", 558, 15, 120, 35, cont.rewindButton, GuiButton.RED);
				m_pausePanel.addChild(m_rewindButton2);
			} else {
				m_saveReplayButton = new GuiButton("Save Replay", 558, 15, 120, 35, cont.saveReplayButton, GuiButton.PURPLE);
				m_gamePanel.addChild(m_saveReplayButton);
				m_saveReplayButton2 = new GuiButton("Save Replay", 558, 15, 120, 35, cont.saveReplayButton, GuiButton.PURPLE);
				m_pausePanel.addChild(m_saveReplayButton2);
			}
			
			format = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			m_header = new TextField();
			if (ControllerGame.playingReplay) m_header.text = "    Replay in Progress";
			else m_header.text = "Simulation in Progress";
			m_header.selectable = false;
			m_header.x = 300;
			m_header.y = 25;
			m_header.width = 140;
			m_header.height = 20;
			m_header.textColor = 0x242930;
			m_header.setTextFormat(format);
			m_gamePanel.addChild(m_header);
			m_header = new TextField();
			if (ControllerGame.playingReplay) m_header.text = "    Replay in Progress";
			else m_header.text = "Simulation in Progress";
			m_header.selectable = false;
			m_header.x = 300;
			m_header.y = 25;
			m_header.width = 140;
			m_header.height = 20;
			m_header.textColor = 0x242930;
			m_header.setTextFormat(format);
			m_pausePanel.addChild(m_header);
			
			m_featureButton = new GuiButton("Feature!", 85, 15, 90, 35, cont.featureButton, GuiButton.PURPLE);
			m_gamePanel.addChild(m_featureButton);
			m_featureButton2 = new GuiButton("Feature!", 85, 15, 90, 35, cont.featureButton, GuiButton.PURPLE);
			m_pausePanel.addChild(m_featureButton2);
			ShowFeatureButton();
			m_rateButton = new GuiButton((ControllerGame.playingReplay ? "Rate this Replay!" : "Rate this Robot!"), 165, 15, 140, 35, rateButton, GuiButton.ORANGE);
			m_gamePanel.addChild(m_rateButton);
			m_rateButton = new GuiButton((ControllerGame.playingReplay ? "Rate this Replay!" : "Rate this Robot!"), 165, 15, 140, 35, rateButton, GuiButton.ORANGE);
			m_pausePanel.addChild(m_rateButton);
			m_commentButton = new GuiButton((ControllerGame.playingReplay ? "Comment on this Replay" : "Comment on this Robot"), 15, 45, 160, 35, commentButton, GuiButton.ORANGE);
			m_gamePanel.addChild(m_commentButton);
			m_commentButton2 = new GuiButton((ControllerGame.playingReplay ? "Comment on this Replay" : "Comment on this Robot"), 15, 45, 160, 35, commentButton, GuiButton.ORANGE);
			m_pausePanel.addChild(m_commentButton2);
			m_linkButton = new GuiButton((ControllerGame.playingReplay ? "Link to this Replay" : "Link to this Robot"), 165, 45, 140, 35, linkButton, GuiButton.ORANGE);
			m_gamePanel.addChild(m_linkButton);
			m_linkButton2 = new GuiButton((ControllerGame.playingReplay ? "Link to this Replay" : "Link to this Robot"), 165, 45, 140, 35, linkButton, GuiButton.ORANGE);
			m_pausePanel.addChild(m_linkButton2);
			m_embedButton = new GuiButton((ControllerGame.playingReplay ? "Embed this Replay" : "Embed this Robot"), 295, 45, 140, 35, embedButton, GuiButton.ORANGE);
			m_gamePanel.addChild(m_embedButton);
			m_embedButton2 = new GuiButton((ControllerGame.playingReplay ? "Embed this Replay" : "Embed this Robot"), 295, 45, 140, 35, embedButton, GuiButton.ORANGE);
			m_pausePanel.addChild(m_embedButton2);
			
			if (cont is ControllerTutorial || cont is ControllerHomeMovies || cont is ControllerRubeGoldberg) {
				m_tutorialButton = new GuiButton("View Previous Tip", 660, 90, 140, 40, cont.tutorialButton, GuiButton.PURPLE);
				m_editPanel.addChild(m_tutorialButton);
			}
			
			format = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.size = 24;
			m_timer1 = new TextField();
			m_timer1.text = "0:00";
			m_timer1.width = 80;
			m_timer1.height = 30;
			m_timer1.textColor = 0x242930;
			m_timer1.selectable = false;
			m_timer1.x = 30;
			m_timer1.y = 22;
			m_timer1.setTextFormat(format);
			m_gamePanel.addChild(m_timer1);
			m_timer2 = new TextField();
			m_timer2.text = "0:00";
			m_timer2.width = 80;
			m_timer2.height = 30;
			m_timer2.textColor = 0x242930;
			m_timer2.selectable = false;
			m_timer2.x = 30;
			m_timer2.y = 22;
			m_timer2.setTextFormat(format);
			m_pausePanel.addChild(m_timer2);
		}
		
		public function Update(curAction:int):void {
			if (!Main.inIFrame) {
				if (curAction == ControllerGame.NEW_CIRCLE) m_circleButton.SetState(true);
				else if (m_circleButton.depressed) m_circleButton.SetState(false);
				
				if (curAction == ControllerGame.NEW_RECT) m_rectButton.SetState(true);
				else if (m_rectButton.depressed) m_rectButton.SetState(false);
				
				if (curAction == ControllerGame.NEW_TRIANGLE) m_triangleButton.SetState(true);
				else if (m_triangleButton.depressed) m_triangleButton.SetState(false);
				
				if (curAction == ControllerGame.NEW_FIXED_JOINT) m_fixedJointButton.SetState(true);
				else if (m_fixedJointButton.depressed) m_fixedJointButton.SetState(false);
				
				if (curAction == ControllerGame.NEW_REVOLUTE_JOINT) m_revoluteJointButton.SetState(true);
				else if (m_revoluteJointButton.depressed) m_revoluteJointButton.SetState(false);
				
				if (curAction == ControllerGame.NEW_PRISMATIC_JOINT) m_prismaticJointButton.SetState(true);
				else if (m_prismaticJointButton.depressed) m_prismaticJointButton.SetState(false);
				
				if (curAction == ControllerGame.NEW_TEXT) m_textButton.SetState(true);
				else if (m_textButton.depressed) m_textButton.SetState(false);
			}
			if (ControllerGame.playingReplay) {
				m_featureButton.label = (ControllerGame.curReplayFeatured ? "Un-feature!" : "Feature!");
				m_featureButton2.label = (ControllerGame.curReplayFeatured ? "Un-feature!" : "Feature!");
			} else {
				m_featureButton.label = (ControllerGame.curRobotFeatured ? "Un-feature!" : "Feature!");
				m_featureButton2.label = (ControllerGame.curRobotFeatured ? "Un-feature!" : "Feature!");
			}
		}
		
		public function rateButton(e:MouseEvent):void {
			if (ControllerGame.playingReplay) {
				cont.rateReplayButton(e);
			} else {
				cont.rateButton(e);
			}
		}
		
		public function commentButton(e:MouseEvent):void {
			if (ControllerGame.playingReplay) {
				cont.commentReplayButton(e);
			} else {
				cont.commentButton(e);
			}
		}
		
		public function linkButton(e:MouseEvent):void {
			if (ControllerGame.playingReplay) {
				cont.linkReplayButton(e);
			} else {
				cont.linkButton(e);
			}
		}
		
		public function embedButton(e:MouseEvent):void {
			if (ControllerGame.playingReplay) {
				cont.embedReplayButton(e);
			} else {
				cont.embedButton(e);
			}
		}
		
		public function SetCreditsLeft(creditsUsed:int):void {
			var creditsLeft:String;
			if (ControllerGame.curWeightClass == 0) creditsLeft = "∞";
			else if (ControllerGame.curWeightClass == 1 && cont is ControllerObstacleCourse) creditsLeft = "" + (9000 - creditsUsed);
			else if (ControllerGame.curWeightClass == 1) creditsLeft = "" + (ControllerGame.MIDDLEWEIGHT_CREDITS - creditsUsed);
			else if (ControllerGame.curWeightClass == 2 && cont is ControllerObstacleCourse) creditsLeft = "" + (ControllerGame.LIGHTWEIGHT_CREDITS * 2 - creditsUsed);
			else creditsLeft = "" + (ControllerGame.LIGHTWEIGHT_CREDITS - creditsUsed);
			m_creditsLeftLabel.text = "Credits Left: " + creditsLeft;
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			m_creditsLeftLabel.setTextFormat(format);
		}
		
		public function SetTimer(frameCounter:int):void {
			if (frameCounter >= 108000) {
				m_timer1.text = "59:59";
				m_timer2.text = "59:59";
			} else {
				var mins:int = frameCounter / 1800;
				frameCounter %= 1800;
				var secs:int = frameCounter / 30;
				if (secs < 10) {
					m_timer1.text = mins + ":0" + secs;
					m_timer2.text = mins + ":0" + secs;
				} else {
					m_timer1.text = mins + ":" + secs;
					m_timer2.text = mins + ":" + secs;
				}
			}
			var format:TextFormat = new TextFormat();
			format.font = Main.GLOBAL_FONT;
			format.size = 24;
			m_timer1.setTextFormat(format);
			m_timer2.setTextFormat(format);
		}
		
		public function ShowEditPanel(wasPlayingReplay:Boolean = false):void {
			m_editPanel.visible = true;
			m_gamePanel.visible = false;
			m_pausePanel.visible = false;
			
			if (wasPlayingReplay) {
				m_gamePanel.removeChild(m_resetButton);
				m_pausePanel.removeChild(m_resetButton2);
				m_gamePanel.removeChild(m_rewindButton);
				m_pausePanel.removeChild(m_rewindButton2);
				m_gamePanel.removeChild(m_commentButton);
				m_pausePanel.removeChild(m_commentButton2);
				m_gamePanel.removeChild(m_linkButton);
				m_pausePanel.removeChild(m_linkButton2);
				m_gamePanel.removeChild(m_embedButton);
				m_pausePanel.removeChild(m_embedButton2);
				
				m_resetButton = new GuiButton("Stop Simulation", 558, 45, 120, 35, cont.resetButton, GuiButton.RED);
				m_gamePanel.addChild(m_resetButton);
				m_resetButton2 = new GuiButton("Stop Simulation", 558, 45, 120, 35, cont.resetButton, GuiButton.RED);
				m_pausePanel.addChild(m_resetButton2);
				m_saveReplayButton = new GuiButton("Save Replay", 558, 15, 120, 35, cont.saveReplayButton, GuiButton.PURPLE);
				m_gamePanel.addChild(m_saveReplayButton);
				m_saveReplayButton2 = new GuiButton("Save Replay", 558, 15, 120, 35, cont.saveReplayButton, GuiButton.PURPLE);
				m_pausePanel.addChild(m_saveReplayButton2);
				
				m_commentButton = new GuiButton("Comment on this Robot", 15, 45, 160, 35, commentButton, GuiButton.ORANGE);
				m_gamePanel.addChild(m_commentButton);
				m_commentButton2 = new GuiButton("Comment on this Robot", 15, 45, 160, 35, commentButton, GuiButton.ORANGE);
				m_pausePanel.addChild(m_commentButton2);
				m_linkButton = new GuiButton("Link to this Robot", 165, 45, 140, 35, linkButton, GuiButton.ORANGE);
				m_gamePanel.addChild(m_linkButton);
				m_linkButton2 = new GuiButton("Link to this Robot", 165, 45, 140, 35, linkButton, GuiButton.ORANGE);
				m_pausePanel.addChild(m_linkButton2);
				m_embedButton = new GuiButton("Embed this Robot", 295, 45, 140, 35, embedButton, GuiButton.ORANGE);
				m_gamePanel.addChild(m_embedButton);
				m_embedButton2 = new GuiButton("Embed this Robot", 295, 45, 140, 35, embedButton, GuiButton.ORANGE);
				m_pausePanel.addChild(m_embedButton2);
			}
		}
		
		public function ShowGamePanel():void {
			m_editPanel.visible = false;
			m_gamePanel.visible = true;
			m_pausePanel.visible = false;
		}
		
		public function ShowPausePanel(showSaveReplay:Boolean, showRewind:Boolean = false):void {
			m_editPanel.visible = false;
			m_gamePanel.visible = false;
			m_pausePanel.visible = true;
			if (m_rewindButton) m_rewindButton.visible = showRewind;
			if (m_saveReplayButton) m_saveReplayButton.visible = showSaveReplay;
		}
		
		public function ShowFeatureButton():void {
			m_featureButton.visible = Util.ObjectInArray(ControllerGame.userName, ControllerGame.ADMIN_USERS);
			m_featureButton2.visible = Util.ObjectInArray(ControllerGame.userName, ControllerGame.ADMIN_USERS);
		}
		
		public static function checkboxUncheckedBase():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxABase();
			bm.smoothing = true;
			return bm;
		}
		
		public static function checkboxUncheckedRoll():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxARoll();
			bm.smoothing = true;
			return bm;
		}
		
		public static function checkboxUncheckedClick():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxAClick();
			bm.smoothing = true;
			return bm;
		}
		
		public static function checkboxUncheckedDisabled():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxADisabled();
			bm.smoothing = true;
			return bm;
		}
		
		public static function checkboxCheckedBase():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxBBase();
			bm.smoothing = true;
			return bm;
		}
		
		public static function checkboxCheckedRoll():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxBRoll();
			bm.smoothing = true;
			return bm;
		}
		
		public static function checkboxCheckedClick():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxBClick();
			bm.smoothing = true;
			return bm;
		}
		
		public static function checkboxCheckedDisabled():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiCheckboxBDisabled();
			bm.smoothing = true;
			return bm;
		}
		
		public static function sliderGroove():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiSliderGroove();
			bm.smoothing = true;
			return bm;
		}
		
		public static function sliderGrooveDisabled():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiSliderGrooveDisabled();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarField():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarField();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarBase():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarBase();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarRoll():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarRoll();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarClick():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarClick();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarTallBase():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarTallBase();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarTallRoll():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarTallRoll();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarTallClick():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarTallClick();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarButtonUpBase():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarButtonUpBase();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarButtonUpRoll():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarButtonUpRoll();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarButtonUpClick():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarButtonUpClick();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarButtonDownBase():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarButtonDownBase();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarButtonDownRoll():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarButtonDownRoll();
			bm.smoothing = true;
			return bm;
		}
		
		public static function scrollbarButtonDownClick():BitmapAsset {
			var bm:BitmapAsset = new Resource.cGuiScrollbarButtonDownClick();
			bm.smoothing = true;
			return bm;
		}
	}
}