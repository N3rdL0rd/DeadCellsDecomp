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
        var path2: tool.Path = this.path;
        var pt: tool.CPoint = path2.data[(path2.offset : Int) % (path2.data.length : Int)];
        if (pt.cy == this.parent.cy) {
            return new tool.CPoint(pt.cx == this.parent.cx ? this.parent.cx : (pt.cx > this.parent.cx ? this.parent.cx + 1 : this.parent.cx - 1), this.parent.cy);
        }
        return new tool.CPoint(this.parent.cx, pt.cy == this.parent.cy ? this.parent.cy : (pt.cy > this.parent.cy ? this.parent.cy + 1 : this.parent.cy - 1));
    }

    public function basicCanGoto(cx: Int, cy: Int): Bool {
        var var10: Bool;
        if (this.parent.get_pf() != null) {
            var var7: Float = this.parent.get_pf().walkY - cy;
            if (!(2.0 < (var7 < 0.0 ? -var7 : var7)) && cx >= this.parent.get_pf().left) {
                var pf: Platform;
                pf = this.parent.get_pf();
                var10 = cx > pf.left + pf.wid - 1;
            } else {
                var10 = true;
            }
        } else {
            var10 = false;
        }
        if (var10) {
            return false;
        }
        return true;
    }

    public override function gotoPixel(x: Float, y: Float, linearSpeed: Bool = true): Bool {
        return this.goto(Std.int(x / 24.0), Std.int(y / 24.0));
    }

    public function hJump(dcx: Float, cHei: Float, spd: Float, canJumpOverGap: Bool): Bool {
        var var80: Bool;
        if (this.parent.get_pf() != null) {
            var parent3: Entity = this.parent;
            var var26: Bool;
            if (parent3._level != null) {
                var var10: LevelMap = (parent3._level == null ? null : parent3._level.map);
                if (var10 != null) {
                    var var37: LevelMap = (parent3._level == null ? null : parent3._level.map);
                    var cx2: Int;
                    cx2 = parent3.cx;
                    var var39: Int;
                    var39 = parent3.cy + 1;
                    var var62: LevelMap;
                    var var64: Int;
                    var var65: Int;
                    if ((cx2 >= 0 && cx2 < var37.wid && var39 >= 0 && var39 < var37.hei ? var37.collisions[cx2 + var39 * var37.wid] & 1 != 0 : true) && parent3.yr >= (parent3._level == null ? null : parent3._level.map).getGroundYr(parent3.cx, parent3.cy, parent3.xr, parent3.yr) && parent3.dy == 0.0) {
                        var26 = true;
                    } else {
                        if (!parent3.ignoreSlopes && Math.abs(parent3.dy) < 0.1) {
                            if (parent3._level == null) {
                                var62 = null;
                            } else {
                                var62 = parent3._level.map;
                            }
                            var64 = parent3.cx;
                            var65 = parent3.cy;
                            var26 = var64 >= 0 && var64 < var62.wid && var65 >= 0 && var65 < var62.hei && var62.collisions[var64 + var65 * var62.wid] & 512 != 0;
                        } else {
                            var26 = false;
                        }
                    }
                } else {
                    var26 = false;
                }
            } else {
                var26 = false;
            }
            var80 = !var26;
        } else {
            var80 = true;
        }
        if (var80) {
            return false;
        }
        if (canJumpOverGap) {
            var gapJumpDist: Int = this.getGapJumpDist(dcx);
            dcx = gapJumpDist;
        } else {
            var var97: Bool;
            if (dcx > 0.0) {
                var var89: Float;
                var89 = this.parent.cx + dcx;
                var pf: Platform;
                pf = this.parent.get_pf();
                var97 = var89 > pf.left + pf.wid - 1;
            } else {
                var97 = false;
            }
            if (var97) {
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
        var var79: Bool;
        if (this.parent.get_pf() != null) {
            var parent3: Entity = this.parent;
            var var25: Bool;
            if (parent3._level != null && (parent3._level == null ? null : parent3._level.map) != null) {
                var groundMap: LevelMap = (parent3._level == null ? null : parent3._level.map);
                var groundX: Int = parent3.cx;
                var groundY: Int = parent3.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && parent3.yr >= (parent3._level == null ? null : parent3._level.map).getGroundYr(parent3.cx, parent3.cy, parent3.xr, parent3.yr) && parent3.dy == 0.0)) {
                    if (!parent3.ignoreSlopes && Math.abs(parent3.dy) < 0.1) {
                        var slopeMap: LevelMap = (parent3._level == null ? null : parent3._level.map);
                        var slopeX: Int = parent3.cx;
                        var slopeY: Int = parent3.cy;
                        var25 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = true;
                }
            } else {
                var25 = false;
            }
            var79 = !var25;
        } else {
            var79 = true;
        }
        if (var79) {
            return false;
        }
        if (dcx == 0) {
            return false;
        }
        this.stop();
        var parent4: Entity = this.parent;
        var var88: Int = ((dcx > 0 ? 1 : -1) >= 0 ? 1 : -1);
        if (parent4.onDirChange != null && parent4.dir != var88) {
            parent4.onDirChange(var88);
        }
        @:bypassAccessor parent4.dir = var88;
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
        var var82: Bool;
        if (this.parent.get_pf() != null) {
            var parent5: Entity = this.parent;
            var var25: Bool;
            if (parent5._level != null) {
                var var9: level.LevelMap;
                if (parent5._level == null) {
                    var9 = null;
                } else {
                    var9 = parent5._level.map;
                }
                if (var9 != null) {
                    var var39: level.LevelMap;
                    if (parent5._level == null) {
                        var39 = null;
                    } else {
                        var39 = parent5._level.map;
                    }
                    var cx2: Int;
                    cx2 = parent5.cx;
                    var var41: Int;
                    var41 = parent5.cy + 1;
                    if ((cx2 >= 0 && cx2 < var39.wid && var41 >= 0 && var41 < var39.hei ? var39.collisions[cx2 + var41 * var39.wid] & 1 != 0 : true) && parent5.yr >= (parent5._level == null ? null : parent5._level.map).getGroundYr(parent5.cx, parent5.cy, parent5.xr, parent5.yr) && parent5.dy == 0.0) {
                        var25 = true;
                    } else {
                        if (!parent5.ignoreSlopes && Math.abs(parent5.dy) < 0.1) {
                            var var64: level.LevelMap;
                            if (parent5._level == null) {
                                var64 = null;
                            } else {
                                var64 = parent5._level.map;
                            }
                            var cx3: Int;
                            cx3 = parent5.cx;
                            var cy2: Int;
                            cy2 = parent5.cy;
                            var25 = cx3 >= 0 && cx3 < var64.wid && cy2 >= 0 && cy2 < var64.hei && var64.collisions[cx3 + cy2 * var64.wid] & 512 != 0;
                        } else {
                            var25 = false;
                        }
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
            var82 = !var25;
        } else {
            var82 = true;
        }
        if (var82) {
            return false;
        }
        var parent6: Entity = this.parent;
        if (targetX == (parent6.cx + parent6.xr) * 24.0) {
            return false;
        }
        var parent2: Entity = this.parent;
        var var100: Float = ((parent2.cx + parent2.xr) * 24.0 - targetX) * 0.041666666666666664;
        var dist: Float = (var100 < 0.0 ? -var100 : var100);
        var parent3: Entity = this.parent;
        var parent4: Entity = this.parent;
        var var109: Int = (((parent4.cx + parent4.xr) * 24.0 < targetX ? 1 : -1) >= 0 ? 1 : -1);
        if (parent3.onDirChange != null && parent3.dir != var109) {
            parent3.onDirChange(var109);
        }
        @:bypassAccessor parent3.dir = var109;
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
            var var3: Float = x - this.parent.cx;
            if (!((var3 < 0.0 ? -var3 : var3) < (maxDistCase < 0.0 ? -maxDistCase : maxDistCase))) {
                break;
            }
            var map2: LevelMap = this.parent._level.map;
            var parentCy: Int = this.parent.cy;
            var var21: Bool;
            if (!(map2.hasColl(x, parentCy))) {
                var map3: LevelMap = this.parent._level.map;
                var var51: Int = this.parent.cy - 1;
                var21 = map3.hasColl(x, var51);
            } else {
                var21 = true;
            }
            if (var21) {
                return best;
            }
            var map5: LevelMap = this.parent._level.map;
            var var73: Int = this.parent.cy + 1;
            if (!(map5.hasColl(x, var73))) {
                gapFound = true;
            }
            var var24: Bool;
            if (gapFound) {
                var map4: LevelMap = this.parent._level.map;
                var var97: Int = this.parent.cy + 1;
                var24 = map4.hasColl(x, var97);
            } else {
                var24 = false;
            }
            if (var24) {
                return x - this.parent.cx;
            }
            var map6: LevelMap;
            map6 = this.parent._level.map;
            var var122: Int;
            var122 = this.parent.cy + 1;
            if (map6.hasColl(x, var122)) {
                best = x - this.parent.cx;
            }
            x += dir;
        }
        return best;
    }

    public override function goto(tx: Int, ty: Int): Bool {
        var map2: LevelMap = this.parent._level.map;
        var parentCx: Int = this.parent.cx;
        var parentCy: Int = this.parent.cy;
        if (map2.hasColl(parentCx, parentCy)) {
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
            var var20: tool.CPoint = path3.data[(path3.offset : Int) % (path3.data.length : Int)];
            var20.cx = tx;
            var20.cy = ty;
        }
        var path4: tool.Path = this.path;
        var var75: tool.CPoint;
        if (path4.length > 0) {
            var75 = path4.data[((path4.length - 1 + path4.offset) : Int) % (path4.data.length : Int)];
        } else {
            return false;
        }
        return var75.cx == tx && var75.cy == ty;
    }

    public override function canGoto(tx: Int, ty: Int): Bool {
        var map2: LevelMap = this.parent._level.map;
        var parentCx: Int = this.parent.cx;
        var parentCy: Int = this.parent.cy;
        if (map2.hasColl(parentCx, parentCy)) {
            return false;
        }
        if (!this.canFall) {
            return this.basicCanGoto(tx, ty);
        }
        if (this.curJump != null) {
            return false;
        }
        var mvWalkTmpPath: tool.Path = tool.mv.MvWalk.tmpPath;
        var var20: tool.CPoint;
        if (mvWalkTmpPath.length > 0) {
            var20 = mvWalkTmpPath.data[((mvWalkTmpPath.length - 1 + mvWalkTmpPath.offset) : Int) % (mvWalkTmpPath.data.length : Int)];
        } else {
            return false;
        }
        return var20.cx == tx && var20.cy == ty;
    }

    public override function stop(): Void {
        var pathLength: Int = this.path.length;
        if (pathLength > 0) {
            var path2: tool.Path = this.path;
            path2.length = path2.offset = 0;
        }
    }

    public function cancelJump(): Void {
        this.curJump = null;
        this.onEndJump();
        this.onEndJump = __anon_36117;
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
        var parent2: Entity = this.parent;
        var var20: Bool;
        if (parent2._level != null) {
            var var4: LevelMap = (parent2._level == null ? null : parent2._level.map);
            if (var4 != null) {
                var var33: LevelMap = (parent2._level == null ? null : parent2._level.map);
                var cx2: Int;
                cx2 = parent2.cx;
                var var35: Int;
                var35 = parent2.cy + 1;
                var var58: LevelMap;
                var var60: Int;
                var var61: Int;
                if ((cx2 >= 0 && cx2 < var33.wid && var35 >= 0 && var35 < var33.hei ? var33.collisions[cx2 + var35 * var33.wid] & 1 != 0 : true) && parent2.yr >= (parent2._level == null ? null : parent2._level.map).getGroundYr(parent2.cx, parent2.cy, parent2.xr, parent2.yr) && parent2.dy == 0.0) {
                    var20 = true;
                } else {
                    if (!parent2.ignoreSlopes && Math.abs(parent2.dy) < 0.1) {
                        if (parent2._level == null) {
                            var58 = null;
                        } else {
                            var58 = parent2._level.map;
                        }
                        var60 = parent2.cx;
                        var61 = parent2.cy;
                        var20 = var60 >= 0 && var60 < var58.wid && var61 >= 0 && var61 < var58.hei && var58.collisions[var60 + var61 * var58.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        var var26: tool.CPoint;
        if (var20) {
            var path2: tool.Path = this.path;
            var26 = path2.data[(path2.offset : Int) % (path2.data.length : Int)];
        } else {
            return false;
        }
        var var83: Float = var26.cy - this.parent.cy;
        return (var83 < 0.0 ? -var83 : var83) <= 1.0;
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
                var var51: Float = this.curJump.ratio * 2.0 - 1.0;
                var var57: Float = this.curJump.ratio * 2.0 - 1.0;
                var var62: Float = this.curJump.ratio * 2.0 - 1.0;
                var ty: Float = this.curJump.y - this.curJump.hei * (1.0 - (var51 < 0.0 ? -var51 : var51) * ((var57 < 0.0 ? -var57 : var57) * (var62 < 0.0 ? -var62 : var62)));
                var parent2: Entity = this.parent;
                this.parent.dx = (tx - (parent2.cx + parent2.xr) * 24.0) / 24.0;
                var parent3: Entity = this.parent;
                this.parent.dy = (ty - (parent3.cy + parent3.yr) * 24.0) / 24.0;
            }
        }
        var i: Int = 0;
        while (i < this.path.length) {
            var path3: tool.Path = this.path;
            var var25: tool.CPoint = path3.data[(i + path3.offset) % path3.data.length];
            if (var25.cx == this.parent.cx && var25.cy == this.parent.cy) {
                var j: Int = 0;
                var var102: Int = i + 1;
                while (j < var102) {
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
        if (!this.parent.cd.fastCheck.exists(1686110208) && !this.parent.cd.fastCheck.exists(-1537212416)) {
            var parentCd: tool.Cooldown = this.parent.cd;
            parentCd._setF(-1537212416, (15 + Std.random(3)), false);
            this.onStep();
        }
        if (this.parent.cd.fastCheck.exists(-1537212416) && (this.parent.cx < this.t.cx || this.t.cx < this.parent.cx)) {
            var parent2: Entity = this.parent;
            var dx2: Float = parent2.dx;
            var parentDir: Int = this.parent.dir;
            var walkSpeed: Float = this.getWalkSpeed();
            parent2.dx = dx2 + parentDir * walkSpeed;
        }
    }

    public static function __anon_36117(): Void {
    }
}
