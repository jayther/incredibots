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
	
	import mx.core.BitmapAsset;

	public class ControllerArchery extends ControllerGame
	{
		private var target1:ShapePart;
		private var target2:ShapePart;
		private var target3:ShapePart;
		private var ammo:Array;
		private var target1Hit:Boolean = false;
		private var target2Hit:Boolean = false;
		private var target3Hit:Boolean = false;
		
		private var sGround:Sprite;
		private var sTarget1:BitmapAsset;
		private var sTarget2:BitmapAsset;
		private var sTarget3:BitmapAsset;
		private var sSky:Sky;
		
		public function ControllerArchery()
		{
			draw.m_drawXOff = 250;
			draw.m_drawYOff = -200;
			
			var p:Part = new Rectangle(-18, 11, 35, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(-1.5, 10, 0.2, 0.8, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(0.5, 10, 0.2, 0.8, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(-1.5, 10.8, 2.2, 0.2, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			ammo = new Array();
			p = new Circle(-1.1, 10.5, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(-0.8, 10.55, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(-0.6, 10.3, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(-1, 10.1, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(-0.5, 10.6, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(0, 10.6, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(-0.2, 10.3, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(0.3, 10.6, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(0.1, 10.05, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			p = new Circle(0.3, 10.3, 0.15);
			(p as ShapePart).red = 255;
			(p as ShapePart).green = 207;
			(p as ShapePart).blue = 94;
			p.isEditable = false;
			(p as Circle).isBullet = true;
			ammo.push(p);
			allParts.push(p);
			
			target1 = new Circle(34, 4, 0.75);
			target1.isStatic = true;
			target1.isEditable = false;
			allParts.push(target1);
			target2 = new Circle(26, -2, 0.75);
			target2.isStatic = true;
			target2.isEditable = false;
			allParts.push(target2);
			target3 = new Circle(30, 10, 0.75);
			target3.isStatic = true;
			target3.isEditable = false;
			allParts.push(target3);
			
			p = new Circle(20.75, 26.73, 0.5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(30.83, 26.35, 0.5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(34.98, 14.58, 0.5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(49.54, 14.73, 0.5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(17.02, 11.68, 0.72);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(17.06, 11.96, 0.72);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(35.74, 14.63, 0.72);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-18.52, 12.09, 1.19);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(14.86, 13.56, 1.5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-5, 12, 7, 21, 17, 12.5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Triangle(21, 26.25, 24.5, 26.35, 25, 30);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(25.3, 25.8, 24.3, 26.4, 25, 30);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(25.3, 25.8, 30.5, 25.9, 25, 30);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(36, 13.9, 37.8, 14, 38, 17);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(39.8, 13.8, 37.8, 14, 38, 17);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Triangle(-1.73175803402646, 10.9622641509434, -1.82627599243856, 10.7735849056604, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-1.82627599243856, 10.7735849056604, -2.09092627599244, 10.6415094339623, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-2.09092627599244, 10.6415094339623, -2.31776937618147, 10.2264150943396, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-2.31776937618147, 10.2264150943396, -3.39527410207939, 10.0566037735849, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-3.39527410207939, 10.0566037735849, -3.71663516068053, 9.75471698113208, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-3.71663516068053, 9.75471698113208, -4.09470699432892, 9.73584905660377, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.09470699432892, 9.73584905660377, -4.13251417769376, 9.64150943396226, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.13251417769376, 9.64150943396226, -4.30264650283554, 9.62264150943396, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.30264650283554, 9.62264150943396, -4.4538752362949, 9.28301886792453, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.4538752362949, 9.28301886792453, -5.58809073724007, 9.15094339622642, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-5.58809073724007, 9.15094339622642, -5.89054820415879, 8.88679245283019, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-5.89054820415879, 8.88679245283019, -6.43875236294896, 8.77358490566038, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-6.43875236294896, 8.77358490566038, -6.70340264650283, 8.07547169811321, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-6.70340264650283, 8.07547169811321, -9.04744801512287, 7.56603773584906, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.04744801512287, 7.56603773584906, -9.40661625708885, 6.66037735849057, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.40661625708885, 6.66037735849057, -9.57674858223062, 6.52830188679245, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.57674858223062, 6.52830188679245, -9.95482041587901, 5.43396226415094, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.95482041587901, 5.43396226415094, -10.4085066162571, 5.37735849056604, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-10.4085066162571, 5.37735849056604, -11.6939508506616, 5.62264150943396, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-11.6939508506616, 5.62264150943396, -11.8640831758034, 5.84905660377359, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-11.8640831758034, 5.84905660377359, -12.7525519848771, 6.16981132075472, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-12.7525519848771, 6.16981132075472, -12.9226843100189, 6.81132075471698, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-12.9226843100189, 6.81132075471698, -13.3952741020794, 6.9622641509434, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-13.3952741020794, 6.9622641509434, -13.5654064272212, 7.24528301886793, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-13.5654064272212, 7.24528301886793, -14.6807183364839, 7.71698113207547, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-14.6807183364839, 7.71698113207547, -15.3234404536862, 9.58490566037736, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-15.3234404536862, 9.58490566037736, -16.2119092627599, 9.77358490566038, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-16.2119092627599, 9.77358490566038, -16.5710775047259, 10.188679245283, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-16.5710775047259, 10.188679245283, -17.4028355387524, 10.4528301886792, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-17.5729678638941, 10.8679245283019, -17.4028355387524, 10.4528301886792, -10, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);

			p = new Triangle(49.1945179584121, 14.3075471698113, 48.873156899811, 13.7037735849057, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(48.873156899811, 13.7037735849057, 48.0224952741021, 13.477358490566, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(48.0224952741021, 13.477358490566, 47.8712665406427, 12.9867924528302, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(47.8712665406427, 12.9867924528302, 47.2285444234405, 12.7981132075472, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(47.2285444234405, 12.7981132075472, 47.1529300567108, 12.5150943396226, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(47.1529300567108, 12.5150943396226, 46.8315689981096, 12.288679245283, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(46.8315689981096, 12.288679245283, 46.6803402646503, 12.0056603773585, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(46.6803402646503, 12.0056603773585, 46.8126654064272, 11.7415094339623, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(46.8126654064272, 11.7415094339623, 46.6614366729679, 11.3830188679245, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(46.6614366729679, 11.3830188679245, 46.2455576559546, 11.0811320754717, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(46.2455576559546, 11.0811320754717, 45.8296786389414, 11.1566037735849, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(45.8296786389414, 11.1566037735849, 45.6595463137996, 11.3830188679245, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(45.6595463137996, 11.3830188679245, 45.2814744801512, 11.5150943396226, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(45.2814744801512, 11.5150943396226, 44.9601134215501, 12.0433962264151, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(44.9601134215501, 12.0433962264151, 44.6954631379962, 12.0622641509434, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(44.6954631379962, 12.0622641509434, 44.4308128544424, 12.2698113207547, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(44.4308128544424, 12.2698113207547, 43.1264650283554, 12.4018867924528, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(43.1264650283554, 12.4018867924528, 42.7672967863894, 12.911320754717, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(42.7672967863894, 12.911320754717, 41.9166351606805, 13.0056603773585, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(41.9166351606805, 13.0056603773585, 41.5574669187146, 13.2698113207547, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(41.5574669187146, 13.2698113207547, 41.1037807183365, 13.4018867924528, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(41.1037807183365, 13.4018867924528, 41.0092627599244, 13.5528301886792, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(41.0092627599244, 13.5528301886792, 39.8939508506616, 13.6849056603774, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(39.0092627599244, 14.0528301886792, 39.8939508506616, 13.6849056603774, 45, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);

			sSky = new Sky(this);
			
			BuildBuildArea();
			
			sGround = new Sprite();
			
			// bg layer 3
			// outlines
			sGround.graphics.beginFill(0x007360);
			sGround.graphics.drawCircle(736, 958, 86);
			sGround.graphics.drawCircle(1279, 1073, 167);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x007360);
			sGround.graphics.drawCircle(603, 954, 110);
			sGround.graphics.endFill();
			
			// body
			sGround.graphics.beginFill(0x34A97F);
			sGround.graphics.drawCircle(736, 958, 80);
			sGround.graphics.drawCircle(1279, 1073, 161);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x34A97F);
			sGround.graphics.drawCircle(603, 954, 104);
			sGround.graphics.endFill();
			
			// bg layer 2
			// outlines
			sGround.graphics.beginFill(0x007A47);
			sGround.graphics.drawCircle(1233, 929, 86);
			sGround.graphics.drawCircle(1816, 857, 110);
			sGround.graphics.drawCircle(377, 813, 110);
			sGround.graphics.drawCircle(885, 890, 129);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x007A47);
			sGround.graphics.drawCircle(1035, 991, 167);
			sGround.graphics.endFill();
			
			// body
			sGround.graphics.beginFill(0x36AE66);
			sGround.graphics.drawCircle(1233, 929, 80);
			sGround.graphics.drawCircle(1816, 857, 104);
			sGround.graphics.drawCircle(377, 813, 104);
			sGround.graphics.drawCircle(885, 890, 123);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x36AE66);
			sGround.graphics.drawCircle(1035, 991, 161);
			sGround.graphics.endFill();
			
			// bg layer 1
			// outlines
			sGround.graphics.beginFill(0x00862C);
			sGround.graphics.drawCircle(1220, 944, 144);
			sGround.graphics.endFill();
			
			// body
			sGround.graphics.beginFill(0x3EBA50);
			sGround.graphics.drawCircle(1220, 944, 138);
			sGround.graphics.endFill();
			
			// main ground
			// outlines
			DrawGroundOutlineCircle(2173, 1384, 26.5);
			DrawGroundOutlineCircle(2207, 1400, 26.5);
			DrawGroundOutlineCircle(2671, 1378, 26.5);
			DrawGroundOutlineCircle(2707, 1364, 26.5);
			DrawGroundOutlineCircle(3013, 760, 26.5);
			DrawGroundOutlineCircle(2927, 742, 26.5);
			DrawGroundOutlineCircle(3699, 750, 26.5);
			DrawGroundOutlineCircle(1964, 577, 38);
			DrawGroundOutlineCircle(1966, 592, 38);
			DrawGroundOutlineCircle(1912, 615, 38);
			DrawGroundOutlineCircle(2244, 1391, 38);
			DrawGroundOutlineCircle(2276, 1437, 38);
			DrawGroundOutlineCircle(2956, 733, 38);
			DrawGroundOutlineCircle(3046, 765, 38);
			DrawGroundOutlineCircle(3086, 805, 38);
			DrawGroundOutlineCircle(3242, 837, 38);
			DrawGroundOutlineCircle(65, 574, 63);
			DrawGroundOutlineCircle(1723, 700, 63);
			DrawGroundOutlineCircle(2316, 1430, 63);
			DrawGroundOutlineCircle(2400, 1444, 63);
			DrawGroundOutlineCircle(2568, 1364, 63);
			DrawGroundOutlineCircle(3142, 804, 63);
			DrawGroundOutlineCircle(3292, 832, 63);
			DrawGroundOutlineCircle(3600, 754, 63);
			DrawGroundOutlineCircle(3504, 807, 80);
			DrawGroundOutlineCircle(2476, 1382, 80);
			DrawGroundOutlineCircle(1807, 632, 80);
			DrawGroundOutlineCircle(297, 662, 80);
			DrawGroundOutlineCircle(154, 601, 104);
			DrawGroundOutlineCircle(786, 649, 104);
			DrawGroundOutlineCircle(3340, 823, 104);
			DrawGroundOutlineCircle(394, 696, 123);
			DrawGroundOutlineCircle(1135, 666, 123);
			DrawGroundOutlineCircle(1554, 690, 123);
			DrawGroundOutlineCircle(956, 612, 138);
			DrawGroundOutlineCircle(527, 657, 161);
			DrawGroundOutlineCircle(1275, 679, 189);
			
			// shapes
			sGround.graphics.lineStyle(6, 0x2DA12E, 1);
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 997, Math.PI / 2, 0, 573);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(125, 576);
			sGround.graphics.lineTo(225, 573);
			sGround.graphics.lineTo(991, 579);
			sGround.graphics.lineTo(1165, 579);
			sGround.graphics.lineTo(1889, 578);
			sGround.graphics.lineTo(2006, 578);
			sGround.graphics.lineTo(2005, 624);
			sGround.graphics.lineTo(1807, 752);
			sGround.graphics.lineTo(1453, 912);
			sGround.graphics.lineTo(1012, 731);
			sGround.graphics.lineTo(664, 846);
			sGround.graphics.lineTo(150, 656);
			sGround.graphics.lineTo(125, 576);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(2197, 1385);
			sGround.graphics.lineTo(2282, 1386);
			sGround.graphics.lineTo(2388, 1389);
			sGround.graphics.lineTo(2407, 1378);
			sGround.graphics.lineTo(2423, 1372);
			sGround.graphics.lineTo(2435, 1361);
			sGround.graphics.lineTo(2457, 1359);
			sGround.graphics.lineTo(2553, 1357);
			sGround.graphics.lineTo(2587, 1361);
			sGround.graphics.lineTo(2655, 1362);
			sGround.graphics.lineTo(2700, 1366);
			sGround.graphics.lineTo(2733, 1365);
			sGround.graphics.lineTo(2734, 1393);
			sGround.graphics.lineTo(2477, 1516);
			sGround.graphics.lineTo(2197, 1414);
			sGround.graphics.lineTo(2197, 1385);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(2992, 770);
			sGround.graphics.lineTo(2993, 734);
			sGround.graphics.lineTo(3018, 732);
			sGround.graphics.lineTo(3087, 735);
			sGround.graphics.lineTo(3208, 726);
			sGround.graphics.lineTo(3697, 752);
			sGround.graphics.lineTo(3716, 750);
			sGround.graphics.lineTo(3716, 783);
			sGround.graphics.lineTo(3459, 936);
			sGround.graphics.lineTo(2992, 771);
			sGround.graphics.lineTo(2992, 770);
			sGround.graphics.endFill();
			sGround.graphics.lineStyle(0, 0, 0);
			
			// body
			DrawGroundCircle(2173, 1384, 26.5);
			DrawGroundCircle(2207, 1400, 26.5);
			DrawGroundCircle(2671, 1378, 26.5);
			DrawGroundCircle(2707, 1364, 26.5);
			DrawGroundCircle(3013, 760, 26.5);
			DrawGroundCircle(2927, 742, 26.5);
			DrawGroundCircle(3699, 750, 26.5);
			DrawGroundCircle(1964, 577, 38);
			DrawGroundCircle(1966, 592, 38);
			DrawGroundCircle(1912, 615, 38);
			DrawGroundCircle(2244, 1391, 38);
			DrawGroundCircle(2276, 1437, 38);
			DrawGroundCircle(2956, 733, 38);
			DrawGroundCircle(3046, 765, 38);
			DrawGroundCircle(3086, 805, 38);
			DrawGroundCircle(3242, 837, 38);
			DrawGroundCircle(65, 574, 63);
			DrawGroundCircle(1723, 700, 63);
			DrawGroundCircle(2316, 1430, 63);
			DrawGroundCircle(2400, 1444, 63);
			DrawGroundCircle(2568, 1364, 63);
			DrawGroundCircle(3142, 804, 63);
			DrawGroundCircle(3292, 832, 63);
			DrawGroundCircle(3600, 754, 63);
			DrawGroundCircle(3504, 807, 80);
			DrawGroundCircle(2476, 1382, 80);
			DrawGroundCircle(1807, 632, 80);
			DrawGroundCircle(297, 662, 80);
			DrawGroundCircle(154, 601, 104);
			DrawGroundCircle(786, 649, 104);
			DrawGroundCircle(3340, 823, 104);
			DrawGroundCircle(394, 696, 123);
			DrawGroundCircle(1135, 666, 123);
			DrawGroundCircle(1554, 690, 123);
			DrawGroundCircle(956, 612, 138);
			DrawGroundCircle(527, 657, 161);
			DrawGroundCircle(1275, 679, 189);
			
			// rocks in ground
			DrawRock(0, 1079, 622, 35);
			DrawRock(1, 1426, 655, 35);
			DrawRock(2, 1845, 667, 35);
			DrawRock(1, 2308, 1420, 35);
			DrawRock(2, 2434, 1383, 35);
			DrawRock(1, 3073, 747, 35);
			DrawRock(2, 3342, 751, 35);
			DrawRock(1, 3565, 819, 35);
			DrawRock(0, 3185, 789, 43.5);
			DrawRock(1, 2525, 1433, 43.5);
			DrawRock(2, 1666, 665, 43.5);
			DrawRock(0, 798, 689, 43.5);
			DrawRock(1, 210, 669, 43.5);
			DrawRock(2, 1226, 745, 52);
			DrawRock(1, 3388, 889, 52);
			DrawRock(0, 1439, 836, 69);
			DrawRock(2, 479, 748, 69);
			
			// rocky terrain
			sGround.graphics.lineStyle(6, 0x889598, 1);
			m = new Matrix();
			m.createGradientBox(1, 524, Math.PI / 2, 0, 285);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(176, 576);
			sGround.graphics.lineTo(185, 579);
			sGround.graphics.lineTo(205, 620);
			sGround.graphics.lineTo(233, 624);
			sGround.graphics.lineTo(243, 641);
			sGround.graphics.lineTo(334, 643);
			sGround.graphics.lineTo(360, 679);
			sGround.graphics.lineTo(476, 682);
			sGround.graphics.lineTo(505, 655);
			sGround.graphics.lineTo(569, 647);
			sGround.graphics.lineTo(590, 614);
			sGround.graphics.lineTo(600, 613);
			sGround.graphics.lineTo(610, 597);
			sGround.graphics.lineTo(667, 596);
			sGround.graphics.lineTo(682, 610);
			sGround.graphics.lineTo(705, 612);
			sGround.graphics.lineTo(724, 643);
			sGround.graphics.lineTo(812, 645);
			sGround.graphics.lineTo(824, 632);
			sGround.graphics.lineTo(885, 621);
			sGround.graphics.lineTo(909, 607);
			sGround.graphics.lineTo(974, 598);
			sGround.graphics.lineTo(984, 585);
			sGround.graphics.lineTo(1014, 581);
			sGround.graphics.lineTo(1009, 571);
			sGround.graphics.lineTo(995, 564);
			sGround.graphics.lineTo(983, 542);
			sGround.graphics.lineTo(926, 533);
			sGround.graphics.lineTo(909, 517);
			sGround.graphics.lineTo(889, 516);
			sGround.graphics.lineTo(887, 511);
			sGround.graphics.lineTo(878, 510);
			sGround.graphics.lineTo(870, 492);
			sGround.graphics.lineTo(810, 485);
			sGround.graphics.lineTo(794, 471);
			sGround.graphics.lineTo(765, 465);
			sGround.graphics.lineTo(751, 428);
			sGround.graphics.lineTo(627, 401);
			sGround.graphics.lineTo(608, 353);
			sGround.graphics.lineTo(599, 346);
			sGround.graphics.lineTo(579, 288);
			sGround.graphics.lineTo(555, 285);
			sGround.graphics.lineTo(487, 298);
			sGround.graphics.lineTo(478, 310);
			sGround.graphics.lineTo(431, 327);
			sGround.graphics.lineTo(422, 361);
			sGround.graphics.lineTo(397, 369);
			sGround.graphics.lineTo(388, 384);
			sGround.graphics.lineTo(329, 409);
			sGround.graphics.lineTo(295, 508);
			sGround.graphics.lineTo(248, 518);
			sGround.graphics.lineTo(229, 540);
			sGround.graphics.lineTo(185, 554);
			sGround.graphics.lineTo(176, 576);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(3201, 733);
			sGround.graphics.lineTo(3217, 734);
			sGround.graphics.lineTo(3227, 740);
			sGround.graphics.lineTo(3298, 742);
			sGround.graphics.lineTo(3307, 751);
			sGround.graphics.lineTo(3345, 754);
			sGround.graphics.lineTo(3357, 767);
			sGround.graphics.lineTo(3409, 773);
			sGround.graphics.lineTo(3446, 809);
			sGround.graphics.lineTo(3496, 808);
			sGround.graphics.lineTo(3515, 791);
			sGround.graphics.lineTo(3620, 783);
			sGround.graphics.lineTo(3632, 774);
			sGround.graphics.lineTo(3671, 772);
			sGround.graphics.lineTo(3679, 759);
			sGround.graphics.lineTo(3708, 753);
			sGround.graphics.lineTo(3691, 721);
			sGround.graphics.lineTo(3646, 709);
			sGround.graphics.lineTo(3638, 683);
			sGround.graphics.lineTo(3604, 673);
			sGround.graphics.lineTo(3600, 658);
			sGround.graphics.lineTo(3583, 646);
			sGround.graphics.lineTo(3575, 631);
			sGround.graphics.lineTo(3582, 617);
			sGround.graphics.lineTo(3574, 598);
			sGround.graphics.lineTo(3552, 582);
			sGround.graphics.lineTo(3530, 586);
			sGround.graphics.lineTo(3521, 598);
			sGround.graphics.lineTo(3501, 605);
			sGround.graphics.lineTo(3484, 633);
			sGround.graphics.lineTo(3470, 634);
			sGround.graphics.lineTo(3456, 645);
			sGround.graphics.lineTo(3387, 652);
			sGround.graphics.lineTo(3368, 679);
			sGround.graphics.lineTo(3323, 684);
			sGround.graphics.lineTo(3304, 698);
			sGround.graphics.lineTo(3280, 705);
			sGround.graphics.lineTo(3275, 713);
			sGround.graphics.lineTo(3216, 720);
			sGround.graphics.lineTo(3201, 733);
			sGround.graphics.endFill();
			sGround.graphics.lineStyle(0, 0, 0);

			// rocks in cave
			DrawCaveRock(271, 533, 321, 506, 299, 561);
			DrawCaveRock(376, 587, 374, 548, 430, 580);
			DrawCaveRock(412, 407, 449, 388, 462, 427);
			DrawCaveRock(575, 360, 577, 423, 620, 424);
			DrawCaveRock(811, 499, 803, 540, 866, 518);
			DrawCaveRock(942, 555, 900, 591, 943, 586);
			DrawCaveRock(3358, 708, 3410, 664, 3411, 702);
			DrawCaveRock(3492, 653, 3511, 626, 3520, 670);
			DrawCaveRock(3590, 713, 3627, 694, 3640, 731);

			// start platform
			sGround.graphics.lineStyle(6, 0x9D8941);
			sGround.graphics.beginFill(0xCEB456);
			sGround.graphics.drawRect(1157, 578, 735, 56);
			sGround.graphics.endFill();

			// ammo bucket
			sGround.graphics.lineStyle(4, 0x6171AB);
			sGround.graphics.beginFill(0x788BD3);
			sGround.graphics.moveTo(1027, 525);
			sGround.graphics.lineTo(1034, 525);
			sGround.graphics.lineTo(1034, 569);
			sGround.graphics.lineTo(1133, 569);
			sGround.graphics.lineTo(1133, 525);
			sGround.graphics.lineTo(1140, 525);
			sGround.graphics.lineTo(1140, 576);
			sGround.graphics.lineTo(1027, 576);
			sGround.graphics.lineTo(1027, 525);
			sGround.graphics.endFill();

			sGround.cacheAsBitmap = true;
			addChild(sGround);
			
			sTarget1 = new Resource.cArcheryTarget();
			sTarget1.smoothing = true;
			addChild(sTarget1);
			sTarget2 = new Resource.cArcheryTarget();
			sTarget2.smoothing = true;
			addChild(sTarget2);
			sTarget3 = new Resource.cArcheryTarget();
			sTarget3.smoothing = true;
			addChild(sTarget3);
		}
		
		public function DrawGroundOutlineCircle(xPos:Number, yPos:Number, radius:Number):void {
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius + 6);
			sGround.graphics.endFill();
		}
		
		public function DrawGroundCircle(xPos:Number, yPos:Number, radius:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 997, Math.PI / 2, 0, 573);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public function DrawCaveRock(x1:Number, y1:Number, x2:Number, y2:Number, x3:Number, y3:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 432, Math.PI / 2, 0, 299);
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
			return 60;
		}
		
		public override function GetMinY():Number {
			return -12;
		}
		
		public override function GetMaxY():Number {
			return 32;
		}
		
		public override function Init(e:Event):void {
			super.Init(e);
			if (!playingReplay && showTutorial && !LSOManager.IsChallengeDone(21) && !LSOManager.IsChallengeDone(22) && !LSOManager.IsChallengeDone(23)) ShowTutorialWindow(60 + Main.nextControllerType, World2ScreenX(18), World2ScreenY(2));
			showTutorial = true;
		}
		
		public override function Update():void {
			super.Update();
			sSky.Update(hasZoomed, hasPanned);
			
			if (hasZoomed) {
				sGround.width = World2ScreenX(70) - World2ScreenX(0);
				sGround.scaleY = sGround.scaleX;
				sTarget1.width = World2ScreenX(1.1) - World2ScreenX(0);
				sTarget1.scaleY = sTarget1.scaleX * 0.7;
				sTarget2.width = World2ScreenX(1.1) - World2ScreenX(0);
				sTarget2.scaleY = sTarget2.scaleX * 0.7;
				sTarget3.width = World2ScreenX(1.1) - World2ScreenX(0);
				sTarget3.scaleY = sTarget2.scaleX * 0.7;
			}
			if (hasZoomed || hasPanned) {
				sGround.x = World2ScreenX(-20.9);
				sGround.y = World2ScreenY(0.04);
				sTarget1.x = World2ScreenX(33.3);
				sTarget1.y = World2ScreenY(3.3);
				sTarget2.x = World2ScreenX(25.3);
				sTarget2.y = World2ScreenY(-2.7);
				sTarget3.x = World2ScreenX(29.3);
				sTarget3.y = World2ScreenY(9.3);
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
			return (target1Hit && target2Hit && target3Hit);
		}
		
		public override function GetScore():int {
			return Math.max(10, 1000 - frameCounter / 4);
		}
		
		public override function ContactAdded(point:b2ContactPoint):void {
			if (point.shape1 == target1.GetShape() || point.shape2 == target1.GetShape()) {
				for (var i:int = 0; i < 10; i++) {
					if (point.shape1 == ammo[i].GetShape() || point.shape2 == ammo[i].GetShape()) target1Hit = true;
				}
			}
			if (point.shape1 == target2.GetShape() || point.shape2 == target2.GetShape()) {
				for (i = 0; i < 10; i++) {
					if (point.shape1 == ammo[i].GetShape() || point.shape2 == ammo[i].GetShape()) target2Hit = true;
				}
			}
			if (point.shape1 == target3.GetShape() || point.shape2 == target3.GetShape()) {
				for (i = 0; i < 10; i++) {
					if (point.shape1 == ammo[i].GetShape() || point.shape2 == ammo[i].GetShape()) target3Hit = true;
				}
			}
		}
		
		public override function resetButton(e:MouseEvent):void {
			super.resetButton(e);
			target1Hit = false;
			target2Hit = false;
			target3Hit = false;
		}
		
		public override function rewindButton(e:MouseEvent):void {
			super.rewindButton(e);
			target1Hit = false;
			target2Hit = false;
			target3Hit = false;
		}
	}
}