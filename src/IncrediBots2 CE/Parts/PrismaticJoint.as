package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	import Box2D.Dynamics.Joints.*;
	
	import Game.*;
	
	import General.*;
	
	public class PrismaticJoint extends JointPart
	{
		public var axis:b2Vec2;
		public var initLength:Number;
		public var enablePiston:Boolean;
		public var pistonUpKey:int;
		public var pistonDownKey:int;
		public var pistonStrength:Number;
		public var pistonSpeed:Number;
		public var isStiff:Boolean;
		public var autoOscillate:Boolean;
		public var red:int;
		public var green:int;
		public var blue:int;
		public var opacity:int;
		public var outline:Boolean;
		public var collide:Boolean = true;
		
		public var initInitLength:Number;
		public var arrayIndex:int = -1;
		private var isKeyDown1:Boolean = false;
		private var isKeyDown2:Boolean = false;
		private var wasKeyDown1:Boolean = false;
		private var wasKeyDown2:Boolean = false;
		private var expanding:Boolean = true;
		private var targetJointDisp:Number;
		private var prevJointDisp:Number;
		private var m_shapes:Array;
		
		public static var jbTutorial:Boolean = false;
		
		public function PrismaticJoint(p1:ShapePart, p2:ShapePart, x1:Number, y1:Number, x2:Number, y2:Number)
		{
			if (jbTutorial && p1.centerY > p2.centerY) {
				var temp:ShapePart = p2;
				p2 = p1;
				p1 = temp;
				var tem:Number = x2;
				x2 = x1;
				x1 = tem;
				tem = y2;
				y2 = y1;
				y1 = tem;
				jbTutorial = false;
			}
			super(p1, p2);
			anchorX = (x1 + x2) / 2.0;
			anchorY = (y1 + y2) / 2.0;
			axis = new b2Vec2(x2 - x1, y2 - y1);
			axis.Normalize();
			enablePiston = false;
			isStiff = false;
			autoOscillate = false;
			pistonUpKey = 38;
			pistonDownKey = 40;
			if (ControllerGame.maxSJStrength < 15.0) {
				pistonStrength = ControllerGame.maxSJStrength;
			} else {
				pistonStrength = 15.0;
			}
			if (ControllerGame.maxSJSpeed < 15.0) {
				pistonSpeed = ControllerGame.maxSJSpeed;
			} else {
				pistonSpeed = 15.0;
			}
			red = ControllerGame.defaultR;
			green = ControllerGame.defaultG;
			blue = ControllerGame.defaultB;
			opacity = ControllerGame.defaultO;
			outline = true;
			initLength = Util.GetDist(x1, y1, x2, y2);
			type = "PrismaticJoint";
		}
		
		public function SetJointProperties(other:PrismaticJoint):void {
			enablePiston = other.enablePiston;
			pistonUpKey = other.pistonUpKey;
			pistonDownKey = other.pistonDownKey;
			pistonStrength = other.pistonStrength;
			pistonSpeed = other.pistonSpeed;
			isStiff = other.isStiff;
			autoOscillate = other.autoOscillate;
			red = other.red;
			green = other.green;
			blue = other.blue;
			opacity = other.opacity;
			outline = other.outline;
			collide = other.collide;
		}
		
		public override function RotateAround(xVal:Number, yVal:Number, curAngle:Number):void {
			super.RotateAround(xVal, yVal, curAngle);
			var newAngle:Number = curAngle + rotateOrientation;
			axis = new b2Vec2(Math.cos(newAngle), Math.sin(newAngle));
		}
		
		public override function MakeCopy(p1:ShapePart, p2:ShapePart):JointPart {
			var x1:Number = anchorX - axis.x * initLength / 2;
			var y1:Number = anchorY - axis.y * initLength / 2;
			var x2:Number = anchorX + axis.x * initLength / 2;
			var y2:Number = anchorY + axis.y * initLength / 2;
			var j:PrismaticJoint = new PrismaticJoint(p1, p2, x1, y1, x2, y2);
			j.enablePiston = enablePiston;
			j.pistonUpKey = pistonUpKey;
			j.pistonDownKey = pistonDownKey;
			j.pistonStrength = pistonStrength;
			j.pistonSpeed = pistonSpeed;
			j.isStiff = isStiff;
			j.autoOscillate = autoOscillate;
			j.red = red;
			j.green = green;
			j.blue = blue;
			j.opacity = opacity;
			j.outline = outline;
			j.collide = collide;
			return j;
		}
		
		public override function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			var allOnRightSide:Boolean = true;
			
			var verts:Array = new Array();
			var x1:Number = anchorX - axis.x * initLength / 2;
			var y1:Number = anchorY - axis.y * initLength / 2;
			var x2:Number = anchorX + axis.x * initLength / 2;
			var y2:Number = anchorY + axis.y * initLength / 2;
			
			var angle:Number = Math.atan2(axis.y, axis.x) + Math.PI / 2;
			verts[0] = new b2Vec2(x1 - 0.25 * Math.cos(angle), y1 - 0.25 * Math.sin(angle));
			verts[1] = new b2Vec2(x1 + 0.25 * Math.cos(angle), y1 + 0.25 * Math.sin(angle));
			verts[2] = new b2Vec2(x2 + 0.25 * Math.cos(angle), y2 + 0.25 * Math.sin(angle));
			verts[3] = new b2Vec2(x2 - 0.25 * Math.cos(angle), y2 - 0.25 * Math.sin(angle));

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
		
		public override function Init(world:b2World, body:b2Body = null):void {
			if (isInitted || !part1.isInitted || !part2.isInitted) return;
			super.Init(world);
			expanding = true;
			
			m_shapes = new Array();
			if (part1.GetBody() != part2.GetBody()) {
				var collisionGroup:int = ControllerGame.collisionGroup;
				part1.GetShape().m_filter.categoryBits = collisionGroup;
				part2.GetShape().m_filter.categoryBits = collisionGroup;
				
				var x1:Number = anchorX - axis.x * initLength / 2;
				var y1:Number = anchorY - axis.y * initLength / 2;
				var x2:Number = anchorX + axis.x * initLength / 2;
				var y2:Number = anchorY + axis.y * initLength / 2;
				
				var angle:Number = Math.atan2(axis.y, axis.x);
				var sd:b2PolygonDef = new b2PolygonDef();
				sd.friction = 0.4;
				sd.restitution = 0.3;
				sd.density = 5.0;
				sd.vertexCount = 4;
				sd.filter.maskBits = 0xFFFF ^ collisionGroup;
				sd.filter.groupIndex = part1.GetShape().m_filter.groupIndex;
				sd.userData = new Object();
				sd.userData.red = red;
				sd.userData.green = green;
				sd.userData.blue = blue;
				sd.userData.outline = outline;
				sd.userData.collide = collide;
				sd.userData.editable = isEditable;
				sd.userData.isPiston = collisionGroup;
				var verts:Array = new Array();
				verts[0] = new b2Vec2(x1 - 0.25, y1 - 0.05);
				verts[1] = new b2Vec2(x1 + 0.25, y1 - 0.05);
				verts[2] = new b2Vec2(x1 + 0.25, y1 + 0.05);
				verts[3] = new b2Vec2(x1 - 0.25, y1 + 0.05);
				var dist:Number = Math.sqrt(0.25 * 0.25 + 0.05 * 0.05);
				for (var i:int = 0; i < 4; i++) {
					var vertAngle:Number = Math.atan2(verts[i].y - y1, verts[i].x - x1);
					vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
					verts[i].x = x1 + dist * Math.cos(vertAngle) - part1.GetBody().GetPosition().x;
					verts[i].y = y1 + dist * Math.sin(vertAngle) - part1.GetBody().GetPosition().y;
				}
				sd.vertices = verts;
				m_shapes.push(part1.GetBody().CreateShape(sd));
				
				dist = Math.sqrt(0.2 * 0.2 + initLength * initLength / 4);
				var centerX:Number = x1 + dist * Math.cos(Math.atan2(-initLength / 2, -0.2) + angle + Math.PI / 2);
				var centerY:Number = y1 + dist * Math.sin(Math.atan2(-initLength / 2, -0.2) + angle + Math.PI / 2);
				verts[0] = new b2Vec2(x1 - 0.05, y1 - initLength / 2);
				verts[1] = new b2Vec2(x1 + 0.05, y1 - initLength / 2);
				verts[2] = new b2Vec2(x1 + 0.05, y1 + initLength / 2);
				verts[3] = new b2Vec2(x1 - 0.05, y1 + initLength / 2);
				dist = Math.sqrt(0.05 * 0.05 + initLength * initLength / 4);
				for (i = 0; i < 4; i++) {
					vertAngle = Math.atan2(verts[i].y - y1, verts[i].x - x1);
					vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
					verts[i].x = centerX + dist * Math.cos(vertAngle) - part1.GetBody().GetPosition().x;
					verts[i].y = centerY + dist * Math.sin(vertAngle) - part1.GetBody().GetPosition().y;
				}
				sd.vertices = verts;
				m_shapes.push(part1.GetBody().CreateShape(sd));
				
				dist = Math.sqrt(0.2 * 0.2 + initLength * initLength / 4);
				centerX = x1 + dist * Math.cos(Math.atan2(-initLength / 2, 0.2) + angle + Math.PI / 2);
				centerY = y1 + dist * Math.sin(Math.atan2(-initLength / 2, 0.2) + angle + Math.PI / 2);
				verts[0] = new b2Vec2(x1 - 0.05, y1 - initLength / 2);
				verts[1] = new b2Vec2(x1 + 0.05, y1 - initLength / 2);
				verts[2] = new b2Vec2(x1 + 0.05, y1 + initLength / 2);
				verts[3] = new b2Vec2(x1 - 0.05, y1 + initLength / 2);
				dist = Math.sqrt(0.05 * 0.05 + initLength * initLength / 4);
				for (i = 0; i < 4; i++) {
					vertAngle = Math.atan2(verts[i].y - y1, verts[i].x - x1);
					vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
					verts[i].x = centerX + dist * Math.cos(vertAngle) - part1.GetBody().GetPosition().x;
					verts[i].y = centerY + dist * Math.sin(vertAngle) - part1.GetBody().GetPosition().y;
				}
				sd.vertices = verts;
				m_shapes.push(part1.GetBody().CreateShape(sd));
				
				dist = Math.sqrt(0.15 * 0.15 + initLength * initLength);
				centerX = x1 + dist * Math.cos(Math.atan2(-initLength, -0.15) + angle + Math.PI / 2);
				centerY = y1 + dist * Math.sin(Math.atan2(-initLength, -0.15) + angle + Math.PI / 2);
				verts[0] = new b2Vec2(x1 - 0.095, y1 - 0.05);
				verts[1] = new b2Vec2(x1 + 0.095, y1 - 0.05);
				verts[2] = new b2Vec2(x1 + 0.095, y1 + 0.05);
				verts[3] = new b2Vec2(x1 - 0.095, y1 + 0.05);
				dist = Math.sqrt(0.095 * 0.095 + 0.05 * 0.05);
				for (i = 0; i < 4; i++) {
					vertAngle = Math.atan2(verts[i].y - y1, verts[i].x - x1);
					vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
					verts[i].x = centerX + dist * Math.cos(vertAngle) - part1.GetBody().GetPosition().x;
					verts[i].y = centerY + dist * Math.sin(vertAngle) - part1.GetBody().GetPosition().y;
				}
				sd.vertices = verts;
				m_shapes.push(part1.GetBody().CreateShape(sd));
				
				dist = Math.sqrt(0.15 * 0.15 + initLength * initLength);
				centerX = x1 + dist * Math.cos(Math.atan2(-initLength, 0.15) + angle + Math.PI / 2);
				centerY = y1 + dist * Math.sin(Math.atan2(-initLength, 0.15) + angle + Math.PI / 2);
				verts[0] = new b2Vec2(x1 - 0.095, y1 - 0.05);
				verts[1] = new b2Vec2(x1 + 0.095, y1 - 0.05);
				verts[2] = new b2Vec2(x1 + 0.095, y1 + 0.05);
				verts[3] = new b2Vec2(x1 - 0.095, y1 + 0.05);
				dist = Math.sqrt(0.095 * 0.095 + 0.05 * 0.05);
				for (i = 0; i < 4; i++) {
					vertAngle = Math.atan2(verts[i].y - y1, verts[i].x - x1);
					vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
					verts[i].x = centerX + dist * Math.cos(vertAngle) - part1.GetBody().GetPosition().x;
					verts[i].y = centerY + dist * Math.sin(vertAngle) - part1.GetBody().GetPosition().y;
				}
				sd.vertices = verts;
				m_shapes.push(part1.GetBody().CreateShape(sd));
				
				sd.filter.groupIndex = part2.GetShape().m_filter.groupIndex;
				
				dist = initLength / 2 - 0.1;
				centerX = x2 + dist * Math.cos(Math.atan2(initLength / 2 - 0.1, 0) + angle + Math.PI / 2);
				centerY = y2 + dist * Math.sin(Math.atan2(initLength / 2 - 0.1, 0) + angle + Math.PI / 2);
				verts[0] = new b2Vec2(x2 - 0.05, y2 - initLength / 2);
				verts[1] = new b2Vec2(x2 + 0.05, y2 - initLength / 2);
				verts[2] = new b2Vec2(x2 + 0.05, y2 + initLength / 2);
				verts[3] = new b2Vec2(x2 - 0.05, y2 + initLength / 2);
				dist = Math.sqrt(0.05 * 0.05 + initLength * initLength / 4);
				for (i = 0; i < 4; i++) {
					vertAngle = Math.atan2(verts[i].y - y2, verts[i].x - x2);
					vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
					verts[i].x = centerX + dist * Math.cos(vertAngle) - part2.GetBody().GetPosition().x;
					verts[i].y = centerY + dist * Math.sin(vertAngle) - part2.GetBody().GetPosition().y;
				}
				sd.vertices = verts;
				m_shapes.push(part2.GetBody().CreateShape(sd));
				
				dist = initLength - 0.1;
				centerX = x2 + dist * Math.cos(Math.atan2(initLength - 0.1, 0) + angle + Math.PI / 2);
				centerY = y2 + dist * Math.sin(Math.atan2(initLength - 0.1, 0) + angle + Math.PI / 2);
				verts[0] = new b2Vec2(x2 - 0.14, y2 - 0.05);
				verts[1] = new b2Vec2(x2 + 0.14, y2 - 0.05);
				verts[2] = new b2Vec2(x2 + 0.14, y2 + 0.05);
				verts[3] = new b2Vec2(x2 - 0.14, y2 + 0.05);
				dist = Math.sqrt(0.05 * 0.05 + 0.14 * 0.14);
				for (i = 0; i < 4; i++) {
					vertAngle = Math.atan2(verts[i].y - y2, verts[i].x - x2);
					vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
					verts[i].x = centerX + dist * Math.cos(vertAngle) - part2.GetBody().GetPosition().x;
					verts[i].y = centerY + dist * Math.sin(vertAngle) - part2.GetBody().GetPosition().y;
				}
				sd.vertices = verts;
				m_shapes.push(part2.GetBody().CreateShape(sd));
				
				var jd:b2PrismaticJointDef = new b2PrismaticJointDef();
				jd.enableMotor = enablePiston;
				
				//CE PROBLEM
				//jd.maxMotorForce = Math.max(1, Math.min(30, pistonStrength)) * 30;
				
				//CE FIX
				jd.maxMotorForce = pistonStrength * 30;
				
				jd.enableLimit = true;
				jd.lowerTranslation = 0;
				jd.upperTranslation = initLength - 0.2;
				jd.collideConnected = true;
				jd.Initialize(part1.GetBody(), part2.GetBody(), new b2Vec2(anchorX, anchorY), axis);
				
				jd.userData = new Object();
				jd.userData.localPoint1 = new b2Vec2(x1 - part1.centerX, y1 - part1.centerY);
				jd.userData.localPoint2 = new b2Vec2(x2 - part2.centerX, y2 - part2.centerY);
				m_joint = world.CreateJoint(jd);
				targetJointDisp = 0;
				
				if (!part1.WillBeStatic()) part1.GetBody().SetMassFromShapes();
				if (!part2.WillBeStatic()) part2.GetBody().SetMassFromShapes();
				
				if (!part1.isStatic && !part2.isStatic) part2.GetBody().SetBullet(true);
				
				isKeyDown1 = false;
				isKeyDown2 = false;
				wasKeyDown1 = false;
				wasKeyDown2 = false;
			}
		}
		
		/// Get the perpendicular joint translation, i.e. the translation against its constraints.
		// BUG: Not working if one of the parts connected to this joint is connected to another body with a fixed joint
		public function GetJointPerpTranslation():Number {
			var b1:b2Body = part1.GetBody();
			var b2:b2Body = part2.GetBody();
			
			var p1:b2Vec2 = b1.GetWorldPoint((m_joint as b2PrismaticJoint).m_localAnchor1);
			var p2:b2Vec2 = b2.GetWorldPoint((m_joint as b2PrismaticJoint).m_localAnchor2);
			var axis:b2Vec2 = b1.GetWorldVector((m_joint as b2PrismaticJoint).m_localXAxis1);
			var axisPoint:b2Vec2 = b1.GetWorldPoint((m_joint as b2PrismaticJoint).GetUserData().localPoint1);
			
			var d1:Number = Util.DistanceFromPointToLine(p1, axisPoint, axis);
			var d2:Number = Util.DistanceFromPointToLine(p2, axisPoint, axis);

			return Math.max(d1, d2);
		}
		
		public function CheckForBreakage(world:b2World):void {
			if (m_joint) {
				var joint:b2PrismaticJoint = (m_joint as b2PrismaticJoint);
				
				// Check joint constraints to see if the joint should break
				var angleApart:Number = Math.abs(joint.GetBody1().GetAngle() - joint.GetBody2().GetAngle());
				if (angleApart > 90 * Math.PI / 180/* || GetJointPerpTranslation() > 3.0*/) {
					world.DestroyJoint(m_joint);
					m_joint = null;
				}
			}
		}
		
		public override function Update(world:b2World):void {
			if (m_joint && enablePiston) {
				var joint:b2PrismaticJoint = (m_joint as b2PrismaticJoint);
				if (isKeyDown1 || isKeyDown2) {
					joint.EnableMotor(true);
					
					//CE PROBLEM
					//joint.m_maxMotorForce = Math.max(1, Math.min(30, pistonStrength)) * 30;
					
					//CE FIX
					joint.m_maxMotorForce = pistonStrength * 30;
					
					part1.GetBody().WakeUp();
					part2.GetBody().WakeUp();
				}
				if ((isKeyDown1 && !(autoOscillate && !expanding)) || (autoOscillate && expanding)) {
					
					//CE PROBLEM
					//joint.SetMotorSpeed(Math.max(1, Math.min(30, pistonSpeed)) * 0.4);
					
					//CE FIX
					joint.SetMotorSpeed(pistonSpeed * 0.4);
					
					if (isStiff && wasKeyDown1 && joint.GetJointTranslation() < prevJointDisp) {
						joint.SetMotorSpeed(0/*(prevJointDisp - joint.GetJointTranslation()) * 2*/);
						
						//CE PROBLEM
						//joint.m_maxMotorForce = Math.max(1, Math.min(30, pistonStrength)) * 3000;
						
						//CE FIX
						joint.m_maxMotorForce = pistonStrength * 3000;
						
					}
					if (joint.GetJointTranslation() > initLength - 0.4) expanding = false;
				} else if (isKeyDown2 || (autoOscillate && !expanding)) {
					
					//CE PROBLEM
					//joint.SetMotorSpeed(-Math.max(1, Math.min(30, pistonSpeed)) * 0.4);
					
					//CE FIX
					joint.SetMotorSpeed((0.0 - pistonSpeed) * 0.4);
					
					if (isStiff && wasKeyDown2 && joint.GetJointTranslation() > prevJointDisp) {
						joint.SetMotorSpeed(0/*(prevJointDisp - joint.GetJointTranslation()) * 2*/);
						
						//CE PROBLEM
						//joint.m_maxMotorForce = Math.max(1, Math.min(30, pistonStrength)) * 3000;
						
						//CE FIX
						joint.m_maxMotorForce = pistonStrength * 3000;
						
					}
					if (joint.GetJointTranslation() < 0.1) expanding = true;
				} else {
					if (wasKeyDown1 || wasKeyDown2) {
						targetJointDisp = joint.GetJointTranslation();
					}
					joint.EnableMotor(isStiff);
					joint.SetMotorSpeed(0/*(targetJointDisp - joint.GetJointTranslation()) * 2*/);
					
					//CE PROBLEM
					//joint.m_maxMotorForce = Math.max(1, Math.min(30, pistonStrength)) * 3000;
					
					//CE FIX
					joint.m_maxMotorForce = pistonStrength * 3000;
					
				}
				wasKeyDown1 = isKeyDown1;
				wasKeyDown2 = isKeyDown2;
				prevJointDisp = joint.GetJointTranslation();
			}
		}
		
		public function GetShapes():Array {
			return m_shapes;
		}
		
		public override function KeyInput(key:int, up:Boolean, replay:Boolean):void {
			if (key == pistonUpKey) isKeyDown1 = !up;
			if (key == pistonDownKey) isKeyDown2 = !up;
		}

		public override function PrepareForResizing():void {
			initInitLength = initLength;
		}
		
		public override function ToString():String {
			return "PrismaticJoint: axis=(" + axis.x + "," + axis.y + "), initLength=" + initLength + ", enablePiston=" + enablePiston + ", pistonUpKey=" + pistonUpKey + ", pistonDownKey=" + pistonDownKey + ", pistonStrength=" + pistonStrength + ", pistonSpeed=" + pistonSpeed + ", isStiff=" + isStiff + ", " + super.ToString();
		}
	}
}