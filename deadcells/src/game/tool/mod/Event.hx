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
        this.callbacks.push(new EventObject(_callback, uniqueID++));
        return uniqueID - 1;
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
