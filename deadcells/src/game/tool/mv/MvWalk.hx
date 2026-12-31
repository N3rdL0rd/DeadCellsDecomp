// This file has been completely decompiled.
package tool.mv;

import level.LevelMap;
import level.Platform;

class MvWalk extends tool.AutoMove {
    public static var tmpPath: tool.Path;

    @:s public var path: tool.Path;
    @:s public var pathFinderWeights: Map<LinkType, Float>;
    @:s public var canFall(default, set): Bool;
    @:s public var curJump: { var fx: Float; var hei: Float; var ratio: Float; var spd: Float; var tx: Float; var y: Float; };

    public dynamic function onEndJump(): Void {
    }

    public var t: tool.CPoint;
    public var next: tool.CPoint;

    public function new(entity: Entity) {
        super(entity);
        this.pathFinderWeights = new Map();
        this.set_canLeavePlatform(false);
        this.path = new tool.Path();
    }

    public override function init(): Void {
        super.init();
        if (tool.mv.MvWalk.tmpPath == null) {
            tool.mv.MvWalk.tmpPath = new tool.Path();
        }
    }

    public function set_canFall(b: Bool): Bool {
        if (b) {
            this.pathFinderWeights.set(LinkType.Fall, 0.3);
            this.pathFinderWeights.set(LinkType.HighFall, -1.0);
        } else {
            this.pathFinderWeights.set(LinkType.HighFall, -1.0);
            this.pathFinderWeights.set(LinkType.Fall, -1.0);
        }
        this.canFall = b;
        return b;
    }

    public function set_canLeavePlatform(b: Bool): Bool {
        this.set_canFall(b);
        return b;
    }

    public override function getNextPoint(): tool.CPoint {
        if (this.path == null || this.path.length == 0) {
            return null;
        }
        var path: tool.Path = this.path;
        var pt: tool.CPoint = path.data[(path.offset : Int) % (path.data.length : Int)];
        if (pt.cy == this.parent.cy) {
            return new tool.CPoint(pt.cx == this.parent.cx ? this.parent.cx : (pt.cx > this.parent.cx ? this.parent.cx + 1 : this.parent.cx - 1), this.parent.cy);
        }
        return new tool.CPoint(this.parent.cx, pt.cy == this.parent.cy ? this.parent.cy : (pt.cy > this.parent.cy ? this.parent.cy + 1 : this.parent.cy - 1));
    }

    public function basicCanGoto(cx: Int, cy: Int): Bool {
        var flag: Bool;
        if (this.parent.get_pf() != null) {
            var dy: Float = this.parent.get_pf().walkY - cy;
            if (!(2.0 < (dy < 0.0 ? -dy : dy)) && cx >= this.parent.get_pf().left) {
                var pf: Platform;
                pf = this.parent.get_pf();
                flag = cx > pf.left + pf.wid - 1;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        return true;
    }

    public override function gotoPixel(x: Float, y: Float, linearSpeed: Bool = true): Bool {
        return this.goto(Std.int(x / 24.0), Std.int(y / 24.0));
    }

    public function hJump(dcx: Float, cHei: Float, spd: Float, canJumpOverGap: Bool): Bool {
        var flag: Bool;
        if (this.parent.get_pf() != null) {
            var parent3: Entity = this.parent;
            var flag2: Bool;
            if (parent3._level != null) {
                var levelMap: LevelMap = (parent3._level == null ? null : parent3._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (parent3._level == null ? null : parent3._level.map);
                    var cx2: Int;
                    cx2 = parent3.cx;
                    var belowParentCy: Int;
                    belowParentCy = parent3.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((cx2 >= 0 && cx2 < levelMap2.wid && belowParentCy >= 0 && belowParentCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowParentCy * levelMap2.wid] & 1 != 0 : true) && parent3.yr >= (parent3._level == null ? null : parent3._level.map).getGroundYr(parent3.cx, parent3.cy, parent3.xr, parent3.yr) && parent3.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!parent3.ignoreSlopes && Math.abs(parent3.dy) < 0.1) {
                            if (parent3._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = parent3._level.map;
                            }
                            cx = parent3.cx;
                            cy = parent3.cy;
                            flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        if (canJumpOverGap) {
            var gapJumpDist: Int = this.getGapJumpDist(dcx);
            dcx = gapJumpDist;
        } else {
            var flag3: Bool;
            if (dcx > 0.0) {
                var value: Float;
                value = this.parent.cx + dcx;
                var pf: Platform;
                pf = this.parent.get_pf();
                flag3 = value > pf.left + pf.wid - 1;
            } else {
                flag3 = false;
            }
            if (flag3) {
                var pf2: Platform;
                pf2 = this.parent.get_pf();
                dcx = pf2.left + pf2.wid - 1 - this.parent.cx - 0.5;
            }
            if (dcx < 0.0 && this.parent.cx + dcx < this.parent.get_pf().left) {
                dcx = this.parent.get_pf().left - this.parent.cx + 0.5;
            }
        }
        if (dcx == 0.0) {
            return false;
        }
        this.stop();
        var parent4: Entity = this.parent;
        var parent2: Entity = this.parent;
        this.curJump = { fx: (parent4.cx + parent4.xr) * 24.0, tx: (this.parent.cx + 0.5 + dcx) * 24.0, y: (parent2.cy + parent2.yr) * 24.0, ratio: cast 0, spd: spd * 0.3 / (dcx < 0.0 ? -dcx : dcx), hei: cHei * 24.0 };
        return true;
    }

    public function hJumpWithoutChecks(dcx: Int, cHei: Float, spd: Float): Bool {
        var flag: Bool;
        if (this.parent.get_pf() != null) {
            var parent3: Entity = this.parent;
            var flag2: Bool;
            if (parent3._level != null && (parent3._level == null ? null : parent3._level.map) != null) {
                var groundMap: LevelMap = (parent3._level == null ? null : parent3._level.map);
                var groundX: Int = parent3.cx;
                var groundY: Int = parent3.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && parent3.yr >= (parent3._level == null ? null : parent3._level.map).getGroundYr(parent3.cx, parent3.cy, parent3.xr, parent3.yr) && parent3.dy == 0.0)) {
                    if (!parent3.ignoreSlopes && Math.abs(parent3.dy) < 0.1) {
                        var slopeMap: LevelMap = (parent3._level == null ? null : parent3._level.map);
                        var slopeX: Int = parent3.cx;
                        var slopeY: Int = parent3.cy;
                        flag2 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        if (dcx == 0) {
            return false;
        }
        this.stop();
        var parent4: Entity = this.parent;
        var dir: Int = ((dcx > 0 ? 1 : -1) >= 0 ? 1 : -1);
        if (parent4.onDirChange != null && parent4.dir != dir) {
            parent4.onDirChange(dir);
        }
        @:bypassAccessor parent4.dir = dir;
        var parent5: Entity = this.parent;
        var parent2: Entity = this.parent;
        this.curJump = {
            fx: (parent5.cx + parent5.xr) * 24.0,
            tx: (this.parent.cx + 0.5 + dcx) * 24.0,
            y: (parent2.cy + parent2.yr) * 24.0,
            ratio: cast 0,
            spd: spd * 0.3 / (dcx < 0 ? -(dcx : Float) : (dcx : Float)),
            hei: cHei * 24.0
        };
        return true;
    }

    public function hJumpTo(targetX: Float, cHei: Float, spd: Float): Bool {
        var flag: Bool;
        if (this.parent.get_pf() != null) {
            var parent5: Entity = this.parent;
            var flag2: Bool;
            if (parent5._level != null) {
                var levelMap: level.LevelMap;
                if (parent5._level == null) {
                    levelMap = null;
                } else {
                    levelMap = parent5._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: level.LevelMap;
                    if (parent5._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = parent5._level.map;
                    }
                    var cx2: Int;
                    cx2 = parent5.cx;
                    var belowParentCy: Int;
                    belowParentCy = parent5.cy + 1;
                    if ((cx2 >= 0 && cx2 < levelMap2.wid && belowParentCy >= 0 && belowParentCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowParentCy * levelMap2.wid] & 1 != 0 : true) && parent5.yr >= (parent5._level == null ? null : parent5._level.map).getGroundYr(parent5.cx, parent5.cy, parent5.xr, parent5.yr) && parent5.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!parent5.ignoreSlopes && Math.abs(parent5.dy) < 0.1) {
                            var levelMap3: level.LevelMap;
                            if (parent5._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = parent5._level.map;
                            }
                            var cx3: Int;
                            cx3 = parent5.cx;
                            var cy2: Int;
                            cy2 = parent5.cy;
                            flag2 = cx3 >= 0 && cx3 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei && levelMap3.collisions[cx3 + cy2 * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        var parent6: Entity = this.parent;
        if (targetX == (parent6.cx + parent6.xr) * 24.0) {
            return false;
        }
        var parent2: Entity = this.parent;
        var value: Float = ((parent2.cx + parent2.xr) * 24.0 - targetX) * 0.041666666666666664;
        var dist: Float = (value < 0.0 ? -value : value);
        var parent3: Entity = this.parent;
        var parent4: Entity = this.parent;
        var dir: Int = (((parent4.cx + parent4.xr) * 24.0 < targetX ? 1 : -1) >= 0 ? 1 : -1);
        if (parent3.onDirChange != null && parent3.dir != dir) {
            parent3.onDirChange(dir);
        }
        @:bypassAccessor parent3.dir = dir;
        var parent7: Entity = this.parent;
        var parent8: Entity = this.parent;
        this.curJump = { fx: (parent7.cx + parent7.xr) * 24.0, tx: targetX, y: (parent8.cy + parent8.yr) * 24.0, ratio: (0 : Float), spd: spd * 0.3 / dist, hei: cHei * 24.0 };
        return true;
    }

    public function getGapJumpDist(maxDistCase: Float): Int {
        var dir: Int = (maxDistCase > 0.0 ? 1 : (maxDistCase < 0.0 ? -1 : 0));
        var x: Int = this.parent.cx + dir;
        var gapFound: Bool = false;
        var best: Int = 0;
        while (true) {
            var dx: Float = x - this.parent.cx;
            if (!((dx < 0.0 ? -dx : dx) < (maxDistCase < 0.0 ? -maxDistCase : maxDistCase))) {
                break;
            }
            var levelMap: LevelMap = this.parent._level.map;
            var parentCy: Int = this.parent.cy;
            var hasColl: Bool;
            if (!(levelMap.hasColl(x, parentCy))) {
                var levelMap: LevelMap = this.parent._level.map;
                var aboveParentCy: Int = this.parent.cy - 1;
                hasColl = levelMap.hasColl(x, aboveParentCy);
            } else {
                hasColl = true;
            }
            if (hasColl) {
                return best;
            }
            var levelMap2: LevelMap = this.parent._level.map;
            var belowParentCy: Int = this.parent.cy + 1;
            if (!(levelMap2.hasColl(x, belowParentCy))) {
                gapFound = true;
            }
            var hasColl2: Bool;
            if (gapFound) {
                var levelMap: LevelMap = this.parent._level.map;
                var belowParentCy: Int = this.parent.cy + 1;
                hasColl2 = levelMap.hasColl(x, belowParentCy);
            } else {
                hasColl2 = false;
            }
            if (hasColl2) {
                return x - this.parent.cx;
            }
            var levelMap3: LevelMap;
            levelMap3 = this.parent._level.map;
            var belowParentCy2: Int;
            belowParentCy2 = this.parent.cy + 1;
            if (levelMap3.hasColl(x, belowParentCy2)) {
                best = x - this.parent.cx;
            }
            x += dir;
        }
        return best;
    }

    public override function goto(tx: Int, ty: Int): Bool {
        var levelMap: LevelMap = this.parent._level.map;
        var parentCx: Int = this.parent.cx;
        var parentCy: Int = this.parent.cy;
        if (levelMap.hasColl(parentCx, parentCy)) {
            return false;
        }
        if (!this.basicCanGoto(tx, ty)) {
            return false;
        }
        if (this.curJump != null) {
            return false;
        }
        if (!this.canFall) {
            var path2: tool.Path = this.path;
            path2.length = path2.offset = 0;
            var path3: tool.Path = this.path;
            if (path3.data.length - path3.length == 0) {
                path3.grow();
            }
            path3.offset = ((path3.offset - 1 + path3.data.length) : Int) % (path3.data.length : Int);
            path3.length++;
            var data: tool.CPoint = path3.data[(path3.offset : Int) % (path3.data.length : Int)];
            data.cx = tx;
            data.cy = ty;
        }
        var path4: tool.Path = this.path;
        var data2: tool.CPoint;
        if (path4.length > 0) {
            data2 = path4.data[((path4.length - 1 + path4.offset) : Int) % (path4.data.length : Int)];
        } else {
            return false;
        }
        return data2.cx == tx && data2.cy == ty;
    }

    public override function canGoto(tx: Int, ty: Int): Bool {
        var levelMap: LevelMap = this.parent._level.map;
        var parentCx: Int = this.parent.cx;
        var parentCy: Int = this.parent.cy;
        if (levelMap.hasColl(parentCx, parentCy)) {
            return false;
        }
        if (!this.canFall) {
            return this.basicCanGoto(tx, ty);
        }
        if (this.curJump != null) {
            return false;
        }
        var mvWalkTmpPath: tool.Path = tool.mv.MvWalk.tmpPath;
        var data: tool.CPoint;
        if (mvWalkTmpPath.length > 0) {
            data = mvWalkTmpPath.data[((mvWalkTmpPath.length - 1 + mvWalkTmpPath.offset) : Int) % (mvWalkTmpPath.data.length : Int)];
        } else {
            return false;
        }
        return data.cx == tx && data.cy == ty;
    }

    public override function stop(): Void {
        var pathLength: Int = this.path.length;
        if (pathLength > 0) {
            var path: tool.Path = this.path;
            path.length = path.offset = 0;
        }
    }

    public function cancelJump(): Void {
        this.curJump = null;
        this.onEndJump();
        this.onEndJump = function(): Void {
        };
    }

    public override function hasTarget(): Bool {
        return this.path.length > 0;
    }

    public function getJumpSpeed(): Float {
        if (this.curJump != null) {
            return this.curJump.spd;
        }
        return 0.0;
    }

    public function getWalkSpeed(): Float {
        return this.speed;
    }

    public function canWalk(): Bool {
        var parent: Entity = this.parent;
        var flag: Bool;
        if (parent._level != null) {
            var levelMap: LevelMap = (parent._level == null ? null : parent._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (parent._level == null ? null : parent._level.map);
                var cx2: Int;
                cx2 = parent.cx;
                var belowParentCy: Int;
                belowParentCy = parent.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowParentCy >= 0 && belowParentCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowParentCy * levelMap2.wid] & 1 != 0 : true) && parent.yr >= (parent._level == null ? null : parent._level.map).getGroundYr(parent.cx, parent.cy, parent.xr, parent.yr) && parent.dy == 0.0) {
                    flag = true;
                } else {
                    if (!parent.ignoreSlopes && Math.abs(parent.dy) < 0.1) {
                        if (parent._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = parent._level.map;
                        }
                        cx = parent.cx;
                        cy = parent.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var data: tool.CPoint;
        if (flag) {
            var path: tool.Path = this.path;
            data = path.data[(path.offset : Int) % (path.data.length : Int)];
        } else {
            return false;
        }
        var dy: Float = data.cy - this.parent.cy;
        return (dy < 0.0 ? -dy : dy) <= 1.0;
    }

    public function onStep(): Void {
    }

    public override function update(): Void {
        if (this.curJump != null && this.parent.isUnconscious()) {
            this.cancelJump();
        }
        if (this.curJump != null) {
            this.curJump.ratio += this.getJumpSpeed();
            if (this.curJump.ratio > 1.0) {
                this.cancelJump();
            } else {
                var tx: Float = this.curJump.fx + this.curJump.ratio * (this.curJump.tx - this.curJump.fx);
                var value: Float = this.curJump.ratio * 2.0 - 1.0;
                var value2: Float = this.curJump.ratio * 2.0 - 1.0;
                var value3: Float = this.curJump.ratio * 2.0 - 1.0;
                var ty: Float = this.curJump.y - this.curJump.hei * (1.0 - (value < 0.0 ? -value : value) * ((value2 < 0.0 ? -value2 : value2) * (value3 < 0.0 ? -value3 : value3)));
                var parent2: Entity = this.parent;
                this.parent.dx = (tx - (parent2.cx + parent2.xr) * 24.0) / 24.0;
                var parent3: Entity = this.parent;
                this.parent.dy = (ty - (parent3.cy + parent3.yr) * 24.0) / 24.0;
            }
        }
        var i: Int = 0;
        while (i < this.path.length) {
            var path3: tool.Path = this.path;
            var data: tool.CPoint = path3.data[(i + path3.offset) % path3.data.length];
            if (data.cx == this.parent.cx && data.cy == this.parent.cy) {
                var j: Int = 0;
                var n: Int = i + 1;
                while (j < n) {
                    j++;
                    var path2: tool.Path = this.path;
                    var pt2: tool.CPoint = path2.data[(path2.offset : Int) % (path2.data.length : Int)];
                    path2.offset = (path2.offset + 1) % path2.data.length;
                    path2.length--;
                }
                break;
            }
            i++;
        }
        if (this.path.length == 0) {
            return;
        }
        var path4: tool.Path = this.path;
        this.t = path4.data[path4.offset % path4.data.length];
        var path5: tool.Path = this.path;
        this.next = path5.data[(1 + path5.offset) % path5.data.length];
        if (this.canWalk()) {
            this.updateWalk();
        }
    }

    public function updateWalk(): Void {
        if (!this.parent.cd.has("stepIdle") && !this.parent.cd.has("stepMoving")) {
            var parentCd: tool.Cooldown = this.parent.cd;
            parentCd.setF("stepMoving", (15 + Std.random(3)), false);
            this.onStep();
        }
        if (this.parent.cd.has("stepMoving") && (this.parent.cx < this.t.cx || this.t.cx < this.parent.cx)) {
            var parent: Entity = this.parent;
            var dx2: Float = parent.dx;
            var parentDir: Int = this.parent.dir;
            var walkSpeed: Float = this.getWalkSpeed();
            parent.dx = dx2 + parentDir * walkSpeed;
        }
    }
}
