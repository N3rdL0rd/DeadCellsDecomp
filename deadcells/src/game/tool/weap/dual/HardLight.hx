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
            var value: Null<Float> = 0.3;
            var value2: Null<Float> = 1.5;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this.owner._level.fx.customMask(1769435, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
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
            var itemInfProps: Rows.ItemRowProps;
            itemInfProps = this.itemInf.props;
            var duration5: Null<Float>;
            duration5 = itemInfProps.duration;
            var duration4: Float;
            duration4 = cast(duration5, Float);
            var value: Float;
            value = rtReferenceScale * duration4;
            paramA.t = (value < 0.0 ? 0.0 : value);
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
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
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
        var item: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam67):
                    enumParam = enumParam67;
                case Active(enumParam68):
                    enumParam = enumParam68;
                case Talisman(enumParam69):
                    enumParam = enumParam69;
                case BagItem(enumParam70):
                    enumParam = enumParam70;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam71):
                    enumParam = enumParam71;
                case PreciousLoot(enumParam72):
                    enumParam = enumParam72;
                case Meta(enumParam73):
                    enumParam = enumParam73;
                case Perk(enumParam74):
                    enumParam = enumParam74;
                case Skin(enumParam75):
                    enumParam = enumParam75;
                case Head(enumParam76):
                    enumParam = enumParam76;
                case Aspect(enumParam77):
                    enumParam = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    enumParam = enumParam78;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam79):
                        enumParam = enumParam79;
                    case Active(enumParam80):
                        enumParam = enumParam80;
                    case Talisman(enumParam81):
                        enumParam = enumParam81;
                    case BagItem(enumParam82):
                        enumParam = enumParam82;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam83):
                        enumParam = enumParam83;
                    case PreciousLoot(enumParam84):
                        enumParam = enumParam84;
                    case Meta(enumParam85):
                        enumParam = enumParam85;
                    case Perk(enumParam86):
                        enumParam = enumParam86;
                    case Skin(enumParam87):
                        enumParam = enumParam87;
                    case Head(enumParam88):
                        enumParam = enumParam88;
                    case Aspect(enumParam89):
                        enumParam = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        enumParam = enumParam90;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo3: Int;
        if (flag2) {
            var maxAmmo2: Int = item.getMaxAmmo();
            var maxAmmo4: Int;
            if (maxAmmo < 0) {
                maxAmmo4 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    maxAmmo4 = maxAmmo2;
                } else {
                    maxAmmo4 = maxAmmo;
                }
            }
            maxAmmo3 = maxAmmo4;
        } else {
            maxAmmo3 = maxAmmo;
        }
        @:bypassAccessor item.ammo = maxAmmo3;
    }

    public function gainAmmo(): Void {
        if ((pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo) && this.item.ammo >= this.item.getMaxAmmo()) {
            return;
        }
        var item: tool.InventItem = this.item;
        var n: Int = item.ammo + 1;
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam81):
                    enumParam = enumParam81;
                case Active(enumParam82):
                    enumParam = enumParam82;
                case Talisman(enumParam83):
                    enumParam = enumParam83;
                case BagItem(enumParam84):
                    enumParam = enumParam84;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam85):
                    enumParam = enumParam85;
                case PreciousLoot(enumParam86):
                    enumParam = enumParam86;
                case Meta(enumParam87):
                    enumParam = enumParam87;
                case Perk(enumParam88):
                    enumParam = enumParam88;
                case Skin(enumParam89):
                    enumParam = enumParam89;
                case Head(enumParam90):
                    enumParam = enumParam90;
                case Aspect(enumParam91):
                    enumParam = enumParam91;
                case BossRushStatueUnlock(enumParam92):
                    enumParam = enumParam92;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam93):
                        enumParam = enumParam93;
                    case Active(enumParam94):
                        enumParam = enumParam94;
                    case Talisman(enumParam95):
                        enumParam = enumParam95;
                    case BagItem(enumParam96):
                        enumParam = enumParam96;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam97):
                        enumParam = enumParam97;
                    case PreciousLoot(enumParam98):
                        enumParam = enumParam98;
                    case Meta(enumParam99):
                        enumParam = enumParam99;
                    case Perk(enumParam100):
                        enumParam = enumParam100;
                    case Skin(enumParam101):
                        enumParam = enumParam101;
                    case Head(enumParam102):
                        enumParam = enumParam102;
                    case Aspect(enumParam103):
                        enumParam = enumParam103;
                    case BossRushStatueUnlock(enumParam104):
                        enumParam = enumParam104;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var ammo: Int;
        if (flag2) {
            var maxAmmo: Int = item.getMaxAmmo();
            var maxAmmo2: Int;
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = n;
        }
        @:bypassAccessor item.ammo = ammo;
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
        var owner: en.Hero = this.owner;
        var createFromHeroWeapon: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var speed: Null<Float> = this.itemInf.props.speed;
        if (speed == null) {
            speed = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner, createFromHeroWeapon, ang, speed, "smallArrow");
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = rcase * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().props.color, Int), 0.8, null);
        b.spr.get_anim().play("SolidLightGunBullet", null, null).loop(null);
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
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
