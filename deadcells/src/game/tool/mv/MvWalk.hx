// This file has been completely decompiled.
package tool.mv;

import level.LevelMap;
import level.Platform;
class MvWalk extends tool.AutoMove {
    public static var tmpPath: tool.Path;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mv.MvWalk);

    public var path: tool.Path;
    public var pathFinderWeights: haxe.ds.EnumValueMap<Dynamic,Float>;
    public var canFall: Bool;
    public var curJump: { var fx: Float; var hei: Float; var ratio: Float; var spd: Float; var tx: Float; var y: Float; };

    public dynamic function onEndJump(): Void {
    }
    public var t: tool.CPoint;
    public var next: tool.CPoint;

    public function new(entity: Entity) {
        super(entity);
        this.pathFinderWeights = new haxe.ds.EnumValueMap<Dynamic,Float>();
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
        var var25: Int;
        var var43: Int;
        if (this.path == null || this.path.length == 0) {
            return null;
        }
        var path2: tool.Path = this.path;
        var pt: tool.CPoint = path2.data[(path2.offset : Int) % (path2.data.length : Int)];
        if (pt.cy == this.parent.cy) {
            if (pt.cx == this.parent.cx) {
                var25 = this.parent.cx;
            } else {
                if (this.parent.cx < pt.cx) {
                    var25 = this.parent.cx + 1;
                } else {
                    var25 = this.parent.cx - 1;
                }
            }
            return new tool.CPoint(var25, this.parent.cy);
        }
        var parentCx: Int = this.parent.cx;
        if (pt.cy == this.parent.cy) {
            var43 = this.parent.cy;
        } else {
            if (this.parent.cy < pt.cy) {
                var43 = this.parent.cy + 1;
            } else {
                var43 = this.parent.cy - 1;
            }
        }
        return new tool.CPoint(parentCx, var43);
    }

    public function basicCanGoto(cx: Int, cy: Int): Bool {
        var pf: Platform;
        var var10: Bool;
        if (this.parent.get_pf() != null) {
            var var7: Float = this.parent.get_pf().walkY - cy;
            if (!(2.0 < (var7 < 0.0 ? -var7 : var7)) && cx >= this.parent.get_pf().left) {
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
        var var10: LevelMap;
        var var37: LevelMap;
        var cx2: Int;
        var var39: Int;
        var yr2: Float;
        var var16: LevelMap;
        var groundYr: Float;
        var var26: Bool;
        var var62: LevelMap;
        var var64: Int;
        var var65: Int;
        var var80: Bool;
        var var89: Float;
        var pf: Platform;
        var var97: Bool;
        var pf2: Platform;
        if (this.parent.get_pf() != null) {
            var parent3: Entity = this.parent;
            if (parent3._level != null) {
                if (parent3._level == null) {
                    var10 = null;
                } else {
                    var10 = parent3._level.map;
                }
                if (var10 != null) {
                    if (parent3._level == null) {
                        var37 = null;
                    } else {
                        var37 = parent3._level.map;
                    }
                    cx2 = parent3.cx;
                    var39 = parent3.cy + 1;
                    if (cx2 < 0 || cx2 >= var37.wid || var39 < 0 || var39 >= var37.hei || var37.collisions[cx2 + var39 * var37.wid] & 1 != 0) {
                        yr2 = parent3.yr;
                        if (parent3._level == null) {
                            var16 = null;
                        } else {
                            var16 = parent3._level.map;
                        }
                        groundYr = var16.getGroundYr(parent3.cx, parent3.cy, parent3.xr, parent3.yr);
                        if (yr2 >= groundYr && parent3.dy == 0.0) {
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
            if (dcx > 0.0) {
                var89 = this.parent.cx + dcx;
                pf = this.parent.get_pf();
                var97 = var89 > pf.left + pf.wid - 1;
            } else {
                var97 = false;
            }
            if (var97) {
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
        var var31: { var fx: Float; var hei: Float; var ratio: Float; var spd: Float; var tx: Float; var y: Float; } = cast {};
        var31.fx = (parent4.cx + parent4.xr) * 24.0;
        var31.tx = (this.parent.cx + 0.5 + dcx) * 24.0;
        var31.y = (parent2.cy + parent2.yr) * 24.0;
        var31.ratio = cast 0;
        var31.spd = spd * 0.3 / (dcx < 0.0 ? -dcx : dcx);
        var31.hei = cHei * 24.0;
        this.curJump = var31;
        return true;
    }

    public function hJumpWithoutChecks(dcx: Int, cHei: Float, spd: Float): Bool {
        var var9: LevelMap;
        var var36: LevelMap;
        var cx2: Int;
        var var38: Int;
        var yr2: Float;
        var var15: LevelMap;
        var groundYr: Float;
        var var25: Bool;
        var var61: LevelMap;
        var var63: Int;
        var var64: Int;
        var var79: Bool;
        var var118: Float;
        if (this.parent.get_pf() != null) {
            var parent3: Entity = this.parent;
            if (parent3._level != null) {
                if (parent3._level == null) {
                    var9 = null;
                } else {
                    var9 = parent3._level.map;
                }
                if (var9 != null) {
                    if (parent3._level == null) {
                        var36 = null;
                    } else {
                        var36 = parent3._level.map;
                    }
                    cx2 = parent3.cx;
                    var38 = parent3.cy + 1;
                    if (cx2 < 0 || cx2 >= var36.wid || var38 < 0 || var38 >= var36.hei || var36.collisions[cx2 + var38 * var36.wid] & 1 != 0) {
                        yr2 = parent3.yr;
                        if (parent3._level == null) {
                            var15 = null;
                        } else {
                            var15 = parent3._level.map;
                        }
                        groundYr = var15.getGroundYr(parent3.cx, parent3.cy, parent3.xr, parent3.yr);
                        if (yr2 >= groundYr && parent3.dy == 0.0) {
                            var25 = true;
                        } else {
                            if (!parent3.ignoreSlopes && Math.abs(parent3.dy) < 0.1) {
                                if (parent3._level == null) {
                                    var61 = null;
                                } else {
                                    var61 = parent3._level.map;
                                }
                                var63 = parent3.cx;
                                var64 = parent3.cy;
                                var25 = var63 >= 0 && var63 < var61.wid && var64 >= 0 && var64 < var61.hei && var61.collisions[var63 + var64 * var61.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        if (!parent3.ignoreSlopes && Math.abs(parent3.dy) < 0.1) {
                            if (parent3._level == null) {
                                var61 = null;
                            } else {
                                var61 = parent3._level.map;
                            }
                            var63 = parent3.cx;
                            var64 = parent3.cy;
                            var25 = var63 >= 0 && var63 < var61.wid && var64 >= 0 && var64 < var61.hei && var61.collisions[var63 + var64 * var61.wid] & 512 != 0;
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
        parent4.dir = var88;
        var parent5: Entity = this.parent;
        var parent2: Entity = this.parent;
        var var30: { var fx: Float; var hei: Float; var ratio: Float; var spd: Float; var tx: Float; var y: Float; } = cast {};
        var30.fx = (parent5.cx + parent5.xr) * 24.0;
        var30.tx = (this.parent.cx + 0.5 + dcx) * 24.0;
        var30.y = (parent2.cy + parent2.yr) * 24.0;
        var30.ratio = cast 0;
        if (dcx < 0) {
            var118 = -dcx;
        } else {
            var118 = dcx;
        }
        var30.spd = spd * 0.3 / var118;
        var30.hei = cHei * 24.0;
        this.curJump = var30;
        return true;
    }

    public function hJumpTo(targetX: Float, cHei: Float, spd: Float): Bool {
        var var9: LevelMap;
        var var39: LevelMap;
        var cx2: Int;
        var var41: Int;
        var yr2: Float;
        var var15: LevelMap;
        var groundYr: Float;
        var var25: Bool;
        var var64: LevelMap;
        var var66: Int;
        var var67: Int;
        var var82: Bool;
        if (this.parent.get_pf() != null) {
            var parent4: Entity = this.parent;
            if (parent4._level != null) {
                if (parent4._level == null) {
                    var9 = null;
                } else {
                    var9 = parent4._level.map;
                }
                if (var9 != null) {
                    if (parent4._level == null) {
                        var39 = null;
                    } else {
                        var39 = parent4._level.map;
                    }
                    cx2 = parent4.cx;
                    var41 = parent4.cy + 1;
                    if (cx2 < 0 || cx2 >= var39.wid || var41 < 0 || var41 >= var39.hei || var39.collisions[cx2 + var41 * var39.wid] & 1 != 0) {
                        yr2 = parent4.yr;
                        if (parent4._level == null) {
                            var15 = null;
                        } else {
                            var15 = parent4._level.map;
                        }
                        groundYr = var15.getGroundYr(parent4.cx, parent4.cy, parent4.xr, parent4.yr);
                        if (yr2 >= groundYr && parent4.dy == 0.0) {
                            var25 = true;
                        } else {
                            if (!parent4.ignoreSlopes && Math.abs(parent4.dy) < 0.1) {
                                if (parent4._level == null) {
                                    var64 = null;
                                } else {
                                    var64 = parent4._level.map;
                                }
                                var66 = parent4.cx;
                                var67 = parent4.cy;
                                var25 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        if (!parent4.ignoreSlopes && Math.abs(parent4.dy) < 0.1) {
                            if (parent4._level == null) {
                                var64 = null;
                            } else {
                                var64 = parent4._level.map;
                            }
                            var66 = parent4.cx;
                            var67 = parent4.cy;
                            var25 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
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
        if (targetX == (this.parent.cx + this.parent.xr) * 24.0) {
            return false;
        }
        var parent2: Entity = this.parent;
        var var100: Float = ((parent2.cx + parent2.xr) * 24.0 - targetX) * 0.041666666666666664;
        var dist: Float = (var100 < 0.0 ? -var100 : var100);
        var parent3: Entity = this.parent;
        var var109: Int = (((this.parent.cx + this.parent.xr) * 24.0 < targetX ? 1 : -1) >= 0 ? 1 : -1);
        if (parent3.onDirChange != null && parent3.dir != var109) {
            parent3.onDirChange(var109);
        }
        parent3.dir = var109;
        var parent5: Entity = this.parent;
        var parent6: Entity = this.parent;
        this.curJump = { fx: (parent5.cx + parent5.xr) * 24.0, tx: targetX, y: (parent6.cy + parent6.yr) * 24.0, ratio: cast 0, spd: spd * 0.3 / dist, hei: cHei * 24.0 };
        return true;
    }

    public function getGapJumpDist(maxDistCase: Float): Int {
        var var21: Bool;
        var var24: Bool;
        var map6: LevelMap;
        var var122: Int;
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
            if (!(x < 0 || x >= map2.wid || parentCy < 0 || parentCy >= map2.hei || map2.collisions[x + parentCy * map2.wid] & 1 != 0)) {
                var map3: LevelMap = this.parent._level.map;
                var var51: Int = this.parent.cy - 1;
                var21 = x < 0 || x >= map3.wid || var51 < 0 || var51 >= map3.hei || map3.collisions[x + var51 * map3.wid] & 1 != 0;
            } else {
                var21 = true;
            }
            if (var21) {
                return best;
            }
            var map5: LevelMap = this.parent._level.map;
            var var73: Int = this.parent.cy + 1;
            if (!(x < 0 || x >= map5.wid || var73 < 0 || var73 >= map5.hei || map5.collisions[x + var73 * map5.wid] & 1 != 0)) {
                gapFound = true;
            }
            if (gapFound) {
                var map4: LevelMap = this.parent._level.map;
                var var97: Int = this.parent.cy + 1;
                var24 = x < 0 || x >= map4.wid || var97 < 0 || var97 >= map4.hei || map4.collisions[x + var97 * map4.wid] & 1 != 0;
            } else {
                var24 = false;
            }
            if (var24) {
                return x - this.parent.cx;
            }
            map6 = this.parent._level.map;
            var122 = this.parent.cy + 1;
            if (x < 0 || x >= map6.wid || var122 < 0 || var122 >= map6.hei || map6.collisions[x + var122 * map6.wid] & 1 != 0) {
                best = x - this.parent.cx;
            }
            x += dir;
        }
        return best;
    }

    public override function goto(tx: Int, ty: Int): Bool {
        var var75: tool.CPoint;
        var map2: LevelMap = this.parent._level.map;
        var parentCx: Int = this.parent.cx;
        var parentCy: Int = this.parent.cy;
        if (parentCx < 0 || parentCx >= map2.wid || parentCy < 0 || parentCy >= map2.hei || map2.collisions[parentCx + parentCy * map2.wid] & 1 != 0) {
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
        if (path4.length > 0) {
            var75 = path4.data[((path4.length - 1 + path4.offset) : Int) % (path4.data.length : Int)];
        } else {
            return false;
        }
        return var75.cx == tx && var75.cy == ty;
    }

    public override function canGoto(tx: Int, ty: Int): Bool {
        var var20: tool.CPoint;
        var map2: LevelMap = this.parent._level.map;
        var parentCx: Int = this.parent.cx;
        var parentCy: Int = this.parent.cy;
        if (parentCx < 0 || parentCx >= map2.wid || parentCy < 0 || parentCy >= map2.hei || map2.collisions[parentCx + parentCy * map2.wid] & 1 != 0) {
            return false;
        }
        if (!this.canFall) {
            return this.basicCanGoto(tx, ty);
        }
        if (this.curJump != null) {
            return false;
        }
        var mvWalkTmpPath: tool.Path = tool.mv.MvWalk.tmpPath;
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
        var var4: LevelMap;
        var var33: LevelMap;
        var cx2: Int;
        var var35: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var58: LevelMap;
        var var60: Int;
        var var61: Int;
        var var26: tool.CPoint;
        var parent2: Entity = this.parent;
        if (parent2._level != null) {
            if (parent2._level == null) {
                var4 = null;
            } else {
                var4 = parent2._level.map;
            }
            if (var4 != null) {
                if (parent2._level == null) {
                    var33 = null;
                } else {
                    var33 = parent2._level.map;
                }
                cx2 = parent2.cx;
                var35 = parent2.cy + 1;
                if (cx2 < 0 || cx2 >= var33.wid || var35 < 0 || var35 >= var33.hei || var33.collisions[cx2 + var35 * var33.wid] & 1 != 0) {
                    yr2 = parent2.yr;
                    if (parent2._level == null) {
                        var10 = null;
                    } else {
                        var10 = parent2._level.map;
                    }
                    groundYr = var10.getGroundYr(parent2.cx, parent2.cy, parent2.xr, parent2.yr);
                    if (yr2 >= groundYr && parent2.dy == 0.0) {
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
        var tx: Float;
        var var51: Float;
        var var57: Float;
        var var62: Float;
        var ty: Float;
        var parent2: Entity;
        var parent3: Entity;
        var var25: tool.CPoint;
        var path2: tool.Path;
        var data3: Array<tool.CPoint>;
        var data4: Array<tool.CPoint>;
        var var105: Int;
        var offset3: Int;
        var var112: Int;
        var data5: Array<tool.CPoint>;
        if (this.curJump != null && this.parent.isUnconscious()) {
            this.cancelJump();
        }
        if (this.curJump != null) {
            var curJump2: { var fx: Float; var hei: Float; var ratio: Float; var spd: Float; var tx: Float; var y: Float; } = this.curJump;
            curJump2.ratio += this.getJumpSpeed();
            if (this.curJump.ratio > 1.0) {
                this.cancelJump();
            } else {
                tx = this.curJump.fx + this.curJump.ratio * (this.curJump.tx - this.curJump.fx);
                var51 = this.curJump.ratio * 2.0 - 1.0;
                var57 = this.curJump.ratio * 2.0 - 1.0;
                var62 = this.curJump.ratio * 2.0 - 1.0;
                ty = this.curJump.y - this.curJump.hei * (1.0 - (var51 < 0.0 ? -var51 : var51) * ((var57 < 0.0 ? -var57 : var57) * (var62 < 0.0 ? -var62 : var62)));
                parent2 = this.parent;
                this.parent.dx = (tx - (parent2.cx + parent2.xr) * 24.0) / 24.0;
                parent3 = this.parent;
                this.parent.dy = (ty - (parent3.cy + parent3.yr) * 24.0) / 24.0;
            }
        }
        var i: Int = 0;
        while (i < this.path.length) {
            var path3: tool.Path = this.path;
            var offset2: Int = path3.offset;
            var var19: Int = i + path3.offset;
            var data2: Array<tool.CPoint> = cast path3.data;
            var25 = path3.data[var19 % (path3.data.length : Int)];
            if (var25.cx == this.parent.cx && var25.cy == this.parent.cy) {
                var j: Int = 0;
                var var102: Int = i + 1;
                while (j < var102) {
                    j++;
                    path2 = this.path;
                    data3 = cast path2.data;
                    data4 = cast path2.data;
                    var105 = (path2.offset : Int) % (path2.data.length : Int);
                    if (!((var105 : UInt) >= (data3.length : UInt))) {
                        data3[var105];
                    }
                    offset3 = path2.offset;
                    var112 = path2.offset + 1;
                    data5 = cast path2.data;
                    path2.offset = var112 % (path2.data.length : Int);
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
        this.t = path4.data[(path4.offset : Int) % (path4.data.length : Int)];
        var path5: tool.Path = this.path;
        this.next = path5.data[((1 + path5.offset) : Int) % (path5.data.length : Int)];
        if (this.canWalk()) {
            this.updateWalk();
        }
    }

    public function updateWalk(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.parent.cd.fastCheck.exists(1686110208) && !this.parent.cd.fastCheck.exists(-1537212416)) {
            var parentCd: tool.Cooldown = this.parent.cd;
            var var29: Float = Math.ffloor((15 + Std.random(3)) * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = parentCd.fastCheck.get(-1537212416);
            if (get2 == null || !(var29 < get2.frames) || !false) {
                if (var29 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        parentCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        parentCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1537212416, var29);
                        parentCd.fastCheck.set(-1537212416, cdInst);
                        parentCd.cdList.push(cdInst);
                    }
                }
            }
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

    public override function getCLID(): Int {
        return tool.mv.MvWalk.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var get2: Float;
        var out6: haxe.io.BytesBuffer;
        var pos5: Int;
        var pos6: Int;
        var bytesAlignBuffer: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos10: Int;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos11: Int;
        var out11: haxe.io.BytesBuffer;
        var bytesAlignBuffer2: hl.Bytes;
        var bytesAlignBuffer3: hl.Bytes;
        var bytesAlignBuffer4: hl.Bytes;
        var bytesAlignBuffer5: hl.Bytes;
        var bytesAlignBuffer6: hl.Bytes;
        var bytesAlignBuffer7: hl.Bytes;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.path);
        var pathFinderWeights2: haxe.ds.EnumValueMap<Dynamic,Float> = this.pathFinderWeights;
        if (pathFinderWeights2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var12: Array<LinkType> = ([] : Array<LinkType>);
            var keys2: { function hasNext(): Bool; function next(): LinkType; } = pathFinderWeights2.keys();
            while (keys2.hasNext()) {
                var12.push(keys2.next());
            }
            var var36: Int = var12.length + 1;
            if (var36 >= 0 && var36 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var36;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var36);
                @:privateAccess out5.pos += 4;
            }
            for (var69 in var12) {
                hxbit.enumSer.Macros.LinkType.doSerialize(__ctx, var69);
                get2 = cast(pathFinderWeights2.get(var69), Float);
                out6 = __ctx.out;
                pos5 = (@:privateAccess out6.pos);
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                pos6 = (@:privateAccess out6.pos);
                if ((@:privateAccess out6.pos) & 3 == 0) {
                    (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), get2);
                } else {
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    bytesAlignBuffer.setF32(0, get2);
                    ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                pos7 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos += 4;
            }
        }
        var var96: Int = (this.canFall ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out7.b);
        var pos8: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos8 + 1;
        b5[pos8] = var96;
        var v: { var fx: Float; var hei: Float; var ratio: Float; var spd: Float; var tx: Float; var y: Float; } = this.curJump;
        if (v == null) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos9: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos9 + 1;
            b6[pos9] = 0;
        } else {
            var fbits: Int = 0;
            var var115: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b7 = (@:privateAccess out9.b);
                pos10 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos10 + 1;
                b7[pos10] = var115;
            } else {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b8 = (@:privateAccess out10.b);
                pos11 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos11 + 1;
                b8[pos11] = 128;
                out11 = __ctx.out;
                if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                    (@:privateAccess out11.__expand(0));
                }
                (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), var115);
                @:privateAccess out11.pos += 4;
            }
            var vFx: Float = v.fx;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            if ((@:privateAccess out12.pos) & 3 == 0) {
                (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), vFx);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vFx);
                ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out12.pos += 4;
            var vHei: Float = v.hei;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            if ((@:privateAccess out13.pos) & 3 == 0) {
                (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), vHei);
            } else {
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, vHei);
                ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out13.pos += 4;
            var vRatio: Float = v.ratio;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            if ((@:privateAccess out14.pos) & 3 == 0) {
                (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), vRatio);
            } else {
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vRatio);
                ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out14.pos += 4;
            var vSpd: Float = v.spd;
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                (@:privateAccess out15.__expand(0));
            }
            if ((@:privateAccess out15.pos) & 3 == 0) {
                (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), vSpd);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, vSpd);
                ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out15.pos += 4;
            var vTx: Float = v.tx;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            if ((@:privateAccess out16.pos) & 3 == 0) {
                (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), vTx);
            } else {
                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer6.setF32(0, vTx);
                ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out16.pos += 4;
            var vY: Float = v.y;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            if ((@:privateAccess out17.pos) & 3 == 0) {
                (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), vY);
            } else {
                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer7.setF32(0, vY);
                ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out17.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("path");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Path"));
        schema.fieldsNames.push("pathFinderWeights");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PEnum("LinkType") : Dynamic), (hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("canFall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("curJump");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(6);
        var8[0] = cast { name: "fx", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[1] = cast { name: "hei", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[2] = cast { name: "ratio", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[3] = cast { name: "spd", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[4] = cast { name: "tx", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[5] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mv.MvWalk.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var12: haxe.ds.EnumValueMap<Dynamic,Float>;
        var k0: LinkType;
        var v0: Float;
        super.unserialize(__ctx);
        this.path = (cast __ctx.getRef(tool.Path, tool.Path.__clid) : tool.Path);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var25: Int = input2.get(inPos2);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var32: Int = var25;
        if (var25 == 0) {
            var12 = null;
        } else {
            var12 = new haxe.ds.EnumValueMap<Dynamic,Float>();
            while (true) {
                var32--;
                if (var32 <= 0) {
                    break;
                }
                k0 = hxbit.enumSer.Macros.LinkType.doUnserialize(__ctx);
                v0 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var12.set(k0, v0);
            }
        }
        this.pathFinderWeights = var12;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var41: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        this.set_canFall(input3.get(inPos3) != 0);
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var48: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var50: Int = input4.get(inPos4);
        if (var50 == 128) {
            var50 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var50;
        if (var50 == 0) {
            this.curJump = null;
        } else {
            fbits--;
            var fx: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var hei: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var ratio: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var spd: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var tx: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var y: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.curJump = { fx: fx, hei: hei, ratio: ratio, spd: spd, tx: tx, y: y };
        }
    }

    public static function __anon_36117(): Void {
    }
}
