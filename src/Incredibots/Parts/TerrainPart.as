package Parts
{
	import Box2D.Collision.Shapes.*;
	import Box2D.Dynamics.*;
	
	public class TerrainPart extends Part
	{
		public var vertices:Array;
		private var m_chain:b2StaticEdgeChain;
		
		public function TerrainPart(verts:Array)
		{
			vertices = verts;
		}
		
		public override function Init(world:b2World, body:b2Body = null):void {
			if (isInitted) return;
			super.Init(world);

			var chainDef:b2StaticEdgeChainDef = new b2StaticEdgeChainDef();
			chainDef.vertices = vertices;
			chainDef.vertexCount = vertices.length;
			m_chain = new b2StaticEdgeChain(chainDef, world);
		}
		
		public override function Update():void {
			
		}
		
		public override function KeyInput(key:int, up:Boolean):void {
			
		}
		
		public override function UnInit(world:b2World):void {
			if (!isInitted) return;
			super.UnInit(world);
			if (m_chain) {
				m_chain = null;
			}
		}
		
		public override function ToString():String {
			return "TerrainPart: " + super.ToString();
		}
	}
}