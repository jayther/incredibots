package Parts
{
	import Box2D.Common.Math.b2Vec2;
	import Box2D.Dynamics.*;
	import Box2D.Dynamics.Joints.b2RevoluteJoint;
	import Box2D.Dynamics.Joints.b2RevoluteJointDef;
	
	import Game.ControllerGame;
	import General.*;
	
	public class RevoluteJoint extends JointPart
	{
		public var enableMotor:Boolean;
		public var motorCWKey:int;
		public var motorCCWKey:int;
		public var motorStrength:Number;
		public var motorSpeed:Number;
		public var motorLowerLimit:Number;
		public var motorUpperLimit:Number;
		public var isStiff:Boolean;
		public var autoCW:Boolean;
		public var autoCCW:Boolean;
		
		private var isKeyDown1:Boolean = false;
		private var isKeyDown2:Boolean = false;
		private var wasKeyDown1:Boolean = false;
		private var wasKeyDown2:Boolean = false;
		private var targetJointAngle:Number;
		private var prevJointAngle:Number;
		
		public function RevoluteJoint(p1:ShapePart, p2:ShapePart, x:Number, y:Number)
		{
			super(p1, p2);
			anchorX = x;
			anchorY = y;
			enableMotor = false;
			isStiff = false;
			autoCW = false;
			autoCCW = false;
			motorCWKey = 39;
			motorCCWKey = 37;
			if (ControllerGame.maxRJStrength < 15.0) {
				motorStrength = ControllerGame.maxRJStrength;
			} else {
				motorStrength = 15.0;
			}
			if (ControllerGame.maxRJSpeed < 15.0) {
				motorSpeed = ControllerGame.maxRJSpeed;
			} else {
				motorSpeed = 15.0;
			}
			motorLowerLimit = -Number.MAX_VALUE;
			motorUpperLimit = Number.MAX_VALUE;
			type = "RevoluteJoint";
		}
		
		public function SetJointProperties(other:RevoluteJoint):void {
			enableMotor = other.enableMotor;
			motorCWKey = other.motorCWKey;
			motorCCWKey = other.motorCCWKey;
			motorStrength = other.motorStrength;
			motorSpeed = other.motorSpeed;
			motorLowerLimit = other.motorLowerLimit;
			motorUpperLimit = other.motorUpperLimit;
			isStiff = other.isStiff;
			autoCW = other.autoCW;
			autoCCW = other.autoCCW;
		}
		
		public override function MakeCopy(p1:ShapePart, p2:ShapePart):JointPart {
			var j:RevoluteJoint =  new RevoluteJoint(p1, p2, anchorX, anchorY);
			j.enableMotor = enableMotor;
			j.motorCWKey = motorCWKey;
			j.motorCCWKey = motorCCWKey;
			j.motorStrength = motorStrength;
			j.motorSpeed = motorSpeed;
			j.motorLowerLimit = motorLowerLimit;
			j.motorUpperLimit = motorUpperLimit;
			j.isStiff = isStiff;
			j.autoCW = autoCW;
			j.autoCCW = autoCCW;
			return j;
		}
		
		public override function Init(world:b2World, body:b2Body = null):void {
			if (isInitted || !part1.isInitted || !part2.isInitted) return;
			super.Init(world);
			
			if (part1.GetBody() != part2.GetBody()) {
				var jd:b2RevoluteJointDef = new b2RevoluteJointDef();
				jd.enableMotor = enableMotor;
				
				//CE PROBLEM
				//jd.maxMotorTorque = Math.max(1, Math.min(30, motorStrength)) * 30;
				
				//CE FIX
				jd.maxMotorTorque = motorStrength * 30;
				
				jd.enableLimit = (motorLowerLimit != -Number.MAX_VALUE || motorUpperLimit != Number.MAX_VALUE);
				if (motorLowerLimit == -Number.MAX_VALUE) jd.lowerAngle = -Number.MAX_VALUE;
				else jd.lowerAngle = motorLowerLimit * Math.PI / 180.0;
				if (motorUpperLimit == Number.MAX_VALUE) jd.upperAngle = Number.MAX_VALUE;
				else jd.upperAngle = motorUpperLimit * Math.PI / 180.0;
				if (part1 is Circle && !(part2 is Circle)) {
					jd.Initialize(part2.GetBody(), part1.GetBody(), new b2Vec2(anchorX, anchorY));
				} else if (part2 is Circle && !(part1 is Circle)) {
					jd.Initialize(part1.GetBody(), part2.GetBody(), new b2Vec2(anchorX, anchorY));
				} else if (part1.HeavierThan(part2)) {
					jd.Initialize(part1.GetBody(), part2.GetBody(), new b2Vec2(anchorX, anchorY));
				} else {
					jd.Initialize(part2.GetBody(), part1.GetBody(), new b2Vec2(anchorX, anchorY));
				}
				m_joint = world.CreateJoint(jd);
				targetJointAngle = 0;
				
				isKeyDown1 = false;
				isKeyDown2 = false;
				wasKeyDown1 = false;
				wasKeyDown2 = false;
			}
		}
		
		public function CheckForBreakage(world:b2World):void {
			if (m_joint) {
				var joint:b2RevoluteJoint = (m_joint as b2RevoluteJoint);
				
				// Check joint constraints to see if the joint should break
				var dist:Number = Util.GetDist(joint.GetAnchor1().x, joint.GetAnchor1().y, joint.GetAnchor2().x, joint.GetAnchor2().y);
				if (dist > 3.0) {
					world.DestroyJoint(m_joint);
					m_joint = null;
				}
			}
		}
		
		public override function Update(world:b2World):void {
			if (m_joint && enableMotor) {
				var joint:b2RevoluteJoint = (m_joint as b2RevoluteJoint);
				if (isKeyDown1 || isKeyDown2) {
					joint.EnableMotor(true);
					
					//CE PROBLEM
					//joint.m_maxMotorTorque = Math.max(1, Math.min(30, motorStrength)) * 30;
					
					//CE FIX
					joint.m_maxMotorTorque = motorStrength * 30;
					
					part1.GetBody().WakeUp();
					part2.GetBody().WakeUp();
				}
				if (isKeyDown1 || (autoCW && !isKeyDown2)) {
					
					//CE PROBLEM
					//joint.SetMotorSpeed(Math.max(1, Math.min(30, motorSpeed)));
					
					//CE FIX
					joint.SetMotorSpeed(motorSpeed);
					
					if (isStiff && wasKeyDown1 && joint.GetJointAngle() < prevJointAngle) {
						joint.SetMotorSpeed(0/*(prevJointAngle - joint.GetJointAngle()) * 2*/);
						
						//CE PROBLEM
						//joint.m_maxMotorTorque = Math.max(1, Math.min(30, motorStrength)) * 3000;
						
						//CE FIX
						joint.m_maxMotorTorque = motorStrength * 3000;
						
					}
				} else if (isKeyDown2 || autoCCW) {
					
					//CE PROBLEM
					//joint.SetMotorSpeed(-Math.max(1, Math.min(30, motorSpeed)));
					
					//CE FIX
					joint.SetMotorSpeed(0.0 - motorSpeed);
					
					if (isStiff && wasKeyDown2 && joint.GetJointAngle() > prevJointAngle) {
						joint.SetMotorSpeed(0/*(prevJointAngle - joint.GetJointAngle()) * 2*/);
						
						//CE PROBLEM
						//joint.m_maxMotorTorque = Math.max(1, Math.min(30, motorStrength)) * 3000;
						
						//CE FIX
						joint.m_maxMotorTorque = motorStrength * 3000;
						
					}
				} else {
					if (wasKeyDown1 || wasKeyDown2) {
						targetJointAngle = joint.GetJointAngle();
					}
					joint.EnableMotor(isStiff);
					joint.SetMotorSpeed(0/*(targetJointAngle - joint.GetJointAngle()) * 2*/);
					
					//CE PROBLEM
					//joint.m_maxMotorTorque = Math.max(1, Math.min(30, motorStrength)) * 3000;
					
					//CE FIX
					joint.m_maxMotorTorque = motorStrength * 3000;
					
				}
				wasKeyDown1 = isKeyDown1;
				wasKeyDown2 = isKeyDown2;
				prevJointAngle = joint.GetJointAngle();
			}
		}
		
		public override function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			return (Util.GetDist(anchorX, anchorY, xVal, yVal) < 0.18 * 30 / scale)
		}
		
		public override function KeyInput(key:int, up:Boolean, replay:Boolean):void {
			if (key == motorCWKey) isKeyDown1 = !up;
			if (key == motorCCWKey) isKeyDown2 = !up;
		}

		public override function ToString():String {
			return "RevoluteJoint: enableMotor=" + enableMotor + ", motorCWKey=" + motorCWKey + ", motorCCWKey=" + motorCCWKey + ", motorStrength=" + motorStrength + ", motorSpeed=" + motorSpeed + ", motorLowerLimit=" + motorLowerLimit + ", motorUpperLimit=" + motorUpperLimit + ", isStiff=" + isStiff + ", " + super.ToString();
		}
	}
}