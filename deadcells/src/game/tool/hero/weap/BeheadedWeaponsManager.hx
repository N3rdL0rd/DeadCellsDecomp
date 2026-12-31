// This file has been completely decompiled.
package tool.hero.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;

class BeheadedWeaponsManager extends tool.hero.HeroWeaponsManager {
    public var heldChargeBackpackWeapon: tool.Cooldown.Weapon;
    public var backpackRollParryArea: tool.Area;
    public var backpackRollAttackArea: tool.Area;
    public var bulletsFired: Array<en.Bullet> = ([] : Array<en.Bullet>);

    public function new(h: en.Hero) {
        super(h);
    }

    public override function init(): Void {
        this.initWeapons();
        super.init();
    }

    public function initWeapons(): Void {
        var mainWeapons: Array<tool.Cooldown.Weapon> = ([] : Array<tool.Cooldown.Weapon>);
        mainWeapons[1] = cast null;
        this.mainWeapons = mainWeapons;
        var backpackWeapons: Array<tool.Cooldown.Weapon> = ([] : Array<tool.Cooldown.Weapon>);
        backpackWeapons[0] = cast null;
        this.backpackWeapons = backpackWeapons;
        var weaponInputs: Array<Int> = ([] : Array<Int>);
        weaponInputs[1] = cast(null, Int);
        this.weaponInputs = weaponInputs;
        this.weaponInputs[0] = 2;
        this.weaponInputs[1] = 3;
    }

    public override function getWeaponDamageMultiplier(weapon: tool.Cooldown.Weapon): Float {
        if (weapon.item != this.hero.inventory.getBackpackWeapon()) {
            return super.getWeaponDamageMultiplier(weapon);
        }
        var getPrctFor: ((String) -> Float) = function(mutation: String): Float {
        var prct: Float;
        var commonPropsScaledValueCap: Float;
        var commonPropsScaledValueCap2: Float;
        if (this.hero.inventory.hasItem(mutation)) {
            var inf: Rows.ItemRow2 = Data.item.byId.get(mutation);
            prct = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * (this.hero.getRelevantPerkTier(mutation) - 1);
            if (inf.commonProps.scaledValueCap != null && cast(inf.commonProps.scaledValueCap, Float) > 0.0) {
                commonPropsScaledValueCap = cast(inf.commonProps.scaledValueCap, Float);
                if (prct < 0.0) {
                    commonPropsScaledValueCap2 = 0.0;
                } else {
                    if (commonPropsScaledValueCap < prct) {
                        commonPropsScaledValueCap2 = commonPropsScaledValueCap;
                    } else {
                        commonPropsScaledValueCap2 = prct;
                    }
                }
                prct = commonPropsScaledValueCap2;
            }
        } else {
            return 1.0;
        }
        return prct;
    };
        var group: Null<Int> = weapon.item.getGroup();
        if (group == null) {
            return 1.0;
        }
        var group3: Int = cast(group, Int);
        switch (group3) {
            case 4:
                return getPrctFor("P_Backpack_Melee");
            case 5:
                return getPrctFor("P_Backpack_Ranged");
            case 6:
                return getPrctFor("P_Backpack_Shield");
            default:
                return 1.0;
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 72 || x == 69 || x == 71 || x == 70 && isActive) {
            var speedBlade: tool.Cooldown.Weapon = super.findItemKindInMain("SpeedBlade");
            if (speedBlade != null) {
                var item = speedBlade.item;
                this.hero.setHeadMode(tool.HeadMode.Fire(8785673, 8785673), this.hero.getHighestAffectDurationS(x), item.permanentId);
            }
        }
    }

    public override function onEquippedItemsUpdated(duringHeroInit: Bool = false): Void {
        super.onEquippedItemsUpdated(duringHeroInit);
        var previousWeapons: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var mainWeaponsLength: Int = this.mainWeapons.length;
        var weapon: tool.Cooldown.Weapon;
        for (id in 0...mainWeaponsLength) {
            weapon = this.mainWeapons[id];
            if (weapon != null) {
                previousWeapons.push(weapon.item);
                weapon.dispose();
            }
        }
        var mainWeaponsLength2: Int = this.mainWeapons.length;
        var enumParam: String;
        for (id in 0...mainWeaponsLength2) {
            weapon = null;
            if (this.hero.inventory.getEquippedWeaponOn(id) != null) {
                var create: tool.Cooldown.Weapon;
                create = tool.Cooldown.Weapon.create(this.hero, this.hero.inventory.getEquippedWeaponOn(id));
                weapon = create;
                weapon.item.removeAllAffixes("ShopRerolled");
                if (duringHeroInit) {
                    create.item.restoreAmmoOnReload(this.hero._level);
                }
                var weaponItem: tool.InventItem;
                weaponItem = weapon.item;
                var ammo2: Int;
                ammo2 = weaponItem.ammo;
                var flag: Bool;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    flag = false;
                } else {
                    var kind2: tool.InventItemKind;
                    kind2 = weaponItem.kind;
                    switch (kind2) {
                        case Weapon(enumParam207):
                            enumParam = enumParam207;
                        case Active(enumParam208):
                            enumParam = enumParam208;
                        case Talisman(enumParam209):
                            enumParam = enumParam209;
                        case BagItem(enumParam210):
                            enumParam = enumParam210;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam211):
                            enumParam = enumParam211;
                        case PreciousLoot(enumParam212):
                            enumParam = enumParam212;
                        case Meta(enumParam213):
                            enumParam = enumParam213;
                        case Perk(enumParam214):
                            enumParam = enumParam214;
                        case Skin(enumParam215):
                            enumParam = enumParam215;
                        case Head(enumParam216):
                            enumParam = enumParam216;
                        case Aspect(enumParam217):
                            enumParam = enumParam217;
                        case BossRushStatueUnlock(enumParam218):
                            enumParam = enumParam218;
                    }
                    flag = enumParam != null;
                }
                var flag2: Bool;
                if (flag) {
                    if (weaponItem._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = weaponItem.kind;
                        switch (kind3) {
                            case Weapon(enumParam219):
                                enumParam = enumParam219;
                            case Active(enumParam220):
                                enumParam = enumParam220;
                            case Talisman(enumParam221):
                                enumParam = enumParam221;
                            case BagItem(enumParam222):
                                enumParam = enumParam222;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam223):
                                enumParam = enumParam223;
                            case PreciousLoot(enumParam224):
                                enumParam = enumParam224;
                            case Meta(enumParam225):
                                enumParam = enumParam225;
                            case Perk(enumParam226):
                                enumParam = enumParam226;
                            case Skin(enumParam227):
                                enumParam = enumParam227;
                            case Head(enumParam228):
                                enumParam = enumParam228;
                            case Aspect(enumParam229):
                                enumParam = enumParam229;
                            case BossRushStatueUnlock(enumParam230):
                                enumParam = enumParam230;
                        }
                        weaponItem._itemData = dataItem.byId.get(enumParam);
                    }
                    flag2 = weaponItem._itemData.commonProps.ammo != null;
                } else {
                    flag2 = false;
                }
                var ammo: Int;
                if (flag2) {
                    var maxAmmo: Int;
                    maxAmmo = weaponItem.getMaxAmmo();
                    var maxAmmo3: Int;
                    if (ammo2 < 0) {
                        maxAmmo3 = 0;
                    } else {
                        if (maxAmmo < ammo2) {
                            maxAmmo3 = maxAmmo;
                        } else {
                            maxAmmo3 = ammo2;
                        }
                    }
                    ammo = maxAmmo3;
                } else {
                    ammo = ammo2;
                }
                @:bypassAccessor weaponItem.ammo = ammo;
                previousWeapons.remove(weapon.item);
            }
            this.mainWeapons[id] = weapon;
        }
        super.disposeBackpackWeapon(0);
        if (this.hero.inventory.hasWeaponInBackpack()) {
            if (this.hero._level.game.user.tutorial.tryToStart("dropBackpack")) {
                this.hero.createTutoControlTip(6, GetText.inlineL113(Lang.t, "Appuyer longtemps pour vider le sac", null));
            }
            var backpackWeapon: tool.Cooldown.Weapon = tool.Cooldown.Weapon.create(this.hero, this.hero.inventory.getBackpackWeapon());
            backpackWeapon.item.removeAllAffixes("ShopRerolled");
            if (duringHeroInit) {
                backpackWeapon.item.restoreAmmoOnReload(this.hero._level);
            }
            var backpackWeaponItem: tool.InventItem = backpackWeapon.item;
            var ammo3: Int = backpackWeaponItem.ammo;
            var flag3: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                var kind4: tool.InventItemKind;
                kind4 = backpackWeaponItem.kind;
                switch (kind4) {
                    case Weapon(enumParam231):
                        enumParam = enumParam231;
                    case Active(enumParam232):
                        enumParam = enumParam232;
                    case Talisman(enumParam233):
                        enumParam = enumParam233;
                    case BagItem(enumParam234):
                        enumParam = enumParam234;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam235):
                        enumParam = enumParam235;
                    case PreciousLoot(enumParam236):
                        enumParam = enumParam236;
                    case Meta(enumParam237):
                        enumParam = enumParam237;
                    case Perk(enumParam238):
                        enumParam = enumParam238;
                    case Skin(enumParam239):
                        enumParam = enumParam239;
                    case Head(enumParam240):
                        enumParam = enumParam240;
                    case Aspect(enumParam241):
                        enumParam = enumParam241;
                    case BossRushStatueUnlock(enumParam242):
                        enumParam = enumParam242;
                }
                flag3 = enumParam != null;
            }
            var flag4: Bool;
            if (flag3) {
                if (backpackWeaponItem._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = backpackWeaponItem.kind;
                    switch (kind5) {
                        case Weapon(enumParam243):
                            enumParam = enumParam243;
                        case Active(enumParam244):
                            enumParam = enumParam244;
                        case Talisman(enumParam245):
                            enumParam = enumParam245;
                        case BagItem(enumParam246):
                            enumParam = enumParam246;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam247):
                            enumParam = enumParam247;
                        case PreciousLoot(enumParam248):
                            enumParam = enumParam248;
                        case Meta(enumParam249):
                            enumParam = enumParam249;
                        case Perk(enumParam250):
                            enumParam = enumParam250;
                        case Skin(enumParam251):
                            enumParam = enumParam251;
                        case Head(enumParam252):
                            enumParam = enumParam252;
                        case Aspect(enumParam253):
                            enumParam = enumParam253;
                        case BossRushStatueUnlock(enumParam254):
                            enumParam = enumParam254;
                    }
                    backpackWeaponItem._itemData = dataItem2.byId.get(enumParam);
                }
                flag4 = backpackWeaponItem._itemData.commonProps.ammo != null;
            } else {
                flag4 = false;
            }
            var ammo4: Int;
            if (flag4) {
                var maxAmmo2: Int;
                maxAmmo2 = backpackWeaponItem.getMaxAmmo();
                var maxAmmo4: Int;
                if (ammo3 < 0) {
                    maxAmmo4 = 0;
                } else {
                    if (maxAmmo2 < ammo3) {
                        maxAmmo4 = maxAmmo2;
                    } else {
                        maxAmmo4 = ammo3;
                    }
                }
                ammo4 = maxAmmo4;
            } else {
                ammo4 = ammo3;
            }
            @:bypassAccessor backpackWeaponItem.ammo = ammo4;
            this.backpackWeapons[0] = backpackWeapon;
        }
        for (i in previousWeapons) {
            this.hero.heroHead.stopHeadMode(i.permanentId);
        }
    }

    public override function onDropAndUpdateItem(item: tool.InventItem): Void {
        super.onDropAndUpdateItem(item);
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[0];
        if (backpackWeapon != null) {
            if (!this.hero.inventory.hasWeaponInBackpack()) {
                super.disposeBackpackWeapon(0);
            } else {
                if (this.hero.cd.fastCheck.exists(-2013265920)) {
                    backpackWeapon.interrupt();
                    var heroCd: tool.Cooldown;
                    heroCd = this.hero.cd;
                    heroCd._unsetK(-2013265920);
                }
            }
        }
    }

    public override function onMobDeath(mob: en.Mob): Void {
        super.onMobDeath(mob);
        var hero: en.Hero = this.hero;
        var spdComboKills: Float = hero.spdComboKills;
        var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = hero.get_infos().props;
        var value: Float = (spdComboKills >= props.speedComboMaxMobs ? 1.0 : (hero.spdComboKills >= hero.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        if (value >= 0.5) {
            var propsSpeedComboDecayTime: Float = this.hero.get_infos().props.speedComboDecayTime;
            var count: Null<Int> = (this.hero.inventory.hasItem("P_SpeedBuff") ? (cast Data.item.byId.get("P_SpeedBuff") : Rows.ItemRow2).props.count : 1);
            var value2: Float = propsSpeedComboDecayTime * cast(count, Int);
            var count2: Null<Int> = (this.hero.inventory.hasItem("ASP_GottaGoFast") ? (cast Data.item.byId.get("ASP_GottaGoFast") : Rows.ItemRow2).props.count : 1);
            var duration: Float = value2 * cast(count2, Int);
            var speedBlade: tool.Cooldown.Weapon = super.findItemKindInMain("SpeedBlade");
            if (speedBlade != null) {
                this.hero.setHeadMode(tool.HeadMode.Fire(8785673, 8785673), duration, speedBlade.item.permanentId);
            }
        }
    }

    public override function onWeaponExecute(weapon: tool.Cooldown.Weapon): Void {
        super.onWeaponExecute(weapon);
        if (this.hero.cd.fastCheck.exists(-2009071616) && weapon.item.isGroup(5) && this.hero.inventory.hasItem("P_Backpack_Ranged") && this.hero.inventory.hasWeaponInBackpack() && this.hero.inventory.getBackpackWeapon().isGroup(5)) {
            var heroCd: tool.Cooldown = this.hero.cd;
            heroCd._unsetK(-2009071616);
            this.fireBackpackWeapon();
        }
    }

    public override function startBackpackEffects(duration: Float): Void {
        var backpackItem: tool.InventItem = this.hero.inventory.getBackpackWeapon();
        if (backpackItem == null) {
            return;
        }
        var group: Null<Int> = backpackItem.getGroup();
        if (group != null) {
            var group3: Int = cast(group, Int);
            var inf: Rows.ItemRow2;
            switch (group3) {
                case 4:
                    if (this.hero.inventory.hasItem("P_Backpack_Melee") && !this.hero.hasPerkCooldownFor(null, "P_Backpack_Melee")) {
                        inf = Data.item.byId.get("P_Backpack_Melee");
                        if (this.backpackRollAttackArea == null) {
                            this.backpackRollAttackArea = new tool.Area(cast(inf.props.width, Float) * 24.0, cast(inf.props.height, Float) * 24.0);
                        }
                        var hero3: en.Hero;
                        hero3 = this.hero;
                        var hero2: en.Hero;
                        hero2 = this.hero;
                        this.backpackRollAttackArea.setAbsolutePos((hero3.cx + hero3.xr) * 24.0 + this.hero.dir * cast(inf.props.width, Float) * 0.5 * 24.0, (hero2.cy + hero2.yr) * 24.0 - cast(inf.props.height, Float) * 0.5 * 24.0);
                        var p: HSprite;
                        p = this.hero._level.fx.playWeaponFx(this.hero, "fxRollslash", 1.0, null, null, null);
                        p.alpha = 0.9;
                        p.blendMode = h2d.BlendMode.Add;
                        this.backpackDoAreaEffect(this.backpackRollAttackArea);
                        var heroCd: tool.Cooldown;
                        heroCd = this.hero.cd;
                        heroCd._setF(-2006974464, duration * this.hero.cd.baseFps, false);
                    }
                case 5:
                    if (this.hero.inventory.hasItem("P_Backpack_Ranged") && !this.hero.hasPerkCooldownFor(null, "P_Backpack_Ranged")) {
                        inf = Data.item.byId.get("P_Backpack_Ranged");
                        this.hero._level.fx.heroHeadPopFinal(this.hero, 9432831, false, true);
                        var heroCd2: tool.Cooldown;
                        heroCd2 = this.hero.cd;
                        heroCd2._setF(-2009071616, cast(inf.props.duration, Float) * this.hero.cd.baseFps, false);
                    }
                case 6:
                    if (this.hero.inventory.hasItem("P_Backpack_Shield") && !this.hero.hasPerkCooldownFor(null, "P_Backpack_Shield")) {
                        inf = Data.item.byId.get("P_Backpack_Shield");
                        this.hero._level.fx.shieldParryStart(this.hero, 9432831, null);
                        if (this.backpackRollParryArea == null) {
                            this.backpackRollParryArea = new tool.Area(cast(inf.props.range, Float) * 24.0, null);
                        }
                        this.backpackRollParryArea.setRelativePos(this.hero, 0.0, 0.0);
                        var heroCd3: tool.Cooldown;
                        heroCd3 = this.hero.cd;
                        heroCd3._setF(0, duration * this.hero.cd.baseFps, false);
                    }
            }
        }
    }

    public function updateBackpackEffects(): Void {
        var backpackItem: tool.InventItem = this.hero.inventory.getBackpackWeapon();
        if (backpackItem == null) {
            return;
        }
        var group: Null<Int> = backpackItem.getGroup();
        if (group != null) {
            var group2: Int = cast(group, Int);
            switch (group2) {
                case 4:
                    if (this.hero.inventory.hasItem("P_Backpack_Melee") && this.hero.cd.fastCheck.exists(-2006974464) && !this.hero.cd._hasSetF(-2004877312, 0.06 * this.hero.cd.baseFps, false)) {
                        this.applyBackpackMeleeEffect();
                    }
                case 6:
                    if (this.hero.inventory.hasItem("P_Backpack_Shield") && this.hero.cd.fastCheck.exists(0)) {
                        this.backpackParryInArea(this.backpackRollParryArea, true);
                    }
            }
        }
    }

    public function fireBackpackWeapon(): Void {
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[0];
        if (backpackWeapon == null) {
            return;
        }
        var inf: Rows.ItemRow2 = Data.item.byId.get("P_Backpack_Ranged");
        if (backpackWeapon.isBow()) {
            backpackWeapon.asBow().shoot(this.bulletsFired);
            for (b in this.bulletsFired) {
                b.removeAmmoDrop();
                for (weapon in this.mainWeapons) {
                    if (weapon != null && weapon.isCharging()) {
                        b.setPosPixel(weapon.get_shootX(), weapon.get_shootY());
                        break;
                    }
                }
            }
        } else {
            var dynamicCharge: Int = backpackWeapon.get_curSkillInf().dynamicCharge;
            if (dynamicCharge == 1) {
                var heroCd: tool.Cooldown;
                heroCd = this.hero.cd;
                heroCd._setF(-2013265920, cast(inf.props.duration2, Float) * this.hero.cd.baseFps, false);
                backpackWeapon.get_curSkill().canMoveDuringCharge = true;
                this.heldChargeBackpackWeapon = backpackWeapon;
                this.heldChargeBackpackWeapon.prepare(1.0);
            } else {
                backpackWeapon.executeFromBackpack();
            }
        }
        this.hero.setPerkCooldownS(null, "P_Backpack_Ranged", cast(inf.props.cooldown, Float));
        if (!backpackWeapon.item.hasTag("ManualAmmoRefill")) {
            backpackWeapon.item.refillAmmo();
        }
    }

    public function backpackDoAreaEffect(area: tool.Area): Void {
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[0];
        if (backpackWeapon != null) {
            backpackWeapon.doAreaEffect(area);
        }
    }

    public function backpackParryInArea(area: tool.Area, fullParry: Bool): Void {
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[0];
        if (backpackWeapon != null) {
            backpackWeapon.asShield().parryInArea(area, true);
        }
    }

    public function applyBackpackMeleeEffect(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var hero2: en.Hero = this.hero;
        if (hero2.life <= 0 || hero2.destroyed || this.backpackRollAttackArea == null) {
            return;
        }
        var hero3: en.Hero = this.hero;
        var e: tool.Team.TeamIterator;
        if (hero3._team == null) {
            e = null;
        } else {
            var team: tool.Team = hero3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var cx: Float;
            var flag: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                var hero4: en.Hero = this.hero;
                cx = hero4.cx;
                cx += hero4.xr;
                cx *= 24.0;
                cx -= this.hero.radius * 0.5;
                flag = cx <= (e1.cx + e1.xr) * 24.0 + e1.radius * 0.5;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var hero6: en.Hero = this.hero;
                cx = hero6.cx;
                cx += hero6.xr;
                cx *= 24.0;
                cx += this.hero.radius * 0.5;
                flag2 = cx >= (e1.cx + e1.xr) * 24.0 - e1.radius * 0.5;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                var hero8: en.Hero = this.hero;
                cx = hero8.cy;
                cx += hero8.yr;
                cx *= 24.0;
                cx -= this.hero.hei;
                flag3 = cx <= (e1.cy + e1.yr) * 24.0;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var hero10: en.Hero = this.hero;
                cx = hero10.cy;
                cx += hero10.yr;
                cx *= 24.0;
                flag4 = cx >= (e1.cy + e1.yr) * 24.0 - e1.hei;
            } else {
                flag4 = false;
            }
            var flag5: Bool;
            if (flag4) {
                var backpackRollAttackArea: tool.Area = this.backpackRollAttackArea;
                if (e1.life <= 0 || e1.destroyed) {
                    flag5 = false;
                } else {
                    if (e1.useRectHitbox) {
                        if (backpackRollAttackArea.isCircle) {
                            var value: Float;
                            if (backpackRollAttackArea.relativeTo == null) {
                                value = backpackRollAttackArea.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = backpackRollAttackArea.relativeTo;
                                value = ((relativeTo3.cx + relativeTo3.xr) * 24.0) + backpackRollAttackArea.x * backpackRollAttackArea.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if (value >= (((e1.cx + e1.xr) * 24.0) - e1.radius) - backpackRollAttackArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value2 = backpackRollAttackArea.x;
                                } else {
                                    var relativeTo4: Entity;
                                    relativeTo4 = backpackRollAttackArea.relativeTo;
                                    value2 = ((relativeTo4.cx + relativeTo4.xr) * 24.0) + backpackRollAttackArea.x * backpackRollAttackArea.relativeTo.dir;
                                }
                                flag6 = value2 < (((e1.cx + e1.xr) * 24.0) + e1.radius) + backpackRollAttackArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value3: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value3 = backpackRollAttackArea.y;
                                } else {
                                    if (backpackRollAttackArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo7: Entity;
                                        relativeTo7 = backpackRollAttackArea.relativeTo;
                                        value3 = ((relativeTo7.cy + relativeTo7.yr) * 24.0) - backpackRollAttackArea.relativeTo.hei * 0.5 + backpackRollAttackArea.y;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = backpackRollAttackArea.relativeTo;
                                        value3 = ((relativeTo9.cy + relativeTo9.yr) * 24.0) - relativeTo9.hei * 0.5 + backpackRollAttackArea.y;
                                    }
                                }
                                flag7 = value3 >= ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - e1.hei * 0.5) - backpackRollAttackArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value4: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value4 = backpackRollAttackArea.y;
                                } else {
                                    if (backpackRollAttackArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo11: Entity;
                                        relativeTo11 = backpackRollAttackArea.relativeTo;
                                        value4 = ((relativeTo11.cy + relativeTo11.yr) * 24.0) - backpackRollAttackArea.relativeTo.hei * 0.5 + backpackRollAttackArea.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = backpackRollAttackArea.relativeTo;
                                        value4 = ((relativeTo13.cy + relativeTo13.yr) * 24.0) - relativeTo13.hei * 0.5 + backpackRollAttackArea.y;
                                    }
                                }
                                flag5 = value4 < ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) + e1.hei * 0.5) + backpackRollAttackArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag5 = false;
                            }
                        } else {
                            var value5: Float;
                            if (backpackRollAttackArea.relativeTo == null) {
                                value5 = backpackRollAttackArea.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = backpackRollAttackArea.relativeTo;
                                value5 = ((relativeTo14.cx + relativeTo14.xr) * 24.0) + backpackRollAttackArea.x * backpackRollAttackArea.relativeTo.dir;
                            }
                            var flag8: Bool;
                            if (value5 >= (((e1.cx + e1.xr) * 24.0) - e1.radius) - backpackRollAttackArea.widPx * 0.5) {
                                var value6: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value6 = backpackRollAttackArea.x;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = backpackRollAttackArea.relativeTo;
                                    value6 = ((relativeTo16.cx + relativeTo16.xr) * 24.0) + backpackRollAttackArea.x * backpackRollAttackArea.relativeTo.dir;
                                }
                                flag8 = value6 < (((e1.cx + e1.xr) * 24.0) + e1.radius) + backpackRollAttackArea.widPx * 0.5;
                            } else {
                                flag8 = false;
                            }
                            var flag9: Bool;
                            if (flag8) {
                                var value7: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value7 = backpackRollAttackArea.y;
                                } else {
                                    if (backpackRollAttackArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = backpackRollAttackArea.relativeTo;
                                        value7 = ((relativeTo19.cy + relativeTo19.yr) * 24.0) - backpackRollAttackArea.relativeTo.hei * 0.5 + backpackRollAttackArea.y;
                                    } else {
                                        var relativeTo21: Entity;
                                        relativeTo21 = backpackRollAttackArea.relativeTo;
                                        value7 = ((relativeTo21.cy + relativeTo21.yr) * 24.0) - relativeTo21.hei * 0.5 + backpackRollAttackArea.y;
                                    }
                                }
                                flag9 = value7 >= ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - e1.hei * 0.5) - backpackRollAttackArea.heiPx * 0.5;
                            } else {
                                flag9 = false;
                            }
                            if (flag9) {
                                var value8: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value8 = backpackRollAttackArea.y;
                                } else {
                                    if (backpackRollAttackArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo23: Entity;
                                        relativeTo23 = backpackRollAttackArea.relativeTo;
                                        value8 = ((relativeTo23.cy + relativeTo23.yr) * 24.0) - backpackRollAttackArea.relativeTo.hei * 0.5 + backpackRollAttackArea.y;
                                    } else {
                                        var relativeTo25: Entity;
                                        relativeTo25 = backpackRollAttackArea.relativeTo;
                                        value8 = ((relativeTo25.cy + relativeTo25.yr) * 24.0) - relativeTo25.hei * 0.5 + backpackRollAttackArea.y;
                                    }
                                }
                                flag5 = value8 < ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) + e1.hei * 0.5) + backpackRollAttackArea.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                        }
                    } else {
                        if (backpackRollAttackArea.isCircle) {
                            if (backpackRollAttackArea.relativeTo == null) {
                                cx = backpackRollAttackArea.x;
                            } else {
                                var relativeTo26: Entity;
                                relativeTo26 = backpackRollAttackArea.relativeTo;
                                cx = (relativeTo26.cx + relativeTo26.xr) * 24.0 + backpackRollAttackArea.x * backpackRollAttackArea.relativeTo.dir;
                            }
                            var value9: Float;
                            if (backpackRollAttackArea.relativeTo == null) {
                                value9 = backpackRollAttackArea.y;
                            } else {
                                if (backpackRollAttackArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo29: Entity;
                                    relativeTo29 = backpackRollAttackArea.relativeTo;
                                    value9 = (relativeTo29.cy + relativeTo29.yr) * 24.0 - backpackRollAttackArea.relativeTo.hei * 0.5 + backpackRollAttackArea.y;
                                } else {
                                    var relativeTo31: Entity;
                                    relativeTo31 = backpackRollAttackArea.relativeTo;
                                    value9 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - relativeTo31.hei * 0.5 + backpackRollAttackArea.y;
                                }
                            }
                            var value10: Float;
                            value10 = (e1.cx + e1.xr) * 24.0;
                            var value11: Float;
                            value11 = ((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5;
                            flag5 = (cx - value10) * (cx - value10) + (value9 - value11) * (value9 - value11) <= ((backpackRollAttackArea.widPx / 24.0 * 24.0 * 0.5) + e1.radius) * ((backpackRollAttackArea.widPx / 24.0) * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (backpackRollAttackArea.relativeTo == null) {
                                cx = backpackRollAttackArea.x;
                            } else {
                                var relativeTo32: Entity;
                                relativeTo32 = backpackRollAttackArea.relativeTo;
                                cx = (relativeTo32.cx + relativeTo32.xr) * 24.0 + backpackRollAttackArea.x * backpackRollAttackArea.relativeTo.dir;
                            }
                            var flag10: Bool;
                            if (((e1.cx + e1.xr) * 24.0) >= (cx - backpackRollAttackArea.widPx * 0.5) - e1.radius * 0.75) {
                                var value12: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value12 = backpackRollAttackArea.x;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = backpackRollAttackArea.relativeTo;
                                    value12 = (relativeTo34.cx + relativeTo34.xr) * 24.0 + backpackRollAttackArea.x * backpackRollAttackArea.relativeTo.dir;
                                }
                                flag10 = (e1.cx + e1.xr) * 24.0 < (value12 + backpackRollAttackArea.widPx * 0.5) + e1.radius * 0.75;
                            } else {
                                flag10 = false;
                            }
                            var flag12: Bool;
                            if (flag10) {
                                var value13: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value13 = backpackRollAttackArea.y;
                                } else {
                                    if (backpackRollAttackArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo37: Entity;
                                        relativeTo37 = backpackRollAttackArea.relativeTo;
                                        var cy25: Float;
                                        cy25 = relativeTo37.cy;
                                        var value14: Float;
                                        value14 = cy25 + relativeTo37.yr;
                                        value13 = value14 * 24.0 - backpackRollAttackArea.relativeTo.hei * 0.5 + backpackRollAttackArea.y;
                                    } else {
                                        var relativeTo39: Entity;
                                        relativeTo39 = backpackRollAttackArea.relativeTo;
                                        var cy27: Float;
                                        cy27 = relativeTo39.cy;
                                        var value15: Float;
                                        value15 = cy27 + relativeTo39.yr;
                                        value13 = value15 * 24.0 - relativeTo39.hei * 0.5 + backpackRollAttackArea.y;
                                    }
                                }
                                var e1Cy16: Float;
                                e1Cy16 = e1.cy;
                                var value16: Float;
                                value16 = (e1Cy16 + e1.yr) * 24.0;
                                var value17: Float;
                                value17 = value16 - e1.hei * 0.5;
                                var value18: Float;
                                value18 = value13 - backpackRollAttackArea.heiPx * 0.5;
                                flag12 = value17 >= value18 - e1.radius * 0.75;
                            } else {
                                flag12 = false;
                            }
                            if (flag12) {
                                var value19: Float;
                                if (backpackRollAttackArea.relativeTo == null) {
                                    value19 = backpackRollAttackArea.y;
                                } else {
                                    if (backpackRollAttackArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo41: Entity;
                                        relativeTo41 = backpackRollAttackArea.relativeTo;
                                        var cy29: Float;
                                        cy29 = relativeTo41.cy;
                                        var value20: Float;
                                        value20 = cy29 + relativeTo41.yr;
                                        value19 = value20 * 24.0 - backpackRollAttackArea.relativeTo.hei * 0.5 + backpackRollAttackArea.y;
                                    } else {
                                        var relativeTo43: Entity;
                                        relativeTo43 = backpackRollAttackArea.relativeTo;
                                        var cy31: Float;
                                        cy31 = relativeTo43.cy;
                                        var value21: Float;
                                        value21 = cy31 + relativeTo43.yr;
                                        value19 = value21 * 24.0 - relativeTo43.hei * 0.5 + backpackRollAttackArea.y;
                                    }
                                }
                                var e1Cy18: Float;
                                e1Cy18 = e1.cy;
                                var value22: Float;
                                value22 = (e1Cy18 + e1.yr) * 24.0;
                                var value23: Float;
                                value23 = value22 - e1.hei * 0.5;
                                var value24: Float;
                                value24 = value19 + backpackRollAttackArea.heiPx * 0.5;
                                flag5 = value23 < value24 + e1.radius * 0.75;
                            } else {
                                flag5 = false;
                            }
                        }
                    }
                }
            } else {
                flag5 = false;
            }
            var flag14: Bool;
            if (flag5 && e1.canBeHit()) {
                var map: LevelMap = this.hero._level.map;
                var e1Cx19: Int = e1.cx;
                var e1Cy19: Int = e1.cy;
                var flag15: Bool;
                if (e1Cx19 >= 0 && e1Cx19 < map.wid && e1Cy19 >= 0 && e1Cy19 < map.hei) {
                    flag15 = map.collisions[e1Cx19 + e1Cy19 * map.wid] & 1 != 0;
                } else {
                    flag15 = true;
                }
                if (!flag15) {
                    var hero12: Entity;
                    hero12 = this.hero;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var flag17: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        flag17 = false;
                    } else {
                        var levelMap: LevelMap = (hero12._level == null ? null : hero12._level.map);
                        var e1Cx20: Int;
                        e1Cx20 = e1.cx;
                        var e1Cy20: Int;
                        e1Cy20 = e1.cy;
                        if (e1Cx20 >= 0 && e1Cx20 < levelMap.wid && e1Cy20 >= 0 && e1Cy20 < levelMap.hei) {
                            flag17 = levelMap.collisions[e1Cx20 + e1Cy20 * levelMap.wid] & 1 != 0;
                        } else {
                            flag17 = true;
                        }
                    }
                    if (flag17) {
                        flag14 = hero12.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || hero12.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        cx = hero12.cx;
                        cx += hero12.xr;
                        cx *= 24.0;
                        cx /= 24.0;
                        var cx2: Int;
                        cx2 = Std.int(cx);
                        var cy33: Float;
                        cy33 = hero12.cy;
                        var value25: Float;
                        value25 = (cy33 + hero12.yr) * 24.0;
                        var n4: Int;
                        n4 = Std.int((value25 - hero12.hei * 0.5) / 24.0);
                        var e1Cx23: Float;
                        e1Cx23 = e1.cx;
                        var n5: Int;
                        n5 = Std.int((e1Cx23 + e1.xr) * 24.0 / 24.0);
                        var e1Cy23: Float;
                        e1Cy23 = e1.cy;
                        var value26: Float;
                        value26 = (e1Cy23 + e1.yr) * 24.0;
                        var n6: Int;
                        n6 = Std.int((value26 - e1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var cx3: Int;
                            cx3 = cx2;
                            var n7: Int;
                            n7 = n4;
                            var n: Int;
                            n = n5;
                            var n8: Int;
                            n8 = n6;
                            var levelMap2: LevelMap = (hero12._level == null ? null : hero12._level.map);
                            var flag18: Bool;
                            flag18 = (cx2 >= 0 && cx2 < levelMap2.wid && n4 >= 0 && n4 < levelMap2.hei) && (!(levelMap2.hasColl(cx2, n4) && levelMap2.collisions[cx2 + n4 * levelMap2.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (hero12._level == null ? null : hero12._level.map); cx2 >= 0 && cx2 < probeMap.wid && n4 >= 0 && n4 < probeMap.hei && (probeMap.collisions[cx2 + n4 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(cx2, n4 + 1)) || ({ var probeY: Int = n4 - 1; cx2 >= 0 && cx2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[cx2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var flag19: Bool;
                            if (!flag18) {
                                var levelMap3: LevelMap = (hero12._level == null ? null : hero12._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var n9: Int;
                                n9 = cx2 + n4 * levelMap3.wid;
                                if (n9 >= levelMap3.fastSpots.length) {
                                    flag19 = false;
                                } else {
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap3.fastSpots[n9];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag19 = true; } else { flag19 = false; }
                                }
                            } else {
                                flag19 = true;
                            }
                            var flag20: Bool;
                            if (flag19) {
                                var levelMap4: LevelMap = (hero12._level == null ? null : hero12._level.map);
                                var flag11: Bool;
                                flag11 = (n5 >= 0 && n5 < levelMap4.wid && n6 >= 0 && n6 < levelMap4.hei) && (!(levelMap4.hasColl(n5, n6) && levelMap4.collisions[n5 + n6 * levelMap4.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (hero12._level == null ? null : hero12._level.map); n5 >= 0 && n5 < probeMap.wid && n6 >= 0 && n6 < probeMap.hei && (probeMap.collisions[n5 + n6 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n5, n6 + 1)) || ({ var probeY: Int = n6 - 1; n5 >= 0 && n5 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n5 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                var flag21: Bool;
                                if (!flag11) {
                                    var levelMap5: LevelMap = (hero12._level == null ? null : hero12._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var n10: Int;
                                    n10 = n5 + n6 * levelMap5.wid;
                                    if (n10 >= levelMap5.fastSpots.length) {
                                        flag21 = false;
                                    } else {
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap5.fastSpots[n10];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag21 = true; } else { flag21 = false; }
                                    }
                                } else {
                                    flag21 = true;
                                }
                                flag20 = !flag21;
                            } else {
                                flag20 = true;
                            }
                            if (flag20) {
                                flag14 = false;
                            } else {
                                var n11: Int;
                                n11 = n6 - n4;
                                var n12: Int;
                                n12 = n5 - cx2;
                                var n13: Int;
                                n13 = (n11 < 0 ? -n11 : n11);
                                var n14: Int;
                                n14 = (n12 < 0 ? -n12 : n12);
                                var flag22: Bool;
                                flag22 = n13 > n14;
                                if (flag22) {
                                    cx3 = n4;
                                    n7 = cx2;
                                    n = n6;
                                    n8 = n5;
                                }
                                if (n < cx3) {
                                    var cx4: Int;
                                    cx4 = cx3;
                                    cx3 = n;
                                    n = cx4;
                                    var n15: Int;
                                    n15 = n7;
                                    n7 = n8;
                                    n8 = n15;
                                }
                                var n16: Int;
                                n16 = n - cx3;
                                var n17: Int;
                                n17 = n8 - n7;
                                var n18: Int;
                                var n19: Int = (n17 < 0 ? -n17 : n17);
                                n18 = Math.floor(n19);
                                var n20: Int;
                                n20 = Math.floor(n16 / 2.0);
                                var n2: Int;
                                n2 = n7;
                                var n3: Int;
                                n3 = (n7 < n8 ? 1 : -1);
                                var flag23: Bool;
                                flag23 = true;
                                if (flag22) {
                                    for (i in cx3...n + 1) {
                                        var levelMap6: LevelMap = (hero12._level == null ? null : hero12._level.map);
                                        var flag13: Bool;
                                        flag13 = (n2 >= 0 && n2 < levelMap6.wid && i >= 0 && i < levelMap6.hei) && (!(levelMap6.hasColl(n2, i) && levelMap6.collisions[n2 + i * levelMap6.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (hero12._level == null ? null : hero12._level.map); n2 >= 0 && n2 < probeMap.wid && i >= 0 && i < probeMap.hei && (probeMap.collisions[n2 + i * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n2, i + 1)) || ({ var probeY: Int = i - 1; n2 >= 0 && n2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                        var flag16: Bool;
                                        if (!flag13) {
                                            var levelMap7: LevelMap = (hero12._level == null ? null : hero12._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var n21: Int;
                                            n21 = n2 + i * levelMap7.wid;
                                            if (n21 >= levelMap7.fastSpots.length) {
                                                flag16 = false;
                                            } else {
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap7.fastSpots[n21];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag16 = true; } else { flag16 = false; }
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                        if (!flag16) {
                                            flag23 = false;
                                            break;
                                        }
                                        var n22: Int;
                                        n22 = n20 - n18;
                                        n20 = n22;
                                        if (n22 < 0) {
                                            n2 += n3;
                                            n20 += n16;
                                        }
                                    }
                                } else {
                                    for (i2 in cx3...n + 1) {
                                        var levelMap8: LevelMap = (hero12._level == null ? null : hero12._level.map);
                                        var flag24: Bool;
                                        flag24 = (i2 >= 0 && i2 < levelMap8.wid && n2 >= 0 && n2 < levelMap8.hei) && (!(levelMap8.hasColl(i2, n2) && levelMap8.collisions[i2 + n2 * levelMap8.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (hero12._level == null ? null : hero12._level.map); i2 >= 0 && i2 < probeMap.wid && n2 >= 0 && n2 < probeMap.hei && (probeMap.collisions[i2 + n2 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(i2, n2 + 1)) || ({ var probeY: Int = n2 - 1; i2 >= 0 && i2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[i2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                        var flag25: Bool;
                                        if (!flag24) {
                                            var levelMap9: LevelMap = (hero12._level == null ? null : hero12._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var n23: Int;
                                            n23 = i2 + n2 * levelMap9.wid;
                                            if (n23 >= levelMap9.fastSpots.length) {
                                                flag25 = false;
                                            } else {
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap9.fastSpots[n23];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag25 = true; } else { flag25 = false; }
                                            }
                                        } else {
                                            flag25 = true;
                                        }
                                        if (!flag25) {
                                            flag23 = false;
                                            break;
                                        }
                                        var n24: Int;
                                        n24 = n20 - n18;
                                        n20 = n24;
                                        if (n24 < 0) {
                                            n2 += n3;
                                            n20 += n16;
                                        }
                                    }
                                }
                                flag14 = flag23;
                            }
                        } else {
                            var cx5: Int;
                            cx5 = cx2;
                            var n25: Int;
                            n25 = n4;
                            var n26: Int;
                            n26 = n5;
                            var n27: Int;
                            n27 = n6;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? hero12.isPositionEmptyWithoutOneWay : hero12.isPositionEmpty);
                            if (!(isPositionEmptyWithoutOneWay(cx2, n4) && isPositionEmptyWithoutOneWay(n5, n6))) {
                                flag14 = false;
                            } else {
                                var n28: Int;
                                n28 = n6 - n4;
                                var n29: Int;
                                n29 = n5 - cx2;
                                var n30: Int;
                                n30 = (n28 < 0 ? -n28 : n28);
                                var n31: Int;
                                n31 = (n29 < 0 ? -n29 : n29);
                                var flag26: Bool;
                                flag26 = n30 > n31;
                                if (flag26) {
                                    cx5 = n4;
                                    n25 = cx2;
                                    n26 = n6;
                                    n27 = n5;
                                }
                                if (n26 < cx5) {
                                    var cx6: Int;
                                    cx6 = cx5;
                                    cx5 = n26;
                                    n26 = cx6;
                                    var n32: Int;
                                    n32 = n25;
                                    n25 = n27;
                                    n27 = n32;
                                }
                                var n33: Int;
                                n33 = n26 - cx5;
                                var n34: Int;
                                n34 = n27 - n25;
                                var n35: Int;
                                var n36: Int = (n34 < 0 ? -n34 : n34);
                                n35 = Math.floor(n36);
                                var n37: Int;
                                n37 = Math.floor(n33 / 2.0);
                                var n38: Int;
                                n38 = n25;
                                var n39: Int;
                                n39 = (n25 < n27 ? 1 : -1);
                                var flag27: Bool;
                                flag27 = true;
                                if (flag26) {
                                    for (i3 in cx5...n26 + 1) {
                                        var flag28: Bool;
                                        flag28 = isPositionEmptyWithoutOneWay(n38, i3);
                                        if (!flag28) {
                                            flag27 = false;
                                            break;
                                        }
                                        var n40: Int;
                                        n40 = n37 - n35;
                                        n37 = n40;
                                        if (n40 < 0) {
                                            n38 += n39;
                                            n37 += n33;
                                        }
                                    }
                                } else {
                                    for (i4 in cx5...n26 + 1) {
                                        var flag29: Bool;
                                        flag29 = isPositionEmptyWithoutOneWay(i4, n38);
                                        if (!flag29) {
                                            flag27 = false;
                                            break;
                                        }
                                        var n41: Int;
                                        n41 = n37 - n35;
                                        n37 = n41;
                                        if (n41 < 0) {
                                            n38 += n39;
                                            n37 += n33;
                                        }
                                    }
                                }
                                flag14 = flag27;
                            }
                        }
                    }
                } else {
                    flag14 = true;
                }
            } else {
                flag14 = false;
            }
            if (flag14 && !e1.cd.fastCheck.exists(1237319680)) {
                var fx2: Fx = this.hero._level.fx;
                var p: HSprite = fx2.playWeaponFx(e1, "fxRollslashhit", 1.0, null, null, null);
                p.alpha = 0.9;
                var add: h2d.BlendMode = h2d.BlendMode.Add;
                p.blendMode = add;
                this.backpackHit(e1);
                this.hero.setPerkCooldownS(null, "P_Backpack_Melee", cast((cast Data.item.byId.get("P_Backpack_Melee") : Rows.ItemRow2).props.cooldown, Float));
            }
        }
    }

    public function backpackHit(e: Entity): Void {
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[0];
        if (backpackWeapon != null && !backpackWeapon.destroyed) {
            backpackWeapon.cancelChain();
            backpackWeapon.set_attackSpeed(1.0);
            backpackWeapon.hitFromWeapon(e);
            this.hero.heroSignals.backpackWeaponHitSignal.dispatch(backpackWeapon, e);
            return;
        }
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        super.onOwnerCooldownEnd(k, subIndex);
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[0];
        if (k == "backpackHoldedRangedExecute" && this.heldChargeBackpackWeapon != null) {
            this.heldChargeBackpackWeapon.interrupt();
            this.heldChargeBackpackWeapon = null;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.hero.affects[3].length > 0 && (this.hero.inventory.hasItem("P_Backpack_Melee") || this.hero.inventory.hasItem("P_Backpack_Ranged") || this.hero.inventory.hasItem("P_Backpack_Shield"))) {
            this.updateBackpackEffects();
        }
    }

    public override function onWeaponUse(w: tool.Cooldown.Weapon, slot: Int): Void {
        super.onWeaponUse(w, slot);
        if (slot == 0) {
            var hero2: en.Hero = this.hero;
            var user: User = (hero2._level == null ? null : hero2._level.game.user);
            if (user.tutorial.complete("attackM") && hero2.tutoTip != null) {
                hero2.tutoTip.hide();
            }
        }
        if (slot == 1) {
            var hero3: en.Hero = this.hero;
            var user2: User = (hero3._level == null ? null : hero3._level.game.user);
            if (user2.tutorial.complete("attackS") && hero3.tutoTip != null) {
                hero3.tutoTip.hide();
            }
        }
    }

    public override function updateTutorials(): Void {
        super.updateTutorials();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && Main.ME.options.controlTuto && !this.hero._level.game.isScoring() && this.hero._level.map.infos.id == "PrisonStart") {
            if (this.mainWeapons[0] != null && this.hero._level.game.user.tutorial.tryToStart("attackM")) {
                this.hero.createTutoControlTip(this.weaponInputs[0], GetText.inlineL113(Lang.t, "Arme principale", null));
            }
            if (this.mainWeapons[1] != null && this.hero._level.game.user.tutorial.tryToStart("attackS")) {
                this.hero.createTutoControlTip(this.weaponInputs[1], GetText.inlineL113(Lang.t, "Arme secondaire", null));
            }
        }
    }
}
