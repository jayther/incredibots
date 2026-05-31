package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	
	import General.Util;
	
	public class Triangle extends ShapePart
	{
		public var x1:Number;
		public var y1:Number;
		public var x2:Number;
		public var y2:Number;
		public var x3:Number;
		public var y3:Number;

		public var initX1:Number;
		public var initY1:Number;
		public var initX2:Number;
		public var initY2:Number;
		public var initX3:Number;
		public var initY3:Number;
		
		public static const MIN_SIDE_LENGTH:Number = 0.1;
		public static const MAX_SIDE_LENGTH:Number = 10.0;
		public static const MIN_TRIANGLE_ANGLE:Number = 5.0 * Math.PI / 180.0;
		
		public function Triangle(nx1:Number, ny1:Number, nx2:Number, ny2:Number, nx3:Number, ny3:Number)
		{
			x1 = nx1;
			y1 = ny1;
			x2 = nx2;
			y2 = ny2;
			x3 = nx3;
			y3 = ny3;

			SwapVertices();

			var avgX:Number = (x1 + x2 + x3) / 3.0;
			var avgY:Number = (y1 + y2 + y3) / 3.0;

			super(avgX, avgY);
			type = "Triangle";
		}
		
		// makes sure vertices are in CW order, swaps them if necessary
		private function SwapVertices():void {
			var angle1:Number = Util.NormalizeAngle(Math.atan2(y1 - y2, x2 - x1));
			var angle2:Number = Util.NormalizeAngle(Math.atan2(y1 - y3, x3 - x1));
			if (angle2 < angle1) angle2 += 2 * Math.PI;
			if (angle2 - angle1 <= Math.PI) {
				var tempX:Number = x2;
				var tempY:Number = y2;
				x2 = x3;
				y2 = y3;
				x3 = tempX;
				y3 = tempY;
			}
		}
		
		public override function GetArea():Number {
			// Heron's formula
			var a:Number = Util.GetDist(x1, y1, x2, y2);
			var b:Number = Util.GetDist(x1, y1, x3, y3);
			var c:Number = Util.GetDist(x2, y2, x3, y3);
			return Math.sqrt(Math.pow(a*a + b*b + c*c, 2) - 2*(a*a*a*a + b*b*b*b + c*c*c*c)) / 4;
		}
		
		public function GetVertices():Array {
			var verts:Array = new Array(3);
			verts[0] = new b2Vec2(x1, y1);
			verts[1] = new b2Vec2(x2, y2);
			verts[2] = new b2Vec2(x3, y3);
			for (var i:int = 0; i < 3; i++) {
				var dist:Number = Util.GetDist(centerX, centerY, (verts[i] as b2Vec2).x, (verts[i] as b2Vec2).y);
				var vertAngle:Number = Math.atan2((verts[i] as b2Vec2).y - centerY, (verts[i] as b2Vec2).x - centerX);
				vertAngle = Util.NormalizeAngle(angle + vertAngle);
				verts[i].x = centerX + dist * Math.cos(vertAngle);
				verts[i].y = centerY + dist * Math.sin(vertAngle);
			}
			return verts;
		}
		
		public override function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			var allOnRightSide:Boolean = true;
			var verts:Array = GetVertices();
			for (var i:int = 0; i < 3; i++) {
				var slope:Number;
				if (verts[(i + 1) % 3].x == verts[i].x) {
					if (verts[(i + 1) % 3].y >= verts[i].y) {
						slope = 100000000;
					} else {
						slope = -100000000;
					}
				} else {
					slope = (verts[(i + 1) % 3].y - verts[i].y) / (verts[(i + 1) % 3].x - verts[i].x);
				}
				var val1:Number = yVal - verts[i].y - slope * (xVal - verts[i].x);
				var val2:Number = verts[(i + 2) % 3].y - verts[i].y - slope * (verts[(i + 2) % 3].x - verts[i].x);
				if ((val1 < 0 && val2 > 0) || (val1 > 0 && val2 < 0)) allOnRightSide = false;
			}
			return allOnRightSide;
		}
		
		public override function Move(xVal:Number, yVal:Number):void {
			x1 = xVal + (x1 - centerX);
			y1 = yVal + (y1 - centerY);
			x2 = xVal + (x2 - centerX);
			y2 = yVal + (y2 - centerY);
			x3 = xVal + (x3 - centerX);
			y3 = yVal + (y3 - centerY);
			super.Move(xVal, yVal);
		}
		
		public override function MakeCopy():ShapePart {
			var tri:Triangle = new Triangle(x1, y1, x2, y2, x3, y3);
			tri.density = density;
			tri.angle = angle;
			tri.collide = collide;
			tri.isStatic = isStatic;
			tri.red = red;
			tri.green = green;
			tri.blue = blue;
			tri.opacity = opacity;
			tri.outline = outline;
			return tri;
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
			
			sd.vertexCount = 3;
			if (m_collisionGroup != int.MIN_VALUE) sd.filter.groupIndex = m_collisionGroup;
			sd.vertices = GetVertices();
			
			var bodyStatic:Boolean = false;
			
			var i:int;
			if (body) {
				for (i = 0; i < 3; i++) {
					sd.vertices[i].x -= body.GetPosition().x;
					sd.vertices[i].y -= body.GetPosition().y;
				}
				m_body = body;
				bodyStatic = body.IsStatic();
			} else {
				for (i = 0; i < 3; i++) {
					sd.vertices[i].x -= centerX;
					sd.vertices[i].y -= centerY;
				}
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
			sd.userData = new Object();
			sd.userData.collide = collide;
			sd.userData.editable = isEditable;
			sd.userData.red = red;
			sd.userData.green = green;
			sd.userData.blue = blue;
			sd.userData.outline = outline;
			sd.userData.isPiston = -1;
			m_shape = m_body.CreateShape(sd);
			if (isStatic || bodyStatic) m_body.SetMass(new b2MassData());
			else m_body.SetMassFromShapes();
			
			for (i = 0; i < m_joints.length; i++) {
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
			
			var verts:Array = GetVertices();
			for (var i:int = 0; i < 3; i++) {
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 3].x, verts[(i + 1) % 3].y, boxX, boxY, boxX + boxW, boxY)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 3].x, verts[(i + 1) % 3].y, boxX + boxW, boxY, boxX + boxW, boxY + boxH)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 3].x, verts[(i + 1) % 3].y, boxX + boxW, boxY + boxH, boxX, boxY + boxH)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 3].x, verts[(i + 1) % 3].y, boxX, boxY + boxH, boxX, boxY)) return true;
			}
			return false;
		}
		
		public override function GetCreditCost():int {
			var sideLen1:Number = Util.GetDist(x1, y1, x3, y3);
			var sideLen2:Number = Util.GetDist(x2, y2, x3, y3);
			var sideLen0:Number = Util.GetDist(x1, y1, x2, y2);
			var angle1:Number = Util.NormalizeAngle(Math.acos((sideLen0 * sideLen0 + sideLen1 * sideLen1 - sideLen2 * sideLen2) / (2 * sideLen0 * sideLen1)));
			var angle2:Number = Util.NormalizeAngle(Math.acos((sideLen0 * sideLen0 + sideLen2 * sideLen2 - sideLen1 * sideLen1) / (2 * sideLen0 * sideLen2)));
			var angle3:Number = Util.NormalizeAngle(Math.acos((sideLen1 * sideLen1 + sideLen2 * sideLen2 - sideLen0 * sideLen0) / (2 * sideLen1 * sideLen2)));
			var minAngle:Number = Math.min(angle1, angle2, angle3) * 180 / Math.PI;
			return Math.max(10, (400 / Math.pow(minAngle, 1.4)) * (GetArea() > 1 ? Math.pow(GetArea(), 0.8) : 1 / Math.pow(GetArea(), 0.2)) * Math.sqrt(Math.abs(density - 15.0) + 2) * 10);
		}
		
		public override function PrepareForResizing():void {
			initX1 = x1 - centerX;
			initY1 = y1 - centerY;
			initX2 = x2 - centerX;
			initY2 = y2 - centerY;
			initX3 = x3 - centerX;
			initY3 = y3 - centerY;
		}
		
		public override function ToString():String {
			return "Triangle: x1=" + x1 + ", " + "y1=" + y1 + ", " + "x2=" + x2 + ", " + "y2=" + y2 + ", " + "x3=" + x3 + ", " + "y3=" + y3 + super.ToString();
		}
	}
}