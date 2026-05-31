package Game
{
	import General.Input;
	
	public class Replay
	{
		public var cameraMovements:Array;
		public var keyPresses:Array;
		public var syncPoints:Array;
		public var version:String;
		public var numFrames:int;
		public var cont:Controller = null;
		
		public var syncPointIndex:int = 0;
		public var cameraMovementIndex:int = 0;
		public var keyPressIndex:int = 0;
		
		public function Replay(m:Array, s:Array, k:Array, f:int, v:String)
		{
			cameraMovements = m;
			syncPoints = s;
			keyPresses = k;
			numFrames = f;
			version = v;
		}
		
		public function Update(frame:int):Boolean {
			while (cameraMovementIndex < cameraMovements.length && cameraMovements[cameraMovementIndex].frame == frame) {
				if (cont) cont.MoveCameraForReplay(cameraMovements[cameraMovementIndex]);
				cameraMovementIndex++;
			}
			if (syncPointIndex < syncPoints.length) {
				if (frame >= syncPoints[syncPointIndex].frame) {
					var syncPoint:Object = syncPoints[syncPointIndex];
					if (cont) cont.SyncReplay(syncPoint);
					syncPointIndex++;
				} else {
					var syncPoint1:Object = syncPoints[syncPointIndex - 1];
					var syncPoint2:Object = syncPoints[syncPointIndex];
					if (cont) cont.SyncReplay2(syncPoint1, syncPoint2);
				}
			}
			while (keyPressIndex < keyPresses.length && keyPresses[keyPressIndex].frame == frame) {
				if (cont) cont.keyInput(keyPresses[keyPressIndex].key, true);
				keyPressIndex++;
			}
			return frame >= numFrames;
		}
	}
}