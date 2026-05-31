package Parts
{
	import Box2D.Dynamics.*;
	
	import Game.ControllerGame;
	
	import flash.text.TextField;
	
	public class TextPart extends Part
	{
		public var x:Number;
		public var y:Number;
		public var w:Number;
		public var h:Number;
		
		public var alwaysVisible:Boolean = true;
		public var inFront:Boolean = true;
		public var scaleWithZoom:Boolean = true;
		public var displayKey:int = 32;
		public var displayKeyPressed:Boolean = false;
		
		public var text:String;
		
		public var red:int;
		public var green:int;
		public var blue:int;
		public var size:int;
		
		private var corner:int;
		public var initX:Number;
		public var initY:Number;
		public var initW:Number;
		public var initH:Number;
		public var m_textField:TextField;
		private var m_controller:ControllerGame;
		
		public function TextPart(cont:ControllerGame, nx:Number, ny:Number, nw:Number, nh:Number, str:String, front:Boolean = true)
		{
			m_controller = cont;
			x = nx;
			y = ny;
			w = nw;
			h = nh;
			text = str;
			red = 0;
			green = 0;
			blue = 0;
			size = 14;
			m_textField = new TextField();
			m_textField.text = str;
			m_textField.wordWrap = true;
			if (cont) cont.addChildAt(m_textField, cont.getChildIndex(cont.m_canvas) + (front ? 1 : 0));
			type = "TextPart";
		}
		
		public override function Move(xVal:Number, yVal:Number):void {
			x = xVal;
			y = yVal;
		}
		
		public override function RotateAround(xVal:Number, yVal:Number, angle:Number):void {
			
		}
		
		public override function KeyInput(key:int, up:Boolean):void {
			if (key == displayKey && up) displayKeyPressed = !displayKeyPressed;
		}
		
		public override function Update():void {
			
		}
		
		public override function GetAttachedParts(partList:Array = null):Array {
			if (partList == null) partList = new Array();
			partList.push(this);
			return partList;
		}
		
		public function MakeCopy():TextPart {
			var tPart:TextPart = new TextPart(m_controller, x, y, w, h, text);
			tPart.inFront = inFront;
			tPart.scaleWithZoom = scaleWithZoom;
			tPart.alwaysVisible = alwaysVisible;
			tPart.displayKey = displayKey;
			tPart.red = red;
			tPart.green = green;
			tPart.blue = blue;
			tPart.size = size;
			return tPart;
		}
		
		public function Resize(deltaX:Number, deltaY:Number):void {
			if (corner == 0) {
				x = initX + deltaX;
				w = initW - deltaX;
				if (w < 1) {
					x = initX + initW - 1;
					w = 1;
				}
				y = initY + deltaY;
				h = initH - deltaY;
				if (h < 1) {
					y = initY + initH - 1;
					h = 1;
				}
			} else if (corner == 1) {
				w = initW + deltaX;
				if (w < 1) w = 1;
				y = initY + deltaY;
				h = initH - deltaY;
				if (h < 1) {
					y = initY + initH - 1;
					h = 1;
				}
			} else if (corner == 2) {
				w = initW + deltaX;
				if (w < 1) w = 1;
				h = initH + deltaY;
				if (h < 1) h = 1;
			} else {
				x = initX + deltaX;
				w = initW - deltaX;
				if (w < 1) {
					x = initX + initW - 1;
					w = 1;
				}
				h = initH + deltaY;
				if (h < 1) h = 1;
			}
		}
		
		public override function InsideShape(xPos:Number, yPos:Number, scale:Number):Boolean {
			return (x + w >= xPos && x < xPos && y + h >= yPos && y < yPos);
		}
		
		public function InsideMoveBox(xPos:Number, yPos:Number, physScale:Number, setInfo:Boolean = false):Boolean {
			if (Math.abs(xPos - x) < 6 / physScale && Math.abs(yPos - y) < 6 / physScale) {
				if (setInfo) {
					corner = 0;
					initX = x;
					initY = y;
					initW = w;
					initH = h;
				}
				return true;
			}
			if (Math.abs(xPos - x - w) < 6 / physScale && Math.abs(yPos - y) < 6 / physScale) {
				if (setInfo) {
					corner = 1;
					initX = x;
					initY = y;
					initW = w;
					initH = h;
				}
				return true;
			}
			if (Math.abs(xPos - x - w) < 6 / physScale && Math.abs(yPos - y - h) < 6 / physScale) {
				if (setInfo) {
					corner = 2;
					initX = x;
					initY = y;
					initW = w;
					initH = h;
				}
				return true;
			}
			if (Math.abs(xPos - x) < 6 / physScale && Math.abs(yPos - y - h) < 6 / physScale) {
				if (setInfo) {
					corner = 3;
					initX = x;
					initY = y;
					initW = w;
					initH = h;
				}
				return true;
			}
			return false;
		}
		
		public override function IntersectsBox(boxX:Number, boxY:Number, boxW:Number, boxH:Number):Boolean {
			return (x + w >= boxX && x < boxX + boxW && y + h >= boxY && y < boxY + boxH);
		}
		
		public override function GetCreditCost():int {
			return 0;
		}
		
		public override function Init(world:b2World, body:b2Body = null):void {
			super.Init(world);
			displayKeyPressed = false;
		}
		
		public override function PrepareForResizing():void {
			initW = w;
			initH = h;
		}
		
		public override function ToString():String {
			return "TextPart: " + super.ToString();
		}
	}
}