package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Dynamics.*;
	
	import General.Util;
	
	import flash.errors.IllegalOperationError;
	
	public class ShapePart extends Part
	{
		public var centerX:Number;
		public var centerY:Number;
		public var density:Number;
		public var angle:Number;
		public var collide:Boolean = true;
		public var isCameraFocus:Boolean = false;
		public var m_collisionGroup:int = int.MIN_VALUE;
		public var highlightForJoint:Boolean = false;
		public var isBullet:Boolean = false;
		public var red:int;
		public var green:int;
		public var blue:int;
		public var opacity:int;
		public var outline:Boolean;
		protected var m_body:b2Body = null;
		protected var m_shape:b2Shape = null;
		protected var m_joints:Array;
		protected var m_thrusters:Array;
		
		public static const MIN_DENSITY:Number = 1.0;
		public static const MAX_DENSITY:Number = 25.0;
		
		public function ShapePart(x:Number, y:Number)
		{
			centerX = x;
			centerY = y;
			density = 15.0;
			angle = 0;
			red = 253;
			green = 136;
			blue = 92;
			opacity = 255;
			outline = true;
			m_joints = new Array();
			m_thrusters = new Array();
		}
		
		public function GetBody():b2Body {
			return m_body;
		}
		
		public function SetBody(body:b2Body):void {
			m_body = body;
		}
		
		public function GetShape():b2Shape {
			return m_shape;
		}
		
		public function SetShape(shape:b2Shape):void {
			m_shape = shape;
		}
		
		public function AddJoint(j:JointPart):void {
			m_joints.push(j);
		}
		
		public function AddThrusters(t:Thrusters):void {
			m_thrusters.push(t);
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
		
		public virtual function MakeCopy():ShapePart {
			throw new IllegalOperationError("abstract function ShapePart.MakeCopy() called");
		}
		
		public function HeavierThan(other:ShapePart):Boolean {
			return (m_body.GetMass() > other.GetBody().GetMass());
		}
		
		public function GetMass():Number {
			if (m_body) return m_body.GetMass();
			return GetArea() * (density + 5.0) / 10.0;
		}
		
		public virtual function GetArea():Number {
			throw new IllegalOperationError("abstract function ShapePart.GetArea() called");
		}
		
		public override function UnInit(world:b2World):void {
			if (!isInitted) return;
			super.UnInit(world);
			if (m_body) {
				if (!m_body.m_userData || !m_body.m_userData.deleted) {
					world.DestroyBody(m_body);
					if (!m_body.m_userData) m_body.m_userData = new Object();
					m_body.m_userData.deleted = true;
				}
				m_body = null;
			}
		}
		
		public override function Update():void {
			// do nothing
		}
		
		public override function KeyInput(key:int, up:Boolean):void {
			// do nothing
		}
		
		public function SetCollisionGroup(grp:int):void {
			if (!checkedCollisionGroup) {
				checkedCollisionGroup = true;
				m_collisionGroup = grp;
				for (var i:int = 0; i < m_joints.length; i++) {
					if (m_joints[i].isEnabled) {
						m_joints[i].GetOtherPart(this).SetCollisionGroup(grp);
					}
				}
			}
		}
		
		public function GetActiveJoints():Array {
			return m_joints.filter(IsEnabled);
		}
		
		public function GetActiveThrusters():Array {
			return m_thrusters.filter(IsEnabled);
		}
		
		public function WillBeStatic(shapeList:Array = null):Boolean {
			if (isStatic) return true;
			if (shapeList == null) shapeList = new Array();
			shapeList.push(this);
			for (var i:int = 0; i < m_joints.length; i++) {
				if (m_joints[i] is FixedJoint) {
					var otherShape:ShapePart = m_joints[i].GetOtherPart(this);
					if (!Util.ObjectInArray(otherShape, shapeList) && otherShape.WillBeStatic(shapeList)) return true;
				}
			}
			return false;
		}
		
		public override function GetAttachedParts(partList:Array = null):Array {
			if (partList == null) partList = new Array();
			partList.push(this);
			
			for (var i:int = 0; i < m_joints.length; i++) {
				if (m_joints[i].isEnabled) {
					var alreadyThere:Boolean = false;
					for (var j:int = 0; j < partList.length; j++) {
						if (m_joints[i] == partList[j]) alreadyThere = true;
					}
					
					if (!alreadyThere) partList.concat(m_joints[i].GetAttachedParts(partList));
				}
			}
			
			for (i = 0; i < m_thrusters.length; i++) {
				if (m_thrusters[i].isEnabled) {
					alreadyThere = false;
					for (j = 0; j < partList.length; j++) {
						if (m_thrusters[i] == partList[j]) alreadyThere = true;
					}
					
					if (!alreadyThere) partList.concat(m_thrusters[i].GetAttachedParts(partList));
				}
			}
					
			return partList;
		}
		
		public virtual override function ToString():String {
			return "centerX=" + centerX + ", " + "centerY=" + centerY + ", " + "density=" + density + ", " + "angle=" + angle + ", " + "collide=" + collide + ", " + super.ToString();
		}
	}
}