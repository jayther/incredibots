package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	
	import Game.*;
	
	import General.Util;
	
	public class Cannon extends ShapePart
	{
		public var x:Number;
		public var y:Number;
		public var w:Number;
		public var fireKey:int;
		public var strength:int;

		private var createCannonball:Boolean = false;
		public var initW:Number;
		private var relativeCannonPos:b2Vec2;
		
		public var cannonballs:Array = new Array();
		private var cannonballCounters:Array = new Array();
		
		public static const MIN_WIDTH:Number = 0.5;
		public static const MAX_WIDTH:Number = 10.0;
		
		public function Cannon(nx:Number, ny:Number, nw:Number, checkLimits:Boolean = true)
		{
			var rotated:Boolean = false;
			if (checkLimits) {
				if (nw < 0) {
					nx += Math.max(-MAX_WIDTH, nw);
					ny += Math.max(-MAX_WIDTH / 2, nw / 2);
					nw = -nw;
					rotated = true;
				}
				if (nw < MIN_WIDTH) nw = MIN_WIDTH;
				if (nw > MAX_WIDTH) nw = MAX_WIDTH;
			}
			
			x = nx;
			y = ny;
			w = nw;
			
			fireKey = 40;
			strength = 15;
			
			super(x + w / 2, y + w / 4);
			if (rotated) angle = Math.PI;
			type = "Cannon";
		}
		
		public override function GetArea():Number {
			return w * w / 2;
		}
		
		public override function Move(xVal:Number, yVal:Number):void {
			x = xVal - w / 2;
			y = yVal - w / 4;
			super.Move(xVal, yVal);
		}
		
		public function GetVertices():Array {
			var verts:Array = new Array(4);
			verts[0] = new b2Vec2(x, y);
			verts[1] = new b2Vec2(x + w, y);
			verts[2] = new b2Vec2(x + w, y + w / 2);
			verts[3] = new b2Vec2(x, y + w / 2);
			var dist:Number = Math.sqrt(5 * w * w / 16);
			for (var i:int = 0; i < 4; i++) {
				var vertAngle:Number = Math.atan2((verts[i] as b2Vec2).y - centerY, (verts[i] as b2Vec2).x - centerX);
				vertAngle = Util.NormalizeAngle(angle + vertAngle);
				verts[i].x = centerX + dist * Math.cos(vertAngle);
				verts[i].y = centerY + dist * Math.sin(vertAngle);
			}
			return verts;
		}
		
		public function GetSpawnPoint():b2Vec2 {
			return Util.Vector(centerX + Math.cos(angle) * 2 * w / 3, centerY + Math.sin(angle) * 2 * w / 3);
		}
		
		public override function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			var allOnRightSide:Boolean = true;
			var verts:Array = GetVertices();
			for (var i:int = 0; i < 4; i++) {
				var slope:Number;
				if (verts[(i + 1) % 4].x == verts[i].x) {
					if (verts[(i + 1) % 4].y >= verts[i].y) {
						slope = 100000000;
					} else {
						slope = -100000000;
					}
				} else {
					slope = (verts[(i + 1) % 4].y - verts[i].y) / (verts[(i + 1) % 4].x - verts[i].x);
				}
				var val1:Number = yVal - verts[i].y - slope * (xVal - verts[i].x);
				var val2:Number = verts[(i + 2) % 4].y - verts[i].y - slope * (verts[(i + 2) % 4].x - verts[i].x);
				if ((val1 < 0 && val2 > 0) || (val1 > 0 && val2 < 0)) allOnRightSide = false;
			}
			return allOnRightSide;
		}
		
		public override function MakeCopy():ShapePart {
			var c:Cannon = new Cannon(x, y, w);
			c.density = density;
			c.angle = angle;
			c.collide = collide;
			c.isStatic = isStatic;
			c.red = red;
			c.green = green;
			c.blue = blue;
			c.opacity = opacity;
			c.outline = outline;
			c.terrain = terrain;
			c.undragable = undragable;
			c.fireKey = fireKey;
			c.strength = strength;
			return c;
		}
		
		public override function Init(world:b2World, body:b2Body = null):void {
			if (isInitted) return;
			super.Init(world);
			
			var sd:b2PolygonDef = new b2PolygonDef();
			sd.friction = 0.4;
			sd.restitution = 0.3;
			
			//CE PROBLEM
			//sd.density = (Math.max(1, Math.min(30, density)) + 5.0) / 10.0;
			
			//CE FIX
			sd.density = (density + 5.0) / 10.0;
			
			sd.vertexCount = 4;
			if (m_collisionGroup != int.MIN_VALUE) sd.filter.groupIndex = m_collisionGroup;
			sd.vertices = GetVertices();

			var bodyStatic:Boolean = false;
			var i:int;
			if (body) {
				for (i = 0; i < 4; i++) {
					sd.vertices[i].x -= body.GetPosition().x;
					sd.vertices[i].y -= body.GetPosition().y;
				}
				m_body = body;
				bodyStatic = body.IsStatic();
			} else {
				for (i = 0; i < 4; i++) {
					sd.vertices[i].x -= centerX;
					sd.vertices[i].y -= centerY;
				}
				var bd:b2BodyDef = new b2BodyDef();
				bd.position.Set(centerX, centerY);
				m_body = world.CreateBody(bd);
			}
			sd.userData = new Object();
			sd.userData.collide = collide;
			sd.userData.editable = isEditable;
			sd.userData.red = red;
			sd.userData.green = green;
			sd.userData.blue = blue;
			sd.userData.outline = outline;
			sd.userData.terrain = terrain;
			sd.userData.undragable = undragable;
			sd.userData.isPiston = -1;
			m_shape = m_body.CreateShape(sd);
			
			if (isStatic || bodyStatic) m_body.SetMass(new b2MassData());
			else m_body.SetMassFromShapes();
			
			cannonballs.length = 0;
			cannonballCounters.length = 0;
			
			for (i = 0; i < m_joints.length; i++) {
				if (m_joints[i].isEnabled && m_joints[i] is FixedJoint) {
					var connectedPart:ShapePart = m_joints[i].GetOtherPart(this);
					if (connectedPart.isEnabled) connectedPart.Init(world, m_body);
				}
			}
			
			relativeCannonPos = Util.Vector(centerX, centerY);
			relativeCannonPos.Subtract(m_body.GetPosition());
		}
		
		public override function KeyInput(key:int, up:Boolean, replay:Boolean):void {
			if (key == fireKey && up) createCannonball = true;
		}
		
		public override function Update(world:b2World):void {
			if (isInitted && createCannonball && cannonballs.length < 50) {
				CreateCannonball(world);
			}
			createCannonball = false;
			
			for (var i:int = 0; i < cannonballCounters.length; i++) {
				cannonballCounters[i]--;
				if (cannonballCounters[i] == 0) cannonballs[i].GetShapeList().m_filter.groupIndex = 0;
			}
		}
		
		private function CreateCannonball(world:b2World):void {
			var circ:b2CircleDef = new b2CircleDef();
			circ.radius = w / 6;
			circ.friction = 0.4;
			circ.restitution = 0.3;
			
			//CE PROBLEM
			//circ.density = (Math.max(1, Math.min(30, density)) + 5.0) / 10.0;
			
			//CE FIX
			circ.density = (density + 5.0) / 10.0;
			
			if (m_collisionGroup != int.MIN_VALUE) circ.filter.groupIndex = m_collisionGroup;
			var bd:b2BodyDef = new b2BodyDef();
			var localPoint:b2Vec2 = GetSpawnPoint();
			localPoint.Subtract(Util.Vector(centerX, centerY));
			localPoint.Add(relativeCannonPos);
			bd.position.SetV(m_body.GetWorldPoint(localPoint));
			bd.isBullet = true;
			var body:b2Body = world.CreateBody(bd);
			cannonballs.push(body);
			circ.userData = new Object();
			circ.userData.collide = true;
			circ.userData.editable = isEditable;
			circ.userData.red = red;
			circ.userData.green = green;
			circ.userData.blue = blue;
			circ.userData.outline = outline;
			circ.userData.terrain = false;
			circ.userData.undragable = true;
			circ.userData.isPiston = -1;
			body.CreateShape(circ);
			body.SetMassFromShapes();
			
			var forceAngle:Number = angle + m_body.GetAngle();
			
			//CE PROBLEM
			//var forceStrength:Number = 0.15 * w * w * circ.density * (4 + 2 * Math.max(1, Math.min(30, strength)));
			
			//CE FIX
			var forceStrength:Number = 0.15 * w * w * circ.density * (4 + 2 * strength);
			
			var forceVector:b2Vec2 = Util.Vector(Math.cos(forceAngle) * forceStrength, Math.sin(forceAngle) * forceStrength);
			var positionVector:b2Vec2 = m_body.GetWorldPoint(relativeCannonPos);
			body.ApplyImpulse(forceVector, body.GetWorldCenter());
			forceVector = forceVector.Negative();
			m_body.ApplyImpulse(forceVector, positionVector);
			if (ControllerGame.cannonballs) ControllerGame.cannonballs.push(body);
			if (ControllerMainMenu.cannonballs) ControllerMainMenu.cannonballs.push(body);
			
			cannonballCounters.push(5);
		}
		
		public override function IntersectsBox(boxX:Number, boxY:Number, boxW:Number, boxH:Number):Boolean {
			if (centerX >= boxX && centerX <= boxX + boxW && centerY >= boxY && centerY <= boxY + boxH) {
				return true;
			}
			
			var verts:Array = GetVertices();
			for (var i:int = 0; i < 4; i++) {
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX, boxY, boxX + boxW, boxY)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX + boxW, boxY, boxX + boxW, boxY + boxH)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX + boxW, boxY + boxH, boxX, boxY + boxH)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX, boxY + boxH, boxX, boxY)) return true;
			}
			return false;
		}
		
		public override function PrepareForResizing():void {
			initW = w;
		}
		
		public function GetVerticesForOutline(thickness:Number):Array {
			return GetOutlineVertices(GetVertices(), 4, thickness);
		}
		
		public override function equals(other:ShapePart):Boolean {
			return (other is Cannon && x == (other as Cannon).x && y == (other as Cannon).y && w == (other as Cannon).w && fireKey == (other as Cannon).fireKey && strength == (other as Cannon).strength && super.equals(other));
		}
		
		public override function ToString():String {
			return "Cannon: x=" + x + ", " + "y=" + y + ", " + "w=" + w + ", " + "fireKey=" + fireKey + ", " + "strength=" + strength + super.ToString();
		}
	}
}