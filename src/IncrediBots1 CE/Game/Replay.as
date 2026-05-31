package Game
{
	import General.Input;
	import flash.events.KeyboardEvent;
	
	public class Replay
	{
		public var keyPresses:Array;
		public var cameraMovements:Array;
		public var syncPoints:Array;
		public var challenge:int;
		public var version:String;
		public var numFrames:int;
		public var cont:ControllerGame = null;
		
		public var keyPressIndex:int = 0;
		public var cameraMovementIndex:int = 0;
		
		public function Replay(k:Array, m:Array, s:Array, c:int, f:int, v:String)
		{
			keyPresses = k;
			cameraMovements = m;
			syncPoints = s;
			challenge = c;
			numFrames = f;
			version = v;
		}
		
		public function Update(frame:int):Boolean {
			while (keyPressIndex < keyPresses.length && keyPresses[keyPressIndex].frame == frame) {
				if (cont) cont.keyInput(keyPresses[keyPressIndex].key, keyPresses[keyPressIndex].up);
				keyPressIndex++;
			}
			while (cameraMovementIndex < cameraMovements.length && cameraMovements[cameraMovementIndex].frame == frame) {
				if (cont) {
					cont.MoveCameraForReplay(cameraMovements[cameraMovementIndex]);
				}
				cameraMovementIndex++;
			}
			if (frame % 150 == 0 && frame > 0) {
				var syncPoint:Object = syncPoints[frame / 150 - 1];
				if (cont) cont.SyncReplay(syncPoint);
			}
			return frame >= numFrames;
		}
	}
}