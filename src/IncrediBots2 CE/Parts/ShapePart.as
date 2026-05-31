package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	
	import Game.ControllerGame;
	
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
		public var terrain:Boolean;
		public var undragable:Boolean;
		protected var m_body:b2Body = null;
		protected var m_shape:b2Shape = null;
		protected var m_joints:Array;
		protected var m_thrusters:Array;
		
		public function ShapePart(x:Number, y:Number)
		{
			centerX = x;
			centerY = y;
			if (ControllerGame.minDensity > 15.0) {
				density = ControllerGame.minDensity;
			} else if (ControllerGame.maxDensity < 15.0) {
				density = ControllerGame.maxDensity;
			} else {
				density = 15.0;
			}
			angle = 0;
			red = ControllerGame.defaultR;
			green = ControllerGame.defaultG;
			blue = ControllerGame.defaultB;
			opacity = ControllerGame.defaultO;
			outline = true;
			terrain = false;
			undragable = false;
			m_joints = new Array();
			m_thrusters = new Array();
		}
		
		public function GetBody():b2Body {
			return m_body;
		}
		
		public function GetShape():b2Shape {
			return m_shape;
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
		
		public override function Update(world:b2World):void {
			// do nothing
		}
		
		public override function KeyInput(key:int, up:Boolean, replay:Boolean):void {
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
		
		public static function GetOutlineVertices(verts:Array, numVerts:int, thickness:Number):Array {
			var newVerts:Array = new Array();
			if (numVerts == 3) {
				var center:b2Vec2 = Util.Vector((verts[0].x + verts[1].x + verts[2].x) / 3, (verts[0].y + verts[1].y + verts[2].y) / 3);
				var length1:Number = Util.GetDist(verts[0].x, verts[0].y, verts[1].x, verts[1].y);
				var length2:Number = Util.GetDist(verts[0].x, verts[0].y, verts[2].x, verts[2].y);
				var length3:Number = Util.GetDist(verts[1].x, verts[1].y, verts[2].x, verts[2].y);
				var avgLength:Number = (length1 + length2 + length3) / 3;
				var a1:Number = Util.NormalizeAngle(Math.acos((length1 * length1 + length2 * length2 - length3 * length3) / (2 * length1 * length2)));
				var a2:Number = Util.NormalizeAngle(Math.acos((length1 * length1 + length3 * length3 - length2 * length2) / (2 * length1 * length3)));
				var a3:Number = Util.NormalizeAngle(Math.acos((length2 * length2 + length3 * length3 - length1 * length1) / (2 * length2 * length3)));
				var minAngle:Number = Math.min(a1, a2, a3) * 180 / Math.PI;
				var angleFactor:Number = (minAngle < 30 ? 30 / minAngle : 1)
				var scaleFactor:Number = 1 + 2.5 * thickness / avgLength * angleFactor;
				newVerts.push(Util.Vector(center.x + (verts[0].x - center.x) * scaleFactor, center.y + (verts[0].y - center.y) * scaleFactor));
				newVerts.push(Util.Vector(center.x + (verts[1].x - center.x) * scaleFactor, center.y + (verts[1].y - center.y) * scaleFactor));
				newVerts.push(Util.Vector(center.x + (verts[2].x - center.x) * scaleFactor, center.y + (verts[2].y - center.y) * scaleFactor));
			} else {
				for (var i:int = 0; i < numVerts; i++) {
					var prev:b2Vec2 = (i == 0 ? verts[numVerts - 1] : verts[i - 1]);
					var cur:b2Vec2 = verts[i];
					var next:b2Vec2 = (i == numVerts - 1 ? verts[0] : verts[i + 1]);
					var angle1:Number = Math.atan2(prev.y - cur.y, prev.x - cur.x);
					var angle2:Number = Math.atan2(next.y - cur.y, next.x - cur.x);
					var bisectorAngle:Number = Util.NormalizeAngle((angle1 + angle2) / 2 + (Math.max(angle1, angle2) - Math.min(angle1, angle2) < Math.PI ? Math.PI : 0));
					newVerts.push(Util.Vector(cur.x + Math.cos(bisectorAngle) * thickness * 1.1, cur.y + Math.sin(bisectorAngle) * thickness * 1.1));
				}
			}
			
			return newVerts;
		}
		
		public virtual function equals(other:ShapePart):Boolean {
			return (isStatic == other.isStatic && NumbersEqual(centerX, other.centerX) && NumbersEqual(centerY, other.centerY) && NumbersEqual(density, other.density) && NumbersEqual(angle, other.angle) && collide == other.collide && red == other.red && green == other.green && blue == other.blue && opacity == other.opacity && outline == other.outline && terrain == other.terrain && undragable == other.undragable);
		}
		
		public function NumbersEqual(n1:Number, n2:Number):Boolean {
			return (Math.abs(n1 - n2) < 0.0001);
		}
		
		public virtual override function ToString():String {
			return "centerX=" + centerX + ", " + "centerY=" + centerY + ", " + "density=" + density + ", " + "angle=" + angle + ", " + "collide=" + collide + ", " + super.ToString();
		}
	}
}