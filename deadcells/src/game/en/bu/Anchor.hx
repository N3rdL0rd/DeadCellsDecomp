// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Anchor extends en.Bullet {
    public static var __eclids: Array<Int> = [18266, 1428, 38538];

    public var trailColor1: Int;
    public var trailColor2: Int;
    public var useFakePhysics: Bool;
    public var origin: tool.FPoint;
    public var baseSpd: Float;
    public var target: tool.FPoint;
    public var curvePow: Float = 1.0;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;
    public var owner: Entity;
    public var firstHit: Bool;
    public var hasBeenBlocked: Bool;
    public var hasBeenCountered: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, spd: Float, cxTarget: Int, cyTarget: Int, innerColor: Int, outerColor: Int, customSfxName: String) {
        var customSfx: hxd.res.Sound = cast null;
        super(from, atk, 0.0, cast 0, null);
        this.dx = 0.0;
        this.dy = 0.0;
        this.radius = 12.0;
        if (customSfxName != null && customSfxName.length > 0) {
            try {
                customSfx = hxd.Res.load(customSfxName).toSound();
                this.blockSound = customSfx;
                this.hitSound = customSfx;
            } catch (var17:Dynamic) {
                this.hitSound = this.blockSound = null;
            }
        }
        this.glowInnerColor = innerColor;
        this.glowOuterColor = outerColor;
        this.initThrowUsingFakePhysics(cxTarget, cyTarget, spd);
        this.pierceCount += 99;
        this.ignoreOneWays = true;
        this.ignoreWalls = true;
        this.firstHit = true;
        this.hasBeenBlocked = false;
        this.hasBeenCountered = false;
        this.noCounterBullet = true;
        this.owner = from;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr.set(assetsGameElements, "AnchorWeapon");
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
        this.onBlock = (byEnt) -> {};
        var any: Bool = false;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 22099) : Array<en.inter.BreakableOneWay>)) {
            if (e.cy == this.cy + 1 && e.cx <= this.cx && e.cx + e.cwid >= this.cx) {
                any = true;
                e.kill();
            }
        }
        if (any) {
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEventAt((cast loader.loadCache("sfx/enm/enm_anchorguy_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            return;
        }
        super.onTouchGround();
        this.onTouchGroundCallback();
        if (!this.ammoDropped) {
            var anchorAmmo: en.bu.AnchorAmmo = this.createAnchorAmmo();
            anchorAmmo.stickInWall(this);
            this.initAnchorAmmo(anchorAmmo);
        }
        super.destroy();
    }

    public function createAnchorAmmo(): en.bu.AnchorAmmo {
        var e: en.bu.AnchorAmmo = new en.bu.AnchorAmmo(this._level, this.cx, this.cy, this.parent, this.glowInnerColor, this.glowOuterColor);
        e.init();
        this.ammoDropped = true;
        return e;
    }

    public function initAnchorAmmo(a: en.bu.AnchorAmmo): Void {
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
        this.useFakePhysics = true;
        this.origin = new tool.FPoint(this.ox, this.oy);
        this.target = new tool.FPoint((cx + 0.5) * 24.0, (cy + 0.5) * 24.0);
        var dir: Int = ((cx < Std.int(this.target.x / 24.0) ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
        this.gravity = 0.065 * 0.8;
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
        var value2: Null<Float> = (this.cx + this.xr) * 24.0;
        var value3: Null<Float> = (this.cy + this.yr) * 24.0;
        var value4: Float;
        if (null != null) {
            var x2: Float = origin3.x;
            var y2: Float = origin3.y;
            var value5: Float = (null.cx + null.xr) * 24.0;
            var value6: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            value4 = Math.sqrt((value5 - x2) * (value5 - x2) + (value6 - y2) * (value6 - y2));
        } else {
            var x3: Float = origin3.x;
            var y3: Float = origin3.y;
            var value7: Float = cast(value2, Float);
            var value8: Float = cast(value3, Float);
            value4 = Math.sqrt((x3 - value7) * (x3 - value7) + (y3 - value8) * (y3 - value8));
        }
        var d: Float = value4 * Math.cos(a);
        var origin2: tool.FPoint = this.origin;
        var targetX: Null<Float> = this.target.x;
        var targetY: Null<Float> = this.target.y;
        var value9: Float;
        if (null != null) {
            var x4: Float = origin2.x;
            var y4: Float = origin2.y;
            var value10: Float = (null.cx + null.xr) * 24.0;
            var value11: Float = (null.cy + null.yr) * 24.0 - null.hei * 0.5;
            value9 = Math.sqrt((value10 - x4) * (value10 - x4) + (value11 - y4) * (value11 - y4));
        } else {
            var x5: Float = origin2.x;
            var y5: Float = origin2.y;
            var targetX2: Float = cast(targetX, Float);
            var targetY2: Float = cast(targetY, Float);
            value9 = Math.sqrt((x5 - targetX2) * (x5 - targetX2) + (y5 - targetY2) * (y5 - targetY2));
        }
        var value12: Float = d / value9;
        if (value12 < 0.0) {
            return 0.0;
        }
        return (value12 > 1.0 ? 1.0 : value12);
    }

    public override function _isOutOfGame(): Bool {
        if (this.owner.isOutOfGame) {
            return super._isOutOfGame();
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.useFakePhysics) {
            var flag: Bool;
            if (!(this.getProgress() >= 0.95)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                if (levelMap.hasColl(cx2, n)) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int;
                    cx3 = this.cx;
                    var n2: Int;
                    n2 = this.cy + 1;
                    var flag2: Bool;
                    if (cx3 >= 0 && cx3 < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) {
                        if (levelMap2.collisions[cx3 + n2 * levelMap2.wid] & 8 != 0) {
                            if (levelMap2.hasColl(cx3, n2 + 1)) {
                                flag2 = cx3 >= 0 && cx3 < levelMap2.wid && n2 - 1 >= 0 && n2 - 1 < levelMap2.hei && levelMap2.collisions[cx3 + (n2 - 1) * levelMap2.wid] & 512 != 0;
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                    flag = !flag2;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
            var flag3: Bool;
            if (!flag) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var n3: Int;
                n3 = this.cx + this.dir;
                var cy2: Int;
                cy2 = this.cy;
                if (levelMap3.hasColl(n3, cy2)) {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var n4: Int;
                    n4 = this.cx + this.dir;
                    var cy3: Int;
                    cy3 = this.cy;
                    var flag4: Bool;
                    if (n4 >= 0 && n4 < levelMap4.wid && cy3 >= 0 && cy3 < levelMap4.hei) {
                        if (levelMap4.collisions[n4 + cy3 * levelMap4.wid] & 8 != 0) {
                            if (levelMap4.hasColl(n4, cy3 + 1)) {
                                flag4 = n4 >= 0 && n4 < levelMap4.wid && cy3 - 1 >= 0 && cy3 - 1 < levelMap4.hei && levelMap4.collisions[n4 + (cy3 - 1) * levelMap4.wid] & 512 != 0;
                            } else {
                                flag4 = true;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = false;
                    }
                    flag3 = !flag4;
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            if (flag3) {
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

    public override function onTouchValidTarget(e: Entity): Void {
        var cd2: tool.Cooldown = this.cd;
        var n: Int = 956301312 | (e.__uid & 2097151);
        cd2._setF(n, this.hitFrequency * this.cd.baseFps, false);
        if (this.hasBeenBlocked) {
            return;
        }
        this.beforeHit(e, this.atk);
        if (this.atk != null && !this.atk.hasNoBaseDamage()) {
            tool.atk.AttackUtils.hit(this.atk, e);
        }
        this.onBulletHit(e, this.atk);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, super.getTailColor(), 96.0, this.hitLightIntensity, null, null);
        if (this.atk != null && this.atk.hitResult == HitResult.Block) {
            this.block(true);
        } else {
            if (this.atk != null && this.atk.hitResult != HitResult.Miss) {
                super.playHitSound();
            }
        }
    }

    public override function block(byEntity: Bool): Void {
        if (this.destroyed || this.cd.fastCheck.exists(375390208)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(375390208, 99999.0 * this.cd.baseFps, false);
        super.playBlockSound();
        this.hasBeenBlocked = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Anchor.__eclids;
    }

    public dynamic function onTouchGroundCallback(): Void {
    }

    public override dynamic function onCountered(): Void {
        if (this.hasBeenCountered) {
            return;
        }
        var hero: en.Hero = pr.Game.ME.hero;
        var targetX: Float = this.cx + hero.dir * (6.0 + Math.random() * 2.0);
        var targetY: Int = this.cy;
        this.dx = 0.0;
        this.dy = 0.0;
        this.curvePow = 1.0;
        super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.initThrowUsingFakePhysics(targetX, targetY, this.baseSpd);
        this.hasBeenBlocked = true;
        this.hasBeenCountered = true;
    }
}
