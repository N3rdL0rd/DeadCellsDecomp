// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class Stuff extends en.Bullet {
    public static var __eclids: Array<Int> = [7617, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Stuff);

    public var rotationSpeed: Float;
    public var color: Int;
    public var ang: Float;
    public var stunTime: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int, stunTime: Float) {
        this.stunTime = 0.0;
        this.ang = 0.0;
        this.rotationSpeed = 0.0;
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
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var17: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var66: LibGroup;
        var var22: FrameData;
        var spr3: HSprite;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var136: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var141: LibGroup;
        var var144: FrameData;
        var spr4: HSprite;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var221: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var226: LibGroup;
        var var229: FrameData;
        var spr5: HSprite;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName8: String;
        var var306: LibGroup;
        var lib9: SpriteLib;
        var groupName9: String;
        var var311: LibGroup;
        var var314: FrameData;
        var spr6: HSprite;
        var pivot6: SpritePivot;
        var lib10: SpriteLib;
        var groupName10: String;
        var var391: LibGroup;
        var lib11: SpriteLib;
        var groupName11: String;
        var var396: LibGroup;
        var var399: FrameData;
        var spr7: HSprite;
        var pivot7: SpritePivot;
        var lib12: SpriteLib;
        var groupName12: String;
        var var476: LibGroup;
        var lib13: SpriteLib;
        var groupName13: String;
        var var481: LibGroup;
        var var484: FrameData;
        var spr8: HSprite;
        var pivot8: SpritePivot;
        var lib14: SpriteLib;
        var groupName14: String;
        var var561: LibGroup;
        var lib15: SpriteLib;
        var groupName15: String;
        var var566: LibGroup;
        var var569: FrameData;
        var spr9: HSprite;
        var pivot9: SpritePivot;
        var lib16: SpriteLib;
        var groupName16: String;
        var var646: LibGroup;
        var lib17: SpriteLib;
        var groupName17: String;
        var var651: LibGroup;
        var var654: FrameData;
        var spr10: HSprite;
        var pivot10: SpritePivot;
        var lib18: SpriteLib;
        var groupName18: String;
        var var731: LibGroup;
        var lib19: SpriteLib;
        var groupName19: String;
        var var736: LibGroup;
        var var739: FrameData;
        var spr11: HSprite;
        var pivot11: SpritePivot;
        var lib20: SpriteLib;
        var groupName20: String;
        var var816: LibGroup;
        var lib21: SpriteLib;
        var groupName21: String;
        var var821: LibGroup;
        var var824: FrameData;
        super.initGfx();
        var randP: Int = Std.random(3);
        if (Std.random(101) == 1) {
            var spr2: HSprite = this.spr;
                        spr2.set(null, "thrown_items_gun");
        } else {
            var propsBiomeType: Int = this._level.map.infos.props.biomeType;
            switch (propsBiomeType) {
                case 1:
                    switch (randP) {
                        case 0:
                            spr7 = this.spr;
                                                        spr7.set(null, "thrown_items_statue");
                        case 1:
                            spr8 = this.spr;
                                                        spr8.set(null, "thrown_items_knife");
                        default:
                            spr6 = this.spr;
                                                        spr6.set(null, "thrown_items_butcherknife");
                    }
                case 2:
                    switch (randP) {
                        case 0:
                            spr10 = this.spr;
                                                        spr10.set(null, "thrown_items_bottleRed");
                        case 1:
                            spr11 = this.spr;
                                                        spr11.set(null, "thrown_items_bottleGreen");
                        default:
                            spr9 = this.spr;
                                                        spr9.set(null, "thrown_items_molotov");
                    }
                default:
                    switch (randP) {
                        case 0:
                            spr4 = this.spr;
                                                        spr4.set(null, "thrown_items_lamp");
                        case 1:
                            spr5 = this.spr;
                                                        spr5.set(null, "thrown_items_vase");
                        default:
                            spr3 = this.spr;
                                                        spr3.set(null, "thrown_items_lacrymo");
                    }
            }
        }
        var color2: Int = this.color;
        var var35: Null<Float> = cast 2;
        if (var35 == null) {
            var35 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color2, 1.2 * cast(var35, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public function generateOnionSkinBetween(e: Entity, ox: Float, tx: Float, onionDist: Float): Void {
        if (onionDist <= 0.0) {
            return;
        }
        var travDist: Float = 0.0;
        var oDir: Int = (ox - tx > 0.0 ? 1 : -1);
        while (travDist < Math.abs(ox - tx)) {
            var eSpr: HSprite = e.spr;
            var var7: Float;
            var var9: Float;
            var var21: h2d.col.IPoint;
            if (!eSpr.destroyed && eSpr.lib != null && eSpr.groupName != null && eSpr.frameData != null) {
                var frameData2: FrameData = eSpr.frameData;
                eSpr.rawTile.setPosition(frameData2.x, frameData2.y);
                eSpr.rawTile.setSize(frameData2.wid, frameData2.hei);
                var7 = frameData2.realX;
                var9 = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                var21 = new h2d.col.IPoint();
                var pivot2: SpritePivot = eSpr.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    var21.x = -Std.int(eSpr.pivot.coordX + var7);
                    var21.y = -Std.int(eSpr.pivot.coordY + var9);
                } else {
                    if (!eSpr.pivot.isUndefined && eSpr.pivot.usingFactor) {
                        var21.x = -Std.int(realWid2 * eSpr.pivot.centerFactorX + var7);
                        var21.y = -Std.int(realHei2 * eSpr.pivot.centerFactorY + var9);
                    }
                }
            } else {
                var7 = eSpr.rawTile.width;
                var9 = eSpr.rawTile.height;
                var21 = new h2d.col.IPoint();
                var pivot3: SpritePivot = eSpr.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    var21.x = -Std.int(eSpr.pivot.coordX);
                    var21.y = -Std.int(eSpr.pivot.coordY);
                } else {
                    if (!eSpr.pivot.isUndefined && eSpr.pivot.usingFactor) {
                        var21.x = -Std.int(var7 * eSpr.pivot.centerFactorX);
                        var21.y = -Std.int(var9 * eSpr.pivot.centerFactorY);
                    }
                }
            }
            eSpr.rawTile.dx = var21.x;
            eSpr.rawTile.dy = var21.y;
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, eSpr.rawTile.clone(), 11141323, 0.7, 0.3, true, true, 0.7);
            var parent2: Entity = this.parent;
            var var100: Int = (e == null ? parent2.dir : ((e.cx + e.xr) * 24.0 < (parent2.cx + parent2.xr) * 24.0 ? -1 : 1));
            o.dx = var100;
            o.posChanged = true;
            o.x = ox + (oDir == 1 ? travDist : -travDist);
            o.posChanged = true;
            o.y = (e.cy + e.yr) * 24.0;
            o.onKill = function() {
        o.posChanged = true;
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
        var spr2: HSprite = this.spr;
        var var26: Float = spr2.rotation + this.rotationSpeed * super.get_tmod();
        spr2.posChanged = true;
        spr2.rotation = var26;
        if (!this.cd._hasSetF(1369440256, 0.015 * this.cd.baseFps, false)) {
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 16777215, 0.6, 0.15);
            o.posChanged = true;
            o.rotation = this.spr.rotation;
            o.onKill = function() {
        o.posChanged = true;
        o.rotation = 0.0;
    };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Stuff.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Stuff.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.rotationSpeed = 0.0;
        this.ang = 0.0;
        this.stunTime = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
        var var54: Int;
        var parent5: Entity;
        var eCx: Int;
        var var29: Int;
        var var80: Int;
        var parent6: Entity;
        var var91: Float;
        var var97: Int;
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            this._level.viewport.shakeS(3.0, 3.0, 0.5);
            var parent2: Entity = this.parent;
            var parent3: Entity = this.parent;
            var parent4: Entity = this.parent;
            var fx2: Fx = this._level.fx;
            var var9: Float = (parent2.cx + parent2.xr) * 24.0;
            var var53: Float = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5;
            if (e == null) {
                var54 = parent4.dir;
            } else {
                var54 = ((e.cx + e.xr) * 24.0 < (parent4.cx + parent4.xr) * 24.0 ? -1 : 1);
            }
            fx2.katanaZeroHitLine(var9, var53, var54, this.ang);
            var var19: en.Mob = (cast e : en.Mob);
            if (var19._infos == null) {
                var19._infos = Data.mob.byId.get(var19.type);
            }
            var9 = cast(var19._infos.props.bumpResistance, Float);
            if (!(var9 >= 1.0)) {
                parent5 = this.parent;
                eCx = e.cx;
                if (e == null) {
                    var29 = parent5.dir;
                } else {
                    var29 = ((e.cx + e.xr) * 24.0 < (parent5.cx + parent5.xr) * 24.0 ? -1 : 1);
                }
                var80 = eCx + var29;
                var9 = e.xr;
                e.safeTpTo(var80, e.cy, var9, e.yr, false);
                parent6 = this.parent;
                if (e.spr != null) {
                    var9 = e.spr.x;
                } else {
                    var9 = (e.cx + e.xr) * 24.0;
                }
                if (e.spr != null) {
                    var91 = e.spr.x;
                } else {
                    var91 = (e.cx + e.xr) * 24.0;
                }
                if (e == null) {
                    var97 = parent6.dir;
                } else {
                    var97 = ((e.cx + e.xr) * 24.0 < (parent6.cx + parent6.xr) * 24.0 ? -1 : 1);
                }
                this.generateOnionSkinBetween(e, var9, var91 + var97 * 3 * 24, 10.0);
            }
            e.setAffectS(8, this.stunTime);
            Splatter.directionalLarge(this._level, (e.cx + e.xr) * 24.0 + Math.random() * 10.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (-10.0 + Math.random() * 20.0), this.ang, 100.0 + Math.random() * 100.0);
            this._level.freezeEntities(0.15, null, [en.Hero], true);
        }
    }
}
