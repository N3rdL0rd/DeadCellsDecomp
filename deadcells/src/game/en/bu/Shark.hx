// This file has been completely decompiled.
package en.bu;

import achievements.EAchievement;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class Shark extends en.Bullet {
    public static var __eclids: Array<Int> = [12189, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Shark);

    public var hasPierced: Bool;
    public var sharknadoed: Bool;
    public var forceRetrieveAmmo: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        this.forceRetrieveAmmo = false;
        this.sharknadoed = false;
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
        var var6: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "thrown", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Shark_Weapon_Thrown0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("thrown", 0, 2.0, null);
    }

    public override function stickAmmoOnVictims(): Bool {
        return super.stickAmmoOnVictims() && this.pierceCount <= 0;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        if (this.sharknadoed) {
            this.forceRetrieveAmmo = true;
            super.attachFakeBulletBounce();
            var var12: Bool;
            if (Std.is(e, en.Mob)) {
                var var5: en.Mob;
                var5 = (cast e : en.Mob);
                if (var5._infos == null) {
                    var5._infos = Data.mob.byId.get(var5.type);
                }
                var12 = var5._infos.genTags & 1 << 2 != 0;
            } else {
                var12 = false;
            }
            if (var12) {
                var _atk: tool.atk.AttackData;
                _atk = this.atk;
                var baseDmg2: Dynamic;
                baseDmg2 = _atk.baseDmg;
                var baseDamage: Float;
                if (baseDmg2 == null) {
                    baseDamage = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(baseDmg2);
                    switch (typeof2) {
                        case TInt, TFloat:
                            baseDamage = cast(baseDmg2, Float);
                        case TBool:
                            baseDamage = (cast(baseDmg2, Bool) == true ? 1.0 : 0.0);
                        case TClass(var25):
                            if (var25 != hl.types.ArrayBase) {
                                if (var25 != String) {
                                    baseDamage = 0.0;
                                } else {
                                    var var38: String;
                                    if (baseDmg2 == null) {
                                        var38 = null;
                                    } else {
                                        var38 = Std.string(baseDmg2);
                                    }
                                    baseDamage = cast(Std.parseInt("0x" + var38.substr(1, 999)), Int);
                                }
                            } else {
                                var var28: Array<Float>;
                                var28 = baseDmg2;
                                if (var28.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var63: Float;
                                        var63 = var28[0];
                                        var var31: Float;
                                        if (null == null) {
                                            var31 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var73: Float;
                                            var73 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var73;
                                            var31 = 0.9 + ((Std.int(var73) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var85: Float;
                                        var85 = var63 * var31;
                                        var var98: Float;
                                        if (Type.typeof(var28[0]) == Type.ValueType.TInt) {
                                            var98 = Std.int((var85 > 0.0 ? var85 + 0.5 : (var85 < 0.0 ? var85 - 0.5 : 0.0)));
                                        } else {
                                            var98 = var85;
                                        }
                                        baseDamage = var98;
                                    } else {
                                        baseDamage = var28[0];
                                    }
                                } else {
                                    if (false) {
                                        baseDamage = (var28[0] + var28[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var116: Float;
                                            var116 = var28[0];
                                            baseDamage = var116 + Math.random() * (var28[1] - var116);
                                        } else {
                                            var var132: Float;
                                            var132 = var28[0];
                                            var var140: Float;
                                            var140 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var140;
                                            baseDamage = var132 + ((Std.int(var140) & 1073741823) : Int) % 10007 / 10007.0 * (var28[1] - var132);
                                        }
                                    }
                                }
                            }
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
        var var10: Int = (this.dir >= 0 ? 1 : -1);
        if (a.onDirChange != null && a.dir != var10) {
            a.onDirChange(var10);
        }
        a.dir = var10;
        a.cx = this.cx;
        a.cy = this.cy;
        a.xr = this.xr;
        a.yr = this.yr;
        a.baseAng = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
        var var35: Float = this.sprScaleX + this.sprScaleY;
        a.sprScaleX = a.sprScaleY = var35 * 0.5;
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
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleY = -1.0;
        }
    }

    public override function onEnterWater(): Void {
        Achievements.setAchievement(EAchievement.FEAT_SHARK_WATER);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Shark.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Shark.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.sharknadoed = false;
        this.forceRetrieveAmmo = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override dynamic function onBulletHit(e: Entity, a: tool.atk.AttackData): Void {
        if ((e.life <= 0 || e.destroyed) && !this.hasPierced) {
            this.pierceCount += 1;
            this.hasPierced = true;
        }
    }
}
