package Gui
{
	import Game.ControllerGame;
	import Game.Tutorials.*;
	
	import fl.controls.Button;
	
	import flash.events.*;
	import flash.text.*;

	public class ScoreWindow extends GuiWindow
	{
		private var cont:ControllerGame;
		private var m_header:TextField;
		private var m_scoreField:TextField;
		private var m_viewReplayButton:Button;
		private var m_saveReplayButton:Button;
		private var m_submitScoreButton:Button;
		private var m_mainMenuButton:Button;
		private var m_cancelButton:Button;
		private var m_nextLevelButton:Button;
		
		public function ScoreWindow(contr:ControllerGame, score:int)
		{
			cont = contr;
			
			m_header = new TextField();
			m_header.text = "Congratulations!";
			m_header.width = 100;
			m_header.height = 20;
			m_header.textColor = 0x242930;
			m_header.selectable = false;
			m_header.x = 27;
			m_header.y = 20;
			var format:TextFormat = new TextFormat();
			format.align = TextFormatAlign.CENTER;
			format.font = Main.GLOBAL_FONT;
			m_header.setTextFormat(format);
			addChild(m_header);
			
			m_scoreField = new TextField();
			m_scoreField.text = "Your score is: " + score;
			m_scoreField.width = 120;
			m_scoreField.height = 20;
			m_scoreField.textColor = 0x242930;
			m_scoreField.selectable = false;
			m_scoreField.x = 17;
			m_scoreField.y = 40;
			format = new TextFormat();
			format.align = TextFormatAlign.CENTER;
			format.font = Main.GLOBAL_FONT;
			m_scoreField.setTextFormat(format);
			addChild(m_scoreField);
			
			m_viewReplayButton = new GuiButton((ControllerGame.viewingUnsavedReplay ? "View Again!" : "View Replay"), 22, 60, 110, 35, viewReplayButton, GuiButton.PURPLE);
			addChild(m_viewReplayButton);
			m_saveReplayButton = new GuiButton("Save Replay", 22, 90, 110, 35, saveReplayButton, GuiButton.PURPLE);
			addChild(m_saveReplayButton);
			m_submitScoreButton = new GuiButton("Submit Score", 22, 120, 110, 35, cont.submitButton, GuiButton.PURPLE);
			addChild(m_submitScoreButton);
			m_mainMenuButton = new GuiButton("Main Menu", 22, 150, 110, 35, cont.newButton, GuiButton.PURPLE);
			addChild(m_mainMenuButton);
			m_cancelButton = new GuiButton("Close", 22, 180, 110, 35, cancelButton, GuiButton.PURPLE);
			addChild(m_cancelButton);
			if (cont is ControllerTutorial) {
				m_nextLevelButton = new GuiButton("Next Level", 22, 210, 110, 35, nextButton, GuiButton.PURPLE);
				addChild(m_nextLevelButton);
			}
			
			super(323, 130, 154, (cont is ControllerTutorial ? 260 : 230));
		}
		
		private function viewReplayButton(e:MouseEvent):void  {
			cont.viewReplayButton(e);
		}
		
		private function saveReplayButton(e:MouseEvent):void {
			cont.saveReplayButton(e);
		}
		
		private function cancelButton(e:MouseEvent):void {
			visible = false;
			cont.m_fader.visible = false;
		}
		
		private function nextButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType++;
			ControllerGame.playingReplay = false;
			ControllerGame.viewingUnsavedReplay = false;
		}
	}
}