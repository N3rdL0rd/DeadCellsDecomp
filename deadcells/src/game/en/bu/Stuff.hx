// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Stuff extends en.Bullet {
    public static var __eclids: Array<Int> = [7617, 1428, 38538];

    public var rotationSpeed: Float = 0.0;
    public var color: Int;
    public var ang: Float = 0.0;
    public var stunTime: Float = 0.0;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int, stunTime: Float) {
        super(from, atk, ang, spd, null);
        this.ang = ang;
        this.stunTime = stunTime;
        this.color = c;
        this.radius = 6.0;
        this.maxDist = 360.0;
        this.rotationSpeed = (0.1 + Math.random() * 0.01999999999999999) * (Std.random(2) * 2 - 1);
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
    super.initGfx();
    var randP: Int = Std.random(3);
    if (Std.random(101) == 1) {
        this.spr.set(null, "thrown_items_gun");
    } else {
        switch (this._level.map.infos.props.biomeType) {
            case 1:
                switch (randP) {
                    case 0:
                        this.spr.set(null, "thrown_items_statue");
                    case 1:
                        this.spr.set(null, "thrown_items_knife");
                    default:
                        this.spr.set(null, "thrown_items_butcherknife");
                }
            case 2:
                switch (randP) {
                    case 0:
                        this.spr.set(null, "thrown_items_bottleRed");
                    case 1:
                        this.spr.set(null, "thrown_items_bottleGreen");
                    default:
                        this.spr.set(null, "thrown_items_molotov");
                }
            default:
                switch (randP) {
                    case 0:
                        this.spr.set(null, "thrown_items_lamp");
                    case 1:
                        this.spr.set(null, "thrown_items_vase");
                    default:
                        this.spr.set(null, "thrown_items_lacrymo");
                }
        }
    }
    var color: Int = this.color;
    var value: Null<Float> = cast 2;
    if (value == null) {
        value = 1.0;
    }
    super.removeAllLights(true);
    super.createLight(color, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
}

    public function generateOnionSkinBetween(e: Entity, ox: Float, tx: Float, onionDist: Float): Void {
        if (onionDist <= 0.0) {
            return;
        }
        var travDist: Float = 0.0;
        var oDir: Int = (ox - tx > 0.0 ? 1 : -1);
        while (travDist < Math.abs(ox - tx)) {
            var eSpr: HSprite = e.spr;
            var iPoint: h2d.col.IPoint;
            if (!eSpr.destroyed && eSpr.lib != null && eSpr.groupName != null && eSpr.frameData != null) {
                var frameData: FrameData = eSpr.frameData;
                eSpr.rawTile.setPosition(frameData.x, frameData.y);
                eSpr.rawTile.setSize(frameData.wid, frameData.hei);
                var realX: Float = frameData.realX;
                var realY: Float = frameData.realY;
                var realWid: Float = frameData.realWid;
                var realHei: Float = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                var pivot2: SpritePivot = eSpr.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    iPoint.x = -Std.int(eSpr.pivot.coordX + realX);
                    iPoint.y = -Std.int(eSpr.pivot.coordY + realY);
                } else {
                    var pivot3: SpritePivot = eSpr.pivot;
                    if (!pivot3.isUndefined && pivot3.usingFactor) {
                        iPoint.x = -Std.int(realWid * eSpr.pivot.centerFactorX + realX);
                        iPoint.y = -Std.int(realHei * eSpr.pivot.centerFactorY + realY);
                    }
                }
            } else {
                var realX: Float = eSpr.rawTile.width;
                var realY: Float = eSpr.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var pivot4: SpritePivot = eSpr.pivot;
                if (!pivot4.isUndefined && !pivot4.usingFactor) {
                    iPoint.x = -Std.int(eSpr.pivot.coordX);
                    iPoint.y = -Std.int(eSpr.pivot.coordY);
                } else {
                    var pivot5: SpritePivot = eSpr.pivot;
                    if (!pivot5.isUndefined && pivot5.usingFactor) {
                        iPoint.x = -Std.int(realX * eSpr.pivot.centerFactorX);
                        iPoint.y = -Std.int(realY * eSpr.pivot.centerFactorY);
                    }
                }
            }
            eSpr.rawTile.dx = iPoint.x;
            eSpr.rawTile.dy = iPoint.y;
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, eSpr.rawTile.clone(), 11141323, 0.7, 0.3, true, true, 0.7);
            var parent: Entity = this.parent;
            o.dx = cast(e == null ? parent.dir : ((parent.cx + parent.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1), Int);
            o.x = ox + (oDir == 1 ? travDist : -travDist);
            o.y = (e.cy + e.yr) * 24.0;
            o.onKill = function() {
                o.rotation = 0.0;
                o.dx = 0.0;
            };
            travDist += onionDist;
        }
    }

    public override function setSpriteTransform(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + this.rotationSpeed * super.get_tmod();
        spr.rotation = rotation;
        if (!this.cd._hasSetF(1369440256, 0.015 * this.cd.baseFps, false)) {
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 16777215, 0.6, 0.15);
            o.rotation = this.spr.rotation;
            o.onKill = function() {
        o.rotation = 0.0;
    };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Stuff.__eclids;
    }

    public override dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            this._level.viewport.shakeS(3.0, 3.0, 0.5);
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            var parent4: Entity = this.parent;
            this._level.fx.katanaZeroHitLine((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5, e == null ? parent4.dir : (parent4.cx + parent4.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1, this.ang);
            var mob: en.Mob = cast e;
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            if (!(cast(mob._infos.props.bumpResistance, Float) >= 1.0)) {
                var parent5: Entity = this.parent;
                e.safeTpTo(e.cx + (e == null ? parent5.dir : (parent5.cx + parent5.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1), e.cy, e.xr, e.yr, false);
                var parent6: Entity = this.parent;
                this.generateOnionSkinBetween(e, e.spr != null ? e.spr.x : (e.cx + e.xr) * 24.0, (e.spr != null ? e.spr.x : (e.cx + e.xr) * 24.0) + (e == null ? parent6.dir : (parent6.cx + parent6.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1) * 3 * 24, 10.0);
            }
            e.setAffectS(8, this.stunTime);
            Splatter.directionalLarge(this._level, (e.cx + e.xr) * 24.0 + Math.random() * 10.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (-10.0 + Math.random() * 20.0), this.ang, 100.0 + Math.random() * 100.0);
            this._level.freezeEntities(0.15, null, [en.Hero], true);
        }
    }
}
