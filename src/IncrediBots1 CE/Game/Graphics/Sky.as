package Game.Graphics
{
	import Box2D.Common.Math.b2Vec2;
	
	import Game.Controller;
	import Game.ControllerMainMenu;
	
	import General.Util;
	
	import flash.display.*;
	import flash.geom.Matrix;
	
	import mx.core.BitmapAsset;

	public class Sky
	{
		private var cont:Controller;
		private var numClouds:int;
		private var sClouds:Array = new Array();
		private var cloudPositions:Array = new Array();
		private var cloudVelocities:Array = new Array();
		
		public function Sky(contr:Controller)
		{
			cont = contr;
			
			var sky:Sprite = new Sprite();
			var m:Matrix = new Matrix();
			m.createGradientBox(800, 600, Math.PI / 2);
			sky.graphics.beginGradientFill(GradientType.LINEAR, [0x43B0F7, 0x8ACEF7], [1, 1], [0, 255], m);
			sky.graphics.drawRect(0, 0, 800, 600);
			cont.addChild(sky);
			
			numClouds = Math.min((cont.GetMaxX() - cont.GetMinX()) / 10.0, 15);
			if (cont is ControllerMainMenu) numClouds = 3;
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
				sClouds.push(cloud);
				cloudPositions.push(new b2Vec2(Util.RangedRandom(cont.GetMinX() - 5, cont.GetMaxX() + 5), (cont is ControllerMainMenu ? Util.RangedRandom(2, 10) : Util.RangedRandom(-15, 6))));
				cloudVelocities.push(3 * Math.random() / 120.0 + 1.0 / 120.0);
			}
			Update(true, true);
		}
		
		public function Update(hasZoomed:Boolean, hasPanned:Boolean):void {
			for (var i:int = 0; i < numClouds; i++) {
				if (hasZoomed) {
					sClouds[i].width = sClouds[i].measuredWidth * cont.GetPhysScale() / 90;
					sClouds[i].height = sClouds[i].measuredHeight * cont.GetPhysScale() / 90;
				}
				if (!cont.IsPaused()) {
					cloudPositions[i].x -= cloudVelocities[i];
					if (cloudPositions[i].x < cont.GetMinX() - 5) cloudPositions[i].x = cont.GetMaxX() + 5;
				}
				if (!cont.IsPaused() || hasPanned || hasZoomed) {
					sClouds[i].x = cont.World2ScreenX(cloudPositions[i].x) - sClouds[i].width / 2;
					sClouds[i].y = cont.World2ScreenY(cloudPositions[i].y) - sClouds[i].height / 2;
				}
			}
		}
	}
}