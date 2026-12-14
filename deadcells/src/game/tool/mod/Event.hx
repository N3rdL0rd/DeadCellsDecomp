// This file has been completely decompiled.
package tool.mod;

class Event {
    public static var uniqueID: Int = 0;

    public var callbacks: Array<tool.mod.Event.EventObject>;

    public function new() {
        this.callbacks = new Array();
    }

    public function register(_callback: ((Dynamic) -> Void)): Int {
        if (_callback == null) {
            throw "_callback is null";
        }
        var callbacks2: Array<tool.mod.Event.EventObject> = cast this.callbacks;
        var uniqueID2: Int = tool.mod.Event.uniqueID;
        tool.mod.Event.uniqueID = uniqueID2 + 1;
        callbacks2.push(new tool.mod.Event.EventObject(_callback, uniqueID2));
        return tool.mod.Event.uniqueID - 1;
    }

    public function invoke(_parameter: Dynamic): Void {
        for (c in this.callbacks) {
            c.callback(_parameter);
        }
    }
}

class EventObject {
    public var id: Int;
    public var callback: ((Dynamic) -> Void);

    public function new(_callback: ((Dynamic) -> Void), _id: Int) {
        this.callback = _callback;
        this.id = _id;
    }
}
