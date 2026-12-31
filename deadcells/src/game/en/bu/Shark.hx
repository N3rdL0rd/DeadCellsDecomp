// This file has been completely decompiled.
package en.bu;

import achievements.EAchievement;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        this.gravity = 0.065 * 0.85;
        this.endGravity = this.gravity * 1.3;
        this.hasPierced = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Shark_Weapon_Thrown.atlas");
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "thrown", 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Shark_Weapon_Thrown0_n.png", hxd.res.Image) : hxd.res.Image)));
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
                var mob: en.Mob;
                mob = (cast e : en.Mob);
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag = mob._infos.genTags & 1 << 2 != 0;
            } else {
                flag = false;
            }
            if (flag) {
                var _atk: tool.atk.AttackData;
                _atk = this.atk;
                var baseDmg: Dynamic;
                baseDmg = _atk.baseDmg;
                var rand: libs.Rand;
                rand = null;
                var flag2: Bool;
                flag2 = false;
                var baseDamage: Float;
                if (baseDmg == null) {
                    baseDamage = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(baseDmg);
                    switch (typeof) {
                        case TInt, TFloat:
                            baseDamage = cast(baseDmg, Float);
                        case TBool:
                            baseDamage = (cast(baseDmg, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var baseDmg3: Array<Float>;
                            baseDmg3 = baseDmg;
                            if (baseDmg3.length == 1) {
                                if (flag2 || Cdb.NO_RANDOM) {
                                    baseDamage = baseDmg3[0];
                                } else {
                                    var baseDmg4: Float = baseDmg3[0];
                                    var value: Float;
                                    if (rand == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value2: Float = baseDmg4 * value;
                                    baseDamage = (Type.typeof(baseDmg3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                }
                            } else {
                                if (flag2) {
                                    baseDamage = (baseDmg3[0] + baseDmg3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var baseDmg5: Float = baseDmg3[0];
                                        var baseDmg6: Float = baseDmg3[1];
                                        baseDamage = baseDmg5 + Math.random() * (baseDmg6 - baseDmg5);
                                    } else {
                                        var baseDmg7: Float = baseDmg3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        baseDamage = baseDmg7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (baseDmg3[1] - baseDmg7);
                                    }
                                }
                            }
                        case TClass(String):
                            baseDamage = cast(Std.parseInt("0x" + (baseDmg == null ? null : Std.string(baseDmg)).substr(1, 999)), Int);
                        default:
                            baseDamage = 0.0;
                    }
                }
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
