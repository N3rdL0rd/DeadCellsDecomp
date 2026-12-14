// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.Process;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_7693;
class Grenade extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Grenade);
    public static var __eclids: Array<Int> = [27931, 38538];

    public var triggerOnGround: Bool;
    public var triggerOnWall: Bool;
    public var triggerOnTouchOpponent: Bool;
    public var color: Null<Int>;
    public var bounceX: Float;
    public var bounceY: Float;
    public var throwOnCreate: Bool;
    public var origin: tool.FPoint;
    public var dmgMul: Float;
    public var useFakePhysics: Bool;
    public var baseSpd: Float;
    public var target: tool.FPoint;
    public var curvePow: Float;
    public var offTailX: Int;
    public var offTailY: Int;
    public var isMinorGrenade: Bool;
    public var explodeSound: hxd.res.Sound;

    public function new(from: Entity, timerS: Null<Float> = 3.0) {
        var var15: LevelMap;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        this.isMinorGrenade = false;
        this.offTailY = 0;
        this.offTailX = 0;
        this.curvePow = 1.0;
        this.dmgMul = 1.0;
        this.throwOnCreate = true;
        this.bounceY = 0.35;
        this.bounceX = 0.65;
        this.color = 16711680;
        this.triggerOnTouchOpponent = false;
        this.triggerOnWall = false;
        this.triggerOnGround = false;
        super(from._level, 0, 0);
        this.setPosPixel(from.get_shootX(), from.get_shootY());
        if (this._level == null) {
            var15 = null;
        } else {
            var15 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 < 0 || cx2 >= var15.wid || cy2 < 0 || cy2 >= var15.hei || var15.collisions[cx2 + cy2 * var15.wid] & 1 != 0) {
            this.setPosPixel((from.cx + from.xr) * 24.0, (from.cy + from.yr) * 24.0 - from.hei * 0.5);
        }
        var var100: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
        super.setBrutalityTier(var100);
        super.setSurvivalTier(var100);
        super.setTacticTier(var100);
        this.parent = from;
        this.baseSpd = 0.0;
        this.baseWeight = 0.0;
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        this.origin = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.useFakePhysics = false;
        this.isAlwaysUpdated = true;
        super.set_targetable(false);
        super.set_team(this.parent._team);
        var cd2: tool.Cooldown = this.cd;
        var var131: Float = Math.ffloor(0.06 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(364904448);
        if (get2 == null || var131 >= get2.frames || !false) {
            if (var131 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var131;
                } else {
                    cdInst = new tool.Cooldown.CdInst(364904448, var131);
                    cd2.fastCheck.set(364904448, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var155: Float = Math.ffloor(1.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(367001600);
        if (get3 == null || var155 >= get3.frames || !false) {
            if (var155 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var155;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(367001600, var155);
                    cd3.fastCheck.set(367001600, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        if (this.parent.affects[24].length > 0) {
            super.setAffectS(24, this.parent.getHighestAffectDurationS(24), 0.0, null);
        }
        var cd4: tool.Cooldown = this.cd;
        var var196: Float = Math.ffloor(cast(timerS, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(369098752);
        if (get4 == null || var196 >= get4.frames || !false) {
            if (var196 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var196;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(369098752, var196);
                    cd4.fastCheck.set(369098752, cdInst3);
                    cd4.cdList.push(cdInst3);
                }
            }
        }
        this.ignoreSlopes = true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public function getIntensityFromDist(target: Entity, maxRangeCase: Float): Float {
        var var4: Float;
        var var13: Float;
        var var19: Float;
        var var32: Float;
        var intensity: Float;
        var fullDist: Int = 3;
        if (target == null) {
            var4 = 99999.0;
        } else {
            if (target == null) {
                var13 = 99999.0;
            } else {
                var19 = this.cx + this.xr - (target.cx + target.xr);
                var32 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                var13 = var19 * var19 + var32 * var32;
            }
            var4 = Math.sqrt(var13);
        }
        var dc: Float = var4 - target.radius / 24.0;
        if (fullDist >= dc) {
            intensity = 1.0;
        } else {
            intensity = 0.6 + 0.4 * (1.0 - (dc - fullDist) / (maxRangeCase - fullDist));
        }
        if (intensity < 0.0) {
            return 0.0;
        }
        return (intensity > 99999.0 ? 99999.0 : intensity);
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/env/explode.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "mine", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        if (this.color != null) {
            super.createLight(cast(this.color, Int), 0.7, 1.5 + Math.random() * 0.30000000000000004, null);
        }
        super.set_easeSpritePos(true);
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.origin = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
        this.origin = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
    }

    public function throwFree(dx: Float, dy: Float): Void {
        this.useFakePhysics = false;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.96;
        this.dx = dx;
        this.dy = dy;
    }

    public function throwClassic(far: Bool): Void {
        var var9: LevelMap;
        var var36: LevelMap;
        var cx2: Int;
        var var39: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var63: LevelMap;
        var var65: Int;
        var var66: Int;
        this.throwFree(0.0, 0.0);
        if (!far) {
            this.dx = this.parent.dir * 0.3;
            this.dy = -0.35;
        } else {
            this.dx = this.parent.dir * 0.6;
            this.dy = -0.2;
        }
        var parent2: Entity = this.parent;
        if (parent2._level != null) {
            if (parent2._level == null) {
                var9 = null;
            } else {
                var9 = parent2._level.map;
            }
            if (var9 != null) {
                if (parent2._level == null) {
                    var36 = null;
                } else {
                    var36 = parent2._level.map;
                }
                cx2 = parent2.cx;
                var39 = parent2.cy + 1;
                if (cx2 < 0 || cx2 >= var36.wid || var39 < 0 || var39 >= var36.hei || var36.collisions[cx2 + var39 * var36.wid] & 1 != 0) {
                    yr2 = parent2.yr;
                    if (parent2._level == null) {
                        var13 = null;
                    } else {
                        var13 = parent2._level.map;
                    }
                    groundYr = var13.getGroundYr(parent2.cx, parent2.cy, parent2.xr, parent2.yr);
                    if (yr2 >= groundYr && parent2.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!parent2.ignoreSlopes && Math.abs(parent2.dy) < 0.1) {
                            if (parent2._level == null) {
                                var63 = null;
                            } else {
                                var63 = parent2._level.map;
                            }
                            var65 = parent2.cx;
                            var66 = parent2.cy;
                            var21 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    if (!parent2.ignoreSlopes && Math.abs(parent2.dy) < 0.1) {
                        if (parent2._level == null) {
                            var63 = null;
                        } else {
                            var63 = parent2._level.map;
                        }
                        var65 = parent2.cx;
                        var66 = parent2.cy;
                        var21 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (!var21) {
            this.dy -= 0.2;
        }
    }

    public function throwUsingFakePhysics(cx: Float, cy: Float): Void {
        this.frict = 1.0;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.useFakePhysics = true;
        this.target = new tool.FPoint((cx + 0.5) * 24.0, (cy + 0.5) * 24.0);
        var origin2: tool.FPoint = this.origin;
        var target2: tool.FPoint = this.target;
        var x2: Float = origin2.x;
        var y3: Float = origin2.y;
        var x3: Float = target2.x;
        var y2: Float = target2.y;
        var d: Float = Math.sqrt((x2 - x3) * (x2 - x3) + (y3 - y2) * (y3 - y2));
        var var33: Float = d / 240.0;
        this.baseSpd = 0.55 * (var33 < 0.8 ? 0.8 : (var33 > 1.0 ? 1.0 : var33));
        this.curvePow = (d >= 96.0 ? 1.0 : (d >= 48.0 ? 0.4 : 0.1));
    }

    public function traceFakePhysicsTrajectory(c: Int): Void {
        var var4: hl.Bytes = new hl.Bytes(8);
        var4.setF64(0 << 3, (this.cx + this.xr) * 24.0);
        var simX: Array<Float> = cast hl.types.ArrayBase.allocF64(var4, 1);
        var var37: hl.Bytes = new hl.Bytes(8);
        var37.setF64(0 << 3, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var simY: Array<Float> = cast hl.types.ArrayBase.allocF64(var37, 1);
        var simCurvePow: Float = this.curvePow;
        var getSimProgress: (Void -> Float) = () -> {
        var var96: Float;
        var var150: Float;
        var oa: Float = Math.atan2(simY[0] - this.origin.y, simX[0] - this.origin.x);
        var ta: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
        var var11: Float = oa;
        while (var11 < -3.141592653589793) {
            var11 += 6.283185307179586;
        }
        while (var11 > 3.141592653589793) {
            var11 -= 6.283185307179586;
        }
        var var64: Float = ta;
        while (var64 < -3.141592653589793) {
            var64 += 6.283185307179586;
        }
        while (var64 > 3.141592653589793) {
            var64 -= 6.283185307179586;
        }
        var var70: Float = var11 - var64;
        while (var70 < -3.141592653589793) {
            var70 += 6.283185307179586;
        }
        while (var70 > 3.141592653589793) {
            var70 -= 6.283185307179586;
        }
        var a: Float = (var70 < 0.0 ? -var70 : var70);
        var origin3: tool.FPoint = this.origin;
        if (null != null) {
            var x2: Float = origin3.x;
            var y2: Float = origin3.y;
            var var82: Float = (null.cx + null.xr) * 24.0;
            var var90: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            var96 = Math.sqrt((var82 - x2) * (var82 - x2) + (var90 - y2) * (var90 - y2));
        } else {
            var x3: Float = origin3.x;
            var y3: Float = origin3.y;
            var var102: Float = simX[0];
            var var109: Float = simY[0];
            var96 = Math.sqrt((x3 - var102) * (x3 - var102) + (y3 - var109) * (y3 - var109));
        }
        var d: Float = var96 * Math.cos(a);
        var origin2: tool.FPoint = this.origin;
        var targetX: Null<Float> = this.target.x;
        var targetY: Null<Float> = this.target.y;
        if (null != null) {
            var x4: Float = origin2.x;
            var y4: Float = origin2.y;
            var var134: Float = (null.cx + null.xr) * 24.0;
            var var144: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            var150 = Math.sqrt((var134 - x4) * (var134 - x4) + (var144 - y4) * (var144 - y4));
        } else {
            var x5: Float = origin2.x;
            var y5: Float = origin2.y;
            var var153: Float = cast(targetX, Float);
            var var154: Float = cast(targetY, Float);
            var150 = Math.sqrt((x5 - var153) * (x5 - var153) + (y5 - var154) * (y5 - var154));
        }
        var var162: Float = d / var150;
        if (var162 < 0.0) {
            return 0.0;
        }
        return (var162 > 1.0 ? 1.0 : var162);
    };
        while (true) {
            var r: Float = getSimProgress();
            if (!(0.95 >= r)) {
                break;
            }
            var a: Float = Math.atan2(this.target.y - simY[0], this.target.x - simX[0]);
            var sf: Float = 1.0;
            if (this.target.y < this.origin.y - 48.0) {
                sf *= 0.55 + 0.45 * Math.sin(3.141592653589793 * (0.5 + 0.5 * r));
            }
            var tdt: Float = 30.0;
            var dx: Float = Math.cos(a) * this.baseSpd * sf * tdt;
            var dy: Float = (Math.sin(a) * this.baseSpd * sf - simCurvePow * 0.6) * tdt;
            simCurvePow *= Math.pow((r <= 0.7 ? 0.92 : 0.82), 1.0);
            this._level.fx.tailLineFree(simX[0], simY[0], simX[0] + dx, simY[0] + dy, c, 1.0, 1.0, null);
            simX[0] = simX[0] + dx;
            simY[0] = simY[0] + dy;
        }
    }

    public function disableFakePhysics(): Void {
        if (!this.useFakePhysics) {
            return;
        }
        this.useFakePhysics = false;
        this.frict = 0.85;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.gravity = 0.065 * 0.8;
    }

    public override function dispose(): Void {
        this.onDispose();
        super.dispose();
        this.target = null;
    }

    public function block(by: Entity): Void {
        var var31: Float;
        var var36: Float;
        var var42: Float;
        var var47: Float;
        var var138: Float;
        var var140: Float;
        var var150: Float;
        var var165: Float;
        if (this.destroyed) {
            return;
        }
        var var6: Null<Int> = this.spr.frame;
        var var8: Null<Float> = 0.5;
        var var9: Null<Float> = 0.5;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var6 == null) {
            var6 = 0;
        }
        var s: HSprite = new HSprite(this.spr.lib, this.spr.groupName, var6, null);
        if (null != null) {
            null.addChild(s);
        }
        var sPivot: SpritePivot = s.pivot;
        sPivot.centerFactorX = cast(var8, Float);
        sPivot.centerFactorY = cast(var9, Float);
        sPivot.usingFactor = true;
        sPivot.isUndefined = false;
        if (null != null) {
            s.smooth = null;
        }
        this._level.scroller.addChildAt(s, Const.DP_FOREGROUND);
        s.posChanged = true;
        s.x = this.spr.x;
        s.posChanged = true;
        s.y = this.spr.y;
        s.posChanged = true;
        s.scaleX = this.spr.scaleX;
        s.posChanged = true;
        s.scaleY = this.spr.scaleY;
        var sPivot2: SpritePivot = s.pivot;
        sPivot2.centerFactorX = 0.5;
        sPivot2.centerFactorY = 0.5;
        sPivot2.usingFactor = true;
        sPivot2.isUndefined = false;
        var sColor: h3d.Vector = s.color;
        var sprColor: h3d.Vector = this.spr.color;
        var w2: Float = sprColor.w;
        if (w2 < 0.0) {
            var31 = 0.0;
        } else {
            if (w2 > 1.0) {
                var31 = 1.0;
            } else {
                var31 = w2;
            }
        }
        var var91: Int = Std.int(var31 * 255.0 + 0.499) << 24;
        var x2: Float = sprColor.x;
        if (x2 < 0.0) {
            var36 = 0.0;
        } else {
            if (x2 > 1.0) {
                var36 = 1.0;
            } else {
                var36 = x2;
            }
        }
        var var97: Int = var91 | Std.int(var36 * 255.0 + 0.499) << 16;
        var y2: Float = sprColor.y;
        if (y2 < 0.0) {
            var42 = 0.0;
        } else {
            if (y2 > 1.0) {
                var42 = 1.0;
            } else {
                var42 = y2;
            }
        }
        var var104: Int = var97 | Std.int(var42 * 255.0 + 0.499) << 8;
        var z2: Float = sprColor.z;
        if (z2 < 0.0) {
            var47 = 0.0;
        } else {
            if (z2 > 1.0) {
                var47 = 1.0;
            } else {
                var47 = z2;
            }
        }
        var var110: Int = var104 | Std.int(var47 * 255.0 + 0.499);
        sColor.x = (var110 >> 16 & 255) / 255.0;
        sColor.y = (var110 >> 8 & 255) / 255.0;
        sColor.z = (var110 & 255) / 255.0;
        sColor.w = (var110 >>> 24) / 255.0;
        s.alpha = this.spr.alpha * 0.8;
        if (by == null) {
            var138 = 99999.0;
        } else {
            if (by == null) {
                var140 = 99999.0;
            } else {
                var150 = this.cx + this.xr - (by.cx + by.xr);
                var165 = this.cy + this.yr - 0.020833333333333332 * this.hei - (by.cy + by.yr - 0.020833333333333332 * by.hei);
                var140 = var150 * var150 + var165 * var165;
            }
            var138 = Math.sqrt(var140);
        }
        var var171: Float = var138 / 10.0;
        var distR: Float = (var171 < 0.0 ? 0.0 : (var171 > 1.0 ? 1.0 : var171));
        var var52: hl.Bytes = new hl.Bytes(8);
        var var188: Int = ((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1);
        var random2: Float = Math.random();
        var52.setF64(0 << 3, var188 * (4.0 + random2) * (1.0 - distR));
        var sdx: Array<Float> = cast hl.types.ArrayBase.allocF64(var52, 1);
        var var202: hl.Bytes = new hl.Bytes(8);
        var var206: Float = 2.0 + Math.random();
        var var210: Float = Math.random() * 4.0;
        var202.setF64(0 << 3, -var206 - var210 * (1.0 - distR));
        var sdy: Array<Float> = cast hl.types.ArrayBase.allocF64(var202, 1);
        var var220: hl.Bytes = new hl.Bytes(8);
        var var241: Float = (0.5 + Math.random() * 0.30000000000000004) * ((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1);
        var220.setF64(0 << 3, var241);
        var sdr: Array<Float> = cast hl.types.ArrayBase.allocF64(var220, 1);
        var ss: Float = 0.98 + Math.random() * 0.010000000000000009;
        var g: Float = 0.07 + Math.random() * 0.22999999999999998;
        var t: Array<Float> = [60.0 * (0.2 + Math.random() * 0.2)];
        this._level.game.createChildProcess((__anon_18630).bind(__ClosureCtx_7693.Ctx(s, sdx, sdy, sdr, ss, g, t, this), _), function(_arg: Process) {
        if (s != null && s.parent != null) {
            s.parent.removeChild(s);
        }
    }, null);
        super.destroy();
    }

    public override function onTouchCeil(): Void {
        super.onTouchCeil();
    }

    public override function onTouchGround(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var propsPower: Dynamic;
        var var154: Float;
        var typeof2: Type.ValueType;
        var var47: String;
        var var38: Array<Float>;
        var var170: Float;
        var var176: Float;
        var var181: Float;
        var var193: Float;
        var var206: Float;
        var var224: Float;
        var var240: Float;
        var var248: Float;
        var var279: Int;
        var hero2: en.Hero;
        var var280: Int;
        var create2: en.mob.S_HeroChicken;
        var dy2: Float = this.dy;
        if ((dy2 < 0.0 ? -dy2 : dy2) <= 0.2) {
            this.dy = 0.0;
        } else {
            this.dy = -this.dy * this.bounceY;
        }
        this.dx *= this.bounceX * this.bounceX * this.bounceX;
        this.onGroundBounce();
        if (this.triggerOnGround && this.canTrigger() && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            var var89: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(973078528);
            if (get2 == null || var89 >= get2.frames || !false) {
                if (var89 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var89;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(973078528, var89);
                        cd2.fastCheck.set(973078528, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                get4 = Data.mob.byId.get("S_HeroChicken");
                get6 = Data.affix.byId.get("MiracleOfLife");
                propsPower = get6.props.power;
                if (propsPower == null) {
                    var154 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var154 = cast(propsPower, Float);
                        case TBool:
                            var154 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var35):
                            if (var35 != hl.types.ArrayBase) {
                                if (var35 != String) {
                                    var154 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var47 = null;
                                    } else {
                                        var47 = Std.string(propsPower);
                                    }
                                    var154 = cast(Std.parseInt("0x" + var47.substr(1, 999)), Int);
                                }
                            } else {
                                var38 = propsPower;
                                if (var38.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var170 = var38[0];
                                        if (null == null) {
                                            var176 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var181 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var181;
                                            var176 = 0.9 + ((Std.int(var181) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var193 = var170 * var176;
                                        if (Type.typeof(var38[0]) == Type.ValueType.TInt) {
                                            var206 = Std.int((var193 > 0.0 ? var193 + 0.5 : (var193 < 0.0 ? var193 - 0.5 : 0.0)));
                                        } else {
                                            var206 = var193;
                                        }
                                        var154 = var206;
                                    } else {
                                        var154 = var38[0];
                                    }
                                } else {
                                    if (false) {
                                        var154 = (var38[0] + var38[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var224 = var38[0];
                                            var154 = var224 + Math.random() * (var38[1] - var224);
                                        } else {
                                            var240 = var38[0];
                                            var248 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var248;
                                            var154 = var240 + ((Std.int(var248) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var240);
                                        }
                                    }
                                }
                            }
                        default:
                            var154 = 0.0;
                    }
                }
                var279 = Std.int((var154 > 0.0 ? var154 + 0.5 : (var154 < 0.0 ? var154 - 0.5 : 0.0)));
                hero2 = pr.Game.ME.hero;
                var280 = 0;
                while (var280 < var279) {
                    var280++;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var propsPower: Dynamic;
        var var143: Float;
        var typeof2: Type.ValueType;
        var var47: String;
        var var38: Array<Float>;
        var var159: Float;
        var var165: Float;
        var var170: Float;
        var var182: Float;
        var var195: Float;
        var var213: Float;
        var var229: Float;
        var var237: Float;
        var var268: Int;
        var hero2: en.Hero;
        var var269: Int;
        var create2: en.mob.S_HeroChicken;
        this.dx = -this.dx * this.bounceX;
        this.onWallBounce();
        if (this.triggerOnWall && this.canTrigger() && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            var var78: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(973078528);
            if (get2 == null || var78 >= get2.frames || !false) {
                if (var78 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var78;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(973078528, var78);
                        cd2.fastCheck.set(973078528, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                get4 = Data.mob.byId.get("S_HeroChicken");
                get6 = Data.affix.byId.get("MiracleOfLife");
                propsPower = get6.props.power;
                if (propsPower == null) {
                    var143 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var143 = cast(propsPower, Float);
                        case TBool:
                            var143 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var35):
                            if (var35 != hl.types.ArrayBase) {
                                if (var35 != String) {
                                    var143 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var47 = null;
                                    } else {
                                        var47 = Std.string(propsPower);
                                    }
                                    var143 = cast(Std.parseInt("0x" + var47.substr(1, 999)), Int);
                                }
                            } else {
                                var38 = propsPower;
                                if (var38.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var159 = var38[0];
                                        if (null == null) {
                                            var165 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var170 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var170;
                                            var165 = 0.9 + ((Std.int(var170) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var182 = var159 * var165;
                                        if (Type.typeof(var38[0]) == Type.ValueType.TInt) {
                                            var195 = Std.int((var182 > 0.0 ? var182 + 0.5 : (var182 < 0.0 ? var182 - 0.5 : 0.0)));
                                        } else {
                                            var195 = var182;
                                        }
                                        var143 = var195;
                                    } else {
                                        var143 = var38[0];
                                    }
                                } else {
                                    if (false) {
                                        var143 = (var38[0] + var38[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var213 = var38[0];
                                            var143 = var213 + Math.random() * (var38[1] - var213);
                                        } else {
                                            var229 = var38[0];
                                            var237 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var237;
                                            var143 = var229 + ((Std.int(var237) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var229);
                                        }
                                    }
                                }
                            }
                        default:
                            var143 = 0.0;
                    }
                }
                var268 = Std.int((var143 > 0.0 ? var143 + 0.5 : (var143 < 0.0 ? var143 - 0.5 : 0.0)));
                hero2 = pr.Game.ME.hero;
                var269 = 0;
                while (var269 < var268) {
                    var269++;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function onTouch(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var propsPower: Dynamic;
        var var149: Float;
        var typeof2: Type.ValueType;
        var var52: String;
        var var43: Array<Float>;
        var var165: Float;
        var var171: Float;
        var var176: Float;
        var var188: Float;
        var var201: Float;
        var var219: Float;
        var var235: Float;
        var var243: Float;
        var var274: Int;
        var hero2: en.Hero;
        var var275: Int;
        var create2: en.mob.S_HeroChicken;
        super.onTouch(e);
        if (this.canTrigger() && this.collisionMode != CollisionMode.None && this.triggerOnTouchOpponent && this.canTouch(e) && Std.is(e, en.Mob) && e._targetable && (super.isOpponent(e) || this.parent != null && this.parent.isOpponent(e)) && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            var var85: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(973078528);
            if (get2 == null || var85 >= get2.frames || !false) {
                if (var85 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var85;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(973078528, var85);
                        cd2.fastCheck.set(973078528, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                get4 = Data.mob.byId.get("S_HeroChicken");
                get6 = Data.affix.byId.get("MiracleOfLife");
                propsPower = get6.props.power;
                if (propsPower == null) {
                    var149 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var149 = cast(propsPower, Float);
                        case TBool:
                            var149 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var40):
                            if (var40 != hl.types.ArrayBase) {
                                if (var40 != String) {
                                    var149 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var52 = null;
                                    } else {
                                        var52 = Std.string(propsPower);
                                    }
                                    var149 = cast(Std.parseInt("0x" + var52.substr(1, 999)), Int);
                                }
                            } else {
                                var43 = propsPower;
                                if (var43.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var165 = var43[0];
                                        if (null == null) {
                                            var171 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var176 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var176;
                                            var171 = 0.9 + ((Std.int(var176) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var188 = var165 * var171;
                                        if (Type.typeof(var43[0]) == Type.ValueType.TInt) {
                                            var201 = Std.int((var188 > 0.0 ? var188 + 0.5 : (var188 < 0.0 ? var188 - 0.5 : 0.0)));
                                        } else {
                                            var201 = var188;
                                        }
                                        var149 = var201;
                                    } else {
                                        var149 = var43[0];
                                    }
                                } else {
                                    if (false) {
                                        var149 = (var43[0] + var43[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var219 = var43[0];
                                            var149 = var219 + Math.random() * (var43[1] - var219);
                                        } else {
                                            var235 = var43[0];
                                            var243 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var243;
                                            var149 = var235 + ((Std.int(var243) & 1073741823) : Int) % 10007 / 10007.0 * (var43[1] - var235);
                                        }
                                    }
                                }
                            }
                        default:
                            var149 = 0.0;
                    }
                }
                var274 = Std.int((var149 > 0.0 ? var149 + 0.5 : (var149 < 0.0 ? var149 - 0.5 : 0.0)));
                hero2 = pr.Game.ME.hero;
                var275 = 0;
                while (var275 < var274) {
                    var275++;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.onPostUpdate();
    }

    public function isAboutToExplode(): Bool {
        var var7: Float;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(369098752);
        if (get2 == null) {
            var7 = 0.0;
        } else {
            var7 = get2.frames;
        }
        return var7 / this.cd.baseFps <= 0.7;
    }

    public override function fixedUpdate(): Void {
        var var3: Float;
        var var12: Float;
        var x2: Float;
        var y2: Float;
        var var178: Float;
        var var186: Float;
        var var192: Float;
        var x3: Float;
        var y3: Float;
        var var195: Float;
        var var196: Float;
        var x4: Float;
        var y4: Float;
        var var216: Float;
        var var226: Float;
        var var232: Float;
        var x5: Float;
        var y5: Float;
        var var235: Float;
        var var236: Float;
        var a: Float;
        var var285: Float;
        var var297: Float;
        var var298: Float;
        var var304: Float;
        var var310: Float;
        var var316: Float;
        var origin5: tool.FPoint;
        var var37: Null<Float>;
        var var43: Null<Float>;
        var x6: Float;
        var y6: Float;
        var var334: Float;
        var var342: Float;
        var var348: Float;
        var x7: Float;
        var y7: Float;
        var var351: Float;
        var var352: Float;
        var var361: Float;
        var origin3: tool.FPoint;
        var targetX2: Null<Float>;
        var targetY2: Null<Float>;
        var x8: Float;
        var y8: Float;
        var var372: Float;
        var var382: Float;
        var var388: Float;
        var x9: Float;
        var y9: Float;
        var var391: Float;
        var var392: Float;
        var var400: Float;
        var r: Float;
        var sf: Float;
        var tdt: Float;
        var var63: LevelMap;
        var var446: LevelMap;
        var cx2: Int;
        var var450: Int;
        var yr2: Float;
        var var65: LevelMap;
        var var71: Bool;
        var var477: LevelMap;
        var var479: Int;
        var var480: Int;
        var var502: LevelMap;
        var var522: Bool;
        var var78: Bool;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var557: Bool;
        var var571: Bool;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var592: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get7: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get8: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var propsPower: Dynamic;
        var var684: Float;
        var typeof2: Type.ValueType;
        var var105: String;
        var var102: Array<Float>;
        var var702: Float;
        var var715: Float;
        var var728: Float;
        var var741: Float;
        var var757: Float;
        var var772: Float;
        var var805: Int;
        var hero2: en.Hero;
        var var806: Int;
        var create2: en.mob.S_HeroChicken;
        super.fixedUpdate();
        if (this.dx > 0.0) {
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
        }
        if (this.dx < 0.0) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            this.dir = -1;
        }
        if (this.useFakePhysics) {
            var var134: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
            var3 = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
            var12 = var134;
            while (var12 < -3.141592653589793) {
                var12 += 6.283185307179586;
            }
            while (var12 > 3.141592653589793) {
                var12 -= 6.283185307179586;
            }
            var var148: Float = var3;
            while (var148 < -3.141592653589793) {
                var148 += 6.283185307179586;
            }
            while (var148 > 3.141592653589793) {
                var148 -= 6.283185307179586;
            }
            var var154: Float = var12 - var148;
            while (var154 < -3.141592653589793) {
                var154 += 6.283185307179586;
            }
            while (var154 > 3.141592653589793) {
                var154 -= 6.283185307179586;
            }
            var var160: Float = (var154 < 0.0 ? -var154 : var154);
            var origin4: tool.FPoint = this.origin;
            var var20: Null<Float> = (this.cx + this.xr) * 24.0;
            var var21: Null<Float> = (this.cy + this.yr) * 24.0;
            if (null != null) {
                x2 = origin4.x;
                y2 = origin4.y;
                var178 = (null.cx + null.xr) * 24.0;
                var186 = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
                var192 = Math.sqrt((var178 - x2) * (var178 - x2) + (var186 - y2) * (var186 - y2));
            } else {
                x3 = origin4.x;
                y3 = origin4.y;
                var195 = cast(var20, Float);
                var196 = cast(var21, Float);
                var192 = Math.sqrt((x3 - var195) * (x3 - var195) + (y3 - var196) * (y3 - var196));
            }
            var var205: Float = var192 * Math.cos(var160);
            var origin2: tool.FPoint = this.origin;
            var targetX: Null<Float> = this.target.x;
            var targetY: Null<Float> = this.target.y;
            if (null != null) {
                x4 = origin2.x;
                y4 = origin2.y;
                var216 = (null.cx + null.xr) * 24.0;
                var226 = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
                var232 = Math.sqrt((var216 - x4) * (var216 - x4) + (var226 - y4) * (var226 - y4));
            } else {
                x5 = origin2.x;
                y5 = origin2.y;
                var235 = cast(targetX, Float);
                var236 = cast(targetY, Float);
                var232 = Math.sqrt((x5 - var235) * (x5 - var235) + (y5 - var236) * (y5 - var236));
            }
            var var244: Float = var205 / var232;
            if ((var244 < 0.0 ? 0.0 : (var244 > 1.0 ? 1.0 : var244)) >= 0.95) {
                this.disableFakePhysics();
            } else {
                a = Math.atan2(this.target.y - (this.cy + this.yr) * 24.0, this.target.x - (this.cx + this.xr) * 24.0);
                var285 = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
                var297 = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
                var298 = var285;
                while (var298 < -3.141592653589793) {
                    var298 += 6.283185307179586;
                }
                while (var298 > 3.141592653589793) {
                    var298 -= 6.283185307179586;
                }
                var304 = var297;
                while (var304 < -3.141592653589793) {
                    var304 += 6.283185307179586;
                }
                while (var304 > 3.141592653589793) {
                    var304 -= 6.283185307179586;
                }
                var310 = var298 - var304;
                while (var310 < -3.141592653589793) {
                    var310 += 6.283185307179586;
                }
                while (var310 > 3.141592653589793) {
                    var310 -= 6.283185307179586;
                }
                var316 = (var310 < 0.0 ? -var310 : var310);
                origin5 = this.origin;
                var37 = (this.cx + this.xr) * 24.0;
                var43 = (this.cy + this.yr) * 24.0;
                if (null != null) {
                    x6 = origin5.x;
                    y6 = origin5.y;
                    var334 = (null.cx + null.xr) * 24.0;
                    var342 = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
                    var348 = Math.sqrt((var334 - x6) * (var334 - x6) + (var342 - y6) * (var342 - y6));
                } else {
                    x7 = origin5.x;
                    y7 = origin5.y;
                    var351 = cast(var37, Float);
                    var352 = cast(var43, Float);
                    var348 = Math.sqrt((x7 - var351) * (x7 - var351) + (y7 - var352) * (y7 - var352));
                }
                var361 = var348 * Math.cos(var316);
                origin3 = this.origin;
                targetX2 = this.target.x;
                targetY2 = this.target.y;
                if (null != null) {
                    x8 = origin3.x;
                    y8 = origin3.y;
                    var372 = (null.cx + null.xr) * 24.0;
                    var382 = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
                    var388 = Math.sqrt((var372 - x8) * (var372 - x8) + (var382 - y8) * (var382 - y8));
                } else {
                    x9 = origin3.x;
                    y9 = origin3.y;
                    var391 = cast(targetX2, Float);
                    var392 = cast(targetY2, Float);
                    var388 = Math.sqrt((x9 - var391) * (x9 - var391) + (y9 - var392) * (y9 - var392));
                }
                var400 = var361 / var388;
                r = (var400 < 0.0 ? 0.0 : (var400 > 1.0 ? 1.0 : var400));
                sf = 1.0;
                if (this.target.y < this.origin.y - 48.0) {
                    sf *= 0.55 + 0.45 * Math.sin(3.141592653589793 * (0.5 + 0.5 * r));
                }
                tdt = (this.affects[24].length > 0 ? 0.05 : 1.0);
                this.dx = Math.cos(a) * this.baseSpd * sf * tdt;
                this.dy = (Math.sin(a) * this.baseSpd * sf - this.curvePow * 0.6) * tdt;
                this.curvePow *= Math.pow((r <= 0.7 ? 0.92 : 0.82), tdt);
            }
        } else {
            if (this._level != null) {
                if (this._level == null) {
                    var63 = null;
                } else {
                    var63 = this._level.map;
                }
                if (var63 != null) {
                    if (this._level == null) {
                        var446 = null;
                    } else {
                        var446 = this._level.map;
                    }
                    cx2 = this.cx;
                    var450 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var446.wid || var450 < 0 || var450 >= var446.hei || var446.collisions[cx2 + var450 * var446.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var65 = null;
                        } else {
                            var65 = this._level.map;
                        }
                        var3 = var65.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var3 && this.dy == 0.0) {
                            var71 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var477 = null;
                                } else {
                                    var477 = this._level.map;
                                }
                                var479 = this.cx;
                                var480 = this.cy;
                                var71 = var479 >= 0 && var479 < var477.wid && var480 >= 0 && var480 < var477.hei && var477.collisions[var479 + var480 * var477.wid] & 512 != 0;
                            } else {
                                var71 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var477 = null;
                            } else {
                                var477 = this._level.map;
                            }
                            var479 = this.cx;
                            var480 = this.cy;
                            var71 = var479 >= 0 && var479 < var477.wid && var480 >= 0 && var480 < var477.hei && var477.collisions[var479 + var480 * var477.wid] & 512 != 0;
                        } else {
                            var71 = false;
                        }
                    }
                } else {
                    var71 = false;
                }
            } else {
                var71 = false;
            }
            if (var71) {
                this.dx *= this.frict;
            }
        }
        if (!this.cd.fastCheck.exists(367001600) && !this.useFakePhysics) {
            if (this._level == null) {
                var502 = null;
            } else {
                var502 = this._level.map;
            }
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            var522 = cx3 < 0 || cx3 >= var502.wid || cy2 < 0 || cy2 >= var502.hei || var502.collisions[cx3 + cy2 * var502.wid] & 1 != 0;
        } else {
            var522 = false;
        }
        if (var522 && this.dx + this.bdx <= 0.0 && this.dy + this.bdy <= 0.0) {
            super.destroy();
        }
        this.onFixedUpdate();
        if (this.isAboutToExplode()) {
            var cd2: tool.Cooldown = this.cd;
            var var535: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(975175680)) {
                var78 = true;
            } else {
                var12 = Math.ffloor(var535 * 1000.0);
                var12 /= 1000.0;
                get2 = cd2.fastCheck.get(975175680);
                if (get2 == null || var12 >= get2.frames || !false) {
                    if (var12 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var12;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(975175680, var12);
                            cd2.fastCheck.set(975175680, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var78 = false;
            }
            var557 = !var78;
        } else {
            var557 = false;
        }
        if (var557) {
            super.colorBlink(cast(this.color, Int), null, null);
        }
        if (this.isAboutToExplode()) {
            var cd3: tool.Cooldown = this.cd;
            var var567: Float = 99999.0 * this.cd.baseFps;
            if (cd3.fastCheck.exists(977272832)) {
                var571 = true;
            } else {
                var12 = Math.ffloor(var567 * 1000.0);
                var12 /= 1000.0;
                get5 = cd3.fastCheck.get(977272832);
                if (get5 == null || var12 >= get5.frames || !false) {
                    if (var12 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd3.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd3.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var12;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(977272832, var12);
                            cd3.fastCheck.set(977272832, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var571 = false;
            }
            var592 = !var571;
        } else {
            var592 = false;
        }
        if (var592) {
            this.onAboutToExplode();
        }
        if (this.canTrigger() && !this.cd.fastCheck.exists(369098752) && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd4: tool.Cooldown = this.cd;
            var var613: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0);
            var12 = 1000.0;
            var var614: Float = var613 / 1000.0;
            var get6: tool.Cooldown.CdInst = cd4.fastCheck.get(973078528);
            if (get6 == null || var614 >= get6.frames || !false) {
                if (var614 <= 0.0 && get6 != null) {
                    if (get6 != null) {
                        cd4.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd4.fastCheck.remove(get6.k);
                    }
                } else {
                    if (get6 != null) {
                        get6.frames = var614;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(973078528, var614);
                        cd4.fastCheck.set(973078528, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                get7 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get7.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get7.props.aoeDuration, Float), 90, cast(get7.props.duration, Float), Const.scaleHeroValueToTier(get7.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                get4 = Data.mob.byId.get("S_HeroChicken");
                get8 = Data.affix.byId.get("MiracleOfLife");
                propsPower = get8.props.power;
                if (propsPower == null) {
                    var684 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var684 = cast(propsPower, Float);
                        case TBool:
                            var684 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var99):
                            if (var99 != hl.types.ArrayBase) {
                                if (var99 != String) {
                                    var684 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var105 = null;
                                    } else {
                                        var105 = Std.string(propsPower);
                                    }
                                    var684 = cast(Std.parseInt("0x" + var105.substr(1, 999)), Int);
                                }
                            } else {
                                var102 = propsPower;
                                if (var102.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var702 = var102[0];
                                        if (null == null) {
                                            var12 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var715 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var715;
                                            var12 = 0.9 + ((Std.int(var715) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var728 = var702 * var12;
                                        if (Type.typeof(var102[0]) == Type.ValueType.TInt) {
                                            var741 = Std.int((var728 > 0.0 ? var728 + 0.5 : (var728 < 0.0 ? var728 - 0.5 : 0.0)));
                                        } else {
                                            var741 = var728;
                                        }
                                        var684 = var741;
                                    } else {
                                        var684 = var102[0];
                                    }
                                } else {
                                    if (false) {
                                        var684 = (var102[0] + var102[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var757 = var102[0];
                                            var684 = var757 + Math.random() * (var102[1] - var757);
                                        } else {
                                            var772 = var102[0];
                                            var12 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var12;
                                            var684 = var772 + ((Std.int(var12) & 1073741823) : Int) % 10007 / 10007.0 * (var102[1] - var772);
                                        }
                                    }
                                }
                            }
                        default:
                            var684 = 0.0;
                    }
                }
                var805 = Std.int((var684 > 0.0 ? var684 + 0.5 : (var684 < 0.0 ? var684 - 0.5 : 0.0)));
                hero2 = pr.Game.ME.hero;
                var806 = 0;
                while (var806 < var805) {
                    var806++;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    var12 = 0.4 + Math.random() * 0.4;
                    var12 *= Std.random(2) * 2 - 1;
                    create2.bump(var12, -(0.5 + Math.random() * 0.30000000000000004), null);
                    var12 = cast(get8.props.duration, Float);
                    var12 *= 0.9 + Math.random() * 0.09999999999999998;
                    create2.setDurationS(var12);
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
        if (this.color != null && !this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, cast(this.color, Int), 0.8, 1.0, cast 1, this.offTailX, this.offTailY);
        }
    }

    public function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        if (playSound) {
            this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        var e: en.gr.RepeledGrenade = new en.gr.RepeledGrenade(pr.Game.ME.hero, this, item, tier);
        e.init();
        super.destroy();
        return [e];
    }

    public override function getCLID(): Int {
        return en.Grenade.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out7: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out8: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out9: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.triggerOnGround ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var23: Int = (this.triggerOnWall ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var23;
        var var33: Int = (this.triggerOnTouchOpponent ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var33;
        if (this.color == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out6.b);
            var pos6: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos6 + 1;
            b6[pos6] = 1;
            var color2: Int = cast(this.color, Int);
            if (color2 >= 0 && color2 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b7 = (@:privateAccess out7.b);
                pos7 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos7 + 1;
                b7[pos7] = color2;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b8 = (@:privateAccess out8.b);
                pos8 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos8 + 1;
                b8[pos8] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), color2);
                @:privateAccess out9.pos += 4;
            }
        }
        var bounceX2: Float = this.bounceX;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), bounceX2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, bounceX2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
        var bounceY2: Float = this.bounceY;
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
            (@:privateAccess out11.__expand(0));
        }
        if ((@:privateAccess out11.pos) & 3 == 0) {
            (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), bounceY2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, bounceY2);
            ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out11.pos += 4;
        var var143: Int = (this.throwOnCreate ? 1 : 0);
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
            (@:privateAccess out12.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out12.b);
        var pos9: Int = (@:privateAccess out12.pos);
        @:privateAccess out12.pos = pos9 + 1;
        b9[pos9] = var143;
        __ctx.addKnownRef(this.origin);
        var dmgMul2: Float = this.dmgMul;
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
            (@:privateAccess out13.__expand(0));
        }
        if ((@:privateAccess out13.pos) & 3 == 0) {
            (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), dmgMul2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, dmgMul2);
            ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out13.pos += 4;
        var var180: Int = (this.useFakePhysics ? 1 : 0);
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
            (@:privateAccess out14.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out14.b);
        var pos10: Int = (@:privateAccess out14.pos);
        @:privateAccess out14.pos = pos10 + 1;
        b10[pos10] = var180;
        var baseSpd2: Float = this.baseSpd;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), baseSpd2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, baseSpd2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        __ctx.addKnownRef(this.target);
        var curvePow2: Float = this.curvePow;
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
            (@:privateAccess out16.__expand(0));
        }
        if ((@:privateAccess out16.pos) & 3 == 0) {
            (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), curvePow2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, curvePow2);
            ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out16.pos += 4;
        var offTailX2: Int = this.offTailX;
        if (offTailX2 >= 0 && offTailX2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out17.b);
            var pos11: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos11 + 1;
            b11[pos11] = offTailX2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out18.b);
            var pos12: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos12 + 1;
            b12[pos12] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), offTailX2);
            @:privateAccess out19.pos += 4;
        }
        var offTailY2: Int = this.offTailY;
        if (offTailY2 >= 0 && offTailY2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out20.b);
            var pos13: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos13 + 1;
            b13[pos13] = offTailY2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out21.b);
            var pos14: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos14 + 1;
            b14[pos14] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), offTailY2);
            @:privateAccess out22.pos += 4;
        }
        var var308: Int = (this.isMinorGrenade ? 1 : 0);
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
            (@:privateAccess out23.__expand(0));
        }
        var b15: hl.Bytes = (@:privateAccess out23.b);
        var pos15: Int = (@:privateAccess out23.pos);
        @:privateAccess out23.pos = pos15 + 1;
        b15[pos15] = var308;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("triggerOnGround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("triggerOnWall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("triggerOnTouchOpponent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("bounceX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bounceY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("throwOnCreate");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("origin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("dmgMul");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("useFakePhysics");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("baseSpd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("curvePow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("offTailX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("offTailY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isMinorGrenade");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.Grenade.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.triggerOnGround = false;
        this.triggerOnWall = false;
        this.triggerOnTouchOpponent = false;
        this.color = 16711680;
        this.bounceX = 0.65;
        this.bounceY = 0.35;
        this.throwOnCreate = true;
        this.dmgMul = 1.0;
        this.curvePow = 1.0;
        this.offTailX = 0;
        this.offTailY = 0;
        this.isMinorGrenade = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.triggerOnGround = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.triggerOnWall = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.triggerOnTouchOpponent = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var38: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var get2: Int = input5.get(inPos5);
        if (get2 == 0) {
            this.color = null;
        } else {
            var input6: haxe.io.Bytes = __ctx.input;
            var inPos6: Int = __ctx.inPos;
            var var44: Int = inPos6;
            __ctx.inPos = inPos6 + 1;
            var var46: Int = input6.get(inPos6);
            if (var46 == 128) {
                var46 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.color = var46;
        }
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bounceX = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bounceY = float2;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.throwOnCreate = input7.get(inPos7) != 0;
        this.origin = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dmgMul = float3;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.useFakePhysics = input8.get(inPos8) != 0;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseSpd = float4;
        this.target = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curvePow = float5;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var101: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var103: Int = input9.get(inPos9);
        if (var103 == 128) {
            var103 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offTailX = var103;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var113: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var115: Int = input10.get(inPos10);
        if (var115 == 128) {
            var115 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offTailY = var115;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        __ctx.inPos = inPos11 + 1;
        this.isMinorGrenade = input11.get(inPos11) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Grenade.__eclids;
    }

    public dynamic function canTouch(e: Entity): Bool {
        return true;
    }

    public dynamic function canTrigger(): Bool {
        return true;
    }

    public dynamic function onTrigger(): Void {
    }

    public dynamic function onAboutToExplode(): Void {
    }

    public dynamic function onGroundBounce(): Void {
    }

    public dynamic function onWallBounce(): Void {
    }

    public dynamic function onFixedUpdate(): Void {
    }

    public dynamic function onPostUpdate(): Void {
    }

    public dynamic function onDispose(): Void {
    }

    public static function __anon_18630(s: __ClosureCtx_7693, sdx: Process): Void {
        if ((switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; }).destroyed) {
            sdx.destroyed = true;
        }
        var var18: HSprite = (switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; });
        var var22: Float = var18.rotation + (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, __param, _, _, _, _): __param; })[0] * (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; }).get_tmod();
        var18.posChanged = true;
        var18.rotation = var22;
        var var24: HSprite = (switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; });
        var var36: Float = var24.x + (switch (s) { case __ClosureCtx_7693.Ctx(_, __param, _, _, _, _, _, _): __param; })[0] * (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; }).get_tmod();
        var24.posChanged = true;
        var24.x = var36;
        var var38: HSprite = (switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; });
        var var50: Float = var38.y + (switch (s) { case __ClosureCtx_7693.Ctx(_, _, __param, _, _, _, _, _): __param; })[0] * (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; }).get_tmod();
        var38.posChanged = true;
        var38.y = var50;
        var var52: Array<Float> = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, __param, _, _, _, _, _): __param; });
        var var54: Float = var52[0];
        var tmod2: Float = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; }).get_tmod();
        var52[0] = var54 + (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, __param, _, _): __param; }) * tmod2;
        var var13: Array<Float> = (switch (s) { case __ClosureCtx_7693.Ctx(_, __param, _, _, _, _, _, _): __param; });
        var var71: Float = var13[0];
        var tmod: Float = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; }).get_tmod();
        var13[0] = var71 * Math.pow(0.99, tmod);
        var var76: Array<Float> = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, __param, _, _, _, _, _): __param; });
        var var82: Float = var76[0];
        var tmod3: Float = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; }).get_tmod();
        var76[0] = var82 * Math.pow(0.98, tmod3);
        var var88: Array<Float> = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, __param, _, _, _, _): __param; });
        var var94: Float = var88[0];
        var tmod4: Float = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; }).get_tmod();
        var88[0] = var94 * Math.pow(0.95, tmod4);
        var var100: HSprite = (switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; });
        var var103: Float = var100.scaleX * (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, __param, _, _, _): __param; });
        var100.posChanged = true;
        var100.scaleX = var103;
        var var105: HSprite = (switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; });
        var var108: Float = var105.scaleY * (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, __param, _, _, _): __param; });
        var105.posChanged = true;
        var105.scaleY = var108;
        var var110: Array<Float> = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, __param, _): __param; });
        var var116: Float = var110[0];
        var var117: en.Grenade = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, _, __param): __param; });
        var110[0] = var116 - var117.get_tmod();
        var var123: Float = (switch (s) { case __ClosureCtx_7693.Ctx(_, _, _, _, _, _, __param, _): __param; })[0];
        if (var123 <= 0.0) {
            var var128: HSprite = (switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; });
            var128.alpha -= 0.03;
            var alpha2: Float = (switch (s) { case __ClosureCtx_7693.Ctx(__param, _, _, _, _, _, _, _): __param; }).alpha;
            if (alpha2 <= 0.0) {
                sdx.destroyed = true;
            }
        }
    }
}
