package Parts
{
	import Box2D.Dynamics.*;
	import Box2D.Dynamics.Joints.*;
	
	import General.Util;
	
	public class FixedJoint extends JointPart
	{
		public function FixedJoint(p1:ShapePart, p2:ShapePart, x:Number, y:Number)
		{
			super(p1, p2);
			anchorX = x;
			anchorY = y;
			type = "FixedJoint";
		}
		
		public override function Init(world:b2World, body:b2Body = null):void {
			if (isInitted || !part1.isInitted || !part2.isInitted) return;
			super.Init(world);
		}
		
		public override function MakeCopy(p1:ShapePart, p2:ShapePart):JointPart {
			return new FixedJoint(p1, p2, anchorX, anchorY);
		}
		
		public override function Update():void {
		
		}
		
		public override function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			return (Util.GetDist(anchorX, anchorY, xVal, yVal) < 0.18 * 30 / scale)
		}
		
		public override function KeyInput(key:int, up:Boolean):void {
			// do nothing
		}
		
		public override function GetCreditCost():int {
			return 75;
		}
		
		public override function ToString():String {
			return "FixedJoint: " + super.ToString();
		}
	}
}