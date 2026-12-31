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
    @:generated public static var __eclids: Array<Int> = [27931, 38538];

    @:s public var triggerOnGround: Bool = false;
    @:s public var triggerOnWall: Bool = false;
    @:s public var triggerOnTouchOpponent: Bool = false;
    @:s public var color: Null<Int> = 16711680;
    @:s public var bounceX: Float = 0.65;
    @:s public var bounceY: Float = 0.35;
    @:s public var throwOnCreate: Bool = true;
    @:s public var origin: tool.FPoint;
    @:s public var dmgMul: Float = 1.0;
    @:s public var useFakePhysics: Bool;
    @:s public var baseSpd: Float;
    @:s public var target: tool.FPoint;
    @:s public var curvePow: Float = 1.0;
    @:s public var offTailX: Int = 0;
    @:s public var offTailY: Int = 0;
    @:s public var isMinorGrenade: Bool = false;
    public var explodeSound: hxd.res.Sound;

    public function new(from: Entity, timerS: Null<Float> = 3.0) {
        super(from._level, 0, 0);
        this.setPosPixel(from.get_shootX(), from.get_shootY());
        var var15: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (var15.hasColl(cx2, cy2)) {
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
        cd2._setF(364904448, 0.06 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(367001600, 1.8 * this.cd.baseFps, false);
        if (this.parent.affects[24].length > 0) {
            super.setAffectS(24, this.parent.getHighestAffectDurationS(24));
        }
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(369098752, cast(timerS, Float) * this.cd.baseFps, false);
        this.ignoreSlopes = true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public function getIntensityFromDist(target: Entity, maxRangeCase: Float): Float {
        var fullDist: Int = 3;
        var var4: Float;
        if (target == null) {
            var4 = 99999.0;
        } else {
            var var13: Float;
            if (target == null) {
                var13 = 99999.0;
            } else {
                var var19: Float;
                var19 = this.cx + this.xr - (target.cx + target.xr);
                var var32: Float;
                var32 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                var13 = var19 * var19 + var32 * var32;
            }
            var4 = Math.sqrt(var13);
        }
        var dc: Float = var4 - target.radius / 24.0;
        var intensity: Float = (fullDist >= dc ? 1.0 : 0.6 + 0.4 * (1.0 - (dc - fullDist) / (maxRangeCase - fullDist)));
        if (intensity < 0.0) {
            return 0.0;
        }
        return (intensity > 99999.0 ? 99999.0 : intensity);
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/explode.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "mine", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        var b: Bool = (cast this.color : Dynamic) != null;
        if (b) {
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
        this.throwFree(0.0, 0.0);
        if (!far) {
            this.dx = this.parent.dir * 0.3;
            this.dy = -0.35;
        } else {
            this.dx = this.parent.dir * 0.6;
            this.dy = -0.2;
        }
        var parent2: Entity = this.parent;
        var var21: Bool;
        if (parent2._level != null) {
            var var9: LevelMap = (parent2._level == null ? null : parent2._level.map);
            if (var9 != null) {
                var var36: LevelMap = (parent2._level == null ? null : parent2._level.map);
                var cx2: Int;
                cx2 = parent2.cx;
                var var39: Int;
                var39 = parent2.cy + 1;
                var var63: LevelMap;
                var var65: Int;
                var var66: Int;
                if ((cx2 >= 0 && cx2 < var36.wid && var39 >= 0 && var39 < var36.hei ? var36.collisions[cx2 + var39 * var36.wid] & 1 != 0 : true) && parent2.yr >= (parent2._level == null ? null : parent2._level.map).getGroundYr(parent2.cx, parent2.cy, parent2.xr, parent2.yr) && parent2.dy == 0.0) {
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
        if (this.destroyed) {
            return;
        }
        var var6: Null<Int> = this.spr.frame;
        var var8: Null<Float> = 0.5;
        var var9: Null<Float> = 0.5;
        var rtSpriteSmooth16: Null<Bool> = null;
        var rtSpriteParent16: h2d.Object = null;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var6 == null) {
            var6 = 0;
        }
        var s: HSprite = new HSprite(this.spr.lib, this.spr.groupName, var6);
        if (rtSpriteParent16 != null) {
            rtSpriteParent16.addChild(s);
        }
        var sPivot: SpritePivot = s.pivot;
        sPivot.centerFactorX = cast(var8, Float);
        sPivot.centerFactorY = cast(var9, Float);
        sPivot.usingFactor = true;
        sPivot.isUndefined = false;
        if (rtSpriteSmooth16 != null) {
            s.smooth = rtSpriteSmooth16;
        }
        this._level.scroller.addChildAt(s, Const.DP_FOREGROUND);
        s.x = this.spr.x;
        s.y = this.spr.y;
        s.scaleX = this.spr.scaleX;
        s.scaleY = this.spr.scaleY;
        var sPivot2: SpritePivot = s.pivot;
        sPivot2.centerFactorX = 0.5;
        sPivot2.centerFactorY = 0.5;
        sPivot2.usingFactor = true;
        sPivot2.isUndefined = false;
        var sColor: h3d.Vector = s.color;
        var sprColor: h3d.Vector = this.spr.color;
        var t: Int = (((Std.int(({ var v: Float = sprColor.w; var min: Float = 0.0; var max: Float = 1.0; v < min ? min : (v > max ? max : v); }) * 255.0 + 0.499) << 24) | Std.int(({ var v: Float = sprColor.x; var min: Float = 0.0; var max: Float = 1.0; v < min ? min : (v > max ? max : v); }) * 255.0 + 0.499) << 16) | Std.int(({ var v: Float = sprColor.y; var min: Float = 0.0; var max: Float = 1.0; v < min ? min : (v > max ? max : v); }) * 255.0 + 0.499) << 8) | Std.int(({ var v: Float = sprColor.z; var min: Float = 0.0; var max: Float = 1.0; v < min ? min : (v > max ? max : v); }) * 255.0 + 0.499);
        sColor.x = (t >> 16 & 255) / 255.0;
        sColor.y = (t >> 8 & 255) / 255.0;
        sColor.z = (t & 255) / 255.0;
        sColor.w = (t >>> 24) / 255.0;
        s.alpha = this.spr.alpha * 0.8;
        var var138: Float;
        if (by == null) {
            var138 = 99999.0;
        } else {
            var var140: Float;
            if (by == null) {
                var140 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var150: Float;
                var150 = this.cx + this.xr - (by.cx + by.xr);
                var var165: Float;
                var165 = this.cy + this.yr - roundtripScale * this.hei - (by.cy + by.yr - roundtripScale * by.hei);
                var140 = var150 * var150 + var165 * var165;
            }
            var138 = Math.sqrt(var140);
        }
        var var171: Float = var138 / 10.0;
        var distR: Float = (var171 < 0.0 ? 0.0 : (var171 > 1.0 ? 1.0 : var171));
                var sdx: Float = (((by.cx + by.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1)) * (4.0 + Math.random()) * (1.0 - distR);
                var sdy: Float = -(2.0 + Math.random()) - (Math.random() * 4.0) * (1.0 - distR);
                var sdr: Float = ((0.5 + Math.random() * 0.30000000000000004) * ((by.cx + by.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1));
        var ss: Float = 0.98 + Math.random() * 0.010000000000000009;
        var g: Float = 0.07 + Math.random() * 0.22999999999999998;
        var t: Float = 60.0 * (0.2 + Math.random() * 0.2);
        this._level.game.createChildProcess(function(__arg0: Process) {if (s.destroyed) {
    __arg0.destroyed = true;
}
var var18: HSprite = s;
var var22: Float = var18.rotation + sdr * this.get_tmod();
var18.rotation = var22;
var var24: HSprite = s;
var var36: Float = var24.x + sdx * this.get_tmod();
var24.x = var36;
var var38: HSprite = s;
var var50: Float = var38.y + sdy * this.get_tmod();
var38.y = var50;
sdy += g * this.get_tmod();
sdx *= Math.pow(0.99, (this.get_tmod() : Float));
sdy *= Math.pow(0.98, (this.get_tmod() : Float));
sdr *= Math.pow(0.95, (this.get_tmod() : Float));
var var100: HSprite = s;
var var103: Float = var100.scaleX * ss;
var100.scaleX = var103;
var var105: HSprite = s;
var var108: Float = var105.scaleY * ss;
var105.scaleY = var108;
t -= this.get_tmod();
if (t <= 0.0) {
    s.alpha -= 0.03;
    if (s.alpha <= 0.0) {
        __arg0.destroyed = true;
    }
}
}, function(_arg: Process) {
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
        var rtCaptured:en.Grenade = this;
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
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                var get3: Rows.AffixRow;
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: Rows.AffixRow;
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var var10: pr.Level = rtCaptured._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var get4: Rows.MobRow;
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: Rows.AffixRow;
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
                var var154: Float;
                var var29: libs.Rand;
                var29 = null;
                var var152: Bool;
                var152 = false;
                if (propsPower == null) {
                    var154 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var154 = cast(propsPower, Float);
                        case TBool:
                            var154 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var38: Array<Float>;
                            var38 = propsPower;
                            if (var38.length == 1) {
                                if (var152 || Cdb.NO_RANDOM) {
                                    var154 = var38[0];
                                } else {
                                    var var170: Float = var38[0];
                                    var var176: Float;
                                    if (var29 == null) {
                                        var176 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var181: Float = (var29.seed * 16807.0) % 2147483647.0;
                                        var29.seed = var181;
                                        var176 = 0.9 + ((Std.int(var181) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var193: Float = var170 * var176;
                                    var154 = (Type.typeof(var38[0]) == Type.ValueType.TInt ? Std.int((var193 > 0.0 ? var193 + 0.5 : (var193 < 0.0 ? var193 - 0.5 : 0.0))) : var193);
                                }
                            } else {
                                if (var152) {
                                    var154 = (var38[0] + var38[1]) * 0.5;
                                } else {
                                    if (var29 == null) {
                                        var var224: Float = var38[0];
                                        var var230: Float = var38[1];
                                        var154 = var224 + Math.random() * (var230 - var224);
                                    } else {
                                        var var240: Float = var38[0];
                                        var var248: Float = (var29.seed * 16807.0) % 2147483647.0;
                                        var29.seed = var248;
                                        var154 = var240 + ((Std.int(var248) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var240);
                                    }
                                }
                            }
                        case TClass(String):
                            var154 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var154 = 0.0;
                    }
                }
                var var279: Int;
                var279 = Std.int((var154 > 0.0 ? var154 + 0.5 : (var154 < 0.0 ? var154 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var280: Int;
                var280 = 0;
                var rtBound:Int = var279;
                while (var280 < rtBound) {
                    var280++;
                    var create2: en.mob.S_HeroChicken;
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
        var rtCaptured:en.Grenade = this;
        this.dx = -this.dx * this.bounceX;
        this.onWallBounce();
        if (this.triggerOnWall && this.canTrigger() && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                var get3: Rows.AffixRow;
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: Rows.AffixRow;
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var var10: pr.Level = rtCaptured._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var get4: Rows.MobRow;
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: Rows.AffixRow;
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
                var var143: Float;
                var var29: libs.Rand;
                var29 = null;
                var var141: Bool;
                var141 = false;
                if (propsPower == null) {
                    var143 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var143 = cast(propsPower, Float);
                        case TBool:
                            var143 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var38: Array<Float>;
                            var38 = propsPower;
                            if (var38.length == 1) {
                                if (var141 || Cdb.NO_RANDOM) {
                                    var143 = var38[0];
                                } else {
                                    var var159: Float = var38[0];
                                    var var165: Float;
                                    if (var29 == null) {
                                        var165 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var170: Float = (var29.seed * 16807.0) % 2147483647.0;
                                        var29.seed = var170;
                                        var165 = 0.9 + ((Std.int(var170) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var182: Float = var159 * var165;
                                    var143 = (Type.typeof(var38[0]) == Type.ValueType.TInt ? Std.int((var182 > 0.0 ? var182 + 0.5 : (var182 < 0.0 ? var182 - 0.5 : 0.0))) : var182);
                                }
                            } else {
                                if (var141) {
                                    var143 = (var38[0] + var38[1]) * 0.5;
                                } else {
                                    if (var29 == null) {
                                        var var213: Float = var38[0];
                                        var var219: Float = var38[1];
                                        var143 = var213 + Math.random() * (var219 - var213);
                                    } else {
                                        var var229: Float = var38[0];
                                        var var237: Float = (var29.seed * 16807.0) % 2147483647.0;
                                        var29.seed = var237;
                                        var143 = var229 + ((Std.int(var237) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var229);
                                    }
                                }
                            }
                        case TClass(String):
                            var143 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var143 = 0.0;
                    }
                }
                var var268: Int;
                var268 = Std.int((var143 > 0.0 ? var143 + 0.5 : (var143 < 0.0 ? var143 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var269: Int;
                var269 = 0;
                var rtBound:Int = var268;
                while (var269 < rtBound) {
                    var269++;
                    var create2: en.mob.S_HeroChicken;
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
        var rtCaptured:en.Grenade = this;
        super.onTouch(e);
        if (this.canTrigger() && this.collisionMode != CollisionMode.None && this.triggerOnTouchOpponent && this.canTouch(e) && Std.is(e, en.Mob) && e._targetable && (super.isOpponent(e) || this.parent != null && this.parent.isOpponent(e)) && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                var get3: Rows.AffixRow;
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: Rows.AffixRow;
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var var10: pr.Level = rtCaptured._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var get4: Rows.MobRow;
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: Rows.AffixRow;
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
                var var149: Float;
                var var34: libs.Rand;
                var34 = null;
                var var147: Bool;
                var147 = false;
                if (propsPower == null) {
                    var149 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var149 = cast(propsPower, Float);
                        case TBool:
                            var149 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var43: Array<Float>;
                            var43 = propsPower;
                            if (var43.length == 1) {
                                if (var147 || Cdb.NO_RANDOM) {
                                    var149 = var43[0];
                                } else {
                                    var var165: Float = var43[0];
                                    var var171: Float;
                                    if (var34 == null) {
                                        var171 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var176: Float = (var34.seed * 16807.0) % 2147483647.0;
                                        var34.seed = var176;
                                        var171 = 0.9 + ((Std.int(var176) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var188: Float = var165 * var171;
                                    var149 = (Type.typeof(var43[0]) == Type.ValueType.TInt ? Std.int((var188 > 0.0 ? var188 + 0.5 : (var188 < 0.0 ? var188 - 0.5 : 0.0))) : var188);
                                }
                            } else {
                                if (var147) {
                                    var149 = (var43[0] + var43[1]) * 0.5;
                                } else {
                                    if (var34 == null) {
                                        var var219: Float = var43[0];
                                        var var225: Float = var43[1];
                                        var149 = var219 + Math.random() * (var225 - var219);
                                    } else {
                                        var var235: Float = var43[0];
                                        var var243: Float = (var34.seed * 16807.0) % 2147483647.0;
                                        var34.seed = var243;
                                        var149 = var235 + ((Std.int(var243) & 1073741823) : Int) % 10007 / 10007.0 * (var43[1] - var235);
                                    }
                                }
                            }
                        case TClass(String):
                            var149 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var149 = 0.0;
                    }
                }
                var var274: Int;
                var274 = Std.int((var149 > 0.0 ? var149 + 0.5 : (var149 < 0.0 ? var149 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var275: Int;
                var275 = 0;
                var rtBound:Int = var274;
                while (var275 < rtBound) {
                    var275++;
                    var create2: en.mob.S_HeroChicken;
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
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(369098752);
        var var7: Float = (get2 == null ? 0.0 : get2.frames);
        return var7 / this.cd.baseFps <= 0.7;
    }

    public override function fixedUpdate(): Void {
        var var63: LevelMap;
        var var446: LevelMap;
        var cx2: Int;
        var var450: Int;
        var yr2: Float;
        var var65: LevelMap;
        var var477: LevelMap;
        var var479: Int;
        var var480: Int;
        var typeof2: Type.ValueType;
        var var105: String;
        var var102: Array<Float>;
        var var702: Float;
        var var715: Float;
        var var728: Float;
        var var741: Float;
        var var757: Float;
        var var772: Float;
        super.fixedUpdate();
        if (this.dx > 0.0) {
            var rpDir = 1;
            if (this.onDirChange != null && this.dir != rpDir) {
                this.onDirChange(rpDir);
            }
            @:bypassAccessor this.dir = rpDir;
        }
        if (this.dx < 0.0) {
            var rpDir = -1;
            if (this.onDirChange != null && this.dir != rpDir) {
                this.onDirChange(rpDir);
            }
            @:bypassAccessor this.dir = rpDir;
        }
        if (this.useFakePhysics) {
            var var134: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
            var var3: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
            var rpFirst:Float;
            var rpSecond:Float;
            rpFirst = var3;
            rpSecond = rpFirst;
            var var12 = var134;
            while (var12 < -3.141592653589793) {
                var12 += 6.283185307179586;
            }
            while (var12 > 3.141592653589793) {
                var12 -= 6.283185307179586;
            }
            rpFirst = var12;
            var var148: Float = rpSecond;
            while (var148 < -3.141592653589793) {
                var148 += 6.283185307179586;
            }
            while (var148 > 3.141592653589793) {
                var148 -= 6.283185307179586;
            }
            var var154: Float = rpFirst - var148;
            while (var154 < -3.141592653589793) {
                var154 += 6.283185307179586;
            }
            while (var154 > 3.141592653589793) {
                var154 -= 6.283185307179586;
            }
            var var160: Float = (var154 < 0.0 ? -var154 : var154);
            var origin4: tool.FPoint = this.origin;
            var rpE: Entity = null;
            var var20: Null<Float> = (this.cx + this.xr) * 24.0;
            var var21: Null<Float> = (this.cy + this.yr) * 24.0;
            var var192: Float;
            if (rpE != null) {
                var x2: Float = origin4.x;
                var y2: Float = origin4.y;
                var var178: Float = (rpE.cx + rpE.xr) * 24.0;
                var var186: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                var192 = Math.sqrt((var178 - x2) * (var178 - x2) + (var186 - y2) * (var186 - y2));
            } else {
                var x3: Float = origin4.x;
                var y3: Float = origin4.y;
                var var195: Float = cast(var20, Float);
                var var196: Float = cast(var21, Float);
                var192 = Math.sqrt((x3 - var195) * (x3 - var195) + (y3 - var196) * (y3 - var196));
            }
            var var205: Float = var192 * Math.cos(var160);
            var origin2: tool.FPoint = this.origin;
            var rpE: Entity = null;
            var targetX: Null<Float> = this.target.x;
            var targetY: Null<Float> = this.target.y;
            var var232: Float;
            if (rpE != null) {
                var x4: Float = origin2.x;
                var y4: Float = origin2.y;
                var var216: Float = (rpE.cx + rpE.xr) * 24.0;
                var var226: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                var232 = Math.sqrt((var216 - x4) * (var216 - x4) + (var226 - y4) * (var226 - y4));
            } else {
                var x5: Float = origin2.x;
                var y5: Float = origin2.y;
                var var235: Float = cast(targetX, Float);
                var var236: Float = cast(targetY, Float);
                var232 = Math.sqrt((x5 - var235) * (x5 - var235) + (y5 - var236) * (y5 - var236));
            }
            var var244: Float = var205 / var232;
            if ((var244 < 0.0 ? 0.0 : (var244 > 1.0 ? 1.0 : var244)) >= 0.95) {
                this.disableFakePhysics();
            } else {
                var a: Float = Math.atan2(this.target.y - (this.cy + this.yr) * 24.0, this.target.x - (this.cx + this.xr) * 24.0);
                var var285: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
                var var297: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
                var rpSecond = var297;
                var var298: Float = var285;
                while (var298 < -3.141592653589793) {
                    var298 += 6.283185307179586;
                }
                while (var298 > 3.141592653589793) {
                    var298 -= 6.283185307179586;
                }
                var rpFirst = var298;
                var var304: Float = rpSecond;
                while (var304 < -3.141592653589793) {
                    var304 += 6.283185307179586;
                }
                while (var304 > 3.141592653589793) {
                    var304 -= 6.283185307179586;
                }
                var var310: Float = rpFirst - var304;
                while (var310 < -3.141592653589793) {
                    var310 += 6.283185307179586;
                }
                while (var310 > 3.141592653589793) {
                    var310 -= 6.283185307179586;
                }
                var var316: Float = (var310 < 0.0 ? -var310 : var310);
                var origin5: tool.FPoint = this.origin;
                var rpE: Entity = null;
                var var37: Null<Float> = (this.cx + this.xr) * 24.0;
                var var43: Null<Float> = (this.cy + this.yr) * 24.0;
                var var348: Float;
                if (rpE != null) {
                    var x6: Float = origin5.x;
                    var y6: Float = origin5.y;
                    var var334: Float = (rpE.cx + rpE.xr) * 24.0;
                    var var342: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                    var348 = Math.sqrt((var334 - x6) * (var334 - x6) + (var342 - y6) * (var342 - y6));
                } else {
                    var x7: Float = origin5.x;
                    var y7: Float = origin5.y;
                    var var351: Float = cast(var37, Float);
                    var var352: Float = cast(var43, Float);
                    var348 = Math.sqrt((x7 - var351) * (x7 - var351) + (y7 - var352) * (y7 - var352));
                }
                var var361: Float = var348 * Math.cos(var316);
                var origin3: tool.FPoint = this.origin;
                var rpE: Entity = null;
                var targetX2: Null<Float> = this.target.x;
                var targetY2: Null<Float> = this.target.y;
                var var388: Float;
                if (rpE != null) {
                    var x8: Float = origin3.x;
                    var y8: Float = origin3.y;
                    var var372: Float = (rpE.cx + rpE.xr) * 24.0;
                    var var382: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                    var388 = Math.sqrt((var372 - x8) * (var372 - x8) + (var382 - y8) * (var382 - y8));
                } else {
                    var x9: Float = origin3.x;
                    var y9: Float = origin3.y;
                    var var391: Float = cast(targetX2, Float);
                    var var392: Float = cast(targetY2, Float);
                    var388 = Math.sqrt((x9 - var391) * (x9 - var391) + (y9 - var392) * (y9 - var392));
                }
                var var400: Float = var361 / var388;
                var r: Float = (var400 < 0.0 ? 0.0 : (var400 > 1.0 ? 1.0 : var400));
                var sf: Float = 1.0;
                if (this.target.y < this.origin.y - 48.0) {
                    sf *= 0.55 + 0.45 * Math.sin(3.141592653589793 * (0.5 + 0.5 * r));
                }
                var tdt: Float = (this.affects[24].length > 0 ? 0.05 : 1.0);
                this.dx = Math.cos(a) * this.baseSpd * sf * tdt;
                this.dy = (Math.sin(a) * this.baseSpd * sf - this.curvePow * 0.6) * tdt;
                this.curvePow *= Math.pow((r <= 0.7 ? 0.92 : 0.82), tdt);
            }
        } else {
            var var71: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (var71) {
                this.dx *= this.frict;
            }
        }
        var var522: Bool;
        if (!this.cd.fastCheck.exists(367001600) && !this.useFakePhysics) {
            var var502: LevelMap = (this._level == null ? null : this._level.map);
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            var522 = var502.hasColl(cx3, cy2);
        } else {
            var522 = false;
        }
        if (var522 && this.dx + this.bdx <= 0.0 && this.dy + this.bdy <= 0.0) {
            super.destroy();
        }
        this.onFixedUpdate();
        var var557: Bool;
        if (this.isAboutToExplode()) {
            var557 = !this.cd._hasSetF(975175680, 0.1 * this.cd.baseFps, false);
        } else {
            var557 = false;
        }
        if (var557) {
            super.colorBlink(cast(this.color, Int), null, null);
        }
        var var592: Bool;
        if (this.isAboutToExplode()) {
            var592 = !this.cd._hasSetF(977272832, 99999.0 * this.cd.baseFps, false);
        } else {
            var592 = false;
        }
        if (var592) {
            this.onAboutToExplode();
        }
        if (this.canTrigger() && !this.cd.fastCheck.exists(369098752) && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            this.cd._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            var self = this;
            if (super.hasReceivedAffix("OilDeploy")) {
                var get3: Rows.AffixRow = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (self.sightCheckCase(inf, var2, (null:Null<Int>))) {
            self._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get7: Rows.AffixRow = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get7.props.radius, Float)), (inf, var2) -> {
        if (self.sightCheckCase(inf, var2, (null:Null<Int>))) {
            var var10: pr.Level = self._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (self.brutalityTier + self.survivalTier + self.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get7.props.aoeDuration, Float), 90, cast(get7.props.duration, Float), Const.scaleHeroValueToTier(get7.props.dps, Std.int(var34)) * self.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var get4: Rows.MobRow = Data.mob.byId.get("S_HeroChicken");
                var get8: Rows.AffixRow = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic = get8.props.power;
                var trR0_var2: libs.Rand = null;
                var trR0_var3: Bool = false;
                var var684: Float;
                if (propsPower == null) {
                    var684 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(propsPower);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            var684 = cast(propsPower, Float);
                        case TBool:
                            var684 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float> = propsPower;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    var684 = trR0_var15[0];
                                } else {
                                    var trR0_var41: Float = trR0_var15[0];
                                    var trR0_var19: Float;
                                    if (trR0_var2 == null) {
                                        trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var51;
                                        trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR0_var63: Float = trR0_var41 * trR0_var19;
                                    var684 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    var684 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        var684 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        var684 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var684 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var684 = 0.0;
                    }
                }
                var var805: Int = Std.int((var684 > 0.0 ? var684 + 0.5 : (var684 < 0.0 ? var684 - 0.5 : 0.0)));
                var hero2: en.Hero = pr.Game.ME.hero;
            for (rpI in 0...var805) {
                    var create2: en.mob.S_HeroChicken = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get8.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
        if ((this.color != null : Bool) && !this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, cast(this.color, Int), 0.8, 1.0, cast 1, this.offTailX, this.offTailY);
        }
    }

    public function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        if (playSound) {
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEventOn((cast loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        var e: en.gr.RepeledGrenade = new en.gr.RepeledGrenade(pr.Game.ME.hero, this, item, tier);
        e.init();
        super.destroy();
        return [e];
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Grenade.__eclids;
    }

    public dynamic function onDispose(): Void {
    }

    public dynamic function onPostUpdate(): Void {
    }

    public dynamic function onFixedUpdate(): Void {
    }

    public dynamic function onWallBounce(): Void {
    }

    public dynamic function onGroundBounce(): Void {
    }

    public dynamic function onAboutToExplode(): Void {
    }

    public dynamic function onTrigger(): Void {
    }

    public dynamic function canTrigger(): Bool {
        return true;
    }

    public dynamic function canTouch(e: Entity): Bool {
        return true;
    }
}
