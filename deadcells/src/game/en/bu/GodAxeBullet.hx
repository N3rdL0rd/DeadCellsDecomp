// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import level.LevelAudio.Event;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class GodAxeBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [62817, 1428, 38538];

    public var rot: Float;
    @:s public var rotDir: Int;
    public var weapon: tool.weap.GodAxeWeapon;
    public var retinas: Array<HSprite>;
    public var glowColIn: Int;
    public var glowColOut: Int;

    public function new(from: en.Hero, atk: tool.atk.AttackData, weap: tool.weap.GodAxeWeapon, ang: Float, spd: Float, colIn: Int, colOut: Int) {
        super(from, atk, ang, spd, null);
        this.glowColIn = colIn;
        this.glowColOut = colOut;
        this.radius = 19.200000000000003;
        this.frict = 0.94;
        this.rotDir = from.dir;
        this.weapon = weap;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function playBlockSound(): Void {
        var lAudio: LevelAudio = this._level.lAudio;
        lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventOn((cast loader.loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = this.sprScaleY = 1.0;
        this.spr.set(null, "godAxe");
        this.rot = this.spr.rotation;
        super.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var retinas: Array<HSprite> = ([] : Array<HSprite>);
        retinas[1] = cast null;
        this.retinas = retinas;
        for (i in 0...this.retinas.length) {
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var parent: Dynamic = null;
            var smooth: Null<Bool> = null;
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "godAxeBlur", n);
            if (parent != null) {
                parent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (smooth != null) {
                e.smooth = smooth;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
            this.retinas[i] = e;
            e.alpha = 0.1 + 0.25 * (1.0 - i / (this.retinas.length - 1));
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.retinas) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.retinas) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.retinas = null;
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        super.initAmmo(a);
        var inf: Rows.ItemRow2 = Data.item.byId.get("GodAxe");
        var onlyEnt: Entity = null;
        var flag: Bool;
        if (a.snappedEnt != null) {
            var aSnappedEnt2: Entity = a.snappedEnt;
            flag = aSnappedEnt2.life > 0 && !aSnappedEnt2.destroyed;
        } else {
            flag = false;
        }
        var diminishingFactor: Float = (flag && (onlyEnt == null || a.snappedEnt == onlyEnt) ? a.snappedEnt.getDiminishingFactor(15, 3, cast(inf.props.uses, Int), null) : 1.0);
        var rootFactor: Float = diminishingFactor;
        a.sprScaleX = this.sprScaleX;
        var dir: Float = this.dir;
        var sprScaleY2: Float = this.sprScaleY;
        a.sprScaleY = dir * sprScaleY2;
        a.baseAng += this.dir * 0.25;
        a.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var sprPivot: SpritePivot = a.spr.pivot;
        sprPivot.centerFactorX = 0.68;
        sprPivot.centerFactorY = 0.2;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var lockEnt: Entity = null;
        var flag2: Bool;
        if (a.snappedEnt != null) {
            var aSnappedEnt3: Entity = a.snappedEnt;
            flag2 = aSnappedEnt3.life > 0 && !aSnappedEnt3.destroyed;
        } else {
            flag2 = false;
        }
        var aCd2: tool.Cooldown;
        if (flag2 && (lockEnt == null || a.snappedEnt == lockEnt)) {
            var flag3: Bool;
            if (a.snappedEnt != null) {
                var aSnappedEnt4: Entity;
                aSnappedEnt4 = a.snappedEnt;
                flag3 = aSnappedEnt4.life > 0 && !aSnappedEnt4.destroyed;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3 && Std.is(a.snappedEnt, en.Mob)) {
                var aSnappedEnt: en.Mob;
                aSnappedEnt = (cast a.snappedEnt : en.Mob);
                if (aSnappedEnt._infos == null) {
                    aSnappedEnt._infos = Data.mob.byId.get(aSnappedEnt.type);
                }
                flag4 = aSnappedEnt._infos.genTags & 1 << (2 : Int) != 0 || (cast a.snappedEnt : en.Mob).elite;
            } else {
                flag4 = false;
            }
            if (flag4) {
                aCd2 = a.cd;
                aCd2._setF(958398464, cast(inf.props.limit, Float) * a.cd.baseFps, false);
            }
            a.lockFor((this.cd.fastCheck.exists(1512046592) ? 1.5 : 99999.0));
        } else {
            a.unlock();
        }
        a.doCustomFx = function() {
        var flag5: Bool;
        if (!a.magneting && !a._level.game.hasCinematic()) {
            var fx2: Fx = a._level.fx;
            var aCd: tool.Cooldown = a.cd;
            var sprScaleY2: Float = 0.33 * a.cd.baseFps;
            if (aCd.fastCheck.exists(1514143744)) {
                flag5 = true;
            } else {
                aCd._setF(1514143744, sprScaleY2, false);
                flag5 = false;
            }
            fx2.axeShine(a, 16746547, !flag5);
        }
    };
        a.beforeFallFromEntity = () -> {
        if (a.snappedEnt != null && this.weapon != null) {
            var weapon: tool.weap.GodAxeWeapon = this.weapon;
            if (!weapon.destroyed) {
                this.weapon.recallDamage(a.snappedEnt);
            }
        }
        return;
    };
        a.doCustomUpdate = () -> {
        var tickEnt: Entity = null;
        var aCd2: Bool;
        if (a.snappedEnt != null) {
            var snappedEnt: Entity = a.snappedEnt;
            aCd2 = snappedEnt.life > 0 && !snappedEnt.destroyed;
        } else {
            aCd2 = false;
        }
        var flag6: Bool = aCd2 && (tickEnt == null || a.snappedEnt == tickEnt) && !a.cd._hasSetF(1516240896, cast(inf.props.tick, Float) * a.cd.baseFps, false);
        if (flag6) {
            a.snappedEnt._level.fx.roots(a.snappedEnt, cast(inf.props.aoeDuration, Float), cast(inf.props.color, Int), false);
            a.snappedEnt.setAffectS(15, cast(inf.props.aoeDuration, Float) * rootFactor);
        }
        return;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
        this.rot += 0.45 * this.rotDir * super.get_tmod();
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var retina: HSprite;
            retina = this.retinas[i];
            retina.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            retina.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var retina2: HSprite;
            retina2 = this.retinas[i];
            retina2.rotation = this.rot - 2.2 * (i + 1) / this.retinas.length * this.rotDir;
            var retina3: HSprite;
            retina3 = this.retinas[i];
            retina3.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
            var retina4: HSprite;
            retina4 = this.retinas[i];
            retina4.scaleY = (this.sprScaleX + this.sprScaleY) * 0.5;
        }
        var spr3: HSprite = this.spr;
        spr3.rotation = this.rot;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.GodAxeBullet.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 6507316, 6451334);
    }
}
