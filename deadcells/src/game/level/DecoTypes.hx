// This file has been completely decompiled.
package level;

import level.LevelMap;
import level.Room;
import light.PointLight;

class DecoZone {
    public var xmin: Int;
    public var xmax: Int;
    public var ymin: Int;
    public var ymax: Int;
    public var hasGround: Bool;
    public var hasCeiling: Bool;
    public var fullRect: Bool;
    public var flags: Int;
    public var gFlags: Int;
    public var rooms: Array<Room>;

    public function new(xmin: Null<Int>, ymin: Null<Int>, xmax: Null<Int>, ymax: Null<Int>) {
        this.xmin = cast(xmin, Int);
        this.xmax = cast(xmax, Int);
        this.ymin = cast(ymin, Int);
        this.ymax = cast(ymax, Int);
    }

    public function init(lmap: LevelMap): Void {
        var ymax2: Int;
        var f: Int;
        var r: Room;
        var var39: Int;
        var var40: Int;
        var var23: Bool;
        this.flags = 0;
        this.gFlags = -1;
        this.rooms = ([] : Array<Room>);
        var xmax2: Int = this.xmax;
        for (cx in this.xmin...xmax2) {
            ymax2 = this.ymax;
            for (cy in this.ymin...ymax2) {
                if (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei) {
                    f = lmap.decoGrid[cx + cy * lmap.wid];
                } else {
                    f = 0;
                }
                this.flags = this.flags | f;
                this.gFlags = this.gFlags & f;
                r = lmap.getRoomAt(cx, cy);
                if (r != null) {
                    var39 = -1;
                    var40 = -1;
                    for (var18 in this.rooms) {
                        var40++;
                        if (var18 == r) {
                            var39 = var40;
                            break;
                        }
                    }
                    var23 = var39 < 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    this.rooms.push(r);
                }
            }
        }
    }

    public function updateFlags(lmap: LevelMap): Void {
        var ymax2: Int;
        var f: Int;
        this.flags = 0;
        this.gFlags = -1;
        var xmax2: Int = this.xmax;
        for (cx in this.xmin...xmax2) {
            ymax2 = this.ymax;
            for (cy in this.ymin...ymax2) {
                if (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei) {
                    f = lmap.decoGrid[cx + cy * lmap.wid];
                } else {
                    f = 0;
                }
                this.flags = this.flags | f;
                this.gFlags = this.gFlags & f;
            }
        }
    }
}

class DecoPlatform {
    public var cx: Int;
    public var cy: Int;
    public var wid: Int;
    public var flags: Int;

    public function new(cx: Int, cy: Int, wid: Int, f: Int) {
        this.cx = cx;
        this.cy = cy;
        this.wid = wid;
        this.flags = f;
    }
}

class DecoTransition {
    public var xmin: Int;
    public var xmax: Int;
    public var ymin: Int;
    public var ymax: Int;
    public var dir: Direction;

    public function new(cx: Int, cy: Int, wid: Int, hei: Int, dir: Direction) {
        this.xmin = cx;
        this.ymin = cy;
        this.xmax = cx + wid;
        this.ymax = cy + hei;
        this.dir = dir;
    }
}

class AnimatedLight {
    public var light: PointLight;
    public var intensity: Float;

    public function new(l: PointLight) {
        this.light = l;
        this.intensity = l.shader.intensity__;
    }
}
