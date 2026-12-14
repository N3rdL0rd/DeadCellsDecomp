package h3d.mat;

class DepthBuffer {
    public var b: { @:optional var r: Null<Int>; };
    public var width: Int;
    public var height: Int;
    public var format: h3d.mat.DepthFormat;

    public function new(width: Int, height: Int, format_: h3d.mat.DepthFormat) {
        this.width = width;
        this.height = height;
        this.format = format_;
        if (width > 0) {
            this.alloc();
        }
    }

    public static function getDefault(): h3d.mat.DepthBuffer {
        return h3d.Engine.CURRENT.driver.getDefaultDepthBuffer();
    }

    public function hasStencil(): Bool {
        var var1: Int = Type.enumIndex(this.format);
        switch (var1) {
            case 0, 1:
            case 2:
                return true;
            default:
                return false;
        }
        return false;
    }

    public function alloc(): Void {
        h3d.Engine.CURRENT.mem.allocDepth(this);
    }

    public function dispose(): Void {
        if (this.b != null) {
            h3d.Engine.CURRENT.mem.deleteDepth(this);
            this.b = null;
        }
    }

    public function isDisposed(): Bool {
        return this.b == null;
    }
}
