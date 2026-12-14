package hxd;

class Event {
    public var kind: hxd.EventKind;
    public var relX: Float;
    public var relY: Float;
    public var relZ: Float;
    public var propagate: Bool;
    public var cancel: Bool;
    public var button: Int;
    public var touchId: Int;
    public var keyCode: Int;
    public var charCode: Int;
    public var wheelDelta: Float;

    public function new(k: hxd.EventKind, x: Float = 0.0, y: Float = 0.0) {
        this.button = 0;
        this.kind = k;
        this.relX = x;
        this.relY = y;
    }
}
