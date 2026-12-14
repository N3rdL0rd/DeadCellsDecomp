// This file has been completely decompiled.
package tool;

class FrameProfiler {
    public var frames: haxe.io.Bytes;
    public var length: Int;
    public var index: Int;
    public var last: Float;
    public var lastRun: Float;

    public function new() {
        this.length = 1800;
        this.frames = haxe.io.Bytes.alloc(this.length * 4);
        this.reset();
    }

    public function reset(): Void {
        this.index = 0;
        this.last = -1.0;
        this.lastRun = -1.0;
    }

    public function beforePresent(): Void {
        if (this.lastRun >= 0.0) {
            throw "Oups";
        }
        if (this.last >= 0.0) {
            this.lastRun = Sys.time() - this.last;
        }
    }

    public function afterPresent(): Void {
        var now: Float = Sys.time();
        if (this.last >= 0.0) {
            var vTotal: Int = Std.int((now - this.last) * 4000.0);
            var vRun: Int = Std.int(this.lastRun * 4000.0);
            this.lastRun = -1.0;
            vTotal = (vTotal < 0 ? 0 : (vTotal > 65535 ? 65535 : vTotal));
            vRun = (vRun < 0 ? 0 : (vRun > 65535 ? 65535 : vRun));
            var frames2: haxe.io.Bytes = this.frames;
            var var30: Int = (this.index : Int) % (this.length : Int) * 4;
            if ((var30 + 1 : UInt) >= (frames2.length : UInt)) {
                throw haxe.io.Error.OutsideBounds;
            }
            (@:privateAccess frames2.b).setUI16(var30, vRun);
            var frames3: haxe.io.Bytes = this.frames;
            var var40: Int = (this.index : Int) % (this.length : Int) * 4 + 2;
            if ((var40 + 1 : UInt) >= (frames3.length : UInt)) {
                throw haxe.io.Error.OutsideBounds;
            }
            (@:privateAccess frames3.b).setUI16(var40, vTotal);
            this.index++;
        }
        this.last = now;
    }
}
