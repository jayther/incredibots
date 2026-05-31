/*
* Copyright (c) 2006-2007 Erin Catto http://www.gphysics.com
*
* This software is provided 'as-is', without any express or implied
* warranty.  In no event will the authors be held liable for any damages
* arising from the use of this software.
* Permission is granted to anyone to use this software for any purpose,
* including commercial applications, and to alter it and redistribute it
* freely, subject to the following restrictions:
* 1. The origin of this software must not be misrepresented; you must not
* claim that you wrote the original software. If you use this software
* in a product, an acknowledgment in the product documentation would be
* appreciated but is not required.
* 2. Altered source versions must be plainly marked as such, and must not be
* misrepresented as being the original software.
* 3. This notice may not be removed or altered from any source distribution.
*/

package Box2D.Dynamics{


import Box2D.Collision.*;
import Box2D.Collision.Shapes.*;
import Box2D.Common.*;
import Box2D.Common.Math.*;
import Box2D.Dynamics.Contacts.*;

import flash.display.Sprite;


/// Implement and register this class with a b2World to provide debug drawing of physics
/// entities in your game.
public class b2DebugDraw
{

	public function b2DebugDraw(){
		m_drawFlags = 0;
	}

	//virtual ~b2DebugDraw() {}

	//enum
	//{
		static public var e_shapeBit:uint 			= 0x0001; ///< draw shapes
		static public var e_jointBit:uint			= 0x0002; ///< draw joint connections
		static public var e_coreShapeBit:uint		= 0x0004; ///< draw core (TOI) shapes
		static public var e_aabbBit:uint			= 0x0008; ///< draw axis aligned bounding boxes
		static public var e_obbBit:uint				= 0x0010; ///< draw oriented bounding boxes
		static public var e_pairBit:uint			= 0x0020; ///< draw broad-phase pairs
		static public var e_centerOfMassBit:uint	= 0x0040; ///< draw center of mass frame
	//};

	/// Set the drawing flags.
	public function SetFlags(flags:uint) : void{
		m_drawFlags = flags;
	}

	/// Get the drawing flags.
	public function GetFlags() : uint{
		return m_drawFlags;
	}
	
	/// Append flags to the current flags.
	public function AppendFlags(flags:uint) : void{
		m_drawFlags |= flags;
	}

	/// Clear flags from the current flags.
	public function ClearFlags(flags:uint) : void{
		m_drawFlags &= ~flags;
	}

	/// Draw a closed polygon provided in CCW order.
	public virtual function DrawPolygon(vertices:Array, vertexCount:int, color:b2Color) : void{
		if (IsPolygonOnScreen(vertices, vertexCount)) {
			m_sprite.graphics.lineStyle(1, color.color, m_alpha);
			m_sprite.graphics.moveTo(vertices[0].x * m_drawScale - m_drawXOff, vertices[0].y * m_drawScale - m_drawYOff);
			for (var i:int = 1; i < vertexCount; i++){
				m_sprite.graphics.lineTo(vertices[i].x * m_drawScale - m_drawXOff, vertices[i].y * m_drawScale - m_drawYOff);
			}
			m_sprite.graphics.lineTo(vertices[0].x * m_drawScale - m_drawXOff, vertices[0].y * m_drawScale - m_drawYOff);
		}
	}

	/// Draw a solid closed polygon provided in CCW order.
	public virtual function DrawSolidPolygon(vertices:Array, vertexCount:int, color:b2Color, isHighlighted:Boolean = false, drawOutlines:Boolean = true) : void{
		if (IsPolygonOnScreen(vertices, vertexCount)) {
			var outlineColour:b2Color = DarkenColour(color);
			if (drawOutlines) m_sprite.graphics.lineStyle(m_lineThickness * m_drawScale, (drawColours ? (isHighlighted ? DarkenColour(outlineColour).color : outlineColour.color) : color.color), m_alpha);
			else m_sprite.graphics.lineStyle(0, 0, 0);
			m_sprite.graphics.moveTo(vertices[0].x * m_drawScale - m_drawXOff, vertices[0].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.beginFill((drawColours ? (isHighlighted ? BrightenColour(color).color : color.color) : color.color), m_fillAlpha * (isHighlighted ? 0.8 : 1));
			for (var i:int = 1; i < vertexCount; i++){
				m_sprite.graphics.lineTo(vertices[i].x * m_drawScale - m_drawXOff, vertices[i].y * m_drawScale - m_drawYOff);
			}
			m_sprite.graphics.lineTo(vertices[0].x * m_drawScale - m_drawXOff, vertices[0].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.endFill();
		}
	}

	public virtual function DrawSolidCannon(vertices:Array, vertexCount:int, color:b2Color, isHighlighted:Boolean = false, drawOutlines:Boolean = true) : void{
		if (IsPolygonOnScreen(vertices, vertexCount) ) {
			var outlineColour:b2Color = DarkenColour(color);
			if (drawOutlines) m_sprite.graphics.lineStyle(m_lineThickness * m_drawScale, (drawColours ? (isHighlighted ? DarkenColour(outlineColour).color : outlineColour.color) : color.color), m_alpha);
			else m_sprite.graphics.lineStyle(0, 0, 0);
			m_sprite.graphics.moveTo(vertices[0].x * m_drawScale - m_drawXOff, vertices[0].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.beginFill(color.color, m_fillAlpha * (isHighlighted ? 0.8 : 1));
			m_sprite.graphics.lineTo(vertices[1].x * m_drawScale - m_drawXOff, vertices[1].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.lineTo(vertices[2].x * m_drawScale - m_drawXOff, vertices[2].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.lineTo(vertices[3].x * m_drawScale - m_drawXOff, vertices[3].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.lineTo(vertices[0].x * m_drawScale - m_drawXOff, vertices[0].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.endFill();
			m_sprite.graphics.moveTo(vertices[0].x * m_drawScale - m_drawXOff, vertices[0].y * m_drawScale - m_drawYOff);
			m_sprite.graphics.lineTo((vertices[1].x + vertices[2].x) * 0.5 * m_drawScale - m_drawXOff, (vertices[1].y + vertices[2].y) * 0.5 * m_drawScale - m_drawYOff);
			m_sprite.graphics.lineTo(vertices[3].x * m_drawScale - m_drawXOff, vertices[3].y * m_drawScale - m_drawYOff);
		}
	}

	/// Draw a circle.
	public virtual function DrawCircle(center:b2Vec2, radius:Number, color:b2Color) : void{
		if (IsCircleOnScreen(center, radius)) {
			m_sprite.graphics.lineStyle(1, color.color, m_alpha);
			m_sprite.graphics.drawCircle(center.x * m_drawScale - m_drawXOff, center.y * m_drawScale - m_drawYOff, radius * m_drawScale);
		}
	}
	
	/// Draw a solid circle.
	public virtual function DrawSolidCircle(center:b2Vec2, radius:Number, axis:b2Vec2, color:b2Color, isHighlighted:Boolean = false, drawOutlines:Boolean = true, cannonball:Boolean = false) : void{
		if (IsCircleOnScreen(center, radius)) {
			var outlineColour:b2Color = DarkenColour(color);
			if (drawOutlines) m_sprite.graphics.lineStyle(m_lineThickness * m_drawScale, (drawColours ? (isHighlighted ? DarkenColour(outlineColour).color : outlineColour.color) : color.color), m_alpha);
			else m_sprite.graphics.lineStyle(0, 0, 0);
			m_sprite.graphics.moveTo(0,0);
			m_sprite.graphics.beginFill((drawColours ? (isHighlighted ? BrightenColour(color).color : color.color) : color.color), m_fillAlpha * (isHighlighted ? 0.8 : 1));
			m_sprite.graphics.drawCircle(center.x * m_drawScale - m_drawXOff, center.y * m_drawScale - m_drawYOff, radius * m_drawScale);
			m_sprite.graphics.endFill();
			if (drawOutlines && !cannonball) {
				var numSpokes:int = 16;
				for (var i:int = 0; i < numSpokes; i++) {
					var angle:Number = Math.atan2(axis.y, axis.x) + 2 * i * Math.PI / numSpokes;
					//m_sprite.graphics.moveTo(center.x * m_drawScale - m_drawXOff, center.y * m_drawScale - m_drawYOff);
					m_sprite.graphics.moveTo((center.x + Math.cos(angle)*(radius * 0.9)) * m_drawScale - m_drawXOff, (center.y + Math.sin(angle)*(radius * 0.9)) * m_drawScale - m_drawYOff);
					m_sprite.graphics.lineTo((center.x + Math.cos(angle)*radius) * m_drawScale - m_drawXOff, (center.y + Math.sin(angle)*radius) * m_drawScale - m_drawYOff);
				}
			}
		}
	}
	
	/// Draw a line segment.
	public virtual function DrawSegment(p1:b2Vec2, p2:b2Vec2, color:b2Color) : void{
		m_sprite.graphics.lineStyle(1, color.color, m_alpha);
		m_sprite.graphics.moveTo(p1.x * m_drawScale - m_drawXOff, p1.y * m_drawScale - m_drawYOff);
		m_sprite.graphics.lineTo(p2.x * m_drawScale - m_drawXOff, p2.y * m_drawScale - m_drawYOff);	
	}

	public virtual function DrawSolidSegment(p1:b2Vec2, p2:b2Vec2, color:b2Color) : void{
		m_sprite.graphics.lineStyle(m_lineThickness * m_drawScale, color.color, m_alpha);
		m_sprite.graphics.moveTo(p1.x * m_drawScale - m_drawXOff, p1.y * m_drawScale - m_drawYOff);
		m_sprite.graphics.lineTo(p2.x * m_drawScale - m_drawXOff, p2.y * m_drawScale - m_drawYOff);	
	}

	/// Draw a transform. Choose your own length scale.
	/// @param xf a transform.
	public virtual function DrawXForm(xf:b2XForm) : void{
		m_sprite.graphics.lineStyle(1, 0xff0000, m_alpha);
		m_sprite.graphics.moveTo(xf.position.x * m_drawScale - m_drawXOff, xf.position.y * m_drawScale - m_drawYOff);
		m_sprite.graphics.lineTo((xf.position.x + m_xformScale*xf.R.col1.x) * m_drawScale - m_drawXOff, (xf.position.y + m_xformScale*xf.R.col1.y) * m_drawScale - m_drawYOff);
		
		m_sprite.graphics.lineStyle(1, 0x00ff00, m_alpha);
		m_sprite.graphics.moveTo(xf.position.x * m_drawScale - m_drawXOff, xf.position.y * m_drawScale - m_drawYOff);
		m_sprite.graphics.lineTo((xf.position.x + m_xformScale*xf.R.col2.x) * m_drawScale - m_drawXOff, (xf.position.y + m_xformScale*xf.R.col2.y) * m_drawScale - m_drawYOff);
	}
	
	public function IsPolygonOnScreen(vertices:Array, vertexCount:int):Boolean {
		var xLeft:Boolean;
		var yTop:Boolean;
		xLeft = (vertices[0].x < -5);
		yTop = (vertices[0].y < -5);
		for (var i:int = 0; i < vertexCount; i++) {
			var xVal:Number = vertices[i].x * m_drawScale - m_drawXOff;
			var yVal:Number = vertices[i].y * m_drawScale - m_drawYOff;
			if ((xVal >= -5 || !xLeft) && (xVal < 805 || xLeft) && (yVal >= -5 || !yTop) && (yVal < 605 || yTop)) return true;
		}
		return false;
	}
	
	public function IsCircleOnScreen(center:b2Vec2, radius:Number):Boolean {
		var screenCenter:b2Vec2 = new b2Vec2();
		var newRadius:Number = radius * m_drawScale;
		screenCenter.x = center.x * m_drawScale - m_drawXOff;
		screenCenter.y = center.y * m_drawScale - m_drawYOff;
		return (screenCenter.x + newRadius >= -5 && screenCenter.x - newRadius < 805 && screenCenter.y + newRadius >= -5 && screenCenter.y - newRadius < 605);
	}
	
	public static function BrightenColour(color:b2Color):b2Color {
		var r:Number = GetR(color);
		var g:Number = GetG(color);
		var b:Number = GetB(color);
		
		var newR:int, newG:int, newB:int;

		// Determine max value
	    var max:int = Math.max(r, g, b);
	
	    // Calculate new brightness
	    var bright:Number = (max * 100.0 / 255.0) + 20;
	    
	    if (r == 0) r = 1;
	    if (g == 0) g = 1;
	    if (b == 0) b = 1;
	    if (max == 0) max = 1;
	    
	    // Recalculate RGB values based on original proportions
	    newR = (r * 255 / max) * bright/100;
	    newG = (g * 255 / max) * bright/100;
	    newB = (b * 255 / max) * bright/100;
	    
	    newR = Math.min(newR, 255);
	    newG = Math.min(newG, 255);
	    newB = Math.min(newB, 255);
	    
	    return new b2Color(newB / 255.0, newG / 255.0, newR / 255.0);
	}
	
	public static function DarkenColour(color:b2Color):b2Color {
		var r:Number = GetR(color);
		var g:Number = GetG(color);
		var b:Number = GetB(color);
		
		var newR:int, newG:int, newB:int;

		// Determine max value
	    var max:int = Math.max(r, g, b);
	
	    // Calculate new brightness
	    var bright:Number = (max * 100.0 / 255.0) - 40;
	      
	    // Recalculate RGB values based on original proportions
	    newR = (r * 255 / max) * bright/100;
	    newG = (g * 255 / max) * bright/100;
	    newB = (b * 255 / max) * bright/100;
	    
	    newR = Math.max(newR, 0);
	    newG = Math.max(newG, 0);
	    newB = Math.max(newB, 0);
	    
	    return new b2Color(newB / 255.0, newG / 255.0, newR / 255.0);
	}
	
	public static function GetR(colour:b2Color):Number {
		return (colour.color & 0xFF0000) >> 16;
	}
	
	public static function GetG(colour:b2Color):Number {
		return (colour.color & 0x00FF00) >> 8;
	}
	
	public static function GetB(colour:b2Color):Number {
		return (colour.color & 0x0000FF);
	}
	
	public var drawColours:Boolean = true;
	public var m_drawFlags:uint;
	public var m_sprite:Sprite;
	public var m_drawScale:Number = 1.0;
	public var m_drawXOff:Number = 0.0;
	public var m_drawYOff:Number = 0.0;
	
	public var m_lineThickness:Number = 0.08;
	public var m_alpha:Number = 1.0;
	public var m_fillAlpha:Number = 1.0;
	public var m_xformScale:Number = 1.0;
	
};

}
