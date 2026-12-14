// This file has been completely decompiled.
package libs.tilemap;

import libs.tilemap.CornerType;

class Corner {
    public var x: Int;
    public var y: Int;
    public var wid: Int;
    public var hei: Int;
    public var type: CornerType;

    public function new(type: CornerType, x: Int, y: Int) {
        this.x = x;
        this.y = y;
        this.type = type;
        this.wid = 1;
        this.hei = 1;
    }
}
