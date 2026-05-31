package Game
{
	public class Robot
	{
		public var allParts:Array;
		public var settings:SandboxSettings = null;
		public var challenge:Challenge = null;

		public var cameraX:Number = Number.MAX_VALUE;
		public var cameraY:Number = Number.MAX_VALUE;
		public var zoomLevel:Number = Number.MAX_VALUE;
		
		public function Robot(parts:Array, s:SandboxSettings = null, x:Number = Number.MAX_VALUE, y:Number = Number.MAX_VALUE, zoom:Number = Number.MAX_VALUE)
		{
			allParts = parts;
			settings = s;
			cameraX = x;
			cameraY = y;
			zoomLevel = zoom;
		}
	}
}