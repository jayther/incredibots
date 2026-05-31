package Game
{
	import Box2D.Collision.*;
	import Box2D.Collision.Shapes.*;
	import Box2D.Common.*;
	import Box2D.Common.Math.*;
	import Box2D.Dynamics.*;
	import Box2D.Dynamics.Joints.*;
	
	import General.Util;
	
	import Parts.*;
	
	import flash.text.TextFormat;

	public class Draw extends b2DebugDraw
	{
		static private var s_jointColor:b2Color = new b2Color(0.4, 0.8, 0.8);
		static private var s_selectedColor:b2Color = new b2Color(0.9, 0.4, 0.4);
		static private var s_normalColor:b2Color = new b2Color(0.5, 0.5, 0.5);
		static private var s_uneditableColor:b2Color = new b2Color(0.6, 0.6, 0.6);
		static private var s_jointCreatingColor:b2Color = new b2Color(0.4, 0.4, 0.9);
		static private var s_staticColor:b2Color = new b2Color(0.4, 0.9, 0.4);
		static private var s_staticEditableColor:b2Color = new b2Color(0.6, 0.8, 0.6);
		private var m_world:b2World;
		
		public function DrawWorld(allParts:Array, selectedParts:Array, world:b2World, notStarted:Boolean, drawStatic:Boolean = true, showJoints:Boolean = true, showOutlines:Boolean = true, challenge:Challenge = null):void {
			m_world = world;
			
			var i:int;

			if (challenge && (notStarted || challenge.showConditions)) {
				for (i = 0; i < challenge.winConditions.length; i++) {
					if (challenge.winConditions[i].object == 0) {
						vertices = new Array(4);
						vertices[0] = new b2Vec2(challenge.winConditions[i].minX, challenge.winConditions[i].minY);
						vertices[1] = new b2Vec2(challenge.winConditions[i].minX, challenge.winConditions[i].maxY);
						vertices[2] = new b2Vec2(challenge.winConditions[i].maxX, challenge.winConditions[i].maxY);
						vertices[3] = new b2Vec2(challenge.winConditions[i].maxX, challenge.winConditions[i].minY);
						if (drawColours) m_fillAlpha = 0.2;
						DrawSolidPolygon(vertices, 4, new b2Color(0.5, 0.8, 0.5));
					} else if (challenge.winConditions[i].object < 5) {
						DrawSolidSegment(new b2Vec2(challenge.winConditions[i].minX, challenge.winConditions[i].minY), new b2Vec2(challenge.winConditions[i].maxX, challenge.winConditions[i].maxY), DarkenColour(new b2Color(0.5, 0.8, 0.5)));
					}
				}
				for (i = 0; i < challenge.lossConditions.length; i++) {
					if (challenge.lossConditions[i].object == 0) {
						vertices = new Array(4);
						vertices[0] = new b2Vec2(challenge.lossConditions[i].minX, challenge.lossConditions[i].minY);
						vertices[1] = new b2Vec2(challenge.lossConditions[i].minX, challenge.lossConditions[i].maxY);
						vertices[2] = new b2Vec2(challenge.lossConditions[i].maxX, challenge.lossConditions[i].maxY);
						vertices[3] = new b2Vec2(challenge.lossConditions[i].maxX, challenge.lossConditions[i].minY);
						if (drawColours) m_fillAlpha = 0.2;
						DrawSolidPolygon(vertices, 4, new b2Color(0.7, 0.7, 0.8));
					} else if (challenge.lossConditions[i].object < 5) {
						DrawSolidSegment(new b2Vec2(challenge.lossConditions[i].minX, challenge.lossConditions[i].minY), new b2Vec2(challenge.lossConditions[i].maxX, challenge.lossConditions[i].maxY), DarkenColour(new b2Color(0.7, 0.7, 0.8)));
					}
				}
			}

			if (notStarted) {
				if (drawColours && showOutlines) {
					for (i = 0; i < allParts.length; i++) {
						if (!allParts[i].isStatic || allParts[i].isEditable || drawStatic || allParts[i].drawAnyway) {
							if (allParts[i] is ShapePart && allParts[i].terrain && allParts[i].outline) {
								var myColor:b2Color = s_normalColor;
								var isHighlighted:Boolean = false;
								if (drawColours) {
									myColor = new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0);
									if ((allParts[i] is ShapePart && allParts[i].highlightForJoint) || Util.ObjectInArray(allParts[i], selectedParts)) isHighlighted = true;
								} else {
									if (!allParts[i].isEditable) myColor = s_uneditableColor;
									if (allParts[i].isStatic && allParts[i].isEditable) myColor = s_staticEditableColor;
									if (Util.ObjectInArray(allParts[i], selectedParts)) myColor = s_selectedColor;
									if (allParts[i].isStatic && !allParts[i].isEditable) myColor = s_staticColor;
									if (allParts[i] is ShapePart && allParts[i].highlightForJoint) myColor = s_jointCreatingColor;
								}
								
								myColor = DarkenColour(myColor);
								if (isHighlighted) myColor = DarkenColour(myColor);
								var thickness:Number = Math.max(0.1, (m_lineThickness * Math.pow(m_drawScale, 0.5)) / 8);
								if (allParts[i] is Circle) {
									var circ:Circle = (allParts[i] as Circle);
									m_fillAlpha = circ.opacity / 255.0;
									DrawSolidCircle(new b2Vec2(circ.centerX, circ.centerY), circ.radius + thickness * 0.8, new b2Vec2(Math.cos(circ.angle), Math.sin(circ.angle)), myColor, false, false);
								} else if (allParts[i] is Rectangle) {
									var rect:Rectangle = (allParts[i] as Rectangle);
									m_fillAlpha = rect.opacity / 255.0;
									DrawSolidPolygon(rect.GetVerticesForOutline(thickness), 4, myColor, false, false);
								} else if (allParts[i] is Triangle) {
									var tri:Triangle = (allParts[i] as Triangle);
									m_fillAlpha = tri.opacity / 255.0;
									DrawSolidPolygon(tri.GetVerticesForOutline(thickness), 3, myColor, false, false);
								} else if (allParts[i] is Cannon) {
									var ca:Cannon = (allParts[i] as Cannon);
									m_fillAlpha = ca.opacity / 255.0;
									DrawSolidPolygon(ca.GetVerticesForOutline(thickness), 4, myColor, false, false);
								}
							}
						}
					}
				}
				for (i = 0; i < allParts.length; i++) {
					if (!allParts[i].isStatic || allParts[i].isEditable || drawStatic || allParts[i].drawAnyway) {
						if (allParts[i] is ShapePart || allParts[i] is PrismaticJoint) {
							myColor = s_normalColor;
							isHighlighted = false;
							if (drawColours) {
								myColor = new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0);
								if ((allParts[i] is ShapePart && allParts[i].highlightForJoint) || Util.ObjectInArray(allParts[i], selectedParts)) isHighlighted = true;
							} else {
								if (allParts[i] is JointPart) myColor = s_jointColor;
								if (!allParts[i].isEditable) myColor = s_uneditableColor;
								if (allParts[i].isStatic && allParts[i].isEditable) myColor = s_staticEditableColor;
								if (Util.ObjectInArray(allParts[i], selectedParts)) myColor = s_selectedColor;
								if (allParts[i].isStatic && !allParts[i].isEditable) myColor = s_staticColor;
								if (allParts[i] is ShapePart && allParts[i].highlightForJoint) myColor = s_jointCreatingColor;
							}

							if (allParts[i] is Circle) {
								circ = (allParts[i] as Circle);
								if (drawColours) m_fillAlpha = circ.opacity / 255.0;
								DrawSolidCircle(new b2Vec2(circ.centerX, circ.centerY), circ.radius, new b2Vec2(Math.cos(circ.angle), Math.sin(circ.angle)), myColor, isHighlighted, circ.outline && (!circ.terrain || !drawColours) && showOutlines);
							} else if (allParts[i] is Rectangle) {
								rect = (allParts[i] as Rectangle);
								if (drawColours) m_fillAlpha = rect.opacity / 255.0;
								DrawSolidPolygon(rect.GetVertices(), 4, myColor, isHighlighted, rect.outline && (!rect.terrain || !drawColours) && showOutlines);
							} else if (allParts[i] is Triangle) {
								tri = (allParts[i] as Triangle);
								if (drawColours) m_fillAlpha = tri.opacity / 255.0;
								DrawSolidPolygon(tri.GetVertices(), 3, myColor, isHighlighted, tri.outline && (!tri.terrain || !drawColours) && showOutlines);
							} else if (allParts[i] is Cannon) {
								ca = (allParts[i] as Cannon);
								if (drawColours) m_fillAlpha = ca.opacity / 255.0;
								DrawSolidCannon(ca.GetVertices(), 4, myColor, isHighlighted, ca.outline && (!ca.terrain || !drawColours) && showOutlines);
							} else if (allParts[i] is PrismaticJoint) {
								var pjoint:PrismaticJoint = (allParts[i] as PrismaticJoint);
								var x1:Number = pjoint.anchorX - pjoint.axis.x * pjoint.initLength / 2;
								var y1:Number = pjoint.anchorY - pjoint.axis.y * pjoint.initLength / 2;
								var x2:Number = pjoint.anchorX + pjoint.axis.x * pjoint.initLength / 2;
								var y2:Number = pjoint.anchorY + pjoint.axis.y * pjoint.initLength / 2;
								
								var angle:Number = Math.atan2(pjoint.axis.y, pjoint.axis.x);
								
								if (drawColours) m_fillAlpha = pjoint.opacity / 255.0;
								
								verts = new Array();
								verts[0] = new b2Vec2(x1 - 0.25, y1 - 0.05);
								verts[1] = new b2Vec2(x1 + 0.25, y1 - 0.05);
								verts[2] = new b2Vec2(x1 + 0.25, y1 + 0.05);
								verts[3] = new b2Vec2(x1 - 0.25, y1 + 0.05);
								var dist:Number = Math.sqrt(0.25 * 0.25 + 0.05 * 0.05);
								for (j = 0; j < 4; j++) {
									var vertAngle:Number = Math.atan2(verts[j].y - y1, verts[j].x - x1);
									vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
									verts[j].x = x1 + dist * Math.cos(vertAngle);
									verts[j].y = y1 + dist * Math.sin(vertAngle);
								}
								DrawSolidPolygon(verts, 4, myColor, isHighlighted, pjoint.outline && showOutlines);
								
								dist = Math.sqrt(0.2 * 0.2 + pjoint.initLength * pjoint.initLength / 4);
								var centerX:Number = x1 + dist * Math.cos(Math.atan2(-pjoint.initLength / 2, -0.2) + angle + Math.PI / 2);
								var centerY:Number = y1 + dist * Math.sin(Math.atan2(-pjoint.initLength / 2, -0.2) + angle + Math.PI / 2);
								verts[0] = new b2Vec2(x1 - 0.05, y1 - pjoint.initLength / 2);
								verts[1] = new b2Vec2(x1 + 0.05, y1 - pjoint.initLength / 2);
								verts[2] = new b2Vec2(x1 + 0.05, y1 + pjoint.initLength / 2);
								verts[3] = new b2Vec2(x1 - 0.05, y1 + pjoint.initLength / 2);
								dist = Math.sqrt(0.05 * 0.05 + pjoint.initLength * pjoint.initLength / 4);
								for (j = 0; j < 4; j++) {
									vertAngle = Math.atan2(verts[j].y - y1, verts[j].x - x1);
									vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
									verts[j].x = centerX + dist * Math.cos(vertAngle);
									verts[j].y = centerY + dist * Math.sin(vertAngle);
								}
								DrawSolidPolygon(verts, 4, myColor, isHighlighted, pjoint.outline && showOutlines);
								
								dist = Math.sqrt(0.2 * 0.2 + pjoint.initLength * pjoint.initLength / 4);
								centerX = x1 + dist * Math.cos(Math.atan2(-pjoint.initLength / 2, 0.2) + angle + Math.PI / 2);
								centerY = y1 + dist * Math.sin(Math.atan2(-pjoint.initLength / 2, 0.2) + angle + Math.PI / 2);
								verts[0] = new b2Vec2(x1 - 0.05, y1 - pjoint.initLength / 2);
								verts[1] = new b2Vec2(x1 + 0.05, y1 - pjoint.initLength / 2);
								verts[2] = new b2Vec2(x1 + 0.05, y1 + pjoint.initLength / 2);
								verts[3] = new b2Vec2(x1 - 0.05, y1 + pjoint.initLength / 2);
								dist = Math.sqrt(0.05 * 0.05 + pjoint.initLength * pjoint.initLength / 4);
								for (j = 0; j < 4; j++) {
									vertAngle = Math.atan2(verts[j].y - y1, verts[j].x - x1);
									vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
									verts[j].x = centerX + dist * Math.cos(vertAngle);
									verts[j].y = centerY + dist * Math.sin(vertAngle);
								}
								DrawSolidPolygon(verts, 4, myColor, isHighlighted, pjoint.outline && showOutlines);
								
								dist = Math.sqrt(0.15 * 0.15 + pjoint.initLength * pjoint.initLength);
								centerX = x1 + dist * Math.cos(Math.atan2(-pjoint.initLength, -0.15) + angle + Math.PI / 2);
								centerY = y1 + dist * Math.sin(Math.atan2(-pjoint.initLength, -0.15) + angle + Math.PI / 2);
								verts[0] = new b2Vec2(x1 - 0.1, y1 - 0.05);
								verts[1] = new b2Vec2(x1 + 0.1, y1 - 0.05);
								verts[2] = new b2Vec2(x1 + 0.1, y1 + 0.05);
								verts[3] = new b2Vec2(x1 - 0.1, y1 + 0.05);
								dist = Math.sqrt(0.1 * 0.1 + 0.05 * 0.05);
								for (j = 0; j < 4; j++) {
									vertAngle = Math.atan2(verts[j].y - y1, verts[j].x - x1);
									vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
									verts[j].x = centerX + dist * Math.cos(vertAngle);
									verts[j].y = centerY + dist * Math.sin(vertAngle);
								}
								DrawSolidPolygon(verts, 4, myColor, isHighlighted, pjoint.outline && showOutlines);
								
								dist = Math.sqrt(0.15 * 0.15 + pjoint.initLength * pjoint.initLength);
								centerX = x1 + dist * Math.cos(Math.atan2(-pjoint.initLength, 0.15) + angle + Math.PI / 2);
								centerY = y1 + dist * Math.sin(Math.atan2(-pjoint.initLength, 0.15) + angle + Math.PI / 2);
								verts[0] = new b2Vec2(x1 - 0.1, y1 - 0.05);
								verts[1] = new b2Vec2(x1 + 0.1, y1 - 0.05);
								verts[2] = new b2Vec2(x1 + 0.1, y1 + 0.05);
								verts[3] = new b2Vec2(x1 - 0.1, y1 + 0.05);
								dist = Math.sqrt(0.1 * 0.1 + 0.05 * 0.05);
								for (j = 0; j < 4; j++) {
									vertAngle = Math.atan2(verts[j].y - y1, verts[j].x - x1);
									vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
									verts[j].x = centerX + dist * Math.cos(vertAngle);
									verts[j].y = centerY + dist * Math.sin(vertAngle);
								}
								DrawSolidPolygon(verts, 4, myColor, isHighlighted, pjoint.outline && showOutlines);
								
								dist = pjoint.initLength / 2 - 0.1;
								centerX = x2 + dist * Math.cos(Math.atan2(pjoint.initLength / 2 - 0.1, 0) + angle + Math.PI / 2);
								centerY = y2 + dist * Math.sin(Math.atan2(pjoint.initLength / 2 - 0.1, 0) + angle + Math.PI / 2);
								verts[0] = new b2Vec2(x2 - 0.05, y2 - pjoint.initLength / 2);
								verts[1] = new b2Vec2(x2 + 0.05, y2 - pjoint.initLength / 2);
								verts[2] = new b2Vec2(x2 + 0.05, y2 + pjoint.initLength / 2);
								verts[3] = new b2Vec2(x2 - 0.05, y2 + pjoint.initLength / 2);
								dist = Math.sqrt(0.05 * 0.05 + pjoint.initLength * pjoint.initLength / 4);
								for (j = 0; j < 4; j++) {
									vertAngle = Math.atan2(verts[j].y - y2, verts[j].x - x2);
									vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
									verts[j].x = centerX + dist * Math.cos(vertAngle);
									verts[j].y = centerY + dist * Math.sin(vertAngle);
								}
								DrawSolidPolygon(verts, 4, myColor, isHighlighted, pjoint.outline && showOutlines);
								
								dist = pjoint.initLength - 0.1;
								centerX = x2 + dist * Math.cos(Math.atan2(pjoint.initLength - 0.1, 0) + angle + Math.PI / 2);
								centerY = y2 + dist * Math.sin(Math.atan2(pjoint.initLength - 0.1, 0) + angle + Math.PI / 2);
								verts[0] = new b2Vec2(x2 - 0.15, y2 - 0.05);
								verts[1] = new b2Vec2(x2 + 0.15, y2 - 0.05);
								verts[2] = new b2Vec2(x2 + 0.15, y2 + 0.05);
								verts[3] = new b2Vec2(x2 - 0.15, y2 + 0.05);
								dist = Math.sqrt(0.05 * 0.05 + 0.15 * 0.15);
								for (j = 0; j < 4; j++) {
									vertAngle = Math.atan2(verts[j].y - y2, verts[j].x - x2);
									vertAngle = Util.NormalizeAngle(angle + vertAngle + Math.PI / 2);
									verts[j].x = centerX + dist * Math.cos(vertAngle);
									verts[j].y = centerY + dist * Math.sin(vertAngle);
								}
								DrawSolidPolygon(verts, 4, myColor, isHighlighted, pjoint.outline && showOutlines);
							}
						}
					}
				}
				if (showJoints) {
					for (i = 0; i < allParts.length; i++) {
						if (allParts[i] is JointPart || allParts[i] is Thrusters) {
							myColor = s_jointColor;
							if (!allParts[i].isEditable) myColor = s_uneditableColor;
							if (allParts[i].isStatic && allParts[i].isEditable) myColor = s_staticEditableColor;
							if (Util.ObjectInArray(allParts[i], selectedParts)) myColor = s_selectedColor;
							if (allParts[i].isStatic && !allParts[i].isEditable) myColor = s_staticColor;
							if (allParts[i] is ShapePart && allParts[i].highlightForJoint) myColor = s_jointCreatingColor;
							
							if (allParts[i] is FixedJoint) {
								var fjoint:FixedJoint = (allParts[i] as FixedJoint);
								for (var j:int = 0; j < 2; j++) {
									var verts:Array = new Array();
									verts[0] = new b2Vec2(fjoint.anchorX - 0.075 * (j + 1) * 30 / m_drawScale, fjoint.anchorY - 0.075 * (j + 1) * 30 / m_drawScale);
									verts[1] = new b2Vec2(fjoint.anchorX - 0.075 * (j + 1) * 30 / m_drawScale, fjoint.anchorY + 0.075 * (j + 1) * 30 / m_drawScale);
									verts[2] = new b2Vec2(fjoint.anchorX + 0.075 * (j + 1) * 30 / m_drawScale, fjoint.anchorY + 0.075 * (j + 1) * 30 / m_drawScale);
									verts[3] = new b2Vec2(fjoint.anchorX + 0.075 * (j + 1) * 30 / m_drawScale, fjoint.anchorY - 0.075 * (j + 1) * 30 / m_drawScale);
									DrawPolygon(verts, 4, myColor);
								}
							} else if (allParts[i] is RevoluteJoint) {
								var rjoint:RevoluteJoint = (allParts[i] as RevoluteJoint);
								DrawCircle(new b2Vec2(rjoint.anchorX, rjoint.anchorY), 0.075 * 30 / m_drawScale, myColor);
								DrawCircle(new b2Vec2(rjoint.anchorX, rjoint.anchorY), 0.15 * 30 / m_drawScale, myColor);
							} else if (allParts[i] is Thrusters) {
								var t:Thrusters = (allParts[i] as Thrusters);
								for (j = 0; j < 2; j++) {
									verts = new Array();
									verts[0] = new b2Vec2(t.centerX + 0.2 * Math.cos(t.angle) * (j + 1) * 30 / m_drawScale, t.centerY + 0.2 * Math.sin(t.angle) * (j + 1) * 30 / m_drawScale);
									verts[1] = new b2Vec2(t.centerX + 0.1 * Math.cos(t.angle + 2 * Math.PI / 3) * (j + 1) * 30 / m_drawScale, t.centerY + 0.1 * Math.sin(t.angle + 2 * Math.PI / 3) * (j + 1) * 30 / m_drawScale);
									verts[2] = new b2Vec2(t.centerX + 0.1 * Math.cos(t.angle + 4 * Math.PI / 3) * (j + 1) * 30 / m_drawScale, t.centerY + 0.1 * Math.sin(t.angle + 4 * Math.PI / 3) * (j + 1) * 30 / m_drawScale);
									DrawPolygon(verts, 3, myColor);
								}
							}
						}
					}
				}
			} else {
				var selectedBody:b2Body = null;
				
				var flags:uint = GetFlags();
			
				var b:b2Body;
				var s:b2Shape;
				var jnt:b2Joint;
				var bp:b2BroadPhase;
				var xf:b2XForm;

				if (drawColours && showOutlines) {
					for (i = 0; i < allParts.length; i++) {
						if (!allParts[i].isStatic || allParts[i].isEditable || drawStatic || allParts[i].drawAnyway) {
							if (allParts[i] is ShapePart && allParts[i].terrain && allParts[i].outline) {
								xf = allParts[i].GetBody().GetXForm();
								if (allParts[i] is Cannon) DrawCannonForOutline(allParts[i].GetShape(), xf, new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0), allParts[i].opacity / 255.0);
								else DrawShapeForOutline(allParts[i].GetShape(), xf, new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0), allParts[i].opacity / 255.0);
							}
						}
					}
				}
				for (i = 0; i < allParts.length; i++) {
					if (!allParts[i].isStatic || allParts[i].isEditable || drawStatic || allParts[i].drawAnyway) {
						if (allParts[i] is ShapePart) {
							xf = allParts[i].GetBody().GetXForm();
							if (drawColours) {
								if (allParts[i] is Cannon) DrawCannon(allParts[i].GetShape(), xf, new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0), allParts[i].opacity / 255.0, showOutlines);
								else DrawShape(allParts[i].GetShape(), xf, new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0), allParts[i].opacity / 255.0, showOutlines);
							} else if (allParts[i].isStatic) {
								if (allParts[i] is Cannon) DrawCannon(allParts[i].GetShape(), xf, s_staticColor, 1, showOutlines);
								else DrawShape(allParts[i].GetShape(), xf, s_staticColor, 1, showOutlines);
							} else {
								if (allParts[i] is Cannon) DrawCannon(allParts[i].GetShape(), xf, s_normalColor, 1, showOutlines);
								else DrawShape(allParts[i].GetShape(), xf, s_normalColor, 1, showOutlines);
							}
						} else if (allParts[i] is PrismaticJoint) {
							var shapes:Array = allParts[i].GetShapes();
							for (j = 0; j < shapes.length; j++) {
								xf = shapes[j].GetBody().GetXForm();
								if (drawColours) {
									DrawShape(shapes[j], xf, new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0), allParts[i].opacity / 255.0, showOutlines);
								} else if (allParts[i].isStatic) {
									DrawShape(shapes[j], xf, s_staticColor, 1, showOutlines);
								} else {
									DrawShape(shapes[j], xf, s_normalColor, 1, showOutlines);
								}
							}
						}
					}
					
					if (allParts[i] is Cannon) {
						for (j = 0; j < allParts[i].cannonballs.length; j++) {
							xf = allParts[i].cannonballs[j].GetXForm();
							if (drawColours) {
								DrawShape(allParts[i].cannonballs[j].GetShapeList(), xf, new b2Color(allParts[i].blue / 255.0, allParts[i].green / 255.0, allParts[i].red / 255.0), allParts[i].opacity / 255.0, showOutlines, true);
							} else {
								DrawShape(allParts[i].cannonballs[j].GetShapeList(), xf, s_normalColor, 1, showOutlines, true);
							}
						}
					}
				}
			}
			
			for (i = 0; i < allParts.length; i++) {
				if (allParts[i] is TextPart) {
					allParts[i].m_textField.visible = (notStarted || allParts[i].alwaysVisible || allParts[i].displayKeyPressed);
					allParts[i].m_textField.x = allParts[i].x * m_drawScale - m_drawXOff;
					allParts[i].m_textField.y = allParts[i].y * m_drawScale - m_drawYOff;
					allParts[i].m_textField.width = allParts[i].w * m_drawScale;
					allParts[i].m_textField.height = allParts[i].h * m_drawScale;
					var format:TextFormat = new TextFormat();
					format.size = (allParts[i].scaleWithZoom ? (allParts[i].size * m_drawScale / 30) : allParts[i].size);
					format.color = allParts[i].red << 16 | allParts[i].green << 8 | allParts[i].blue;
					format.font = Main.GLOBAL_FONT;
					allParts[i].m_textField.setTextFormat(format);
					allParts[i].m_textField.setSelection(0, 0);
					if (notStarted) {
						var selected:Boolean = Util.ObjectInArray(allParts[i], selectedParts);
						var color:b2Color = (selected ? new b2Color(1, 1, 1) : new b2Color(0.1, 0.1, 0.1));
						var vertices:Array = new Array();
						vertices[0] = new b2Vec2(allParts[i].x, allParts[i].y);
						vertices[1] = new b2Vec2(allParts[i].x + allParts[i].w, allParts[i].y);
						vertices[2] = new b2Vec2(allParts[i].x + allParts[i].w, allParts[i].y + allParts[i].h);
						vertices[3] = new b2Vec2(allParts[i].x, allParts[i].y + allParts[i].h);
						DrawPolygon(vertices, 4, color);
						var newVerts:Array = new Array();
						for (j = 0; j < 4; j++) {
							newVerts[0] = new b2Vec2(vertices[j].x - 4 / m_drawScale, vertices[j].y - 4 / m_drawScale);
							newVerts[1] = new b2Vec2(vertices[j].x - 4 / m_drawScale, vertices[j].y + 4 / m_drawScale);
							newVerts[2] = new b2Vec2(vertices[j].x + 4 / m_drawScale, vertices[j].y + 4 / m_drawScale);
							newVerts[3] = new b2Vec2(vertices[j].x + 4 / m_drawScale, vertices[j].y - 4 / m_drawScale);
							DrawPolygon(newVerts, 4, color);
						}
					}
				}
			}
		}
		
		public function DrawJoint(joint:b2Joint) : void{
			var b1:b2Body = joint.GetBody1();
			var b2:b2Body = joint.GetBody2();
			var xf1:b2XForm = b1.GetXForm();
			var xf2:b2XForm = b2.GetXForm();
			var x1:b2Vec2 = xf1.position;
			var x2:b2Vec2 = xf2.position;
			var p1:b2Vec2 = joint.GetAnchor1();
			var p2:b2Vec2 = joint.GetAnchor2();
			
			var color:b2Color = s_jointColor;
			
			switch (joint.GetType())
			{
			case b2Joint.e_revoluteJoint:
				DrawCircle((joint as b2RevoluteJoint).GetAnchor1(), 0.05 * 30 / m_drawScale, color);
				DrawCircle((joint as b2RevoluteJoint).GetAnchor1(), 0.1 * 30 / m_drawScale, color);
				break;
			
			case b2Joint.e_prismaticJoint:
				var end1:b2Vec2 = joint.GetBody1().GetWorldPoint(joint.GetUserData().localPoint1);
				var end2:b2Vec2 = joint.GetBody2().GetWorldPoint(joint.GetUserData().localPoint2);
				DrawSegment(end1, end2, color);
				var midPoint:b2Vec2 = Util.Midpoint(end1, end2);
				DrawCircle(midPoint, 0.05 * 30 / m_drawScale, color);
				DrawCircle(midPoint, 0.1 * 30 / m_drawScale, color);
				break;
			
			case b2Joint.e_mouseJoint:
				DrawSegment(p1, p2, color);
				break;
			
			default:
				if (b1 != m_world.m_groundBody)
					DrawSegment(x1, p1, color);
				DrawSegment(p1, p2, color);
				if (b2 != m_world.m_groundBody)
					DrawSegment(x2, p2, color);
			}
		}

		public function DrawShape(shape:b2Shape, xf:b2XForm, color:b2Color, alpha:Number, showOutlines:Boolean = true, cannonball:Boolean = false) : void{
			switch (shape.m_type)
			{
			case b2Shape.e_circleShape:
				{
					var circle:b2CircleShape = (shape as b2CircleShape);
					
					var center:b2Vec2 = b2Math.b2MulX(xf, circle.GetLocalPosition());
					var radius:Number = circle.GetRadius();
					var axis:b2Vec2 = xf.R.col1;
					
					if (drawColours) m_fillAlpha = alpha;
					DrawSolidCircle(center, radius, axis, color, false, circle.GetUserData().outline && (!drawColours || !circle.GetUserData().terrain) && showOutlines, cannonball);
				}
				break;
			
			case b2Shape.e_polygonShape:
				{
					var i:int;
					var poly:b2PolygonShape = (shape as b2PolygonShape);
					var vertexCount:int = poly.GetVertexCount();
					var localVertices:Array = poly.GetVertices();
					
					//b2Assert(vertexCount <= b2_maxPolygonVertices);
					var vertices:Array = new Array(b2Settings.b2_maxPolygonVertices);
					
					for (i = 0; i < vertexCount; ++i)
					{
						vertices[i] = b2Math.b2MulX(xf, localVertices[i]);
					}
					if (drawColours) m_fillAlpha = alpha;
					DrawSolidPolygon(vertices, vertexCount, color, false, poly.GetUserData().outline && (!drawColours || !poly.GetUserData().terrain) && showOutlines);
				}
				break;
			}
		}

		public function DrawCannon(shape:b2Shape, xf:b2XForm, color:b2Color, alpha:Number, showOutlines:Boolean = true) : void{
			var poly:b2PolygonShape = (shape as b2PolygonShape);
			var localVertices:Array = poly.GetVertices();
			var vertices:Array = new Array();
			for (var i:int = 0; i < 4; ++i) {
				vertices[i] = b2Math.b2MulX(xf, localVertices[i]);
			}
			
			if (drawColours) m_fillAlpha = alpha;
			DrawSolidCannon(vertices, 4, color, false, poly.GetUserData().outline && (!drawColours || !poly.GetUserData().terrain) && showOutlines);
		}

		public function DrawShapeForOutline(shape:b2Shape, xf:b2XForm, color:b2Color, alpha:Number) : void {
			color = DarkenColour(color);
			var thickness:Number = Math.max(0.1, (m_lineThickness * Math.pow(m_drawScale, 0.5)) / 8);
			switch (shape.m_type)
			{
			case b2Shape.e_circleShape:
				{
					var circle:b2CircleShape = (shape as b2CircleShape);
					
					var center:b2Vec2 = b2Math.b2MulX(xf, circle.GetLocalPosition());
					var radius:Number = circle.GetRadius() + thickness;
					var axis:b2Vec2 = xf.R.col1;
					
					if (drawColours) m_fillAlpha = alpha;
					DrawSolidCircle(center, radius, axis, color, false, false);
				}
				break;
			
			case b2Shape.e_polygonShape:
				{
					var i:int;
					var poly:b2PolygonShape = (shape as b2PolygonShape);
					var vertexCount:int = poly.GetVertexCount();
					var localVertices:Array = poly.GetVertices();
					
					//b2Assert(vertexCount <= b2_maxPolygonVertices);
					var vertices:Array = new Array(b2Settings.b2_maxPolygonVertices);
					
					for (i = 0; i < vertexCount; ++i)
					{
						vertices[i] = b2Math.b2MulX(xf, localVertices[i]);
					}
					vertices = ShapePart.GetOutlineVertices(vertices, vertexCount, thickness);
					if (drawColours) m_fillAlpha = alpha;
					DrawSolidPolygon(vertices, vertexCount, color, false, false);
				}
				break;
			}
		}

		public function DrawCannonForOutline(shape:b2Shape, xf:b2XForm, color:b2Color, alpha:Number) : void {
			color = DarkenColour(color);
			var thickness:Number = Math.max(0.1, (m_lineThickness * Math.pow(m_drawScale, 0.5)) / 8);

			var poly:b2PolygonShape = (shape as b2PolygonShape);
			var localVertices:Array = poly.GetVertices();
			var vertices:Array = new Array(b2Settings.b2_maxPolygonVertices);
					
			for (var i:int = 0; i < 4; ++i) {
				vertices[i] = b2Math.b2MulX(xf, localVertices[i]);
			}
			vertices = ShapePart.GetOutlineVertices(vertices, 4, thickness);
			if (drawColours) m_fillAlpha = alpha;
			DrawSolidCannon(vertices, 4, color, false, false);
		}

		public function DrawTempShape(creatingItem:int, actionStep:int, firstClickX:Number, firstClickY:Number, secondClickX:Number, secondClickY:Number, mouseX:Number, mouseY:Number):void {
			var vertices:Array;
			if (drawColours) m_fillAlpha = 1;
			else m_fillAlpha = 0.5;
			if (creatingItem == ControllerGame.NEW_CIRCLE && actionStep == 1) {
				var rad:Number = Util.GetDist(firstClickX, firstClickY, mouseX, mouseY);
				if (rad < Circle.MIN_RADIUS) rad = Circle.MIN_RADIUS;
				if (rad > Circle.MAX_RADIUS) rad = Circle.MAX_RADIUS;
				if (drawColours) m_fillAlpha = ControllerGame.defaultO / 255.0;
				DrawSolidCircle(new b2Vec2(firstClickX, firstClickY), rad, new b2Vec2((mouseX - firstClickX) / rad, (mouseY - firstClickY) / rad), (drawColours ? new b2Color(ControllerGame.defaultB / 255.0, ControllerGame.defaultG / 255.0, ControllerGame.defaultR / 255.0) : s_selectedColor));
			} else if (creatingItem == ControllerGame.NEW_RECT && actionStep == 1) {
				var w:Number = mouseX - firstClickX;
				var h:Number = mouseY - firstClickY;
				if (Math.abs(w) < Rectangle.MIN_WIDTH) {
					if (w < 0) w = -Rectangle.MIN_WIDTH;
					else w = Rectangle.MIN_WIDTH;
				}
				if (Math.abs(w) > Rectangle.MAX_WIDTH) {
					if (w < 0) w = -Rectangle.MAX_WIDTH;
					else w = Rectangle.MAX_WIDTH;
				}
				if (Math.abs(h) < Rectangle.MIN_WIDTH) {
					if (h < 0) h = -Rectangle.MIN_WIDTH;
					else h = Rectangle.MIN_WIDTH;
				}
				if (Math.abs(h) > Rectangle.MAX_WIDTH) {
					if (h < 0) h = -Rectangle.MAX_WIDTH;
					else h = Rectangle.MAX_WIDTH;
				}
				
				vertices = new Array(4);
				vertices[0] = new b2Vec2(firstClickX, firstClickY);
				vertices[1] = new b2Vec2(firstClickX + w, firstClickY);
				vertices[2] = new b2Vec2(firstClickX + w, firstClickY + h);
				vertices[3] = new b2Vec2(firstClickX, firstClickY + h);
				if (drawColours) m_fillAlpha = ControllerGame.defaultO / 255.0;
				DrawSolidPolygon(vertices, 4, (drawColours ? new b2Color(ControllerGame.defaultB / 255.0, ControllerGame.defaultG / 255.0, ControllerGame.defaultR / 255.0) : s_selectedColor));
			} else if (creatingItem == ControllerGame.NEW_CANNON && actionStep == 1) {
				var positive:Boolean = (mouseX >= firstClickX || mouseY >= firstClickY);
				w = (positive ? Math.max(mouseX - firstClickX, 2 * (mouseY - firstClickY)) : Math.min(mouseX - firstClickX, 2 * (mouseY - firstClickY)));
				if (Math.abs(w) < Cannon.MIN_WIDTH) {
					if (w < 0) w = -Cannon.MIN_WIDTH;
					else w = Cannon.MIN_WIDTH;
				}
				if (Math.abs(w) > Cannon.MAX_WIDTH) {
					if (w < 0) w = -Cannon.MAX_WIDTH;
					else w = Cannon.MAX_WIDTH;
				}
				
				vertices = new Array(4);
				vertices[0] = new b2Vec2(firstClickX, firstClickY);
				vertices[1] = new b2Vec2(firstClickX + w, firstClickY);
				vertices[2] = new b2Vec2(firstClickX + w, firstClickY + w / 2);
				vertices[3] = new b2Vec2(firstClickX, firstClickY + w / 2);
				if (drawColours) m_fillAlpha = ControllerGame.defaultO / 255.0;
				DrawSolidCannon(vertices, 4, (drawColours ? new b2Color(ControllerGame.defaultB / 255.0, ControllerGame.defaultG / 255.0, ControllerGame.defaultR / 255.0) : s_selectedColor));
			} else if (creatingItem == ControllerGame.NEW_TRIANGLE && actionStep == 1) {
				var x2:Number = mouseX;
				var y2:Number = mouseY;
						
				var sideLen:Number = Util.GetDist(firstClickX, firstClickY, mouseX, mouseY);
				var angle:Number;
				if (sideLen < Triangle.MIN_SIDE_LENGTH) {
					angle = Math.atan2(firstClickY - mouseY, mouseX - firstClickX);
					x2 = firstClickX + Triangle.MIN_SIDE_LENGTH * Math.cos(angle);
					y2 = firstClickY - Triangle.MIN_SIDE_LENGTH * Math.sin(angle);
				} else if (sideLen > Triangle.MAX_SIDE_LENGTH) {
					angle = Math.atan2(firstClickY - mouseY, mouseX - firstClickX);
					x2 = firstClickX + Triangle.MAX_SIDE_LENGTH * Math.cos(angle);
					y2 = firstClickY - Triangle.MAX_SIDE_LENGTH * Math.sin(angle);
				}
				DrawSegment(new b2Vec2(firstClickX, firstClickY), new b2Vec2(x2, y2), (drawColours ? new b2Color(0.0666, 0.0666, 0.0666) : s_selectedColor));
			} else if (creatingItem == ControllerGame.NEW_TRIANGLE && actionStep == 2) {
				var sideLen1:Number = Util.GetDist(firstClickX, firstClickY, mouseX, mouseY);
				var sideLen2:Number = Util.GetDist(secondClickX, secondClickY, mouseX, mouseY);
				var sideLen0:Number = Util.GetDist(firstClickX, firstClickY, secondClickX, secondClickY);
				var angle1:Number = Util.NormalizeAngle(Math.acos((sideLen0 * sideLen0 + sideLen1 * sideLen1 - sideLen2 * sideLen2) / (2 * sideLen0 * sideLen1)));
				var angle2:Number = Util.NormalizeAngle(Math.acos((sideLen0 * sideLen0 + sideLen2 * sideLen2 - sideLen1 * sideLen1) / (2 * sideLen0 * sideLen2)));
				var angle3:Number = Util.NormalizeAngle(Math.acos((sideLen1 * sideLen1 + sideLen2 * sideLen2 - sideLen0 * sideLen0) / (2 * sideLen1 * sideLen2)));
				
				if ((sideLen1 <= Triangle.MAX_SIDE_LENGTH) && sideLen1 >= Triangle.MIN_SIDE_LENGTH && (sideLen2 <= Triangle.MAX_SIDE_LENGTH) && sideLen2 >= Triangle.MIN_SIDE_LENGTH && angle1 >= Triangle.MIN_TRIANGLE_ANGLE && angle2 >= Triangle.MIN_TRIANGLE_ANGLE && angle3 >= Triangle.MIN_TRIANGLE_ANGLE) {
					vertices = new Array(3);
					vertices[0] = new b2Vec2(firstClickX, firstClickY);
					vertices[1] = new b2Vec2(secondClickX, secondClickY);
					vertices[2] = new b2Vec2(mouseX, mouseY);
					if (drawColours) m_fillAlpha = ControllerGame.defaultO / 255.0;
					DrawSolidPolygon(vertices, 3, (drawColours ? new b2Color(ControllerGame.defaultB / 255.0, ControllerGame.defaultG / 255.0, ControllerGame.defaultR / 255.0) : s_selectedColor));
				} else {
					DrawSegment(new b2Vec2(firstClickX, firstClickY), new b2Vec2(secondClickX, secondClickY), (drawColours ? new b2Color(0.0666, 0.0666, 0.0666) : s_selectedColor));
				}
			} else if (creatingItem == ControllerGame.NEW_FIXED_JOINT || creatingItem == ControllerGame.NEW_REVOLUTE_JOINT || creatingItem == ControllerGame.NEW_PRISMATIC_JOINT || creatingItem == ControllerGame.FINALIZING_JOINT) {
				DrawCircle(new b2Vec2(mouseX, mouseY), 0.075 * 30 / m_drawScale, s_selectedColor);
				DrawCircle(new b2Vec2(mouseX, mouseY), 0.15 * 30 / m_drawScale, s_selectedColor);
				if (creatingItem == ControllerGame.NEW_PRISMATIC_JOINT && actionStep == 1) {
					DrawCircle(new b2Vec2(firstClickX, firstClickY), 0.075 * 30 / m_drawScale, s_selectedColor);
					DrawCircle(new b2Vec2(firstClickX, firstClickY), 0.15 * 30 / m_drawScale, s_selectedColor);
					DrawSegment(new b2Vec2(firstClickX, firstClickY), new b2Vec2(mouseX, mouseY), s_selectedColor);
				}
			} else if (creatingItem == ControllerGame.BOX_SELECTING || (creatingItem == ControllerGame.NEW_TEXT && actionStep == 1) || (creatingItem == ControllerGame.DRAWING_BOX && actionStep == 1) || (creatingItem == ControllerGame.DRAWING_BUILD_BOX && actionStep == 1)) {
				vertices = new Array(4);
				vertices[0] = new b2Vec2(firstClickX, firstClickY);
				vertices[1] = new b2Vec2(firstClickX, mouseY);
				vertices[2] = new b2Vec2(mouseX, mouseY);
				vertices[3] = new b2Vec2(mouseX, firstClickY);
				if (drawColours) m_fillAlpha = 0.5;
				DrawSolidPolygon(vertices, 4, new b2Color(0.5, 0.5, 0.8));
			} else if (creatingItem == ControllerGame.NEW_THRUSTERS) {
				DrawCircle(new b2Vec2(mouseX, mouseY), 0.075 * 30 / m_drawScale, s_selectedColor);
				DrawCircle(new b2Vec2(mouseX, mouseY), 0.15 * 30 / m_drawScale, s_selectedColor);
			} else if (creatingItem == ControllerGame.DRAWING_HORIZONTAL_LINE && actionStep == 1) {
				DrawSegment(new b2Vec2(firstClickX, firstClickY), new b2Vec2(mouseX, firstClickY), new b2Color(0.0666, 0.0666, 0.0666));
			} else if (creatingItem == ControllerGame.DRAWING_VERTICAL_LINE && actionStep == 1) {
				DrawSegment(new b2Vec2(firstClickX, firstClickY), new b2Vec2(firstClickX, mouseY), new b2Color(0.0666, 0.0666, 0.0666));
			}
		}
	}
}