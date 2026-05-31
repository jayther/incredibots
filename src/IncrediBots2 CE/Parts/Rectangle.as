package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	
	import General.Util;
	
	public class Rectangle extends ShapePart
	{
		public var x:Number;
		public var y:Number;
		public var w:Number;
		public var h:Number;

		public var initW:Number;
		public var initH:Number;

		public var isTank:Boolean = false;

		public static const MIN_WIDTH:Number = 0.1;
		public static const MAX_WIDTH:Number = 10.0;
	
		public function Rectangle(nx:Number, ny:Number, nw:Number, nh:Number, checkLimits:Boolean = true)
		{
			if (checkLimits) {
				if (nw < 0) {
					nx += Math.max(-MAX_WIDTH, nw);
					nw = -nw;
				}
				if (nh < 0) {
					ny += Math.max(-MAX_WIDTH, nh);
					nh = -nh;
				}
				if (nw < MIN_WIDTH) nw = MIN_WIDTH;
				if (nh < MIN_WIDTH) nh = MIN_WIDTH;
				if (nw > MAX_WIDTH) nw = MAX_WIDTH;
				if (nh > MAX_WIDTH) nh = MAX_WIDTH;
			}
			
			x = nx;
			y = ny;
			w = nw;
			h = nh;
			
			super(x + w / 2, y + h / 2);
			type = "Rectangle";
		}
		
		public override function GetArea():Number {
			return w * h;
		}
		
		public function GetVertices():Array {
			var verts:Array = new Array(4);
			verts[0] = new b2Vec2(x, y);
			verts[1] = new b2Vec2(x + w, y);
			verts[2] = new b2Vec2(x + w, y + h);
			verts[3] = new b2Vec2(x, y + h);
			var dist:Number = Math.sqrt(w * w / 4 + h * h / 4);
			for (var i:int = 0; i < 4; i++) {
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
		
		public override function Move(xVal:Number, yVal:Number):void {
			x = xVal - w / 2;
			y = yVal - h / 2;
			super.Move(xVal, yVal);
		}
		
		public override function MakeCopy():ShapePart {
			var rect:Rectangle = new Rectangle(x, y, w, h);
			rect.density = density;
			rect.angle = angle;
			rect.collide = collide;
			rect.isStatic = isStatic;
			rect.red = red;
			rect.green = green;
			rect.blue = blue;
			rect.opacity = opacity;
			rect.outline = outline;
			rect.terrain = terrain;
			rect.undragable = undragable;
			return rect;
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
			sd.userData.editable = (isEditable || isTank);
			sd.userData.red = red;
			sd.userData.green = green;
			sd.userData.blue = blue;
			sd.userData.outline = outline;
			sd.userData.terrain = terrain;
			sd.userData.undragable = undragable;
			sd.userData.isPiston = -1;
			sd.userData.isSandbox = isSandbox;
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
			for (var i:int = 0; i < 4; i++) {
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX, boxY, boxX + boxW, boxY)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX + boxW, boxY, boxX + boxW, boxY + boxH)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX + boxW, boxY + boxH, boxX, boxY + boxH)) return true;
				if (Util.SegmentsIntersect(verts[i].x, verts[i].y, verts[(i + 1) % 4].x, verts[(i + 1) % 4].y, boxX, boxY + boxH, boxX, boxY)) return true;
			}
			return false;
		}

		public function GetVerticesForOutline(thickness:Number):Array {
			return GetOutlineVertices(GetVertices(), 4, thickness);
		}

		public override function PrepareForResizing():void {
			initW = w;
			initH = h;
		}
		
		public override function equals(other:ShapePart):Boolean {
			return (other is Rectangle && NumbersEqual(x, (other as Rectangle).x) && NumbersEqual(y, (other as Rectangle).y) && NumbersEqual(w, (other as Rectangle).w) && NumbersEqual(h, (other as Rectangle).h) && super.equals(other));
		}
		
		public override function ToString():String {
			return "Rectangle: x=" + x + ", " + "y=" + y + ", " + "w=" + w + ", " + "h=" + h + ", " + super.ToString();
		}
	}
}