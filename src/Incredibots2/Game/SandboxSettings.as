package Game
{
	public class SandboxSettings
	{
		public var gravity:Number;
		public var size:int;
		public var terrainType:int;
		public var terrainTheme:int;
		public var background:int;
		public var backgroundR:int;
		public var backgroundG:int;
		public var backgroundB:int;
		
		public static const SIZE_SMALL:int = 0;
		public static const SIZE_MEDIUM:int = 1;
		public static const SIZE_LARGE:int = 2;
		
		public static const TERRAIN_LAND:int = 0;
		public static const TERRAIN_BOX:int = 1;
		public static const TERRAIN_EMPTY:int = 2;
		
		public static const TERRAIN_GRASS:int = 0;
		public static const TERRAIN_DIRT:int = 1;
		public static const TERRAIN_SAND:int = 2;
		public static const TERRAIN_ROCK:int = 3;
		public static const TERRAIN_SNOW:int = 4;
		public static const TERRAIN_MOON:int = 5;
		public static const TERRAIN_MARS:int = 6;
		
		public static const BACKGROUND_SKY:int = 0;
		public static const BACKGROUND_SPACE:int = 1;
		public static const BACKGROUND_NIGHT:int = 2;
		public static const BACKGROUND_DUSK:int = 3;
		public static const BACKGROUND_MARS:int = 4;
		public static const BACKGROUND_SUNSET:int = 5;
		public static const BACKGROUND_SOLID_COLOUR:int = 6;
		
		public function SandboxSettings(grav:Number, s:int, type:int, theme:int, bg:int, r:int = 0, g:int = 0, b:int = 0)
		{
			gravity = grav;
			size = s;
			terrainType = type;
			terrainTheme = theme;
			background = bg;
			backgroundR = r;
			backgroundG = g;
			backgroundB = b;
		}
	}
}