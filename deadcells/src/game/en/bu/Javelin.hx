// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Javelin extends en.Bullet {
    public static var __eclids: Array<Int> = [40686, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Javelin);

    public var trailColor1: Int;
    public var trailColor2: Int;
    public var useFakePhysics: Bool;
    public var origin: tool.FPoint;
    public var baseSpd: Float;
    public var target: tool.FPoint;
    public var curvePow: Float;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, spd: Float, cxTarget: Int, cyTarget: Int, innerColor: Int, outerColor: Int, customSfxName: String) {
        var customSfx: hxd.res.Sound;
        this.curvePow = 1.0;
        super(from, atk, 0.0, cast 0, null);
        this.dx = 0.0;
        this.dy = 0.0;
        this.radius = 12.0;
        if (customSfxName != null && customSfxName.length > 0) {
            try {
                customSfx = hxd.Res.load(customSfxName).toSound();
                this.blockSound = customSfx;
                this.hitSound = customSfx;
            } catch (var16:Dynamic) {
                this.hitSound = this.blockSound = null;
            }
        }
        this.glowInnerColor = innerColor;
        this.glowOuterColor = outerColor;
        this.initThrowUsingFakePhysics(cxTarget, cyTarget, spd);
        this.ignoreOneWays = true;
        this.ignoreWalls = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr2.set(assetsGameElements, "throwingSpear");
        this.sprScaleX = this.sprScaleY = 1.0;
        super.setGlowColor(this.glowInnerColor, this.glowOuterColor, null, null);
        var var102: Null<Float> = 2.0;
        if (var102 == null) {
            var102 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(1161471, 1.2 * cast(var102, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onTouchGround(): Void {
        this.onBlock = __anon_21944;
        super.onTouchGround();
        if (!this.ammoDropped) {
            var javelinAmmo: en.bu.JavelinAmmo = this.createJavelinAmmo();
            javelinAmmo.stickInWall(this);
            this.initJavelinAmmo(javelinAmmo);
        }
        super.destroy();
    }

    public function createJavelinAmmo(): en.bu.JavelinAmmo {
        var e: en.bu.JavelinAmmo = new en.bu.JavelinAmmo(this._level, this.cx, this.cy, this.parent, this.glowInnerColor, this.glowOuterColor);
        e.init();
        this.ammoDropped = true;
        return e;
    }

    public function initJavelinAmmo(a: en.bu.JavelinAmmo): Void {
        var var38: Int = (this.dir >= 0 ? 1 : -1);
        if (a.onDirChange != null && a.dir != var38) {
            a.onDirChange(var38);
        }
        a.dir = var38;
        a.cx = this.cx;
        a.cy = this.cy;
        a.xr = this.xr;
        a.yr = this.yr;
        a.baseAng = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
        a.baseAng += (this.dir > 0 ? 1.57 : -1.57);
        var aSpr: HSprite = a.spr;
        var sprLib: SpriteLib = this.spr.lib;
        var sprGroupName: String = this.spr.groupName;
        var sprFrame: Int = this.spr.frame;
                aSpr.set(sprLib, sprGroupName, sprFrame);
        a.spr.pivot.copyFrom(this.spr.pivot);
        var aSpr2: HSprite = a.spr;
        var var137: Float = 0.7 + Math.random() * 0.10000000000000009;
        var pivot3: SpritePivot = aSpr2.pivot;
        pivot3.centerFactorX = var137;
        pivot3.centerFactorY = 0.5;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var var144: Float = this.sprScaleX + this.sprScaleY;
        a.sprScaleX = a.sprScaleY = var144 * 0.5;
        a.ang = a.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
    }

    public function initThrowUsingFakePhysics(cx: Float, cy: Float, spd: Float): Void {
        this.frict = 1.0;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.useFakePhysics = true;
        this.origin = new tool.FPoint(this.ox, this.oy);
        this.target = new tool.FPoint((cx + 0.5) * 24.0, (cy + 0.5) * 24.0);
        var origin2: tool.FPoint = this.origin;
        var target2: tool.FPoint = this.target;
        var x2: Float = origin2.x;
        var y3: Float = origin2.y;
        var x3: Float = target2.x;
        var y2: Float = target2.y;
        var d: Float = Math.sqrt((x2 - x3) * (x2 - x3) + (y3 - y2) * (y3 - y2));
        var var37: Float = d / 240.0;
        this.baseSpd = spd * (var37 < 0.8 ? 0.8 : (var37 > 1.0 ? 1.0 : var37));
        this.curvePow = (d >= 96.0 ? 1.0 : (d >= 48.0 ? 0.4 : 0.1));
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

    public function getProgress(): Float {
        var oa: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
        var ta: Float = Math.atan2(this.target.y - this.origin.y, this.target.x - this.origin.x);
        var var7: Float = oa;
        while (var7 < -3.141592653589793) {
            var7 += 6.283185307179586;
        }
        while (var7 > 3.141592653589793) {
            var7 -= 6.283185307179586;
        }
        var var58: Float = ta;
        while (var58 < -3.141592653589793) {
            var58 += 6.283185307179586;
        }
        while (var58 > 3.141592653589793) {
            var58 -= 6.283185307179586;
        }
        var var64: Float = var7 - var58;
        while (var64 < -3.141592653589793) {
            var64 += 6.283185307179586;
        }
        while (var64 > 3.141592653589793) {
            var64 -= 6.283185307179586;
        }
        var a: Float = (var64 < 0.0 ? -var64 : var64);
        var origin3: tool.FPoint = this.origin;
        var var15: Null<Float> = (this.cx + this.xr) * 24.0;
        var var16: Null<Float> = (this.cy + this.yr) * 24.0;
        var var101: Float;
        if (null != null) {
            var x2: Float = origin3.x;
            var y2: Float = origin3.y;
            var var87: Float = (null.cx + null.xr) * 24.0;
            var var95: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            var101 = Math.sqrt((var87 - x2) * (var87 - x2) + (var95 - y2) * (var95 - y2));
        } else {
            var x3: Float = origin3.x;
            var y3: Float = origin3.y;
            var var104: Float = cast(var15, Float);
            var var105: Float = cast(var16, Float);
            var101 = Math.sqrt((x3 - var104) * (x3 - var104) + (y3 - var105) * (y3 - var105));
        }
        var d: Float = var101 * Math.cos(a);
        var origin2: tool.FPoint = this.origin;
        var targetX: Null<Float> = this.target.x;
        var targetY: Null<Float> = this.target.y;
        var var140: Float;
        if (null != null) {
            var x4: Float = origin2.x;
            var y4: Float = origin2.y;
            var var124: Float = (null.cx + null.xr) * 24.0;
            var var134: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            var140 = Math.sqrt((var124 - x4) * (var124 - x4) + (var134 - y4) * (var134 - y4));
        } else {
            var x5: Float = origin2.x;
            var y5: Float = origin2.y;
            var var143: Float = cast(targetX, Float);
            var var144: Float = cast(targetY, Float);
            var140 = Math.sqrt((x5 - var143) * (x5 - var143) + (y5 - var144) * (y5 - var144));
        }
        var var152: Float = d / var140;
        if (var152 < 0.0) {
            return 0.0;
        }
        return (var152 > 1.0 ? 1.0 : var152);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.useFakePhysics) {
            if (this.getProgress() >= 0.95) {
                this.disableFakePhysics();
            } else {
                var a: Float;
                a = Math.atan2(this.target.y - (this.cy + this.yr) * 24.0, this.target.x - (this.cx + this.xr) * 24.0);
                var r: Float;
                r = this.getProgress();
                var sf: Float;
                sf = 1.0;
                if (this.target.y < this.origin.y - 48.0) {
                    sf *= 0.55 + 0.45 * Math.sin(3.141592653589793 * (0.5 + 0.5 * r));
                }
                var tdt: Float;
                tdt = (this.affects[24].length > 0 ? 0.05 : 1.0);
                this.dx = Math.cos(a) * this.baseSpd * sf * tdt;
                this.dy = (Math.sin(a) * this.baseSpd * sf - this.curvePow * 0.6) * tdt;
                this.curvePow *= Math.pow((r <= 0.7 ? 0.92 : 0.82), tdt);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Javelin.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Javelin.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.curvePow = 1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public static function __anon_21944(byEnt: Bool): Void {
    }
}
