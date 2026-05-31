package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	
	import General.Util;
	
	public class Circle extends ShapePart
	{
		public var radius:Number;
		
		public var initRadius:Number;
		
		public static const MIN_RADIUS:Number = 0.1;
		public static const MAX_RADIUS:Number = 5.0;
		
		public function Circle(x:Number, y:Number, rad:Number, checkLimits:Boolean = true)
		{
			super(x, y);
			
			if (checkLimits) {
				if (rad < MIN_RADIUS) rad = MIN_RADIUS;
				if (rad > MAX_RADIUS) rad = MAX_RADIUS;
			}

			radius = rad;
			type = "Circle";
		}
		
		public override function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			return (Util.GetDist(centerX, centerY, xVal, yVal) <= radius);
		}
		
		public override function GetArea():Number {
			return Math.PI * radius * radius;
		}
		
		public override function MakeCopy():ShapePart {
			var circ:Circle = new Circle(centerX, centerY, radius);
			circ.density = density;
			circ.angle = angle;
			circ.collide = collide;
			circ.isStatic = isStatic;
			circ.red = red;
			circ.green = green;
			circ.blue = blue;
			circ.opacity = opacity;
			circ.outline = outline;
			circ.terrain = terrain;
			circ.undragable = undragable;
			return circ;
		}
		
		public override function Init(world:b2World, body:b2Body = null):void {
			if (isInitted) return;
			super.Init(world);
			
			var circ:b2CircleDef = new b2CircleDef();
			circ.radius = radius;
			circ.friction = 0.4;
			circ.restitution = 0.3;
			
			//CE PROBLEM
			//circ.density = (Math.max(1, Math.min(30, density)) + 5.0) / 10.0;
			
			//CE FIX
			circ.density = (density + 5.0) / 10.0;
			
			if (m_collisionGroup != int.MIN_VALUE) circ.filter.groupIndex = m_collisionGroup;
			
			var bodyStatic:Boolean = false;
			
			if (body) {
				circ.localPosition = new b2Vec2(centerX - body.GetPosition().x, centerY - body.GetPosition().y);
				m_body = body;
				bodyStatic = body.IsStatic();
			} else {
				var bd:b2BodyDef = new b2BodyDef();
				bd.position.Set(centerX, centerY);
				if (isEditable) {
					var hasJoints:Boolean = false;
					for (var j:int = 0; j < m_joints.length; j++) {
						if (m_joints[j].isEnabled) {
							hasJoints = true;
							break;
						}
					}
					if (!hasJoints) bd.isBullet = true;
				}
				if (isBullet) bd.isBullet = true;
				m_body = world.CreateBody(bd);
			}
			circ.userData = new Object();
			circ.userData.collide = collide;
			circ.userData.editable = isEditable;
			circ.userData.red = red;
			circ.userData.green = green;
			circ.userData.blue = blue;
			circ.userData.outline = outline;
			circ.userData.terrain = terrain;
			circ.userData.undragable = undragable;
			circ.userData.isPiston = -1;
			circ.userData.isSandbox = isSandbox;
			m_shape = m_body.CreateShape(circ);
			if (isStatic || bodyStatic) m_body.SetMass(new b2MassData());
			else m_body.SetMassFromShapes();
			
			for (var i:int = 0; i < m_joints.length; i++) {
				if (m_joints[i].isEnabled && m_joints[i] is FixedJoint) {
					var connectedPart:ShapePart = m_joints[i].GetOtherPart(this);
					if (connectedPart.isEnabled) connectedPart.Init(world, m_body);
				}
			}
		}
		
		public override function IntersectsBox(boxX:Number, boxY:Number, boxW:Number, boxH:Number):Boolean {
			if (centerX >= boxX && centerX <= boxX + boxW && centerY >= boxY && centerY <= boxY + boxH) {
				return true;
			}
			if (centerX >= boxX && centerX <= boxX + boxW) {
				if (Math.abs(boxY - centerY) <= radius) return true;
				if (Math.abs(boxY + boxH - centerY) <= radius) return true;
			}
			if (centerY >= boxY && centerY <= boxY + boxH) {
				if (Math.abs(boxX - centerX) <= radius) return true;
				if (Math.abs(boxX + boxW - centerX) <= radius) return true;
			}
			if (Util.GetDist(centerX, centerY, boxX, boxY) < radius) return true;
			if (Util.GetDist(centerX, centerY, boxX + boxW, boxY) < radius) return true;
			if (Util.GetDist(centerX, centerY, boxX + boxW, boxY + boxH) < radius) return true;
			if (Util.GetDist(centerX, centerY, boxX, boxY + boxH) < radius) return true;
			
			return false;
		}
		
		public override function PrepareForResizing():void {
			initRadius = radius;
		}
		
		public override function equals(other:ShapePart):Boolean {
			return (other is Circle && NumbersEqual(radius, (other as Circle).radius) && super.equals(other));
		}
		
		public override function ToString():String {
			return "Circle: radius=" + radius + ", " + super.ToString();
		}
	}
}