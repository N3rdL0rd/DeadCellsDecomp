// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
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
        var value: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        a.sprScaleX = a.sprScaleY = value * 0.8;
        a.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var duration: Float = (this.cd.has("instantReturn") ? 0.5 : cast((cast Data.item.byId.get("ThrowingSpear") : Rows.ItemRow2).props.duration, Float));
        a.lockFor(duration);
        a.allowManualRecovery = true;
        a.cd.setS("manualFx", 0.2, false);
        a.doCustomFx = function() {
        var fx2: Fx = a._level.fx;
        var x: Float = (a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0);
        var y: Float = (a.spr != null ? a.spr.y : (a.cy + a.yr) * 24.0);
        var ang: Float = a.spr.rotation + 3.14;
        var aCd: tool.Cooldown = a.cd;
        var frames: Float = 0.33 * a.cd.baseFps;
        var flag: Bool;
        if (aCd.has("blink")) {
            flag = true;
        } else {
            aCd.setF("blink", frames, false);
            flag = false;
        }
        fx2.spearShine(x, y, ang, 40.0, 5728667, !flag);
    };
        a.onManualPickUp = () -> {
        var fx2: Fx = this._level.fx;
        fx2.pickUpSpear((a.spr != null ? a.spr.x : (a.cx + a.xr) * 24.0), (a.spr != null ? a.spr.y : (a.cy + a.yr) * 24.0), a.spr.rotation + 3.14, 40.0, 5728667);
        a._level.lAudio.playEventAt(hxd.Res.sfx.inter.pick_spear, (a.cx + a.xr) * 24.0, (a.cy + a.yr) * 24.0 - a.hei * 0.5, null, null, null);
        return;
    };
        a.doCustomUpdate = () -> {
        var levelMap2: LevelMap;
        var levelMap: LevelMap;
        var hasColl: Bool;
        var fastSpot: SpotFlags;
        var hasColl2: Bool;
        var fastSpot2: SpotFlags;
        var flag4: Bool;
        var fastSpot3: SpotFlags;
        var flag5: Bool;
        if (!a.magneting) {
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var cx2: Int = a.cx;
            var cy2: Int = a.cy;
            if (levelMap2.hasColl(cx2, cy2)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var idx: Int = a.cx - a.dir + a.cy * levelMap.wid;
                if (idx >= levelMap.fastSpots.length) {
                    hasColl = false;
                } else {
                    fastSpot = levelMap.fastSpots[idx];
                    var spotK: Int = 17;
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { hasColl = true; } else { hasColl = false; }
                }
            } else {
                hasColl = false;
            }
            if (!hasColl) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var cellIdx: Int = a.cx + a.cy * levelMap.wid;
                if (cellIdx >= levelMap.fastSpots.length) {
                    hasColl2 = false;
                } else {
                    fastSpot2 = levelMap.fastSpots[cellIdx];
                    var spotK2: Int = 17;
                    if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { hasColl2 = true; } else { hasColl2 = false; }
                }
            } else {
                hasColl2 = true;
            }
            if (!hasColl2) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var cellIdx: Int = a.cx + a.cy * levelMap.wid;
                if (cellIdx >= levelMap.fastSpots.length) {
                    flag4 = false;
                } else {
                    fastSpot3 = levelMap.fastSpots[cellIdx];
                    var spotK3: Int = 27;
                    if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag5 = true; } else { flag5 = false; }
                    flag4 = flag5;
                }
            } else {
                flag4 = true;
            }
        } else {
            flag4 = false;
        }
        if (flag4) {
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
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        var spr: HSprite = this.spr;
                spr.set(null, "throwingSpear");
        var s: GlowKey = new GlowKey(null);
        (cast this.spr.addShader(s) : GlowKey);
        super.setGlowColor(this.glowColIn, this.glowColOut, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.ThrowingSpearBullet.__eclids;
    }
}
