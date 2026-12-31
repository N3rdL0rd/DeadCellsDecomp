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
        var heights: Array<Int> = ([] : Array<Int>);
        if (wid > 0) {
            heights[wid - 1] = cast(null, Int);
        }
        this.heights = heights;
        var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(this.left, this.left + this.wid - 1 + 1);
        while (x.hasNext()) {
            var x: Int = x.next();
            var h: Int = this.walkY - this.lMap.getCeilY(x, this.walkY, false, false) + 1;
            var minHeight: Int = this.minHeight;
            var minHeight3: Int = (h < minHeight ? h : minHeight);
            this.minHeight = minHeight3;
            var maxHeight: Int = this.maxHeight;
            var maxHeight3: Int = (maxHeight < h ? h : maxHeight);
            this.maxHeight = maxHeight3;
            this.heights[x - left] = h;
        }
    }

    public function getPoints(): Array<tool.CPoint> {
        var all: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(this.left, this.left + this.wid - 1 + 1);
        while (x.hasNext()) {
            var x: Int = x.next();
            all.push(new tool.CPoint(x, this.walkY));
        }
        return all;
    }

    public function getFreePoints(): Array<tool.CPoint> {
        var all: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(this.left, this.left + this.wid - 1 + 1);
        while (x.hasNext()) {
            var x2: Int;
            x2 = x.next();
            if (this.occupations != null && this.occupations.exists(x2 - this.left)) {
                continue;
            }
            all.push(new tool.CPoint(x2, this.walkY));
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
        var diff: Int = this.wid - this.occupiedCount;
        if ((diff < 0 ? 0 : diff) == 0) {
            return ([] : Array<Int>);
        }
        var a: Array<Int> = ([] : Array<Int>);
        var n2: Int = this.left + this.wid - 1 - cast(borderDist, Int) + 1;
        for (cx in this.left + cast(borderDist, Int)...n2) {
            var flag: Bool;
            if (this.occupations != null && this.occupations.exists(cx - this.left)) {
                flag = false;
            } else {
                if (inRoom != null) {
                    var lMap: LevelMap;
                    lMap = this.lMap;
                    var walkY2: Int;
                    walkY2 = this.walkY;
                    var cellToRoom: Int = (cx >= 0 && cx < lMap.wid && walkY2 >= 0 && walkY2 < lMap.hei ? lMap.cellToRoom[cx + walkY2 * lMap.wid] : -1);
                    flag = cellToRoom == inRoom.id;
                } else {
                    flag = true;
                }
            }
            if (flag && (isFreeCond == null || isFreeCond(cx, this.walkY))) {
                a.push(cx);
            }
        }
        return a;
    }

    public function overlapsRoom(rid: Int): Bool {
        var lMap2: LevelMap = this.lMap;
        var left: Int = this.left;
        var walkY2: Int = this.walkY;
        var cellToRoom: Int = (left >= 0 && left < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei ? lMap2.cellToRoom[left + walkY2 * lMap2.wid] : -1);
        var flag: Bool;
        if (cellToRoom == rid) {
            var lMap3: LevelMap = this.lMap;
            var n: Int = this.left + this.wid - 1;
            var walkY3: Int = this.walkY;
            var cellToRoom2: Int = (n >= 0 && n < lMap3.wid && walkY3 >= 0 && walkY3 < lMap3.hei ? lMap3.cellToRoom[n + walkY3 * lMap3.wid] : -1);
            flag = cellToRoom2 == rid;
        } else {
            flag = false;
        }
        if (flag) {
            return true;
        }
        var x: Int = this.left;
        while (x < this.left + this.wid - 1) {
            var lMap4: LevelMap = this.lMap;
            var walkY4: Int = this.walkY;
            var cellToRoom3: Int = (x >= 0 && x < lMap4.wid && walkY4 >= 0 && walkY4 < lMap4.hei ? lMap4.cellToRoom[x + walkY4 * lMap4.wid] : -1);
            if (cellToRoom3 == rid) {
                return true;
            }
            x += 5;
        }
        var lMap5: LevelMap = this.lMap;
        var n2: Int = this.left + this.wid - 1;
        var walkY5: Int = this.walkY;
        var cellToRoom4: Int = (n2 >= 0 && n2 < lMap5.wid && walkY5 >= 0 && walkY5 < lMap5.hei ? lMap5.cellToRoom[n2 + walkY5 * lMap5.wid] : -1);
        return cellToRoom4 == rid;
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
        var left: Int = this.left;
        var walkY2: Int = this.walkY;
        var leftRoomId: Int = (left >= 0 && left < lMap2.wid && walkY2 >= 0 && walkY2 < lMap2.hei ? lMap2.cellToRoom[left + walkY2 * lMap2.wid] : -1);
        var lMap3: LevelMap = this.lMap;
        var n: Int = this.left + this.wid - 1;
        var walkY3: Int = this.walkY;
        var rightRoomId: Int = (n >= 0 && n < lMap3.wid && walkY3 >= 0 && walkY3 < lMap3.hei ? lMap3.cellToRoom[n + walkY3 * lMap3.wid] : -1);
        return this.lMap.getRoomById(leftRoomId).rGroup == roomGroup || this.lMap.getRoomById(rightRoomId).rGroup == roomGroup;
    }
}
