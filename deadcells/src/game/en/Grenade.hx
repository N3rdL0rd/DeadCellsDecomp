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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (levelMap.hasColl(cx2, cy2)) {
            this.setPosPixel((from.cx + from.xr) * 24.0, (from.cy + from.yr) * 24.0 - from.hei * 0.5);
        }
        var n: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
        super.setBrutalityTier(n);
        super.setSurvivalTier(n);
        super.setTacticTier(n);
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
        var value: Float;
        if (target == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (target == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (target.cx + target.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var dc: Float = value - target.radius / 24.0;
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
        var parent: Entity = this.parent;
        var flag: Bool;
        if (parent._level != null) {
            var levelMap: LevelMap = (parent._level == null ? null : parent._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (parent._level == null ? null : parent._level.map);
                var cx2: Int;
                cx2 = parent.cx;
                var n: Int;
                n = parent.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && parent.yr >= (parent._level == null ? null : parent._level.map).getGroundYr(parent.cx, parent.cy, parent.xr, parent.yr) && parent.dy == 0.0) {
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
        if (!flag) {
            this.dy -= 0.2;
        }
    }

    public function throwUsingFakePhysics(cx: Float, cy: Float): Void {
        this.frict = 1.0;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.useFakePhysics = true;
        this.target = new tool.FPoint((cx + 0.5) * 24.0, (cy + 0.5) * 24.0);
        var origin: tool.FPoint = this.origin;
        var target: tool.FPoint = this.target;
        var x2: Float = origin.x;
        var y3: Float = origin.y;
        var x3: Float = target.x;
        var y2: Float = target.y;
        var d: Float = Math.sqrt((x2 - x3) * (x2 - x3) + (y3 - y2) * (y3 - y2));
        var value: Float = d / 240.0;
        this.baseSpd = 0.55 * (value < 0.8 ? 0.8 : (value > 1.0 ? 1.0 : value));
        this.curvePow = (d >= 96.0 ? 1.0 : (d >= 48.0 ? 0.4 : 0.1));
    }

    public function traceFakePhysicsTrajectory(c: Int): Void {
        var bytes: hl.Bytes = new hl.Bytes(8);
        bytes.setF64(0 << 3, (this.cx + this.xr) * 24.0);
        var simX: Array<Float> = cast hl.types.ArrayBase.allocF64(bytes, 1);
        var bytes2: hl.Bytes = new hl.Bytes(8);
        bytes2.setF64(0 << 3, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var simY: Array<Float> = cast hl.types.ArrayBase.allocF64(bytes2, 1);
        var simCurvePow: Float = this.curvePow;
        var getSimProgress: (Void -> Float) = () -> {
        var value: Float;
        var value2: Float;
        var oa: Float = Math.atan2(simY[0] - this.origin.y, simX[0] - this.origin.x);
        var ta: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
        var oa2: Float = oa;
        while (oa2 < -3.141592653589793) {
            oa2 += 6.283185307179586;
        }
        while (oa2 > 3.141592653589793) {
            oa2 -= 6.283185307179586;
        }
        var ta2: Float = ta;
        while (ta2 < -3.141592653589793) {
            ta2 += 6.283185307179586;
        }
        while (ta2 > 3.141592653589793) {
            ta2 -= 6.283185307179586;
        }
        var value3: Float = oa2 - ta2;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        var a: Float = (value3 < 0.0 ? -value3 : value3);
        var origin3: tool.FPoint = this.origin;
        if (null != null) {
            var x2: Float = origin3.x;
            var y2: Float = origin3.y;
            var value4: Float = (null.cx + null.xr) * 24.0;
            var value5: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            value = Math.sqrt((value4 - x2) * (value4 - x2) + (value5 - y2) * (value5 - y2));
        } else {
            var x3: Float = origin3.x;
            var y3: Float = origin3.y;
            var simX2: Float = simX[0];
            var simY2: Float = simY[0];
            value = Math.sqrt((x3 - simX2) * (x3 - simX2) + (y3 - simY2) * (y3 - simY2));
        }
        var d: Float = value * Math.cos(a);
        var origin2: tool.FPoint = this.origin;
        var targetX: Null<Float> = this.target.x;
        var targetY: Null<Float> = this.target.y;
        if (null != null) {
            var x4: Float = origin2.x;
            var y4: Float = origin2.y;
            var value6: Float = (null.cx + null.xr) * 24.0;
            var value7: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            value2 = Math.sqrt((value6 - x4) * (value6 - x4) + (value7 - y4) * (value7 - y4));
        } else {
            var x5: Float = origin2.x;
            var y5: Float = origin2.y;
            var targetX2: Float = cast(targetX, Float);
            var targetY2: Float = cast(targetY, Float);
            value2 = Math.sqrt((x5 - targetX2) * (x5 - targetX2) + (y5 - targetY2) * (y5 - targetY2));
        }
        var value8: Float = d / value2;
        if (value8 < 0.0) {
            return 0.0;
        }
        return (value8 > 1.0 ? 1.0 : value8);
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
        var frame: Null<Int> = this.spr.frame;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var rtSpriteSmooth: Null<Bool> = null;
        var rtSpriteParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (frame == null) {
            frame = 0;
        }
        var s: HSprite = new HSprite(this.spr.lib, this.spr.groupName, frame);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(s);
        }
        var sPivot: SpritePivot = s.pivot;
        sPivot.centerFactorX = cast(centerFactorX, Float);
        sPivot.centerFactorY = cast(centerFactorY, Float);
        sPivot.usingFactor = true;
        sPivot.isUndefined = false;
        if (rtSpriteSmooth != null) {
            s.smooth = rtSpriteSmooth;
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
        var value: Float;
        if (by == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (by == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (by.cx + by.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (by.cy + by.yr - roundtripScale * by.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var value5: Float = value / 10.0;
        var distR: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
                var sdx: Float = (((by.cx + by.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1)) * (4.0 + Math.random()) * (1.0 - distR);
                var sdy: Float = -(2.0 + Math.random()) - (Math.random() * 4.0) * (1.0 - distR);
                var sdr: Float = ((0.5 + Math.random() * 0.30000000000000004) * ((by.cx + by.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1));
        var ss: Float = 0.98 + Math.random() * 0.010000000000000009;
        var g: Float = 0.07 + Math.random() * 0.22999999999999998;
        var t: Float = 60.0 * (0.2 + Math.random() * 0.2);
        this._level.game.createChildProcess(function(__arg0: Process) {if (s.destroyed) {
    __arg0.destroyed = true;
}
var sprite: HSprite = s;
var rotation: Float = sprite.rotation + sdr * this.get_tmod();
sprite.rotation = rotation;
var sprite2: HSprite = s;
var x: Float = sprite2.x + sdx * this.get_tmod();
sprite2.x = x;
var sprite3: HSprite = s;
var y: Float = sprite3.y + sdy * this.get_tmod();
sprite3.y = y;
sdy += g * this.get_tmod();
sdx *= Math.pow(0.99, (this.get_tmod() : Float));
sdy *= Math.pow(0.98, (this.get_tmod() : Float));
sdr *= Math.pow(0.95, (this.get_tmod() : Float));
var sprite4: HSprite = s;
var scaleX: Float = sprite4.scaleX * ss;
sprite4.scaleX = scaleX;
var sprite5: HSprite = s;
var scaleY: Float = sprite5.scaleY * ss;
sprite5.scaleY = scaleY;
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
            var level2: pr.Level = rtCaptured._level;
            var value: Float = 0.7 + Math.random() * 0.5;
            var value2: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value2)) * rtCaptured.dmgMul, null);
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
                var propsPower2: Float;
                var rand: libs.Rand;
                rand = null;
                var flag: Bool;
                flag = false;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(propsPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsPower3: Array<Float>;
                            propsPower3 = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsPower2 = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value3: Float;
                                    if (rand == null) {
                                        value3 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value4: Float = propsPower4 * value3;
                                    propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                                }
                            } else {
                                if (flag) {
                                    propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float = propsPower3[1];
                                        propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var n: Int;
                n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var n2: Int;
                n2 = 0;
                var rtBound:Int = n;
                while (n2 < rtBound) {
                    n2++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
            var level2: pr.Level = rtCaptured._level;
            var value: Float = 0.7 + Math.random() * 0.5;
            var value2: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value2)) * rtCaptured.dmgMul, null);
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
                var propsPower2: Float;
                var rand: libs.Rand;
                rand = null;
                var flag: Bool;
                flag = false;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(propsPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsPower3: Array<Float>;
                            propsPower3 = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsPower2 = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value3: Float;
                                    if (rand == null) {
                                        value3 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value4: Float = propsPower4 * value3;
                                    propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                                }
                            } else {
                                if (flag) {
                                    propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float = propsPower3[1];
                                        propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var n: Int;
                n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var n2: Int;
                n2 = 0;
                var rtBound:Int = n;
                while (n2 < rtBound) {
                    n2++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
            var level2: pr.Level = rtCaptured._level;
            var value: Float = 0.7 + Math.random() * 0.5;
            var value2: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value2)) * rtCaptured.dmgMul, null);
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
                var propsPower2: Float;
                var value2: libs.Rand;
                value2 = null;
                var flag: Bool;
                flag = false;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(propsPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsPower3: Array<Float>;
                            propsPower3 = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsPower2 = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value3: Float;
                                    if (value2 == null) {
                                        value3 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (value2.seed * 16807.0) % 2147483647.0;
                                        value2.seed = seed;
                                        value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value4: Float = propsPower4 * value3;
                                    propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                                }
                            } else {
                                if (flag) {
                                    propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (value2 == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float = propsPower3[1];
                                        propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        var seed2: Float = (value2.seed * 16807.0) % 2147483647.0;
                                        value2.seed = seed2;
                                        propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var n: Int;
                n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var n2: Int;
                n2 = 0;
                var rtBound:Int = n;
                while (n2 < rtBound) {
                    n2++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        return frames / this.cd.baseFps <= 0.7;
    }

    public override function fixedUpdate(): Void {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx2: Int;
        var n: Int;
        var yr2: Float;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var n2: Int;
        var n3: Int;
        var typeof: Type.ValueType;
        var str: String;
        var values: Array<Float>;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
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
            var value7: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
            var value8: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
            var rpFirst:Float;
            var rpSecond:Float;
            rpFirst = value8;
            rpSecond = rpFirst;
            var value9 = value7;
            while (value9 < -3.141592653589793) {
                value9 += 6.283185307179586;
            }
            while (value9 > 3.141592653589793) {
                value9 -= 6.283185307179586;
            }
            rpFirst = value9;
            var rpSecond2: Float = rpSecond;
            while (rpSecond2 < -3.141592653589793) {
                rpSecond2 += 6.283185307179586;
            }
            while (rpSecond2 > 3.141592653589793) {
                rpSecond2 -= 6.283185307179586;
            }
            var value10: Float = rpFirst - rpSecond2;
            while (value10 < -3.141592653589793) {
                value10 += 6.283185307179586;
            }
            while (value10 > 3.141592653589793) {
                value10 -= 6.283185307179586;
            }
            var value11: Float = (value10 < 0.0 ? -value10 : value10);
            var origin4: tool.FPoint = this.origin;
            var rpE: Entity = null;
            var value12: Null<Float> = (this.cx + this.xr) * 24.0;
            var value13: Null<Float> = (this.cy + this.yr) * 24.0;
            var value14: Float;
            if (rpE != null) {
                var x2: Float = origin4.x;
                var y2: Float = origin4.y;
                var value15: Float = (rpE.cx + rpE.xr) * 24.0;
                var value16: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                value14 = Math.sqrt((value15 - x2) * (value15 - x2) + (value16 - y2) * (value16 - y2));
            } else {
                var x3: Float = origin4.x;
                var y3: Float = origin4.y;
                var value17: Float = cast(value12, Float);
                var value18: Float = cast(value13, Float);
                value14 = Math.sqrt((x3 - value17) * (x3 - value17) + (y3 - value18) * (y3 - value18));
            }
            var value19: Float = value14 * Math.cos(value11);
            var origin2: tool.FPoint = this.origin;
            var rpE: Entity = null;
            var targetX: Null<Float> = this.target.x;
            var targetY: Null<Float> = this.target.y;
            var value20: Float;
            if (rpE != null) {
                var x4: Float = origin2.x;
                var y4: Float = origin2.y;
                var value21: Float = (rpE.cx + rpE.xr) * 24.0;
                var value22: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                value20 = Math.sqrt((value21 - x4) * (value21 - x4) + (value22 - y4) * (value22 - y4));
            } else {
                var x5: Float = origin2.x;
                var y5: Float = origin2.y;
                var targetX3: Float = cast(targetX, Float);
                var targetY3: Float = cast(targetY, Float);
                value20 = Math.sqrt((x5 - targetX3) * (x5 - targetX3) + (y5 - targetY3) * (y5 - targetY3));
            }
            var value23: Float = value19 / value20;
            if ((value23 < 0.0 ? 0.0 : (value23 > 1.0 ? 1.0 : value23)) >= 0.95) {
                this.disableFakePhysics();
            } else {
                var a: Float = Math.atan2(this.target.y - (this.cy + this.yr) * 24.0, this.target.x - (this.cx + this.xr) * 24.0);
                var value24: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
                var value25: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
                var rpSecond = value25;
                var value26: Float = value24;
                while (value26 < -3.141592653589793) {
                    value26 += 6.283185307179586;
                }
                while (value26 > 3.141592653589793) {
                    value26 -= 6.283185307179586;
                }
                var rpFirst = value26;
                var rpSecond3: Float = rpSecond;
                while (rpSecond3 < -3.141592653589793) {
                    rpSecond3 += 6.283185307179586;
                }
                while (rpSecond3 > 3.141592653589793) {
                    rpSecond3 -= 6.283185307179586;
                }
                var value27: Float = rpFirst - rpSecond3;
                while (value27 < -3.141592653589793) {
                    value27 += 6.283185307179586;
                }
                while (value27 > 3.141592653589793) {
                    value27 -= 6.283185307179586;
                }
                var value28: Float = (value27 < 0.0 ? -value27 : value27);
                var origin5: tool.FPoint = this.origin;
                var rpE: Entity = null;
                var value29: Null<Float> = (this.cx + this.xr) * 24.0;
                var value30: Null<Float> = (this.cy + this.yr) * 24.0;
                var value31: Float;
                if (rpE != null) {
                    var x6: Float = origin5.x;
                    var y6: Float = origin5.y;
                    var value33: Float = (rpE.cx + rpE.xr) * 24.0;
                    var value34: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                    value31 = Math.sqrt((value33 - x6) * (value33 - x6) + (value34 - y6) * (value34 - y6));
                } else {
                    var x7: Float = origin5.x;
                    var y7: Float = origin5.y;
                    var value35: Float = cast(value29, Float);
                    var value36: Float = cast(value30, Float);
                    value31 = Math.sqrt((x7 - value35) * (x7 - value35) + (y7 - value36) * (y7 - value36));
                }
                var value37: Float = value31 * Math.cos(value28);
                var origin3: tool.FPoint = this.origin;
                var rpE: Entity = null;
                var targetX2: Null<Float> = this.target.x;
                var targetY2: Null<Float> = this.target.y;
                var value38: Float;
                if (rpE != null) {
                    var x8: Float = origin3.x;
                    var y8: Float = origin3.y;
                    var value39: Float = (rpE.cx + rpE.xr) * 24.0;
                    var value40: Float = (rpE.cy + rpE.yr) * 24.0 - rpE.hei * 0.5;
                    value38 = Math.sqrt((value39 - x8) * (value39 - x8) + (value40 - y8) * (value40 - y8));
                } else {
                    var x9: Float = origin3.x;
                    var y9: Float = origin3.y;
                    var targetX2_2: Float = cast(targetX2, Float);
                    var targetY2_2: Float = cast(targetY2, Float);
                    value38 = Math.sqrt((x9 - targetX2_2) * (x9 - targetX2_2) + (y9 - targetY2_2) * (y9 - targetY2_2));
                }
                var value41: Float = value37 / value38;
                var r: Float = (value41 < 0.0 ? 0.0 : (value41 > 1.0 ? 1.0 : value41));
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
            var flag: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag) {
                this.dx *= this.frict;
            }
        }
        var hasColl: Bool;
        if (!this.cd.fastCheck.exists(367001600) && !this.useFakePhysics) {
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            hasColl = levelMap5.hasColl(cx3, cy2);
        } else {
            hasColl = false;
        }
        if (hasColl && this.dx + this.bdx <= 0.0 && this.dy + this.bdy <= 0.0) {
            super.destroy();
        }
        this.onFixedUpdate();
        var flag2: Bool;
        if (this.isAboutToExplode()) {
            flag2 = !this.cd._hasSetF(975175680, 0.1 * this.cd.baseFps, false);
        } else {
            flag2 = false;
        }
        if (flag2) {
            super.colorBlink(cast(this.color, Int), null, null);
        }
        var flag3: Bool;
        if (this.isAboutToExplode()) {
            flag3 = !this.cd._hasSetF(977272832, 99999.0 * this.cd.baseFps, false);
        } else {
            flag3 = false;
        }
        if (flag3) {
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
            var level2: pr.Level = self._level;
            var value42: Float = 0.7 + Math.random() * 0.5;
            var value32: Float = (self.brutalityTier + self.survivalTier + self.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value42 * cast(get7.props.aoeDuration, Float), 90, cast(get7.props.duration, Float), Const.scaleHeroValueToTier(get7.props.dps, Std.int(value32)) * self.dmgMul, null);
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
                var propsPower2: Float;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(propsPower);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float> = propsPower;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    propsPower2 = trR0_var15[0];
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
                                    propsPower2 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    propsPower2 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        propsPower2 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        propsPower2 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var n4: Int = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero = pr.Game.ME.hero;
            for (rpI in 0...n4) {
                    var create: en.mob.S_HeroChicken = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(get8.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
