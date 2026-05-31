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

	public class ControllerDump extends ControllerGame
	{
		private var obj1:ShapePart;
		private var obj2:ShapePart;
		private var obj3:ShapePart;
		private var obj4:ShapePart;
		private var obj5:ShapePart;
		private var obj6:ShapePart;
		
		private var sSky:Sky;
		private var sGround:Sprite;
		
		public function ControllerDump()
		{
			draw.m_drawXOff = 0;
			draw.m_drawYOff = -150;

			var p:Part = new Rectangle(-0.4, 11, 30.7, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(30.3, 10, 4, 4, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			obj1 = new Rectangle(16, 9.5, 1.5, 1.5);
			obj1.isEditable = false;
			obj1.red = 255;
			obj1.green = 207;
			obj1.blue = 94;
			obj1.isBullet = true;
			allParts.push(obj1);
			obj2 = new Triangle(21, 11, 22, 11, 21.5, 10);
			obj2.isEditable = false;
			obj2.red = 255;
			obj2.green = 207;
			obj2.blue = 94;
			obj2.isBullet = true;
			allParts.push(obj2);
			obj3 = new Circle(27, 10.25, 0.75);
			obj3.isEditable = false;
			obj3.red = 255;
			obj3.green = 207;
			obj3.blue = 94;
			obj3.isBullet = true;
			allParts.push(obj3);
			
			obj4 = new Rectangle(24, 10.5, 1, 0.5);
			obj4.isEditable = false;
			obj4.red = 255;
			obj4.green = 207;
			obj4.blue = 94;
			obj4.isBullet = true;
			allParts.push(obj4);
			obj5 = new Triangle(29, 11, 29.5, 11, 29.25, 9.5);
			obj5.isEditable = false;
			obj5.red = 255;
			obj5.green = 207;
			obj5.blue = 94;
			obj5.isBullet = true;
			allParts.push(obj5);
			obj6 = new Circle(19, 10.75, 0.25);
			obj6.isEditable = false;
			obj6.red = 255;
			obj6.green = 207;
			obj6.blue = 94;
			obj6.isBullet = true;
			allParts.push(obj6);
			
			p = new Triangle(30.1025906735751, 11.1673575129534, 30.1233160621762, 10.5041450777202, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(30.1233160621762, 10.5041450777202, 30.019689119171, 9.65440414507772, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(30.019689119171, 9.65440414507772, 30.4549222797927, 9.11554404145078, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(30.4549222797927, 9.11554404145078, 30.3927461139896, 7.37461139896373, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(30.3927461139896, 7.37461139896373, 29.3357512953368, 6.52487046632125, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(29.3357512953368, 6.52487046632125, 29.3150259067357, 5.17772020725389, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(29.3150259067357, 5.17772020725389, 29.1077720207254, 4.45233160621762, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(29.1077720207254, 4.45233160621762, 28.6103626943005, 4.22435233160622, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(28.6103626943005, 4.22435233160622, 28.4445595854922, 3.83056994818653, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(28.4445595854922, 3.83056994818653, 28.3616580310881, 2.50414507772021, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(28.3616580310881, 2.50414507772021, 29.0663212435233, 1.96528497409327, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(29.0663212435233, 1.96528497409327, 29.2735751295337, 0.618134715025906, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(29.2735751295337, 0.618134715025906, 30.1025906735751, -0.0658031088082893, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(30.1025906735751, -0.0658031088082893, 30.1854922279793, -1.053367875647667, 36, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Circle(30.19, -1.67, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(30.85, -1.8, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(30.89, -2.33, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(31.3, -2.25, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(31.89, -2.17, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(32.55, -2.21, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(33.01, -2.33, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Circle(-9.44, 10.07, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-9.07, 9.99, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-11.31, 2.65, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-10.81, 2.28, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-10.4, 2.03, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-9.69, 2.03, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-8.99, 2.03, 0.62);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-10.25, 2.3, 0.87);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Triangle(-8.90621761658032, 2.40414507772021, -8.96839378238342, 3.2538860103627, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.96839378238342, 3.2538860103627, -8.86476683937824, 3.75129533678756, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.86476683937824, 3.75129533678756, -8.96839378238342, 4.4559585492228, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.96839378238342, 4.4559585492228, -9.19637305699482, 4.70466321243523, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.19637305699482, 4.70466321243523, -9.19637305699482, 6.54922279792746, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.19637305699482, 6.54922279792746, -9.56943005181348, 7.21243523316062, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.56943005181348, 7.21243523316062, -9.63160621761659, 9.84455958549223, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.63160621761659, 9.84455958549223, -9.2378238341969, 9.90673575129534, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.2378238341969, 9.90673575129534, -9.15492227979275, 10.3834196891192, -12, 5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.15492227979275, 10.3834196891192, -9.17564766839379, 11.440414507772, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.17564766839379, 11.440414507772, -9.61088082901555, 11.9585492227979, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.61088082901555, 11.9585492227979, -9.59015544041451, 12.9740932642487, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.59015544041451, 12.9740932642487, -9.21709844559586, 13.3678756476684, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.21709844559586, 13.3678756476684, -9.21709844559586, 13.9067357512953, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.21709844559586, 13.9067357512953, -9.30000000000001, 14.0932642487047, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-9.30000000000001, 14.0932642487047, -8.98911917098446, 14.2176165803109, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.98911917098446, 14.2176165803109, -8.80259067357513, 14.4041450777202, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.80259067357513, 14.4041450777202, -8.22227979274612, 14.4248704663212, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-8.22227979274612, 14.4248704663212, -7.93212435233161, 14.7772020725389, -12, 15);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-7.93212435233161, 14.7772020725389, -6.35699481865285, 14.9637305699482, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-6.35699481865285, 14.9637305699482, -6.02538860103628, 14.7772020725389, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-6.02538860103628, 14.7772020725389, -5.9217616580311, 14.5077720207254, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-5.9217616580311, 14.5077720207254, -4.98911917098446, 14.3834196891192, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.98911917098446, 14.3834196891192, -4.80259067357513, 14.5492227979275, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.80259067357513, 14.5492227979275, -4.11865284974094, 14.4455958549223, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-4.11865284974094, 14.4455958549223, -3.89067357512954, 14.0725388601036, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-3.89067357512954, 14.0725388601036, -3.43471502590674, 13.9689119170984, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-3.43471502590674, 13.9689119170984, -2.35699481865285, 14.0310880829016, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-2.35699481865285, 14.0310880829016, -1.9217616580311, 14.3834196891192, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-1.9217616580311, 14.3834196891192, -1.03056994818653, 14.4455958549223, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-1.03056994818653, 14.4455958549223, -0.305181347150261, 14.3626943005181, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.305181347150261, 14.3626943005181, 0.067875, 14.5906735751295, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.067875, 14.5906735751295, 0.212953367875647, 14.839378238342, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.212953367875647, 14.839378238342, 0.938341968911905, 14.9430051813472, -5, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.938341968911905, 14.9430051813472, 1.14559585492227, 14.7772020725389, 3, 18);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(1.14559585492227, 14.7772020725389, 1.12487046632123, 14.5284974093264, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(1.12487046632123, 14.5284974093264, 0.876165803108796, 14.1761658031088, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.876165803108796, 14.1761658031088, 0.523834196891193, 14.0103626943005, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.523834196891193, 14.0103626943005, 0.461658031088083, 13.5958549222798, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.461658031088083, 13.5958549222798, 0.316580310880829, 13.4300518134715, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.316580310880829, 13.4300518134715, 0.358031088082902, 13.0155440414508, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.358031088082902, 13.0155440414508, -0.180829015544043, 12.7046632124352, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.180829015544043, 12.7046632124352, -0.305181347150261, 12.1658031088083, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.305181347150261, 12.1658031088083, -0.59533678756477, 12.0829015544041, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.59533678756477, 12.0829015544041, -0.698963730569952, 11.8134715025907, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.698963730569952, 11.8134715025907, -0.844041450777206, 11.6891191709845, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.844041450777206, 11.6891191709845, -0.802590673575133, 11.2953367875648, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.802590673575133, 11.2953367875648, -0.346632124352334, 11.0673575129534, 3, 12);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			p = new Triangle(-0.8, 11.4, -0.8, 10.9, -0.3, 10.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.6, 10.2, -0.8, 10.9, -0.3, 10.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(-0.6, 10.2, -0.2, 10.0, -0.3, 10.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.05, 10.15, -0.2, 10.0, -0.3, 10.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.05, 10.15, 0.15, 10.45, -0.3, 10.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(0.15, 11, 0.15, 10.45, -0.3, 10.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			sSky = new Sky(this);
			BuildBuildArea();
			
			sGround = new Sprite();

			// bg layer 2
			// outlines
			sGround.graphics.beginFill(0x007A47);
			sGround.graphics.drawCircle(4161, 2006, 44);
			sGround.graphics.endFill();
			
			// body
			sGround.graphics.beginFill(0x36AE66);
			sGround.graphics.drawCircle(4161, 2006, 38);
			sGround.graphics.endFill();

			// bg layer 1
			// outlines
			sGround.graphics.beginFill(0x00862C);
			sGround.graphics.drawCircle(3834, 1945, 44);
			sGround.graphics.drawCircle(4105, 1954, 44);
			sGround.graphics.drawCircle(4477, 2042, 69);
			sGround.graphics.endFill();
			
			// body
			sGround.graphics.beginFill(0x3EBA50);
			sGround.graphics.drawCircle(3834, 1945, 38);
			sGround.graphics.drawCircle(4105, 1954, 38);
			sGround.graphics.drawCircle(4477, 2042, 63);
			sGround.graphics.endFill();

			// cave walls
			sGround.graphics.lineStyle(6, 0x889598, 1);
			m = new Matrix();
			m.createGradientBox(2388, 1189, Math.PI / 2, 2446, 1055);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(4604, 1092);
			sGround.graphics.lineTo(4657, 1060);
			sGround.graphics.lineTo(4728, 1055);
			sGround.graphics.lineTo(4728, 1062);
			sGround.graphics.lineTo(4746, 1058);
			sGround.graphics.lineTo(4753, 1080);
			sGround.graphics.lineTo(4751, 1111);
			sGround.graphics.lineTo(4782, 1135);
			sGround.graphics.lineTo(4834, 1158);
			sGround.graphics.lineTo(4834, 1183);
			sGround.graphics.lineTo(4825, 1196);
			sGround.graphics.lineTo(4828, 1239);
			sGround.graphics.lineTo(4812, 1251);
			sGround.graphics.lineTo(4805, 1329);
			sGround.graphics.lineTo(4763, 1352);
			sGround.graphics.lineTo(4759, 1416);
			sGround.graphics.lineTo(4763, 1427);
			sGround.graphics.lineTo(4833, 1446);
			sGround.graphics.lineTo(4831, 1502);
			sGround.graphics.lineTo(4818, 1542);
			sGround.graphics.lineTo(4782, 1566);
			sGround.graphics.lineTo(4775, 1627);
			sGround.graphics.lineTo(4801, 1657);
			sGround.graphics.lineTo(4797, 1703);
			sGround.graphics.lineTo(4770, 1727);
			sGround.graphics.lineTo(4768, 1860);
			sGround.graphics.lineTo(4784, 1884);
			sGround.graphics.lineTo(4781, 1971);
			sGround.graphics.lineTo(4769, 1990);
			sGround.graphics.lineTo(4769, 2049);
			sGround.graphics.lineTo(4766, 2073);
			sGround.graphics.lineTo(4741, 2088);
			sGround.graphics.lineTo(4740, 2142);
			sGround.graphics.lineTo(4733, 2154);
			sGround.graphics.lineTo(4733, 2173);
			sGround.graphics.lineTo(4727, 2186);
			sGround.graphics.lineTo(4719, 2190);
			sGround.graphics.lineTo(4705, 2182);
			sGround.graphics.lineTo(4695, 2168);
			sGround.graphics.lineTo(4681, 2161);
			sGround.graphics.lineTo(4670, 2139);
			sGround.graphics.lineTo(4651, 2129);
			sGround.graphics.lineTo(4655, 2087);
			sGround.graphics.lineTo(4668, 2080);
			sGround.graphics.lineTo(4665, 2044);
			sGround.graphics.lineTo(4648, 2036);
			sGround.graphics.lineTo(4644, 2022);
			sGround.graphics.lineTo(4635, 2018);
			sGround.graphics.lineTo(4628, 2001);
			sGround.graphics.lineTo(4615, 1997);
			sGround.graphics.lineTo(4607, 1976);
			sGround.graphics.lineTo(4609, 1953);
			sGround.graphics.lineTo(4608, 1914);
			sGround.graphics.lineTo(4608, 1692);
			sGround.graphics.lineTo(4609, 1660);
			sGround.graphics.lineTo(4604, 1619);
			sGround.graphics.lineTo(4625, 1593);
			sGround.graphics.lineTo(4622, 1509);
			sGround.graphics.lineTo(4571, 1468);
			sGround.graphics.lineTo(4570, 1403);
			sGround.graphics.lineTo(4560, 1368);
			sGround.graphics.lineTo(4536, 1357);
			sGround.graphics.lineTo(4528, 1338);
			sGround.graphics.lineTo(4524, 1274);
			sGround.graphics.lineTo(4558, 1248);
			sGround.graphics.lineTo(4568, 1183);
			sGround.graphics.lineTo(4608, 1150);
			sGround.graphics.lineTo(4612, 1112);
			sGround.graphics.lineTo(4604, 1092);
			sGround.graphics.endFill();
			sGround.graphics.lineStyle(0, 0, 0);

			DrawCaveRock(4685, 1938, 4721, 1903, 4743, 1944);

			// main ground
			// outlines
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(3660, 1684, 968, 118);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(4037, 1783, 100, 31);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(3786, 1757, 152, 76);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(4450, 1787, 340, 121);
			sGround.graphics.endFill();
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(4110, 1770, 188, 80);
			sGround.graphics.endFill();
			DrawGroundOutlineCircle(3988, 1853, 26.5);
			DrawGroundOutlineCircle(4025, 1780, 26.5);
			DrawGroundOutlineCircle(4840, 1741, 26.5);
			DrawGroundOutlineCircle(4803, 1781, 38);
			DrawGroundOutlineCircle(4833, 1779, 38);
			DrawGroundOutlineCircle(3830, 1804, 38);
			DrawGroundOutlineCircle(4012, 1889, 38);
			DrawGroundOutlineCircle(4055, 1794, 38);
			DrawGroundOutlineCircle(4207, 1828, 38);
			DrawGroundOutlineCircle(4318, 1894, 38);
			DrawGroundOutlineCircle(4424, 1893, 38);
			DrawGroundOutlineCircle(3889, 1718, 63);
			DrawGroundOutlineCircle(4252, 1747, 63);
			DrawGroundOutlineCircle(4190, 1922, 63);
			DrawGroundOutlineCircle(4252, 1747, 63);
			DrawGroundOutlineCircle(4545, 1689, 63);
			DrawGroundOutlineCircle(4688, 1700, 63);
			DrawGroundOutlineCircle(4734, 1721, 63);
			DrawGroundOutlineCircle(3693, 1784, 80);
			DrawGroundOutlineCircle(4078, 1812, 80);
			DrawGroundOutlineCircle(4359, 1746, 80);
			DrawGroundOutlineCircle(4450, 1878, 80);
			DrawGroundOutlineCircle(4574, 1688, 80);
			DrawGroundOutlineCircle(4558, 1790, 80);
			DrawGroundOutlineCircle(4668, 1760, 80);
			DrawGroundOutlineCircle(3817, 1821, 104);
			DrawGroundOutlineCircle(4270, 1927, 104);
			
			// body
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 731, Math.PI / 2, 0, 1400);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(3666, 1690, 956, 106);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(4043, 1789, 88, 19);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(3792, 1763, 140, 64);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(4456, 1793, 328, 109);
			sGround.graphics.endFill();
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(4116, 1776, 176, 68);
			sGround.graphics.endFill();
			DrawGroundCircle(3988, 1853, 26.5);
			DrawGroundCircle(4025, 1780, 26.5);
			DrawGroundCircle(4840, 1741, 26.5);
			DrawGroundCircle(4803, 1781, 38);
			DrawGroundCircle(4833, 1779, 38);
			DrawGroundCircle(3830, 1804, 38);
			DrawGroundCircle(4012, 1889, 38);
			DrawGroundCircle(4055, 1794, 38);
			DrawGroundCircle(4207, 1828, 38);
			DrawGroundCircle(4318, 1894, 38);
			DrawGroundCircle(4424, 1893, 38);
			DrawGroundCircle(3889, 1718, 63);
			DrawGroundCircle(4252, 1747, 63);
			DrawGroundCircle(4190, 1922, 63);
			DrawGroundCircle(4252, 1747, 63);
			DrawGroundCircle(4545, 1689, 63);
			DrawGroundCircle(4688, 1700, 63);
			DrawGroundCircle(4734, 1721, 63);
			DrawGroundCircle(3693, 1784, 80);
			DrawGroundCircle(4078, 1812, 80);
			DrawGroundCircle(4359, 1746, 80);
			DrawGroundCircle(4450, 1878, 80);
			DrawGroundCircle(4574, 1688, 80);
			DrawGroundCircle(4558, 1790, 80);
			DrawGroundCircle(4668, 1760, 80);
			DrawGroundCircle(3817, 1821, 104);
			DrawGroundCircle(4270, 1927, 104);

			// cave walls
			sGround.graphics.lineStyle(6, 0x889598, 1);
			m = new Matrix();
			m.createGradientBox(2388, 1189, Math.PI / 2, 2446, 1055);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(2598, 1280);
			sGround.graphics.lineTo(2687, 1253);
			sGround.graphics.lineTo(2686, 1261);
			sGround.graphics.lineTo(2716, 1257);
			sGround.graphics.lineTo(2721, 1274);
			sGround.graphics.lineTo(2718, 1315);
			sGround.graphics.lineTo(2723, 1339);
			sGround.graphics.lineTo(2718, 1373);
			sGround.graphics.lineTo(2707, 1385);
			sGround.graphics.lineTo(2707, 1474);
			sGround.graphics.lineTo(2689, 1506);
			sGround.graphics.lineTo(2686, 1633);
			sGround.graphics.lineTo(2705, 1636);
			sGround.graphics.lineTo(2709, 1659);
			sGround.graphics.lineTo(2708, 1710);
			sGround.graphics.lineTo(2687, 1735);
			sGround.graphics.lineTo(2688, 1784);
			sGround.graphics.lineTo(2706, 1803);
			sGround.graphics.lineTo(2706, 1829);
			sGround.graphics.lineTo(2702, 1838);
			sGround.graphics.lineTo(2717, 1844);
			sGround.graphics.lineTo(2726, 1853);
			sGround.graphics.lineTo(2754, 1854);
			sGround.graphics.lineTo(2768, 1871);
			sGround.graphics.lineTo(2844, 1880);
			sGround.graphics.lineTo(2860, 1871);
			sGround.graphics.lineTo(2865, 1858);
			sGround.graphics.lineTo(2910, 1852);
			sGround.graphics.lineTo(2919, 1860);
			sGround.graphics.lineTo(2952, 1855);
			sGround.graphics.lineTo(2963, 1837);
			sGround.graphics.lineTo(2985, 1832);
			sGround.graphics.lineTo(3037, 1835);
			sGround.graphics.lineTo(3058, 1852);
			sGround.graphics.lineTo(3101, 1855);
			sGround.graphics.lineTo(3136, 1851);
			sGround.graphics.lineTo(3154, 1862);
			sGround.graphics.lineTo(3161, 1874);
			sGround.graphics.lineTo(3196, 1879);
			sGround.graphics.lineTo(3206, 1871);
			sGround.graphics.lineTo(3205, 1859);
			sGround.graphics.lineTo(3193, 1842);
			sGround.graphics.lineTo(3176, 1834);
			sGround.graphics.lineTo(3173, 1814);
			sGround.graphics.lineTo(3166, 1806);
			sGround.graphics.lineTo(3168, 1786);
			sGround.graphics.lineTo(3142, 1771);
			sGround.graphics.lineTo(3136, 1745);
			sGround.graphics.lineTo(3122, 1741);
			sGround.graphics.lineTo(3117, 1728);
			sGround.graphics.lineTo(3110, 1722);
			sGround.graphics.lineTo(3112, 1703);
			sGround.graphics.lineTo(3111, 1682);
			sGround.graphics.lineTo(3123, 1644);
			sGround.graphics.lineTo(3141, 1635);
			sGround.graphics.lineTo(3154, 1643);
			sGround.graphics.lineTo(3161, 1660);
			sGround.graphics.lineTo(3162, 1690);
			sGround.graphics.lineTo(3348, 1690);
			sGround.graphics.lineTo(3349, 1721);
			sGround.graphics.lineTo(3830, 1731);
			sGround.graphics.lineTo(3816, 1772);
			sGround.graphics.lineTo(3797, 1780);
			sGround.graphics.lineTo(3785, 1791);
			sGround.graphics.lineTo(3770, 1793);
			sGround.graphics.lineTo(3749, 1835);
			sGround.graphics.lineTo(3718, 1846);
			sGround.graphics.lineTo(3715, 1873);
			sGround.graphics.lineTo(3677, 1947);
			sGround.graphics.lineTo(3678, 1964);
			sGround.graphics.lineTo(3667, 1986);
			sGround.graphics.lineTo(3621, 2004);
			sGround.graphics.lineTo(3613, 2042);
			sGround.graphics.lineTo(3601, 2065);
			sGround.graphics.lineTo(3585, 2067);
			sGround.graphics.lineTo(3574, 2084);
			sGround.graphics.lineTo(3544, 2088);
			sGround.graphics.lineTo(3541, 2108);
			sGround.graphics.lineTo(3526, 2123);
			sGround.graphics.lineTo(3525, 2146);
			sGround.graphics.lineTo(3513, 2160);
			sGround.graphics.lineTo(3512, 2232);
			sGround.graphics.lineTo(3501, 2244);
			sGround.graphics.lineTo(3485, 2241);
			sGround.graphics.lineTo(3472, 2225);
			sGround.graphics.lineTo(3461, 2190);
			sGround.graphics.lineTo(3438, 2180);
			sGround.graphics.lineTo(3425, 2150);
			sGround.graphics.lineTo(3385, 2142);
			sGround.graphics.lineTo(3371, 2168);
			sGround.graphics.lineTo(3328, 2172);
			sGround.graphics.lineTo(3322, 2189);
			sGround.graphics.lineTo(3306, 2198);
			sGround.graphics.lineTo(3296, 2194);
			sGround.graphics.lineTo(3288, 2170);
			sGround.graphics.lineTo(3274, 2158);
			sGround.graphics.lineTo(3267, 2135);
			sGround.graphics.lineTo(3231, 2121);
			sGround.graphics.lineTo(3210, 2101);
			sGround.graphics.lineTo(3196, 2055);
			sGround.graphics.lineTo(3137, 2031);
			sGround.graphics.lineTo(3131, 2009);
			sGround.graphics.lineTo(3136, 2000);
			sGround.graphics.lineTo(3127, 1984);
			sGround.graphics.lineTo(3108, 1979);
			sGround.graphics.lineTo(3101, 1968);
			sGround.graphics.lineTo(3070, 1973);
			sGround.graphics.lineTo(3056, 1996);
			sGround.graphics.lineTo(3033, 2004);
			sGround.graphics.lineTo(3028, 2045);
			sGround.graphics.lineTo(2999, 2073);
			sGround.graphics.lineTo(2994, 2110);
			sGround.graphics.lineTo(2988, 2125);
			sGround.graphics.lineTo(2970, 2123);
			sGround.graphics.lineTo(2959, 2111);
			sGround.graphics.lineTo(2955, 2081);
			sGround.graphics.lineTo(2947, 2065);
			sGround.graphics.lineTo(2946, 2037);
			sGround.graphics.lineTo(2929, 1986);
			sGround.graphics.lineTo(2899, 1973);
			sGround.graphics.lineTo(2878, 2002);
			sGround.graphics.lineTo(2860, 1994);
			sGround.graphics.lineTo(2850, 1995);
			sGround.graphics.lineTo(2830, 1966);
			sGround.graphics.lineTo(2788, 1975);
			sGround.graphics.lineTo(2763, 2015);
			sGround.graphics.lineTo(2726, 2022);
			sGround.graphics.lineTo(2717, 2038);
			sGround.graphics.lineTo(2709, 2041);
			sGround.graphics.lineTo(2694, 2064);
			sGround.graphics.lineTo(2677, 2057);
			sGround.graphics.lineTo(2655, 2016);
			sGround.graphics.lineTo(2620, 2009);
			sGround.graphics.lineTo(2597, 1992);
			sGround.graphics.lineTo(2592, 1948);
			sGround.graphics.lineTo(2533, 1895);
			sGround.graphics.lineTo(2530, 1873);
			sGround.graphics.lineTo(2540, 1857);
			sGround.graphics.lineTo(2535, 1822);
			sGround.graphics.lineTo(2524, 1813);
			sGround.graphics.lineTo(2520, 1776);
			sGround.graphics.lineTo(2497, 1759);
			sGround.graphics.lineTo(2489, 1721);
			sGround.graphics.lineTo(2480, 1712);
			sGround.graphics.lineTo(2477, 1674);
			sGround.graphics.lineTo(2454, 1655);
			sGround.graphics.lineTo(2446, 1629);
			sGround.graphics.lineTo(2486, 1619);
			sGround.graphics.lineTo(2487, 1585);
			sGround.graphics.lineTo(2494, 1540);
			sGround.graphics.lineTo(2539, 1537);
			sGround.graphics.lineTo(2554, 1521);
			sGround.graphics.lineTo(2539, 1514);
			sGround.graphics.lineTo(2544, 1459);
			sGround.graphics.lineTo(2576, 1436);
			sGround.graphics.lineTo(2575, 1415);
			sGround.graphics.lineTo(2568, 1397);
			sGround.graphics.lineTo(2572, 1380);
			sGround.graphics.lineTo(2591, 1363);
			sGround.graphics.lineTo(2601, 1319);
			sGround.graphics.lineTo(2598, 1280);
			sGround.graphics.endFill();
			sGround.graphics.lineStyle(0, 0, 0);

			// cave rocks
			DrawCaveRock(2626, 1330, 2710, 1308, 2682, 1361);
			DrawCaveRock(2587, 1452, 2552, 1486, 2610, 1492);
			DrawCaveRock(2622, 1635, 2642, 1700, 2700, 1651);
			DrawCaveRock(2584, 1845, 2578, 1881, 2619, 1860);
			DrawCaveRock(2661, 1973, 2616, 1908, 2674, 1915);
			DrawCaveRock(2765, 1906, 2845, 1891, 2848, 1938);
			DrawCaveRock(3238, 1916, 3278, 1852, 3301, 1907);
			DrawCaveRock(3324, 1807, 3405, 1816, 3352, 1902);
			DrawCaveRock(3302, 2094, 3338, 2059, 3361, 2100);
			DrawCaveRock(3494, 1925, 3502, 2024, 3548, 1990);
			DrawCaveRock(3551, 1841, 3591, 1917, 3654, 1866);
			DrawCaveRock(4650, 1990, 4705, 1972, 4687, 2017);
			DrawCaveRock(4627, 1606, 4622, 1641, 4661, 1622);
			DrawCaveRock(4736, 1442, 4764, 1491, 4822, 1469);
			DrawCaveRock(4643, 1184, 4593, 1214, 4635, 1232);
			DrawCaveRock(4762, 1147, 4767, 1214, 4808, 1174);

			// grass rocks
			DrawRock(0, 3887, 1750, 35);
			DrawRock(2, 4283, 1744, 35);
			DrawRock(1, 4448, 1723, 35);
			DrawRock(1, 4502, 1849, 35);
			DrawRock(0, 4106, 1842, 43.5);
			DrawRock(2, 4347, 1961, 52);
			sGround.graphics.lineStyle(0, 0, 0);
			
			// hilltops
			// outlines
			DrawGroundOutlineCircle(2580, 1256, 26.5);
			DrawGroundOutlineCircle(2604, 1238, 26.5);
			DrawGroundOutlineCircle(2624, 1226, 26.5);
			DrawGroundOutlineCircle(2658, 1226, 26.5);
			DrawGroundOutlineCircle(2692, 1226, 26.5);
			DrawGroundOutlineCircle(2462, 1504, 26.5);
			DrawGroundOutlineCircle(2494, 1498, 26.5);
			DrawGroundOutlineCircle(2530, 1502, 26.5);
			DrawGroundOutlineCircle(2558, 1506, 26.5);
			DrawGroundOutlineCircle(2592, 1500, 26.5);
			DrawGroundOutlineCircle(2400, 1596, 26.5);
			DrawGroundOutlineCircle(2430, 1584, 26.5);
			DrawGroundOutlineCircle(2460, 1578, 26.5);
			DrawGroundOutlineCircle(2492, 1582, 26.5);
			DrawGroundOutlineCircle(2606, 1608, 26.5);
			DrawGroundOutlineCircle(2634, 1618, 26.5);
			DrawGroundOutlineCircle(2670, 1614, 26.5);
			DrawGroundOutlineCircle(2688, 1610, 26.5);
			DrawGroundOutlineCircle(4588, 1046, 26.5);
			DrawGroundOutlineCircle(4620, 1040, 26.5);
			DrawGroundOutlineCircle(4622, 1014, 26.5);
			DrawGroundOutlineCircle(4642, 1018, 26.5);
			DrawGroundOutlineCircle(4670, 1022, 26.5);
			DrawGroundOutlineCircle(4702, 1020, 26.5);
			DrawGroundOutlineCircle(4724, 1014, 26.5);
			DrawGroundOutlineCircle(4758, 1104, 26.5);
			DrawGroundOutlineCircle(4784, 1114, 26.5);
			DrawGroundOutlineCircle(4818, 1116, 26.5);
			DrawGroundOutlineCircle(4688, 1392, 26.5);
			DrawGroundOutlineCircle(4720, 1390, 26.5);
			DrawGroundOutlineCircle(4754, 1406, 26.5);
			DrawGroundOutlineCircle(4780, 1414, 26.5);
			DrawGroundOutlineCircle(4820, 1412, 26.5);
			DrawGroundOutlineCircle(2618, 1226, 38);
			DrawGroundOutlineCircle(4718, 1400, 38);
			
			// body
			DrawGroundCircle(2580, 1256, 26.5);
			DrawGroundCircle(2604, 1238, 26.5);
			DrawGroundCircle(2624, 1226, 26.5);
			DrawGroundCircle(2658, 1226, 26.5);
			DrawGroundCircle(2692, 1226, 26.5);
			DrawGroundCircle(2462, 1504, 26.5);
			DrawGroundCircle(2494, 1498, 26.5);
			DrawGroundCircle(2530, 1502, 26.5);
			DrawGroundCircle(2558, 1506, 26.5);
			DrawGroundCircle(2592, 1500, 26.5);
			DrawGroundCircle(2400, 1596, 26.5);
			DrawGroundCircle(2430, 1584, 26.5);
			DrawGroundCircle(2460, 1578, 26.5);
			DrawGroundCircle(2492, 1582, 26.5);
			DrawGroundCircle(2606, 1608, 26.5);
			DrawGroundCircle(2634, 1618, 26.5);
			DrawGroundCircle(2670, 1614, 26.5);
			DrawGroundCircle(2688, 1610, 26.5);
			DrawGroundCircle(4588, 1046, 26.5);
			DrawGroundCircle(4620, 1040, 26.5);
			DrawGroundCircle(4622, 1014, 26.5);
			DrawGroundCircle(4642, 1018, 26.5);
			DrawGroundCircle(4670, 1022, 26.5);
			DrawGroundCircle(4702, 1020, 26.5);
			DrawGroundCircle(4724, 1014, 26.5);
			DrawGroundCircle(4758, 1104, 26.5);
			DrawGroundCircle(4784, 1114, 26.5);
			DrawGroundCircle(4818, 1116, 26.5);
			DrawGroundCircle(4688, 1392, 26.5);
			DrawGroundCircle(4720, 1390, 26.5);
			DrawGroundCircle(4754, 1406, 26.5);
			DrawGroundCircle(4780, 1414, 26.5);
			DrawGroundCircle(4820, 1412, 26.5);
			DrawGroundCircle(2618, 1226, 38);
			DrawGroundCircle(4718, 1400, 38);

			// start platform
			sGround.graphics.lineStyle(6, 0x9D8941);
			sGround.graphics.beginFill(0xCEB456);
			sGround.graphics.drawRect(3174, 1686, 675, 56);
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
			m.createGradientBox(1, 731, Math.PI / 2, 0, 1400);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public function DrawCaveRock(x1:Number, y1:Number, x2:Number, y2:Number, x3:Number, y3:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 953, Math.PI / 2, 0, 1147);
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
			return -25;
		}
		
		public override function GetMaxX():Number {
			return 45;
		}
		
		public override function GetMinY():Number {
			return -15;
		}
		
		public override function GetMaxY():Number {
			return 28;
		}
		
		public override function Init(e:Event):void {
			super.Init(e);
			if (!playingReplay && showTutorial && !LSOManager.IsChallengeDone(12) && !LSOManager.IsChallengeDone(13) && !LSOManager.IsChallengeDone(14)) ShowTutorialWindow(60 + Main.nextControllerType, World2ScreenX(16), World2ScreenY(1.5));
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
				sGround.x = World2ScreenX(-65.01);
				sGround.y = World2ScreenY(-23.77);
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
			var xVal:Number = obj1.GetBody().GetWorldCenter().x;
			var yVal:Number = obj1.GetBody().GetWorldCenter().y;
			if (xVal < -10 || xVal > 1 || yVal < 11.5 || yVal > 15) {
				return false;
			}
			
			xVal = obj2.GetBody().GetWorldCenter().x;
			yVal = obj2.GetBody().GetWorldCenter().y;
			if (xVal < -10 || xVal > 1 || yVal < 11.5 || yVal > 15) {
				return false;
			}
			
			xVal = obj3.GetBody().GetWorldCenter().x;
			yVal = obj3.GetBody().GetWorldCenter().y;
			if (xVal < -10 || xVal > 1 || yVal < 11.5 || yVal > 15) {
				return false;
			}
			
			xVal = obj4.GetBody().GetWorldCenter().x;
			yVal = obj4.GetBody().GetWorldCenter().y;
			if (xVal < -10 || xVal > 1 || yVal < 11.5 || yVal > 15) {
				return false;
			}
			
			xVal = obj5.GetBody().GetWorldCenter().x;
			yVal = obj5.GetBody().GetWorldCenter().y;
			if (xVal < -10 || xVal > 1 || yVal < 11.5 || yVal > 15) {
				return false;
			}
			
			xVal = obj6.GetBody().GetWorldCenter().x;
			yVal = obj6.GetBody().GetWorldCenter().y;
			if (xVal < -10 || xVal > 1 || yVal < 11.5 || yVal > 15) {
				return false;
			}
			
			return true;
		}
		
		public override function GetScore():int {
			return Math.max(10, 1000 - frameCounter / 4);
		}
	}
}