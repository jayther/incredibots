package Parts
{
	import Box2D.Dynamics.Joints.b2Joint;
	import Box2D.Dynamics.b2World;
	
	import General.Util;
	
	import flash.errors.IllegalOperationError;
	
	public class JointPart extends Part
	{
		public var part1:ShapePart;
		public var part2:ShapePart;
		public var part1Index:int = -1;
		public var part2Index:int = -1;
		public var anchorX:Number;
		public var anchorY:Number;
		protected var m_joint:b2Joint = null;
		
		public function JointPart(p1:ShapePart, p2:ShapePart)
		{
			part1 = p1;
			part2 = p2;
			part1.AddJoint(this);
			part2.AddJoint(this);
		}

		public function GetJoint():b2Joint {
			return m_joint;
		}
		
		public function GetOtherPart(p:ShapePart):ShapePart {
			if (p == part1) return part2;
			if (p == part2) return part1;
			return null;
		}
		
		public override function UnInit(world:b2World):void {
			if (!isInitted) return;
			super.UnInit(world);
			m_joint = null;
		}
		
		public override function Move(xVal:Number, yVal:Number):void {
			anchorX = xVal;
			anchorY = yVal;
		}
		
		public override function RotateAround(xVal:Number, yVal:Number, curAngle:Number):void {
			var dist:Number = Util.GetDist(anchorX, anchorY, xVal, yVal);
			var absoluteAngle:Number = rotateAngle + curAngle;
			Move(xVal + dist * Math.cos(absoluteAngle), yVal + dist * Math.sin(absoluteAngle));
		}
		
		public virtual function MakeCopy(p1:ShapePart, p2:ShapePart):JointPart {
			throw new IllegalOperationError("abstract function JointPart.MakeCopy() called");
		}
		
		public override function GetAttachedParts(partList:Array = null):Array {
			if (partList == null) partList = new Array();
			partList.push(this);
			
			var part1There:Boolean = false;
			var part2There:Boolean = false;
			for (var i:int = 0; i < partList.length; i++) {
				if (part1 == partList[i]) part1There = true;
				if (part2 == partList[i]) part2There = true;
			}
			if (!part1There) partList.concat(part1.GetAttachedParts(partList));
			if (!part2There) partList.concat(part2.GetAttachedParts(partList));
			
			return partList;
		}
		
		public override function IntersectsBox(boxX:Number, boxY:Number, boxW:Number, boxH:Number):Boolean {
			return (anchorX >= boxX && anchorX <= boxX + boxW && anchorY >= boxY && anchorY <= boxY + boxH);
		}
		
		public override function PrepareForResizing():void {
			
		}
		
		public virtual override function ToString():String {
			return "anchorX=" + anchorX + ", " + "anchorY=" + anchorY + ", " + super.ToString();
		}
	}
}