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
	import flash.text.*;
	import flash.utils.getTimer;
	
	import mx.core.BitmapAsset;

	public class ControllerMainMenu extends Controller
	{
		private static var LOGO_STRETCH_WIDTHS:Array = [101.2, 101, 100.7, 100.5, 100.2, 100, 99.7, 99.4, 99.1, 98.9, 98.6, 98.4, 98.2, 98, 97.8, 97.7, 97.5, 97.5, 97.4, 97.4, 97.4, 97.5, 97.6, 97.8, 98.1, 98.3, 98.6, 99, 99.3, 99.6, 100, 100.3, 100.7, 101, 101.3, 101.6, 101.8, 102, 102.1, 102.2, 102.3, 102.2, 102.2, 102.1, 102, 101.8, 101.6, 101.4];
		private static var LOGO_STRETCH_HEIGHTS:Array = [97.7, 97.6, 97.7, 97.7, 97.7, 97.8, 97.9, 98, 98.2, 98.4, 98.7, 99, 99.3, 99.6, 100, 100.3, 100.6, 100.9, 101.2, 101.5, 101.7, 101.8, 101.9, 102, 102, 101.9, 101.8, 101.7, 101.5, 101.3, 101.1, 100.8, 100.6, 100.3, 100.1, 99.8, 99.5, 99.3, 99, 98.8, 98.5, 98.4, 98.2, 98, 97.9, 97.8, 97.8, 97.7];
		
		private static var firstLoad:Boolean = true;
		
		private var sSky:Sky;
		private var bGround:Bitmap;
		private var sCar:Sprite;
		private var sCanvas:Sprite;
		private var sLogo:BitmapAsset;
		private var playButton:GuiButton;
		private var playButton2:GuiButton;
		private var gamesButton:GuiButton = null;
		private var subscribeButton:GuiButton = null;
		private var fader:Sprite;
		public var fader2:Sprite;
		private var logoFrame:int = 0;
		private var versionText:TextField;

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
		public var backToSaveWindow:Boolean = false;

		private var m_progressDialog:DialogWindow = null;
		private var m_linkDialog:LinkWindow = null;
		public var m_loadWindow:SaveLoadWindow = null;
		public var m_loginWindow:LoginWindow = null;
		public var m_newUserWindow:NewUserWindow = null;
		private var m_goldLoginWindow:GoldLoginWindow = null;
		private var m_exportDialog:ExportWindow = null;
		private var m_importDialog:ImportWindow = null;

		private var draw:Draw = new Draw();
		private var world:b2World;
		private var cannon:PrismaticJoint;
		private var allParts:Array = new Array();
		private var robot1Parts:Array = new Array();
		private var robot2Parts:Array = new Array();
		private var robot3Parts:Array = new Array();
		private var robot4Parts:Array = new Array();

		public function ControllerMainMenu(straightToLevelSelect:Boolean = false)
		{
			sSky = new Sky(this);

			// rocky terrain
			var sGround:Sprite = new Sprite();
			sGround.graphics.lineStyle(12, 0x889598, 1);
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 935, Math.PI / 2, 0, 1163);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(2860, 1793);
			sGround.graphics.lineTo(2984, 1708);
			sGround.graphics.lineTo(3117, 1684);
			sGround.graphics.lineTo(3188, 1616);
			sGround.graphics.lineTo(3210, 1614);
			sGround.graphics.lineTo(3210, 1905);
			sGround.graphics.lineTo(2860, 1793);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(-10, 1513);
			sGround.graphics.lineTo(49, 1476);
			sGround.graphics.lineTo(88, 1400);
			sGround.graphics.lineTo(57, 1328);
			sGround.graphics.lineTo(93, 1235);
			sGround.graphics.lineTo(190, 1163);
			sGround.graphics.lineTo(284, 1184);
			sGround.graphics.lineTo(326, 1239);
			sGround.graphics.lineTo(407, 1274);
			sGround.graphics.lineTo(483, 1409);
			sGround.graphics.lineTo(539, 1414);
			sGround.graphics.lineTo(603, 1466);
			sGround.graphics.lineTo(901, 1500);
			sGround.graphics.lineTo(983, 1629);
			sGround.graphics.lineTo(1181, 1654);
			sGround.graphics.lineTo(1259, 1720);
			sGround.graphics.lineTo(1365, 1756);
			sGround.graphics.lineTo(1389, 1792);
			sGround.graphics.lineTo(1640, 1823);
			sGround.graphics.lineTo(1715, 1894);
			sGround.graphics.lineTo(1139, 2098);
			sGround.graphics.lineTo(-10, 1898);
			sGround.graphics.lineTo(-10, 1513);
			sGround.graphics.endFill();
			
			// cave rocks
			sGround.graphics.lineStyle(0, 0, 0);
			DrawCaveRock(sGround, 0, 1733, 37, 1723, 0, 1668);
			DrawCaveRock(sGround, 115, 1630, 196, 1635, 206, 1525);
			DrawCaveRock(sGround, 242, 1379, 328, 1371, 357, 1308);
			DrawCaveRock(sGround, 398, 1293, 386, 1370, 461, 1411);
			DrawCaveRock(sGround, 526, 1706, 526, 1838, 681, 1744);
			DrawCaveRock(sGround, 697, 1790, 764, 1872, 744, 1944);
			DrawCaveRock(sGround, 844, 1672, 885, 1531, 959, 1648);
			DrawCaveRock(sGround, 1036, 1785, 1002, 1840, 1060, 1868);
			DrawCaveRock(sGround, 1121, 1992, 1030, 2040, 1263, 2034);
			DrawCaveRock(sGround, 1205, 1832, 1354, 1770, 1400, 1843);
			DrawCaveRock(sGround, 3008, 1768, 3022, 1833, 2932, 1813);
			DrawCaveRock(sGround, 3124, 1724, 3200, 1751, 3200, 1641);
			
			// grass
			sGround.graphics.lineStyle(12, 0x2DA12E);
			m = new Matrix();
			m.createGradientBox(1, 711, Math.PI / 2, 0, 1689);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(-10, 2100);
			sGround.graphics.lineTo(-10, 1807);
			sGround.graphics.lineTo(44, 1798);
			sGround.graphics.lineTo(100, 1788);
			sGround.graphics.lineTo(151, 1785);
			sGround.graphics.lineTo(195, 1785);
			sGround.graphics.lineTo(235, 1787);
			sGround.graphics.lineTo(273, 1793);
			sGround.graphics.lineTo(303, 1801);
			sGround.graphics.lineTo(329, 1813);
			sGround.graphics.lineTo(344, 1822);
			sGround.graphics.lineTo(362, 1840);
			sGround.graphics.lineTo(390, 1878);
			sGround.graphics.lineTo(406, 1893);
			sGround.graphics.lineTo(426, 1904);
			sGround.graphics.lineTo(456, 1913);
			sGround.graphics.lineTo(490, 1917);
			sGround.graphics.lineTo(570, 1919);
			sGround.graphics.lineTo(610, 1919);
			sGround.graphics.lineTo(636, 1921);
			sGround.graphics.lineTo(679, 1928);
			sGround.graphics.lineTo(708, 1935);
			sGround.graphics.lineTo(749, 1949);
			sGround.graphics.lineTo(846, 1990);
			sGround.graphics.lineTo(902, 2009);
			sGround.graphics.lineTo(947, 2023);
			sGround.graphics.lineTo(1002, 2035);
			sGround.graphics.lineTo(1044, 2041);
			sGround.graphics.lineTo(1095, 2043);
			sGround.graphics.lineTo(1148, 2042);
			sGround.graphics.lineTo(1197, 2036);
			sGround.graphics.lineTo(1255, 2025);
			sGround.graphics.lineTo(1300, 2015);
			sGround.graphics.lineTo(1338, 2005);
			sGround.graphics.lineTo(1429, 1974);
			sGround.graphics.lineTo(1487, 1950);
			sGround.graphics.lineTo(1539, 1932);
			sGround.graphics.lineTo(1588, 1916);
			sGround.graphics.lineTo(1611, 1910);
			sGround.graphics.lineTo(1632, 1906);
			sGround.graphics.lineTo(1674, 1903);
			sGround.graphics.lineTo(1739, 1901);
			sGround.graphics.lineTo(1794, 1896);
			sGround.graphics.lineTo(1832, 1890);
			sGround.graphics.lineTo(1883, 1879);
			sGround.graphics.lineTo(1934, 1863);
			sGround.graphics.lineTo(1986, 1843);
			sGround.graphics.lineTo(2040, 1821);
			sGround.graphics.lineTo(2117, 1785);
			sGround.graphics.lineTo(2177, 1756);
			sGround.graphics.lineTo(2211, 1741);
			sGround.graphics.lineTo(2245, 1728);
			sGround.graphics.lineTo(2287, 1716);
			sGround.graphics.lineTo(2342, 1703);
			sGround.graphics.lineTo(2403, 1693);
			sGround.graphics.lineTo(2451, 1690);
			sGround.graphics.lineTo(2491, 1689);
			sGround.graphics.lineTo(2531, 1691);
			sGround.graphics.lineTo(2562, 1696);
			sGround.graphics.lineTo(2601, 1705);
			sGround.graphics.lineTo(2666, 1724);
			sGround.graphics.lineTo(2753, 1752);
			sGround.graphics.lineTo(2859, 1788);
			sGround.graphics.lineTo(2937, 1812);
			sGround.graphics.lineTo(2954, 1817);
			sGround.graphics.lineTo(3035, 1836);
			sGround.graphics.lineTo(3102, 1850);
			sGround.graphics.lineTo(3152, 1860);
			sGround.graphics.lineTo(3187, 1866);
			sGround.graphics.lineTo(3210, 1867);
			sGround.graphics.lineTo(3210, 2100);
			sGround.graphics.lineTo(-10, 2100);
			sGround.graphics.endFill();
			sGround.graphics.lineStyle(0, 0, 0);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(-10, 2052, 3210, 348);
			sGround.graphics.endFill();

			// rocks in the grass
			DrawRock(sGround, 0, -60, 2158, 81);
			DrawRock(sGround, 0, 100, 1931, 50);
			DrawRock(sGround, 0, 630, 2066, 80);
			DrawRock(sGround, 0, 1436, 2108, 31);
			DrawRock(sGround, 0, 1872, 2234, 89);
			DrawRock(sGround, 0, 2028, 1916, 50);
			DrawRock(sGround, 0, 2608, 2266, 40);
			DrawRock(sGround, 0, 2836, 2076, 68);
			DrawRock(sGround, 0, 3096, 2150, 166);
			DrawRock(sGround, 1, 311, 2224, 31);
			DrawRock(sGround, 1, 1080, 2305, 166);
			DrawRock(sGround, 1, 2400, 1968, 50);

			sGround.width = 875;
			sGround.scaleY = sGround.scaleX;
			sGround.x = 0;
			sGround.y = 0;
			sGround.cacheAsBitmap = true;
			addChild(sGround);
			
			// race car sprite
			sCar = new Sprite();
			sCar.graphics.lineStyle(10, 0x997916);
			sCar.graphics.beginFill(0xFFCA24);
			sCar.graphics.moveTo(-638, -93);
			sCar.graphics.lineTo(-684, -186);
			sCar.graphics.lineTo(-688, -197);
			sCar.graphics.lineTo(-683, -212);
			sCar.graphics.lineTo(-674, -218);
			sCar.graphics.lineTo(-654, -219);
			sCar.graphics.lineTo(-635, -213);
			sCar.graphics.lineTo(-526, -161);
			sCar.graphics.lineTo(-493, -153);
			sCar.graphics.lineTo(-463, -156);
			sCar.graphics.lineTo(-429, -153);
			sCar.graphics.lineTo(-179, -224);
			sCar.graphics.lineTo(-129, -233);
			sCar.graphics.lineTo(-15, -243);
			sCar.graphics.lineTo(53, -244);
			sCar.graphics.lineTo(78, -239);
			sCar.graphics.lineTo(97, -231);
			sCar.graphics.lineTo(217, -115);
			sCar.graphics.lineTo(381, -130);
			sCar.graphics.lineTo(412, -130);
			sCar.graphics.lineTo(456, -119);
			sCar.graphics.lineTo(523, -93);
			sCar.graphics.lineTo(572, -72);
			sCar.graphics.lineTo(597, -50);
			sCar.graphics.lineTo(602, -33);
			sCar.graphics.lineTo(613, 34);
			sCar.graphics.lineTo(617, 50);
			sCar.graphics.lineTo(611, 85);
			sCar.graphics.lineTo(603, 103);
			sCar.graphics.lineTo(579, 123);
			sCar.graphics.lineTo(535, 134);
			sCar.graphics.lineTo(232, 164);
			sCar.graphics.lineTo(56, 172);
			sCar.graphics.lineTo(-50, 167);
			sCar.graphics.lineTo(-144, 158);
			sCar.graphics.lineTo(-244, 142);
			sCar.graphics.lineTo(-278, 130);
			sCar.graphics.lineTo(-537, 95);
			sCar.graphics.lineTo(-583, 75);
			sCar.graphics.lineTo(-633, 44);
			sCar.graphics.lineTo(-644, 32);
			sCar.graphics.lineTo(-662, -36);
			sCar.graphics.lineTo(-662, -49);
			sCar.graphics.lineTo(-656, -67);
			sCar.graphics.lineTo(-654, -80);
			sCar.graphics.lineTo(-638, -93);
			sCar.graphics.endFill();
			sCar.graphics.lineStyle(0, 0, 0);
			sCar.graphics.beginFill(0xFF8B24);
			sCar.graphics.moveTo(-227, 124);
			sCar.graphics.lineTo(-136, 137);
			sCar.graphics.lineTo(-35, 146);
			sCar.graphics.lineTo(26, 148);
			sCar.graphics.lineTo(91, 149);
			sCar.graphics.lineTo(172, 145);
			sCar.graphics.lineTo(283, 135);
			sCar.graphics.lineTo(276, 97);
			sCar.graphics.lineTo(116, 106);
			sCar.graphics.lineTo(34, 110);
			sCar.graphics.lineTo(-88, 103);
			sCar.graphics.lineTo(-188, 89);
			sCar.graphics.lineTo(-247, 77);
			sCar.graphics.lineTo(-268, 111);
			sCar.graphics.lineTo(-227, 124);
			sCar.graphics.moveTo(-264, 45);
			sCar.graphics.lineTo(-199, 62);
			sCar.graphics.lineTo(-87, 76);
			sCar.graphics.lineTo(-9, 81);
			sCar.graphics.lineTo(76, 83);
			sCar.graphics.lineTo(159, 79);
			sCar.graphics.lineTo(268, 73);
			sCar.graphics.lineTo(265, 52);
			sCar.graphics.lineTo(34, 64);
			sCar.graphics.lineTo(-51, 58);
			sCar.graphics.lineTo(-153, 50);
			sCar.graphics.lineTo(-176, 47);
			sCar.graphics.lineTo(-245, 35);
			sCar.graphics.lineTo(-264, 45);
			sCar.graphics.endFill();
			sCar.graphics.lineStyle(10, 0x000000, 1);
			sCar.graphics.beginFill(0x545353);
			sCar.graphics.moveTo(-255, -140);
			sCar.graphics.lineTo(-158, -182);
			sCar.graphics.lineTo(-148, -114);
			sCar.graphics.lineTo(-255, -140);
			sCar.graphics.moveTo(-100, -194);
			sCar.graphics.lineTo(17, -207);
			sCar.graphics.lineTo(46, -206);
			sCar.graphics.lineTo(63, -202);
			sCar.graphics.lineTo(150, -108);
			sCar.graphics.lineTo(102, -113);
			sCar.graphics.lineTo(23, -107);
			sCar.graphics.lineTo(-83, -105);
			sCar.graphics.lineTo(-100, -194);
			sCar.graphics.endFill();
			sCar.graphics.lineStyle(10, 0x6B570F);
			sCar.graphics.beginFill(0xD1A61E);
			sCar.graphics.drawCircle(-114, 39, 89);
			sCar.graphics.endFill();
			sCar.graphics.lineStyle(0, 0, 0);
			sCar.graphics.beginFill(0x67A066);
			sCar.graphics.moveTo(-115, -23);
			sCar.graphics.lineTo(-151, 43);
			sCar.graphics.lineTo(-89, 20);
			sCar.graphics.lineTo(-115, -23);
			sCar.graphics.endFill();
			sCar.graphics.beginFill(0x67A066);
			sCar.graphics.moveTo(-180, 21);
			sCar.graphics.lineTo(-125, 11);
			sCar.graphics.lineTo(-126, 71);
			sCar.graphics.lineTo(-180, 21);
			sCar.graphics.endFill();
			sCar.graphics.beginFill(0x67A066);
			sCar.graphics.moveTo(-155, 92);
			sCar.graphics.lineTo(-148, 41);
			sCar.graphics.lineTo(-84, 62);
			sCar.graphics.lineTo(-155, 92);
			sCar.graphics.endFill();
			sCar.graphics.beginFill(0x67A066);
			sCar.graphics.moveTo(-118, 73);
			sCar.graphics.lineTo(-73, 93);
			sCar.graphics.lineTo(-85, 22);
			sCar.graphics.lineTo(-118, 73);
			sCar.graphics.endFill();
			sCar.graphics.beginFill(0x67A066);
			sCar.graphics.moveTo(-47, 21);
			sCar.graphics.lineTo(-83, 55);
			sCar.graphics.lineTo(-124, 6);
			sCar.graphics.lineTo(-47, 21);
			sCar.graphics.endFill();
			sCar.graphics.beginFill(0x67A066);
			sCar.graphics.moveTo(-113, -12);
			sCar.graphics.lineTo(-143, 59);
			sCar.graphics.lineTo(-83, 66);
			sCar.graphics.lineTo(-113, -12);
			sCar.graphics.endFill();
			sCar.width = 206;
			sCar.scaleY = sCar.scaleX;
			addChild(sCar);
			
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
			
			/*windowL = new Resource.cLevelSelectLoadBoxL();
			windowL.x = 226;
			windowL.y = 300;
			addChild(windowL);
			windowR = new Resource.cLevelSelectLoadBoxR();
			windowR.x = 550;
			windowR.y = 300;
			addChild(windowR);
			windowC = new Sprite();
			m = new Matrix();
			m.translate(0, 300);
			windowC.graphics.beginBitmapFill(new Resource.cLevelSelectLoadBoxM().bitmapData, m);
			windowC.graphics.drawRect(250, 300, 300, 120);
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
			forumPostButton = new GuiButton("More Info", 315, 360, 160, 50, forumPostButtonPressed, GuiButton.ORANGE, format);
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
				sLogo.width = sLogo.measuredWidth * 0.52;
				sLogo.height = sLogo.measuredHeight * 0.52;
				sLogo.x = 18;
				sLogo.y = 2;
			}
			addChild(sLogo);
			
			if (!straightToLevelSelect) {
				format = new TextFormat();
				format.size = 16;
				playButton = new GuiButton("Play IncrediBots 1!", 300, 184, 200, 70, playButtonPressed, GuiButton.PLAY, format);
				addChild(playButton);
			}
			
			if (Main.premiumMode && firstLoad) {
				m_goldLoginWindow = new GoldLoginWindow(this);
				addChild(m_goldLoginWindow);
				playButton.visible = false;
				playButton2.visible = false;
			}
			firstLoad = false;
			
			levelSelectGui = new Sprite();
			levelSelectGui.visible = straightToLevelSelect;
			var img:BitmapAsset = new Resource.cLevelSelectChallengeBox();
			img.x = 23;
			img.y = 262;
			levelSelectGui.addChild(img);
			img = new Resource.cLevelSelectLevelBoxL();
			img.x = 406;
			img.y = 38;
			levelSelectGui.addChild(img);
			img = new Resource.cLevelSelectLevelBoxR();
			img.x = 724;
			img.y = 38;
			levelSelectGui.addChild(img);
			m = new Matrix();
			m.translate(0, 38);
			levelSelectGui.graphics.beginBitmapFill(new Resource.cLevelSelectLevelBoxM().bitmapData, m);
			levelSelectGui.graphics.drawRect(430, 38, 294, 185);
			img = new Resource.cLevelSelectLoadBoxL();
			img.x = 18;
			img.y = 93;
			levelSelectGui.addChild(img);
			img = new Resource.cLevelSelectLoadBoxR();
			img.x = 337;
			img.y = 93;
			levelSelectGui.addChild(img);
			m = new Matrix();
			m.translate(0, 93);
			levelSelectGui.graphics.beginBitmapFill(new Resource.cLevelSelectLoadBoxM().bitmapData, m);
			levelSelectGui.graphics.drawRect(42, 93, 295, 120);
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
			img = new Resource.cLevelSelectChallengeHeadingBox();
			img.x = 300;
			img.y = 232;
			levelSelectGui.addChild(img);
			img = new Resource.cLevelSelectLevelHeadingBox();
			img.x = 506;
			img.y = 8;
			levelSelectGui.addChild(img);
			format = new TextFormat();
			format.size = 22;
			format.align = TextFormatAlign.CENTER;
			format.font = Main.GLOBAL_FONT;
			format.color = 0x242930;
			var text:TextField = new TextField();
			text.text = "Levels";
			text.x = 507;
			text.y = 17;
			text.width = 130;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Challenges";
			text.x = 298;
			text.y = 244;
			text.width = 160;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			
			format = new TextFormat();
			format.size = 18;
			format.align = TextFormatAlign.CENTER;
			format.color = 0x242930;
			text = new TextField();
			text.text = "Dump";
			text.x = 30;
			text.y = 288;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Climb";
			text.x = 170;
			text.y = 288;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Fish";
			text.x = 310;
			text.y = 288;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Long Jump";
			text.x = 450;
			text.y = 288;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Monkey Bars";
			text.x = 590;
			text.y = 288;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Hurdles";
			text.x = 30;
			text.y = 435;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Archery";
			text.x = 170;
			text.y = 435;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Off Road";
			text.x = 310;
			text.y = 435;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			text = new TextField();
			text.text = "Obstacle Course";
			text.x = 450;
			text.y = 435;
			text.width = 140;
			text.height = 30;
			text.selectable = false;
			text.setTextFormat(format);
			levelSelectGui.addChild(text);
			
			format = new TextFormat();
			format.size = 12;
			var button:GuiButton = new GuiButton("1. Drive a Tank!       ", 411, 49, 165, 50, tankButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(0));
			levelSelectGui.addChild(button);
			button = new GuiButton("2. Shape Up      ", 411, 84, 165, 50, shapeButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(1));
			levelSelectGui.addChild(button);
			button = new GuiButton("3. Car Creation      ", 411, 119, 165, 50, carButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(2));
			levelSelectGui.addChild(button);
			button = new GuiButton("4. JumpBot      ", 411, 154, 165, 50, jumpBotButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(3));
			levelSelectGui.addChild(button);
			button = new GuiButton("5. DumpBot      ", 567, 49, 165, 50, dumpBotButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(4));
			levelSelectGui.addChild(button);
			button = new GuiButton("6. Catapult      ", 567, 84, 165, 50, catapultButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(5));
			levelSelectGui.addChild(button);
			button = new GuiButton("7. Home Movies       ", 567, 119, 165, 50, homeMovieButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(6));
			levelSelectGui.addChild(button);
			button = new GuiButton("8. Rube Goldberg       ", 567, 154, 165, 50, rubeGoldbergButton, GuiButton.ORANGE, format, true, LSOManager.IsLevelDone(7));
			levelSelectGui.addChild(button);
			
			format = new TextFormat();
			format.size = 15;
			button = new GuiButton("Regular     ", 36, 301, 127, 50, dumpEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(12));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 36, 336, 127, 50, dumpMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(13));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 36, 371, 127, 50, dumpHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(14));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 176, 301, 127, 50, climbEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(15));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 176, 336, 127, 50, climbMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(16));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 176, 371, 127, 50, climbHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(17));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 316, 301, 127, 50, fishEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(18));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 316, 336, 127, 50, fishMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(19));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 316, 371, 127, 50, fishHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(20));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 456, 301, 127, 50, longJumpEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(3));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 456, 336, 127, 50, longJumpMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(4));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 456, 371, 127, 50, longJumpHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(5));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 596, 301, 127, 50, monkeyBarsEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(9));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 596, 336, 127, 50, monkeyBarsMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(10));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 596, 371, 127, 50, monkeyBarsHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(11));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 36, 448, 127, 50, hurdlesEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(6));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 36, 483, 127, 50, hurdlesMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(7));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 36, 518, 127, 50, hurdlesHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(8));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 176, 448, 127, 50, archeryEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(21));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 176, 483, 127, 50, archeryMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(22));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 176, 518, 127, 50, archeryHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(23));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 316, 448, 127, 50, offroadEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(0));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 316, 483, 127, 50, offroadMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(1));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 316, 518, 127, 50, offroadHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(2));
			levelSelectGui.addChild(button);
			button = new GuiButton("Regular     ", 456, 448, 127, 50, obstacleCourseEasyButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(24));
			levelSelectGui.addChild(button);
			button = new GuiButton("Hard     ", 456, 483, 127, 50, obstacleCourseMediumButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(25));
			levelSelectGui.addChild(button);
			button = new GuiButton("Advanced     ", 456, 518, 127, 50, obstacleCourseHardButton, GuiButton.PURPLE, format, true, LSOManager.IsChallengeDone(26));
			levelSelectGui.addChild(button);
			
			format = new TextFormat();
			format.size = 17;
			button = new GuiButton("Load Replay", 20, 95, 171, 59, loadReplayButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Load Bot", 20, 137, 171, 59, loadRobotButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Sandbox Mode", 175, 95, 171, 59, sandboxButton, GuiButton.PINK, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("High Scores", 175, 137, 171, 59, highScoresButton, GuiButton.RED, format);
			levelSelectGui.addChild(button);
			
			button = new GuiButton("Import Replay", 450, 210, 171, 59, importReplayButton, GuiButton.ORANGE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Import Bot", 600, 210, 171, 59, importRobotButton, GuiButton.ORANGE, format);
			levelSelectGui.addChild(button);
			
			button = new GuiButton("Instructions", 620, 454, 153, 50, instructionsButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("About", 620, 489, 153, 50, creditsButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			button = new GuiButton("Suggestions?", 620, 524, 153, 50, suggestionsButton, GuiButton.BLUE, format);
			levelSelectGui.addChild(button);
			
			if (!LSOManager.IsLevelDone(0)) {
				startHereArrow = new Resource.cLevelSelectStartHereArrow();
				startHereArrow.smoothing = true;
				startHereArrow.x = 343;
				startHereArrow.y = 52;
				levelSelectGui.addChild(startHereArrow);
				arrowX = 343;
				startHereText = new Resource.cLevelSelectStartHereText();
				startHereText.smoothing = true;
				startHereText.x = 304;
				startHereText.y = 82;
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
			
			draw.m_drawScale = 30;
			var aabb:b2AABB = new b2AABB();
			aabb.lowerBound.Set(-100.0, -100.0);
			aabb.upperBound.Set(100.0, 100.0);
			world = new b2World(aabb, new b2Vec2(0.0, 15.0), true);
			var filter:ContactFilter = new ContactFilter();
			world.SetContactFilter(filter);
			
			var p:Part;
			var vertices:Array = new Array();
			vertices.push(Util.Vector(-8, 15.0834724540902));
			vertices.push(Util.Vector(0, 15.0834724540902));
			vertices.push(Util.Vector(0.367278797996661, 15.008347245409));
			vertices.push(Util.Vector(0.834724540901502, 14.9248747913189));
			vertices.push(Util.Vector(1.26043405676127, 14.8998330550918));
			vertices.push(Util.Vector(1.62771285475793, 14.8998330550918));
			vertices.push(Util.Vector(1.96160267111853, 14.9165275459099));
			vertices.push(Util.Vector(2.2787979966611, 14.9666110183639));
			vertices.push(Util.Vector(2.52921535893155, 15.0333889816361));
			vertices.push(Util.Vector(2.74624373956594, 15.1335559265442));
			vertices.push(Util.Vector(2.87145242070117, 15.2086811352254));
			vertices.push(Util.Vector(3.02170283806344, 15.3589315525876));
			vertices.push(Util.Vector(3.25542570951586, 15.6761268781302));
			vertices.push(Util.Vector(3.3889816360601, 15.8013355592654));
			vertices.push(Util.Vector(3.5559265442404, 15.8931552587646));
			vertices.push(Util.Vector(3.80634390651085, 15.9682804674457));
			vertices.push(Util.Vector(4.09015025041736, 16.0016694490818));
			vertices.push(Util.Vector(4.75792988313857, 16.0183639398998));
			vertices.push(Util.Vector(5.09181969949917, 16.0183639398998));
			vertices.push(Util.Vector(5.30884808013356, 16.0350584307179));
			vertices.push(Util.Vector(5.6677796327212, 16.093489148581));
			vertices.push(Util.Vector(5.90984974958264, 16.1519198664441));
			vertices.push(Util.Vector(6.25208681135225, 16.2687813021703));
			vertices.push(Util.Vector(7.06176961602671, 16.6110183639399));
			vertices.push(Util.Vector(7.52921535893155, 16.7696160267112));
			vertices.push(Util.Vector(7.90484140233723, 16.8864774624374));
			vertices.push(Util.Vector(8.36393989983305, 16.9866444073456));
			vertices.push(Util.Vector(8.71452420701169, 17.0367278797997));
			vertices.push(Util.Vector(9.14023372287145, 17.0534223706177));
			vertices.push(Util.Vector(9.58263772954925, 17.0450751252087));
			vertices.push(Util.Vector(9.99165275459099, 16.9949916527546));
			vertices.push(Util.Vector(10.4757929883139, 16.9031719532554));
			vertices.push(Util.Vector(10.8514190317195, 16.8196994991653));
			vertices.push(Util.Vector(11.1686143572621, 16.7362270450751));
			vertices.push(Util.Vector(11.9282136894825, 16.4774624373957));
			vertices.push(Util.Vector(12.4123539232053, 16.2771285475793));
			vertices.push(Util.Vector(12.8464106844741, 16.126878130217));
			vertices.push(Util.Vector(13.2554257095159, 15.9933222036728));
			vertices.push(Util.Vector(13.4474123539232, 15.9432387312187));
			vertices.push(Util.Vector(13.6227045075125, 15.9098497495826));
			vertices.push(Util.Vector(13.9732888146912, 15.8848080133556));
			vertices.push(Util.Vector(14.5158597662771, 15.8681135225376));
			vertices.push(Util.Vector(14.974958263773, 15.8263772954925));
			vertices.push(Util.Vector(15.2921535893155, 15.7762938230384));
			vertices.push(Util.Vector(15.7178631051753, 15.6844741235392));
			vertices.push(Util.Vector(16.1435726210351, 15.550918196995));
			vertices.push(Util.Vector(16.5776293823038, 15.3839732888147));
			vertices.push(Util.Vector(17.0283806343907, 15.2003338898164));
			vertices.push(Util.Vector(17.6711185308848, 14.8998330550918));
			vertices.push(Util.Vector(18.1719532554257, 14.6577629382304));
			vertices.push(Util.Vector(18.4557595993322, 14.5325542570952));
			vertices.push(Util.Vector(18.7395659432387, 14.424040066778));
			vertices.push(Util.Vector(19.0901502504174, 14.3238731218698));
			vertices.push(Util.Vector(19.5492487479132, 14.2153589315526));
			vertices.push(Util.Vector(20.0584307178631, 14.1318864774624));
			vertices.push(Util.Vector(20.4590984974958, 14.1068447412354));
			vertices.push(Util.Vector(20.7929883138564, 14.0984974958264));
			vertices.push(Util.Vector(21.126878130217, 14.1151919866444));
			vertices.push(Util.Vector(21.3856427378965, 14.1569282136895));
			vertices.push(Util.Vector(21.7111853088481, 14.2320534223706));
			vertices.push(Util.Vector(22.2537562604341, 14.3906510851419));
			vertices.push(Util.Vector(22.9799666110184, 14.6243739565943));
			vertices.push(Util.Vector(23.864774624374, 14.9248747913189));
			vertices.push(Util.Vector(24.5158597662771, 15.1252086811352));
			vertices.push(Util.Vector(24.6577629382304, 15.1669449081803));
			vertices.push(Util.Vector(25.3338898163606, 15.3255425709516));
			vertices.push(Util.Vector(25.8931552587646, 15.4424040066778));
			vertices.push(Util.Vector(26.3105175292154, 15.5258764607679));
			vertices.push(Util.Vector(26.6026711185309, 15.575959933222));
			vertices.push(Util.Vector(26.7111853088481, 15.5843071786311));
			vertices.push(Util.Vector(31.6026711185309, 15.5843071786311));
			vertices.push(Util.Vector(13, 20));
			p = new TerrainPart(vertices);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			// race car
			p = new Circle(-6, 14, 0.7);
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 30;
			(p as ShapePart).blue = 30;
			robot1Parts.push(p);
			allParts.push(p);
			p = new Circle(-2, 14, 0.7);
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 30;
			(p as ShapePart).blue = 30;
			robot1Parts.push(p);
			allParts.push(p);
			p = new Circle(-6, 14, 0.3);
			(p as ShapePart).red = 180;
			(p as ShapePart).green = 180;
			(p as ShapePart).blue = 180;
			(p as ShapePart).density = 1;
			robot1Parts.push(p);
			allParts.push(p);
			p = new Circle(-2, 14, 0.3);
			(p as ShapePart).red = 180;
			(p as ShapePart).green = 180;
			(p as ShapePart).blue = 180;
			(p as ShapePart).density = 1;
			robot1Parts.push(p);
			allParts.push(p);
			p = new Rectangle(-6, 13.5, 4, 0.5);
			(p as ShapePart).density = 25;
			(p as ShapePart).opacity = 0;
			(p as ShapePart).outline = false;
			robot1Parts.push(p);
			allParts.push(p);
			p = new FixedJoint(robot1Parts[0], robot1Parts[2], -6, 14);
			robot1Parts.push(p);
			allParts.push(p);
			p = new FixedJoint(robot1Parts[1], robot1Parts[3], -2, 14);
			robot1Parts.push(p);
			allParts.push(p);
			p = new RevoluteJoint(robot1Parts[0], robot1Parts[4], -6, 14);
			(p as RevoluteJoint).autoCW = true;
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).motorSpeed = 22;
			robot1Parts.push(p);
			allParts.push(p);
			p = new RevoluteJoint(robot1Parts[1], robot1Parts[4], -2, 14);
			(p as RevoluteJoint).autoCW = true;
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).motorSpeed = 23;
			robot1Parts.push(p);
			allParts.push(p);
			
			// humanoid
			p = new Circle(-4, 10, 0.6);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 200;
			(p as ShapePart).blue = 180;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-4.75, 10.6, 1.5, 0.7);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 100;
			(p as ShapePart).blue = 60;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-4.75, 11.1, 1.5, 0.7);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 100;
			(p as ShapePart).blue = 60;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-4.75, 11.6, 1.5, 0.7);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 100;
			(p as ShapePart).blue = 60;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-7.5, 10.4, 1.5, 0.5);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 200;
			(p as ShapePart).blue = 180;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-2, 10.4, 1.5, 0.5);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 200;
			(p as ShapePart).blue = 180;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-6.2, 10.4, 1.5, 0.5);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 100;
			(p as ShapePart).blue = 60;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-3.3, 10.4, 1.5, 0.5);
			(p as ShapePart).red = 240;
			(p as ShapePart).green = 100;
			(p as ShapePart).blue = 60;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-4.75, 12.2, 0.5, 1.5);
			(p as ShapePart).red = 50;
			(p as ShapePart).green = 50;
			(p as ShapePart).blue = 150;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-3.75, 12.2, 0.5, 1.5);
			(p as ShapePart).red = 50;
			(p as ShapePart).green = 50;
			(p as ShapePart).blue = 150;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-4.75, 13.6, 0.5, 1.5);
			(p as ShapePart).red = 50;
			(p as ShapePart).green = 50;
			(p as ShapePart).blue = 150;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-3.75, 13.6, 0.5, 1.5);
			(p as ShapePart).red = 50;
			(p as ShapePart).green = 50;
			(p as ShapePart).blue = 150;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[0], robot2Parts[1], -4, 10.6);
			(p as RevoluteJoint).motorLowerLimit = -40;
			(p as RevoluteJoint).motorUpperLimit = 40;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[1], robot2Parts[2], -4, 11.2);
			(p as RevoluteJoint).motorLowerLimit = -15;
			(p as RevoluteJoint).motorUpperLimit = 15;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[2], robot2Parts[3], -4, 11.7);
			(p as RevoluteJoint).motorLowerLimit = -15;
			(p as RevoluteJoint).motorUpperLimit = 15;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[1], robot2Parts[6], -4.75, 10.4);
			(p as RevoluteJoint).motorLowerLimit = -85;
			(p as RevoluteJoint).motorUpperLimit = 130;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[1], robot2Parts[7], -3.25, 10.4);
			(p as RevoluteJoint).motorLowerLimit = -130;
			(p as RevoluteJoint).motorUpperLimit = 85;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[6], robot2Parts[4], -6.1, 10.4);
			(p as RevoluteJoint).motorLowerLimit = -130;
			(p as RevoluteJoint).motorUpperLimit = 10;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[7], robot2Parts[5], -1.9, 10.4);
			(p as RevoluteJoint).motorLowerLimit = -10;
			(p as RevoluteJoint).motorUpperLimit = 130;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[3], robot2Parts[8], -4.5, 12.25);
			(p as RevoluteJoint).motorLowerLimit = -25;
			(p as RevoluteJoint).motorUpperLimit = 45;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[3], robot2Parts[9], -3.5, 12.25);
			(p as RevoluteJoint).motorLowerLimit = -45;
			(p as RevoluteJoint).motorUpperLimit = 25;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[8], robot2Parts[10], -4.5, 13.65);
			(p as RevoluteJoint).motorLowerLimit = -25;
			(p as RevoluteJoint).motorUpperLimit = 115;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[9], robot2Parts[11], -3.5, 13.65);
			(p as RevoluteJoint).motorLowerLimit = -115;
			(p as RevoluteJoint).motorUpperLimit = 25;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Circle(-2, 14, 0.7);
			(p as ShapePart).collide = false;
			(p as ShapePart).opacity = 0;
			(p as ShapePart).outline = false;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Circle(-6, 14, 0.7);
			(p as ShapePart).collide = false;
			(p as ShapePart).opacity = 0;
			(p as ShapePart).outline = false;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-6, 13.7, 4, 0.6);
			(p as ShapePart).collide = false;
			(p as ShapePart).opacity = 0;
			(p as ShapePart).outline = false;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[robot2Parts.length - 1], robot2Parts[robot2Parts.length - 3], -2, 14);
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).motorSpeed = 10;
			(p as RevoluteJoint).motorStrength = 27;
			(p as RevoluteJoint).autoCW = true;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot2Parts[robot2Parts.length - 2], robot2Parts[robot2Parts.length - 3], -6, 14);
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).motorSpeed = 8.5;
			(p as RevoluteJoint).motorStrength = 26;
			(p as RevoluteJoint).autoCW = true;
			robot2Parts.push(p);
			//allParts.push(p);
			p = new FixedJoint(robot2Parts[robot2Parts.length - 3], robot2Parts[0], -6, 10);
			robot2Parts.push(p);
			//allParts.push(p);
			
			// tank w. cannon
			p = new Rectangle(-5.1, 12.7, 2.2, 0.6);
			(p as ShapePart).density = 20;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new Circle(-3.15, 11.7, 0.1);
			(p as ShapePart).red = 150;
			(p as ShapePart).green = 150;
			(p as ShapePart).blue = 150;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-5, 11.81, 3.2, 0.35);
			(p as ShapePart).red = 40;
			(p as ShapePart).green = 150;
			(p as ShapePart).blue = 70;
			(p as ShapePart).angle = -3 * Math.PI / 14;
			(p as ShapePart).collide = false;
			(p as ShapePart).density = 1;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[2], 1.8, 12.8);
			robot3Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-4.75, 11.7, 1.5, 1);
			(p as ShapePart).density = 1;
			(p as ShapePart).collide = false;
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			robot3Parts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], 1.8, 12.8);
			robot3Parts.push(p);
			p = new Triangle(-4.75, 11.7, -4.75, 12.7, -5, 12.7);
			(p as ShapePart).density = 1;
			(p as ShapePart).collide = false;
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			robot3Parts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], 1.8, 12.8);
			robot3Parts.push(p);
			p = new Triangle(-3.25, 11.7, -3.25, 12.7, -3, 12.7);
			(p as ShapePart).density = 1;
			(p as ShapePart).collide = false;
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			robot3Parts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], 1.8, 12.8);
			robot3Parts.push(p);
			p = new Triangle(-4.71, 11.7, -4.71, 12.7, -4.96, 12.7);
			(p as ShapePart).density = 1;
			(p as ShapePart).collide = false;
			(p as ShapePart).outline = false;
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			robot3Parts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], 1.8, 12.8);
			robot3Parts.push(p);
			p = new Triangle(-3.29, 11.7, -3.29, 12.7, -3.04, 12.7);
			(p as ShapePart).density = 1;
			(p as ShapePart).collide = false;
			(p as ShapePart).outline = false;
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			robot3Parts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], 1.8, 12.8);
			robot3Parts.push(p);
			p = new Circle(-5, 13, 0.6);
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new Circle(-4, 13, 0.6);
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			(p as ShapePart).collide = false;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new Circle(-3, 13, 0.6);
			(p as ShapePart).red = 30;
			(p as ShapePart).green = 130;
			(p as ShapePart).blue = 60;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot3Parts[0], robot3Parts[14], -5, 13);
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).autoCW = true;
			(p as RevoluteJoint).motorStrength = 30;
			(p as RevoluteJoint).motorSpeed = 16;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot3Parts[0], robot3Parts[15], -4, 13);
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).autoCW = true;
			(p as RevoluteJoint).motorStrength = 30;
			(p as RevoluteJoint).motorSpeed = 16;
			robot3Parts.push(p);
			//allParts.push(p);	
			p = new RevoluteJoint(robot3Parts[0], robot3Parts[16], -3, 13);
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).autoCW = true;
			(p as RevoluteJoint).motorStrength = 30;
			(p as RevoluteJoint).motorSpeed = 16;
			robot3Parts.push(p);
			//allParts.push(p);
			for (var i:int = 0; i < 7; i++) {
				p = new Rectangle(-5.4 + i * 0.4, 12.3, 0.4, 0.2);
				(p as ShapePart).red = 30;
				(p as ShapePart).green = 90;
				(p as ShapePart).blue = 50;
				robot3Parts.push(p);
				//allParts.push(p);
			}
			for (i = 0; i < 3; i++) {
				p = new Rectangle(-2.7, 12.4 + i * 0.4, 0.2, 0.4);
				(p as ShapePart).red = 30;
				(p as ShapePart).green = 90;
				(p as ShapePart).blue = 50;
				robot3Parts.push(p);
				//allParts.push(p);
			}
			for (i = 0; i < 7; i++) {
				p = new Rectangle(-3 - i * 0.4, 13.5, 0.4, 0.2);
				(p as ShapePart).red = 30;
				(p as ShapePart).green = 90;
				(p as ShapePart).blue = 50;
				robot3Parts.push(p);
				//allParts.push(p);
			}
			for (i = 0; i < 3; i++) {
				p = new Rectangle(-5.5, 13.2 - i * 0.4, 0.2, 0.4);
				(p as ShapePart).red = 30;
				(p as ShapePart).green = 90;
				(p as ShapePart).blue = 50;
				robot3Parts.push(p);
				//allParts.push(p);
			}
			for (i = 0; i < 7; i++) {
				p = new RevoluteJoint(robot3Parts[i + 20], robot3Parts[i + 21], -5 + i * 0.4, 12.4);
				robot3Parts.push(p);
				//allParts.push(p);
			}
			for (i = 0; i < 3; i++) {
				p = new RevoluteJoint(robot3Parts[i + 27], robot3Parts[i + 28], -2.6, 12.8 + i * 0.4);
				robot3Parts.push(p);
				//allParts.push(p);
			}
			for (i = 0; i < 7; i++) {
				p = new RevoluteJoint(robot3Parts[i + 30], robot3Parts[i + 31], -3 - i * 0.4, 13.6);
				robot3Parts.push(p);
				//allParts.push(p);
			}
			for (i = 0; i < 3; i++) {
				p = new RevoluteJoint(robot3Parts[i + 37], robot3Parts[(i == 2 ? 20 : i + 38)], -5.4, 13.2 - i * 0.4);
				robot3Parts.push(p);
				//allParts.push(p);
			}
			p = new Rectangle(-3.6, 11.8, 0.5, 0.2);
			(p as ShapePart).angle = 2 * Math.PI / 7;
			(p as ShapePart).opacity = 0;
			(p as ShapePart).outline = false;
			(p as ShapePart).density = 1;
			robot3Parts.push(p);
			//allParts.push(p);
			cannon = new PrismaticJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], -4.7, 12.9, -3.35, 11.9);
			cannon.enablePiston = true;
			cannon.collide = false;
			cannon.pistonStrength = 15;
			cannon.pistonSpeed = 30;
			cannon.opacity = 0;
			cannon.outline = false;
			robot3Parts.push(cannon);
			//allParts.push(cannon);
			p = new Rectangle(-3.6, 11.22, 1.5, 0.1);
			(p as ShapePart).angle = -3 * Math.PI / 14;
			(p as ShapePart).density = 1;
			(p as ShapePart).opacity = 0;
			(p as ShapePart).outline = false;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], 1.8, 12.8);
			robot3Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-3.3, 11.48, 1.5, 0.1);
			(p as ShapePart).angle = -3 * Math.PI / 14;
			(p as ShapePart).density = 1;
			(p as ShapePart).opacity = 0;
			(p as ShapePart).outline = false;
			robot3Parts.push(p);
			//allParts.push(p);
			p = new FixedJoint(robot3Parts[0], robot3Parts[robot3Parts.length - 1], 1.8, 12.8);
			robot3Parts.push(p);
			//allParts.push(p);
			
			// gimp machine
			p = new Circle(-3.5, 13, 0.8);
			(p as ShapePart).red = 14;
			(p as ShapePart).green = 210;
			(p as ShapePart).blue = 168;
			(p as ShapePart).opacity = 155;
			robot4Parts.push(p);
			//allParts.push(p);
			p = new Rectangle(-3, 12.5, 2.2, 0.4);
			(p as ShapePart).red = 234;
			(p as ShapePart).green = 185;
			(p as ShapePart).blue = 12;
			robot4Parts.push(p);
			//allParts.push(p);
			p = new RevoluteJoint(robot4Parts[0], robot4Parts[1], -3.2, 12.7);
			(p as RevoluteJoint).autoCW = true;
			(p as RevoluteJoint).enableMotor = true;
			(p as RevoluteJoint).motorSpeed = 11;
			robot4Parts.push(p);
			//allParts.push(p);
			
			for (i = 0; i < allParts.length; i++) {
				allParts[i].checkedCollisionGroup = false;
			}
			for (i = 0; i < allParts.length; i++) {
				if (allParts[i] is ShapePart) allParts[i].SetCollisionGroup(-(i + 1));
			}
			
			for (i = allParts.length; i >= 0; i--) {
				if (allParts[i] is ShapePart || allParts[i] is TerrainPart) allParts[i].Init(world);
			}
			for (i = 0; i < allParts.length; i++) {
				if (allParts[i] is JointPart) allParts[i].Init(world);
			}
			
			Update();
		}
		
		private function loadRobotButton(e:MouseEvent):void {
			Database.GetRobotData(ControllerGame.userName, ControllerGame.password, Database.curShared, Database.curSortType, Database.curSortPeriod, (Database.curShared ? Database.curRobotPage : 1), finishGettingLoadRobotData);
			ShowDialog("Getting robots...");
			Main.ShowHourglass();
			fader2.visible = true;
		}
		
		private function loadReplayButton(e:MouseEvent):void {
			if (Database.curSortPeriod == Database.SORT_PERIOD_PROP) Database.curSortPeriod = Database.SORT_PERIOD_ALLTIME;
			Database.GetReplayData(ControllerGame.userName, ControllerGame.password, Database.curShared, Database.curSortType, Database.curSortPeriod, (Database.curShared ? Database.curReplayPage : 1), finishGettingLoadReplayData);
			ShowDialog("Getting replays...");
			Main.ShowHourglass();
			fader2.visible = true;
		}

		private function importRobotButton(e:MouseEvent):void {
			ShowImportWindow(ImportWindow.TYPE_ROBOT);
		}

		private function importReplayButton(e:MouseEvent):void {
			ShowImportWindow(ImportWindow.TYPE_REPLAY);
		}

		private function highScoresButton(e:MouseEvent):void {
			Database.GetScoreData(ControllerGame.userName, ControllerGame.password, Database.highScoresChallenge, Database.highScoresClass, Database.highScoresDaily, Database.highScoresPersonal, Database.highScoresSortType, Database.curScorePage, finishGettingScoreData);
			ShowDialog("Getting high scores...");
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
		
		public override function finishGettingScoreData(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_GET_SCORE_DATA) return;
			if (Database.FinishGettingScoreData(e)) {
				m_progressDialog.visible = false;
				if (m_loadWindow) removeChild(m_loadWindow);
				m_loadWindow = new SaveLoadWindow(this, SaveLoadWindow.HIGH_SCORE_TYPE);
				addChild(m_loadWindow);
			}
		}
		
		public override function finishLoading(e:Event):void {
			if (!Database.waitingForResponse || Database.curTransactionType != Database.ACTION_LOAD_ROBOT) return;
			var loadedParts:Array = Database.FinishLoadingRobot(e);
			if (loadedParts) {
				var hasThrusters:Boolean = false;
				for (var i:int = 0; i < loadedParts.length; i++) {
					if (loadedParts[i] is Thrusters) hasThrusters = true;
				}
				Main.changeControllers = true;
				Main.nextControllerType = 0;
				ControllerGame.curWeightClass = 0;
				ControllerGame.loadedParts = loadedParts;
				ControllerGame.curRobotID = ControllerGame.potentialRobotID;
				ControllerGame.curRobotEditable = (ControllerGame.potentialRobotEditable/* && (!hasThrusters || Main.premiumMode)*/);
				ControllerGame.curRobotPublic = ControllerGame.potentialRobotPublic;
				ControllerGame.curRobotFeatured = ControllerGame.potentialRobotFeatured;
			}
		}
		
		public override function processLoadedRobot(newParts:Array):void {
			var hasThrusters:Boolean = false;
			for (var i:int = 0; i < newParts.length; i++) {
				if (newParts[i] is Thrusters) hasThrusters = true;
			}
			Main.changeControllers = true;
			Main.nextControllerType = 0;
			ControllerGame.curWeightClass = 0;
			ControllerGame.loadedParts = newParts;
			ControllerGame.curRobotID = ControllerGame.potentialRobotID;
			ControllerGame.curRobotEditable = (ControllerGame.potentialRobotEditable/* && (!hasThrusters || Main.premiumMode)*/);
			ControllerGame.curRobotPublic = ControllerGame.potentialRobotPublic;
			ControllerGame.curRobotFeatured = ControllerGame.potentialRobotFeatured;
		}
		
		public override function processLoadedReplay(replayAndRobot:Array):void {
			ControllerGame.replay = replayAndRobot[0];
			if (ControllerGame.replay.version != Database.VERSION_STRING_FOR_REPLAYS) {
				ShowConfirmDialog("This replay was saved using an older version of IncrediBots.  Redirect there now?", 6);
				Main.ShowMouse();
			} else {
				ControllerGame.replayParts = replayAndRobot[1];
				ControllerGame.playingReplay = true;
				Main.changeControllers = true;
				Main.nextControllerType = ControllerGame.replay.challenge;
				if (Main.nextControllerType == -1) Main.nextControllerType = 0;
				ControllerGame.curWeightClass = 0;
				ControllerGame.curRobotID = ControllerGame.potentialRobotID;
				ControllerGame.curReplayID = ControllerGame.potentialReplayID;
				ControllerGame.curReplayPublic = ControllerGame.potentialReplayPublic;
				ControllerGame.curReplayFeatured = ControllerGame.potentialReplayFeatured;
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
					ControllerGame.replayParts = replayAndRobot[1];
					ControllerGame.playingReplay = true;
					Main.changeControllers = true;
					Main.nextControllerType = ControllerGame.replay.challenge;
					if (Main.nextControllerType == -1) Main.nextControllerType = 0;
					ControllerGame.curWeightClass = 0;
					ControllerGame.curRobotID = ControllerGame.potentialRobotID;
					ControllerGame.curReplayID = ControllerGame.potentialReplayID;
					ControllerGame.curReplayPublic = ControllerGame.potentialReplayPublic;
					ControllerGame.curReplayFeatured = ControllerGame.potentialReplayFeatured;
				}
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
				playButton2.visible = true;
			}
			Main.ShowMouse();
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
			}
			Main.ShowMouse();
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
			}
		}
		
		public function ReloadLoadWindow():void {
			m_loadWindow.visible = true;
			if (m_loadWindow.dataType != SaveLoadWindow.HIGH_SCORE_TYPE && m_loadWindow.yourRobotsBox.selected) {
				if (m_loadWindow.dataType == SaveLoadWindow.LOAD_ROBOT_TYPE) {
					Database.GetRobotData(ControllerGame.userName, ControllerGame.password, false, Database.SORT_BY_EDIT_TIME, Database.SORT_PERIOD_ALLTIME, 1, finishGettingLoadRobotData);
					ShowDialog("Getting robots...");
				} else {
					Database.GetReplayData(ControllerGame.userName, ControllerGame.password, false, Database.SORT_BY_EDIT_TIME, Database.SORT_PERIOD_ALLTIME, 1, finishGettingLoadReplayData);
					ShowDialog("Getting replays...");
				}
				m_loadWindow.ShowFader();
				Main.ShowHourglass();
			} else if (m_loadWindow.dataType == SaveLoadWindow.HIGH_SCORE_TYPE) {
				Database.GetScoreData(ControllerGame.userName, ControllerGame.password, m_loadWindow.m_challengeBox.selectedIndex, m_loadWindow.m_classBox.selectedIndex - 1, m_loadWindow.m_scoreTypeBox.selectedIndex == 1, m_loadWindow.m_scoreTypeBox.selectedIndex == 2, Database.SORT_BY_SCORE, 1, finishGettingScoreData);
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
			if (!Database.waitingForResponse || (Database.curTransactionType != Database.ACTION_COMMENT_ROBOT && Database.curTransactionType != Database.ACTION_COMMENT_REPLAY)) return;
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
				ShowLinkDialog("     Use the link below to\n        link to this robot.", "http://incredibots.com/?robotID=" + robotID);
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
				ShowLinkDialog("     Use the link below to\n       link to this replay.", "http://incredibots.com/?replayID=" + replayID);
			} else {
				ShowDialog3("You need to save your replay publicly first!");
				m_progressDialog.ShowOKButton();
				m_progressDialog.StopTimer();
			}
		}
		
		public override function embedReplayButton(e:MouseEvent, replayID:String = "", replayPublic:Boolean = false):void {
			if (replayPublic) {
				ShowLinkDialog("Copy the HTML below into your\n  website to embed this replay.", null, true, replayID);
			} else {
				ShowDialog3("You need to save your replay publicly first!");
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
		
		public override function ShowLinkDialog(msg1:String, msg2:String, isEmbedReplay:Boolean = false, id:String = ""):void {
			if (m_linkDialog) removeChild(m_linkDialog);
			m_linkDialog = new LinkWindow(this, msg1, msg2, isEmbedReplay, id);
			addChild(m_linkDialog);
		}
		
		public override function HideDialog(e:Event):void {
			Database.nonfatalErrorOccurred = false;
			if (m_loadWindow) m_loadWindow.HideFader();
			if (m_newUserWindow && m_newUserWindow.visible) m_newUserWindow.HideFader();
			else if (m_loginWindow) m_loginWindow.HideFader();
			else if (m_goldLoginWindow) m_goldLoginWindow.HideFader();
			m_progressDialog.visible = false;
			if ((!m_loadWindow || !m_loadWindow.visible) && (!m_newUserWindow || !m_newUserWindow.visible) && (!m_loginWindow || !m_loginWindow.visible)) {
				fader2.visible = false;
			}
		}
		
		public override function HideLinkDialog(e:Event):void {
			m_linkDialog.visible = false;
			m_loadWindow.HideFader();
		}
		
		private function ShowImportWindow(type:int):void {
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
		
		public override function DialogOK(e:Event):void {
			m_progressDialog.visible = false;
			if (m_loadWindow && m_loadWindow.visible) m_loadWindow.HideFader();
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
		
		private function playButtonPressed(e:MouseEvent):void {
			if (!Main.premiumMode || ControllerGame.userName != "") {
				playButton.visible = false;
				if (gamesButton) gamesButton.visible = false;
				/*windowL.visible = false;
				windowR.visible = false;
				windowC.visible = false;
				forumPostText.visible = false;
				forumPostButton.visible = false;*/
				fader.visible = true;
				levelSelectGui.visible = true;
				logoShrinking = true;
				if (subscribeButton) subscribeButton.visible = false;
			}
		}

		private function play2ButtonPressed(e:MouseEvent):void {
			Main.BrowserRedirect("http://incredibots2.com");
		}

		private function voteButtonPressed(e:MouseEvent):void {
			Main.BrowserRedirect("http://www.igf.com/audience.php", true);
		}

		private function forumPostButtonPressed(e:MouseEvent):void {
			Main.BrowserRedirect("http://incredibots.com/forums/viewtopic.php?p=1269792", true);
		}

		private function tankButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 10;
			ControllerGame.curWeightClass = 0;
		}
		
		private function shapeButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 11;
			ControllerGame.curWeightClass = 0;
		}
		
		private function carButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 12;
			ControllerGame.curWeightClass = 0;
		}
		
		private function jumpBotButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 13;
			ControllerGame.curWeightClass = 0;
		}
		
		private function dumpBotButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 14;
			ControllerGame.curWeightClass = 0;
		}
		
		private function catapultButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 15;
			ControllerGame.curWeightClass = 0;
		}
		
		private function homeMovieButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 16;
			ControllerGame.curWeightClass = 0;
		}
		
		private function rubeGoldbergButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 17;
			ControllerGame.curWeightClass = 0;
		}
		
		private function dumpEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 5;
			ControllerGame.curWeightClass = 0;
		}
		
		private function dumpMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 5;
			ControllerGame.curWeightClass = 1;
		}
		
		private function dumpHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 5;
			ControllerGame.curWeightClass = 2;
		}
		
		private function climbEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 6;
			ControllerGame.curWeightClass = 0;
		}
		
		private function climbMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 6;
			ControllerGame.curWeightClass = 1;
		}
		
		private function climbHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 6;
			ControllerGame.curWeightClass = 2;
		}
		
		private function fishEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 7;
			ControllerGame.curWeightClass = 0;
		}
		
		private function fishMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 7;
			ControllerGame.curWeightClass = 1;
		}
		
		private function fishHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 7;
			ControllerGame.curWeightClass = 2;
		}
		
		private function longJumpEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 2;
			ControllerGame.curWeightClass = 0;
		}
		
		private function longJumpMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 2;
			ControllerGame.curWeightClass = 1;
		}
		
		private function longJumpHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 2;
			ControllerGame.curWeightClass = 2;
		}
		
		private function monkeyBarsEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 4;
			ControllerGame.curWeightClass = 0;
		}
		
		private function monkeyBarsMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 4;
			ControllerGame.curWeightClass = 1;
		}
		
		private function monkeyBarsHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 4;
			ControllerGame.curWeightClass = 2;
		}
		
		private function hurdlesEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 3;
			ControllerGame.curWeightClass = 0;
		}
		
		private function hurdlesMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 3;
			ControllerGame.curWeightClass = 1;
		}
		
		private function hurdlesHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 3;
			ControllerGame.curWeightClass = 2;
		}
		
		private function archeryEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 8;
			ControllerGame.curWeightClass = 0;
		}
		
		private function archeryMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 8;
			ControllerGame.curWeightClass = 1;
		}
		
		private function archeryHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 8;
			ControllerGame.curWeightClass = 2;
		}
		
		private function offroadEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 1;
			ControllerGame.curWeightClass = 0;
		}
		
		private function offroadMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 1;
			ControllerGame.curWeightClass = 1;
		}
		
		private function offroadHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 1;
			ControllerGame.curWeightClass = 2;
		}
		
		private function obstacleCourseEasyButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 9;
			ControllerGame.curWeightClass = 0;
		}
		
		private function obstacleCourseMediumButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 9;
			ControllerGame.curWeightClass = 1;
		}
		
		private function obstacleCourseHardButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 9;
			ControllerGame.curWeightClass = 2;
		}
		
		private function sandboxButton(e:MouseEvent):void {
			Main.changeControllers = true;
			Main.nextControllerType = 0;
			ControllerGame.curWeightClass = 0;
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
		
		public function DrawRock(sGround:Sprite, type:int, xPos:Number, yPos:Number, radius:Number):void {
			sGround.graphics.lineStyle(12, (type == 0 ? 0x62B24F : 0x5BA548));
			var m:Matrix = new Matrix();
			m.createGradientBox(radius * 2, radius * 2, Math.PI / 2, xPos, yPos);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, (type == 0 ? [0x80D96F, 0x70BE60] : [0x6DBF5D, 0x63AB51]), [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public function DrawCaveRock(sGround:Sprite, x1:Number, y1:Number, x2:Number, y2:Number, x3:Number, y3:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 747, Math.PI / 2, 0, 1293);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xA3B2B7, 0x919DA1], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(x1, y1);
			sGround.graphics.lineTo(x2, y2);
			sGround.graphics.lineTo(x3, y3);
			sGround.graphics.lineTo(x1, y1);
			sGround.graphics.endFill();
		}
		
		public override function Update():void {
			sSky.Update(false, false);
			
			if (robot1Parts[0].GetBody()) {
				sCar.visible = true;
				sCar.x = 10 + robot1Parts[4].GetBody().GetWorldCenter().x * 30;
				sCar.y = -10 + robot1Parts[4].GetBody().GetWorldCenter().y * 30;
				sCar.rotation = robot1Parts[4].GetBody().GetAngle() * 180 / Math.PI;
			} else {
				sCar.visible = false;
			}
			
			var physStart:uint = getTimer();
			
			for (var i:int = 0; i < allParts.length; i++) {
				allParts[i].Update();
			}
			world.Step(1.0 / 30.0, 10);
			sCanvas.graphics.clear();
			draw.DrawWorld(allParts, new Array(), world, false, false, false, true);
			
			//Main.m_fpsCounter.updatePhys(physStart);
			
			if (robot1Parts[0].GetBody() && robot1Parts[0].GetBody().GetWorldCenter().x > 28.5) {
				for (i = 0; i < robot1Parts.length; i++) {
					allParts = Util.RemoveFromArray(robot1Parts[i], allParts);
					robot1Parts[i].UnInit(world);
				}
				for (i = 0; i < robot2Parts.length; i++) {
					allParts.push(robot2Parts[i]);
					if (robot2Parts[i] is ShapePart) robot2Parts[i].Init(world);
				}
				for (i = 0; i < robot2Parts.length; i++) {
					if (robot2Parts[i] is JointPart) robot2Parts[i].Init(world);
				}
			}
			if (robot2Parts[0].GetBody() && robot2Parts[0].GetBody().GetWorldCenter().x > 30) {
				for (i = 0; i < robot2Parts.length; i++) {
					allParts = Util.RemoveFromArray(robot2Parts[i], allParts);
					robot2Parts[i].UnInit(world);
				}
				for (i = 0; i < robot3Parts.length; i++) {
					robot3Parts[i].checkedCollisionGroup = false;
				}
				for (i = 0; i < robot3Parts.length; i++) {
					if (robot3Parts[i] is ShapePart) robot3Parts[i].SetCollisionGroup(-(i + 1));
				}
				for (i = 0; i < robot3Parts.length; i++) {
					allParts.push(robot3Parts[i]);
					if (robot3Parts[i] is ShapePart) robot3Parts[i].Init(world);
				}
				for (i = 0; i < robot3Parts.length; i++) {
					if (robot3Parts[i] is JointPart) robot3Parts[i].Init(world);
				}
			}
			if (robot3Parts[0].GetBody() && robot3Parts[0].GetBody().GetWorldCenter().x > 28.5) {
				for (i = 0; i < robot3Parts.length; i++) {
					allParts = Util.RemoveFromArray(robot3Parts[i], allParts);
					robot3Parts[i].UnInit(world);
				}
				robot3Parts[0].UnInit(world);
				for (i = 0; i < robot4Parts.length; i++) {
					allParts.push(robot4Parts[i]);
					if (robot4Parts[i] is ShapePart) robot4Parts[i].Init(world);
				}
				for (i = 0; i < robot4Parts.length; i++) {
					if (robot4Parts[i] is JointPart) robot4Parts[i].Init(world);
				}
			}
			if (robot4Parts[0].GetBody() && robot4Parts[0].GetBody().GetWorldCenter().x > 29) {
				for (i = 0; i < robot4Parts.length; i++) {
					allParts = Util.RemoveFromArray(robot4Parts[i], allParts);
					robot4Parts[i].UnInit(world);
				}
				for (i = 0; i < robot1Parts.length; i++) {
					allParts.push(robot1Parts[i]);
					if (robot1Parts[i] is ShapePart) robot1Parts[i].Init(world);
				}
				for (i = 0; i < robot1Parts.length; i++) {
					if (robot1Parts[i] is JointPart) robot1Parts[i].Init(world);
				}
			}
			
			if (robot3Parts[0].GetBody() && robot3Parts[0].GetBody().GetWorldCenter().x > 10.5 && robot3Parts[0].GetBody().GetWorldCenter().x < 11) {
				cannon.KeyInput(38, false);
			} else if (robot3Parts[0].GetBody() && robot3Parts[0].GetBody().GetWorldCenter().x > 11) {
				cannon.KeyInput(38, true);
			}
			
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
					} else if (sLogo.scaleX > 0.52) {
						sLogo.width -= 25;
						if (sLogo.scaleX < 0.52) sLogo.scaleX = 0.52;
						sLogo.scaleY = sLogo.scaleX;
						logoShrinking = true;
					}
					if (sLogo.x > 18) {
						sLogo.x -= 6;
						if (sLogo.x < 18) sLogo.x = 18;
						logoShrinking = true;
					}
					if (sLogo.y > 2) {
						sLogo.y -= 2;
						if (sLogo.y < 2) sLogo.y = 2;
						logoShrinking = true;
					}
				}
				if (startHereArrow) {
					arrowAccel = (331 - arrowX) * 0.12;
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
	}
}