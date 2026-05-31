/*
* Copyright (c) 2006-2007 Erin Catto http://www.gphysics.com
*
* This software is provided 'as-is', without any express or implied
* warranty.  In no event will the authors be held liable for any damages
* arising from the use of this software.
* Permission is granted to anyone to use this software for any purpose,
* including commercial applications, and to alter it and redistribute it
* freely, subject to the following restrictions:
* 1. The origin of this software must not be misrepresented; you must not
* claim that you wrote the original software. If you use this software
* in a product, an acknowledgment in the product documentation would be
* appreciated but is not required.
* 2. Altered source versions must be plainly marked as such, and must not be
* misrepresented as being the original software.
* 3. This notice may not be removed or altered from any source distribution.
*/

package{

import Box2D.Collision.*;
import Box2D.Collision.Shapes.*;
import Box2D.Common.Math.*;
import Box2D.Dynamics.*;
import Box2D.Dynamics.Contacts.*;
import Box2D.Dynamics.Joints.*;

import Game.*;
import Game.Challenges.*;
import Game.Graphics.Resource;
import Game.Tutorials.*;

import General.*;

import flash.display.*;
import flash.events.Event;
import flash.net.*;
import flash.system.Security;
import flash.text.*;
import flash.ui.*;

import mx.core.BitmapAsset;

// permanent mochi ID for version 0.02: 1913f89f65e17063

	public dynamic class Main extends Sprite {
	
		//======================
		// Member data
		//======================
		static public var m_fpsCounter:FpsCounter = new FpsCounter();
		static public var m_curController:Controller = null;
		static public var changeControllers:Boolean = false;
		static public var nextControllerType:int = -1;
		static public var firstFrame:Boolean = true;
		static public var frameCounter:int = 0;
		static public var inIFrame:Boolean = false;
		
		static public var theRoot:Sprite = null;
		
		static public var mouseCursor:BitmapAsset;
		static public var mouseHourglass:BitmapAsset;
		
		static public var loadRobotMode:Boolean = false;
		static public var loadReplayMode:Boolean = false;
		static public var loadChallengeMode:Boolean = false;
		static public var premiumMode:Boolean = false;
		static public var enableSound:Boolean = true;
		
		static public const VERSION_STRING:String = "2.23 CE";
		static public const DEBUG_VERSION:Boolean = true;
		static public const ENABLE_SITE_LOCK:int = 643 - (DEBUG_VERSION ? 2 : 1);
		static public var _mochiads_game_id:String = "50feb50977299858";
		
		static public var lastAdTime:int = 0;
		
		static public const GLOBAL_FONT:String = "Arial";
		
		public static function BrowserRedirect(url:String = null, newWindow:Boolean = false, parent:Boolean = false):void {
			var req:URLRequest;
			if (url) {
				req = new URLRequest(url);
			} else {
				req = new URLRequest("http://www.incredifriends.com/");
			}
			if (newWindow) {
				navigateToURL(req, "_blank");
			} else if (parent) {
				navigateToURL(req, "_top");
			} else {
				navigateToURL(req, "_self");
			}
		}
		
		public function Main() {
			theRoot = this;
			
			Security.allowDomain("cdn.mochiads.com");
			
			var urlString:String = root.loaderInfo.loaderURL;
			var urlStart:int = urlString.indexOf("://") + 3;
			var urlEnd:int = urlString.indexOf("/", urlStart);
			var domain:String = urlString.substring(urlStart, urlEnd);
			var lastDot:int = domain.lastIndexOf(".") - 1;
			var domEnd:int = domain.lastIndexOf(".", lastDot) + 1;
			domain = domain.substring(domEnd, domain.length);
				
			if (ENABLE_SITE_LOCK == 643 && domain != "amazonaws.com" && domain != "incredibots2.com") {
				BrowserRedirect();
				return;
			}
			
			if (domain == "incredibotsgold.com") premiumMode = true;
			
			addEventListener(Event.ENTER_FRAME, update, false, 0, true);
			addEventListener(Event.ADDED_TO_STAGE, Init, false, 0, true);
			
			LSOManager.Init();
			
			// Hide the mouse
			Mouse.hide();
			stage.addEventListener(Event.MOUSE_LEAVE,rehideMouse);
			
			if (DEBUG_VERSION) {
				//m_fpsCounter.x = 7;
				//m_fpsCounter.y = 525;
				//theRoot.addChild(m_fpsCounter);
			}
			
			contextMenu = new ContextMenu();
			contextMenu.hideBuiltInItems();
		}
		
		private function Init(e:Event):void {
			Input.Init();
		}
		
		private function rehideMouse(e:Event):void {			
			Mouse.hide();
		}
		
		public function update(e:Event):void {
			frameCounter++;
			if (firstFrame) {
				var urlParams:Object;
				if (DEBUG_VERSION) urlParams = root.loaderInfo.parameters;
				else urlParams = root.loaderInfo.loader.loaderInfo.parameters;
				var key:String;
				for (key in urlParams) {
					if (key == "replayID") {
						loadReplayMode = true;
						var replayID:String = urlParams[key];
					} else if (key == "robotID") {
						loadRobotMode = true;
						var robotID:String = urlParams[key];
					} else if (key == "challengeID") {
						loadChallengeMode = true;
						var challengeID:String = urlParams[key];
					} else if (key == "iframe") {
						inIFrame = true;
					}
				}
				
				if (loadReplayMode && !premiumMode) {
					ControllerSandbox.settings = new SandboxSettings(15.0, 0, 0, 0, 0);
					m_curController = new ControllerSandbox();
					(m_curController as ControllerGame).LoadReplayNow(replayID);
					ControllerGame.potentialReplayID = replayID;
					ControllerGame.potentialReplayPublic = true;
					ControllerGame.replayDirectlyLinked = true;
					theRoot.addChild(m_curController);
					nextControllerType = 0;
				} else if (loadRobotMode && !premiumMode) {
					ControllerSandbox.settings = new SandboxSettings(15.0, 0, 0, 0, 0);
					m_curController = new ControllerSandbox();
					(m_curController as ControllerGame).LoadRobotNow(robotID);
					ControllerGame.potentialRobotID = robotID;
					ControllerGame.potentialRobotPublic = true;
					theRoot.addChild(m_curController);
					nextControllerType = 0;
				} else if (loadChallengeMode && !premiumMode) {
					ControllerSandbox.settings = new SandboxSettings(15.0, 0, 0, 0, 0);
					m_curController = new ControllerSandbox();
					(m_curController as ControllerGame).LoadChallengeNow(challengeID);
					ControllerGame.potentialChallengeID = challengeID;
					ControllerGame.potentialChallengePublic = true;
					theRoot.addChild(m_curController);
					nextControllerType = 0;
				} else {
					m_curController = new ControllerMainMenu();
					theRoot.addChild(m_curController);
				}
				
				mouseCursor = new Resource.cMouseCursor();
				mouseCursor.smoothing = true;
				mouseCursor.visible = (m_curController is ControllerMainMenu);
				stage.addChild(mouseCursor);
				mouseHourglass = new Resource.cMouseHourglass();
				mouseHourglass.visible = !(m_curController is ControllerMainMenu);
				mouseHourglass.smoothing = true;
				stage.addChild(mouseHourglass);
				
				firstFrame = false;
			}
			
			//trace(getTimer());

			// Reset
			if (changeControllers) {
				theRoot.removeChild(m_curController);
				if (nextControllerType == -1) {
					m_curController = new ControllerMainMenu(true);
				} else if (nextControllerType == 10) {
					m_curController = new ControllerTank();
				} else if (nextControllerType == 11) {
					m_curController = new ControllerShapes();
				} else if (nextControllerType == 12) {
					m_curController = new ControllerCar();
				} else if (nextControllerType == 13) {
					m_curController = new ControllerJumpbot();
				} else if (nextControllerType == 14) {
					m_curController = new ControllerDumpbot();
				} else if (nextControllerType == 15) {
					m_curController = new ControllerCatapult();
				} else if (nextControllerType == 16) {
					m_curController = new ControllerHomeMovies();
				} else if (nextControllerType == 17) {
					m_curController = new ControllerRubeGoldberg();
				} else if (nextControllerType == 18) {
					m_curController = new ControllerNewFeatures();
				} else if (nextControllerType == 19) {
					m_curController = new ControllerChallengeEditor();
				} else if (nextControllerType == 1) {
					m_curController = new ControllerChallenge();
				} else if (nextControllerType == 2) {
					m_curController = new ControllerMonkeyBars();
				} else if (nextControllerType == 3) {
					m_curController = new ControllerClimb();
				} else if (nextControllerType == 4) {
					m_curController = new ControllerRace();
				} else if (nextControllerType == 5) {
					m_curController = new ControllerSpaceship();
				} else {
					m_curController = new ControllerSandbox();
				}
				theRoot.addChild(m_curController);
				
				RefreshMouse(stage);
				
				changeControllers = false;
			}
			
			// update current test
			m_curController.Update();
			
			// Update input (last)
			Input.update();
			
			//trace(getTimer() + "\n");
			
			// update counter and limit framerate
			if (DEBUG_VERSION) m_fpsCounter.update();
			//FRateLimiter.limitFrame(30);
		}
		
		public static function ShowMouse():void {
			mouseHourglass.visible = false;
			mouseCursor.visible = true;
		}
		
		public static function ShowHourglass():void {
			mouseCursor.visible = false;
			mouseHourglass.visible = true;
		}
		
		public static function RefreshMouse(stage:Stage, target:Sprite = null):void {
			stage.removeChild(mouseCursor);
			stage.addChild(mouseCursor);
			stage.removeChild(mouseHourglass);
			stage.addChild(mouseHourglass);
			
			if (target) target.y -= 5;
			
			if (DEBUG_VERSION) {
				//theRoot.removeChild(m_fpsCounter);
				//theRoot.addChild(m_fpsCounter);
			}
		}
	}
}