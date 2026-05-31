package Game
{
	public class Challenge
	{
		public var settings:SandboxSettings;
		
		public var allParts:Array = new Array();
		
		public var circlesAllowed:Boolean = true;
		public var rectanglesAllowed:Boolean = true;
		public var trianglesAllowed:Boolean = true;
		public var fixedJointsAllowed:Boolean = true;
		public var rotatingJointsAllowed:Boolean = true;
		public var slidingJointsAllowed:Boolean = true;
		public var thrustersAllowed:Boolean = true;
		public var cannonsAllowed:Boolean = true;
		
		public var fixateAllowed:Boolean = false;
		public var nonCollidingAllowed:Boolean = true;
		public var mouseDragAllowed:Boolean = false;
		public var botControlAllowed:Boolean = true;
		public var showConditions:Boolean = false;
		public var minDensity:Number = -Number.MAX_VALUE;
		public var maxDensity:Number = Number.MAX_VALUE;
		public var maxRJStrength:Number = Number.MAX_VALUE;
		public var maxRJSpeed:Number = Number.MAX_VALUE;
		public var maxSJStrength:Number = Number.MAX_VALUE;
		public var maxSJSpeed:Number = Number.MAX_VALUE;
		public var maxThrusterStrength:Number = Number.MAX_VALUE;

		public var cameraX:Number = Number.MAX_VALUE;
		public var cameraY:Number = Number.MAX_VALUE;
		public var zoomLevel:Number = Number.MAX_VALUE;

		public var buildAreas:Array = new Array();

		public var winConditions:Array = new Array();
		public var lossConditions:Array = new Array();

		public var winConditionsAnded:Boolean = true;

		public function Challenge(s:SandboxSettings)
		{
			settings = s;
		}
	}
}