// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class ThrowingSpearBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [46449, 1428, 38538];

    public var glowColIn: Int;
    public var glowColOut: Int;
    public var ownerHero: en.Hero;
    public var touchedEnnemy: Bool;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, _glowColIn: Int, _glowColOut: Int) {
        super(from, atk, ang, spd, null);
        this.ownerHero = from;
        this.radius = 19.200000000000003;
        this.frict = 0.94;
        this.switchToMagicOnPierce = false;
        this.glowColIn = _glowColIn;
        this.glowColOut = _glowColOut;
        this.touchedEnnemy = false;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function init(): Void {
        super.init();
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        super.initAmmo(a);
        var sprPivot: SpritePivot = a.spr.pivot;
        sprPivot.centerFactorX = 0.88;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var var34: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        a.sprScaleX = a.sprScaleY = var34 * 0.8;
        a.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var var40: Float = (this.cd.fastCheck.exists(1512046592) ? 0.5 : cast((cast Data.item.byId.get("ThrowingSpear") : Rows.ItemRow2).props.duration, Float));
        a.lockFor(var40);
        a.allowManualRecovery = true;
        a.cd._setF(1954545664, 0.2 * a.cd.baseFps, false);
        a.doCustomFx = function() {
        var fx2: Fx = a._level.fx;
        var var4: Float = (a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0);
        var var29: Float = (a.spr != null ? a.spr.y : (a.cy + a.yr) * 24.0);
        var var36: Float = a.spr.rotation + 3.14;
        var aCd: tool.Cooldown = a.cd;
        var var38: Float = 0.33 * a.cd.baseFps;
        var var15: Bool;
        if (aCd.fastCheck.exists(1514143744)) {
            var15 = true;
        } else {
            aCd._setF(1514143744, var38, false);
            var15 = false;
        }
        fx2.spearShine(var4, var29, var36, 40.0, 5728667, !var15);
    };
        a.onManualPickUp = () -> {
        var fx2: Fx = this._level.fx;
        fx2.pickUpSpear((a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0), (a.spr != null ? a.spr.y : (a.cy + a.yr) * 24.0), a.spr.rotation + 3.14, 40.0, 5728667);
        var audioRecv = a._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/pick_spear.wav", hxd.res.Sound) : hxd.res.Sound), (a.cx + a.xr) * 24.0, (a.cy + a.yr) * 24.0 - a.hei * 0.5, null, null, null);
        return;
    };
        a.doCustomUpdate = () -> {
        var var4: LevelMap;
        var var11: LevelMap;
        var var17: Bool;
        var var18: SpotFlags;
        var var21: Bool;
        var var81: SpotFlags;
        var var105: Bool;
        var var108: SpotFlags;
        var var117: Bool;
        if (!a.magneting) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var cx2: Int = a.cx;
            var cy2: Int = a.cy;
            if (var4.hasColl(cx2, cy2)) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var var54: Int = a.cx - a.dir + a.cy * var11.wid;
                if (var54 >= var11.fastSpots.length) {
                    var17 = false;
                } else {
                    var18 = var11.fastSpots[var54];
                    var spotK: Int = 17;
                    if (var18 != null && (spotK > 31 ? var18.high : var18.low) & 1 << spotK != 0) { var17 = true; } else { var17 = false; }
                }
            } else {
                var17 = false;
            }
            if (!var17) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var var76: Int = a.cx + a.cy * var11.wid;
                if (var76 >= var11.fastSpots.length) {
                    var21 = false;
                } else {
                    var81 = var11.fastSpots[var76];
                    var spotK2: Int = 17;
                    if (var81 != null && (spotK2 > 31 ? var81.high : var81.low) & 1 << spotK2 != 0) { var21 = true; } else { var21 = false; }
                }
            } else {
                var21 = true;
            }
            if (!var21) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var var102: Int = a.cx + a.cy * var11.wid;
                if (var102 >= var11.fastSpots.length) {
                    var105 = false;
                } else {
                    var108 = var11.fastSpots[var102];
                    var spotK3: Int = 27;
                    if (var108 != null && (spotK3 > 31 ? var108.high : var108.low) & 1 << spotK3 != 0) { var117 = true; } else { var117 = false; }
                    var105 = var117;
                }
            } else {
                var105 = true;
            }
        } else {
            var105 = false;
        }
        if (var105) {
            a.fallFromEntity(null);
            a.cancelVelocities();
            a.startMagnet(this.ownerHero);
            a.unlock();
        }
        return;
    };
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
                spr2.set(null, "throwingSpear");
        var s: GlowKey = new GlowKey(null);
        (cast this.spr.addShader(s) : GlowKey);
        super.setGlowColor(this.glowColIn, this.glowColOut, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.ThrowingSpearBullet.__eclids;
    }
}
