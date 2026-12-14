// This file has been completely decompiled.
package level;

import level.LevelMap;
import level.Room;

class Platform {
    public var lMap: LevelMap;
    public var left: Int;
    public var walkY: Int;
    public var collY: Int;
    public var wid: Int;
    public var heights: Array<Int>;
    public var minHeight: Int;
    public var maxHeight: Int;
    public var occupations: haxe.ds.IntMap<Dynamic>;
    public var occupiedCount: Int;

    public function new(map: LevelMap, left: Int, y: Int, wid: Int) {
        var var50: Int;
        var var20: Int;
        this.lMap = map;
        this.left = left;
        this.walkY = y;
        this.collY = y + 1;
        this.wid = wid;
        this.occupiedCount = 0;
        this.minHeight = 99999;
        this.maxHeight = 0;
        var var8: Array<Int> = ([] : Array<Int>);
        if (wid > 0) {
            var8[wid - 1] = cast(null, Int);
        }
        this.heights = var8;
        var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(this.left, this.left + this.wid - 1 + 1);
        while (x.hasNext()) {
            var x1: Int = x.next();
            var h: Int = this.walkY - this.lMap.getCeilY(x1, this.walkY, false, false) + 1;
            var minHeight2: Int = this.minHeight;
            if (h < minHeight2) {
                var50 = h;
            } else {
                var50 = minHeight2;
            }
            this.minHeight = var50;
            var maxHeight2: Int = this.maxHeight;
            if (maxHeight2 < h) {
                var20 = h;
            } else {
                var20 = maxHeight2;
            }
            this.maxHeight = var20;
            this.heights[x1 - left] = h;
        }
    }

    public function getPoints(): Array<tool.CPoint> {
        var all: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(this.left, this.left + this.wid - 1 + 1);
        while (x.hasNext()) {
            var x1: Int = x.next();
            all.push(new tool.CPoint(x1, this.walkY));
        }
        return all;
    }

    public function getFreePoints(): Array<tool.CPoint> {
        var x1: Int;
        var all: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(this.left, this.left + this.wid - 1 + 1);
        while (x.hasNext()) {
            x1 = x.next();
            if (this.occupations != null && this.occupations.exists(x1 - this.left)) {
                continue;
            }
            all.push(new tool.CPoint(x1, this.walkY));
        }
        return all;
    }

    public function addOccupation(globalCx: Int, dist: Null<Int> = 1): Void {
        var var9: Int;
        if (globalCx < this.left || this.left + this.wid - 1 < globalCx) {
            return;
        }
        if (this.occupations == null) {
            this.occupations = new haxe.ds.IntMap<Dynamic>();
        }
        var var23: Int = cast(dist, Int) + 1;
        for (i in -cast(dist, Int)...var23) {
            var9 = globalCx + i;
            if (globalCx + i >= this.left && this.left + this.wid - 1 >= globalCx + i) {
                if (this.occupations == null || !this.occupations.exists(var9 - this.left)) {
                    this.occupiedCount++;
                }
                this.occupations.set(var9 - this.left, true);
            }
        }
    }

    public function listFreeXs(borderDist: Null<Int> = 0, inRoom: Room, isFreeCond: ((Int, Int) -> Bool)): Array<Int> {
        var var15: Bool;
        var lMap2: LevelMap;
        var walkY2: Int;
        var var49: Int;
        var var20: Int = this.wid - this.occupiedCount;
        if ((var20 < 0 ? 0 : var20) == 0) {
            return ([] : Array<Int>);
        }
        var a: Array<Int> = ([] : Array<Int>);
        var var40: Int = this.left + this.wid - 1 - cast(borderDist, Int) + 1;
        for (cx in this.left + cast(borderDist, Int)...var40) {
            if (this.occupations != null && this.occupations.exists(cx - this.left)) {
                var15 = false;
            } else {
                if (inRoom != null) {
                    lMap2 = this.lMap;
                    walkY2 = this.walkY;
                    if (cx >= 0 && cx < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei) {
                        var49 = lMap2.cellToRoom[cx + walkY2 * lMap2.wid];
                    } else {
                        var49 = -1;
                    }
                    var15 = var49 == inRoom.id;
                } else {
                    var15 = true;
                }
            }
            if (var15 && (isFreeCond == null || isFreeCond(cx, this.walkY))) {
                a.push(cx);
            }
        }
        return a;
    }

    public function overlapsRoom(rid: Int): Bool {
        var var20: Int;
        var var36: Int;
        var var11: Bool;
        var var57: Int;
        var var79: Int;
        var lMap2: LevelMap = this.lMap;
        var left2: Int = this.left;
        var walkY2: Int = this.walkY;
        if (left2 >= 0 && left2 < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei) {
            var20 = lMap2.cellToRoom[left2 + walkY2 * lMap2.wid];
        } else {
            var20 = -1;
        }
        if (var20 == rid) {
            var lMap3: LevelMap = this.lMap;
            var var27: Int = this.left + this.wid - 1;
            var walkY3: Int = this.walkY;
            if (var27 >= 0 && var27 < lMap3.wid && walkY3 >= 0 && walkY3 < lMap3.hei) {
                var36 = lMap3.cellToRoom[var27 + walkY3 * lMap3.wid];
            } else {
                var36 = -1;
            }
            var11 = var36 == rid;
        } else {
            var11 = false;
        }
        if (var11) {
            return true;
        }
        var x: Int = this.left;
        while (x < this.left + this.wid - 1) {
            var lMap4: LevelMap = this.lMap;
            var walkY4: Int = this.walkY;
            if (x >= 0 && x < lMap4.wid && walkY4 >= 0 && walkY4 < lMap4.hei) {
                var57 = lMap4.cellToRoom[x + walkY4 * lMap4.wid];
            } else {
                var57 = -1;
            }
            if (var57 == rid) {
                return true;
            }
            x += 5;
        }
        var lMap5: LevelMap = this.lMap;
        var var69: Int = this.left + this.wid - 1;
        var walkY5: Int = this.walkY;
        if (var69 >= 0 && var69 < lMap5.wid && walkY5 >= 0 && walkY5 < lMap5.hei) {
            var79 = lMap5.cellToRoom[var69 + walkY5 * lMap5.wid];
        } else {
            var79 = -1;
        }
        return var79 == rid;
    }

    public function hasRoomType(t: String): Bool {
        var r: Room;
        var x: Int = this.left;
        while (x < this.left + this.wid - 1) {
            r = this.lMap.getRoomAt(x, this.walkY);
            if (r != null && r.rType == t) {
                return true;
            }
            x += 5;
        }
        r = this.lMap.getRoomAt(this.left + this.wid - 1, this.walkY);
        return r != null && r.rType == t;
    }

    public function isInRoomGroup(roomGroup: Int): Bool {
        var leftRoomId: Int;
        var rightRoomId: Int;
        var lMap2: LevelMap = this.lMap;
        var left2: Int = this.left;
        var walkY2: Int = this.walkY;
        if (left2 >= 0 && left2 < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei) {
            leftRoomId = lMap2.cellToRoom[left2 + walkY2 * lMap2.wid];
        } else {
            leftRoomId = -1;
        }
        var lMap3: LevelMap = this.lMap;
        var var28: Int = this.left + this.wid - 1;
        var walkY3: Int = this.walkY;
        if (var28 >= 0 && var28 < lMap3.wid && walkY3 >= 0 && walkY3 < lMap3.hei) {
            rightRoomId = lMap3.cellToRoom[var28 + walkY3 * lMap3.wid];
        } else {
            rightRoomId = -1;
        }
        return this.lMap.getRoomById(leftRoomId).rGroup == roomGroup || this.lMap.getRoomById(rightRoomId).rGroup == roomGroup;
    }
}
