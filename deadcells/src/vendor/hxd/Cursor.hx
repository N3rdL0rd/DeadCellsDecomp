package hxd;

enum Cursor {
    Default;
    Button;
    Move;
    TextInput;
    Hide;
    Custom(arg0: hxd.Cursor.CustomCursor);
}

class CustomCursor {
    public var frames: Array<hxd.BitmapData>;
    public var speed: Float;
    public var offsetX: Int;
    public var offsetY: Int;
    public var alloc: Array<sdl.Cursor.Cursor>;
    public var frameDelay: Float;
    public var frameTime: Float;
    public var frameIndex: Int;

    public function new(frames: Array<hxd.BitmapData>, speed: Float, offsetX: Int, offsetY: Int) {
        this.frames = frames;
        this.speed = speed;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.frameDelay = 1.0 / speed;
        this.frameTime = 0.0;
        this.frameIndex = 0;
    }

    public function reset(): Void {
        this.frameTime = 0.0;
        this.frameIndex = 0;
    }

    public function update(dt: Float): Int {
        var newTime: Float = this.frameTime + dt;
        var delay: Float = this.frameDelay;
        var index: Int = this.frameIndex;
        while (newTime >= delay) {
            newTime -= delay;
            index++;
        }
        this.frameTime = newTime;
        if (index >= this.frames.length) {
            index = index % (this.frames.length : Int);
        }
        if (index != this.frameIndex) {
            this.frameIndex = index;
            return index;
        }
        return -1;
    }
}
