package Parts
{
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	import Box2D.Dynamics.Joints.*;
	
	import Game.ControllerGame;
	
	import General.Util;
	
	public class Thrusters extends Part
	{
		public var shape:ShapePart;
		public var centerX:Number;
		public var centerY:Number;
		public var strength:Number;
		public var angle:Number;
		public var thrustKey:int;
		public var autoOn:Boolean;
		
		public var isBalloon:Boolean = false;
		public var shapeIndex:int = -1;
		private var isKeyDown:Boolean = false;
		private var relativeThrusterPos:b2Vec2;
		
		public function Thrusters(p1:ShapePart, x:Number, y:Number)
		{
			shape = p1;
			centerX = x;
			centerY = y;
			type = "Thrusters";
			if (ControllerGame.maxThrusterStrength < 15.0) {
				strength = ControllerGame.maxThrusterStrength;
			} else {
				strength = 15.0;
			}
			angle = -Math.PI / 2;
			thrustKey = 38;
			autoOn = false;
			shape.AddThrusters(this);
		}

		public function MakeCopy(p:ShapePart):Thrusters {
			var t:Thrusters = new Thrusters(p, centerX, centerY);
			t.strength = strength;
			t.autoOn = autoOn;
			t.thrustKey = thrustKey;
			t.angle = angle;
			return t;
		}
		
		public override function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			return (Util.GetDist(centerX, centerY, xVal, yVal) < 0.25 * 30 / scale)
		}
		
		public override function Init(world:b2World, body:b2Body = null):void {
			if (isInitted || !shape.isInitted) return;
			super.Init(world);
			isKeyDown = false;
			relativeThrusterPos = Util.Vector(centerX, centerY);
			relativeThrusterPos.Subtract(shape.GetBody().GetPosition());
		}
		
		public override function KeyInput(key:int, up:Boolean, replay:Boolean):void {
			if (key == thrustKey) isKeyDown = !up;
		}
		
		public override function Update(world:b2World):void {
			if (isInitted && (isKeyDown || autoOn)) {
				var forceAngle:Number = angle + shape.GetBody().GetAngle();
				if (isBalloon) forceAngle = -Math.PI / 2;
				
				//CE PROBLEM
				//var forceStrength:Number = 10 + Math.max(1, Math.min(30, strength)) * Math.max(1, Math.min(30, strength)) * 10;
				
				//CE FIX
				var forceStrength:Number = 10 + strength * strength * 10;
				
				var forceVector:b2Vec2 = Util.Vector(Math.cos(forceAngle) * forceStrength, Math.sin(forceAngle) * forceStrength);
				var positionVector:b2Vec2 = shape.GetBody().GetWorldPoint(relativeThrusterPos);
				shape.GetBody().ApplyForce(forceVector, positionVector);
			}
		}
		
		public override function Move(xVal:Number, yVal:Number):void {
			centerX = xVal;
			centerY = yVal;
		}
		
		public override function RotateAround(xVal:Number, yVal:Number, curAngle:Number):void {
			var dist:Number = Util.GetDist(centerX, centerY, xVal, yVal);
			var absoluteAngle:Number = rotateAngle + curAngle;
			Move(xVal + dist * Math.cos(absoluteAngle), yVal + dist * Math.sin(absoluteAngle));
			angle = curAngle + rotateOrientation;
		}
		
		public override function GetAttachedParts(partList:Array = null):Array {
			if (partList == null) partList = new Array();
			partList.push(this);
			
			var shapeThere:Boolean = false;
			for (var i:int = 0; i < partList.length; i++) {
				if (shape == partList[i]) shapeThere = true;
			}
			if (!shapeThere) partList.concat(shape.GetAttachedParts(partList));
			
			return partList;
		}
		
		public override function IntersectsBox(boxX:Number, boxY:Number, boxW:Number, boxH:Number):Boolean {
			return (centerX >= boxX && centerX <= boxX + boxW && centerY >= boxY && centerY <= boxY + boxH);
		}
		
		public override function PrepareForResizing():void {
			
		}

		public override function ToString():String {
			return "Thrusters: x=" + centerX + ", y=" + centerY + ", strength=" + strength + ", " + super.ToString();
		}
	}
}