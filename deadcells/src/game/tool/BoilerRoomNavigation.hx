// This file has been completely decompiled.
package tool;

import level.LevelMap;
import libs.Process;

class BoilerRoomNavigation extends Process {
    public static var instance: tool.BoilerRoomNavigation;

    public var level: pr.Level;
    public var nodeCache: haxe.ds.IntMap<Dynamic>;
    public var levelWidth: Int;
    public var pathRequestQueue: Array<{ var requester: en.mob.BoilerRoom; var target: tool.CPoint; }>;

    public function new(_level: pr.Level) {
        super(_level);
        this.level = _level;
        this.levelWidth = this.level.map.wid;
        this.nodeCache = new haxe.ds.IntMap<Dynamic>();
        this.pathRequestQueue = new Array();
        tool.BoilerRoomNavigation.instance = this;
    }

    public function setLevel(_level: pr.Level): Void {
        if (this.destroyed) {
            super.init();
        }
        this.level = _level;
        this.levelWidth = this.level.map.wid;
        this.level.addChild(this);
    }

    public function pushOrUpdatePathRequest(requester: en.mob.BoilerRoom, target: tool.CPoint): Void {
        for (pathRequest in this.pathRequestQueue) {
            if (pathRequest.requester.__uid == requester.__uid) {
                pathRequest.target = target;
                return;
            }
        }
        this.pathRequestQueue.push(cast { requester: requester, target: target });
    }

    public function cancelPathRequest(requester: en.mob.BoilerRoom): Void {
        var i: Int = 0;
        while (i < this.pathRequestQueue.length) {
            var pathRequest: { var requester: en.mob.BoilerRoom; var target: tool.CPoint; };
            pathRequest = this.pathRequestQueue[i];
            if (pathRequest.requester.__uid == requester.__uid) {
                this.pathRequestQueue.splice(i, 1);
                return;
            }
            i++;
        }
    }

    public function generatePath(targetCX: Int, targetCY: Int, startCX: Int, startCY: Int): Array<tool.CPoint> {
        var path: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var open: Array<CrashlinkStructs.Rec21129> = ([] : Array<CrashlinkStructs.Rec21129>);
        var closed: haxe.ds.IntMap<CrashlinkStructs.Rec21129> = new haxe.ds.IntMap<CrashlinkStructs.Rec21129>();
        var startNode: CrashlinkStructs.Rec21129 = this.getNodeFromPosition(startCX, startCY);
        var currentNode: CrashlinkStructs.Rec21129 = cast startNode;
        var currentCX: Int = startNode.x;
        var currentCY: Int = startNode.y;
        open.push(startNode);
        while (true) {
            var var28: Bool;
            if (open.length > 0) {
                var var48: Int = Std.int(Math.abs(currentCX - targetCX));
                var var51: Int = Std.int(Math.abs(currentCY - targetCY));
                var var57: Int;
                if (var48 != 0 && var51 != 0) {
                    var57 = Std.int(10.0 * Math.sqrt(var48 * var48 + var51 * var51));
                } else {
                    var57 = 10 * (var48 + var51);
                }
                var28 = var57 > 15;
            } else {
                var28 = false;
            }
            if (!var28) {
                break;
            }
            currentNode = open[0];
            currentCX = currentNode.x;
            currentCY = currentNode.y;
            currentNode.open = false;
            currentNode.closed = true;
            closed.set(this.posToKey(currentNode.x, currentNode.y), currentNode);
            open.remove(currentNode);
            var var74: Int = currentCX + 2;
            for (x in currentCX - 1...var74) {
                var var77: Int;
                var77 = currentCY + 2;
                for (y in currentCY - 1...var77) {
                    var currentGCost: Int;
                    currentGCost = currentNode.gCost + 10;
                    if (currentCX != x && currentCY != y) {
                        currentGCost += 4;
                    }
                    if (!this.isCollision(x, y) && !closed.exists(this.posToKey(x, y))) {
                        var neighbour: CrashlinkStructs.Rec21129;
                        neighbour = this.getNodeFromPosition(x, y);
                        if (!neighbour.open) {
                            neighbour.gCost = currentGCost;
                            var var88: Int;
                            var88 = Std.int(Math.abs(x - targetCX));
                            var var92: Int;
                            var92 = Std.int(Math.abs(y - targetCY));
                            var var100: Int;
                            if (var88 != 0 && var92 != 0) {
                                var100 = Std.int(10.0 * Math.sqrt(var88 * var88 + var92 * var92));
                            } else {
                                var100 = 10 * (var88 + var92);
                            }
                            neighbour.hCost = var100;
                            neighbour.fCost = neighbour.gCost + neighbour.hCost;
                            neighbour.parent = currentNode;
                            neighbour.open = true;
                            open.push(neighbour);
                        } else {
                            if (neighbour.open && currentGCost < neighbour.gCost) {
                                neighbour.gCost = currentGCost;
                                neighbour.fCost = neighbour.gCost + neighbour.hCost;
                                neighbour.parent = currentNode;
                                neighbour.open = true;
                            }
                        }
                    }
                }
            }
            var var39: ((Dynamic, Dynamic) -> Int);
            if (__anon_34827 == null) {
                var39 = null;
            } else {
                var39 = __anon_34827;
            }
            open.sort(var39);
        }
        var var116: Int = Std.int(Math.abs(currentCX - targetCX));
        var var120: Int = Std.int(Math.abs(currentCY - targetCY));
        var var130: Int;
        if (var116 != 0 && var120 != 0) {
            var130 = Std.int(10.0 * Math.sqrt(var116 * var116 + var120 * var120));
        } else {
            var130 = 10 * (var116 + var120);
        }
        if (var130 <= 15) {
            while (currentNode.parent != null) {
                var currentNodeX: Int;
                currentNodeX = currentNode.x;
                var currentNodeY: Int;
                currentNodeY = currentNode.y;
                var cPoint: tool.CPoint;
                cPoint = new tool.CPoint(currentNodeX, currentNode.y);
                path.push(cPoint);
                currentNode = currentNode.parent;
            }
        }
        open.splice(0, open.length);
        closed.clear();
        this.nodeCache.clear();
        return path;
    }

    public function isCollision(x: Int, y: Int): Bool {
        var levelMap: LevelMap = this.level.map;
        if (x < 0 || x >= levelMap.wid || y < 0 || y >= levelMap.hei || levelMap.collisions[x + y * levelMap.wid] & 1 != 0) {
            var levelMap2: LevelMap = this.level.map;
            if (x >= 0 && x < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                if (levelMap2.collisions[x + y * levelMap2.wid] & 64 != 0) {
                    return false;
                }
            }
            var levelMap3: LevelMap = this.level.map;
            var var14: Bool;
            if (x >= 0 && x < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                if (x >= 0 && x < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                    if (levelMap3.collisions[x + y * levelMap3.wid] & 8 != 0) {
                        if (x < 0 || x >= levelMap3.wid || y + 1 < 0 || y + 1 >= levelMap3.hei || levelMap3.collisions[x + (y + 1) * levelMap3.wid] & 1 != 0) {
                            var14 = x >= 0 && x < levelMap3.wid && y - 1 >= 0 && y - 1 < levelMap3.hei && levelMap3.collisions[x + (y - 1) * levelMap3.wid] & 512 != 0;
                        } else {
                            var14 = true;
                        }
                    } else {
                        var14 = false;
                    }
                } else {
                    var14 = false;
                }
            } else {
                var14 = false;
            }
            return !var14;
        }
        return false;
    }

    public function posToKey(x: Int, y: Int): Int {
        return y * this.levelWidth + x;
    }

    public function getNodeFromPosition(x: Int, y: Int): CrashlinkStructs.Rec21129 {
        var key: Int = this.posToKey(x, y);
        var node: CrashlinkStructs.Rec21129 = this.nodeCache.get(key);
        if (node == null) {
            node = { x: x, y: y, gCost: 0, hCost: 0, fCost: 0, parent: null, open: false, closed: false };
            this.nodeCache.set(key, node);
        }
        return node;
    }

    public override function update(): Void {
        if (this.pathRequestQueue.length != 0) {
            var pathRequest: { var requester: en.mob.BoilerRoom; var target: tool.CPoint; } = this.pathRequestQueue[0];
            var path: Array<tool.CPoint> = this.generatePath(pathRequest.target.cx, pathRequest.target.cy, pathRequest.requester.cx, pathRequest.requester.cy);
            pathRequest.requester.onPathGenerated(path);
            this.pathRequestQueue.shift();
        }
    }

    public static function __anon_34827(a: CrashlinkStructs.Rec21129, b: CrashlinkStructs.Rec21129): Int {
        var diff: Int = a.fCost - b.fCost;
        if (diff == 0) {
            diff = a.hCost - b.hCost;
        }
        return (diff > 0 ? 1 : -1);
    }
}
