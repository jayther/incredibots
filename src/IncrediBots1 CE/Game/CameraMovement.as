package Game
{
	public class CameraMovement
	{
		public var frame:int;
		public var x:Number;
		public var y:Number;
		public var scale:Number;
		
		public function CameraMovement(f:int, xOff:Number, yOff:Number, drawScale:Number)
		{
			frame = f;
			x = xOff;
			y = yOff;
			scale = drawScale;
		}
	}
}