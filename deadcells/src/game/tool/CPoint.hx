// This file has been completely decompiled.
package tool;

class CPoint implements hxbit.Serializable {
    @:s public var cx: Int;
    @:s public var cy: Int;

    public function new(x: Int, y: Int) {
        this.cx = x;
        this.cy = y;
    }

    public function clone(): tool.CPoint {
        return new tool.CPoint(this.cx, this.cy);
    }
}
