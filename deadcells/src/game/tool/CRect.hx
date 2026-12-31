// This file has been completely decompiled.
package tool;

class CRect implements hxbit.Serializable {
    @:s public var cx: Int;
    @:s public var cy: Int;
    @:s public var wid: Int;
    @:s public var hei: Int;

    public function new(x: Int, y: Int, w: Int, h: Int) {
        this.cx = x;
        this.cy = y;
        this.wid = w;
        this.hei = h;
    }
}
