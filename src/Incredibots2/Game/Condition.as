package Game
{
	import Box2D.Collision.*;
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.Math.*;
	
	import Parts.*;
	
	public class Condition
	{
		public var name:String;
		public var subject:int;
		public var object:int;
		
		public var minX:Number;
		public var maxX:Number;
		public var minY:Number;
		public var maxY:Number;
		
		public var shape1:ShapePart = null;
		public var shape1Index:int = -1;
		public var shape2:ShapePart = null;
		public var shape2Index:int = -1;
		
		public var isSatisfied:Boolean = false;
		
		public function Condition(n:String, s:int, o:int)
		{
			name = n;
			subject = s;
			object = o;
		}
		
		public function Update(parts:Array, cannonballs:Array):void {
			var minShapeX:Number = Number.MAX_VALUE, maxShapeX:Number = -Number.MAX_VALUE, minShapeY:Number = Number.MAX_VALUE, maxShapeY:Number = -Number.MAX_VALUE;
			if (subject == 0) {
				if (shape1.GetShape() is b2CircleShape) {
					var circle:b2CircleShape = (shape1.GetShape() as b2CircleShape);
					var center:b2Vec2 = b2Math.b2MulX(shape1.GetBody().GetXForm(), circle.GetLocalPosition());
					minShapeX = center.x - circle.GetRadius();
					maxShapeX = center.x + circle.GetRadius();
					minShapeY = center.y - circle.GetRadius();
					maxShapeY = center.y + circle.GetRadius();
				} else if (shape1.GetShape() is b2PolygonShape) {
					var poly:b2PolygonShape = (shape1.GetShape() as b2PolygonShape);
					var vertexCount:int = poly.GetVertexCount();
					var localVertices:Array = poly.GetVertices();
					
					for (i = 0; i < vertexCount; i++) {
						var vertex:b2Vec2 = b2Math.b2MulX(shape1.GetBody().GetXForm(), localVertices[i]);
						if (vertex.x < minShapeX) minShapeX = vertex.x;
						if (vertex.x > maxShapeX) maxShapeX = vertex.x;
						if (vertex.y < minShapeY) minShapeY = vertex.y;
						if (vertex.y > maxShapeY) maxShapeY = vertex.y;
					}
				}
				if (object == 0) {
					isSatisfied = (minShapeX > minX && maxShapeX < maxX && minShapeY > minY && maxShapeY < maxY);
				} else if (object == 1) {
					isSatisfied = (maxShapeY < minY);
				} else if (object == 2) {
					isSatisfied = (minShapeY > maxY);
				} else if (object == 3) {
					isSatisfied = (maxShapeX < minX);
				} else if (object == 4) {
					isSatisfied = (minShapeX > maxX);
				} else if (object == 5) {
					isSatisfied = false;
				}
			} else if (subject == 1) {
				parts = parts.filter(PartIsntStatic);
				if (object < 5) {
					isSatisfied = false;
					for (var i:int = 0; i < parts.length; i++) {
						minShapeX = Number.MAX_VALUE, maxShapeX = -Number.MAX_VALUE, minShapeY = Number.MAX_VALUE, maxShapeY = -Number.MAX_VALUE;
						if (parts[i].GetShape() is b2CircleShape) {
							circle = (parts[i].GetShape() as b2CircleShape);
							center = b2Math.b2MulX(parts[i].GetBody().GetXForm(), circle.GetLocalPosition());
							minShapeX = center.x - circle.GetRadius();
							maxShapeX = center.x + circle.GetRadius();
							minShapeY = center.y - circle.GetRadius();
							maxShapeY = center.y + circle.GetRadius();
						} else if (parts[i].GetShape() is b2PolygonShape) {
							poly = (parts[i].GetShape() as b2PolygonShape);
							vertexCount = poly.GetVertexCount();
							localVertices = poly.GetVertices();
							
							for (var j:int = 0; j < vertexCount; j++) {
								vertex = b2Math.b2MulX(parts[i].GetBody().GetXForm(), localVertices[j]);
								if (vertex.x < minShapeX) minShapeX = vertex.x;
								if (vertex.x > maxShapeX) maxShapeX = vertex.x;
								if (vertex.y < minShapeY) minShapeY = vertex.y;
								if (vertex.y > maxShapeY) maxShapeY = vertex.y;
							}
						}
						if (object == 0) {
							if (minShapeX > minX && maxShapeX < maxX && minShapeY > minY && maxShapeY < maxY) isSatisfied = true;
						} else if (object == 1) {
							if (maxShapeY < minY) isSatisfied = true;
						} else if (object == 2) {
							if (minShapeY > maxY) isSatisfied = true;
						} else if (object == 3) {
							if (maxShapeX < minX) isSatisfied = true;
						} else if (object == 4) {
							if (minShapeX > maxX) isSatisfied = true;
						}
					}
					for (i = 0; i < cannonballs.length; i++) {
						circle = (cannonballs[i].GetShapeList() as b2CircleShape);
						center = b2Math.b2MulX(cannonballs[i].GetXForm(), circle.GetLocalPosition());
						minShapeX = center.x - circle.GetRadius();
						maxShapeX = center.x + circle.GetRadius();
						minShapeY = center.y - circle.GetRadius();
						maxShapeY = center.y + circle.GetRadius();
						if (object == 0) {
							if (minShapeX > minX && maxShapeX < maxX && minShapeY > minY && maxShapeY < maxY) isSatisfied = true;
						} else if (object == 1) {
							if (maxShapeY < minY) isSatisfied = true;
						} else if (object == 2) {
							if (minShapeY > maxY) isSatisfied = true;
						} else if (object == 3) {
							if (maxShapeX < minX) isSatisfied = true;
						} else if (object == 4) {
							if (minShapeX > maxX) isSatisfied = true;
						}
					}
				} else if (object == 5) {
					isSatisfied = false;
				}
			} else if (subject == 2) {
				parts = parts.filter(PartIsEditable).filter(PartIsntStatic);
				if (parts.length == 0) {
					isSatisfied = false;
					return;
				}
				if (object < 5) {
					isSatisfied = true;
					for (i = 0; i < parts.length; i++) {
						minShapeX = Number.MAX_VALUE, maxShapeX = -Number.MAX_VALUE, minShapeY = Number.MAX_VALUE, maxShapeY = -Number.MAX_VALUE;
						if (parts[i].GetShape() is b2CircleShape) {
							circle = (parts[i].GetShape() as b2CircleShape);
							center = b2Math.b2MulX(parts[i].GetBody().GetXForm(), circle.GetLocalPosition());
							minShapeX = center.x - circle.GetRadius();
							maxShapeX = center.x + circle.GetRadius();
							minShapeY = center.y - circle.GetRadius();
							maxShapeY = center.y + circle.GetRadius();
						} else if (parts[i].GetShape() is b2PolygonShape) {
							poly = (parts[i].GetShape() as b2PolygonShape);
							vertexCount = poly.GetVertexCount();
							localVertices = poly.GetVertices();
							
							for (j = 0; j < vertexCount; j++) {
								vertex = b2Math.b2MulX(parts[i].GetBody().GetXForm(), localVertices[j]);
								if (vertex.x < minShapeX) minShapeX = vertex.x;
								if (vertex.x > maxShapeX) maxShapeX = vertex.x;
								if (vertex.y < minShapeY) minShapeY = vertex.y;
								if (vertex.y > maxShapeY) maxShapeY = vertex.y;
							}
						}
						if (object == 0) {
							if (minShapeX < minX || maxShapeX > maxX || minShapeY < minY || maxShapeY > maxY) isSatisfied = false;
						} else if (object == 1) {
							if (maxShapeY > minY) isSatisfied = false;
						} else if (object == 2) {
							if (minShapeY < maxY) isSatisfied = false;
						} else if (object == 3) {
							if (maxShapeX > minX) isSatisfied = false;
						} else if (object == 4) {
							if (minShapeX < maxX) isSatisfied = false;
						}
					}
				} else if (object == 5) {
					isSatisfied = false;
				}
			} else if (subject == 3) {
				parts = parts.filter(PartIsntEditable).filter(PartIsntStatic);
				if (object < 5) {
					isSatisfied = false;
					for (i = 0; i < parts.length; i++) {
						minShapeX = Number.MAX_VALUE, maxShapeX = -Number.MAX_VALUE, minShapeY = Number.MAX_VALUE, maxShapeY = -Number.MAX_VALUE;
						if (parts[i].GetShape() is b2CircleShape) {
							circle = (parts[i].GetShape() as b2CircleShape);
							center = b2Math.b2MulX(parts[i].GetBody().GetXForm(), circle.GetLocalPosition());
							minShapeX = center.x - circle.GetRadius();
							maxShapeX = center.x + circle.GetRadius();
							minShapeY = center.y - circle.GetRadius();
							maxShapeY = center.y + circle.GetRadius();
						} else if (parts[i].GetShape() is b2PolygonShape) {
							poly = (parts[i].GetShape() as b2PolygonShape);
							vertexCount = poly.GetVertexCount();
							localVertices = poly.GetVertices();
							
							for (j = 0; j < vertexCount; j++) {
								vertex = b2Math.b2MulX(parts[i].GetBody().GetXForm(), localVertices[j]);
								if (vertex.x < minShapeX) minShapeX = vertex.x;
								if (vertex.x > maxShapeX) maxShapeX = vertex.x;
								if (vertex.y < minShapeY) minShapeY = vertex.y;
								if (vertex.y > maxShapeY) maxShapeY = vertex.y;
							}
						}
						if (object == 0) {
							if (minShapeX > minX && maxShapeX < maxX && minShapeY > minY && maxShapeY < maxY) isSatisfied = true;
						} else if (object == 1) {
							if (maxShapeY < minY) isSatisfied = true;
						} else if (object == 2) {
							if (minShapeY > maxY) isSatisfied = true;
						} else if (object == 3) {
							if (maxShapeX < minX) isSatisfied = true;
						} else if (object == 4) {
							if (minShapeX > maxX) isSatisfied = true;
						}
					}
				} else if (object == 5) {
					isSatisfied = false;
				}
			} else {
				if (object < 5) {
					isSatisfied = false;
					for (i = 0; i < cannonballs.length; i++) {
						circle = (cannonballs[i].GetShapeList() as b2CircleShape);
						center = b2Math.b2MulX(cannonballs[i].GetXForm(), circle.GetLocalPosition());
						minShapeX = center.x - circle.GetRadius();
						maxShapeX = center.x + circle.GetRadius();
						minShapeY = center.y - circle.GetRadius();
						maxShapeY = center.y + circle.GetRadius();
						if (object == 0) {
							if (minShapeX > minX && maxShapeX < maxX && minShapeY > minY && maxShapeY < maxY) isSatisfied = true;
						} else if (object == 1) {
							if (maxShapeY < minY) isSatisfied = true;
						} else if (object == 2) {
							if (minShapeY > maxY) isSatisfied = true;
						} else if (object == 3) {
							if (maxShapeX < minX) isSatisfied = true;
						} else if (object == 4) {
							if (minShapeX > maxX) isSatisfied = true;
						}
					}
				}
			}
		}
		
		public function ContactAdded(point:b2ContactPoint, parts:Array, cannonballs:Array):void {
			if (object == 5 || object == 6) {
				if (subject == 0) {
					if ((point.shape1 == shape1.GetShape() && point.shape2 == shape2.GetShape()) || (point.shape1 == shape2.GetShape() && point.shape2 == shape1.GetShape())) isSatisfied = true;
				} else if (subject == 1) {
					if (point.shape1 == shape2.GetShape() || point.shape2 == shape2.GetShape()) isSatisfied = true;
				} else if (subject == 2) {
					if (point.shape1 == shape2.GetShape() || point.shape2 == shape2.GetShape()) {
						parts = parts.filter(PartIsEditable);
						for (var i:int = 0; i < parts.length; i++) {
							if (point.shape1 == parts[i].GetShape() || point.shape2 == parts[i].GetShape()) isSatisfied = true;
						}
					}
				} else if (subject == 3) {
					if (point.shape1 == shape2.GetShape() || point.shape2 == shape2.GetShape()) {
						parts = parts.filter(PartIsntEditable);
						for (i = 0; i < parts.length; i++) {
							if (point.shape1 == parts[i].GetShape() || point.shape2 == parts[i].GetShape()) isSatisfied = true;
						}
					}
				} else {
					if (point.shape1 == shape2.GetShape() || point.shape2 == shape2.GetShape()) {
						for (i = 0; i < cannonballs.length; i++) {
							if (point.shape1 == cannonballs[i].GetShapeList() || point.shape2 == cannonballs[i].GetShapeList()) {
								isSatisfied = true;
							}
						}
					}
				}
			}
		}
		
		private function PartIsntStatic(p:Part, index:int, array:Array):Boolean {
			return (p is ShapePart && !p.isStatic);
		}
		
		private function PartIsEditable(p:Part, index:int, array:Array):Boolean {
			return (p is ShapePart && p.isEditable);
		}
		
		private function PartIsntEditable(p:Part, index:int, array:Array):Boolean {
			return (p is ShapePart && !p.isEditable);
		}
	}
}