package Game.Challenges
{
	import Box2D.Collision.b2AABB;
	import Box2D.Collision.b2ContactPoint;
	
	import Game.ControllerGame;
	import Game.Graphics.*;
	
	import General.LSOManager;
	
	import Parts.*;
	
	import flash.display.*;
	import flash.events.*;
	import flash.geom.Matrix;
	
	public class ControllerLongJump extends ControllerGame
	{
		private var m_ground:ShapePart;
		private var touchedGround:Boolean = false;
		private var xVal:Number;
		private var sGround1:Sprite;
		private var sGround2:Sprite;
		private var sSky:Sky;
		
		public function ControllerLongJump()
		{
			draw.m_drawXOff = 0;
			draw.m_drawYOff = -150;
			
			var p:Part;
			p = new Rectangle(1, 11, 30.55, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(1.68, 15.66, 4.6, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-0.98, 20.7, 2.2, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-5.02, 25.12, 4.6, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			m_ground = new Rectangle(31.55, 11.32, 98.75, 1, false);
			m_ground.isStatic = true;
			m_ground.isEditable = false;
			allParts.push(m_ground);
			
			sSky = new Sky(this);
			
			BuildBuildArea();
			
			sGround1 = new Sprite();
			sGround2 = new Sprite();
			
			// bg layer 3
			// outlines
			sGround1.graphics.beginFill(0x007360);
			sGround2.graphics.beginFill(0x007360);
			sGround1.graphics.drawCircle(2009, 1759, 167);
			sGround2.graphics.drawCircle(3835, 1471, 167);
			sGround2.graphics.drawCircle(5841, 2055, 167);
			sGround1.graphics.drawCircle(1458, 2008, 258);
			sGround2.graphics.drawCircle(4568, 1598, 258);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			
			// body
			sGround1.graphics.beginFill(0x34A97F);
			sGround2.graphics.beginFill(0x34A97F);
			sGround1.graphics.drawCircle(2009, 1759, 161);
			sGround2.graphics.drawCircle(3835, 1471, 161);
			sGround2.graphics.drawCircle(5841, 2055, 161);
			sGround1.graphics.drawCircle(1458, 2008, 252);
			sGround2.graphics.drawCircle(4568, 1598, 252);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			
			// bg layer 2
			// outlines
			sGround1.graphics.beginFill(0x007A47);
			sGround1.graphics.drawCircle(2115, 1483, 129);
			sGround1.graphics.drawCircle(1435, 1503, 195);
			sGround1.graphics.drawCircle(3021, 2495, 195);
			sGround1.graphics.endFill();
			sGround1.graphics.beginFill(0x007A47);
			sGround2.graphics.beginFill(0x007A47);
			sGround1.graphics.drawCircle(3315, 2501, 195);
			sGround2.graphics.drawCircle(3851, 1853, 195);
			sGround2.graphics.drawCircle(4547, 2309, 195);
			sGround2.graphics.drawCircle(4996, 2050, 226);
			sGround2.graphics.drawCircle(6449, 1879, 258);
			sGround1.graphics.endFill();
			sGround1.graphics.beginFill(0x007A47);
			sGround1.graphics.drawCircle(3349, 2685, 195);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			
			// body
			sGround1.graphics.beginFill(0x36AE66);
			sGround1.graphics.drawCircle(2115, 1483, 123);
			sGround1.graphics.drawCircle(1435, 1503, 189);
			sGround1.graphics.drawCircle(3021, 2495, 189);
			sGround1.graphics.endFill();
			sGround1.graphics.beginFill(0x36AE66);
			sGround2.graphics.beginFill(0x36AE66);
			sGround1.graphics.drawCircle(3315, 2501, 189);
			sGround2.graphics.drawCircle(3851, 1853, 189);
			sGround2.graphics.drawCircle(4547, 2309, 189);
			sGround2.graphics.drawCircle(4996, 2050, 220);
			sGround2.graphics.drawCircle(6449, 1879, 252);
			sGround1.graphics.endFill();
			sGround1.graphics.beginFill(0x36AE66);
			sGround1.graphics.drawCircle(3349, 2685, 189);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			
			// bg layer 1
			// outlines
			sGround1.graphics.beginFill(0x00862C);
			sGround2.graphics.beginFill(0x00862C);
			sGround2.graphics.drawCircle(4526, 2358, 86);
			sGround2.graphics.drawCircle(5734, 2254, 86);
			sGround1.graphics.drawCircle(1524, 1768, 110);
			sGround1.graphics.drawCircle(2523, 1917, 195);
			sGround2.graphics.drawCircle(4867, 2877, 195);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround1.graphics.beginFill(0x00862C);
			sGround2.graphics.beginFill(0x00862C);
			sGround2.graphics.drawCircle(5002, 2528, 258);
			sGround1.graphics.drawCircle(2163, 1979, 281);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			
			// body
			sGround1.graphics.beginFill(0x3EBA50);
			sGround2.graphics.beginFill(0x3EBA50);
			sGround2.graphics.drawCircle(4526, 2358, 80);
			sGround2.graphics.drawCircle(5734, 2254, 80);
			sGround1.graphics.drawCircle(1524, 1768, 104);
			sGround1.graphics.drawCircle(2523, 1917, 189);
			sGround2.graphics.drawCircle(4867, 2877, 189);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround1.graphics.beginFill(0x3EBA50);
			sGround2.graphics.beginFill(0x3EBA50);
			sGround2.graphics.drawCircle(5002, 2528, 252);
			sGround1.graphics.drawCircle(2163, 1979, 275);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			
			// main ground
			// outlines
			DrawGroundOutlineCircle(666, 1321, 104);
			DrawGroundOutlineCircle(1860, 1279, 104);
			DrawGroundOutlineCircle(4210, 1121, 104);
			DrawGroundOutlineCircle(4348, 1241, 104);
			DrawGroundOutlineCircle(4402, 1153, 104);
			DrawGroundOutlineCircle(4476, 1377, 104);
			DrawGroundOutlineCircle(4500, 1271, 104);
			DrawGroundOutlineCircle(3308, 2415, 104);
			DrawGroundOutlineCircle(3958, 1595, 125);
			DrawGroundOutlineCircle(1166, 1377, 123);
			DrawGroundOutlineCircle(1468, 1339, 123);
			DrawGroundOutlineCircle(1630, 1225, 123);
			DrawGroundOutlineCircle(1670, 1371, 123);
			DrawGroundOutlineCircle(4990, 1707, 123);
			DrawGroundOutlineCircle(5390, 1341, 123);
			DrawGroundOutlineCircle(5532, 1721, 161);
			DrawGroundOutlineCircle(678, 963, 220);
			DrawGroundOutlineCircle(356, 1419, 220);
			DrawGroundOutlineCircle(1118, 1131, 220);
			DrawGroundOutlineCircle(1068, 1593, 220);
			DrawGroundOutlineCircle(1996, 1027, 220);
			DrawGroundOutlineCircle(1934, 1531, 220);
			DrawGroundOutlineCircle(2310, 1435, 220);
			DrawGroundOutlineCircle(3460, 1131, 220);
			DrawGroundOutlineCircle(3430, 1529, 220);
			DrawGroundOutlineCircle(3830, 1091, 220);
			DrawGroundOutlineCircle(4684, 2177, 220);
			DrawGroundOutlineCircle(5174, 1467, 220);
			DrawGroundOutlineCircle(5382, 2241, 220);
			DrawGroundOutlineCircle(6762, 978, 252);
			DrawGroundOutlineCircle(580, 1650, 275);
			DrawGroundOutlineCircle(2630, 1562, 275);
			DrawGroundOutlineCircle(4134, 1554, 275);
			DrawGroundOutlineCircle(5028, 1954, 275);
			DrawGroundOutlineCircle(5710, 2106, 275);
			DrawGroundOutlineCircle(2914, 1836, 331);
			DrawGroundOutlineCircle(3762, 2618, 331);
			DrawGroundOutlineCircle(4394, 1516, 331);
			DrawGroundOutlineCircle(4530, 2060, 331);
			DrawGroundOutlineCircle(5786, 1516, 331);
			DrawGroundOutlineCircle(1380, 1697, 378);
			DrawGroundOutlineCircle(2549, 1623, 378);
			DrawGroundOutlineCircle(3341, 2436, 378);
			DrawGroundOutlineCircle(3645, 1823, 378);
			DrawGroundOutlineCircle(4124, 2393, 378);
			DrawGroundOutlineCircle(6228, 1168, 378);
			sGround1.graphics.beginFill(0x2DA12E);
			sGround1.graphics.drawRect(862, 955, 1476, 390);
			sGround1.graphics.endFill();
			sGround1.graphics.beginFill(0x2DA12E);
			sGround1.graphics.drawRect(2326, 971, 1600, 249);
			sGround1.graphics.drawRect(743, 1138, 480, 662);
			sGround1.graphics.drawRect(2194, 1138, 1436, 662);
			sGround1.graphics.drawRect(1454, 1138, 608, 242);
			sGround1.graphics.drawRect(3090, 1752, 684, 655);
			sGround1.graphics.endFill();
			sGround2.graphics.beginFill(0x2DA12E);
			sGround2.graphics.drawRect(3926, 971, 3155, 249);
			sGround2.graphics.drawRect(4578, 1138, 2008, 662);
			sGround2.graphics.drawRect(3424, 2374, 1420, 515);
			sGround2.graphics.endFill();

			// body
			DrawGroundCircle(666, 1321, 104);
			DrawGroundCircle(1860, 1279, 104);
			DrawGroundCircle(4210, 1121, 104);
			DrawGroundCircle(4348, 1241, 104);
			DrawGroundCircle(4402, 1153, 104);
			DrawGroundCircle(4476, 1377, 104);
			DrawGroundCircle(4500, 1271, 104);
			DrawGroundCircle(3308, 2415, 104);
			DrawGroundCircle(3958, 1595, 125);
			DrawGroundCircle(1166, 1377, 123);
			DrawGroundCircle(1468, 1339, 123);
			DrawGroundCircle(1630, 1225, 123);
			DrawGroundCircle(1670, 1371, 123);
			DrawGroundCircle(4990, 1707, 123);
			DrawGroundCircle(5390, 1341, 123);
			DrawGroundCircle(5532, 1721, 161);
			DrawGroundCircle(678, 963, 220);
			DrawGroundCircle(356, 1419, 220);
			DrawGroundCircle(1118, 1131, 220);
			DrawGroundCircle(1068, 1593, 220);
			DrawGroundCircle(1996, 1027, 220);
			DrawGroundCircle(1934, 1531, 220);
			DrawGroundCircle(2310, 1435, 220);
			DrawGroundCircle(3460, 1131, 220);
			DrawGroundCircle(3430, 1529, 220);
			DrawGroundCircle(3830, 1091, 220);
			DrawGroundCircle(4684, 2177, 220);
			DrawGroundCircle(5174, 1467, 220);
			DrawGroundCircle(5382, 2241, 220);
			DrawGroundCircle(6762, 978, 252);
			DrawGroundCircle(580, 1650, 275);
			DrawGroundCircle(2630, 1562, 275);
			DrawGroundCircle(4134, 1554, 275);
			DrawGroundCircle(5028, 1954, 275);
			DrawGroundCircle(5710, 2106, 275);
			DrawGroundCircle(2914, 1836, 331);
			DrawGroundCircle(3762, 2618, 331);
			DrawGroundCircle(4394, 1516, 331);
			DrawGroundCircle(4530, 2060, 331);
			DrawGroundCircle(5786, 1516, 331);
			DrawGroundCircle(1380, 1697, 378);
			DrawGroundCircle(2549, 1623, 378);
			DrawGroundCircle(3341, 2436, 378);
			DrawGroundCircle(3645, 1823, 378);
			DrawGroundCircle(4124, 2393, 378);
			DrawGroundCircle(6228, 1168, 378);
			var m:Matrix = new Matrix();
			m.createGradientBox(6910, 2319, Math.PI / 2, 356, 961);
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround1.graphics.drawRect(868, 961, 1464, 378);
			sGround1.graphics.endFill();
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround1.graphics.drawRect(2332, 977, 1600, 237);
			sGround1.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(3932, 977, 3143, 237);
			sGround2.graphics.endFill();
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround1.graphics.drawRect(749, 1144, 468, 650);
			sGround1.graphics.endFill();
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround1.graphics.drawRect(2200, 1144, 1424, 650);
			sGround1.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(4584, 1144, 1996, 650);
			sGround2.graphics.endFill();
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround1.graphics.drawRect(1460, 1144, 596, 230);
			sGround1.graphics.endFill();
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround1.graphics.drawRect(3096, 1758, 672, 643);
			sGround1.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(3430, 2380, 1408, 503);
			sGround2.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(3400, 1111, 360, 1400);
			sGround2.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(3300, 2400, 100, 93);
			sGround2.graphics.endFill();
			
			// sand/landing area
			m = new Matrix();
			m.createGradientBox(4753, 534, Math.PI / 2, 2332, 978);
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0xD6BC5F, 0xB9A047], [1, 1], [0, 255], m);
			sGround1.graphics.lineStyle(6, 0x9D8941);
			sGround1.graphics.moveTo(2328, 974);
			sGround1.graphics.lineTo(3450, 974);
			sGround1.graphics.lineTo(3450, 1215);
			sGround1.graphics.lineTo(3340, 1274);
			sGround1.graphics.lineTo(3270, 1215);
			sGround1.graphics.lineTo(3177, 1245);
			sGround1.graphics.lineTo(3017, 1197);
			sGround1.graphics.lineTo(2945, 1275);
			sGround1.graphics.lineTo(2800, 1105);
			sGround1.graphics.lineTo(2709, 1173);
			sGround1.graphics.lineTo(2630, 1137);
			sGround1.graphics.lineTo(2505, 1208);
			sGround1.graphics.lineTo(2328, 974);
			sGround1.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0xD6BC5F, 0xB9A047], [1, 1], [0, 255], m);
			sGround2.graphics.lineStyle(6, 0x9D8941);
			sGround2.graphics.moveTo(3450, 974);
			sGround2.graphics.lineTo(7083, 974);
			sGround2.graphics.lineTo(7074, 1017);
			sGround2.graphics.lineTo(7015, 1084);
			sGround2.graphics.lineTo(6995, 1067);
			sGround2.graphics.lineTo(6896, 1171);
			sGround2.graphics.lineTo(6850, 1133);
			sGround2.graphics.lineTo(6800, 1258);
			sGround2.graphics.lineTo(6650, 1177);
			sGround2.graphics.lineTo(6500, 1359);
			sGround2.graphics.lineTo(6390, 1312);
			sGround2.graphics.lineTo(6206, 1401);
			sGround2.graphics.lineTo(6070, 1187);
			sGround2.graphics.lineTo(5972, 1346);
			sGround2.graphics.lineTo(5800, 1272);
			sGround2.graphics.lineTo(5630, 1509);
			sGround2.graphics.lineTo(5420, 1394);
			sGround2.graphics.lineTo(5318, 1455);
			sGround2.graphics.lineTo(5100, 1267);
			sGround2.graphics.lineTo(4869, 1353);
			sGround2.graphics.lineTo(4705, 1232);
			sGround2.graphics.lineTo(4625, 1267);
			sGround2.graphics.lineTo(4509, 1084);
			sGround2.graphics.lineTo(4371, 1209);
			sGround2.graphics.lineTo(4280, 1142);
			sGround2.graphics.lineTo(4149, 1203);
			sGround2.graphics.lineTo(4050, 1137);
			sGround2.graphics.lineTo(3891, 1281);
			sGround2.graphics.lineTo(3738, 1177);
			sGround2.graphics.lineTo(3604, 1246);
			sGround2.graphics.lineTo(3450, 1215);
			sGround2.graphics.lineTo(3340, 1274);
			sGround2.graphics.lineStyle(0, 0, 0);
			sGround2.graphics.lineTo(3450, 974);
			sGround2.graphics.endFill();
			
			// landing lines
			sGround1.graphics.beginFill(0x9D8941);
			sGround2.graphics.beginFill(0x9D8941);
			for (var i:int = 0; i < 10; i++) {
				var sGround:Sprite = (i <= 1 ? sGround1 : sGround2);
				sGround.graphics.drawRect(2577 + 476 * i, 974, 8, 73);
				if (i != 9) sGround.graphics.drawRect(2812 + 476 * i, 974, 11, 112);
			}
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			
			// start platform
			sGround1.graphics.lineStyle(6, 0x9D8941);
			sGround1.graphics.beginFill(0xCEB456);
			sGround1.graphics.drawRect(865, 957.6, 669, 56);
			sGround1.graphics.endFill();

			// jump line
			sGround1.graphics.lineStyle(0, 0, 0);
			sGround1.graphics.beginFill(0x65BEF7, 0);
			sGround1.graphics.drawRect(2315, 848, 19, 105);
			sGround1.graphics.endFill();

			// rocks
			DrawRock(1, 1524, 1128, 35);
			DrawRock(1, 1102, 1064, 35);
			DrawRock(0, 580, 1514, 35);
			DrawRock(2, 2102, 1744, 35);
			DrawRock(2, 3070, 1258, 35);
			DrawRock(0, 3460, 1864, 35);
			DrawRock(1, 3620, 1304, 35);
			DrawRock(2, 3894, 2648, 35);
			DrawRock(2, 4847, 2336, 35);
			DrawRock(0, 5102, 1367, 35);
			DrawRock(1, 5942, 1463, 35);
			DrawRock(0, 6614, 1592, 35);
			DrawRock(1, 844, 1100, 43.5);
			DrawRock(0, 1362, 1256, 52);
			DrawRock(2, 3186, 2264, 52);
			DrawRock(1, 4101, 1265, 52);
			DrawRock(1, 957, 1349, 69);
			DrawRock(2, 1758, 1022, 69);
			DrawRock(2, 2295, 1590, 69);
			DrawRock(0, 2595, 1292, 69);
			DrawRock(1, 3336, 1676, 69);
			DrawRock(2, 3456, 1340, 69);
			DrawRock(0, 4008, 2171, 69);
			DrawRock(2, 4166, 2564, 69);
			DrawRock(2, 5333, 1691, 69);
			DrawRock(1, 6239, 1604, 69);
			DrawRock(0, 6998, 1124, 69);
			DrawRock(2, 6728, 1295, 106);
			DrawRock(0, 4757, 1553, 106);
			DrawRock(1, 1983, 1112, 106);
			DrawRock(1, 2871, 1571, 137.5);
			DrawRock(2, 5708, 1538, 137.5);
			
			sGround1.cacheAsBitmap = true;
			sGround2.cacheAsBitmap = true;
			addChild(sGround1);
			addChild(sGround2);
		}
		
		public function DrawGroundOutlineCircle(xPos:Number, yPos:Number, radius:Number):void {
			var sGround:Sprite = (xPos <= 3300 ? sGround1 : sGround2);
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius + 6);
			sGround.graphics.endFill();
		}
		
		public function DrawGroundCircle(xPos:Number, yPos:Number, radius:Number):void {
			var sGround:Sprite = (xPos <= 3300 ? sGround1 : sGround2);
			var m:Matrix = new Matrix();
			m.createGradientBox(6910, 2319, Math.PI / 2, 356, 961);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public function DrawRock(type:int, xPos:Number, yPos:Number, radius:Number):void {
			var sGround:Sprite = (xPos <= 3300 ? sGround1 : sGround2);
			sGround.graphics.lineStyle(6, 0x6BB05A);
			var m:Matrix = new Matrix();
			m.createGradientBox(radius * 2, radius * 2, Math.PI / 2, xPos, yPos);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, (type == 0 ? [0x8EDB82, 0x7FBF72] : (type == 1 ? [0x80D970, 0x6DBE5D] : [0x70C160, 0x63AB52])), [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public override function GetMinX():Number {
			return -18;
		}
		
		public override function GetMaxX():Number {
			return 140.3;
		}
		
		public override function GetMinY():Number {
			return -10;
		}
		
		public override function GetMaxY():Number {
			return 60;
		}
		
		public override function Init(e:Event):void {
			super.Init(e);
			if (!playingReplay && showTutorial && !LSOManager.IsChallengeDone(3) && !LSOManager.IsChallengeDone(4) && !LSOManager.IsChallengeDone(5)) ShowTutorialWindow(60 + Main.nextControllerType, World2ScreenX(16), World2ScreenY(2));
			showTutorial = true;
		}
		
		public override function Update():void {
			super.Update();
			sSky.Update(hasZoomed, hasPanned);
			
			if (hasZoomed) {
				sGround1.width = World2ScreenX(74.4) - World2ScreenX(0);
				sGround1.scaleY = sGround1.scaleX;
				sGround2.scaleX = sGround1.scaleX;
				sGround2.scaleY = sGround2.scaleX;
			}
			if (hasZoomed || hasPanned) {
				sGround1.visible = (World2ScreenX(59) > 0);
				sGround2.visible = (World2ScreenX(52) < 800);
				if (sGround1.visible) {
					sGround1.x = World2ScreenX(-16.96);
					sGround1.y = World2ScreenY(-8.9);
				}
				if (sGround2.visible) {
					sGround2.x = World2ScreenX(-16.96);
					sGround2.y = World2ScreenY(-8.9);
				}
			}
			hasPanned = false;
			hasZoomed = false;
		}
		
		protected override function GetBuildingArea():b2AABB {
			var area:b2AABB = new b2AABB();
			area.lowerBound.Set(1, 1);
			area.upperBound.Set(15, 11.1);
			return area;
		}
		
		protected override function ChallengeOver():Boolean {
			return touchedGround;
		}
		
		public override function GetScore():int {
			var robotCenter:ShapePart = FindCenterOfRobot();
			var finalXVal:Number = xVal;
			if (robotCenter) {
				var centerXVal:Number = robotCenter.GetBody().GetWorldCenter().x;
				if (centerXVal < xVal - 5) finalXVal = centerXVal;
			}
			return Math.max(0, (finalXVal - 30) * 50);
		}
		
		public override function ContactAdded(point:b2ContactPoint):void {
			if (!touchedGround && (point.shape1 == m_ground.GetShape() || point.shape2 == m_ground.GetShape())) {
				touchedGround = true;
				xVal = point.position.x;
			}
		}
		
		public override function resetButton(e:MouseEvent):void {
			super.resetButton(e);
			touchedGround = false;
		}
		
		public override function rewindButton(e:MouseEvent):void {
			super.rewindButton(e);
			touchedGround = false;
		}
	}
}