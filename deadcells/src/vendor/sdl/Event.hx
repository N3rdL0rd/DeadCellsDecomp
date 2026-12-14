package sdl;

class Event {
    public var type: Int;
    public var mouseX: Int;
    public var mouseY: Int;
    public var mouseXRel: Int;
    public var mouseYRel: Int;
    public var button: Int;
    public var wheelDelta: Int;
    public var state: Int;
    public var keyCode: Int;
    public var scanCode: Int;
    public var keyRepeat: Bool;
    public var controller: Int;
    public var value: Int;
    public var fingerId: Int;
    public var joystick: Int;

    public function new() {
    }
}
