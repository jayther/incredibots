package Game
{
	public class KeyPress
	{
		public var frame:int;
		public var key:int;
		public var up:Boolean;
		
		public function KeyPress(f:int, k:int, u:Boolean) {
			frame = f;
			key = k;
			up = u;
		}
	}
}