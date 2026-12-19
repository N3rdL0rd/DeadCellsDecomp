// This file has been completely decompiled.
package tool.hero.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;
class BeheadedWeaponsManager extends tool.hero.HeroWeaponsManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.weap.BeheadedWeaponsManager);

    public var heldChargeBackpackWeapon: tool.Cooldown.Weapon;
    public var backpackRollParryArea: tool.Area;
    public var backpackRollAttackArea: tool.Area;
    public var bulletsFired: Array<en.Bullet>;

    public function new(h: en.Hero) {
        this.bulletsFired = ([] : Array<en.Bullet>);
        super(h);
    }

    public override function init(): Void {
        this.initWeapons();
        super.init();
    }

    public function initWeapons(): Void {
        var var1: Array<tool.Cooldown.Weapon> = ([] : Array<tool.Cooldown.Weapon>);
        var1[1] = cast null;
        this.mainWeapons = var1;
        var var6: Array<tool.Cooldown.Weapon> = ([] : Array<tool.Cooldown.Weapon>);
        var6[0] = cast null;
        this.backpackWeapons = var6;
        var var10: Array<Int> = ([] : Array<Int>);
        var10[1] = cast(null, Int);
        this.weaponInputs = var10;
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
        var var32: Float;
        if (this.hero.inventory.hasItem(mutation)) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(mutation);
            prct = cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * (this.hero.getRelevantPerkTier(mutation) - 1);
            if (inf.commonProps.scaledValueCap != null && cast(inf.commonProps.scaledValueCap, Float) > 0.0) {
                commonPropsScaledValueCap = cast(inf.commonProps.scaledValueCap, Float);
                if (prct < 0.0) {
                    var32 = 0.0;
                } else {
                    if (commonPropsScaledValueCap < prct) {
                        var32 = commonPropsScaledValueCap;
                    } else {
                        var32 = prct;
                    }
                }
                prct = var32;
            }
        } else {
            return 1.0;
        }
        return prct;
    };
        var group2: Null<Int> = weapon.item.getGroup();
        if (group2 == null) {
            return 1.0;
        }
        var var9: Int = cast(group2, Int);
        switch (var9) {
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
        var var29: String;
        for (id in 0...mainWeaponsLength2) {
            weapon = null;
            if (this.hero.inventory.getEquippedWeaponOn(id) != null) {
                var create2: tool.Cooldown.Weapon;
                create2 = tool.Cooldown.Weapon.create(this.hero, this.hero.inventory.getEquippedWeaponOn(id));
                weapon = create2;
                weapon.item.removeAllAffixes("ShopRerolled");
                if (duringHeroInit) {
                    create2.item.restoreAmmoOnReload(this.hero._level);
                }
                var weaponItem: tool.InventItem;
                weaponItem = weapon.item;
                var ammo2: Int;
                ammo2 = weaponItem.ammo;
                var var31: Bool;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    var31 = false;
                } else {
                    var kind2: tool.InventItemKind;
                    kind2 = weaponItem.kind;
                    switch (kind2) {
                        case Weapon(enumParam207):
                            var29 = enumParam207;
                        case Active(enumParam208):
                            var29 = enumParam208;
                        case Talisman(enumParam209):
                            var29 = enumParam209;
                        case BagItem(enumParam210):
                            var29 = enumParam210;
                        case __D_Passive:
                            var29 = null;
                        case Consumable(enumParam211):
                            var29 = enumParam211;
                        case PreciousLoot(enumParam212):
                            var29 = enumParam212;
                        case Meta(enumParam213):
                            var29 = enumParam213;
                        case Perk(enumParam214):
                            var29 = enumParam214;
                        case Skin(enumParam215):
                            var29 = enumParam215;
                        case Head(enumParam216):
                            var29 = enumParam216;
                        case Aspect(enumParam217):
                            var29 = enumParam217;
                        case BossRushStatueUnlock(enumParam218):
                            var29 = enumParam218;
                    }
                    var31 = var29 != null;
                }
                var var36: Bool;
                if (var31) {
                    if (weaponItem._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = weaponItem.kind;
                        switch (kind3) {
                            case Weapon(enumParam219):
                                var29 = enumParam219;
                            case Active(enumParam220):
                                var29 = enumParam220;
                            case Talisman(enumParam221):
                                var29 = enumParam221;
                            case BagItem(enumParam222):
                                var29 = enumParam222;
                            case __D_Passive:
                                var29 = null;
                            case Consumable(enumParam223):
                                var29 = enumParam223;
                            case PreciousLoot(enumParam224):
                                var29 = enumParam224;
                            case Meta(enumParam225):
                                var29 = enumParam225;
                            case Perk(enumParam226):
                                var29 = enumParam226;
                            case Skin(enumParam227):
                                var29 = enumParam227;
                            case Head(enumParam228):
                                var29 = enumParam228;
                            case Aspect(enumParam229):
                                var29 = enumParam229;
                            case BossRushStatueUnlock(enumParam230):
                                var29 = enumParam230;
                        }
                        weaponItem._itemData = dataItem.byId.get(var29);
                    }
                    var36 = weaponItem._itemData.commonProps.ammo != null;
                } else {
                    var36 = false;
                }
                var var40: Int;
                if (var36) {
                    var maxAmmo: Int;
                    maxAmmo = weaponItem.getMaxAmmo();
                    var var41: Int;
                    if (ammo2 < 0) {
                        var41 = 0;
                    } else {
                        if (maxAmmo < ammo2) {
                            var41 = maxAmmo;
                        } else {
                            var41 = ammo2;
                        }
                    }
                    var40 = var41;
                } else {
                    var40 = ammo2;
                }
                weaponItem.ammo = var40;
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
            var var161: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var161 = false;
            } else {
                var kind4: tool.InventItemKind;
                kind4 = backpackWeaponItem.kind;
                switch (kind4) {
                    case Weapon(enumParam231):
                        var29 = enumParam231;
                    case Active(enumParam232):
                        var29 = enumParam232;
                    case Talisman(enumParam233):
                        var29 = enumParam233;
                    case BagItem(enumParam234):
                        var29 = enumParam234;
                    case __D_Passive:
                        var29 = null;
                    case Consumable(enumParam235):
                        var29 = enumParam235;
                    case PreciousLoot(enumParam236):
                        var29 = enumParam236;
                    case Meta(enumParam237):
                        var29 = enumParam237;
                    case Perk(enumParam238):
                        var29 = enumParam238;
                    case Skin(enumParam239):
                        var29 = enumParam239;
                    case Head(enumParam240):
                        var29 = enumParam240;
                    case Aspect(enumParam241):
                        var29 = enumParam241;
                    case BossRushStatueUnlock(enumParam242):
                        var29 = enumParam242;
                }
                var161 = var29 != null;
            }
            var var187: Bool;
            if (var161) {
                if (backpackWeaponItem._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = backpackWeaponItem.kind;
                    switch (kind5) {
                        case Weapon(enumParam243):
                            var29 = enumParam243;
                        case Active(enumParam244):
                            var29 = enumParam244;
                        case Talisman(enumParam245):
                            var29 = enumParam245;
                        case BagItem(enumParam246):
                            var29 = enumParam246;
                        case __D_Passive:
                            var29 = null;
                        case Consumable(enumParam247):
                            var29 = enumParam247;
                        case PreciousLoot(enumParam248):
                            var29 = enumParam248;
                        case Meta(enumParam249):
                            var29 = enumParam249;
                        case Perk(enumParam250):
                            var29 = enumParam250;
                        case Skin(enumParam251):
                            var29 = enumParam251;
                        case Head(enumParam252):
                            var29 = enumParam252;
                        case Aspect(enumParam253):
                            var29 = enumParam253;
                        case BossRushStatueUnlock(enumParam254):
                            var29 = enumParam254;
                    }
                    backpackWeaponItem._itemData = dataItem2.byId.get(var29);
                }
                var187 = backpackWeaponItem._itemData.commonProps.ammo != null;
            } else {
                var187 = false;
            }
            var var191: Int;
            if (var187) {
                var maxAmmo2: Int;
                maxAmmo2 = backpackWeaponItem.getMaxAmmo();
                var var190: Int;
                if (ammo3 < 0) {
                    var190 = 0;
                } else {
                    if (maxAmmo2 < ammo3) {
                        var190 = maxAmmo2;
                    } else {
                        var190 = ammo3;
                    }
                }
                var191 = var190;
            } else {
                var191 = ammo3;
            }
            backpackWeaponItem.ammo = var191;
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
        var hero2: en.Hero = this.hero;
        var spdComboKills2: Float = hero2.spdComboKills;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = hero2.get_infos().props;
        var var25: Float;
        if (spdComboKills2 >= props2.speedComboMaxMobs) {
            var25 = 1.0;
        } else {
            var25 = (hero2.spdComboKills >= hero2.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
        }
        if (var25 >= 0.5) {
            var propsSpeedComboDecayTime: Float = this.hero.get_infos().props.speedComboDecayTime;
            var var11: Null<Int>;
            if (this.hero.inventory.hasItem("P_SpeedBuff")) {
                var11 = (cast Data.item.byId.get("P_SpeedBuff") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
            } else {
                var11 = 1;
            }
            var var41: Float = propsSpeedComboDecayTime * cast(var11, Int);
            var var53: Null<Int>;
            if (this.hero.inventory.hasItem("ASP_GottaGoFast")) {
                var53 = (cast Data.item.byId.get("ASP_GottaGoFast") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.count;
            } else {
                var53 = 1;
            }
            var duration: Float = var41 * cast(var53, Int);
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
        var group2: Null<Int> = backpackItem.getGroup();
        if (group2 != null) {
            var var10: Int = cast(group2, Int);
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            switch (var10) {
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
            var var7: Int = cast(group, Int);
            switch (var7) {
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
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_Backpack_Ranged");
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
            var dynamicCharge2: Int = backpackWeapon.get_curSkillInf().dynamicCharge;
            if (dynamicCharge2 == 1) {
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
        var hero2: en.Hero = this.hero;
        if (hero2.life <= 0 || hero2.destroyed || this.backpackRollAttackArea == null) {
            return;
        }
        var hero3: en.Hero = this.hero;
        var e: tool.Team.TeamIterator;
        if (hero3._team == null) {
            e = null;
        } else {
            var var96: tool.Team = hero3._team;
            e = var96.opponentsIterator.reset(var96);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var16: Float;
            var var15: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                var hero4: en.Hero = this.hero;
                var cx2: Int = hero4.cx;
                var16 = hero4.cx;
                var xr2: Float = hero4.xr;
                var16 += hero4.xr;
                var16 *= 24.0;
                var hero5: en.Hero = this.hero;
                var16 -= this.hero.radius * 0.5;
                var e1Cx: Int = e1.cx;
                var e1Cx2: Float = e1.cx;
                var e1Xr: Float = e1.xr;
                var var110: Float = e1Cx2 + e1.xr;
                var e1Radius: Float = e1.radius;
                var15 = var16 <= var110 * 24.0 + e1.radius * 0.5;
            } else {
                var15 = false;
            }
            var var21: Bool;
            if (var15) {
                var hero6: en.Hero = this.hero;
                var cx3: Int = hero6.cx;
                var16 = hero6.cx;
                var xr3: Float = hero6.xr;
                var16 += hero6.xr;
                var16 *= 24.0;
                var hero7: en.Hero = this.hero;
                var16 += this.hero.radius * 0.5;
                var e1Cx3: Int = e1.cx;
                var e1Cx4: Float = e1.cx;
                var e1Xr2: Float = e1.xr;
                var var127: Float = e1Cx4 + e1.xr;
                var e1Radius2: Float = e1.radius;
                var21 = var16 >= var127 * 24.0 - e1.radius * 0.5;
            } else {
                var21 = false;
            }
            var var22: Bool;
            if (var21) {
                var hero8: en.Hero = this.hero;
                var cy2: Int = hero8.cy;
                var16 = hero8.cy;
                var yr2: Float = hero8.yr;
                var16 += hero8.yr;
                var16 *= 24.0;
                var hero9: en.Hero = this.hero;
                var16 -= this.hero.hei;
                var e1Cy: Int = e1.cy;
                var e1Cy2: Float = e1.cy;
                var e1Yr: Float = e1.yr;
                var22 = var16 <= (e1Cy2 + e1.yr) * 24.0;
            } else {
                var22 = false;
            }
            var var23: Bool;
            if (var22) {
                var hero10: en.Hero = this.hero;
                var cy3: Int = hero10.cy;
                var16 = hero10.cy;
                var yr3: Float = hero10.yr;
                var16 += hero10.yr;
                var16 *= 24.0;
                var e1Cy3: Int = e1.cy;
                var e1Cy4: Float = e1.cy;
                var e1Yr2: Float = e1.yr;
                var23 = var16 >= (e1Cy4 + e1.yr) * 24.0 - e1.hei;
            } else {
                var23 = false;
            }
            var var162: Bool;
            if (var23) {
                var backpackRollAttackArea2: tool.Area = this.backpackRollAttackArea;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (backpackRollAttackArea2.isCircle) {
                            var var165: Float;
                            if (backpackRollAttackArea2.relativeTo == null) {
                                var165 = backpackRollAttackArea2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = backpackRollAttackArea2.relativeTo;
                                var cx4: Int;
                                cx4 = relativeTo3.cx;
                                var cx5: Float;
                                cx5 = relativeTo3.cx;
                                var xr4: Float;
                                xr4 = relativeTo3.xr;
                                var var172: Float;
                                var172 = (cx5 + relativeTo3.xr) * 24.0;
                                var relativeTo2: Entity;
                                relativeTo2 = backpackRollAttackArea2.relativeTo;
                                var165 = var172 + backpackRollAttackArea2.x * backpackRollAttackArea2.relativeTo.dir;
                            }
                            var e1Cx5: Int;
                            e1Cx5 = e1.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var var182: Float;
                            var182 = (e1Cx6 + e1.xr) * 24.0;
                            var e1Radius3: Float;
                            e1Radius3 = e1.radius;
                            var var184: Float;
                            var184 = var182 - e1.radius;
                            var widPx2: Float;
                            widPx2 = backpackRollAttackArea2.widPx;
                            var var27: Bool;
                            if (var165 >= var184 - backpackRollAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var195: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var195 = backpackRollAttackArea2.x;
                                } else {
                                    var relativeTo4: Entity;
                                    relativeTo4 = backpackRollAttackArea2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo4.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo4.cx;
                                    var xr5: Float;
                                    xr5 = relativeTo4.xr;
                                    var var202: Float;
                                    var202 = (cx7 + relativeTo4.xr) * 24.0;
                                    var relativeTo5: Entity;
                                    relativeTo5 = backpackRollAttackArea2.relativeTo;
                                    var195 = var202 + backpackRollAttackArea2.x * backpackRollAttackArea2.relativeTo.dir;
                                }
                                var e1Cx7: Int;
                                e1Cx7 = e1.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e1.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e1.xr;
                                var var213: Float;
                                var213 = (e1Cx8 + e1.xr) * 24.0;
                                var e1Radius4: Float;
                                e1Radius4 = e1.radius;
                                var var215: Float;
                                var215 = var213 + e1.radius;
                                var widPx3: Float;
                                widPx3 = backpackRollAttackArea2.widPx;
                                var27 = var195 < var215 + backpackRollAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var27 = false;
                            }
                            var var31: Bool;
                            if (var27) {
                                var var226: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var226 = backpackRollAttackArea2.y;
                                } else {
                                    var relativeTo6: Entity;
                                    relativeTo6 = backpackRollAttackArea2.relativeTo;
                                    if (backpackRollAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo7: Entity;
                                        relativeTo7 = backpackRollAttackArea2.relativeTo;
                                        var cy4: Int;
                                        cy4 = relativeTo7.cy;
                                        var cy5: Float;
                                        cy5 = relativeTo7.cy;
                                        var yr4: Float;
                                        yr4 = relativeTo7.yr;
                                        var var239: Float;
                                        var239 = (cy5 + relativeTo7.yr) * 24.0;
                                        var relativeTo8: Entity;
                                        relativeTo8 = backpackRollAttackArea2.relativeTo;
                                        var226 = var239 - backpackRollAttackArea2.relativeTo.hei * 0.5 + backpackRollAttackArea2.y;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = backpackRollAttackArea2.relativeTo;
                                        var cy6: Int;
                                        cy6 = relativeTo9.cy;
                                        var cy7: Float;
                                        cy7 = relativeTo9.cy;
                                        var yr5: Float;
                                        yr5 = relativeTo9.yr;
                                        var var252: Float;
                                        var252 = (cy7 + relativeTo9.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = relativeTo9.hei;
                                        var226 = var252 - relativeTo9.hei * 0.5 + backpackRollAttackArea2.y;
                                    }
                                }
                                var e1Cy5: Int;
                                e1Cy5 = e1.cy;
                                var e1Cy6: Float;
                                e1Cy6 = e1.cy;
                                var e1Yr3: Float;
                                e1Yr3 = e1.yr;
                                var var263: Float;
                                var263 = (e1Cy6 + e1.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var267: Float;
                                var267 = var263 - e1.hei * 0.5;
                                var e1Hei2: Float;
                                e1Hei2 = e1.hei;
                                var var271: Float;
                                var271 = var267 - e1.hei * 0.5;
                                var widPx4: Float;
                                widPx4 = backpackRollAttackArea2.widPx;
                                var31 = var226 >= var271 - backpackRollAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var31 = false;
                            }
                            if (var31) {
                                var var283: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var283 = backpackRollAttackArea2.y;
                                } else {
                                    var relativeTo10: Entity;
                                    relativeTo10 = backpackRollAttackArea2.relativeTo;
                                    if (backpackRollAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo11: Entity;
                                        relativeTo11 = backpackRollAttackArea2.relativeTo;
                                        var cy8: Int;
                                        cy8 = relativeTo11.cy;
                                        var cy9: Float;
                                        cy9 = relativeTo11.cy;
                                        var yr6: Float;
                                        yr6 = relativeTo11.yr;
                                        var var299: Float;
                                        var299 = (cy9 + relativeTo11.yr) * 24.0;
                                        var relativeTo12: Entity;
                                        relativeTo12 = backpackRollAttackArea2.relativeTo;
                                        var283 = var299 - backpackRollAttackArea2.relativeTo.hei * 0.5 + backpackRollAttackArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = backpackRollAttackArea2.relativeTo;
                                        var cy10: Int;
                                        cy10 = relativeTo13.cy;
                                        var cy11: Float;
                                        cy11 = relativeTo13.cy;
                                        var yr7: Float;
                                        yr7 = relativeTo13.yr;
                                        var var312: Float;
                                        var312 = (cy11 + relativeTo13.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = relativeTo13.hei;
                                        var283 = var312 - relativeTo13.hei * 0.5 + backpackRollAttackArea2.y;
                                    }
                                }
                                var e1Cy7: Int;
                                e1Cy7 = e1.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e1.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e1.yr;
                                var var323: Float;
                                var323 = (e1Cy8 + e1.yr) * 24.0;
                                var e1Hei3: Float;
                                e1Hei3 = e1.hei;
                                var var327: Float;
                                var327 = var323 - e1.hei * 0.5;
                                var e1Hei4: Float;
                                e1Hei4 = e1.hei;
                                var var331: Float;
                                var331 = var327 + e1.hei * 0.5;
                                var widPx5: Float;
                                widPx5 = backpackRollAttackArea2.widPx;
                                var162 = var283 < var331 + backpackRollAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var162 = false;
                            }
                        } else {
                            var var345: Float;
                            if (backpackRollAttackArea2.relativeTo == null) {
                                var345 = backpackRollAttackArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = backpackRollAttackArea2.relativeTo;
                                var cx8: Int;
                                cx8 = relativeTo14.cx;
                                var cx9: Float;
                                cx9 = relativeTo14.cx;
                                var xr6: Float;
                                xr6 = relativeTo14.xr;
                                var var352: Float;
                                var352 = (cx9 + relativeTo14.xr) * 24.0;
                                var relativeTo15: Entity;
                                relativeTo15 = backpackRollAttackArea2.relativeTo;
                                var345 = var352 + backpackRollAttackArea2.x * backpackRollAttackArea2.relativeTo.dir;
                            }
                            var e1Cx9: Int;
                            e1Cx9 = e1.cx;
                            var e1Cx10: Float;
                            e1Cx10 = e1.cx;
                            var e1Xr5: Float;
                            e1Xr5 = e1.xr;
                            var var363: Float;
                            var363 = (e1Cx10 + e1.xr) * 24.0;
                            var e1Radius5: Float;
                            e1Radius5 = e1.radius;
                            var var365: Float;
                            var365 = var363 - e1.radius;
                            var widPx6: Float;
                            widPx6 = backpackRollAttackArea2.widPx;
                            var var396: Bool;
                            if (var345 >= var365 - backpackRollAttackArea2.widPx * 0.5) {
                                var var371: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var371 = backpackRollAttackArea2.x;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = backpackRollAttackArea2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo16.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo16.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo16.xr;
                                    var var378: Float;
                                    var378 = (cx11 + relativeTo16.xr) * 24.0;
                                    var relativeTo17: Entity;
                                    relativeTo17 = backpackRollAttackArea2.relativeTo;
                                    var371 = var378 + backpackRollAttackArea2.x * backpackRollAttackArea2.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var var389: Float;
                                var389 = (e1Cx12 + e1.xr) * 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                var var391: Float;
                                var391 = var389 + e1.radius;
                                var widPx7: Float;
                                widPx7 = backpackRollAttackArea2.widPx;
                                var396 = var371 < var391 + backpackRollAttackArea2.widPx * 0.5;
                            } else {
                                var396 = false;
                            }
                            var var451: Bool;
                            if (var396) {
                                var var398: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var398 = backpackRollAttackArea2.y;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = backpackRollAttackArea2.relativeTo;
                                    if (backpackRollAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = backpackRollAttackArea2.relativeTo;
                                        var cy12: Int;
                                        cy12 = relativeTo19.cy;
                                        var cy13: Float;
                                        cy13 = relativeTo19.cy;
                                        var yr8: Float;
                                        yr8 = relativeTo19.yr;
                                        var var414: Float;
                                        var414 = (cy13 + relativeTo19.yr) * 24.0;
                                        var relativeTo20: Entity;
                                        relativeTo20 = backpackRollAttackArea2.relativeTo;
                                        var398 = var414 - backpackRollAttackArea2.relativeTo.hei * 0.5 + backpackRollAttackArea2.y;
                                    } else {
                                        var relativeTo21: Entity;
                                        relativeTo21 = backpackRollAttackArea2.relativeTo;
                                        var cy14: Int;
                                        cy14 = relativeTo21.cy;
                                        var cy15: Float;
                                        cy15 = relativeTo21.cy;
                                        var yr9: Float;
                                        yr9 = relativeTo21.yr;
                                        var var427: Float;
                                        var427 = (cy15 + relativeTo21.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = relativeTo21.hei;
                                        var398 = var427 - relativeTo21.hei * 0.5 + backpackRollAttackArea2.y;
                                    }
                                }
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var var438: Float;
                                var438 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei5: Float;
                                e1Hei5 = e1.hei;
                                var var442: Float;
                                var442 = var438 - e1.hei * 0.5;
                                var e1Hei6: Float;
                                e1Hei6 = e1.hei;
                                var var446: Float;
                                var446 = var442 - e1.hei * 0.5;
                                var heiPx2: Float;
                                heiPx2 = backpackRollAttackArea2.heiPx;
                                var451 = var398 >= var446 - backpackRollAttackArea2.heiPx * 0.5;
                            } else {
                                var451 = false;
                            }
                            if (var451) {
                                var var453: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var453 = backpackRollAttackArea2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = backpackRollAttackArea2.relativeTo;
                                    if (backpackRollAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo23: Entity;
                                        relativeTo23 = backpackRollAttackArea2.relativeTo;
                                        var cy16: Int;
                                        cy16 = relativeTo23.cy;
                                        var cy17: Float;
                                        cy17 = relativeTo23.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo23.yr;
                                        var var469: Float;
                                        var469 = (cy17 + relativeTo23.yr) * 24.0;
                                        var relativeTo24: Entity;
                                        relativeTo24 = backpackRollAttackArea2.relativeTo;
                                        var453 = var469 - backpackRollAttackArea2.relativeTo.hei * 0.5 + backpackRollAttackArea2.y;
                                    } else {
                                        var relativeTo25: Entity;
                                        relativeTo25 = backpackRollAttackArea2.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo25.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo25.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo25.yr;
                                        var var482: Float;
                                        var482 = (cy19 + relativeTo25.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = relativeTo25.hei;
                                        var453 = var482 - relativeTo25.hei * 0.5 + backpackRollAttackArea2.y;
                                    }
                                }
                                var e1Cy11: Int;
                                e1Cy11 = e1.cy;
                                var e1Cy12: Float;
                                e1Cy12 = e1.cy;
                                var e1Yr6: Float;
                                e1Yr6 = e1.yr;
                                var var493: Float;
                                var493 = (e1Cy12 + e1.yr) * 24.0;
                                var e1Hei7: Float;
                                e1Hei7 = e1.hei;
                                var var497: Float;
                                var497 = var493 - e1.hei * 0.5;
                                var e1Hei8: Float;
                                e1Hei8 = e1.hei;
                                var var501: Float;
                                var501 = var497 + e1.hei * 0.5;
                                var heiPx3: Float;
                                heiPx3 = backpackRollAttackArea2.heiPx;
                                var162 = var453 < var501 + backpackRollAttackArea2.heiPx * 0.5;
                            } else {
                                var162 = false;
                            }
                        }
                    } else {
                        if (backpackRollAttackArea2.isCircle) {
                            if (backpackRollAttackArea2.relativeTo == null) {
                                var16 = backpackRollAttackArea2.x;
                            } else {
                                var relativeTo26: Entity;
                                relativeTo26 = backpackRollAttackArea2.relativeTo;
                                var cx12: Int;
                                cx12 = relativeTo26.cx;
                                var cx13: Float;
                                cx13 = relativeTo26.cx;
                                var xr8: Float;
                                xr8 = relativeTo26.xr;
                                var var515: Float;
                                var515 = cx13 + relativeTo26.xr;
                                var relativeTo27: Entity;
                                relativeTo27 = backpackRollAttackArea2.relativeTo;
                                var16 = var515 * 24.0 + backpackRollAttackArea2.x * backpackRollAttackArea2.relativeTo.dir;
                            }
                            var var526: Float;
                            if (backpackRollAttackArea2.relativeTo == null) {
                                var526 = backpackRollAttackArea2.y;
                            } else {
                                var relativeTo28: Entity;
                                relativeTo28 = backpackRollAttackArea2.relativeTo;
                                if (backpackRollAttackArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo29: Entity;
                                    relativeTo29 = backpackRollAttackArea2.relativeTo;
                                    var cy20: Int;
                                    cy20 = relativeTo29.cy;
                                    var cy21: Float;
                                    cy21 = relativeTo29.cy;
                                    var yr12: Float;
                                    yr12 = relativeTo29.yr;
                                    var var540: Float;
                                    var540 = cy21 + relativeTo29.yr;
                                    var relativeTo30: Entity;
                                    relativeTo30 = backpackRollAttackArea2.relativeTo;
                                    var526 = var540 * 24.0 - backpackRollAttackArea2.relativeTo.hei * 0.5 + backpackRollAttackArea2.y;
                                } else {
                                    var relativeTo31: Entity;
                                    relativeTo31 = backpackRollAttackArea2.relativeTo;
                                    var cy22: Int;
                                    cy22 = relativeTo31.cy;
                                    var cy23: Float;
                                    cy23 = relativeTo31.cy;
                                    var yr13: Float;
                                    yr13 = relativeTo31.yr;
                                    var var554: Float;
                                    var554 = cy23 + relativeTo31.yr;
                                    var hei6: Float;
                                    hei6 = relativeTo31.hei;
                                    var526 = var554 * 24.0 - relativeTo31.hei * 0.5 + backpackRollAttackArea2.y;
                                }
                            }
                            var e1Cx13: Int;
                            e1Cx13 = e1.cx;
                            var e1Cx14: Float;
                            e1Cx14 = e1.cx;
                            var e1Xr7: Float;
                            e1Xr7 = e1.xr;
                            var var568: Float;
                            var568 = (e1Cx14 + e1.xr) * 24.0;
                            var e1Cy13: Int;
                            e1Cy13 = e1.cy;
                            var e1Cy14: Float;
                            e1Cy14 = e1.cy;
                            var e1Yr7: Float;
                            e1Yr7 = e1.yr;
                            var var574: Float;
                            var574 = (e1Cy14 + e1.yr) * 24.0;
                            var e1Hei9: Float;
                            e1Hei9 = e1.hei;
                            var var578: Float;
                            var578 = var574 - e1.hei * 0.5;
                            var widPx8: Float;
                            widPx8 = backpackRollAttackArea2.widPx;
                            var var591: Float;
                            var591 = backpackRollAttackArea2.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e1.radius;
                            var var593: Float;
                            var593 = var591 + e1.radius;
                            var widPx9: Float;
                            widPx9 = backpackRollAttackArea2.widPx;
                            var var595: Float;
                            var595 = backpackRollAttackArea2.widPx / 24.0;
                            var e1Radius8: Float;
                            e1Radius8 = e1.radius;
                            var162 = (var16 - var568) * (var16 - var568) + (var526 - var578) * (var526 - var578) <= var593 * (var595 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (backpackRollAttackArea2.relativeTo == null) {
                                var16 = backpackRollAttackArea2.x;
                            } else {
                                var relativeTo32: Entity;
                                relativeTo32 = backpackRollAttackArea2.relativeTo;
                                var cx14: Int;
                                cx14 = relativeTo32.cx;
                                var cx15: Float;
                                cx15 = relativeTo32.cx;
                                var xr9: Float;
                                xr9 = relativeTo32.xr;
                                var var610: Float;
                                var610 = cx15 + relativeTo32.xr;
                                var relativeTo33: Entity;
                                relativeTo33 = backpackRollAttackArea2.relativeTo;
                                var16 = var610 * 24.0 + backpackRollAttackArea2.x * backpackRollAttackArea2.relativeTo.dir;
                            }
                            var e1Cx15: Int;
                            e1Cx15 = e1.cx;
                            var e1Cx16: Float;
                            e1Cx16 = e1.cx;
                            var e1Xr8: Float;
                            e1Xr8 = e1.xr;
                            var var624: Float;
                            var624 = (e1Cx16 + e1.xr) * 24.0;
                            var widPx10: Float;
                            widPx10 = backpackRollAttackArea2.widPx;
                            var var628: Float;
                            var628 = var16 - backpackRollAttackArea2.widPx * 0.5;
                            var e1Radius9: Float;
                            e1Radius9 = e1.radius;
                            var var663: Bool;
                            if (var624 >= var628 - e1.radius * 0.75) {
                                var var635: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var635 = backpackRollAttackArea2.x;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = backpackRollAttackArea2.relativeTo;
                                    var cx16: Int;
                                    cx16 = relativeTo34.cx;
                                    var cx17: Float;
                                    cx17 = relativeTo34.cx;
                                    var xr10: Float;
                                    xr10 = relativeTo34.xr;
                                    var var640: Float;
                                    var640 = cx17 + relativeTo34.xr;
                                    var relativeTo35: Entity;
                                    relativeTo35 = backpackRollAttackArea2.relativeTo;
                                    var635 = var640 * 24.0 + backpackRollAttackArea2.x * backpackRollAttackArea2.relativeTo.dir;
                                }
                                var e1Cx17: Int;
                                e1Cx17 = e1.cx;
                                var e1Cx18: Float;
                                e1Cx18 = e1.cx;
                                var e1Xr9: Float;
                                e1Xr9 = e1.xr;
                                var var652: Float;
                                var652 = e1Cx18 + e1.xr;
                                var widPx11: Float;
                                widPx11 = backpackRollAttackArea2.widPx;
                                var var658: Float;
                                var658 = var635 + backpackRollAttackArea2.widPx * 0.5;
                                var e1Radius10: Float;
                                e1Radius10 = e1.radius;
                                var663 = var652 * 24.0 < var658 + e1.radius * 0.75;
                            } else {
                                var663 = false;
                            }
                            var var721: Bool;
                            if (var663) {
                                var var666: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var666 = backpackRollAttackArea2.y;
                                } else {
                                    var relativeTo36: Entity;
                                    relativeTo36 = backpackRollAttackArea2.relativeTo;
                                    if (backpackRollAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo37: Entity;
                                        relativeTo37 = backpackRollAttackArea2.relativeTo;
                                        var cy24: Int;
                                        cy24 = relativeTo37.cy;
                                        var cy25: Float;
                                        cy25 = relativeTo37.cy;
                                        var yr14: Float;
                                        yr14 = relativeTo37.yr;
                                        var var680: Float;
                                        var680 = cy25 + relativeTo37.yr;
                                        var relativeTo38: Entity;
                                        relativeTo38 = backpackRollAttackArea2.relativeTo;
                                        var666 = var680 * 24.0 - backpackRollAttackArea2.relativeTo.hei * 0.5 + backpackRollAttackArea2.y;
                                    } else {
                                        var relativeTo39: Entity;
                                        relativeTo39 = backpackRollAttackArea2.relativeTo;
                                        var cy26: Int;
                                        cy26 = relativeTo39.cy;
                                        var cy27: Float;
                                        cy27 = relativeTo39.cy;
                                        var yr15: Float;
                                        yr15 = relativeTo39.yr;
                                        var var694: Float;
                                        var694 = cy27 + relativeTo39.yr;
                                        var hei7: Float;
                                        hei7 = relativeTo39.hei;
                                        var666 = var694 * 24.0 - relativeTo39.hei * 0.5 + backpackRollAttackArea2.y;
                                    }
                                }
                                var e1Cy15: Int;
                                e1Cy15 = e1.cy;
                                var e1Cy16: Float;
                                e1Cy16 = e1.cy;
                                var e1Yr8: Float;
                                e1Yr8 = e1.yr;
                                var var708: Float;
                                var708 = (e1Cy16 + e1.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e1.hei;
                                var var712: Float;
                                var712 = var708 - e1.hei * 0.5;
                                var heiPx4: Float;
                                heiPx4 = backpackRollAttackArea2.heiPx;
                                var var716: Float;
                                var716 = var666 - backpackRollAttackArea2.heiPx * 0.5;
                                var e1Radius11: Float;
                                e1Radius11 = e1.radius;
                                var721 = var712 >= var716 - e1.radius * 0.75;
                            } else {
                                var721 = false;
                            }
                            if (var721) {
                                var var724: Float;
                                if (backpackRollAttackArea2.relativeTo == null) {
                                    var724 = backpackRollAttackArea2.y;
                                } else {
                                    var relativeTo40: Entity;
                                    relativeTo40 = backpackRollAttackArea2.relativeTo;
                                    if (backpackRollAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo41: Entity;
                                        relativeTo41 = backpackRollAttackArea2.relativeTo;
                                        var cy28: Int;
                                        cy28 = relativeTo41.cy;
                                        var cy29: Float;
                                        cy29 = relativeTo41.cy;
                                        var yr16: Float;
                                        yr16 = relativeTo41.yr;
                                        var var738: Float;
                                        var738 = cy29 + relativeTo41.yr;
                                        var relativeTo42: Entity;
                                        relativeTo42 = backpackRollAttackArea2.relativeTo;
                                        var724 = var738 * 24.0 - backpackRollAttackArea2.relativeTo.hei * 0.5 + backpackRollAttackArea2.y;
                                    } else {
                                        var relativeTo43: Entity;
                                        relativeTo43 = backpackRollAttackArea2.relativeTo;
                                        var cy30: Int;
                                        cy30 = relativeTo43.cy;
                                        var cy31: Float;
                                        cy31 = relativeTo43.cy;
                                        var yr17: Float;
                                        yr17 = relativeTo43.yr;
                                        var var752: Float;
                                        var752 = cy31 + relativeTo43.yr;
                                        var hei8: Float;
                                        hei8 = relativeTo43.hei;
                                        var724 = var752 * 24.0 - relativeTo43.hei * 0.5 + backpackRollAttackArea2.y;
                                    }
                                }
                                var e1Cy17: Int;
                                e1Cy17 = e1.cy;
                                var e1Cy18: Float;
                                e1Cy18 = e1.cy;
                                var e1Yr9: Float;
                                e1Yr9 = e1.yr;
                                var var766: Float;
                                var766 = (e1Cy18 + e1.yr) * 24.0;
                                var e1Hei11: Float;
                                e1Hei11 = e1.hei;
                                var var770: Float;
                                var770 = var766 - e1.hei * 0.5;
                                var heiPx5: Float;
                                heiPx5 = backpackRollAttackArea2.heiPx;
                                var var774: Float;
                                var774 = var724 + backpackRollAttackArea2.heiPx * 0.5;
                                var e1Radius12: Float;
                                e1Radius12 = e1.radius;
                                var162 = var770 < var774 + e1.radius * 0.75;
                            } else {
                                var162 = false;
                            }
                        }
                    }
                } else {
                    var162 = false;
                }
            } else {
                var162 = false;
            }
            var var834: Bool;
            if (var162 && e1.canBeHit()) {
                var hero11: en.Hero = this.hero;
                var map2: LevelMap = this.hero._level.map;
                var e1Cx19: Int = e1.cx;
                var e1Cy19: Int = e1.cy;
                var var797: Bool;
                if (e1Cx19 >= 0 && e1Cx19 < map2.wid && e1Cy19 >= 0 && e1Cy19 < map2.hei) {
                    var wid2: Int;
                    wid2 = map2.wid;
                    var797 = map2.collisions[e1Cx19 + e1Cy19 * map2.wid] & 1 != 0;
                } else {
                    var797 = true;
                }
                if (!var797) {
                    var hero12: en.Hero;
                    hero12 = this.hero;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var var821: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var821 = false;
                    } else {
                        var var38: LevelMap;
                        if (hero12._level == null) {
                            var38 = null;
                        } else {
                            var38 = hero12._level.map;
                        }
                        var e1Cx20: Int;
                        e1Cx20 = e1.cx;
                        var e1Cy20: Int;
                        e1Cy20 = e1.cy;
                        if (e1Cx20 >= 0 && e1Cx20 < var38.wid && e1Cy20 >= 0 && e1Cy20 < var38.hei) {
                            var wid3: Int;
                            wid3 = var38.wid;
                            var821 = var38.collisions[e1Cx20 + e1Cy20 * var38.wid] & 1 != 0;
                        } else {
                            var821 = true;
                        }
                    }
                    if (var821) {
                        var e1Cx21: Int;
                        e1Cx21 = e1.cx;
                        var var824: Int;
                        var824 = e1.cx - 1;
                        var e1Cy21: Int;
                        e1Cy21 = e1.cy;
                        var834 = hero12.sightCheckCase(var824, e1.cy, false, null) || hero12.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        var cx18: Int;
                        cx18 = hero12.cx;
                        var16 = hero12.cx;
                        var xr11: Float;
                        xr11 = hero12.xr;
                        var16 += hero12.xr;
                        var16 *= 24.0;
                        var16 /= 24.0;
                        var var839: Int;
                        var839 = Std.int(var16);
                        var cy32: Int;
                        cy32 = hero12.cy;
                        var cy33: Float;
                        cy33 = hero12.cy;
                        var yr18: Float;
                        yr18 = hero12.yr;
                        var var845: Float;
                        var845 = (cy33 + hero12.yr) * 24.0;
                        var hei9: Float;
                        hei9 = hero12.hei;
                        var var852: Int;
                        var852 = Std.int((var845 - hero12.hei * 0.5) / 24.0);
                        var e1Cx22: Int;
                        e1Cx22 = e1.cx;
                        var e1Cx23: Float;
                        e1Cx23 = e1.cx;
                        var e1Xr10: Float;
                        e1Xr10 = e1.xr;
                        var var861: Int;
                        var861 = Std.int((e1Cx23 + e1.xr) * 24.0 / 24.0);
                        var e1Cy22: Int;
                        e1Cy22 = e1.cy;
                        var e1Cy23: Float;
                        e1Cy23 = e1.cy;
                        var e1Yr10: Float;
                        e1Yr10 = e1.yr;
                        var var867: Float;
                        var867 = (e1Cy23 + e1.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e1.hei;
                        var var874: Int;
                        var874 = Std.int((var867 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var875: Int;
                            var875 = var839;
                            var var51: Int;
                            var51 = var852;
                            var var52: Int;
                            var52 = var861;
                            var var53: Int;
                            var53 = var874;
                            var var877: LevelMap;
                            if (hero12._level == null) {
                                var877 = null;
                            } else {
                                var877 = hero12._level.map;
                            }
                            var var46: LevelMap;
                            var var915: Array<Int>;
                            var var916: Int;
                            var var918: Int;
                            var var920: Int;
                            var var59: Bool;
                            if (var839 >= 0 && var839 < var877.wid && var852 >= 0 && var852 < var877.hei) {
                                var var896: Bool;
                                if (var839 >= 0 && var839 < var877.wid && var852 >= 0 && var852 < var877.hei) {
                                    var wid4: Int;
                                    wid4 = var877.wid;
                                    var896 = var877.collisions[var839 + var852 * var877.wid] & 1 != 0;
                                } else {
                                    var896 = true;
                                }
                                if (var896) {
                                    var wid6: Int;
                                    wid6 = var877.wid;
                                    if (var877.collisions[var839 + var852 * var877.wid] & 4 == 0) {
                                        if (false) {
                                            if (hero12._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = hero12._level.map;
                                            }
                                            if (var839 >= 0 && var839 < var46.wid && var852 >= 0 && var852 < var46.hei) {
                                                var915 = var46.collisions;
                                                var916 = var46.wid;
                                                var918 = var839 + var852 * var916;
                                                var920 = var915[var918];
                                                if (var920 & 8 != 0) {
                                                    if (var839 < 0 || var839 >= var46.wid || var852 + 1 < 0 || var852 + 1 >= var46.hei || var46.collisions[var839 + (var852 + 1) * var46.wid] & 1 != 0) {
                                                        var59 = var839 >= 0 && var839 < var46.wid && var852 - 1 >= 0 && var852 - 1 < var46.hei && var46.collisions[var839 + (var852 - 1) * var46.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (hero12._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = hero12._level.map;
                                    }
                                    if (var839 >= 0 && var839 < var46.wid && var852 >= 0 && var852 < var46.hei) {
                                        var915 = var46.collisions;
                                        var916 = var46.wid;
                                        var918 = var839 + var852 * var916;
                                        var920 = var915[var918];
                                        if (var920 & 8 != 0) {
                                            if (var839 < 0 || var839 >= var46.wid || var852 + 1 < 0 || var852 + 1 >= var46.hei || var46.collisions[var839 + (var852 + 1) * var46.wid] & 1 != 0) {
                                                var59 = var839 >= 0 && var839 < var46.wid && var852 - 1 >= 0 && var852 - 1 < var46.hei && var46.collisions[var839 + (var852 - 1) * var46.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            }
                            var var61: Bool;
                            if (!var59) {
                                var var963: LevelMap;
                                if (hero12._level == null) {
                                    var963 = null;
                                } else {
                                    var963 = hero12._level.map;
                                }
                                var var965: Int;
                                var965 = cast(null, Int);
                                var wid7: Int;
                                wid7 = var963.wid;
                                var var968: Int;
                                var968 = var839 + var852 * var963.wid;
                                if (var968 >= var963.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var963.fastSpots;
                                    var var62: SpotFlags;
                                    var62 = var963.fastSpots[var968];
                                    if (var62 != null) {
                                        var var976: Int;
                                        if (var965 > 31) {
                                            var976 = var62.high;
                                        } else {
                                            var976 = var62.low;
                                        }
                                        var61 = var976 & 1 << var965 != 0;
                                    } else {
                                        var61 = false;
                                    }
                                }
                            } else {
                                var61 = true;
                            }
                            var var1092: Bool;
                            if (var61) {
                                var var982: LevelMap;
                                if (hero12._level == null) {
                                    var982 = null;
                                } else {
                                    var982 = hero12._level.map;
                                }
                                var var57: LevelMap;
                                var var1023: Array<Int>;
                                var var1024: Int;
                                var var1026: Int;
                                var var1028: Int;
                                var var63: Bool;
                                if (var861 >= 0 && var861 < var982.wid && var874 >= 0 && var874 < var982.hei) {
                                    var var1004: Bool;
                                    if (var861 >= 0 && var861 < var982.wid && var874 >= 0 && var874 < var982.hei) {
                                        var wid8: Int;
                                        wid8 = var982.wid;
                                        var1004 = var982.collisions[var861 + var874 * var982.wid] & 1 != 0;
                                    } else {
                                        var1004 = true;
                                    }
                                    if (var1004) {
                                        var wid9: Int;
                                        wid9 = var982.wid;
                                        if (var982.collisions[var861 + var874 * var982.wid] & 4 == 0) {
                                            if (false) {
                                                if (hero12._level == null) {
                                                    var57 = null;
                                                } else {
                                                    var57 = hero12._level.map;
                                                }
                                                if (var861 >= 0 && var861 < var57.wid && var874 >= 0 && var874 < var57.hei) {
                                                    var1023 = var57.collisions;
                                                    var1024 = var57.wid;
                                                    var1026 = var861 + var874 * var1024;
                                                    var1028 = var1023[var1026];
                                                    if (var1028 & 8 != 0) {
                                                        if (var861 < 0 || var861 >= var57.wid || var874 + 1 < 0 || var874 + 1 >= var57.hei || var57.collisions[var861 + (var874 + 1) * var57.wid] & 1 != 0) {
                                                            var63 = var861 >= 0 && var861 < var57.wid && var874 - 1 >= 0 && var874 - 1 < var57.hei && var57.collisions[var861 + (var874 - 1) * var57.wid] & 512 != 0;
                                                        } else {
                                                            var63 = true;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (hero12._level == null) {
                                            var57 = null;
                                        } else {
                                            var57 = hero12._level.map;
                                        }
                                        if (var861 >= 0 && var861 < var57.wid && var874 >= 0 && var874 < var57.hei) {
                                            var1023 = var57.collisions;
                                            var1024 = var57.wid;
                                            var1026 = var861 + var874 * var1024;
                                            var1028 = var1023[var1026];
                                            if (var1028 & 8 != 0) {
                                                if (var861 < 0 || var861 >= var57.wid || var874 + 1 < 0 || var874 + 1 >= var57.hei || var57.collisions[var861 + (var874 + 1) * var57.wid] & 1 != 0) {
                                                    var63 = var861 >= 0 && var861 < var57.wid && var874 - 1 >= 0 && var874 - 1 < var57.hei && var57.collisions[var861 + (var874 - 1) * var57.wid] & 512 != 0;
                                                } else {
                                                    var63 = true;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                }
                                var var64: Bool;
                                if (!var63) {
                                    var var1073: LevelMap;
                                    if (hero12._level == null) {
                                        var1073 = null;
                                    } else {
                                        var1073 = hero12._level.map;
                                    }
                                    var var1075: Int;
                                    var1075 = cast(null, Int);
                                    var wid10: Int;
                                    wid10 = var1073.wid;
                                    var var1078: Int;
                                    var1078 = var861 + var874 * var1073.wid;
                                    if (var1078 >= var1073.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var1073.fastSpots;
                                        var var1083: SpotFlags;
                                        var1083 = var1073.fastSpots[var1078];
                                        if (var1083 != null) {
                                            var var1087: Int;
                                            if (var1075 > 31) {
                                                var1087 = var1083.high;
                                            } else {
                                                var1087 = var1083.low;
                                            }
                                            var64 = var1087 & 1 << var1075 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                var1092 = !var64;
                            } else {
                                var1092 = true;
                            }
                            if (var1092) {
                                var834 = false;
                            } else {
                                var var1095: Int;
                                var1095 = var874 - var852;
                                var var1096: Int;
                                var1096 = var861 - var839;
                                var var1098: Int;
                                var1098 = (var1095 < 0 ? -var1095 : var1095);
                                var var1100: Int;
                                var1100 = (var1096 < 0 ? -var1096 : var1096);
                                var var1101: Bool;
                                var1101 = var1098 > var1100;
                                if (var1098 > var1100) {
                                    var875 = var852;
                                    var51 = var839;
                                    var52 = var874;
                                    var53 = var861;
                                }
                                if (var52 < var875) {
                                    var var1102: Int;
                                    var1102 = var875;
                                    var875 = var52;
                                    var52 = var1102;
                                    var var1103: Int;
                                    var1103 = var51;
                                    var51 = var53;
                                    var53 = var1103;
                                }
                                var var1104: Int;
                                var1104 = var52 - var875;
                                var var1105: Int;
                                var1105 = var53 - var51;
                                var var1107: Int;
                                var1107 = Math.floor((var53 - var51 < 0 ? -var1105 : var1105));
                                var var1111: Int;
                                var1111 = Math.floor(var1104 / 2.0);
                                var var68: Int;
                                var68 = var51;
                                var var69: Int;
                                var69 = (var51 < var53 ? 1 : -1);
                                var var1112: Bool;
                                var1112 = true;
                                if (var1101) {
                                    var var71: Int;
                                    var71 = var52 + 1;
                                    for (var1113 in var875...var71) {
                                        var var1115: LevelMap;
                                        if (hero12._level == null) {
                                            var1115 = null;
                                        } else {
                                            var1115 = hero12._level.map;
                                        }
                                        var var1148: LevelMap;
                                        var var1154: Array<Int>;
                                        var var1155: Int;
                                        var var1157: Int;
                                        var var1159: Int;
                                        var var77: Bool;
                                        if (var68 >= 0 && var68 < var1115.wid && var1113 >= 0 && var1113 < var1115.hei) {
                                            var var1134: Bool;
                                            if (var68 >= 0 && var68 < var1115.wid && var1113 >= 0 && var1113 < var1115.hei) {
                                                var wid5: Int;
                                                wid5 = var1115.wid;
                                                var1134 = var1115.collisions[var68 + var1113 * var1115.wid] & 1 != 0;
                                            } else {
                                                var1134 = true;
                                            }
                                            if (var1134) {
                                                var wid11: Int;
                                                wid11 = var1115.wid;
                                                if (var1115.collisions[var68 + var1113 * var1115.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (hero12._level == null) {
                                                            var1148 = null;
                                                        } else {
                                                            var1148 = hero12._level.map;
                                                        }
                                                        if (var68 >= 0 && var68 < var1148.wid && var1113 >= 0 && var1113 < var1148.hei) {
                                                            var1154 = var1148.collisions;
                                                            var1155 = var1148.wid;
                                                            var1157 = var68 + var1113 * var1155;
                                                            var1159 = var1154[var1157];
                                                            if (var1159 & 8 != 0) {
                                                                if (var68 < 0 || var68 >= var1148.wid || var1113 + 1 < 0 || var1113 + 1 >= var1148.hei || var1148.collisions[var68 + (var1113 + 1) * var1148.wid] & 1 != 0) {
                                                                    var77 = var68 >= 0 && var68 < var1148.wid && var1113 - 1 >= 0 && var1113 - 1 < var1148.hei && var1148.collisions[var68 + (var1113 - 1) * var1148.wid] & 512 != 0;
                                                                } else {
                                                                    var77 = true;
                                                                }
                                                            } else {
                                                                var77 = false;
                                                            }
                                                        } else {
                                                            var77 = false;
                                                        }
                                                    } else {
                                                        var77 = false;
                                                    }
                                                } else {
                                                    var77 = true;
                                                }
                                            } else {
                                                var77 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (hero12._level == null) {
                                                    var1148 = null;
                                                } else {
                                                    var1148 = hero12._level.map;
                                                }
                                                if (var68 >= 0 && var68 < var1148.wid && var1113 >= 0 && var1113 < var1148.hei) {
                                                    var1154 = var1148.collisions;
                                                    var1155 = var1148.wid;
                                                    var1157 = var68 + var1113 * var1155;
                                                    var1159 = var1154[var1157];
                                                    if (var1159 & 8 != 0) {
                                                        if (var68 < 0 || var68 >= var1148.wid || var1113 + 1 < 0 || var1113 + 1 >= var1148.hei || var1148.collisions[var68 + (var1113 + 1) * var1148.wid] & 1 != 0) {
                                                            var77 = var68 >= 0 && var68 < var1148.wid && var1113 - 1 >= 0 && var1113 - 1 < var1148.hei && var1148.collisions[var68 + (var1113 - 1) * var1148.wid] & 512 != 0;
                                                        } else {
                                                            var77 = true;
                                                        }
                                                    } else {
                                                        var77 = false;
                                                    }
                                                } else {
                                                    var77 = false;
                                                }
                                            } else {
                                                var77 = false;
                                            }
                                        }
                                        var var79: Bool;
                                        if (!var77) {
                                            var var1202: LevelMap;
                                            if (hero12._level == null) {
                                                var1202 = null;
                                            } else {
                                                var1202 = hero12._level.map;
                                            }
                                            var var1204: Int;
                                            var1204 = cast(null, Int);
                                            var wid12: Int;
                                            wid12 = var1202.wid;
                                            var var1207: Int;
                                            var1207 = var68 + var1113 * var1202.wid;
                                            if (var1207 >= var1202.fastSpots.length) {
                                                var79 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var1202.fastSpots;
                                                var var1212: SpotFlags;
                                                var1212 = var1202.fastSpots[var1207];
                                                if (var1212 != null) {
                                                    var var1216: Int;
                                                    if (var1204 > 31) {
                                                        var1216 = var1212.high;
                                                    } else {
                                                        var1216 = var1212.low;
                                                    }
                                                    var79 = var1216 & 1 << var1204 != 0;
                                                } else {
                                                    var79 = false;
                                                }
                                            }
                                        } else {
                                            var79 = true;
                                        }
                                        if (!var79) {
                                            var1112 = false;
                                            break;
                                        }
                                        var var1222: Int;
                                        var1222 = var1111 - var1107;
                                        var1111 = var1222;
                                        if (var1222 < 0) {
                                            var68 += var69;
                                            var1111 += var1104;
                                        }
                                    }
                                } else {
                                    var var1228: Int;
                                    var1228 = var52 + 1;
                                    for (var1229 in var875...var1228) {
                                        var var1231: LevelMap;
                                        if (hero12._level == null) {
                                            var1231 = null;
                                        } else {
                                            var1231 = hero12._level.map;
                                        }
                                        var var1267: LevelMap;
                                        var var1273: Array<Int>;
                                        var var1274: Int;
                                        var var1276: Int;
                                        var var1278: Int;
                                        var var1322: Bool;
                                        if (var1229 >= 0 && var1229 < var1231.wid && var68 >= 0 && var68 < var1231.hei) {
                                            var var1253: Bool;
                                            if (var1229 >= 0 && var1229 < var1231.wid && var68 >= 0 && var68 < var1231.hei) {
                                                var wid13: Int;
                                                wid13 = var1231.wid;
                                                var1253 = var1231.collisions[var1229 + var68 * var1231.wid] & 1 != 0;
                                            } else {
                                                var1253 = true;
                                            }
                                            if (var1253) {
                                                var wid14: Int;
                                                wid14 = var1231.wid;
                                                if (var1231.collisions[var1229 + var68 * var1231.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (hero12._level == null) {
                                                            var1267 = null;
                                                        } else {
                                                            var1267 = hero12._level.map;
                                                        }
                                                        if (var1229 >= 0 && var1229 < var1267.wid && var68 >= 0 && var68 < var1267.hei) {
                                                            var1273 = var1267.collisions;
                                                            var1274 = var1267.wid;
                                                            var1276 = var1229 + var68 * var1274;
                                                            var1278 = var1273[var1276];
                                                            if (var1278 & 8 != 0) {
                                                                if (var1229 < 0 || var1229 >= var1267.wid || var68 + 1 < 0 || var68 + 1 >= var1267.hei || var1267.collisions[var1229 + (var68 + 1) * var1267.wid] & 1 != 0) {
                                                                    var1322 = var1229 >= 0 && var1229 < var1267.wid && var68 - 1 >= 0 && var68 - 1 < var1267.hei && var1267.collisions[var1229 + (var68 - 1) * var1267.wid] & 512 != 0;
                                                                } else {
                                                                    var1322 = true;
                                                                }
                                                            } else {
                                                                var1322 = false;
                                                            }
                                                        } else {
                                                            var1322 = false;
                                                        }
                                                    } else {
                                                        var1322 = false;
                                                    }
                                                } else {
                                                    var1322 = true;
                                                }
                                            } else {
                                                var1322 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (hero12._level == null) {
                                                    var1267 = null;
                                                } else {
                                                    var1267 = hero12._level.map;
                                                }
                                                if (var1229 >= 0 && var1229 < var1267.wid && var68 >= 0 && var68 < var1267.hei) {
                                                    var1273 = var1267.collisions;
                                                    var1274 = var1267.wid;
                                                    var1276 = var1229 + var68 * var1274;
                                                    var1278 = var1273[var1276];
                                                    if (var1278 & 8 != 0) {
                                                        if (var1229 < 0 || var1229 >= var1267.wid || var68 + 1 < 0 || var68 + 1 >= var1267.hei || var1267.collisions[var1229 + (var68 + 1) * var1267.wid] & 1 != 0) {
                                                            var1322 = var1229 >= 0 && var1229 < var1267.wid && var68 - 1 >= 0 && var68 - 1 < var1267.hei && var1267.collisions[var1229 + (var68 - 1) * var1267.wid] & 512 != 0;
                                                        } else {
                                                            var1322 = true;
                                                        }
                                                    } else {
                                                        var1322 = false;
                                                    }
                                                } else {
                                                    var1322 = false;
                                                }
                                            } else {
                                                var1322 = false;
                                            }
                                        }
                                        var var1332: Bool;
                                        if (!var1322) {
                                            var var1324: LevelMap;
                                            if (hero12._level == null) {
                                                var1324 = null;
                                            } else {
                                                var1324 = hero12._level.map;
                                            }
                                            var var1326: Int;
                                            var1326 = cast(null, Int);
                                            var wid15: Int;
                                            wid15 = var1324.wid;
                                            var var1329: Int;
                                            var1329 = var1229 + var68 * var1324.wid;
                                            if (var1329 >= var1324.fastSpots.length) {
                                                var1332 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1324.fastSpots;
                                                var var1335: SpotFlags;
                                                var1335 = var1324.fastSpots[var1329];
                                                if (var1335 != null) {
                                                    var var1339: Int;
                                                    if (var1326 > 31) {
                                                        var1339 = var1335.high;
                                                    } else {
                                                        var1339 = var1335.low;
                                                    }
                                                    var1332 = var1339 & 1 << var1326 != 0;
                                                } else {
                                                    var1332 = false;
                                                }
                                            }
                                        } else {
                                            var1332 = true;
                                        }
                                        if (!var1332) {
                                            var1112 = false;
                                            break;
                                        }
                                        var var1345: Int;
                                        var1345 = var1111 - var1107;
                                        var1111 = var1345;
                                        if (var1345 < 0) {
                                            var68 += var69;
                                            var1111 += var1104;
                                        }
                                    }
                                }
                                var834 = var1112;
                            }
                        } else {
                            var var1349: Int;
                            var1349 = var839;
                            var var1350: Int;
                            var1350 = var852;
                            var var1351: Int;
                            var1351 = var861;
                            var var1352: Int;
                            var1352 = var874;
                            var var80: ((Int, Int) -> Bool);
                            if (false) {
                                var80 = hero12.isPositionEmptyWithoutOneWay;
                            } else {
                                var80 = hero12.isPositionEmpty;
                            }
                            if (var80(var839, var852) && var80(var861, var874)) {
                                var var1356: Int;
                                var1356 = var874 - var852;
                                var var1357: Int;
                                var1357 = var861 - var839;
                                var var1359: Int;
                                var1359 = (var1356 < 0 ? -var1356 : var1356);
                                var var1361: Int;
                                var1361 = (var1357 < 0 ? -var1357 : var1357);
                                var var1362: Bool;
                                var1362 = var1359 > var1361;
                                if (var1359 > var1361) {
                                    var1349 = var852;
                                    var1350 = var839;
                                    var1351 = var874;
                                    var1352 = var861;
                                }
                                if (var1351 < var1349) {
                                    var var1363: Int;
                                    var1363 = var1349;
                                    var1349 = var1351;
                                    var1351 = var1363;
                                    var var1364: Int;
                                    var1364 = var1350;
                                    var1350 = var1352;
                                    var1352 = var1364;
                                }
                                var var1365: Int;
                                var1365 = var1351 - var1349;
                                var var1366: Int;
                                var1366 = var1352 - var1350;
                                var var1370: Int;
                                var1370 = Math.floor((var1352 - var1350 < 0 ? -var1366 : var1366));
                                var var1374: Int;
                                var1374 = Math.floor(var1365 / 2.0);
                                var var1375: Int;
                                var1375 = var1350;
                                var var1376: Int;
                                var1376 = (var1350 < var1352 ? 1 : -1);
                                var var1377: Bool;
                                var1377 = true;
                                if (var1362) {
                                    var var1380: Int;
                                    var1380 = var1351 + 1;
                                    for (var1381 in var1349...var1380) {
                                        var var1382: Bool;
                                        var1382 = var80(var1375, var1381);
                                        if (!var1382) {
                                            var1377 = false;
                                            break;
                                        }
                                        var var1384: Int;
                                        var1384 = var1374 - var1370;
                                        var1374 = var1384;
                                        if (var1384 < 0) {
                                            var1375 += var1376;
                                            var1374 += var1365;
                                        }
                                    }
                                } else {
                                    var var1390: Int;
                                    var1390 = var1351 + 1;
                                    for (var1391 in var1349...var1390) {
                                        var var1392: Bool;
                                        var1392 = var80(var1391, var1375);
                                        if (!var1392) {
                                            var1377 = false;
                                            break;
                                        }
                                        var var1394: Int;
                                        var1394 = var1374 - var1370;
                                        var1374 = var1394;
                                        if (var1394 < 0) {
                                            var1375 += var1376;
                                            var1374 += var1365;
                                        }
                                    }
                                }
                                var834 = var1377;
                            } else {
                                var834 = false;
                            }
                        }
                    }
                } else {
                    var834 = true;
                }
            } else {
                var834 = false;
            }
            if (var834 && !e1.cd.fastCheck.exists(1237319680)) {
                var hero13: en.Hero = this.hero;
                var fx2: Fx = this.hero._level.fx;
                var16 = 1.0;
                var p: HSprite = fx2.playWeaponFx(e1, "fxRollslashhit", 1.0, null, null, null);
                p.alpha = 0.9;
                var var87: h2d.BlendMode = h2d.BlendMode.Add;
                p.blendMode = var87;
                this.backpackHit(e1);
                var hero14: en.Hero = this.hero;
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var byId2: haxe.ds.StringMap<Dynamic> = dataItem.byId;
                var get2: Dynamic = dataItem.byId.get("P_Backpack_Melee");
                var var95: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = get2;
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var95.props;
                hero14.setPerkCooldownS(null, "P_Backpack_Melee", cast(var95.props.cooldown, Float));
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
            var var8: User;
            if (hero2._level == null) {
                var8 = null;
            } else {
                var8 = hero2._level.game.user;
            }
            if (var8.tutorial.complete("attackM") && hero2.tutoTip != null) {
                hero2.tutoTip.hide();
            }
        }
        if (slot == 1) {
            var hero3: en.Hero = this.hero;
            var var19: User;
            if (hero3._level == null) {
                var19 = null;
            } else {
                var19 = hero3._level.game.user;
            }
            if (var19.tutorial.complete("attackS") && hero3.tutoTip != null) {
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

    public override function getCLID(): Int {
        return tool.hero.weap.BeheadedWeaponsManager.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.bulletsFired = ([] : Array<en.Bullet>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
