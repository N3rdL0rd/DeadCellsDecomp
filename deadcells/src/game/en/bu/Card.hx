// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.slib.HSprite;
class Card extends en.Bullet {
    public static var __eclids: Array<Int> = [23390, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Card);

    public var fromWeapon: tool.weap.ThrowingCards;
    public var isGoingBackToHero: Bool;
    public var rotationAng: Float;
    public var shootAng: Float;
    public var spd: Float;
    public var t: Float;
    public var sinSign: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, _isGoingBackToHero: Bool) {
        super(from, atk, ang, spd, null);
        this.radius = 9.600000000000001;
        this.fromWeapon = null;
        this.isGoingBackToHero = _isGoingBackToHero;
        var var18: Float = Math.PI;
        this.rotationAng = Math.random() * var18;
        this.shootAng = ang;
        this.spd = spd;
        this.t = 0.0;
        this.sinSign = Std.random(2) * 2 - 1;
        atk.setTag(2, this.isGoingBackToHero);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.fx, "beheadedCard", 0.5, 0.5, Const.DP_ROOM_MAIN, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function createAmmoDrop(): en.loot.Ammo {
        var ammo: en.bu.CardAmmo;
        var cdInst: tool.Cooldown.CdInst;
        if (this.fromWeapon != null && !this.isGoingBackToHero) {
            ammo = new en.bu.CardAmmo(this._level, this.cx, this.cy, this.itemAmmoRef, this.fromWeapon);
            ammo.init();
            this.ammoDropped = true;
            var ammoCd: tool.Cooldown = ammo.cd;
            var var26: Float = Math.ffloor(99999.0 * ammo.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ammoCd.fastCheck.get(371195904);
            if (get2 == null || var26 >= get2.frames || !false) {
                if (var26 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ammoCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ammoCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var26;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(371195904, var26);
                        ammoCd.fastCheck.set(371195904, cdInst);
                        ammoCd.cdList.push(cdInst);
                    }
                }
            }
        } else {
            return null;
        }
        return ammo;
    }

    public override function shootFromWeapon(w: tool.Cooldown.Weapon, useAmmo: Bool = true, xOff: Float = 0.0, yOff: Float = 0.0): Void {
        super.shootFromWeapon(w, useAmmo, xOff, yOff);
        this.fromWeapon = (cast w : tool.weap.ThrowingCards);
    }

    public override function vanish(): Void {
        super.destroy();
    }

    public override function playBlockSound(): Void {
        var var10: Float;
        var var23: Float;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/hit_fire.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var10 = this.spr.x;
        } else {
            var10 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var10, var23, null, null, null);
    }

    public override function onTouch(e: Entity): Void {
        if (this.isGoingBackToHero && Std.is(e, en.Hero)) {
            this._level.fx.pickUpAmmo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
            super.destroy();
        }
        super.onTouch(e);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.rotationAng += 1.0;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation += this.rotationAng;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        var var16: Float = (this.cx + this.xr) * 24.0;
        var var21: Float = (this.cy + this.yr) * 24.0;
        if ((ox2 - var16) * (ox2 - var16) + (oy2 - var21) * (oy2 - var21) < this.maxDist * this.maxDist && !this.cd.fastCheck.exists(1402994688)) {
            this.t += super.get_tmod();
            this.dx = Math.cos(this.shootAng) * 0.9 * this.spd;
            this.dy = Math.sin(this.shootAng) * 0.9 * this.spd + this.sinSign * 0.15 * Math.cos(this.t / 2.5);
        }
    }

    public override function spriteUpdate(): Void {
        super.spriteUpdate();
        var tmp: Float = Math.cos(Math.PI * this.t / 10.0);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX = tmp;
    }

    public function setShootAngle(newAng: Float): Void {
        this.shootAng = newAng;
        this.isGoingBackToHero = false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Card.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Card.__clid;
    }

    public override dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (Std.is(e, en.mob.boss.Queen) && e.cd.fastCheck.exists(1405091840)) {
            var eCd: tool.Cooldown = e.cd;
            var var23: Float = Math.ffloor(99999.0 * e.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(1407188992);
            if (get2 == null || var23 >= get2.frames || !false) {
                if (var23 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var23;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1407188992, var23);
                        eCd.fastCheck.set(1407188992, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }
}
