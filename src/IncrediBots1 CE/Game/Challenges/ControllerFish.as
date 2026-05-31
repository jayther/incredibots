package Game.Challenges
{
	import Box2D.Collision.b2AABB;
	
	import Game.ControllerGame;
	import Game.Graphics.*;
	
	import General.LSOManager;
	
	import Parts.*;
	
	import flash.display.*;
	import flash.events.Event;
	import flash.geom.Matrix;

	public class ControllerFish extends ControllerGame
	{
		private var treasure:ShapePart;
		private var sGround:Sprite;
		private var sSky:Sky;
		
		public function ControllerFish()
		{
			draw.m_drawXOff = 0;
			draw.m_drawYOff = -150;
			
			sSky = new Sky(this);
			
			BuildBuildArea();
			
			var p:Part;
			p = new Rectangle(-0.5, 11, 16.5, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(16.3, 11.5, 0.5, 2, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(19.8, 10.2, 0.5, 3.3, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(16.8, 13.25, 3, 0.5, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(16.2, 11.55, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(18.59, -1.18, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(19.29, -1.3, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(19.92, -0.92, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(20.68, -0.99, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Circle(-0.55, 12.4, 1.4);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-21.22, 11.25, 1.4);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-15.89, 10.8, 1.4);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			for (var i:int = 0; i < 40; i++) {
				p = new Circle(17 + ((i + 345) % 10) * 0.3, 11 + i * 0.05, 0.15);
				(p as ShapePart).red = 255;
				(p as ShapePart).green = 207;
				(p as ShapePart).blue = 94;
				p.isEditable = false;
				allParts.push(p);
			}
			treasure = new Triangle(18.6, 12.65, 18.6, 13.15, 19.1, 12.9);
			treasure.red = 122;
			treasure.green = 255;
			treasure.blue = 173;
			treasure.isEditable = false;
			allParts.push(treasure);
			p = new Circle(19.15, 12.9, 0.2);
			p.isEditable = false;
			(p as ShapePart).red = 122;
			(p as ShapePart).green = 255;
			(p as ShapePart).blue = 173;
			allParts.push(p);
			p = new FixedJoint(treasure, (p as ShapePart), 19, 12.9);
			p.isEditable = false;
			allParts.push(p);
			
			p = new Triangle(19.8, 10.2, 20.1, 9.88, 24, 8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(20.1, 9.88, 20.04, 7.05, 24, 8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(20.04, 7.05, 19.47, 6.4, 24, 8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(19.47, 6.4, 19.47, 4.37, 24, 8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(19.47, 4.37, 18.96, 3.97, 24, 8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(18.96, 3.97, 19.11, 2.47, 24, 8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(19.11, 2.47, 18.5, 1.73, 21, 1);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(18.5, 1.73, 18.69, -1.04, 24, 8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-21.1, 9.86, -20.99, 8.66, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-20.99, 8.66, -20.23, 8.26, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-20.23, 8.26, -19.95, 7.35, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-19.95, 7.35, -20.12, 6.8, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-20.12, 6.8, -19.38, 6.34, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-19.38, 6.34, -18.31, 6.72, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-18.31, 6.72, -17.93, 7.35, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-17.93, 7.35, -17.17, 7.73, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-17.17, 7.73, -17.08, 8.49, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-17.08, 8.49, -16.28, 9.19, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-16.28, 9.19, -16.26, 9.63, -19, 9);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Triangle(-15.37, 12.5, -16.05, 12, -17, 14);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-15.37, 12.5, -15.05, 12.82, -15, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-15.05, 12.82, -14.44, 13.14, -15, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-14.44, 13.14, -13.72, 13.24, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-13.0638586515028, 13.07432981316, -13.72, 13.24, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-13.0638586515028, 13.07432981316, -12.2823801787165, 12.6096669374492, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-12.2823801787165, 12.6096669374492, -11.5220227457352, 13.03208773355, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-11.5220227457352, 13.03208773355, -10.4870917952884, 13.2432981316003, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-10.4870917952884, 13.2432981316003, -9.68449228269699, 13.03208773355, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.68449228269699, 13.03208773355, -8.96637692932575, 12.6307879772543, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.96637692932575, 12.6307879772543, -8.26938261575954, 13.1165718927701, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.26938261575954, 13.1165718927701, -7.40341998375304, 13.3700243704305, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-7.40341998375304, 13.3700243704305, -6.49521527213647, 13.2855402112104, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-6.49521527213647, 13.2855402112104, -5.27019496344435, 12.6096669374492, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-5.27019496344435, 12.6096669374492, -4.46759545085296, 13.2010560519903, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.46759545085296, 13.2010560519903, -3.41154346060113, 13.4756295694557, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-3.41154346060113, 13.4756295694557, -2.43997562956945, 13.3489033306255, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-2.43997562956945, 13.3489033306255, -1.72186027619821, 13.03208773355, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-1.72186027619821, 13.03208773355, -1.44728675873274, 13.3277822908205, -8, 16);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);

			sGround = new Sprite();
			
			// cave walls
			sGround.graphics.lineStyle(6, 0x889598, 1);
			var m:Matrix = new Matrix();
			m.createGradientBox(2323, 1295, Math.PI / 2, 2136, 1109);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(2144, 1640);
			sGround.graphics.lineTo(2136, 1627);
			sGround.graphics.lineTo(2141, 1570);
			sGround.graphics.lineTo(2177, 1551);
			sGround.graphics.lineTo(2190, 1508);
			sGround.graphics.lineTo(2182, 1482);
			sGround.graphics.lineTo(2217, 1460);
			sGround.graphics.lineTo(2268, 1478);
			sGround.graphics.lineTo(2286, 1508);
			sGround.graphics.lineTo(2322, 1526);
			sGround.graphics.lineTo(2326, 1562);
			sGround.graphics.lineTo(2364, 1595);
			sGround.graphics.lineTo(2365, 1616);
			sGround.graphics.lineTo(2341, 1640);
			sGround.graphics.lineTo(2144, 1640);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(4083, 1789);
			sGround.graphics.lineTo(4083, 1642);
			sGround.graphics.lineTo(4096, 1627);
			sGround.graphics.lineTo(4093, 1493);
			sGround.graphics.lineTo(4066, 1462);
			sGround.graphics.lineTo(4066, 1366);
			sGround.graphics.lineTo(4042, 1347);
			sGround.graphics.lineTo(4049, 1276);
			sGround.graphics.lineTo(4020, 1241);
			sGround.graphics.lineTo(4029, 1110);
			sGround.graphics.lineTo(4098, 1109);
			sGround.graphics.lineTo(4098, 1113);
			sGround.graphics.lineTo(4126, 1114);
			sGround.graphics.lineTo(4128, 1164);
			sGround.graphics.lineTo(4162, 1177);
			sGround.graphics.lineTo(4166, 1201);
			sGround.graphics.lineTo(4145, 1253);
			sGround.graphics.lineTo(4156, 1267);
			sGround.graphics.lineTo(4218, 1286);
			sGround.graphics.lineTo(4265, 1312);
			sGround.graphics.lineTo(4260, 1345);
			sGround.graphics.lineTo(4242, 1372);
			sGround.graphics.lineTo(4244, 1416);
			sGround.graphics.lineTo(4272, 1439);
			sGround.graphics.lineTo(4323, 1450);
			sGround.graphics.lineTo(4355, 1475);
			sGround.graphics.lineTo(4350, 1506);
			sGround.graphics.lineTo(4342, 1517);
			sGround.graphics.lineTo(4340, 1559);
			sGround.graphics.lineTo(4355, 1604);
			sGround.graphics.lineTo(4351, 1669);
			sGround.graphics.lineTo(4406, 1852);
			sGround.graphics.lineTo(4459, 1869);
			sGround.graphics.lineTo(4457, 1953);
			sGround.graphics.lineTo(4412, 1983);
			sGround.graphics.lineTo(4409, 2071);
			sGround.graphics.lineTo(4381, 2096);
			sGround.graphics.lineTo(4381, 2184);
			sGround.graphics.lineTo(4360, 2209);
			sGround.graphics.lineTo(4360, 2280);
			sGround.graphics.lineTo(4350, 2311);
			sGround.graphics.lineTo(4333, 2306);
			sGround.graphics.lineTo(4314, 2282);
			sGround.graphics.lineTo(4308, 2237);
			sGround.graphics.lineTo(4286, 2225);
			sGround.graphics.lineTo(4279, 2203);
			sGround.graphics.lineTo(4240, 2231);
			sGround.graphics.lineTo(4241, 2302);
			sGround.graphics.lineTo(4217, 2329);
			sGround.graphics.lineTo(4215, 2388);
			sGround.graphics.lineTo(4204, 2403);
			sGround.graphics.lineTo(4181, 2404);
			sGround.graphics.lineTo(4167, 2375);
			sGround.graphics.lineTo(4142, 2362);
			sGround.graphics.lineTo(4135, 2327);
			sGround.graphics.lineTo(4116, 2316);
			sGround.graphics.lineTo(4104, 2239);
			sGround.graphics.lineTo(4064, 2215);
			sGround.graphics.lineTo(4056, 2181);
			sGround.graphics.lineTo(4038, 2156);
			sGround.graphics.lineTo(4033, 2064);
			sGround.graphics.lineTo(4021, 2037);
			sGround.graphics.lineTo(4020, 2011);
			sGround.graphics.lineTo(3997, 1989);
			sGround.graphics.lineTo(3988, 1936);
			sGround.graphics.lineTo(3962, 1906);
			sGround.graphics.lineTo(3960, 1886);
			sGround.graphics.lineTo(3924, 1872);
			sGround.graphics.lineTo(3904, 1835);
			sGround.graphics.lineTo(3920, 1800);
			sGround.graphics.lineTo(3940, 1789);
			sGround.graphics.lineTo(4083, 1789);
			sGround.graphics.endFill();
			sGround.graphics.lineStyle(0, 0, 0);
			
			// bg layer 2
			// outlines
			sGround.graphics.beginFill(0x007A47);
			sGround.graphics.drawCircle(2912, 2230, 110);
			sGround.graphics.drawCircle(3268, 2295, 167);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x007A47);
			sGround.graphics.drawCircle(3061, 2194, 129);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x007A47);
			sGround.graphics.drawCircle(3197, 2119, 129);
			sGround.graphics.endFill();
			
			// body
			sGround.graphics.beginFill(0x36AE66);
			sGround.graphics.drawCircle(2912, 2230, 104);
			sGround.graphics.drawCircle(3268, 2295, 161);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x36AE66);
			sGround.graphics.drawCircle(3061, 2194, 123);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x36AE66);
			sGround.graphics.drawCircle(3197, 2119, 123);
			sGround.graphics.endFill();
			
			// bg layer 1
			// outlines
			sGround.graphics.beginFill(0x00862C);
			sGround.graphics.drawCircle(3166, 2034, 86);
			sGround.graphics.drawCircle(3457, 2151, 129);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x00862C);
			sGround.graphics.drawCircle(3316, 2054, 110);
			sGround.graphics.drawCircle(3641, 2051, 129);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x00862C);
			sGround.graphics.drawCircle(3491, 2033, 169);
			sGround.graphics.drawCircle(3832, 1942, 110);
			sGround.graphics.endFill();
			
			// body
			sGround.graphics.beginFill(0x3EBA50);
			sGround.graphics.drawCircle(3166, 2034, 80);
			sGround.graphics.drawCircle(3457, 2151, 123);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x3EBA50);
			sGround.graphics.drawCircle(3316, 2054, 104);
			sGround.graphics.drawCircle(3641, 2051, 123);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x3EBA50);
			sGround.graphics.drawCircle(3491, 2033, 163);
			sGround.graphics.drawCircle(3832, 1942, 104);
			sGround.graphics.endFill();
			
			// main ground
			// outlines
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(2127, 1624, 258, 204);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(2236, 1792, 117, 90);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(3825, 1699, 117, 177);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(3109, 1679, 810, 177);
			sGround.graphics.endFill();
			DrawGroundOutlineCircle(3998, 1075, 26.5);
			DrawGroundOutlineCircle(4031, 1069, 26.5);
			DrawGroundOutlineCircle(4061, 1087, 26.5);
			DrawGroundOutlineCircle(4097, 1084, 26.5);
			DrawGroundOutlineCircle(4151, 1243, 26.5);
			DrawGroundOutlineCircle(4169, 1246, 26.5);
			DrawGroundOutlineCircle(4193, 1261, 26.5);
			DrawGroundOutlineCircle(4226, 1267, 26.5);
			DrawGroundOutlineCircle(4247, 1411, 26.5);
			DrawGroundOutlineCircle(4280, 1423, 26.5);
			DrawGroundOutlineCircle(4289, 1411, 26.5);
			DrawGroundOutlineCircle(4313, 1426, 26.5);
			DrawGroundOutlineCircle(3884, 1682, 26.5);
			DrawGroundOutlineCircle(3867, 1858, 26.5);
			DrawGroundOutlineCircle(4271, 1813, 26.5);
			DrawGroundOutlineCircle(4475, 1813, 26.5);
			DrawGroundOutlineCircle(3906, 1792, 38);
			DrawGroundOutlineCircle(4427, 1819, 38);
			DrawGroundOutlineCircle(4367, 1801, 38);
			DrawGroundOutlineCircle(4322, 1786, 38);
			DrawGroundOutlineCircle(4358, 1708, 38);
			DrawGroundOutlineCircle(4376, 1744, 38);
			DrawGroundOutlineCircle(4421, 1762, 38);
			DrawGroundOutlineCircle(4307, 1816, 38);
			DrawGroundOutlineCircle(4343, 1723, 38);
			DrawGroundOutlineCircle(2066, 1630, 63);
			DrawGroundOutlineCircle(2114, 1722, 63);
			DrawGroundOutlineCircle(2322, 1609, 63);
			DrawGroundOutlineCircle(2265, 1685, 63);
			DrawGroundOutlineCircle(2278, 1784, 63);
			DrawGroundOutlineCircle(2550, 2028, 63);
			DrawGroundOutlineCircle(3003, 1812, 63);
			DrawGroundOutlineCircle(3051, 1685, 63);
			DrawGroundOutlineCircle(3756, 1809, 63);
			DrawGroundOutlineCircle(3900, 1842, 63);
			DrawGroundOutlineCircle(2140, 1818, 80);
			DrawGroundOutlineCircle(2840, 2037, 80);
			DrawGroundOutlineCircle(2246, 1844, 104);
			DrawGroundOutlineCircle(2380, 1974, 104);
			DrawGroundOutlineCircle(2940, 1896, 104);
			DrawGroundOutlineCircle(3283, 1763, 104);
			DrawGroundOutlineCircle(3409, 1724, 104);
			DrawGroundOutlineCircle(3589, 1794, 104);
			DrawGroundOutlineCircle(2426, 1818, 123);
			DrawGroundOutlineCircle(2594, 1845, 123);
			DrawGroundOutlineCircle(2768, 1826, 123);
			DrawGroundOutlineCircle(2645, 2018, 123);
			DrawGroundOutlineCircle(3053, 1697, 161);
			
			// body
			m = new Matrix();
			m.createGradientBox(2462, 655, Math.PI / 2, 2066, 1609);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(2133, 1630, 246, 192);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(2242, 1798, 105, 78);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(3831, 1705, 105, 165);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(3115, 1685, 798, 165);
			sGround.graphics.endFill();
			DrawGroundCircle(3998, 1075, 26.5);
			DrawGroundCircle(4031, 1069, 26.5);
			DrawGroundCircle(4061, 1087, 26.5);
			DrawGroundCircle(4097, 1084, 26.5);
			DrawGroundCircle(4151, 1243, 26.5);
			DrawGroundCircle(4169, 1246, 26.5);
			DrawGroundCircle(4193, 1261, 26.5);
			DrawGroundCircle(4226, 1267, 26.5);
			DrawGroundCircle(4247, 1411, 26.5);
			DrawGroundCircle(4280, 1423, 26.5);
			DrawGroundCircle(4289, 1411, 26.5);
			DrawGroundCircle(4313, 1426, 26.5);
			DrawGroundCircle(3884, 1682, 26.5);
			DrawGroundCircle(3867, 1858, 26.5);
			DrawGroundCircle(4271, 1813, 26.5);
			DrawGroundCircle(4475, 1813, 26.5);
			DrawGroundCircle(3906, 1792, 38);
			DrawGroundCircle(4427, 1819, 38);
			DrawGroundCircle(4367, 1801, 38);
			DrawGroundCircle(4322, 1786, 38);
			DrawGroundCircle(4358, 1708, 38);
			DrawGroundCircle(4376, 1744, 38);
			DrawGroundCircle(4421, 1762, 38);
			DrawGroundCircle(4307, 1816, 38);
			DrawGroundCircle(4343, 1723, 38);
			DrawGroundCircle(2066, 1630, 63);
			DrawGroundCircle(2114, 1722, 63);
			DrawGroundCircle(2322, 1609, 63);
			DrawGroundCircle(2265, 1685, 63);
			DrawGroundCircle(2278, 1784, 63);
			DrawGroundCircle(2550, 2028, 63);
			DrawGroundCircle(3003, 1812, 63);
			DrawGroundCircle(3051, 1685, 63);
			DrawGroundCircle(3756, 1809, 63);
			DrawGroundCircle(3900, 1842, 63);
			DrawGroundCircle(2140, 1818, 80);
			DrawGroundCircle(2840, 2037, 80);
			DrawGroundCircle(2246, 1844, 104);
			DrawGroundCircle(2380, 1974, 104);
			DrawGroundCircle(2940, 1896, 104);
			DrawGroundCircle(3283, 1763, 104);
			DrawGroundCircle(3409, 1724, 104);
			DrawGroundCircle(3589, 1794, 104);
			DrawGroundCircle(2426, 1818, 123);
			DrawGroundCircle(2594, 1845, 123);
			DrawGroundCircle(2768, 1826, 123);
			DrawGroundCircle(2645, 2018, 123);
			DrawGroundCircle(3053, 1697, 161);
			
			// rocks
			DrawCaveRock(2200, 1531, 2235, 1547, 2195, 1566);
			DrawCaveRock(2297, 1547, 2261, 1581, 2319, 1588);
			DrawCaveRock(4042, 1158, 4046, 1193, 4080, 1164);
			DrawCaveRock(4100, 1175, 4060, 1239, 4123, 1230);
			DrawCaveRock(4080, 1380, 4079, 1449, 4148, 1420);
			DrawCaveRock(4236, 1476, 4338, 1514, 4270, 1545);
			DrawCaveRock(4154, 1634, 4300, 1593, 4262, 1705);
			DrawCaveRock(4102, 1660, 4111, 1761, 4157, 1727);
			DrawCaveRock(4179, 1890, 4043, 1954, 4143, 2079);
			DrawCaveRock(4219, 1998, 4163, 2108, 4265, 2160);
			DrawCaveRock(4349, 2034, 4331, 1914, 4428, 1940);
			
			DrawRock(0, 2297, 1655, 35);
			DrawRock(1, 2342, 1947, 35);
			DrawRock(1, 3098, 1763, 35);
			DrawRock(2, 3525, 1754, 35);
			DrawRock(0, 2808, 2042, 43.5);
			DrawRock(2, 3227, 1865, 52);
			DrawRock(1, 3653, 1787, 52);
			DrawRock(0, 2192, 1791, 52);

			// water
			sGround.graphics.lineStyle(6, 0x4AAEC0, 1);
			m = new Matrix();
			m.createGradientBox(693, 493, Math.PI / 2, 2378, 1752);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x67E4F9, 0x1ECCE9], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(2407, 1752);
			sGround.graphics.lineTo(2422, 1767);
			sGround.graphics.lineTo(2451, 1782);
			sGround.graphics.lineTo(2485, 1787);
			sGround.graphics.lineTo(2521, 1779);
			sGround.graphics.lineTo(2558, 1757);
			sGround.graphics.lineTo(2594, 1777);
			sGround.graphics.lineTo(2643, 1787);
			sGround.graphics.lineTo(2681, 1777);
			sGround.graphics.lineTo(2715, 1758);
			sGround.graphics.lineTo(2748, 1781);
			sGround.graphics.lineTo(2789, 1793);
			sGround.graphics.lineTo(2832, 1789);
			sGround.graphics.lineTo(2890, 1757);
			sGround.graphics.lineTo(2928, 1785);
			sGround.graphics.lineTo(2978, 1798);
			sGround.graphics.lineTo(3024, 1792);
			sGround.graphics.lineTo(3058, 1777);
			sGround.graphics.lineTo(3071, 1791);
			sGround.graphics.lineTo(3057, 1855);
			sGround.graphics.lineTo(3031, 1880);
			sGround.graphics.lineTo(3011, 1916);
			sGround.graphics.lineTo(2909, 1945);
			sGround.graphics.lineTo(2876, 1978);
			sGround.graphics.lineTo(2806, 2003);
			sGround.graphics.lineTo(2777, 2033);
			sGround.graphics.lineTo(2719, 2045);
			sGround.graphics.lineTo(2684, 2030);
			sGround.graphics.lineTo(2621, 2020);
			sGround.graphics.lineTo(2554, 1958);
			sGround.graphics.lineTo(2475, 1942);
			sGround.graphics.lineTo(2435, 1891);
			sGround.graphics.lineTo(2391, 1859);
			sGround.graphics.lineTo(2378, 1800);
			sGround.graphics.lineTo(2388, 1764);
			sGround.graphics.lineTo(2407, 1752);
			sGround.graphics.endFill();

			// start platform
			sGround.graphics.lineStyle(6, 0x9D8941);
			sGround.graphics.beginFill(0xCEB456);
			sGround.graphics.drawRect(3188, 1682, 660, 56);
			sGround.graphics.endFill();

			sGround.cacheAsBitmap = true;
			addChild(sGround);
		}
		
		public function DrawGroundOutlineCircle(xPos:Number, yPos:Number, radius:Number):void {
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius + 6);
			sGround.graphics.endFill();
		}
		
		public function DrawGroundCircle(xPos:Number, yPos:Number, radius:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(2462, 655, Math.PI / 2, 2066, 1609);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public function DrawCaveRock(x1:Number, y1:Number, x2:Number, y2:Number, x3:Number, y3:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(2233, 1002, Math.PI / 2, 2195, 1158);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xAAB9BD, 0x95A1A5], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(x1, y1);
			sGround.graphics.lineTo(x2, y2);
			sGround.graphics.lineTo(x3, y3);
			sGround.graphics.lineTo(x1, y1);
			sGround.graphics.endFill();
		}
		
		public function DrawRock(type:int, xPos:Number, yPos:Number, radius:Number):void {
			sGround.graphics.lineStyle(6, 0x6BB05A);
			var m:Matrix = new Matrix();
			m.createGradientBox(radius * 2, radius * 2, Math.PI / 2, xPos, yPos);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, (type == 0 ? [0x8EDB82, 0x7FBF72] : (type == 1 ? [0x80D970, 0x6DBE5D] : [0x70C160, 0x63AB52])), [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public override function GetMinX():Number {
			return -30;
		}
		
		public override function GetMaxX():Number {
			return 45;
		}
		
		public override function GetMinY():Number {
			return -15;
		}
		
		public override function GetMaxY():Number {
			return 30;
		}
		
		public override function Init(e:Event):void {
			super.Init(e);
			if (!playingReplay && showTutorial && !LSOManager.IsChallengeDone(18) && !LSOManager.IsChallengeDone(19) && !LSOManager.IsChallengeDone(20)) ShowTutorialWindow(60 + Main.nextControllerType, World2ScreenX(16), World2ScreenY(3));
			showTutorial = true;
		}
		
		public override function Update():void {
			super.Update();
			sSky.Update(hasZoomed, hasPanned);

			if (hasZoomed) {
				sGround.width = World2ScreenX(52) - World2ScreenX(0);
				sGround.scaleY = sGround.scaleX;
			}
			if (hasZoomed || hasPanned) {
				sGround.x = World2ScreenX(-66.01);
				sGround.y = World2ScreenY(-24.34);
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
			return (treasure.GetBody().GetWorldCenter().x > -15 && treasure.GetBody().GetWorldCenter().x < -2 && treasure.GetBody().GetWorldCenter().y > 11.5);
		}
		
		public override function GetScore():int {
			return Math.max(10, 1000 - frameCounter / 4);
		}
	}
}