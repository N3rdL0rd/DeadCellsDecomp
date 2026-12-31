// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;

class ThrowingSpearWeapon extends tool.Cooldown.Weapon {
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

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onOutOfAmmoTry(): Void {
        var targetAmmo: en.loot.Ammo = null;
        for (a in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (a.item == this.item && a._team == pr.Game.ME.hero._team) {
                targetAmmo = a;
            }
        }
        if (targetAmmo == null) {
            for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (b.itemAmmoRef == this.item && b._team == pr.Game.ME.hero._team) {
                    targetAmmo = b.createAmmoDrop();
                    b.destroy();
                }
            }
        }
        if (targetAmmo == null || targetAmmo.magneting) {
            super.onOutOfAmmoTry();
            return;
        }
        var tcx = targetAmmo.cx;
        var txr = targetAmmo.xr;
        var tcy = targetAmmo.cy;
        var owner3: en.Hero = this.owner;
        var dirToAmmo = (targetAmmo == null ? owner3.dir : ((owner3.cx + owner3.xr) * 24.0 > (targetAmmo.cx + targetAmmo.xr) * 24.0 ? -1 : 1));
        var map2: LevelMap = this.owner._level.map;
        if ((map2.hasColl(tcx, tcy))) {
            var map3: LevelMap = this.owner._level.map;
            if (!(map3.hasColl(tcx, tcy - 1))) {
                tcy--;
            } else {
                var map4: LevelMap;
                map4 = this.owner._level.map;
                var rtProbeX = tcx - dirToAmmo;
                if (!((rtProbeX >= 0 && rtProbeX < map4.wid && tcy >= 0 && tcy < map4.hei ? map4.collisions[rtProbeX + tcy * map4.wid] & 1 != 0 : true))) {
                    tcx -= dirToAmmo;
                    txr = 0.5 + 0.4 * dirToAmmo;
                } else {
                    super.onOutOfAmmoTry();
                    return;
                }
            }
        }
        var map5: LevelMap = this.owner._level.map;
        if (!(map5.hasColl(tcx, tcy + 1))) {
            tcy++;
        }
        this.owner.cancelVelocities();
        {
            var owner4: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            var dir: Int = ((targetAmmo == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (targetAmmo.cx + targetAmmo.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
            if (owner4.onDirChange != null && owner4.dir != dir) {
                owner4.onDirChange(dir);
            }
            @:bypassAccessor owner4.dir = dir;
        }
        var owner5: en.Hero = this.owner;
        var owner6: en.Hero = this.owner;
        this.owner._level.fx.entityTeleport((owner5.cx + owner5.xr) * 24.0, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5, (tcx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5, cast(this.itemInf.props.color, Int), false, true, true);
        this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_throwingspear_tp.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        var viewport: Viewport = this.owner._level.viewport;
        var cd2: Pkg_libs_Cooldown = viewport.cd;
        cd2._setCd(226492416, 0.5 * viewport.cd.baseFps, false, null);
        if (!this.owner.safeTpTo(tcx, tcy, txr, 1.0, true)) {
            return;
        }
        var map6: LevelMap = this.owner._level.map;
        if (!(map6.hasColl(tcx, tcy + 1))) {
            this.owner.bump(this.owner.dir * 0.1, -0.2, null);
        }
        Boot.ME.slowMo(0.3, 0.5, null, null);
        targetAmmo.cancelVelocities();
        targetAmmo.startMagnet(this.owner);
        targetAmmo.unlock();
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._setF(1449132032, 0.2 * this.owner.cd.baseFps, false);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var range: Float = (cast 11) * 0.66;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam144):
                    enumParam = enumParam144;
                case Active(enumParam145):
                    enumParam = enumParam145;
                case Talisman(enumParam146):
                    enumParam = enumParam146;
                case BagItem(enumParam147):
                    enumParam = enumParam147;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam148):
                    enumParam = enumParam148;
                case PreciousLoot(enumParam149):
                    enumParam = enumParam149;
                case Meta(enumParam150):
                    enumParam = enumParam150;
                case Perk(enumParam151):
                    enumParam = enumParam151;
                case Skin(enumParam152):
                    enumParam = enumParam152;
                case Head(enumParam153):
                    enumParam = enumParam153;
                case Aspect(enumParam154):
                    enumParam = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    enumParam = enumParam155;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf = item._itemData;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var b: en.bu.ThrowingSpearBullet = new en.bu.ThrowingSpearBullet(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.enableHeroFalling(0.35);
        var propsCount: Int = cast(super.get_curSkillInf().props.count, Int);
        b.pierceCount += propsCount;
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        b.tail = en.BulletTail.LineDots(cast(c, Int));
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        b.removeAllLights(true);
        var value2: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(value, Float), 5.0 * value2, 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData): Void {
            if (a.isSuccess() && Std.is(e, en.Mob)) {
                b.touchedEnnemy = true;
                e.bump(b.dir * cast(this.get_curSkillInf().props.bump, Float), 0.0, null);
                e.setAffectS(17, 3.0);
                var propsDuration: Float = cast(inf.props.duration2, Float);
                var scaleHeroValueToTier: Float = Const.scaleHeroValueToTier(inf.props.power2, this.owner.getRelevantTierFor(this.item));
                scaleHeroValueToTier *= 1.0 + this.item.getDamageBonus();
                e.setAffectS(104, propsDuration, scaleHeroValueToTier, null);
                e.setAffectS(8, cast(this.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(53, 1, 3, null));
            }
        };
        if (this.cd.fastCheck.exists(1522532352)) {
            var bCd: tool.Cooldown = b.cd;
            bCd._setF(1512046592, 99999.0 * b.cd.baseFps, false);
        }
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }

    public function resetAmmo(): Void {
        var targetAmmo: en.loot.Ammo = null;
        if (this.owner == null || this.owner._level == null) {
            return;
        }
        var ammoEntities: Array<en.loot.Ammo> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619);
        if (ammoEntities != null) {
            for (a in ammoEntities) {
                if (a.item == this.item) {
                    targetAmmo = a;
                }
            }
        }
        if (targetAmmo == null) {
            var bulletEntities: Array<en.Bullet> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428);
            if (bulletEntities != null) {
                for (b in bulletEntities) {
                    if (b.itemAmmoRef == this.item) {
                        b.destroy();
                    }
                }
            }
        } else {
            targetAmmo.destroy();
        }
        var item: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam97):
                    enumParam = enumParam97;
                case Active(enumParam98):
                    enumParam = enumParam98;
                case Talisman(enumParam99):
                    enumParam = enumParam99;
                case BagItem(enumParam100):
                    enumParam = enumParam100;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam101):
                    enumParam = enumParam101;
                case PreciousLoot(enumParam102):
                    enumParam = enumParam102;
                case Meta(enumParam103):
                    enumParam = enumParam103;
                case Perk(enumParam104):
                    enumParam = enumParam104;
                case Skin(enumParam105):
                    enumParam = enumParam105;
                case Head(enumParam106):
                    enumParam = enumParam106;
                case Aspect(enumParam107):
                    enumParam = enumParam107;
                case BossRushStatueUnlock(enumParam108):
                    enumParam = enumParam108;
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
                    case Weapon(enumParam109):
                        enumParam = enumParam109;
                    case Active(enumParam110):
                        enumParam = enumParam110;
                    case Talisman(enumParam111):
                        enumParam = enumParam111;
                    case BagItem(enumParam112):
                        enumParam = enumParam112;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam113):
                        enumParam = enumParam113;
                    case PreciousLoot(enumParam114):
                        enumParam = enumParam114;
                    case Meta(enumParam115):
                        enumParam = enumParam115;
                    case Perk(enumParam116):
                        enumParam = enumParam116;
                    case Skin(enumParam117):
                        enumParam = enumParam117;
                    case Head(enumParam118):
                        enumParam = enumParam118;
                    case Aspect(enumParam119):
                        enumParam = enumParam119;
                    case BossRushStatueUnlock(enumParam120):
                        enumParam = enumParam120;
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
}
