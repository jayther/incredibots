package Actions {
	
import Game.ControllerGame;
import Parts.Part;	
import flash.errors.IllegalOperationError;

public class Action {
	
	public static var m_controller:ControllerGame;
	
	public var partAffected:Part;
	
	public function Action(p:Part) {
		partAffected = p;
	}
	
	public virtual function UndoAction():void {
		throw new IllegalOperationError("abstract function Action.UndoAction() called");
	}
	
	public virtual function RedoAction():void {
		throw new IllegalOperationError("abstract function Action.RedoAction() called");
	}
};

}