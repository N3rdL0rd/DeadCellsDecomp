// This file has been completely decompiled.
package en.bu;

import achievements.EAchievement;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class Shark extends en.Bullet {
    public static var __eclids: Array<Int> = [12189, 1428, 38538];

    public var hasPierced: Bool;
    public var sharknadoed: Bool = false;
    public var forceRetrieveAmmo: Bool = false;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        super(from, atk, ang, spd, null);
        this.radius = 6.0;
        this.hasGravity = true;
        this.gravity = Const.value0("Gravity") * 0.85;
        this.endGravity = this.gravity * 1.3;
        this.hasPierced = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Shark_Weapon_Thrown.atlas");
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        super.initSprite(lib, "thrown", 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Shark_Weapon_Thrown0_n));
        this.spr.get_anim().registerStateAnim("thrown", 0, 2.0, null);
    }

    public override function stickAmmoOnVictims(): Bool {
        return super.stickAmmoOnVictims() && this.pierceCount <= 0;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        if (this.sharknadoed) {
            this.forceRetrieveAmmo = true;
            super.attachFakeBulletBounce();
            var flag: Bool;
            if (Std.is(e, en.Mob)) {
                var mob: en.Mob = (cast e : en.Mob);
                flag = mob.infos.genTags.has(Data.Mob_genTags.WorldBoss);
            } else {
                flag = false;
            }
            if (flag) {
                var _atk: tool.atk.AttackData = this.atk;
                var baseDmg: Dynamic;
                baseDmg = _atk.baseDmg;
                var baseDamage: Float = Const.toFloat(baseDmg);
                _atk.overrideBaseDamage(baseDamage / 4.0);
            }
        }
        super.onTouchValidTarget(e);
        this.forceRetrieveAmmo = false;
    }

    public override function hasAmmoToRetrieve(): Bool {
        return (!this.sharknadoed || this.forceRetrieveAmmo) && super.hasAmmoToRetrieve();
    }

    public override function attachFakeBulletBounce(): Void {
        if (!this.sharknadoed) {
            super.attachFakeBulletBounce();
        }
    }

    public override function createAmmoDrop(): en.loot.Ammo {
        var ammo: en.bu.SharkAmmo = new en.bu.SharkAmmo(this._level, this.cx, this.cy, this.itemAmmoRef, this.parent);
        ammo.init();
        this.ammoDropped = true;
        return ammo;
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        a.dir = this.dir;
        a.cx = this.cx;
        a.cy = this.cy;
        a.xr = this.xr;
        a.yr = this.yr;
        a.baseAng = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
        var value: Float = this.sprScaleX + this.sprScaleY;
        a.sprScaleX = a.sprScaleY = value * 0.5;
        a.ang = a.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function spriteUpdate(): Void {
        super.spriteUpdate();
        if (this.dir < 0) {
            var spr: HSprite = this.spr;
            spr.scaleY = -1.0;
        }
    }

    public override function onEnterWater(): Void {
        Achievements.setAchievement(EAchievement.FEAT_SHARK_WATER);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Shark.__eclids;
    }

    public override dynamic function onBulletHit(e: Entity, a: tool.atk.AttackData): Void {
        if ((e.life <= 0 || e.destroyed) && !this.hasPierced) {
            this.pierceCount += 1;
            this.hasPierced = true;
        }
    }
}
