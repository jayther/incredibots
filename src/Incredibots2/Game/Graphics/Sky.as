package Game.Graphics
{
	import Box2D.Common.Math.b2Vec2;
	
	import Game.*;
	
	import General.Util;
	
	import flash.display.*;
	import flash.geom.Matrix;
	
	import mx.core.BitmapAsset;

	public class Sky
	{
		private static const topColours:Array    = [0x43B0F7, 0x171717, 0x292935, 0x22243C, 0xBE4A3C /*0xDD8163*/ /*0xC2603C*/, /*0x58ACB4*/ /*0x5072BC*/ 0x4790EC];
		private static const bottomColours:Array = [0x8ACEF7, 0x353738, 0x48475F, 0x40457E, 0xEB7A76 /*0xEDAD8D*/ /*0xD7A354*/, /*0xE47B4C*/ /*0xE1A64C*/ 0xEC8D66];
		
		private var cont:Controller;
		private var skyType:int;
		private var numClouds:int;
		private var sky:Sprite;
		private var sClouds:Array = new Array();
		private var cloudPositions:Array = new Array();
		private var cloudVelocities:Array = new Array();
		private var starRadii:Array = new Array();
		
		public var lastCloudIndex:int;
		
		public function Sky(contr:Controller, type:int, r:int = 0, g:int = 0, b:int = 0)
		{
			cont = contr;
			skyType = type;
			
			sky = new Sprite();
			var m:Matrix = new Matrix();
			m.createGradientBox(800, 600, Math.PI / 2);
			sky.graphics.beginGradientFill(GradientType.LINEAR, (type == SandboxSettings.BACKGROUND_SOLID_COLOUR ? [Util.HexColour(r, g, b), Util.HexColour(r, g, b)] : [topColours[type], bottomColours[type]]), [1, 1], [0, 255], m);
			sky.graphics.drawRect(0, 0, 800, 600);
			cont.addChild(sky);
			lastCloudIndex = cont.getChildIndex(sky);
			
			numClouds = 0;
			if (type == 0) {
				numClouds = Math.min((cont.GetMaxX() - cont.GetMinX()) / 10.0, 15);
				for (var i:int = 0; i < numClouds; i++) {
					var cloud:BitmapAsset;
					var rand:int = Math.random() * 10;
					if (rand == 0) cloud = new Resource.cCloud0();
					if (rand == 1) cloud = new Resource.cCloud1();
					if (rand == 2) cloud = new Resource.cCloud2();
					if (rand == 3) cloud = new Resource.cCloud3();
					if (rand == 4) cloud = new Resource.cCloud4();
					if (rand == 5) cloud = new Resource.cCloud5();
					if (rand == 6) cloud = new Resource.cCloud6();
					if (rand == 7) cloud = new Resource.cCloud7();
					if (rand == 8) cloud = new Resource.cCloud8();
					if (rand >= 9) cloud = new Resource.cCloud9();
					cloud.smoothing = true;
					cont.addChild(cloud);
					lastCloudIndex = cont.getChildIndex(cloud);
					sClouds.push(cloud);
					cloudPositions.push(new b2Vec2(Util.RangedRandom(cont.GetMinX() - 5, cont.GetMaxX() + 5), Util.RangedRandom(-15, 6)));
					cloudVelocities.push(3 * Math.random() / 120.0 + 1.0 / 120.0);
				}
			} else if (type == 1) {
				var worldSize:Number = cont.GetMaxX() - cont.GetMinX() + 10;
				if (cont is ControllerMainMenu) worldSize *= 1.5;
				numClouds = (cont.GetMaxX() - cont.GetMinX()) * 10;
				var stars:Sprite = new Sprite();
				stars.graphics.beginFill(0xAEC9DA);
				stars.graphics.drawCircle(0, 0, 1);
				stars.graphics.drawCircle(worldSize * 90, 0, 1);
				stars.graphics.drawCircle(0, worldSize * 90, 1);
				stars.graphics.drawCircle(worldSize * 90, worldSize * 90, 1);
				stars.graphics.endFill();
				for (i = 0; i < numClouds; i++) {
					cloudPositions.push(Util.Vector(Util.RangedRandom(0, worldSize * 90), Util.RangedRandom(0, worldSize * 90)));
					cloudVelocities.push(0);
					starRadii.push(cont is ControllerMainMenu ? Util.RangedRandom(3, 8) : Util.RangedRandom(2, 6));
					stars.graphics.beginFill(0xAEC9DA);
					stars.graphics.drawCircle(cloudPositions[i].x, cloudPositions[i].y, starRadii[i]);
					stars.graphics.endFill();
				}
				cont.addChild(stars);
				lastCloudIndex = cont.getChildIndex(stars);
				sClouds.push(stars);
			}
			Update(true, true);
		}
		
		public function Update(hasZoomed:Boolean, hasPanned:Boolean):void {
			if (hasZoomed) {
				if (skyType == 0) {
					for (var i:int = 0; i < numClouds; i++) {
						sClouds[i].width = sClouds[i].measuredWidth * cont.GetPhysScale() / 90;
						sClouds[i].height = sClouds[i].measuredHeight * cont.GetPhysScale() / 90;
					}
				} else if (skyType == 1) {
					sClouds[0].width = cont.World2ScreenX(cont.GetMaxX() + 5) - cont.World2ScreenX(cont.GetMinX() - 5);
					sClouds[0].height = sClouds[0].width;
				}
			}
			if (skyType == 0) {
				for (i = 0; i < numClouds; i++) {
					if (!cont.IsPaused()) {
						cloudPositions[i].x -= cloudVelocities[i];
						if (cloudPositions[i].x < cont.GetMinX() - 5) cloudPositions[i].x = cont.GetMaxX() + 5;
					}
					if (!cont.IsPaused() || hasPanned || hasZoomed) {
						sClouds[i].x = cont.World2ScreenX(cloudPositions[i].x) - sClouds[i].width / 2;
						sClouds[i].y = cont.World2ScreenY(cloudPositions[i].y) - sClouds[i].height / 2;
					}
				}
			} else if (skyType == 1) {
				if (!cont.IsPaused() || hasPanned || hasZoomed) {
					sClouds[0].x = cont.World2ScreenX(cont.GetMinX() - 5);
					sClouds[0].y = cont.World2ScreenY(cont.GetMinY() - 5);
				}
			}
		}
		
		public function Delete():void {
			cont.removeChild(sky);
			if (skyType == 0) {
				for (var i:int = 0; i < numClouds; i++) {
					cont.removeChild(sClouds[i]);
				}
			} else if (skyType == 1) {
				cont.removeChild(sClouds[0]);
			}
		}
	}
}