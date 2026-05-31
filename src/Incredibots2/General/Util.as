package General
{
	import Box2D.Common.Math.*;
	

public class Util {

	public static function Vector(x:Number, y:Number):b2Vec2 {
		var vec:b2Vec2 = new b2Vec2();
		vec.x = x;
		vec.y = y;
		return vec;
	}

	public static function RangedRandom(min:Number, max:Number):Number {
		return min + Math.random() * (max - min);
	}

	public static function NearestInt(n:Number):int {
		var decimalPart:Number = n - int(n);
		if (decimalPart >= 0.5) return (int(n) + 1);
		return int(n);
	}

	public static function FormatDate(d:Number):String {
		if (isNaN(d)) {
			return "Oct. 17, 2008";
		} else {
			var date:Date = new Date();
			date.setTime(d);
			const MONTHS:Array = ["Jan.", "Feb.", "March", "April", "May", "June", "July", "Aug.", "Sept.", "Oct.", "Nov.", "Dec."];
			var month:String = MONTHS[date.getMonth()];
			var day:int = date.getDate();
			var year:int = date.getFullYear();
			return month + " " + day + ", " + year;
		}
	}

	public static function GetDist(x1:Number, y1:Number, x2:Number, y2:Number):Number {
		return Math.sqrt((x1 - x2)*(x1 - x2) + (y1 - y2)*(y1 - y2));
	}
	
	public static function GetAngle(vec:b2Vec2):Number {
		return Math.atan2(vec.y, vec.x);
	}
	
	public static function NormalizeAngle(angle:Number):Number {
		while (angle >= 2*Math.PI) angle -= 2*Math.PI;
		while (angle < 0) angle += 2*Math.PI;
		return angle;
	}
	
	public static function Midpoint(p1:b2Vec2, p2:b2Vec2):b2Vec2 {
		return new b2Vec2((p1.x + p2.x) / 2.0, (p1.y + p2.y) / 2.0);
	}
	
	public static function HexColour(r:int, g:int, b:int):uint {
		return (b | (g << 8) | (r << 16));
	}
	
	public static function ObjectInArray(obj:Object, array:Array):Boolean {
		if (!array) return false;
		for (var i:int = 0; i < array.length; i++) {
			if (obj == array[i]) return true;
		}
		return false;
	}
	
	public static function RemoveFromArray(obj:Object, array:Array):Array {
		var newArray:Array = new Array();
		for (var i:int = 0; i < array.length; i++) {
			if (obj != array[i]) newArray.push(array[i]);
		}
		return newArray;
	}
	
	public static function InsertIntoArray(obj:Object, array:Array, index:int):Array {
		var newArray:Array = new Array();
		for (var i:int = 0; i < array.length; i++) {
			if (i == index) newArray.push(obj);
			newArray.push(array[i]);
		}
		if (i <= index) newArray.push(obj);
		return newArray;
	}
	
	public static function RemoveDuplicates(array:Array):Array {
		var newArray:Array = new Array();
		for (var i:int = 0; i < array.length; i++) {
			var foundDuplicate:Boolean = false;
			for (var j:int = 0; j < i; j++) {
				if (array[i] == array[j]) {
					foundDuplicate = true;
					break;
				}
			}
			if (!foundDuplicate) newArray.push(array[i]);
		}
		return newArray;
	}
	
	public static function SegmentsIntersect(x1:Number, y1:Number, x2:Number, y2:Number, x3:Number, y3:Number, x4:Number, y4:Number):Boolean {
		if ((x1 == x3 && y1 == y3) || (x1 == x4 && y1 == y4) || (x2 == x3 && y2 == y3) || (x2 == x4 && y2 == y4)) {
			return false;
		}
		
		if (Math.abs(x1 - x2) < 0.00001) {
			// avoids divide by zero errors
			x2 += 0.0001;
		}
		var m1:Number = (y2 - y1) / (x2 - x1);
		
		if (Math.abs(x3 - x4) < 0.00001) {
			// avoids divide by zero errors
			x4 += 0.0001;
		}
		var m2:Number = (y4 - y3) / (x4 - x3);	
	
		if (m1 == m2) return false;
		
		// compute slope and y-intercept of both lines, then set y1 = y2, or m1x + b1 = m2x + b2, or x = (b2 - b1) / (m1 - m2)
		var b1:Number = y1 - x1 * m1;
		var b2:Number = y3 - x3 * m2;
		var intersectX:Number = (b2 - b1) / (m1 - m2);
		
		if (((intersectX >= x1 && intersectX <= x2) || (intersectX <= x1 && intersectX >= x2)) &&
			((intersectX >= x3 && intersectX <= x4) || (intersectX <= x3 && intersectX >= x4))) {
			return true;
		}
		return false;
	}
	
	public static function DistanceFromPointToLine(point:b2Vec2, linePoint:b2Vec2, lineVect:b2Vec2):Number {
		lineVect.Normalize();
		var r:b2Vec2 = new b2Vec2(linePoint.x - point.x, linePoint.y - point.y);
		return Math.abs(Determinant(new b2Mat22(0, lineVect, r)));
	}
	
	public static function Determinant(matrix:b2Mat22):Number {
		return matrix.col1.x * matrix.col2.y - matrix.col1.y * matrix.col2.x;
	}
};

}