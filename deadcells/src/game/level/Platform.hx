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
            var var50: Int = (h < minHeight2 ? h : minHeight2);
            this.minHeight = var50;
            var maxHeight2: Int = this.maxHeight;
            var var20: Int = (maxHeight2 < h ? h : maxHeight2);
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
        var all: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(this.left, this.left + this.wid - 1 + 1);
        while (x.hasNext()) {
            var x1: Int;
            x1 = x.next();
            if (this.occupations != null && this.occupations.exists(x1 - this.left)) {
                continue;
            }
            all.push(new tool.CPoint(x1, this.walkY));
        }
        return all;
    }

    public function addOccupation(globalCx: Int, dist: Null<Int> = 1): Void {
        if (globalCx < this.left || this.left + this.wid - 1 < globalCx) {
            return;
        }
        if (this.occupations == null) {
            this.occupations = new haxe.ds.IntMap<Dynamic>();
        }
        for (i in -cast(dist, Int)...(cast(dist, Int) + 1)) {
            var cx = globalCx + i;
            if (cx >= this.left && this.left + this.wid - 1 >= cx) {
                if (this.occupations == null || !this.occupations.exists(cx - this.left)) {
                    this.occupiedCount++;
                }
                this.occupations.set(cx - this.left, true);
            }
        }
    }

    public function listFreeXs(borderDist: Null<Int> = 0, inRoom: Room, isFreeCond: ((Int, Int) -> Bool)): Array<Int> {
        var var20: Int = this.wid - this.occupiedCount;
        if ((var20 < 0 ? 0 : var20) == 0) {
            return ([] : Array<Int>);
        }
        var a: Array<Int> = ([] : Array<Int>);
        var var40: Int = this.left + this.wid - 1 - cast(borderDist, Int) + 1;
        for (cx in this.left + cast(borderDist, Int)...var40) {
            var var15: Bool;
            if (this.occupations != null && this.occupations.exists(cx - this.left)) {
                var15 = false;
            } else {
                if (inRoom != null) {
                    var lMap2: LevelMap;
                    lMap2 = this.lMap;
                    var walkY2: Int;
                    walkY2 = this.walkY;
                    var var49: Int = (cx >= 0 && cx < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei ? lMap2.cellToRoom[cx + walkY2 * lMap2.wid] : -1);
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
        var lMap2: LevelMap = this.lMap;
        var left2: Int = this.left;
        var walkY2: Int = this.walkY;
        var var20: Int = (left2 >= 0 && left2 < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei ? lMap2.cellToRoom[left2 + walkY2 * lMap2.wid] : -1);
        var var11: Bool;
        if (var20 == rid) {
            var lMap3: LevelMap = this.lMap;
            var var27: Int = this.left + this.wid - 1;
            var walkY3: Int = this.walkY;
            var var36: Int = (var27 >= 0 && var27 < lMap3.wid && walkY3 >= 0 && walkY3 < lMap3.hei ? lMap3.cellToRoom[var27 + walkY3 * lMap3.wid] : -1);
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
            var var57: Int = (x >= 0 && x < lMap4.wid && walkY4 >= 0 && walkY4 < lMap4.hei ? lMap4.cellToRoom[x + walkY4 * lMap4.wid] : -1);
            if (var57 == rid) {
                return true;
            }
            x += 5;
        }
        var lMap5: LevelMap = this.lMap;
        var var69: Int = this.left + this.wid - 1;
        var walkY5: Int = this.walkY;
        var var79: Int = (var69 >= 0 && var69 < lMap5.wid && walkY5 >= 0 && walkY5 < lMap5.hei ? lMap5.cellToRoom[var69 + walkY5 * lMap5.wid] : -1);
        return var79 == rid;
    }

    public function hasRoomType(t: String): Bool {
        var x: Int = this.left;
        var r: Room;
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
        var lMap2: LevelMap = this.lMap;
        var left2: Int = this.left;
        var walkY2: Int = this.walkY;
        var leftRoomId: Int = (left2 >= 0 && left2 < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei ? lMap2.cellToRoom[left2 + walkY2 * lMap2.wid] : -1);
        var lMap3: LevelMap = this.lMap;
        var var28: Int = this.left + this.wid - 1;
        var walkY3: Int = this.walkY;
        var rightRoomId: Int = (var28 >= 0 && var28 < lMap3.wid && walkY3 >= 0 && walkY3 < lMap3.hei ? lMap3.cellToRoom[var28 + walkY3 * lMap3.wid] : -1);
        return this.lMap.getRoomById(leftRoomId).rGroup == roomGroup || this.lMap.getRoomById(rightRoomId).rGroup == roomGroup;
    }
}
