package Parts
{
	import Box2D.Dynamics.*;
	
	import flash.errors.IllegalOperationError;
	
	public class Part
	{
		public var isEnabled:Boolean = true;
		public var isStatic:Boolean = false;
		public var isEditable:Boolean = true;
		public var isInitted:Boolean = false;
		public var checkedCollisionGroup:Boolean = false;
		public var drawAnyway:Boolean = false;
		public var type:String;
		
		public var rotateAngle:Number;
		public var rotateOrientation:Number;
		public var dragXOff:Number;
		public var dragYOff:Number;
		
		protected function IsEnabled(p:Part, i:int, a:Array):Boolean {
			return isEnabled;
		}
		
		public virtual function Init(world:b2World, body:b2Body = null):void {
			isInitted = true;
		}
		
		public virtual function UnInit(world:b2World):void {
			isInitted = false;
		}
		
		public virtual function InsideShape(xVal:Number, yVal:Number, scale:Number):Boolean {
			throw new IllegalOperationError("abstract function Part.InsideShape() called");
		}
		
		public virtual function Move(xVal:Number, yVal:Number):void {
			throw new IllegalOperationError("abstract function Part.Move() called");
		}
		
		public virtual function RotateAround(xVal:Number, yVal:Number, angle:Number):void {
			throw new IllegalOperationError("abstract function Part.RotateAround() called");
		}
		
		public virtual function KeyInput(key:int, up:Boolean):void {
			throw new IllegalOperationError("abstract function Part.KeyInput() called");
		}
		
		public virtual function Update():void {
			throw new IllegalOperationError("abstract function Part.Update() called");
		}
		
		public virtual function GetAttachedParts(partList:Array = null):Array {
			throw new IllegalOperationError("abstract function Part.GetAttachedParts() called");
		}
		
		public virtual function IntersectsBox(boxX:Number, boxY:Number, boxW:Number, boxH:Number):Boolean {
			throw new IllegalOperationError("abstract function Part.IntersectsBox() called");
		}
		
		public virtual function GetCreditCost():int {
			throw new IllegalOperationError("abstract function Part.GetCreditCost() called");
		}
		
		public virtual function PrepareForResizing():void {
			throw new IllegalOperationError("abstract function Part.PrepareForResizing() called");
		}
		
		public virtual function ToString():String {
			return "isEnabled=" + isEnabled + ", isStatic=" + isStatic + ", isEditable=" + isEditable + ", isInitted=" + isInitted + ", type=" + type;
		}
	}
}