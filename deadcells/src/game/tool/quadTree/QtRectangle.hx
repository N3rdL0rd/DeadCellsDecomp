// This file has been completely decompiled.
package tool.quadTree;

class QtRectangle {
    public var x: Int;
    public var y: Int;
    public var w: Int;
    public var h: Int;

    public function new(x: Int, y: Int, w: Int, h: Int) {
        this.x = x;
        this.y = y;
        this.w = w;
        this.h = h;
    }

    public function contains(point: tool.quadTree.QtPoint): Bool {
        return point.cx >= this.x && this.x + this.w >= point.cx && point.cy >= this.y && point.cy <= this.y + this.h;
    }

    public function intersects(range: tool.quadTree.QtRectangle): Bool {
        if (range.x < this.x + this.w && this.x < range.x + range.w && range.y < this.y + this.h && this.y < range.y + range.h) {
            return true;
        }
        return false;
    }
}
