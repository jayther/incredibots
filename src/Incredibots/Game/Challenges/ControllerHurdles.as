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
	
	public class ControllerHurdles extends ControllerGame
	{
		private var sGround1:Sprite;
		private var sGround2:Sprite;
		private var sGround3:Sprite;
		private var sSky:Sky;
		
		public function ControllerHurdles()
		{
			draw.m_drawXOff = 0;
			draw.m_drawYOff = -160;
			
			sSky = new Sky(this);
			BuildBuildArea();
			
			var p:Part;
			p = new Rectangle(-6, 11, 84.5, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(78.5, 11.2, 38.5, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(117, 11, 49, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(78.5, 11, 78.5, 11.2, 79, 11.2);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Triangle(117, 11, 117, 11.2, 116.5, 11.2);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-6.26, 16.59, 5.6, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(168.51, 15.42, 4.4, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(46.3, -7.61, 1.63, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(44.8, -10.62, 2.5, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(59.42, -9.51, 2.8, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(65.36, -10.79, 4.47, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(52.19, -8.73, 5.59, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(48.2, -12.73, 2.5, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(48.2, -15.23, 17, 1, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(20.36, 8.5, 0.5, 2.5);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(37.93, 8.32, 0.5, 2.68);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(55.4, 8.2, 0.5, 2.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(72.98, 7.78, 0.5, 3.22);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(90.5, 7.85, 0.55, 3.35);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(107.98, 7.9, 0.68, 3.3);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(125.6, 7.95, 0.6, 3.05);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Rectangle(143.1, 7.95, 0.65, 3.05);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			
			sGround1 = new Sprite();
			sGround2 = new Sprite();
			sGround3 = new Sprite();
			
			// hurdles/cave walls
			sGround1.graphics.lineStyle(6, 0x889598, 1);
			sGround2.graphics.lineStyle(6, 0x889598, 1);
			sGround3.graphics.lineStyle(6, 0x889598, 1);
			m = new Matrix();
			m.createGradientBox(1, 1395, Math.PI / 2, 0, 1295);
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround3.graphics.beginGradientFill(GradientType.LINEAR, [0xB6C6CA, 0x9AA9AD], [1, 1], [0, 255], m);
			sGround2.graphics.moveTo(1682, 1333);
			sGround2.graphics.lineTo(1694, 1331);
			sGround2.graphics.lineTo(1708, 1336);
			sGround2.graphics.lineTo(1709, 1355);
			sGround2.graphics.lineTo(1705, 1362);
			sGround2.graphics.lineTo(1709, 1370);
			sGround2.graphics.lineTo(1706, 1400);
			sGround2.graphics.lineTo(1708, 1410);
			sGround2.graphics.lineTo(1705, 1423);
			sGround2.graphics.lineTo(1709, 1449);
			sGround2.graphics.lineTo(1710, 1469);
			sGround2.graphics.lineTo(1679, 1467);
			sGround2.graphics.lineTo(1684, 1442);
			sGround2.graphics.lineTo(1681, 1405);
			sGround2.graphics.lineTo(1685, 1398);
			sGround2.graphics.lineTo(1684, 1372);
			sGround2.graphics.lineTo(1681, 1363);
			sGround2.graphics.lineTo(1682, 1333);

			sGround2.graphics.moveTo(2548, 1325);
			sGround2.graphics.lineTo(2560, 1321);
			sGround2.graphics.lineTo(2573, 1324);
			sGround2.graphics.lineTo(2574, 1355);
			sGround2.graphics.lineTo(2570, 1379);
			sGround2.graphics.lineTo(2575, 1387);
			sGround2.graphics.lineTo(2575, 1414);
			sGround2.graphics.lineTo(2571, 1422);
			sGround2.graphics.lineTo(2572, 1447);
			sGround2.graphics.lineTo(2577, 1462);
			sGround2.graphics.lineTo(2549, 1463);
			sGround2.graphics.lineTo(2548, 1441);
			sGround2.graphics.lineTo(2552, 1427);
			sGround2.graphics.lineTo(2552, 1416);
			sGround2.graphics.lineTo(2549, 1414);
			sGround2.graphics.lineTo(2549, 1400);
			sGround2.graphics.lineTo(2552, 1395);
			sGround2.graphics.lineTo(2548, 1352);
			sGround2.graphics.lineTo(2548, 1325);

			sGround2.graphics.moveTo(3408, 1322);
			sGround2.graphics.lineTo(3419, 1322);
			sGround2.graphics.lineTo(3422, 1319);
			sGround2.graphics.lineTo(3436, 1320);
			sGround2.graphics.lineTo(3436, 1339);
			sGround2.graphics.lineTo(3434, 1355);
			sGround2.graphics.lineTo(3439, 1369);
			sGround2.graphics.lineTo(3439, 1398);
			sGround2.graphics.lineTo(3435, 1402);
			sGround2.graphics.lineTo(3435, 1410);
			sGround2.graphics.lineTo(3438, 1415);
			sGround2.graphics.lineTo(3438, 1444);
			sGround2.graphics.lineTo(3441, 1454);
			sGround2.graphics.lineTo(3440, 1468);
			sGround2.graphics.lineTo(3408, 1466);
			sGround2.graphics.lineTo(3405, 1443);
			sGround2.graphics.lineTo(3411, 1426);
			sGround2.graphics.lineTo(3410, 1381);
			sGround2.graphics.lineTo(3407, 1371);
			sGround2.graphics.lineTo(3406, 1353);
			sGround2.graphics.lineTo(3412, 1348);
			sGround2.graphics.lineTo(3411, 1342);
			sGround2.graphics.lineTo(3407, 1341);
			sGround2.graphics.lineTo(3408, 1322);

			sGround1.graphics.moveTo(4272, 1467);
			sGround1.graphics.lineTo(4273, 1429);
			sGround1.graphics.lineTo(4276, 1424);
			sGround1.graphics.lineTo(4275, 1392);
			sGround1.graphics.lineTo(4278, 1386);
			sGround1.graphics.lineTo(4273, 1353);
			sGround1.graphics.lineTo(4276, 1350);
			sGround1.graphics.lineTo(4273, 1343);
			sGround1.graphics.lineTo(4273, 1302);
			sGround1.graphics.lineTo(4279, 1297);
			sGround1.graphics.lineTo(4293, 1295);
			sGround1.graphics.lineTo(4299, 1299);
			sGround1.graphics.lineTo(4303, 1312);
			sGround1.graphics.lineTo(4301, 1341);
			sGround1.graphics.lineTo(4305, 1365);
			sGround1.graphics.lineTo(4305, 1384);
			sGround1.graphics.lineTo(4302, 1391);
			sGround1.graphics.lineTo(4302, 1416);
			sGround1.graphics.lineTo(4308, 1426);
			sGround1.graphics.lineTo(4307, 1433);
			sGround1.graphics.lineTo(4304, 1438);
			sGround1.graphics.lineTo(4308, 1445);
			sGround1.graphics.lineTo(4308, 1463);
			sGround1.graphics.lineTo(4576, 1463);
			sGround1.graphics.lineTo(4716, 1466);
			sGround1.graphics.lineTo(4884, 1462);
			sGround1.graphics.lineTo(4985, 1467);
			sGround1.graphics.lineTo(5082, 1463);
			sGround1.graphics.lineTo(5129, 1463);
			sGround1.graphics.lineTo(5129, 1457);
			sGround1.graphics.lineTo(5133, 1455);
			sGround1.graphics.lineTo(5133, 1446);
			sGround1.graphics.lineTo(5137, 1438);
			sGround1.graphics.lineTo(5136, 1416);
			sGround1.graphics.lineTo(5141, 1401);
			sGround1.graphics.lineTo(5134, 1376);
			sGround1.graphics.lineTo(5138, 1365);
			sGround1.graphics.lineTo(5136, 1352);
			sGround1.graphics.lineTo(5140, 1335);
			sGround1.graphics.lineTo(5137, 1310);
			sGround1.graphics.lineTo(5146, 1297);
			sGround1.graphics.lineTo(5154, 1297);
			sGround1.graphics.lineTo(5165, 1302);
			sGround1.graphics.lineTo(5169, 1323);
			sGround1.graphics.lineTo(5168, 1350);
			sGround1.graphics.lineTo(5173, 1361);
			sGround1.graphics.lineTo(5170, 1383);
			sGround1.graphics.lineTo(5171, 1407);
			sGround1.graphics.lineTo(5168, 1420);
			sGround1.graphics.lineTo(5168, 1430);
			sGround1.graphics.lineTo(5175, 1445);
			sGround1.graphics.lineTo(5182, 1464);
			sGround1.graphics.lineTo(5308, 1466);
			sGround1.graphics.lineTo(5414, 1469);
			sGround1.graphics.lineTo(5626, 1461);
			sGround1.graphics.lineTo(5678, 1464);
			sGround1.graphics.lineTo(5761, 1464);
			sGround1.graphics.lineTo(5809, 1467);
			sGround1.graphics.lineTo(5900, 1462);
			sGround1.graphics.lineTo(5998, 1465);
			sGround1.graphics.lineTo(6001, 1460);
			sGround1.graphics.lineTo(6001, 1441);
			sGround1.graphics.lineTo(5995, 1431);
			sGround1.graphics.lineTo(5993, 1398);
			sGround1.graphics.lineTo(5997, 1389);
			sGround1.graphics.lineTo(5990, 1369);
			sGround1.graphics.lineTo(6000, 1345);
			sGround1.graphics.lineTo(5999, 1320);
			sGround1.graphics.lineTo(6003, 1304);
			sGround1.graphics.lineTo(6014, 1301);
			sGround1.graphics.lineTo(6031, 1303);
			sGround1.graphics.lineTo(6038, 1329);
			sGround1.graphics.lineTo(6032, 1380);
			sGround1.graphics.lineTo(6036, 1387);
			sGround1.graphics.lineTo(6034, 1405);
			sGround1.graphics.lineTo(6041, 1420);
			sGround1.graphics.lineTo(6042, 1443);
			sGround1.graphics.lineTo(6037, 1455);
			sGround1.graphics.lineTo(6043, 1465);
			sGround1.graphics.lineTo(6031, 1467);
			sGround1.graphics.lineTo(6153, 1463);
			sGround1.graphics.lineTo(6195, 1463);
			sGround1.graphics.lineTo(6209, 1465);
			sGround1.graphics.lineTo(6292, 1462);
			sGround1.graphics.lineTo(6407, 1467);
			sGround1.graphics.lineTo(6429, 1463);
			sGround1.graphics.lineTo(6774, 1463);
			sGround1.graphics.lineTo(6774, 1676);
			sGround1.graphics.lineTo(7198, 1724);
			sGround1.graphics.lineTo(7296, 2190);
			sGround1.graphics.lineTo(7214, 2636);
			sGround1.graphics.lineTo(7036, 2659);
			sGround1.graphics.lineTo(6865, 2690);
			sGround1.graphics.lineTo(6784, 2596);
			sGround1.graphics.lineTo(6776, 2530);
			sGround1.graphics.lineTo(6721, 2447);
			sGround1.graphics.lineTo(6674, 2410);
			sGround1.graphics.lineTo(6636, 2371);
			sGround1.graphics.lineTo(6580, 2281);
			sGround1.graphics.lineTo(6484, 2220);
			sGround1.graphics.lineTo(6484, 2215);
			sGround1.graphics.lineTo(6478, 2208);
			sGround1.graphics.lineTo(6451, 2185);
			sGround1.graphics.lineTo(6425, 2173);
			sGround1.graphics.lineTo(6403, 2148);
			sGround1.graphics.lineTo(6380, 2140);
			sGround1.graphics.lineTo(6350, 2108);
			sGround1.graphics.lineTo(6238, 2058);
			sGround1.graphics.lineTo(6218, 2034);
			sGround1.graphics.lineTo(6165, 2021);
			sGround1.graphics.lineTo(6093, 1985);
			sGround1.graphics.lineTo(5938, 1960);
			sGround1.graphics.lineTo(5870, 1930);
			sGround1.graphics.lineTo(5776, 1922);
			sGround1.graphics.lineTo(5696, 1904);
			sGround1.graphics.lineTo(5573, 1894);
			sGround1.graphics.lineTo(5448, 1898);
			sGround1.graphics.lineTo(5302, 1918);
			sGround1.graphics.lineTo(5197, 1916);
			sGround1.graphics.lineTo(5059, 1946);
			sGround1.graphics.lineTo(5025, 1975);
			sGround1.graphics.lineTo(4956, 1999);
			sGround1.graphics.lineTo(4868, 2047);
			sGround1.graphics.lineTo(4813, 2082);
			sGround1.graphics.lineTo(4696, 2136);
			sGround1.graphics.lineTo(4640, 2176);
			sGround1.graphics.lineTo(4611, 2218);
			sGround1.graphics.lineTo(4519, 2281);
			sGround1.graphics.lineTo(4436, 2331);
			sGround1.graphics.lineTo(4308, 2466);
			sGround1.graphics.lineTo(4247, 2594);
			sGround1.graphics.lineTo(4138, 2628);
			sGround1.graphics.lineTo(4088, 2380);
			sGround1.graphics.lineTo(4212, 1704);
			sGround1.graphics.lineTo(4308, 1702);
			sGround1.graphics.lineTo(4308, 1470);
			sGround1.graphics.lineTo(4272, 1467);

			sGround3.graphics.moveTo(6864, 1312);
			sGround3.graphics.lineTo(6872, 1304);
			sGround3.graphics.lineTo(6879, 1306);
			sGround3.graphics.lineTo(6884, 1300);
			sGround3.graphics.lineTo(6895, 1302);
			sGround3.graphics.lineTo(6904, 1336);
			sGround3.graphics.lineTo(6898, 1347);
			sGround3.graphics.lineTo(6896, 1362);
			sGround3.graphics.lineTo(6903, 1384);
			sGround3.graphics.lineTo(6899, 1395);
			sGround3.graphics.lineTo(6903, 1407);
			sGround3.graphics.lineTo(6905, 1441);
			sGround3.graphics.lineTo(6900, 1452);
			sGround3.graphics.lineTo(6902, 1468);
			sGround3.graphics.lineTo(6862, 1468);
			sGround3.graphics.lineTo(6861, 1458);
			sGround3.graphics.lineTo(6869, 1453);
			sGround3.graphics.lineTo(6866, 1414);
			sGround3.graphics.lineTo(6872, 1409);
			sGround3.graphics.lineTo(6864, 1391);
			sGround3.graphics.lineTo(6866, 1371);
			sGround3.graphics.lineTo(6870, 1366);
			sGround3.graphics.lineTo(6866, 1360);
			sGround3.graphics.lineTo(6866, 1330);
			sGround3.graphics.lineTo(6864, 1312);

			sGround3.graphics.moveTo(7721, 1320);
			sGround3.graphics.lineTo(7728, 1306);
			sGround3.graphics.lineTo(7743, 1300);
			sGround3.graphics.lineTo(7760, 1305);
			sGround3.graphics.lineTo(7765, 1317);
			sGround3.graphics.lineTo(7760, 1327);
			sGround3.graphics.lineTo(7767, 1341);
			sGround3.graphics.lineTo(7765, 1358);
			sGround3.graphics.lineTo(7771, 1367);
			sGround3.graphics.lineTo(7773, 1382);
			sGround3.graphics.lineTo(7768, 1394);
			sGround3.graphics.lineTo(7763, 1399);
			sGround3.graphics.lineTo(7770, 1406);
			sGround3.graphics.lineTo(7770, 1434);
			sGround3.graphics.lineTo(7761, 1450);
			sGround3.graphics.lineTo(7765, 1466);
			sGround3.graphics.lineTo(7719, 1470);
			sGround3.graphics.lineTo(7718, 1449);
			sGround3.graphics.lineTo(7727, 1439);
			sGround3.graphics.lineTo(7725, 1425);
			sGround3.graphics.lineTo(7728, 1418);
			sGround3.graphics.lineTo(7726, 1400);
			sGround3.graphics.lineTo(7732, 1382);
			sGround3.graphics.lineTo(7730, 1366);
			sGround3.graphics.lineTo(7734, 1345);
			sGround3.graphics.lineTo(7721, 1320);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround1.graphics.lineStyle(0, 0, 0);
			sGround2.graphics.lineStyle(0, 0, 0);
			sGround3.graphics.lineStyle(0, 0, 0);
			
			// cave rocks
			DrawCaveRock(3929, 1727, 4064, 1665, 4028, 1851);
			DrawCaveRock(4105, 1772, 4051, 1883, 4152, 1935);
			DrawCaveRock(4217, 1687, 4235, 1808, 4315, 1712);
			DrawCaveRock(4446, 1911, 4608, 1688, 4679, 1877);
			DrawCaveRock(4547, 2081, 4541, 2171, 4638, 2108);
			DrawCaveRock(4790, 1553, 5036, 1540, 4940, 1619);
			DrawCaveRock(4863, 1757, 4825, 1849, 4942, 1851);
			DrawCaveRock(5022, 1917, 5150, 1813, 5263, 1864);
			DrawCaveRock(5296, 1546, 5446, 1549, 5335, 1702);
			DrawCaveRock(5511, 1828, 5571, 1711, 5634, 1856);
			DrawCaveRock(5697, 1605, 5737, 1541, 5760, 1595);
			DrawCaveRock(5813, 1616, 5812, 1685, 5882, 1655);
			DrawCaveRock(6047, 1608, 6144, 1634, 6065, 1726);
			DrawCaveRock(6063, 1895, 6208, 1855, 6170, 1966);
			DrawCaveRock(6326, 1726, 6489, 1504, 6557, 1692);
			DrawCaveRock(6325, 1872, 6380, 1835, 6379, 1888);
			DrawCaveRock(6399, 2075, 6468, 2014, 6474, 2127);
			DrawCaveRock(6742, 2231, 6905, 2006, 6973, 2197);
			DrawCaveRock(6709, 2327, 6781, 2370, 6751, 2420);
			DrawCaveRock(1692, 1363, 1704, 1367, 1696, 1381);
			DrawCaveRock(1687, 1419, 1689, 1434, 1700, 1434);
			DrawCaveRock(2554, 1378, 2556, 1395, 2567, 1394);
			DrawCaveRock(2567, 1427, 2558, 1439, 2568, 1446);
			DrawCaveRock(3411, 1372, 3424, 1377, 3413, 1389);
			DrawCaveRock(3434, 1421, 3425, 1433, 3434, 1440);
			DrawCaveRock(4277, 1320, 4288, 1320, 4278, 1335);
			DrawCaveRock(4300, 1361, 4300, 1381, 4291, 1374);
			DrawCaveRock(4280, 1430, 4278, 1441, 4293, 1435);
			DrawCaveRock(5148, 1324, 5163, 1315, 5165, 1335);
			DrawCaveRock(5143, 1373, 5141, 1385, 5157, 1378);
			DrawCaveRock(5163, 1432, 5150, 1451, 5169, 1453);
			DrawCaveRock(6004, 1328, 6015, 1328, 6005, 1342);
			DrawCaveRock(6028, 1356, 6028, 1376, 6018, 1369);
			DrawCaveRock(6027, 1412, 6020, 1428, 6036, 1430);
			DrawCaveRock(6894, 1317, 6898, 1331, 6882, 1330);
			DrawCaveRock(6868, 1387, 6882, 1388, 6874, 1403);
			DrawCaveRock(6891, 1433, 6901, 1442, 6886, 1443);
			DrawCaveRock(7746, 1339, 7758, 1333, 7761, 1343);
			DrawCaveRock(7754, 1385, 7734, 1390, 7742, 1400);
			DrawCaveRock(7762, 1410, 7751, 1426, 7762, 1435);
			
			// bg layer 2
			// outlines
			sGround2.graphics.beginFill(0x007A47);
			sGround3.graphics.beginFill(0x007A47);
			sGround3.graphics.drawCircle(9043, 1950, 129);
			sGround2.graphics.drawCircle(2005, 3026, 144);
			sGround3.graphics.drawCircle(8434, 2130, 144);
			sGround2.graphics.drawCircle(2183, 2604, 281);
			sGround3.graphics.drawCircle(7913, 3037, 281);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x007A47);
			sGround3.graphics.beginFill(0x007A47);
			sGround3.graphics.drawCircle(8757, 2082, 281);
			sGround2.graphics.drawCircle(2290, 3076, 195);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x007A47);
			sGround3.graphics.beginFill(0x007A47);
			sGround3.graphics.drawCircle(8876, 2211, 281);
			sGround2.graphics.drawCircle(1907, 2737, 231);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x007A47);
			sGround2.graphics.drawCircle(2336, 2812, 291);
			sGround2.graphics.endFill();
			
			// body
			sGround2.graphics.beginFill(0x36AE66);
			sGround3.graphics.beginFill(0x36AE66);
			sGround3.graphics.drawCircle(9043, 1950, 123);
			sGround2.graphics.drawCircle(2005, 3026, 138);
			sGround3.graphics.drawCircle(8434, 2130, 138);
			sGround2.graphics.drawCircle(2183, 2604, 275);
			sGround3.graphics.drawCircle(7913, 3037, 275);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x36AE66);
			sGround3.graphics.beginFill(0x36AE66);
			sGround3.graphics.drawCircle(8757, 2082, 275);
			sGround2.graphics.drawCircle(2290, 3076, 189);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x36AE66);
			sGround3.graphics.beginFill(0x36AE66);
			sGround3.graphics.drawCircle(8876, 2211, 275);
			sGround2.graphics.drawCircle(1907, 2737, 225);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x36AE66);
			sGround2.graphics.drawCircle(2336, 2812, 285);
			sGround2.graphics.endFill();
			
			// bg layer 1
			// outlines
			sGround1.graphics.beginFill(0x00862C);
			sGround2.graphics.beginFill(0x00862C);
			sGround3.graphics.beginFill(0x00862C);
			sGround2.graphics.drawCircle(3537, 612, 144);
			sGround1.graphics.drawCircle(6314, 3122, 144);
			sGround3.graphics.drawCircle(8559, 1897, 167);
			sGround3.graphics.drawCircle(8574, 2361, 167);
			sGround2.graphics.drawCircle(2945, 3401, 167);
			sGround2.graphics.drawCircle(1121, 2475, 167);
			sGround1.graphics.drawCircle(5366, 3868, 195);
			sGround3.graphics.drawCircle(7653, 2940, 195);
			sGround2.graphics.drawCircle(689, 2012, 226);
			sGround2.graphics.drawCircle(1750, 2412, 258);
			sGround3.graphics.drawCircle(7793, 2307, 309);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround1.graphics.beginFill(0x00862C);
			sGround2.graphics.beginFill(0x00862C);
			sGround3.graphics.beginFill(0x00862C);
			sGround2.graphics.drawCircle(3705, 724, 144);
			sGround1.graphics.drawCircle(6151, 3065, 167);
			sGround2.graphics.drawCircle(1409, 2619, 195);
			sGround2.graphics.drawCircle(2703, 3194, 258);
			sGround3.graphics.drawCircle(7941, 2635, 258);
			sGround2.graphics.drawCircle(788, 2380, 281);
			sGround2.graphics.drawCircle(3236, 3307, 281);
			sGround3.graphics.drawCircle(8177, 2060, 309);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x00862C);
			sGround3.graphics.beginFill(0x00862C);
			sGround2.graphics.drawCircle(3787, 564, 144);
			sGround2.graphics.drawCircle(1212, 2220, 281);
			sGround3.graphics.drawCircle(8169, 2300, 309);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x00862C);
			sGround3.graphics.beginFill(0x00862C);
			sGround2.graphics.drawCircle(1444, 2220, 281);
			sGround3.graphics.drawCircle(8385, 2714, 309);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			
			// body
			sGround1.graphics.beginFill(0x3EBA50);
			sGround2.graphics.beginFill(0x3EBA50);
			sGround3.graphics.beginFill(0x3EBA50);
			sGround2.graphics.drawCircle(3537, 612, 138);
			sGround1.graphics.drawCircle(6314, 3122, 138);
			sGround3.graphics.drawCircle(8559, 1897, 161);
			sGround3.graphics.drawCircle(8574, 2361, 161);
			sGround2.graphics.drawCircle(2945, 3401, 161);
			sGround2.graphics.drawCircle(1121, 2475, 161);
			sGround1.graphics.drawCircle(5366, 3868, 189);
			sGround3.graphics.drawCircle(7653, 2940, 189);
			sGround2.graphics.drawCircle(689, 2012, 220);
			sGround2.graphics.drawCircle(1750, 2412, 252);
			sGround3.graphics.drawCircle(7793, 2307, 303);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround1.graphics.beginFill(0x3EBA50);
			sGround2.graphics.beginFill(0x3EBA50);
			sGround3.graphics.beginFill(0x3EBA50);
			sGround2.graphics.drawCircle(3705, 724, 138);
			sGround1.graphics.drawCircle(6151, 3065, 161);
			sGround2.graphics.drawCircle(1409, 2619, 189);
			sGround2.graphics.drawCircle(2703, 3194, 252);
			sGround3.graphics.drawCircle(7941, 2635, 252);
			sGround2.graphics.drawCircle(788, 2380, 275);
			sGround2.graphics.drawCircle(3236, 3307, 275);
			sGround3.graphics.drawCircle(8177, 2060, 303);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x3EBA50);
			sGround3.graphics.beginFill(0x3EBA50);
			sGround2.graphics.drawCircle(3787, 564, 138);
			sGround2.graphics.drawCircle(1212, 2220, 275);
			sGround3.graphics.drawCircle(8169, 2300, 303);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			sGround2.graphics.beginFill(0x3EBA50);
			sGround3.graphics.beginFill(0x3EBA50);
			sGround2.graphics.drawCircle(1444, 2220, 275);
			sGround3.graphics.drawCircle(8385, 2714, 303);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();

			// main ground
			// outlines
			sGround3.graphics.beginFill(0x2DA12E);
			sGround3.graphics.drawRect(6466, 1453, 2517, 347);
			sGround3.graphics.endFill();
			sGround3.graphics.beginFill(0x2DA12E);
			sGround3.graphics.drawRect(6774, 1773, 1144, 347);
			sGround3.graphics.endFill();
			sGround3.graphics.beginFill(0x2DA12E);
			sGround3.graphics.drawRect(6940, 2077, 770, 347);
			sGround3.graphics.endFill();
			sGround1.graphics.beginFill(0x2DA12E);
			sGround3.graphics.beginFill(0x2DA12E);
			sGround3.graphics.drawRect(6988, 2348, 594, 347);
			sGround1.graphics.drawRect(4655, 3451, 1097, 332);
			sGround1.graphics.endFill();
			sGround3.graphics.endFill();
			sGround1.graphics.beginFill(0x2DA12E);
			sGround2.graphics.beginFill(0x2DA12E);
			sGround1.graphics.drawRect(5798, 2695, 589, 204);
			sGround2.graphics.drawRect(3048, 161, 877, 204);
			sGround2.graphics.drawRect(349, 1452, 4206, 420);
			sGround2.graphics.drawRect(1749, 1919, 2532, 220);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround2.graphics.beginFill(0x2DA12E);
			sGround2.graphics.drawRect(2189, 2095, 2019, 420);
			sGround2.graphics.endFill();
			sGround2.graphics.beginFill(0x2DA12E);
			sGround2.graphics.drawRect(2541, 2478, 1459, 477);
			sGround2.graphics.endFill();
			sGround2.graphics.beginFill(0x2DA12E);
			sGround2.graphics.drawRect(2901, 2733, 875, 477);
			sGround2.graphics.drawRect(1085, 1816, 3300, 173);
			sGround2.graphics.endFill();
			DrawGroundOutlineCircle(1386, 1864, 80);
			DrawGroundOutlineCircle(2882, 458, 80);
			DrawGroundOutlineCircle(1199, 1863, 104);
			DrawGroundOutlineCircle(5821, 2911, 104);
			DrawGroundOutlineCircle(5861, 2801, 104);
			DrawGroundOutlineCircle(6359, 1457, 104);
			DrawGroundOutlineCircle(4439, 1461, 104);
			DrawGroundOutlineCircle(5439, 3637, 104);
			DrawGroundOutlineCircle(5566, 3656, 104);
			DrawGroundOutlineCircle(2762, 267, 123);
			DrawGroundOutlineCircle(2932, 165, 123);
			DrawGroundOutlineCircle(3274, 3033, 123);
			DrawGroundOutlineCircle(4736, 3643, 123);
			DrawGroundOutlineCircle(3470, 307, 138);
			DrawGroundOutlineCircle(1496, 1927, 148);
			DrawGroundOutlineCircle(2153, 2299, 138);
			DrawGroundOutlineCircle(4345, 1751, 138);
			DrawGroundOutlineCircle(5959, 2785, 138);
			DrawGroundOutlineCircle(8305, 1633, 138);
			DrawGroundOutlineCircle(567, 1608, 161);
			DrawGroundOutlineCircle(4343, 1520, 161);
			DrawGroundOutlineCircle(5623, 2700, 161);
			DrawGroundOutlineCircle(6621, 1784, 161);
			DrawGroundOutlineCircle(7413, 2208, 161);
			DrawGroundOutlineCircle(8525, 1593, 161);
			DrawGroundOutlineCircle(5143, 3624, 161);
			DrawGroundOutlineCircle(5592, 3456, 161);
			DrawGroundOutlineCircle(4132, 1825, 189);
			DrawGroundOutlineCircle(2444, 2670, 189);
			DrawGroundOutlineCircle(3436, 3142, 189);
			DrawGroundOutlineCircle(4476, 3454, 189);
			DrawGroundOutlineCircle(4900, 3732, 189);
			DrawGroundOutlineCircle(6770, 2558, 189);
			DrawGroundOutlineCircle(6906, 2232, 189);
			DrawGroundOutlineCircle(7348, 2494, 189);
			DrawGroundOutlineCircle(7571, 1921, 189);
			DrawGroundOutlineCircle(3680, 162, 220);
			DrawGroundOutlineCircle(790, 1733, 220);
			DrawGroundOutlineCircle(2350, 2310, 220);
			DrawGroundOutlineCircle(4006, 2709, 220);
			DrawGroundOutlineCircle(6153, 2695, 220);
			DrawGroundOutlineCircle(6452, 1486, 220);
			DrawGroundOutlineCircle(8760, 1456, 220);
			DrawGroundOutlineCircle(3868, 1949, 252);
			DrawGroundOutlineCircle(2977, 208, 275);
			DrawGroundOutlineCircle(97, 1456, 275);
			DrawGroundOutlineCircle(1739, 1926, 275);
			DrawGroundOutlineCircle(3563, 2702, 275);
			DrawGroundOutlineCircle(3819, 2374, 275);
			DrawGroundOutlineCircle(6777, 1798, 275);
			DrawGroundOutlineCircle(7809, 1568, 275);
			DrawGroundOutlineCircle(6931, 2648, 303);
			DrawGroundOutlineCircle(2749, 2762, 303);
			
			// body
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 3948, Math.PI / 2, 0, 162);
			sGround3.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround3.graphics.drawRect(6472, 1459, 2505, 335);
			sGround3.graphics.endFill();
			sGround3.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround3.graphics.drawRect(6780, 1779, 1132, 335);
			sGround3.graphics.endFill();
			sGround3.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround3.graphics.drawRect(6946, 2083, 758, 335);
			sGround3.graphics.endFill();
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround3.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround3.graphics.drawRect(6994, 2354, 582, 335);
			sGround1.graphics.drawRect(4661, 3457, 1085, 320);
			sGround1.graphics.endFill();
			sGround3.graphics.endFill();
			sGround1.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround1.graphics.drawRect(5804, 2701, 577, 192);
			sGround2.graphics.drawRect(3054, 167, 865, 192);
			sGround2.graphics.drawRect(355, 1458, 4194, 408);
			sGround2.graphics.drawRect(1755, 1925, 2520, 208);
			sGround1.graphics.endFill();
			sGround2.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(2195, 2101, 2007, 408);
			sGround2.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(2547, 2484, 1447, 465);
			sGround2.graphics.endFill();
			sGround2.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround2.graphics.drawRect(2907, 2739, 863, 465);
			sGround2.graphics.drawRect(1091, 1822, 3288, 161);
			sGround2.graphics.endFill();
			DrawGroundCircle(1386, 1864, 80);
			DrawGroundCircle(2882, 458, 80);
			DrawGroundCircle(1199, 1863, 104);
			DrawGroundCircle(5821, 2911, 104);
			DrawGroundCircle(5861, 2801, 104);
			DrawGroundCircle(6359, 1457, 104);
			DrawGroundCircle(4439, 1461, 104);
			DrawGroundCircle(5439, 3637, 104);
			DrawGroundCircle(5566, 3656, 104);
			DrawGroundCircle(2762, 267, 123);
			DrawGroundCircle(2932, 165, 123);
			DrawGroundCircle(3274, 3033, 123);
			DrawGroundCircle(4736, 3643, 123);
			DrawGroundCircle(3470, 307, 138);
			DrawGroundCircle(1496, 1927, 148);
			DrawGroundCircle(2153, 2299, 138);
			DrawGroundCircle(4345, 1751, 138);
			DrawGroundCircle(5959, 2785, 138);
			DrawGroundCircle(8305, 1633, 138);
			DrawGroundCircle(567, 1608, 161);
			DrawGroundCircle(4343, 1520, 161);
			DrawGroundCircle(5623, 2700, 161);
			DrawGroundCircle(6621, 1784, 161);
			DrawGroundCircle(7413, 2208, 161);
			DrawGroundCircle(8525, 1593, 161);
			DrawGroundCircle(5143, 3624, 161);
			DrawGroundCircle(5592, 3456, 161);
			DrawGroundCircle(4132, 1825, 189);
			DrawGroundCircle(2444, 2670, 189);
			DrawGroundCircle(3436, 3142, 189);
			DrawGroundCircle(4476, 3454, 189);
			DrawGroundCircle(4900, 3732, 189);
			DrawGroundCircle(6770, 2558, 189);
			DrawGroundCircle(6906, 2232, 189);
			DrawGroundCircle(7348, 2494, 189);
			DrawGroundCircle(7571, 1921, 189);
			DrawGroundCircle(3680, 162, 220);
			DrawGroundCircle(790, 1733, 220);
			DrawGroundCircle(2350, 2310, 220);
			DrawGroundCircle(4006, 2709, 220);
			DrawGroundCircle(6153, 2695, 220);
			DrawGroundCircle(6452, 1486, 220);
			DrawGroundCircle(8760, 1456, 220);
			DrawGroundCircle(3868, 1949, 252);
			DrawGroundCircle(2977, 208, 275);
			DrawGroundCircle(97, 1456, 275);
			DrawGroundCircle(1739, 1926, 275);
			DrawGroundCircle(3563, 2702, 275);
			DrawGroundCircle(3819, 2374, 275);
			DrawGroundCircle(6777, 1798, 275);
			DrawGroundCircle(7809, 1568, 275);
			DrawGroundCircle(6931, 2648, 303);
			DrawGroundCircle(2749, 2762, 303);
			
			// rocks
			DrawRock(0, 452, 1520, 35);
			DrawRock(1, 588, 1616, 35);
			DrawRock(1, 916, 1744, 35);
			DrawRock(2, 1484, 1496, 35);
			DrawRock(0, 2154, 1670, 35);
			DrawRock(0, 2612, 2192, 35);
			DrawRock(2, 2746, 1567, 35);
			DrawRock(0, 3090, 1864, 35);
			DrawRock(2, 3426, 1558, 35);
			DrawRock(1, 3767, 1488, 35);
			DrawRock(1, 4242, 1816, 35);
			DrawRock(0, 4458, 1616, 35);
			DrawRock(2, 6560, 1504, 35);
			DrawRock(0, 6704, 1584, 35);
			DrawRock(2, 7160, 1728, 35);
			DrawRock(2, 7450, 2160, 35);
			DrawRock(1, 7522, 1504, 35);
			DrawRock(1, 8034, 1710, 35);
			DrawRock(2, 8848, 1584, 35);
			DrawRock(0, 2898, 344, 35);
			DrawRock(0, 3722, 218, 35);
			DrawRock(2, 3586, 3142, 35);
			DrawRock(1, 4562, 3584, 35);
			DrawRock(0, 4970, 3680, 35);
			DrawRock(2, 5306, 3510, 35);
			DrawRock(0, 6216, 2752, 35);
			DrawRock(0, 6272, 2870, 35);
			DrawRock(1, 6425, 2814, 35);
			DrawRock(1, 3250, 309, 43.5);
			DrawRock(1, 2282, 1521, 43.5);
			DrawRock(0, 3972, 2145, 43.5);
			DrawRock(2, 4788, 3527, 43.5);
			DrawRock(2, 5467, 3676, 43.5);
			DrawRock(0, 5920, 2733, 43.5);
			DrawRock(1, 6994, 1763, 43.5);
			DrawRock(2, 8978, 1673, 43.5);
			DrawRock(0, 1624, 1643, 52);
			DrawRock(1, 1560, 1890, 52);
			DrawRock(1, 5062, 3513, 52);
			DrawRock(0, 8286, 1587, 52);
			DrawRock(2, 3004, 191, 69);
			DrawRock(2, 3490, 326, 69);
			DrawRock(2, 1844, 1548, 69);
			DrawRock(1, 2636, 1740, 69);
			DrawRock(1, 3764, 1748, 69);
			DrawRock(0, 5732, 2812, 69);
			DrawRock(1, 5994, 2883, 69);
			DrawRock(0, 7018, 1532, 69);
			DrawRock(1, 8394, 1644, 69);
			DrawRock(0, 3062, 465, 86);
			DrawRock(1, 350, 1671, 86);
			DrawRock(1, 1086, 1567, 86);
			DrawRock(2, 2158, 2057, 86);
			DrawRock(1, 2950, 2185, 86);
			DrawRock(0, 3334, 2512, 86);
			DrawRock(2, 5014, 3823, 86);
			DrawRock(0, 5608, 3545, 86);
			DrawRock(0, 7172, 1955, 86);
			DrawRock(2, 7837, 1850, 86);
			DrawRock(2, 3812, 344, 106);
			DrawRock(2, 3468, 1856, 106);
			DrawRock(0, 4014, 2742, 106);
			DrawRock(1, 7004, 2342, 106);
			DrawRock(1, 7588, 1702, 106);
			DrawRock(0, 7176, 2802, 137.5);
			DrawRock(2, 2818, 2738, 137.5);
			
			// start and end platforms
			sGround2.graphics.lineStyle(6, 0x9D8941);
			sGround3.graphics.lineStyle(6, 0x9D8941);
			sGround2.graphics.beginFill(0xCEB456);
			sGround3.graphics.beginFill(0xCEB456);
			sGround2.graphics.drawRect(728, 1455, 685, 56);
			sGround3.graphics.drawRect(8052, 1455, 685, 56);
			sGround2.graphics.endFill();
			sGround3.graphics.endFill();
			
			sGround1.cacheAsBitmap = true;
			sGround2.cacheAsBitmap = true;
			sGround3.cacheAsBitmap = true;
			addChild(sGround1);
			addChild(sGround2);
			addChild(sGround3);
		}
		
		public function DrawGroundOutlineCircle(xPos:Number, yPos:Number, radius:Number):void {
			var sGround:Sprite = (xPos < 4450 ? sGround2 : (xPos < 6300 ? sGround1 : sGround3));
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius + 6);
			sGround.graphics.endFill();
		}
		
		public function DrawGroundCircle(xPos:Number, yPos:Number, radius:Number):void {
			var sGround:Sprite = (xPos < 4450 ? sGround2 : (xPos < 6300 ? sGround1 : sGround3));
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 3948, Math.PI / 2, 0, 162);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x6BD354, 0x54BA3D], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public function DrawCaveRock(x1:Number, y1:Number, x2:Number, y2:Number, x3:Number, y3:Number):void {
			var sGround:Sprite = (x1 < 4200 ? sGround2 : (x1 < 6500 ? sGround1 : sGround3));
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 1105, Math.PI / 2, 0, 1315);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0xAAB9BD, 0x95A1A5], [1, 1], [0, 255], m);
			sGround.graphics.moveTo(x1, y1);
			sGround.graphics.lineTo(x2, y2);
			sGround.graphics.lineTo(x3, y3);
			sGround.graphics.lineTo(x1, y1);
			sGround.graphics.endFill();
		}
		
		public function DrawRock(type:int, xPos:Number, yPos:Number, radius:Number):void {
			var sGround:Sprite = (xPos < 4500 ? sGround2 : (xPos < 6500 ? sGround1 : sGround3));
			sGround.graphics.lineStyle(6, 0x6BB05A);
			var m:Matrix = new Matrix();
			m.createGradientBox(radius * 2, radius * 2, Math.PI / 2, xPos, yPos);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, (type == 0 ? [0x8EDB82, 0x7FBF72] : (type == 1 ? [0x80D970, 0x6DBE5D] : [0x70C160, 0x63AB52])), [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
			sGround.graphics.endFill();
		}
		
		public override function GetMinX():Number {
			return -23;
		}
		
		public override function GetMaxX():Number {
			return 182;
		}
		
		public override function GetMinY():Number {
			return -20;
		}
		
		public override function GetMaxY():Number {
			return 68;
		}
		
		public override function Init(e:Event):void {
			super.Init(e);
			if (!playingReplay && showTutorial && !LSOManager.IsChallengeDone(6) && !LSOManager.IsChallengeDone(7) && !LSOManager.IsChallengeDone(8)) ShowTutorialWindow(60 + Main.nextControllerType, World2ScreenX(16), World2ScreenY(1));
			showTutorial = true;
		}
		
		public override function Update():void {
			super.Update();
			sSky.Update(hasZoomed, hasPanned);
			
			if (hasZoomed) {
				sGround1.width = World2ScreenX(65.22) - World2ScreenX(0);
				sGround1.scaleY = sGround1.scaleX;
				sGround2.scaleX = sGround1.scaleX;
				sGround2.scaleY = sGround2.scaleX;
				sGround3.scaleX = sGround1.scaleX;
				sGround3.scaleY = sGround3.scaleX;
			}
			if (hasZoomed || hasPanned) {
				sGround2.visible = (World2ScreenX(82) > 0);
				sGround1.visible = (World2ScreenX(130) > 0 && World2ScreenX(70) < 800);
				sGround3.visible = (World2ScreenX(114) < 800);
				if (sGround1.visible) {
					sGround1.x = World2ScreenX(-13.8);
					sGround1.y = World2ScreenY(-18.55);
				}
				if (sGround2.visible) {
					sGround2.x = World2ScreenX(-13.8);
					sGround2.y = World2ScreenY(-18.55);
				}
				if (sGround3.visible) {
					sGround3.x = World2ScreenX(-13.8);
					sGround3.y = World2ScreenY(-18.55);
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
			if (simStarted) {
				var robotCenter:ShapePart = FindCenterOfRobot();
				return (robotCenter && robotCenter.GetBody().GetWorldCenter().x > 152);
			} else {
				return false;
			}
		}
		
		public override function GetScore():int {
			return Math.max(10, 1000 - frameCounter / 4);
		}
	}
}