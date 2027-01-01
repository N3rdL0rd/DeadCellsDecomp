// This file has been completely decompiled.
package level;

#if macro
import haxe.macro.Expr;
#else
import level.LevelMap;
import level.Room;
import light.PointLight;
#end

/** Bit masks of `DecoFlag`, the values kept in `LevelMap.decoGrid` and in deco zones. **/
class DecoFlags {
    #if macro
    static function bits(flags: Array<Expr>): Int {
        var names: Array<String> = std.Type.getEnumConstructs(DecoFlag);
        var mask: Int = 0;
        for (flag in flags) {
            var index: Int = switch (flag.expr) {
                case EConst(CIdent(name)): names.indexOf(name);
                default: -1;
            }
            if (index < 0) {
                haxe.macro.Context.error("DecoFlag name expected", flag.pos);
            }
            mask |= 1 << index;
        }
        return mask;
    }
    #end

    /** The mask with every one of `flags` set, or 0 without any. **/
    public static macro function mask(flags: Array<Expr>): Expr {
        return macro $v{bits(flags)};
    }

    /** Whether `value` has any of `flags`. **/
    public static macro function has(value: Expr, flags: Array<Expr>): Expr {
        return macro $value & $v{bits(flags)} != 0;
    }
}

#if !macro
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
        this.flags = 0;
        this.gFlags = -1;
        this.rooms = ([] : Array<Room>);
        var xmax: Int = this.xmax;
        for (cx in this.xmin...xmax) {
            var ymax: Int;
            ymax = this.ymax;
            for (cy in this.ymin...ymax) {
                var f: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0);
                this.flags = this.flags | f;
                this.gFlags = this.gFlags & f;
                var r: Room = lmap.getRoomAt(cx, cy);
                var flag: Bool;
                if (r != null) {
                    var n: Int = -1;
                    var n2: Int = -1;
                    for (room in this.rooms) {
                        n2++;
                        if (room == r) {
                            n = n2;
                            break;
                        }
                    }
                    flag = n < 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.rooms.push(r);
                }
            }
        }
    }

    public function updateFlags(lmap: LevelMap): Void {
        this.flags = 0;
        this.gFlags = -1;
        for (cx in this.xmin...this.xmax) {
            for (cy in this.ymin...this.ymax) {
                var f: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0);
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
        this.intensity = l.shader.intensity;
    }
}
#end
