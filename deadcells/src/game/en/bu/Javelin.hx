// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Javelin extends en.Bullet {
    public static var __eclids: Array<Int> = [40686, 1428, 38538];

    public var trailColor1: Int;
    public var trailColor2: Int;
    public var useFakePhysics: Bool;
    public var origin: tool.FPoint;
    public var baseSpd: Float;
    public var target: tool.FPoint;
    public var curvePow: Float = 1.0;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, spd: Float, cxTarget: Int, cyTarget: Int, innerColor: Int, outerColor: Int, customSfxName: String) {
        var customSfx: hxd.res.Sound;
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
        var spr: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr.set(assetsGameElements, "throwingSpear");
        this.sprScaleX = this.sprScaleY = 1.0;
        super.setGlowColor(this.glowInnerColor, this.glowOuterColor, null, null);
        var value: Null<Float> = 2.0;
        if (value == null) {
            value = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(1161471, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onTouchGround(): Void {
        this.onBlock = function(byEnt: Bool): Void {
        };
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
        var dir: Int = (this.dir >= 0 ? 1 : -1);
        if (a.onDirChange != null && a.dir != dir) {
            a.onDirChange(dir);
        }
        @:bypassAccessor a.dir = dir;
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
        var centerFactorX: Float = 0.7 + Math.random() * 0.10000000000000009;
        var pivot: SpritePivot = aSpr2.pivot;
        pivot.centerFactorX = centerFactorX;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        var value: Float = this.sprScaleX + this.sprScaleY;
        a.sprScaleX = a.sprScaleY = value * 0.5;
        a.ang = a.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
    }

    public function initThrowUsingFakePhysics(cx: Float, cy: Float, spd: Float): Void {
        this.frict = 1.0;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.useFakePhysics = true;
        this.origin = new tool.FPoint(this.ox, this.oy);
        this.target = new tool.FPoint((cx + 0.5) * 24.0, (cy + 0.5) * 24.0);
        var origin: tool.FPoint = this.origin;
        var target: tool.FPoint = this.target;
        var x2: Float = origin.x;
        var y3: Float = origin.y;
        var x3: Float = target.x;
        var y2: Float = target.y;
        var d: Float = Math.sqrt((x2 - x3) * (x2 - x3) + (y3 - y2) * (y3 - y2));
        var value: Float = d / 240.0;
        this.baseSpd = spd * (value < 0.8 ? 0.8 : (value > 1.0 ? 1.0 : value));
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
        this.gravity = Const.value0("Gravity") * 0.8;
    }

    public function getProgress(): Float {
        var oa: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.origin.y, (this.cx + this.xr) * 24.0 - this.origin.x);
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
        var value: Float = oa2 - ta2;
        while (value < -3.141592653589793) {
            value += 6.283185307179586;
        }
        while (value > 3.141592653589793) {
            value -= 6.283185307179586;
        }
        var a: Float = (value < 0.0 ? -value : value);
        var origin3: tool.FPoint = this.origin;
        var xPx: Null<Float> = (this.cx + this.xr) * 24.0;
        var yPx: Null<Float> = (this.cy + this.yr) * 24.0;
        var dist: Float;
        if (null != null) {
            var x2: Float = origin3.x;
            var y2: Float = origin3.y;
            var targetX: Float = (null.cx + null.xr) * 24.0;
            var targetCenterY: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            dist = Math.sqrt((targetX - x2) * (targetX - x2) + (targetCenterY - y2) * (targetCenterY - y2));
        } else {
            var x3: Float = origin3.x;
            var y3: Float = origin3.y;
            var xPx: Float = cast(xPx, Float);
            var yPx: Float = cast(yPx, Float);
            dist = Math.sqrt((x3 - xPx) * (x3 - xPx) + (y3 - yPx) * (y3 - yPx));
        }
        var d: Float = dist * Math.cos(a);
        var origin2: tool.FPoint = this.origin;
        var targetX: Null<Float> = this.target.x;
        var targetY: Null<Float> = this.target.y;
        var dist2: Float;
        if (null != null) {
            var x4: Float = origin2.x;
            var y4: Float = origin2.y;
            var targetX: Float = (null.cx + null.xr) * 24.0;
            var targetCenterY: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            dist2 = Math.sqrt((targetX - x4) * (targetX - x4) + (targetCenterY - y4) * (targetCenterY - y4));
        } else {
            var x5: Float = origin2.x;
            var y5: Float = origin2.y;
            var targetX2: Float = cast(targetX, Float);
            var targetY2: Float = cast(targetY, Float);
            dist2 = Math.sqrt((x5 - targetX2) * (x5 - targetX2) + (y5 - targetY2) * (y5 - targetY2));
        }
        var value12: Float = d / dist2;
        if (value12 < 0.0) {
            return 0.0;
        }
        return (value12 > 1.0 ? 1.0 : value12);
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
}
