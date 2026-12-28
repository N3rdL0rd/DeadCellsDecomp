// This file has been completely decompiled.
package tool.weap.dual;

import level.Platform;

class HardLightSword extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.owner.hasSkin(null, "PrisonerHyperlight") && !this.owner._level.game.user.itemMeta.hasRevealedItem("HyperLightDrifter") && !this.owner._level.game.hero.hasBlueprint("HyperLightDrifter")) {
            this.owner._level.game.user.itemMeta.unlockItem("HyperLightDrifter");
            this.owner._level.game.log.blueprint("HyperLightDrifter", "Enigma", true, false);
            this.owner._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.dust((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 1769435);
            var var28: Null<Float> = 0.3;
            var var29: Null<Float> = 1.5;
            if (var29 == null) {
                var29 = 0.1;
            }
            if (var28 == null) {
                var28 = 0.35;
            }
            this.owner._level.fx.customMask(1769435, cast(var28, Float), 0.04, cast(var29, Float), cast(var29, Float) * 1.5, null);
        }
    }

    public function gainAmmo(): Void {
        var gunWeapon: tool.Cooldown.Weapon = this.owner.weaponsManager.findInMain(tool.weap.dual.HardLight.HardLightGun);
        if (gunWeapon != null) {
            (cast gunWeapon : tool.weap.dual.HardLight.HardLightGun).gainAmmo();
        }
    }

    public function tryAddMark(e: Entity): Void {
        if (e.countAffect(128) < cast(this.itemInf.props.maxNumberOfMarks, Int)) {
            e.setAffectS(128, cast(this.itemInf.props.duration, Float), 0.0);
        }
        var affectsInfoToRemove: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }> = cast e.affects[128];
        if (affectsInfoToRemove == null) {
            return;
        }
        for (paramA in affectsInfoToRemove) {
            var rtReferenceScale: Float = 60.0;
            var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
            itemInfProps = this.itemInf.props;
            var duration5: Null<Float>;
            duration5 = itemInfProps.duration;
            var duration4: Float;
            duration4 = cast(duration5, Float);
            var var33: Float;
            var33 = rtReferenceScale * duration4;
            paramA.t = (var33 < 0.0 ? 0.0 : var33);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.get_cycle() == 2) {
            this.owner._level.viewport.bumpDir(-this.owner.dir, 0.8);
        } else {
            this.owner._level.viewport.bumpDir(-this.owner.dir, 0.5);
        }
        var owner2: en.Hero = this.owner;
        var var45: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var49: Int = (var45 > 0.0 ? 1 : -1);
            var var57: Float = 0.5 + (owner2.dx + owner2.bdx + (var45 < 0.0 ? -var45 : var45)) * 5.0;
            var var59: Float;
            if (owner2.get_pf() == null) {
                var59 = 0.0;
            } else {
                var var63: Float;
                var63 = owner2.cx + owner2.xr;
                var var65: Int;
                if (var49 == -1) {
                    var65 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var65 = pf.left + pf.wid - 1 + 1;
                }
                var var72: Float;
                var72 = var63 - var65;
                var59 = (var72 < 0.0 ? -var72 : var72);
            }
            if (var57 < var59) {
                (cast owner2 : Entity).bump(var45, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var77: tool.Team = owner3._team;
            e = var77.opponentsIterator.reset(var77);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        if (Std.is(e, en.Mob)) {
            if (e.affects[128].length > 0) {
                atk.critMul = cast(this.itemInf.props.power2[e.countAffect(128) - 1], Float);
                atk.setTag(2, true);
            } else {
                atk.critMul = 1.0;
            }
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.gainAmmo();
        }
    }
}

class HardLightGun extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var item2: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var var17: Bool;
        var var15: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var17 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam67):
                    var15 = enumParam67;
                case Active(enumParam68):
                    var15 = enumParam68;
                case Talisman(enumParam69):
                    var15 = enumParam69;
                case BagItem(enumParam70):
                    var15 = enumParam70;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam71):
                    var15 = enumParam71;
                case PreciousLoot(enumParam72):
                    var15 = enumParam72;
                case Meta(enumParam73):
                    var15 = enumParam73;
                case Perk(enumParam74):
                    var15 = enumParam74;
                case Skin(enumParam75):
                    var15 = enumParam75;
                case Head(enumParam76):
                    var15 = enumParam76;
                case Aspect(enumParam77):
                    var15 = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    var15 = enumParam78;
            }
            var17 = var15 != null;
        }
        var var23: Bool;
        if (var17) {
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam79):
                        var15 = enumParam79;
                    case Active(enumParam80):
                        var15 = enumParam80;
                    case Talisman(enumParam81):
                        var15 = enumParam81;
                    case BagItem(enumParam82):
                        var15 = enumParam82;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam83):
                        var15 = enumParam83;
                    case PreciousLoot(enumParam84):
                        var15 = enumParam84;
                    case Meta(enumParam85):
                        var15 = enumParam85;
                    case Perk(enumParam86):
                        var15 = enumParam86;
                    case Skin(enumParam87):
                        var15 = enumParam87;
                    case Head(enumParam88):
                        var15 = enumParam88;
                    case Aspect(enumParam89):
                        var15 = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        var15 = enumParam90;
                }
                item2._itemData = dataItem.byId.get(var15);
            }
            var23 = item2._itemData.commonProps.ammo != null;
        } else {
            var23 = false;
        }
        var var27: Int;
        if (var23) {
            var maxAmmo2: Int = item2.getMaxAmmo();
            var var28: Int;
            if (maxAmmo < 0) {
                var28 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    var28 = maxAmmo2;
                } else {
                    var28 = maxAmmo;
                }
            }
            var27 = var28;
        } else {
            var27 = maxAmmo;
        }
        item2.ammo = var27;
    }

    public function gainAmmo(): Void {
        if ((pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo) && this.item.ammo >= this.item.getMaxAmmo()) {
            return;
        }
        var item2: tool.InventItem = this.item;
        var var37: Int = item2.ammo + 1;
        var var15: Bool;
        var var13: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var15 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam81):
                    var13 = enumParam81;
                case Active(enumParam82):
                    var13 = enumParam82;
                case Talisman(enumParam83):
                    var13 = enumParam83;
                case BagItem(enumParam84):
                    var13 = enumParam84;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam85):
                    var13 = enumParam85;
                case PreciousLoot(enumParam86):
                    var13 = enumParam86;
                case Meta(enumParam87):
                    var13 = enumParam87;
                case Perk(enumParam88):
                    var13 = enumParam88;
                case Skin(enumParam89):
                    var13 = enumParam89;
                case Head(enumParam90):
                    var13 = enumParam90;
                case Aspect(enumParam91):
                    var13 = enumParam91;
                case BossRushStatueUnlock(enumParam92):
                    var13 = enumParam92;
            }
            var15 = var13 != null;
        }
        var var20: Bool;
        if (var15) {
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam93):
                        var13 = enumParam93;
                    case Active(enumParam94):
                        var13 = enumParam94;
                    case Talisman(enumParam95):
                        var13 = enumParam95;
                    case BagItem(enumParam96):
                        var13 = enumParam96;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam97):
                        var13 = enumParam97;
                    case PreciousLoot(enumParam98):
                        var13 = enumParam98;
                    case Meta(enumParam99):
                        var13 = enumParam99;
                    case Perk(enumParam100):
                        var13 = enumParam100;
                    case Skin(enumParam101):
                        var13 = enumParam101;
                    case Head(enumParam102):
                        var13 = enumParam102;
                    case Aspect(enumParam103):
                        var13 = enumParam103;
                    case BossRushStatueUnlock(enumParam104):
                        var13 = enumParam104;
                }
                item2._itemData = dataItem.byId.get(var13);
            }
            var20 = item2._itemData.commonProps.ammo != null;
        } else {
            var20 = false;
        }
        var var24: Int;
        if (var20) {
            var maxAmmo: Int = item2.getMaxAmmo();
            var var25: Int;
            if (var37 < 0) {
                var25 = 0;
            } else {
                if (maxAmmo < var37) {
                    var25 = maxAmmo;
                } else {
                    var25 = var37;
                }
            }
            var24 = var25;
        } else {
            var24 = var37;
        }
        item2.ammo = var24;
        super.updateAmmoHud();
    }

    public override function get_shootY(): Float {
        return super.get_shootY() - 10.0;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var rcase: Float = (cast 11) * 1.5;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var owner2: en.Hero = this.owner;
        var createFromHeroWeapon2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var10: Null<Float> = this.itemInf.props.speed;
        if (var10 == null) {
            var10 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner2, createFromHeroWeapon2, ang, var10, "smallArrow");
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = rcase * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().props.color, Int), 0.8, null);
        b.spr.get_anim().play("SolidLightGunBullet", null, null).loop(null);
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var61: Null<Float> = cast 2;
        if (var61 == null) {
            var61 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var61, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.blockSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_hyperlight_sword_hit.wav", hxd.res.Sound); }) : hxd.res.Sound);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        if (a.isSuccess() && Std.is(e, en.Mob)) {
            var swordWeapon: tool.Cooldown.Weapon = this.owner.weaponsManager.findInMain(tool.weap.dual.HardLight.HardLightSword);
            if (swordWeapon != null) {
                (cast swordWeapon : tool.weap.dual.HardLight.HardLightSword).tryAddMark(e);
            }
        }
    };
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.fx.sonicShoot(this.owner.get_headX() + Math.cos(ang) * 15.0, this.owner.get_headY() + Math.sin(ang) * 15.0, ang, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int), 48.0, 0.8, null, null);
        return false;
    }
}
