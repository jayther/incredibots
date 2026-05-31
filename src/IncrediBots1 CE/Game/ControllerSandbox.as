package Game
{
	import Box2D.Collision.b2AABB;
	
	import Game.Graphics.*;
	
	import Parts.*;
	
	import flash.display.*;
	import flash.events.MouseEvent;
	import flash.geom.Matrix;

	public class ControllerSandbox extends ControllerGame
	{
		protected var sGround:Sprite;
		private var sSky:Sky;
		
		public function ControllerSandbox()
		{
			sSky = new Sky(this);

			var p:Part;
			p = new Rectangle(-100, 12, 200, 7.6, false);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(-99.7, 15.8, 3.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			p = new Circle(99.7, 15.8, 3.8);
			p.isStatic = true;
			p.isEditable = false;
			allParts.push(p);
			
			sGround = new Sprite();
			
			DrawGroundOutlineCircle(0, 0, 150);
			DrawGroundOutlineCircle(8000, 0, 150);
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawRect(144, -6, 8012, 312);
			sGround.graphics.endFill();
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 100, Math.PI / 2, 0, 0);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x65CD4E, 0x5AC043], [1, 1], [0, 255], m);
			sGround.graphics.drawRect(150, 0, 8000, 300);
			sGround.graphics.endFill();
			DrawGroundCircle(0, 0, 150);
			DrawGroundCircle(8000, 0, 150);
			
			DrawRock(0, 169, 200, 40);
			DrawRock(0, 318, 44, 48);
			DrawRock(2, 795, 195, 28);
			DrawRock(0, 1110, 120, 40);
			DrawRock(2, 1440, 121, 69);
			DrawRock(0, 1762, 68, 57);
			DrawRock(1, 2082, 11, 68);
			DrawRock(0, 2395, 192, 51);
			DrawRock(0, 2727, 152, 39);
			DrawRock(0, 3032, 74, 61);
			DrawRock(1, 3196, 18, 46);
			DrawRock(0, 3527, 197, 28);
			DrawRock(0, 3842, 168, 18);
			DrawRock(1, 4003, 108, 23);
			DrawRock(2, 4325, 47, 68);
			DrawRock(0, 4641, 109, 50);
			DrawRock(1, 4806, 164, 27);
			DrawRock(2, 5110, 138, 16);
			DrawRock(2, 5287, 199, 45);
			DrawRock(2, 5447, 40, 68);
			DrawRock(1, 5605, 142, 22);
			DrawRock(2, 5769, 173, 54);
			DrawRock(0, 6075, 169, 15);
			DrawRock(1, 6401, 24, 41);
			DrawRock(0, 6569, 86, 59);
			DrawRock(0, 6885, 74, 29);
			DrawRock(2, 7200, 153, 15);
			DrawRock(0, 7354, 121, 32);
			DrawRock(2, 7722, 89, 61);
			DrawRock(1, 7946, 66, 19);
			
			addChild(sGround);
		}
		
		public override function GetMinX():Number {
			return -120;
		}
		
		public override function GetMaxX():Number {
			return 220;
		}
		
		public override function GetMinY():Number {
			return -100;
		}
		
		public override function GetMaxY():Number {
			return 100;
		}
		
		public function DrawGroundOutlineCircle(xPos:Number, yPos:Number, radius:Number):void {
			sGround.graphics.beginFill(0x2DA12E);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius + 6);
			sGround.graphics.endFill();
		}
		
		public function DrawGroundCircle(xPos:Number, yPos:Number, radius:Number):void {
			var m:Matrix = new Matrix();
			m.createGradientBox(1, 100, Math.PI / 2, 0, 0);
			sGround.graphics.beginGradientFill(GradientType.LINEAR, [0x65CD4E, 0x5AC043], [1, 1], [0, 255], m);
			sGround.graphics.drawCircle(xPos + radius, yPos + radius, radius);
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
		
		public override function Update():void {
			super.Update();
			sSky.Update(hasZoomed, hasPanned);
			
			if (hasZoomed) {
				sGround.width = World2ScreenX(207.2) - World2ScreenX(0);
				sGround.scaleY = sGround.scaleX;
			}
			if (hasZoomed || hasPanned) {
				sGround.x = World2ScreenX(-103.44);
				sGround.y = World2ScreenY(12.06);
			}
			hasPanned = false;
			hasZoomed = false;
		}
		
		protected override function GetBuildingArea():b2AABB {
			var area:b2AABB = new b2AABB();
			area.lowerBound.Set(-1000, -1000);
			area.upperBound.Set(1000, 1000);
			return area;
		}
		
		protected override function ChallengeOver():Boolean {
			return false;
		}
		
		public override function GetScore():int {
			return 10000;
		}
		
		public override function submitButton(e:MouseEvent):void {
			if (m_scoreWindow && m_scoreWindow.visible) m_scoreWindow.ShowFader();
			ShowDisabledDialog();
		}
	}
}