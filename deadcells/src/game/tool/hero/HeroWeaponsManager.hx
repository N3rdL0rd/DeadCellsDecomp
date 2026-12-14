// This file has been completely decompiled.
package tool.hero;

import level.LevelMap;
import ui.HUD;
import libs.heaps.GamePad;
import tool.Cooldown.Weapon;
import en.Active;
class HeroWeaponsManager extends tool.HeroManager {
    public static var defSword: tool.weap.StartSword = null;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.HeroWeaponsManager);

    public var mainWeapons: Array<tool.Cooldown.Weapon>;
    public var backpackWeapons: Array<tool.Cooldown.Weapon>;
    public var weaponInputs: Array<Int>;
    public var lastWeaponUsed: tool.Cooldown.Weapon;
    public var weaponControlLocks: haxe.ds.IntMap<Array<Dynamic>>;

    public function new(h: en.Hero) {
        var intMap: haxe.ds.IntMap<Array<String>> = new haxe.ds.IntMap<Array<String>>();
        intMap.set(0, ([] : Array<String>));
        intMap.set(1, ([] : Array<String>));
        this.weaponControlLocks = intMap;
        super(h);
    }

    public override function init(): Void {
        super.init();
        this.hero.inventory.nbWeapons = this.mainWeapons.length;
    }

    public function findInMain(t: Class<Dynamic>): tool.Cooldown.Weapon {
        for (weapon in this.mainWeapons) {
            if (weapon != null && Std.is(weapon, t)) {
                return weapon;
            }
        }
        return null;
    }

    public function findInBackpack(t: Class<Dynamic>): tool.Cooldown.Weapon {
        for (weapon in this.backpackWeapons) {
            if (weapon != null && Std.is(weapon, t)) {
                return weapon;
            }
        }
        return null;
    }

    public function findItemInMain(item: tool.InventItem): tool.Cooldown.Weapon {
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.item == item) {
                return weapon;
            }
        }
        return null;
    }

    public function findItemInBackpack(item: tool.InventItem): tool.Cooldown.Weapon {
        for (weapon in this.backpackWeapons) {
            if (weapon != null && weapon.item == item) {
                return weapon;
            }
        }
        return null;
    }

    public function findItemKindInMain(id: String): tool.Cooldown.Weapon {
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.wInfos.item == id) {
                return weapon;
            }
        }
        return null;
    }

    public function findItemKindInBackpack(id: String): tool.Cooldown.Weapon {
        for (weapon in this.backpackWeapons) {
            if (weapon != null && weapon.wInfos.item == id) {
                return weapon;
            }
        }
        return null;
    }

    public function findChargingWeapon(): tool.Cooldown.Weapon {
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.isCharging()) {
                return weapon;
            }
        }
        return null;
    }

    public function findFirstMeleeWeapon(): tool.Cooldown.Weapon {
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.item.isGroup(4)) {
                return weapon;
            }
        }
        return null;
    }

    public function disposeBackpackWeapon(id: Int = 0): Bool {
        var backpackWeapons2: Array<tool.Cooldown.Weapon>;
        var var9: tool.Cooldown.Weapon;
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[id];
        if (backpackWeapon != null) {
            backpackWeapon.dispose();
            backpackWeapons2 = cast this.backpackWeapons;
            var9 = null;
        } else {
            return false;
        }
        backpackWeapons2[id] = var9;
        backpackWeapon = null;
        return true;
    }

    public function hasInMain(t: Class<Dynamic>): Bool {
        return this.findInMain(t) != null;
    }

    public function hasInBackpack(t: Class<Dynamic>): Bool {
        return this.findInBackpack(t) != null;
    }

    public function hasItemKindInMain(id: String): Bool {
        return this.findItemKindInMain(id) != null;
    }

    public function hasItemKindInBackpack(id: String): Bool {
        return this.findItemKindInBackpack(id) != null;
    }

    public function hasChargingWeapon(): Bool {
        return this.findChargingWeapon() != null;
    }

    public function hasChargingUninterruptibleWeapon(): Bool {
        var weapon: tool.Cooldown.Weapon = this.findChargingWeapon();
        if (weapon != null) {
            return weapon.item.hasAffix("CannotInterrupt");
        }
        return false;
    }

    public function hasButtonDownForWeapon(weap: tool.Cooldown.Weapon): Bool {
        var heroController: tool.Controller.ControllerAccess;
        var var10: Int;
        var parent2: tool.Controller;
        var var42: Int;
        var padIsDown2: Bool;
        var var66: Int;
        var var74: Bool;
        var var78: Int;
        var var27: Bool;
        var var90: Int;
        if (pr.Game.ME.hasCinematic()) {
            return false;
        }
        var mainWeaponsLength: Int = this.mainWeapons.length;
        for (i in 0...mainWeaponsLength) {
            if (this.mainWeapons[i] == weap) {
                heroController = this.hero.controller;
                var10 = this.weaponInputs[i];
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent2 = heroController.parent;
                    var42 = parent2.get_bindings().padA[var10];
                } else {
                    return false;
                }
                padIsDown2 = parent2.padIsDown(var42);
                if (!padIsDown2 && !parent2.padIsDown(parent2.get_bindings().padB[var10]) && !parent2.padIsDown(parent2.get_bindings().padC[var10])) {
                    var66 = parent2.get_bindings().primary[var10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var66 >= 0) {
                        var74 = hxd.Key.isDown(var66);
                    } else {
                        var74 = false;
                    }
                    if (!var74) {
                        var78 = parent2.get_bindings().secondary[var10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var78 >= 0) {
                            var27 = hxd.Key.isDown(var78);
                        } else {
                            var27 = false;
                        }
                    } else {
                        var27 = true;
                    }
                    if (!var27) {
                        var90 = parent2.get_bindings().third[var10];
                    } else {
                        return true;
                    }
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var90 >= 0) {
                        return hxd.Key.isDown(var90);
                    }
                    return false;
                }
                return true;
            }
        }
        return false;
    }

    public function hasButtonPressedForWeapon(weap: tool.Cooldown.Weapon): Bool {
        var heroController: tool.Controller.ControllerAccess;
        var var10: Int;
        var parent2: tool.Controller;
        var var42: Int;
        var padIsPressed2: Bool;
        var var66: Int;
        var var74: Bool;
        var var78: Int;
        var var27: Bool;
        var var90: Int;
        if (pr.Game.ME.hasCinematic()) {
            return false;
        }
        var mainWeaponsLength: Int = this.mainWeapons.length;
        for (i in 0...mainWeaponsLength) {
            if (this.mainWeapons[i] == weap) {
                heroController = this.hero.controller;
                var10 = this.weaponInputs[i];
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent2 = heroController.parent;
                    var42 = parent2.get_bindings().padA[var10];
                } else {
                    return false;
                }
                padIsPressed2 = parent2.padIsPressed(var42);
                if (!padIsPressed2 && !parent2.padIsPressed(parent2.get_bindings().padB[var10]) && !parent2.padIsPressed(parent2.get_bindings().padC[var10])) {
                    var66 = parent2.get_bindings().primary[var10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var66 >= 0) {
                        var74 = hxd.Key.isPressed(var66);
                    } else {
                        var74 = false;
                    }
                    if (!var74) {
                        var78 = parent2.get_bindings().secondary[var10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var78 >= 0) {
                            var27 = hxd.Key.isPressed(var78);
                        } else {
                            var27 = false;
                        }
                    } else {
                        var27 = true;
                    }
                    if (!var27) {
                        var90 = parent2.get_bindings().third[var10];
                    } else {
                        return true;
                    }
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var90 >= 0) {
                        return hxd.Key.isPressed(var90);
                    }
                    return false;
                }
                return true;
            }
        }
        return false;
    }

    public function getWeaponDamageMultiplier(weapon: tool.Cooldown.Weapon): Float {
        return 1.0;
    }

    public override function dispose(): Void {
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                weapon.dispose();
            }
        }
    }

    public function addWeaponLock(str: String, id: Int = -1): Void {
        var lock1: Array<String>;
        var var21: Int;
        var var22: Int;
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<Dynamic>; } = this.weaponControlLocks.iterator();
            while (lock.hasNext()) {
                lock1 = cast lock.next();
                var21 = -1;
                var22 = -1;
                for (var17 in lock1) {
                    var22++;
                    if (var17 == str) {
                        var21 = var22;
                        break;
                    }
                }
                if (var21 < 0) {
                    lock1.push(str);
                    HUD.ME.setWeaponFade(id, true);
                }
                id++;
            }
        } else {
            var var28: Int = -1;
            var var29: Int = -1;
            for (var33 in (cast this.weaponControlLocks.get(id) : Array<String>)) {
                var29++;
                if (var33 == str) {
                    var28 = var29;
                    break;
                }
            }
            if (var28 < 0) {
                (this.weaponControlLocks.get(id) : Array<Dynamic>).push(str);
                HUD.ME.setWeaponFade(id, true);
            }
        }
    }

    public function removeWeaponLock(str: String, id: Int = -1): Void {
        var lock1: Array<Dynamic>;
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<Dynamic>; } = this.weaponControlLocks.iterator();
            while (lock.hasNext()) {
                lock1 = lock.next();
                lock1.remove(str);
                HUD.ME.setWeaponFade(id, false);
                id++;
            }
        } else {
            (this.weaponControlLocks.get(id) : Array<Dynamic>).remove(str);
            HUD.ME.setWeaponFade(id, false);
        }
    }

    public function applyHudLockFade(): Void {
        var length2: Int = (this.weaponControlLocks.get(0) : Array<Dynamic>).length;
        if (length2 > 0) {
            HUD.ME.setWeaponFade(0, true);
        }
        var length3: Int = (this.weaponControlLocks.get(1) : Array<Dynamic>).length;
        if (length3 > 0) {
            HUD.ME.setWeaponFade(1, true);
        }
    }

    public function refillAllAmmo(): Void {
        var weaponItem: tool.InventItem;
        var maxAmmo: Int;
        var var20: Bool;
        var kind2: tool.InventItemKind;
        var var18: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var25: Bool;
        var maxAmmo2: Int;
        var var30: Int;
        var var29: Int;
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                if (!weapon.item.hasTag("ManualAmmoRefill")) {
                    weaponItem = weapon.item;
                    maxAmmo = weapon.item.getMaxAmmo();
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                        var20 = false;
                    } else {
                        kind2 = weaponItem.kind;
                        switch (kind2) {
                            case Weapon(enumParam78):
                                var18 = enumParam78;
                            case Active(enumParam79):
                                var18 = enumParam79;
                            case Talisman(enumParam80):
                                var18 = enumParam80;
                            case BagItem(enumParam81):
                                var18 = enumParam81;
                            case __D_Passive:
                                var18 = null;
                            case Consumable(enumParam82):
                                var18 = enumParam82;
                            case PreciousLoot(enumParam83):
                                var18 = enumParam83;
                            case Meta(enumParam84):
                                var18 = enumParam84;
                            case Perk(enumParam85):
                                var18 = enumParam85;
                            case Skin(enumParam86):
                                var18 = enumParam86;
                            case Head(enumParam87):
                                var18 = enumParam87;
                            case Aspect(enumParam88):
                                var18 = enumParam88;
                            case BossRushStatueUnlock(enumParam89):
                                var18 = enumParam89;
                        }
                        var20 = var18 != null;
                    }
                    if (var20) {
                        if (weaponItem._itemData == null) {
                            dataItem = Data.item;
                            kind3 = weaponItem.kind;
                            switch (kind3) {
                                case Weapon(enumParam90):
                                    var18 = enumParam90;
                                case Active(enumParam91):
                                    var18 = enumParam91;
                                case Talisman(enumParam92):
                                    var18 = enumParam92;
                                case BagItem(enumParam93):
                                    var18 = enumParam93;
                                case __D_Passive:
                                    var18 = null;
                                case Consumable(enumParam94):
                                    var18 = enumParam94;
                                case PreciousLoot(enumParam95):
                                    var18 = enumParam95;
                                case Meta(enumParam96):
                                    var18 = enumParam96;
                                case Perk(enumParam97):
                                    var18 = enumParam97;
                                case Skin(enumParam98):
                                    var18 = enumParam98;
                                case Head(enumParam99):
                                    var18 = enumParam99;
                                case Aspect(enumParam100):
                                    var18 = enumParam100;
                                case BossRushStatueUnlock(enumParam101):
                                    var18 = enumParam101;
                            }
                            weaponItem._itemData = dataItem.byId.get(var18);
                        }
                        var25 = weaponItem._itemData.commonProps.ammo != null;
                    } else {
                        var25 = false;
                    }
                    if (var25) {
                        maxAmmo2 = weaponItem.getMaxAmmo();
                        if (maxAmmo < 0) {
                            var30 = 0;
                        } else {
                            if (maxAmmo2 < maxAmmo) {
                                var30 = maxAmmo2;
                            } else {
                                var30 = maxAmmo;
                            }
                        }
                        var29 = var30;
                    } else {
                        var29 = maxAmmo;
                    }
                    weaponItem.ammo = var29;
                }
                HUD.ME.updateAmmo(weapon.item);
            }
        }
    }

    public function killEntities(): Void {
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                weapon.killEntities();
            }
        }
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
    }

    public function onEquippedItemsUpdated(duringHeroInit: Bool = false): Void {
    }

    public function onDropAndUpdateItem(item: tool.InventItem): Void {
    }

    public function onPickItem(): Void {
    }

    public function onMobDeath(mob: en.Mob): Void {
    }

    public function tryToCounterGrenade(grenade: en.Grenade): Void {
        var asShield2: tool.weap.BaseShield;
        var owner2: en.Hero;
        var var18: Bool;
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.isShield()) {
                asShield2 = weapon.asShield();
                owner2 = asShield2.owner;
                var18 = owner2.life > 0 && !owner2.destroyed && asShield2.owner.lastParryShield == asShield2;
            } else {
                var18 = false;
            }
            if (var18) {
                weapon.asShield().counterGrenade(grenade);
                return;
            }
        }
    }

    public function cancelWeaponsAnticipation(): Void {
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                weapon.anticipateNext = false;
            }
        }
    }

    public function allowCrouch(): Bool {
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                return weapon.wInfos.allowCrouch;
            }
        }
        return false;
    }

    public function isPlayingAttackAnim(): Bool {
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.isPlayingAttackAnim()) {
                return true;
            }
        }
        return false;
    }

    public function interrupt(): Void {
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.isCharging()) {
                weapon.interrupt();
            }
        }
    }

    public function tryToCancelCharge(byWeapon: Bool): Bool {
        for (weapon in this.mainWeapons) {
            if (weapon != null && weapon.tryToCancel(byWeapon)) {
                return true;
            }
        }
        return false;
    }

    public function updateWeapons(): Void {
        var mainWeaponsLength: Int = this.mainWeapons.length;
        for (i in 0...mainWeaponsLength) {
            this.updateWeapon(i);
        }
    }

    public function updateWeapon(slot: Int): Void {
        var dynamicCharge2: Int;
        var heroController: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var129: Int;
        var var140: Int;
        var var35: Bool;
        var var152: Int;
        var var162: Bool;
        var permanentId: Int;
        var isHeld: Bool;
        var heroController4: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var210: Int;
        var var220: Bool;
        var var224: Int;
        var var40: Bool;
        var var236: Int;
        var var42: Bool;
        var var246: Bool;
        var heroCd: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var heroCd2: tool.Cooldown;
        var var269: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var heroController5: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var323: Int;
        var var336: Int;
        var var346: Bool;
        var var350: Int;
        var var360: Bool;
        var speed: Float;
        var curSkill: tool.Weapon.WeaponSkill;
        var var400: Float;
        var var46: Float;
        var var403: Float;
        var var406: Bool;
        var curSkill2: tool.Weapon.WeaponSkill;
        var var414: Float;
        var var419: Float;
        var var422: Bool;
        var parent6: tool.Controller;
        var var450: Int;
        var var459: Bool;
        var var463: Int;
        var var472: Bool;
        var var476: Int;
        var var486: Bool;
        var var446: Float;
        var parent2: tool.Controller;
        var var515: Int;
        var var525: Bool;
        var var529: Int;
        var var60: Bool;
        var var541: Int;
        var var62: Bool;
        var hero2: en.Hero;
        var var64: LevelMap;
        var var581: LevelMap;
        var cx2: Int;
        var var586: Int;
        var yr2: Float;
        var var65: LevelMap;
        var var635: Bool;
        var var617: LevelMap;
        var var619: Int;
        var var620: Int;
        var parent7: tool.Controller;
        var var671: Int;
        var var681: Bool;
        var var685: Int;
        var var695: Bool;
        var var699: Int;
        var var709: Bool;
        var var667: Float;
        var parent8: tool.Controller;
        var var740: Int;
        var var750: Bool;
        var var754: Int;
        var var763: Bool;
        var var767: Int;
        var var75: Bool;
        var var805: Float;
        var parent9: tool.Controller;
        var parentGc: GamePad;
        var var815: Float;
        var var816: Float;
        var var819: Int;
        var device2: hxd.Pad;
        var var828: Float;
        var var833: Float;
        var var834: Float;
        var var1052: Bool;
        var heroController3: tool.Controller.ControllerAccess;
        var var848: Int;
        var movementSticks2: Array<Int>;
        var leftDeadZone4: Null<Float>;
        var parent10: tool.Controller;
        var var869: Int;
        var var879: Bool;
        var var883: Int;
        var var893: Bool;
        var var897: Int;
        var var907: Bool;
        var var865: Float;
        var parent11: tool.Controller;
        var var939: Int;
        var var949: Bool;
        var var953: Int;
        var var962: Bool;
        var var966: Int;
        var var976: Bool;
        var var1007: Float;
        var parent12: tool.Controller;
        var parentGc2: GamePad;
        var var1018: Float;
        var var1019: Float;
        var var1026: Int;
        var device3: hxd.Pad;
        var var1036: Float;
        var var1041: Float;
        var var1043: Float;
        var hero3: en.Hero;
        var var1058: Int;
        var w: tool.Cooldown.Weapon = this.mainWeapons[slot];
        var key: Int = this.weaponInputs[slot];
        var autoHit: Bool = Main.ME.options.assistMode.modeAuto && this.canPerformAutoHit(w);
        if (w == null || this.hero.isUnconscious()) {
            return;
        }
        var ctrlOk: Bool = false;
        var var18: Bool = this.hero._level.game.hasCinematic();
        if (!var18) {
            if (autoHit) {
                ctrlOk = true;
            } else {
                dynamicCharge2 = w.get_curSkillInf().dynamicCharge;
                if (dynamicCharge2 == 0) {
                    heroController = this.hero.controller;
                    var18 = heroController.manualLock;
                    if (!var18 && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                        parent3 = heroController.parent;
                        var18 = parent3.padIsPressed(parent3.get_bindings().padA[key]);
                        if (!var18) {
                            var18 = parent3.padIsPressed(parent3.get_bindings().padB[key]);
                            if (!var18) {
                                var18 = parent3.padIsPressed(parent3.get_bindings().padC[key]);
                                if (!var18) {
                                    var129 = parent3.get_bindings().primary[key];
                                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var129 >= 0) {
                                        var18 = hxd.Key.isPressed(var129);
                                    } else {
                                        var18 = false;
                                    }
                                    if (!var18) {
                                        var140 = parent3.get_bindings().secondary[key];
                                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var140 >= 0) {
                                            var35 = hxd.Key.isPressed(var140);
                                        } else {
                                            var35 = false;
                                        }
                                    } else {
                                        var35 = true;
                                    }
                                    if (!var35) {
                                        var152 = parent3.get_bindings().third[key];
                                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var152 >= 0) {
                                            var162 = hxd.Key.isPressed(var152);
                                        } else {
                                            var162 = false;
                                        }
                                        ctrlOk = var162;
                                    } else {
                                        ctrlOk = true;
                                    }
                                } else {
                                    ctrlOk = true;
                                }
                            } else {
                                ctrlOk = true;
                            }
                        } else {
                            ctrlOk = true;
                        }
                    } else {
                        ctrlOk = false;
                    }
                } else {
                    var18 = w.isShield();
                    if (var18 && Main.ME.options.pressToggleShield) {
                        permanentId = w.item.permanentId;
                        isHeld = this.hero.cd.fastCheck.exists(1344274432);
                        heroController4 = this.hero.controller;
                        if (!heroController4.manualLock && !heroController4.parent.isLocked && (heroController4.parent.exclusiveId == null || heroController4.parent.exclusiveId == heroController4.id) && !(Sys.time() < heroController4.parent.suspendTimer)) {
                            parent4 = heroController4.parent;
                            if (!parent4.padIsPressed(parent4.get_bindings().padA[key]) && !parent4.padIsPressed(parent4.get_bindings().padB[key]) && !parent4.padIsPressed(parent4.get_bindings().padC[key])) {
                                var210 = parent4.get_bindings().primary[key];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var210 >= 0) {
                                    var220 = hxd.Key.isPressed(var210);
                                } else {
                                    var220 = false;
                                }
                                if (!var220) {
                                    var224 = parent4.get_bindings().secondary[key];
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var224 >= 0) {
                                        var40 = hxd.Key.isPressed(var224);
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = true;
                                }
                                if (!var40) {
                                    var236 = parent4.get_bindings().third[key];
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var236 >= 0) {
                                        var42 = hxd.Key.isPressed(var236);
                                    } else {
                                        var42 = false;
                                    }
                                    var246 = var42;
                                } else {
                                    var246 = true;
                                }
                            } else {
                                var246 = true;
                            }
                        } else {
                            var246 = false;
                        }
                        if (var246) {
                            if (isHeld) {
                                heroCd = this.hero.cd;
                                get2 = heroCd.fastCheck.get(1344274432);
                                if (get2 != null) {
                                    heroCd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    heroCd.fastCheck.remove(get2.k);
                                }
                            } else {
                                heroCd2 = this.hero.cd;
                                var269 = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                                get3 = heroCd2.fastCheck.get(1344274432);
                                if (get3 == null || var269 >= get3.frames || !false) {
                                    if (var269 <= 0.0 && get3 != null) {
                                        if (get3 != null) {
                                            heroCd2.cdList.remove(get3);
                                            get3.frames = 0.0;
                                            heroCd2.fastCheck.remove(get3.k);
                                        }
                                    } else {
                                        if (get3 != null) {
                                            get3.frames = var269;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(1344274432, var269);
                                            heroCd2.fastCheck.set(1344274432, cdInst);
                                            heroCd2.cdList.push(cdInst);
                                        }
                                    }
                                }
                                isHeld = true;
                            }
                        }
                        ctrlOk = isHeld;
                    } else {
                        heroController5 = this.hero.controller;
                        var18 = heroController5.manualLock;
                        if (!var18 && !heroController5.parent.isLocked && (heroController5.parent.exclusiveId == null || heroController5.parent.exclusiveId == heroController5.id) && !(Sys.time() < heroController5.parent.suspendTimer)) {
                            parent5 = heroController5.parent;
                            var18 = parent5.padIsDown(parent5.get_bindings().padA[key]);
                            if (!var18) {
                                var18 = parent5.padIsDown(parent5.get_bindings().padB[key]);
                                if (!var18) {
                                    var18 = parent5.padIsDown(parent5.get_bindings().padC[key]);
                                    if (!var18) {
                                        var323 = parent5.get_bindings().primary[key];
                                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var323 >= 0) {
                                            var18 = hxd.Key.isDown(var323);
                                        } else {
                                            var18 = false;
                                        }
                                        if (!var18) {
                                            var336 = parent5.get_bindings().secondary[key];
                                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var336 >= 0) {
                                                var346 = hxd.Key.isDown(var336);
                                            } else {
                                                var346 = false;
                                            }
                                        } else {
                                            var346 = true;
                                        }
                                        if (!var346) {
                                            var350 = parent5.get_bindings().third[key];
                                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var350 >= 0) {
                                                var360 = hxd.Key.isDown(var350);
                                            } else {
                                                var360 = false;
                                            }
                                            ctrlOk = var360;
                                        } else {
                                            ctrlOk = true;
                                        }
                                    } else {
                                        ctrlOk = true;
                                    }
                                } else {
                                    ctrlOk = true;
                                }
                            } else {
                                ctrlOk = true;
                            }
                        } else {
                            ctrlOk = false;
                        }
                    }
                }
            }
        }
        if (ctrlOk) {
            this.hero.heroSignals.weaponButtonPressedSignal.dispatch();
        }
        if (ctrlOk && w.requireRelease) {
            return;
        }
        if (!ctrlOk && w.requireRelease) {
            w.requireRelease = false;
        }
        if (this.canUseWeapon(w, this.hero, slot, ctrlOk, key)) {
            if (w.tryToUse()) {
                speed = this.getWeaponAttackSpeed(w);
                this.onWeaponUse(w, slot);
                w.prepare(speed);
            }
        } else {
            var length2: Int = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<Dynamic>).length;
            if (length2 == 0 && (w.get_curSkillInf().dynamicCharge == 0 || w.get_curSkillInf().dynamicCharge == 2 || w.get_curSkillInf().dynamicCharge == 3) && ctrlOk && (w.isReady() || !w.isLastCycle()) && w.wInfos.item != "ParryShield") {
                w.anticipateNext = true;
                w.onAnticipate();
            }
        }
        if (!ctrlOk && w.isCharging()) {
            if (w.wInfos.item == "ParryShield") {
                w.interrupt();
            }
            var dynamicCharge3: Int = w.get_curSkillInf().dynamicCharge;
            if (dynamicCharge3 == 1) {
                w.interrupt();
            }
            var dynamicCharge4: Int = w.get_curSkillInf().dynamicCharge;
            if (dynamicCharge4 == 2) {
                curSkill = w.get_curSkill();
                if (curSkill.chargeF <= 0.01) {
                    var400 = 1.0;
                } else {
                    var46 = curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                    var403 = 1.0 - var46;
                    var46 = (1.0 - var46 < 0.0 ? 0.0 : (var403 > 1.0 ? 1.0 : var403));
                    var400 = var46;
                }
                var406 = var400 >= 1.0;
            } else {
                var406 = false;
            }
            if (var406) {
                w.interrupt();
            }
            var dynamicCharge5: Int = w.get_curSkillInf().dynamicCharge;
            if (dynamicCharge5 == 3) {
                curSkill2 = w.get_curSkill();
                if (curSkill2.chargeF <= 0.01) {
                    var414 = 1.0;
                } else {
                    var46 = curSkill2.chargeF / (curSkill2.chargeMaxF * curSkill2.chargeMul);
                    var419 = 1.0 - var46;
                    var46 = (1.0 - var46 < 0.0 ? 0.0 : (var419 > 1.0 ? 1.0 : var419));
                    var414 = var46;
                }
                var422 = var414 >= 1.0;
            } else {
                var422 = false;
            }
            if (var422) {
                w.interrupt();
            }
        }
        if (w.isCharging()) {
            var heroController6: tool.Controller.ControllerAccess = this.hero.controller;
            var var430: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController6.getMovementSticks(true);
            var leftDeadZone2: Null<Float> = heroController6.leftDeadZone;
            if (!heroController6.manualLock && !heroController6.parent.isLocked && (heroController6.parent.exclusiveId == null || heroController6.parent.exclusiveId == heroController6.id) && !(Sys.time() < heroController6.parent.suspendTimer)) {
                parent6 = heroController6.parent;
                var450 = parent6.get_bindings().primary[12];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var450 >= 0) {
                    var459 = hxd.Key.isDown(var450);
                } else {
                    var459 = false;
                }
                if (!var459) {
                    var463 = parent6.get_bindings().secondary[12];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var463 >= 0) {
                        var472 = hxd.Key.isDown(var463);
                    } else {
                        var472 = false;
                    }
                } else {
                    var472 = true;
                }
                if (!var472) {
                    var476 = parent6.get_bindings().third[12];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var476 >= 0) {
                        var486 = hxd.Key.isDown(var476);
                    } else {
                        var486 = false;
                    }
                } else {
                    var486 = true;
                }
                if (!(!var486 && !parent6.padIsDown(parent6.get_bindings().padA[12]) && !parent6.padIsDown(parent6.get_bindings().padB[12])) || parent6.padIsDown(parent6.get_bindings().padC[12])) {
                    var446 = -1.0 * var430;
                } else {
                    parent2 = heroController6.parent;
                    var515 = parent2.get_bindings().primary[10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var515 >= 0) {
                        var525 = hxd.Key.isDown(var515);
                    } else {
                        var525 = false;
                    }
                    if (!var525) {
                        var529 = parent2.get_bindings().secondary[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var529 >= 0) {
                            var60 = hxd.Key.isDown(var529);
                        } else {
                            var60 = false;
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var541 = parent2.get_bindings().third[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var541 >= 0) {
                            var62 = hxd.Key.isDown(var541);
                        } else {
                            var62 = false;
                        }
                    } else {
                        var62 = true;
                    }
                    if (!(!var62 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                        var446 = 1.0 * var430;
                    } else {
                        var446 = 0.0;
                    }
                }
            } else {
                var446 = 0.0;
            }
            if (var446 < 0.0) {
                hero2 = this.hero;
                if (hero2._level != null) {
                    if (hero2._level == null) {
                        var64 = null;
                    } else {
                        var64 = hero2._level.map;
                    }
                    if (var64 != null) {
                        if (hero2._level == null) {
                            var581 = null;
                        } else {
                            var581 = hero2._level.map;
                        }
                        cx2 = hero2.cx;
                        var586 = hero2.cy + 1;
                        if (cx2 < 0 || cx2 >= var581.wid || var586 < 0 || var586 >= var581.hei || var581.collisions[cx2 + var586 * var581.wid] & 1 != 0) {
                            yr2 = hero2.yr;
                            if (hero2._level == null) {
                                var65 = null;
                            } else {
                                var65 = hero2._level.map;
                            }
                            var46 = var65.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                            if (yr2 >= var46 && hero2.dy == 0.0) {
                                var635 = true;
                            } else {
                                if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                    if (hero2._level == null) {
                                        var617 = null;
                                    } else {
                                        var617 = hero2._level.map;
                                    }
                                    var619 = hero2.cx;
                                    var620 = hero2.cy;
                                    var635 = var619 >= 0 && var619 < var617.wid && var620 >= 0 && var620 < var617.hei && var617.collisions[var619 + var620 * var617.wid] & 512 != 0;
                                } else {
                                    var635 = false;
                                }
                            }
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var617 = null;
                                } else {
                                    var617 = hero2._level.map;
                                }
                                var619 = hero2.cx;
                                var620 = hero2.cy;
                                var635 = var619 >= 0 && var619 < var617.wid && var620 >= 0 && var620 < var617.hei && var617.collisions[var619 + var620 * var617.wid] & 512 != 0;
                            } else {
                                var635 = false;
                            }
                        }
                    } else {
                        var635 = false;
                    }
                } else {
                    var635 = false;
                }
            } else {
                var635 = false;
            }
            if (var635 && w.wInfos.allowCrouch) {
                this.hero.setAffectS(0, 0.05, 0.0, null);
            } else {
                this.hero.removeAllAffects(0);
            }
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var650: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController2.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = heroController2.leftDeadZone;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                parent7 = heroController2.parent;
                var671 = parent7.get_bindings().primary[11];
                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var671 >= 0) {
                    var681 = hxd.Key.isDown(var671);
                } else {
                    var681 = false;
                }
                if (!var681) {
                    var685 = parent7.get_bindings().secondary[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var685 >= 0) {
                        var695 = hxd.Key.isDown(var685);
                    } else {
                        var695 = false;
                    }
                } else {
                    var695 = true;
                }
                if (!var695) {
                    var699 = parent7.get_bindings().third[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var699 >= 0) {
                        var709 = hxd.Key.isDown(var699);
                    } else {
                        var709 = false;
                    }
                } else {
                    var709 = true;
                }
                if (!(!var709 && !parent7.padIsDown(parent7.get_bindings().padA[11]) && !parent7.padIsDown(parent7.get_bindings().padB[11])) || parent7.padIsDown(parent7.get_bindings().padC[11])) {
                    var667 = -1.0 * var650;
                } else {
                    parent8 = heroController2.parent;
                    var740 = parent8.get_bindings().primary[13];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var740 >= 0) {
                        var750 = hxd.Key.isDown(var740);
                    } else {
                        var750 = false;
                    }
                    if (!var750) {
                        var754 = parent8.get_bindings().secondary[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var754 >= 0) {
                            var763 = hxd.Key.isDown(var754);
                        } else {
                            var763 = false;
                        }
                    } else {
                        var763 = true;
                    }
                    if (!var763) {
                        var767 = parent8.get_bindings().third[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var767 >= 0) {
                            var75 = hxd.Key.isDown(var767);
                        } else {
                            var75 = false;
                        }
                    } else {
                        var75 = true;
                    }
                    if (!(!var75 && !parent8.padIsDown(parent8.get_bindings().padA[13]) && !parent8.padIsDown(parent8.get_bindings().padB[13])) || parent8.padIsDown(parent8.get_bindings().padC[13])) {
                        var667 = 1.0 * var650;
                    } else {
                        if (heroController2.parent.gc == null) {
                            var667 = 0.0;
                        } else {
                            var805 = 0.0;
                            for (var809 in movementSticks) {
                                parent9 = heroController2.parent;
                                parentGc = heroController2.parent.gc;
                                if (leftDeadZone3 == null) {
                                    var815 = -1.0;
                                } else {
                                    var816 = cast(leftDeadZone3, Float);
                                    var815 = (var816 < 0.0 ? 0.0 : (var816 > 1.0 ? 1.0 : var816));
                                }
                                if (parentGc.device != null) {
                                    var819 = GamePad.MAPPING[var809];
                                    if (var819 > -1 && var819 < parentGc.device.values.length) {
                                        device2 = parentGc.device;
                                        var828 = parentGc.device.values[var819];
                                    } else {
                                        var828 = 0.0;
                                    }
                                    if (var815 < 0.0) {
                                        var833 = parentGc.deadZone;
                                    } else {
                                        var833 = var815;
                                    }
                                    var834 = (-var833 < var828 && var828 < var833 ? 0.0 : var828);
                                } else {
                                    var834 = 0.0;
                                }
                                var805 += var834;
                            }
                            var667 = var805 * var650;
                        }
                    }
                }
            } else {
                var667 = 0.0;
            }
            if (var667 < 0.0 && this.hero.dir == 1) {
                var1052 = true;
            } else {
                heroController3 = this.hero.controller;
                var848 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                movementSticks2 = heroController3.getMovementSticks(null);
                leftDeadZone4 = heroController3.leftDeadZone;
                if (!heroController3.manualLock && !heroController3.parent.isLocked && (heroController3.parent.exclusiveId == null || heroController3.parent.exclusiveId == heroController3.id) && !(Sys.time() < heroController3.parent.suspendTimer)) {
                    parent10 = heroController3.parent;
                    var869 = parent10.get_bindings().primary[11];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var869 >= 0) {
                        var879 = hxd.Key.isDown(var869);
                    } else {
                        var879 = false;
                    }
                    if (!var879) {
                        var883 = parent10.get_bindings().secondary[11];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var883 >= 0) {
                            var893 = hxd.Key.isDown(var883);
                        } else {
                            var893 = false;
                        }
                    } else {
                        var893 = true;
                    }
                    if (!var893) {
                        var897 = parent10.get_bindings().third[11];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var897 >= 0) {
                            var907 = hxd.Key.isDown(var897);
                        } else {
                            var907 = false;
                        }
                    } else {
                        var907 = true;
                    }
                    if (!(!var907 && !parent10.padIsDown(parent10.get_bindings().padA[11]) && !parent10.padIsDown(parent10.get_bindings().padB[11])) || parent10.padIsDown(parent10.get_bindings().padC[11])) {
                        var865 = -1.0 * var848;
                    } else {
                        parent11 = heroController3.parent;
                        var939 = parent11.get_bindings().primary[13];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var939 >= 0) {
                            var949 = hxd.Key.isDown(var939);
                        } else {
                            var949 = false;
                        }
                        if (!var949) {
                            var953 = parent11.get_bindings().secondary[13];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var953 >= 0) {
                                var962 = hxd.Key.isDown(var953);
                            } else {
                                var962 = false;
                            }
                        } else {
                            var962 = true;
                        }
                        if (!var962) {
                            var966 = parent11.get_bindings().third[13];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var966 >= 0) {
                                var976 = hxd.Key.isDown(var966);
                            } else {
                                var976 = false;
                            }
                        } else {
                            var976 = true;
                        }
                        if (!(!var976 && !parent11.padIsDown(parent11.get_bindings().padA[13]) && !parent11.padIsDown(parent11.get_bindings().padB[13])) || parent11.padIsDown(parent11.get_bindings().padC[13])) {
                            var865 = 1.0 * var848;
                        } else {
                            if (heroController3.parent.gc == null) {
                                var865 = 0.0;
                            } else {
                                var1007 = 0.0;
                                for (var1011 in movementSticks2) {
                                    parent12 = heroController3.parent;
                                    parentGc2 = heroController3.parent.gc;
                                    if (leftDeadZone4 == null) {
                                        var1018 = -1.0;
                                    } else {
                                        var1019 = cast(leftDeadZone4, Float);
                                        var1018 = (var1019 < 0.0 ? 0.0 : (var1019 > 1.0 ? 1.0 : var1019));
                                    }
                                    if (parentGc2.device != null) {
                                        var1026 = GamePad.MAPPING[var1011];
                                        if (var1026 > -1 && var1026 < parentGc2.device.values.length) {
                                            device3 = parentGc2.device;
                                            var1036 = parentGc2.device.values[var1026];
                                        } else {
                                            var1036 = 0.0;
                                        }
                                        if (var1018 < 0.0) {
                                            var1041 = parentGc2.deadZone;
                                        } else {
                                            var1041 = var1018;
                                        }
                                        var1043 = (-var1041 < var1036 && var1036 < var1041 ? 0.0 : var1036);
                                    } else {
                                        var1043 = 0.0;
                                    }
                                    var1007 += var1043;
                                }
                                var865 = var1007 * var848;
                            }
                        }
                    }
                } else {
                    var865 = 0.0;
                }
                var1052 = var865 > 0.0 && this.hero.dir == -1;
            }
            if (var1052 && w.allowTurnDuringCharge()) {
                hero3 = this.hero;
                var1058 = (-this.hero.dir >= 0 ? 1 : -1);
                if (hero3.onDirChange != null && hero3.dir != var1058) {
                    hero3.onDirChange(var1058);
                }
                hero3.dir = var1058;
                w.onOwnerTurned();
            }
        }
    }

    public function canUseWeapon(w: tool.Cooldown.Weapon, hero: en.Hero, posId: Int, ctrlOk: Bool = true, key: Null<Int>): Bool {
        var heroController: tool.Controller.ControllerAccess;
        var var43: Int;
        var parent2: tool.Controller;
        var var74: Int;
        var var82: Bool;
        var var86: Int;
        var var29: Bool;
        var var98: Int;
        var var31: Bool;
        var rapidFireOk: Bool;
        if (!ctrlOk && (w.item.hasTag("RapidFire") || Main.ME.options.holdToAttack) && !this.hero.cd.fastCheck.exists(1447034880) && !this.hero.cd.fastCheck.exists(1449132032)) {
            if (key != null) {
                heroController = this.hero.controller;
                var43 = cast(key, Int);
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent2 = heroController.parent;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[var43]) && !parent2.padIsDown(parent2.get_bindings().padB[var43]) && !parent2.padIsDown(parent2.get_bindings().padC[var43])) {
                        var74 = parent2.get_bindings().primary[var43];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var74 >= 0) {
                            var82 = hxd.Key.isDown(var74);
                        } else {
                            var82 = false;
                        }
                        if (!var82) {
                            var86 = parent2.get_bindings().secondary[var43];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var86 >= 0) {
                                var29 = hxd.Key.isDown(var86);
                            } else {
                                var29 = false;
                            }
                        } else {
                            var29 = true;
                        }
                        if (!var29) {
                            var98 = parent2.get_bindings().third[var43];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var98 >= 0) {
                                var31 = hxd.Key.isDown(var98);
                            } else {
                                var31 = false;
                            }
                            rapidFireOk = var31;
                        } else {
                            rapidFireOk = true;
                        }
                    } else {
                        rapidFireOk = true;
                    }
                } else {
                    rapidFireOk = false;
                }
            } else {
                rapidFireOk = true;
            }
        } else {
            rapidFireOk = false;
        }
        return w.isReady() && (!Std.is(w, tool.weap.BaseShield) || !this.hero.cd.fastCheck.exists(1348468736)) && (ctrlOk || rapidFireOk || w.anticipateNext) && ((w.canStartChargeEarly() || !hero.controlsLocked()) && !hero.isChargingSkill() || w.canCancel() && this.tryToCancelCharge(true)) && (this.weaponControlLocks.get(posId) : Array<Dynamic>).length == 0;
    }

    public function onWeaponExecute(weapon: tool.Cooldown.Weapon): Void {
    }

    public function startBackpackEffects(duration: Float): Void {
    }

    public function onLevelChanged(): Void {
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                weapon.onLevelChanged(this.hero._level);
            }
        }
    }

    public function resetTpItems(): Void {
        if (this.mainWeapons == null) {
            return;
        }
        var javelinWeapon: tool.Cooldown.Weapon = this.findInMain(tool.weap.ThrowingSpearWeapon);
        if (javelinWeapon != null) {
            var javelin: tool.weap.ThrowingSpearWeapon = (cast javelinWeapon : tool.weap.ThrowingSpearWeapon);
            javelin.resetAmmo();
        }
    }

    public function resetChargeDashItems(): Void {
        if (this.mainWeapons == null) {
            return;
        }
        var katanaWeapon: tool.Cooldown.Weapon = this.findInMain(tool.weap.Katana);
        if (katanaWeapon != null) {
            var katana: tool.weap.Katana = (cast katanaWeapon : tool.weap.Katana);
            katana.cancelDashCharge();
        }
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        super.onOwnerCooldownEnd(k, subIndex);
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                weapon.onOwnerCooldownEnd(k, subIndex);
            }
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        var weapon: tool.Cooldown.Weapon = null;
        for (weapon_it in this.mainWeapons) {
            weapon = weapon_it;
            if (weapon != null) {
                weapon.cd.update(pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0));
            }
        }
        for (weapon in this.backpackWeapons) {
            if (weapon != null) {
                weapon.cd.update(pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0));
            }
        }
        if (Main.ME.options.assistMode.autoBreakDoors) {
            this.autoBreakDoors();
        }
        if (this.hero.affects[11].length <= 0) {
            this.updateWeapons();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var weapon: tool.Cooldown.Weapon = null;
        for (weapon_it in this.mainWeapons) {
            weapon = weapon_it;
            if (weapon != null && !weapon.destroyed) {
                weapon.fixedUpdate();
            }
        }
        for (weapon in this.backpackWeapons) {
            if (weapon != null && !weapon.destroyed) {
                weapon.fixedUpdate();
            }
        }
        this.updateTutorials();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (weapon in this.mainWeapons) {
            if (weapon != null && !weapon.destroyed) {
                weapon.postUpdate();
            }
        }
    }

    public function getWeaponAttackSpeed(w: tool.Cooldown.Weapon): Float {
        var attackSpeed: Float = 1.0;
        if (this.hero.inventory.hasItem("P_AttackSpeed_Combo") && this.hero.cd.fastCheck.exists(1342177280) && this.lastWeaponUsed != null && this.lastWeaponUsed != w) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_AttackSpeed_Combo");
            attackSpeed += cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * (this.hero.getRelevantPerkTier("P_AttackSpeed_Combo") - 1);
        }
        return attackSpeed;
    }

    public function onWeaponUse(w: tool.Cooldown.Weapon, slot: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var31: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        this.cancelWeaponsAnticipation();
        this.hero.cancelMainSkills(null);
        this.lastWeaponUsed = w;
        var heroCd: tool.Cooldown = this.hero.cd;
        var heroCd2: tool.Cooldown = this.hero.cd;
        var var42: Float = Math.ffloor(cast((cast Data.item.byId.get("P_AttackSpeed_Combo") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.duration, Float) * heroCd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1342177280);
        if (get2 == null || var42 >= get2.frames || !false) {
            if (var42 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var42;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1342177280, var42);
                    heroCd.fastCheck.set(1342177280, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
        this.hero.pushScarf(-this.hero.dir);
        if (!Main.ME.options.assistMode.modeAuto) {
            var hero2: en.Hero = this.hero;
            var31 = hero2.collisionMode == CollisionMode.Ladder || hero2.collisionMode == CollisionMode.WallGrab;
        } else {
            var31 = false;
        }
        if (var31) {
            this.hero.stopClimbing();
            var heroCd3: tool.Cooldown = this.hero.cd;
            var var70: Int = 1256194048 | (this.hero.dir & 2097151);
            var var80: Float = Math.ffloor(0.1 * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = heroCd3.fastCheck.get(var70);
            if (get3 == null || var80 >= get3.frames || !false) {
                if (var80 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        heroCd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        heroCd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var80;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(var70, var80);
                        heroCd3.fastCheck.set(var70, cdInst2);
                        heroCd3.cdList.push(cdInst2);
                    }
                }
            }
            var heroCd4: tool.Cooldown = this.hero.cd;
            var var106: Float = Math.ffloor(this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = heroCd4.fastCheck.get(736100352);
            if (get4 == null || var106 >= get4.frames || !false) {
                if (var106 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        heroCd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        heroCd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var106;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(736100352, var106);
                        heroCd4.fastCheck.set(736100352, cdInst3);
                        heroCd4.cdList.push(cdInst3);
                    }
                }
            }
        }
    }

    public function updateTutorials(): Void {
    }

    public function canPerformAutoHit(weapon: tool.Cooldown.Weapon): Bool {
        var manuallyAttacking: Bool;
        var heroCd: tool.Cooldown;
        var var43: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var heroCd2: tool.Cooldown;
        var var75: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (weapon == null) {
            return false;
        }
        if (!weapon.item.isGroup(4)) {
            return false;
        }
        if (!this.hero.controlsLocked() && this.hero.life > 0) {
            if (this.hero.affects[3].length <= 0) {
                manuallyAttacking = this.hero.controller.isAnyActionDown();
                if (this.hero.cd.fastCheck.exists(-1853882368) && manuallyAttacking) {
                    if (weapon != null) {
                        weapon.anticipateNext = false;
                        if (weapon.isCharging()) {
                            weapon.interrupt();
                        }
                    }
                    heroCd = this.hero.cd;
                    var43 = Math.ffloor(2.0 * 1000.0) / 1000.0;
                    get2 = heroCd.fastCheck.get(-1853882368);
                    if (get2 == null || var43 >= get2.frames || !false) {
                        if (var43 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                heroCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                heroCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var43;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1853882368, var43);
                                heroCd.fastCheck.set(-1853882368, cdInst);
                                heroCd.cdList.push(cdInst);
                            }
                        }
                    }
                } else {
                    if (!this.hero.cd.fastCheck.exists(-1853882368) && !manuallyAttacking && weapon != null && weapon.autoAimSpecialModeAuto(null) != -1) {
                        heroCd2 = this.hero.cd;
                        var75 = Math.ffloor(2.0 * 1000.0) / 1000.0;
                        get3 = heroCd2.fastCheck.get(-1853882368);
                        if (get3 == null || var75 >= get3.frames || !false) {
                            if (var75 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    heroCd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    heroCd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var75;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(-1853882368, var75);
                                    heroCd2.fastCheck.set(-1853882368, cdInst2);
                                    heroCd2.cdList.push(cdInst2);
                                }
                            }
                        }
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    }

    public function autoBreakDoors(): Void {
        var meleeWeapon: tool.Cooldown.Weapon;
        var startSword: tool.InventItem;
        var defSwordOwner: en.Hero;
        if (!this.hero.controlsLocked() && this.hero.life > 0) {
            if (this.hero.affects[3].length <= 0) {
                meleeWeapon = this.findFirstMeleeWeapon();
                if (meleeWeapon != null) {
                    meleeWeapon.autoAimSpecialModeAuto(true);
                } else {
                    if (tool.hero.HeroWeaponsManager.defSword == null) {
                        startSword = tool.InventItem.fromItem("StartSword", null);
                        tool.hero.HeroWeaponsManager.defSword = new tool.weap.StartSword(this.hero, startSword);
                    } else {
                        defSwordOwner = tool.hero.HeroWeaponsManager.defSword.owner;
                        if (defSwordOwner != this.hero) {
                            tool.hero.HeroWeaponsManager.defSword.owner = this.hero;
                        }
                    }
                    tool.hero.HeroWeaponsManager.defSword.autoAimSpecialModeAuto(true);
                }
                return;
            }
        }
    }

    public override function getCLID(): Int {
        return tool.hero.HeroWeaponsManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var get2: Array<String>;
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var var112: Int;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ofString2: haxe.io.Bytes;
        var var157: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out15: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out16: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var weaponControlLocks2: haxe.ds.IntMap<Array<Dynamic>> = this.weaponControlLocks;
        if (weaponControlLocks2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var9: Array<Int> = ([] : Array<Int>);
            var keys2: { function hasNext(): Bool; function next(): Int; } = weaponControlLocks2.keys();
            while (keys2.hasNext()) {
                var9.push(keys2.next());
            }
            var var35: Int = var9.length + 1;
            if (var35 >= 0 && var35 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var35;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var35);
                @:privateAccess out5.pos += 4;
            }
            for (var68 in var9) {
                if (var68 >= 0 && var68 < 128) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = var68;
                } else {
                    out7 = __ctx.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    b6 = (@:privateAccess out7.b);
                    pos6 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos6 + 1;
                    b6[pos6] = 128;
                    out8 = __ctx.out;
                    if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                        (@:privateAccess out8.__expand(0));
                    }
                    (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var68);
                    @:privateAccess out8.pos += 4;
                }
                get2 = cast weaponControlLocks2.get(var68);
                if (get2 == null) {
                    out9 = __ctx.out;
                    if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                        (@:privateAccess out9.__expand(0));
                    }
                    b7 = (@:privateAccess out9.b);
                    pos7 = (@:privateAccess out9.pos);
                    @:privateAccess out9.pos = pos7 + 1;
                    b7[pos7] = 0;
                } else {
                    var112 = get2.length + 1;
                    if (var112 >= 0 && var112 < 128) {
                        out10 = __ctx.out;
                        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                            (@:privateAccess out10.__expand(0));
                        }
                        b8 = (@:privateAccess out10.b);
                        pos8 = (@:privateAccess out10.pos);
                        @:privateAccess out10.pos = pos8 + 1;
                        b8[pos8] = var112;
                    } else {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b9 = (@:privateAccess out11.b);
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = 128;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                            (@:privateAccess out12.__expand(0));
                        }
                        (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), var112);
                        @:privateAccess out12.pos += 4;
                    }
                    for (var18 in get2) {
                        if (var18 == null) {
                            out13 = __ctx.out;
                            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                                (@:privateAccess out13.__expand(0));
                            }
                            b10 = (@:privateAccess out13.b);
                            pos10 = (@:privateAccess out13.pos);
                            @:privateAccess out13.pos = pos10 + 1;
                            b10[pos10] = 0;
                        } else {
                            ofString2 = haxe.io.Bytes.ofString(var18, null);
                            var157 = ofString2.length + 1;
                            if (var157 >= 0 && var157 < 128) {
                                out14 = __ctx.out;
                                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                                    (@:privateAccess out14.__expand(0));
                                }
                                b11 = (@:privateAccess out14.b);
                                pos11 = (@:privateAccess out14.pos);
                                @:privateAccess out14.pos = pos11 + 1;
                                b11[pos11] = var157;
                            } else {
                                out15 = __ctx.out;
                                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                                    (@:privateAccess out15.__expand(0));
                                }
                                b12 = (@:privateAccess out15.b);
                                pos12 = (@:privateAccess out15.pos);
                                @:privateAccess out15.pos = pos12 + 1;
                                b12[pos12] = 128;
                                out16 = __ctx.out;
                                if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                                    (@:privateAccess out16.__expand(0));
                                }
                                (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), var157);
                                @:privateAccess out16.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                        }
                    }
                }
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("weaponControlLocks");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PInt : Dynamic), (hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)) : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.hero.HeroWeaponsManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        var intMap: haxe.ds.IntMap<Array<String>> = new haxe.ds.IntMap<Array<String>>();
        intMap.set(0, ([] : Array<String>));
        intMap.set(1, ([] : Array<String>));
        this.weaponControlLocks = intMap;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: haxe.ds.IntMap<Array<String>>;
        var input3: haxe.io.Bytes;
        var inPos5: Int;
        var var36: Int;
        var k0: Int;
        var input4: haxe.io.Bytes;
        var inPos3: Int;
        var var11: Int;
        var var47: Int;
        var v0: Array<String>;
        var var55: Int;
        var input5: haxe.io.Bytes;
        var inPos4: Int;
        var var19: Int;
        var var61: Int;
        var var22: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var25: Int = input2.get(inPos2);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var32: Int = var25;
        if (var25 == 0) {
            var8 = null;
        } else {
            var8 = new haxe.ds.IntMap<Array<String>>();
            while (true) {
                var32--;
                if (var32 <= 0) {
                    break;
                }
                input3 = __ctx.input;
                inPos5 = __ctx.inPos;
                var36 = inPos5;
                __ctx.inPos = inPos5 + 1;
                k0 = input3.get(inPos5);
                if (k0 == 128) {
                    k0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                input4 = __ctx.input;
                inPos3 = __ctx.inPos;
                var11 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var47 = input4.get(inPos3);
                if (var47 == 128) {
                    var47 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var47 == 0) {
                    v0 = null;
                } else {
                    var55 = var47 - 1;
                    v0 = ([] : Array<String>);
                    for (var17 in 0...var55) {
                        input5 = __ctx.input;
                        inPos4 = __ctx.inPos;
                        var19 = inPos4;
                        __ctx.inPos = inPos4 + 1;
                        var61 = input5.get(inPos4);
                        if (var61 == 128) {
                            var61 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var61 == 0) {
                            var22 = null;
                        } else {
                            var22 = __ctx.input.getString(__ctx.inPos, var61 - 1, null);
                            __ctx.inPos += var61 - 1;
                        }
                        v0[var17] = var22;
                    }
                }
                var8.set(k0, v0);
            }
        }
        this.weaponControlLocks = var8;
    }
}
