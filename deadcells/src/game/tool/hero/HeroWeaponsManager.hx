// This file has been completely decompiled.
package tool.hero;

import level.LevelMap;
import ui.HUD;
import libs.heaps.GamePad;
import tool.Cooldown.Weapon;
import en.Active;

class HeroWeaponsManager extends tool.HeroManager {
    public static var defSword: tool.weap.StartSword = null;

    public var mainWeapons: Array<tool.Cooldown.Weapon>;
    public var backpackWeapons: Array<tool.Cooldown.Weapon>;
    public var weaponInputs: Array<Int>;
    public var lastWeaponUsed: tool.Cooldown.Weapon;
    @:s public var weaponControlLocks: haxe.ds.IntMap<Array<String>> = [0 => ([] : Array<String>), 1 => ([] : Array<String>)];

    public function new(h: en.Hero) {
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
        var backpackWeapon: tool.Cooldown.Weapon = this.backpackWeapons[id];
        var backpackWeapons: Array<tool.Cooldown.Weapon>;
        var weapon: tool.Cooldown.Weapon;
        if (backpackWeapon != null) {
            backpackWeapon.dispose();
            backpackWeapons = cast this.backpackWeapons;
            weapon = null;
        } else {
            return false;
        }
        backpackWeapons[id] = weapon;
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
        if (pr.Game.ME.hasCinematic()) {
            return false;
        }
        for (i in 0...this.mainWeapons.length) {
            if (this.mainWeapons[i] == weap) {
                var heroController: tool.Controller.ControllerAccess;
                heroController = this.hero.controller;
                var weaponInput: Int;
                weaponInput = this.weaponInputs[i];
                var parent: tool.Controller;
                var padA: Int;
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent = heroController.parent;
                    padA = parent.get_bindings().padA[weaponInput];
                var padIsDown: Bool;
                padIsDown = parent.padIsDown(padA);
                if (!padIsDown && !parent.padIsDown(parent.get_bindings().padB[weaponInput]) && !parent.padIsDown(parent.get_bindings().padC[weaponInput])) {
                    var primary: Int;
                    primary = parent.get_bindings().primary[weaponInput];
                    var isDown: Bool = (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary));
                    var isDown2: Bool;
                    if (!isDown) {
                        var secondary: Int;
                        secondary = parent.get_bindings().secondary[weaponInput];
                        if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                            isDown2 = false;
                        } else {
                            isDown2 = hxd.Key.isDown(secondary);
                        }
                    } else {
                        isDown2 = true;
                    }
                    var third: Int;
                    if (!isDown2) {
                        third = parent.get_bindings().third[weaponInput];
                        if (parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                            return false;
                        }
                        return hxd.Key.isDown(third);
                    }
                    return true;
                }
                return true;
                }
                return false;
            }
        }
        return false;
    }

    public function hasButtonPressedForWeapon(weap: tool.Cooldown.Weapon): Bool {
        if (pr.Game.ME.hasCinematic()) {
            return false;
        }
        for (i in 0...this.mainWeapons.length) {
            if (this.mainWeapons[i] == weap) {
                var heroController: tool.Controller.ControllerAccess;
                heroController = this.hero.controller;
                var weaponInput: Int;
                weaponInput = this.weaponInputs[i];
                var parent: tool.Controller;
                var padA: Int;
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent = heroController.parent;
                    padA = parent.get_bindings().padA[weaponInput];
                var padIsPressed: Bool;
                padIsPressed = parent.padIsPressed(padA);
                if (!padIsPressed && !parent.padIsPressed(parent.get_bindings().padB[weaponInput]) && !parent.padIsPressed(parent.get_bindings().padC[weaponInput])) {
                    var primary: Int;
                    primary = parent.get_bindings().primary[weaponInput];
                    var isPressed: Bool = (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isPressed(primary));
                    var isPressed2: Bool;
                    if (!isPressed) {
                        var secondary: Int;
                        secondary = parent.get_bindings().secondary[weaponInput];
                        if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                            isPressed2 = false;
                        } else {
                            isPressed2 = hxd.Key.isPressed(secondary);
                        }
                    } else {
                        isPressed2 = true;
                    }
                    var third: Int;
                    if (!isPressed2) {
                        third = parent.get_bindings().third[weaponInput];
                        if (parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                            return false;
                        }
                        return hxd.Key.isPressed(third);
                    }
                    return true;
                }
                return true;
                }
                return false;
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
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<String>; } = this.weaponControlLocks.iterator();
            while (lock.hasNext()) {
                var lock1: Array<String>;
                lock1 = cast lock.next();
                var n: Int;
                n = -1;
                var n2: Int;
                n2 = -1;
                for (item in lock1) {
                    n2++;
                    if (item == str) {
                        n = n2;
                        break;
                    }
                }
                if (n < 0) {
                    lock1.push(str);
                    HUD.ME.setWeaponFade(id, true);
                }
                id++;
            }
        } else {
            var n3: Int = -1;
            var n4: Int = -1;
            for (item2 in (cast this.weaponControlLocks.get(id) : Array<String>)) {
                n4++;
                if (item2 == str) {
                    n3 = n4;
                    break;
                }
            }
            if (n3 < 0) {
                (this.weaponControlLocks.get(id)).push(str);
                HUD.ME.setWeaponFade(id, true);
            }
        }
    }

    public function removeWeaponLock(str: String, id: Int = -1): Void {
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<String>; } = this.weaponControlLocks.iterator();
            while (lock.hasNext()) {
                var lock1: Array<String>;
                lock1 = lock.next();
                lock1.remove(str);
                HUD.ME.setWeaponFade(id, false);
                id++;
            }
        } else {
            (this.weaponControlLocks.get(id)).remove(str);
            HUD.ME.setWeaponFade(id, false);
        }
    }

    public function applyHudLockFade(): Void {
        var length2: Int = (this.weaponControlLocks.get(0)).length;
        if (length2 > 0) {
            HUD.ME.setWeaponFade(0, true);
        }
        var length3: Int = (this.weaponControlLocks.get(1)).length;
        if (length3 > 0) {
            HUD.ME.setWeaponFade(1, true);
        }
    }

    public function refillAllAmmo(): Void {
        for (weapon in this.mainWeapons) {
            if (weapon != null) {
                if (!weapon.item.hasTag("ManualAmmoRefill")) {
                    var weaponItem: tool.InventItem;
                    weaponItem = weapon.item;
                    var maxAmmo: Int;
                    maxAmmo = weapon.item.getMaxAmmo();
                    var flag: Bool;
                    var enumParam: String;
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                        flag = false;
                    } else {
                        var kind2: tool.InventItemKind;
                        kind2 = weaponItem.kind;
                        switch (kind2) {
                            case Weapon(enumParam78):
                                enumParam = enumParam78;
                            case Active(enumParam79):
                                enumParam = enumParam79;
                            case Talisman(enumParam80):
                                enumParam = enumParam80;
                            case BagItem(enumParam81):
                                enumParam = enumParam81;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam82):
                                enumParam = enumParam82;
                            case PreciousLoot(enumParam83):
                                enumParam = enumParam83;
                            case Meta(enumParam84):
                                enumParam = enumParam84;
                            case Perk(enumParam85):
                                enumParam = enumParam85;
                            case Skin(enumParam86):
                                enumParam = enumParam86;
                            case Head(enumParam87):
                                enumParam = enumParam87;
                            case Aspect(enumParam88):
                                enumParam = enumParam88;
                            case BossRushStatueUnlock(enumParam89):
                                enumParam = enumParam89;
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
                                case Weapon(enumParam90):
                                    enumParam = enumParam90;
                                case Active(enumParam91):
                                    enumParam = enumParam91;
                                case Talisman(enumParam92):
                                    enumParam = enumParam92;
                                case BagItem(enumParam93):
                                    enumParam = enumParam93;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam94):
                                    enumParam = enumParam94;
                                case PreciousLoot(enumParam95):
                                    enumParam = enumParam95;
                                case Meta(enumParam96):
                                    enumParam = enumParam96;
                                case Perk(enumParam97):
                                    enumParam = enumParam97;
                                case Skin(enumParam98):
                                    enumParam = enumParam98;
                                case Head(enumParam99):
                                    enumParam = enumParam99;
                                case Aspect(enumParam100):
                                    enumParam = enumParam100;
                                case BossRushStatueUnlock(enumParam101):
                                    enumParam = enumParam101;
                            }
                            weaponItem._itemData = dataItem.byId.get(enumParam);
                        }
                        flag2 = weaponItem._itemData.commonProps.ammo != null;
                    } else {
                        flag2 = false;
                    }
                    var maxAmmo3: Int;
                    if (flag2) {
                        var maxAmmo2: Int;
                        maxAmmo2 = weaponItem.getMaxAmmo();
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
                    @:bypassAccessor weaponItem.ammo = maxAmmo3;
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
        for (weapon in this.mainWeapons) {
            var flag: Bool;
            if (weapon != null && weapon.isShield()) {
                var asShield: tool.weap.BaseShield;
                asShield = weapon.asShield();
                var owner: en.Hero;
                owner = asShield.owner;
                flag = owner.life > 0 && !owner.destroyed && asShield.owner.lastParryShield == asShield;
            } else {
                flag = false;
            }
            if (flag) {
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
        var w: tool.Cooldown.Weapon = this.mainWeapons[slot];
        var key: Int = this.weaponInputs[slot];
        var autoHit: Bool = Main.ME.options.assistMode.modeAuto && this.canPerformAutoHit(w);
        if (w == null || this.hero.isUnconscious()) {
            return;
        }
        var ctrlOk: Bool = false;
        var hasCinematic: Bool = this.hero._level.game.hasCinematic();
        if (!hasCinematic) {
            if (autoHit) {
                ctrlOk = true;
            } else {
                var dynamicCharge2: Int;
                dynamicCharge2 = w.get_curSkillInf().dynamicCharge;
                if (dynamicCharge2 == 0) {
                    var heroController: tool.Controller.ControllerAccess;
                    heroController = this.hero.controller;
                    hasCinematic = heroController.manualLock;
                    if (!hasCinematic && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                        var parent3: tool.Controller = heroController.parent;
                        hasCinematic = parent3.padIsPressed(parent3.get_bindings().padA[key]);
                        if (!hasCinematic) {
                            hasCinematic = parent3.padIsPressed(parent3.get_bindings().padB[key]);
                            if (!hasCinematic) {
                                hasCinematic = parent3.padIsPressed(parent3.get_bindings().padC[key]);
                                if (!hasCinematic) {
                                    var primary: Int = parent3.get_bindings().primary[key];
                                    if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                                        hasCinematic = false;
                                    } else {
                                        hasCinematic = hxd.Key.isPressed(primary);
                                    }
                                    var isPressed: Bool;
                                    if (!hasCinematic) {
                                        var secondary: Int = parent3.get_bindings().secondary[key];
                                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                                            isPressed = false;
                                        } else {
                                            isPressed = hxd.Key.isPressed(secondary);
                                        }
                                    } else {
                                        isPressed = true;
                                    }
                                    if (!isPressed) {
                                        var third: Int = parent3.get_bindings().third[key];
                                        ctrlOk = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isPressed(third));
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
                    hasCinematic = w.isShield();
                    if (hasCinematic && Main.ME.options.pressToggleShield) {
                        var permanentId: Int;
                        permanentId = w.item.permanentId;
                        var isHeld: Bool;
                        isHeld = this.hero.cd.fastCheck.exists(1344274432);
                        var heroController4: tool.Controller.ControllerAccess;
                        heroController4 = this.hero.controller;
                        var isPressed2: Bool = heroController4.isPressed(key);
                        if (isPressed2) {
                            if (isHeld) {
                                var heroCd: tool.Cooldown;
                                heroCd = this.hero.cd;
                                heroCd._unsetK(1344274432);
                            } else {
                                var heroCd2: tool.Cooldown;
                                heroCd2 = this.hero.cd;
                                heroCd2._setF(1344274432, 99999.0 * this.hero.cd.baseFps, false);
                                isHeld = true;
                            }
                        }
                        ctrlOk = isHeld;
                    } else {
                        var heroController5: tool.Controller.ControllerAccess;
                        heroController5 = this.hero.controller;
                        hasCinematic = heroController5.manualLock;
                        if (!hasCinematic && !heroController5.parent.isLocked && (heroController5.parent.exclusiveId == null || heroController5.parent.exclusiveId == heroController5.id) && !(Sys.time() < heroController5.parent.suspendTimer)) {
                            var parent5: tool.Controller = heroController5.parent;
                            hasCinematic = parent5.padIsDown(parent5.get_bindings().padA[key]);
                            if (!hasCinematic) {
                                hasCinematic = parent5.padIsDown(parent5.get_bindings().padB[key]);
                                if (!hasCinematic) {
                                    hasCinematic = parent5.padIsDown(parent5.get_bindings().padC[key]);
                                    if (!hasCinematic) {
                                        var primary2: Int = parent5.get_bindings().primary[key];
                                        if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0) {
                                            hasCinematic = false;
                                        } else {
                                            hasCinematic = hxd.Key.isDown(primary2);
                                        }
                                        var isDown: Bool;
                                        if (!hasCinematic) {
                                            var secondary2: Int = parent5.get_bindings().secondary[key];
                                            if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                                                isDown = false;
                                            } else {
                                                isDown = hxd.Key.isDown(secondary2);
                                            }
                                        } else {
                                            isDown = true;
                                        }
                                        if (!isDown) {
                                            var third2: Int = parent5.get_bindings().third[key];
                                            ctrlOk = (parent5.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isDown(third2));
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
                var speed: Float;
                speed = this.getWeaponAttackSpeed(w);
                this.onWeaponUse(w, slot);
                w.prepare(speed);
            }
        } else {
            var length: Int = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<Entity>).length;
            if (length == 0 && (w.get_curSkillInf().dynamicCharge == 0 || w.get_curSkillInf().dynamicCharge == 2 || w.get_curSkillInf().dynamicCharge == 3) && ctrlOk && (w.isReady() || !w.isLastCycle()) && w.wInfos.item != "ParryShield") {
                w.anticipateNext = true;
                w.onAnticipate();
            }
        }
        var value: Float;
        if (!ctrlOk && w.isCharging()) {
            if (w.wInfos.item == "ParryShield") {
                w.interrupt();
            }
            var dynamicCharge3: Int = w.get_curSkillInf().dynamicCharge;
            if (dynamicCharge3 == 1) {
                w.interrupt();
            }
            var dynamicCharge4: Int = w.get_curSkillInf().dynamicCharge;
            var flag: Bool;
            if (dynamicCharge4 == 2) {
                var curSkill: tool.Weapon.WeaponSkill;
                curSkill = w.get_curSkill();
                var value2: Float;
                if (curSkill.chargeF <= 0.01) {
                    value2 = 1.0;
                } else {
                    value = curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                    var value3: Float;
                    value3 = 1.0 - value;
                    value = (1.0 - value < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3));
                    value2 = value;
                }
                flag = value2 >= 1.0;
            } else {
                flag = false;
            }
            if (flag) {
                w.interrupt();
            }
            var dynamicCharge5: Int = w.get_curSkillInf().dynamicCharge;
            var flag2: Bool;
            if (dynamicCharge5 == 3) {
                var curSkill2: tool.Weapon.WeaponSkill;
                curSkill2 = w.get_curSkill();
                var value4: Float;
                if (curSkill2.chargeF <= 0.01) {
                    value4 = 1.0;
                } else {
                    value = curSkill2.chargeF / (curSkill2.chargeMaxF * curSkill2.chargeMul);
                    var value5: Float;
                    value5 = 1.0 - value;
                    value = (1.0 - value < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
                    value4 = value;
                }
                flag2 = value4 >= 1.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                w.interrupt();
            }
        }
        if (w.isCharging()) {
            var heroController6: tool.Controller.ControllerAccess = this.hero.controller;
            var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController6.getMovementSticks(true);
            var shared12: Int = 12;
            var shared10: Int = 10;
            var leftDeadZone2: Null<Float> = heroController6.leftDeadZone;
            var value6: Float;
            if (!heroController6.manualLock && !heroController6.parent.isLocked && (heroController6.parent.exclusiveId == null || heroController6.parent.exclusiveId == heroController6.id) && !(Sys.time() < heroController6.parent.suspendTimer)) {
                var parent6: tool.Controller = heroController6.parent;

                var primary3: Int = parent6.get_bindings().primary[shared12];
                var isDown2: Bool = (parent6.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0 ? false : hxd.Key.isDown(primary3));
                var isDown3: Bool;
                if (!isDown2) {
                    var secondary3: Int = parent6.get_bindings().secondary[shared12];
                    if (parent6.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                        isDown3 = false;
                    } else {
                        isDown3 = hxd.Key.isDown(secondary3);
                    }
                } else {
                    isDown3 = true;
                }
                var isDown4: Bool;
                if (!isDown3) {
                    var third3: Int = parent6.get_bindings().third[shared12];
                    if (parent6.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0) {
                        isDown4 = false;
                    } else {
                        isDown4 = hxd.Key.isDown(third3);
                    }
                } else {
                    isDown4 = true;
                }
                if (!(!isDown4 && !parent6.padIsDown(parent6.get_bindings().padA[shared12]) && !parent6.padIsDown(parent6.get_bindings().padB[shared12])) || parent6.padIsDown(parent6.get_bindings().padC[shared12])) {
                    value6 = -1.0 * n;
                } else {
                    var parent2: tool.Controller = heroController6.parent;

                    var primary4: Int = parent2.get_bindings().primary[shared10];
                    var isDown5: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary4 < 0 ? false : hxd.Key.isDown(primary4));
                    var isDown6: Bool;
                    if (!isDown5) {
                        var secondary4: Int = parent2.get_bindings().secondary[shared10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary4 < 0) {
                            isDown6 = false;
                        } else {
                            isDown6 = hxd.Key.isDown(secondary4);
                        }
                    } else {
                        isDown6 = true;
                    }
                    var isDown7: Bool;
                    if (!isDown6) {
                        var third4: Int = parent2.get_bindings().third[shared10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third4 < 0) {
                            isDown7 = false;
                        } else {
                            isDown7 = hxd.Key.isDown(third4);
                        }
                    } else {
                        isDown7 = true;
                    }
                    if (!(!isDown7 && !parent2.padIsDown(parent2.get_bindings().padA[shared10]) && !parent2.padIsDown(parent2.get_bindings().padB[shared10])) || parent2.padIsDown(parent2.get_bindings().padC[shared10])) {
                        value6 = 1.0 * n;
                    } else {
                        value6 = 0.0;
                    }
                }
            } else {
                value6 = 0.0;
            }
            var flag3: Bool;
            if (value6 < 0.0) {
                var hero2: en.Hero;
                hero2 = this.hero;
                flag3 = hero2._level != null && (hero2._level == null ? null : hero2._level.map) != null && ((hero2._level == null ? null : hero2._level.map).hasColl(hero2.cx, hero2.cy + 1) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0 || !hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1 && ({ var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map); var slopeX: Int = hero2.cx; var slopeY: Int = hero2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag3 = false;
            }
            if (flag3 && w.wInfos.allowCrouch) {
                this.hero.setAffectS(0, 0.05);
            } else {
                this.hero.removeAllAffects(0);
            }
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController2.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = heroController2.leftDeadZone;
            var axisValue: Float = heroController2.axisValue(11, 13, movementSticks, leftDeadZone3, n2);
            var flag4: Bool;
            if (axisValue < 0.0 && this.hero.dir == 1) {
                flag4 = true;
            } else {
                var heroController3: tool.Controller.ControllerAccess;
                heroController3 = this.hero.controller;
                var n3: Int;
                n3 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks2: Array<Int>;
                movementSticks2 = heroController3.getMovementSticks(null);
                var leftDeadZone4: Null<Float>;
                leftDeadZone4 = heroController3.leftDeadZone;
                var axisValue2: Float = heroController3.axisValue(11, 13, movementSticks2, leftDeadZone4, n3);
                flag4 = axisValue2 > 0.0 && this.hero.dir == -1;
            }
            if (flag4 && w.allowTurnDuringCharge()) {
                var hero3: en.Hero;
                hero3 = this.hero;
                var dir: Int;
                dir = (-this.hero.dir >= 0 ? 1 : -1);
                if (hero3.onDirChange != null && hero3.dir != dir) {
                    hero3.onDirChange(dir);
                }
                @:bypassAccessor hero3.dir = dir;
                w.onOwnerTurned();
            }
        }
    }

    public function canUseWeapon(w: tool.Cooldown.Weapon, hero: en.Hero, posId: Int, ctrlOk: Bool = true, key: Null<Int>): Bool {
        var rapidFireOk: Bool;
        if (!ctrlOk && (w.item.hasTag("RapidFire") || Main.ME.options.holdToAttack) && !this.hero.cd.fastCheck.exists(1447034880) && !this.hero.cd.fastCheck.exists(1449132032)) {
            if (key != null) {
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                var key2: Int = cast(key, Int);
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    var parent: tool.Controller = heroController.parent;
                    if (!parent.padIsDown(parent.get_bindings().padA[key2]) && !parent.padIsDown(parent.get_bindings().padB[key2]) && !parent.padIsDown(parent.get_bindings().padC[key2])) {
                        var primary: Int = parent.get_bindings().primary[key2];
                        var isDown: Bool;
                        if (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                            isDown = false;
                        } else {
                            isDown = hxd.Key.isDown(primary);
                        }
                        var isDown2: Bool;
                        if (isDown) {
                            isDown2 = true;
                        } else {
                            var secondary: Int = parent.get_bindings().secondary[key2];
                            if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                                isDown2 = false;
                            } else {
                                isDown2 = hxd.Key.isDown(secondary);
                            }
                        }
                        if (isDown2) {
                            rapidFireOk = true;
                        } else {
                            var third: Int = parent.get_bindings().third[key2];
                            var isDown3: Bool;
                            if (parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                                isDown3 = false;
                            } else {
                                isDown3 = hxd.Key.isDown(third);
                            }
                            rapidFireOk = isDown3;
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
        return w.isReady() && (!Std.is(w, tool.weap.BaseShield) || !this.hero.cd.fastCheck.exists(1348468736)) && (ctrlOk || rapidFireOk || w.anticipateNext) && ((w.canStartChargeEarly() || !hero.controlsLocked()) && !hero.isChargingSkill() || w.canCancel() && this.tryToCancelCharge(true)) && (this.weaponControlLocks.get(posId)).length == 0;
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
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_AttackSpeed_Combo");
            attackSpeed += cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * (this.hero.getRelevantPerkTier("P_AttackSpeed_Combo") - 1);
        }
        return attackSpeed;
    }

    public function onWeaponUse(w: tool.Cooldown.Weapon, slot: Int): Void {
        this.cancelWeaponsAnticipation();
        this.hero.cancelMainSkills(null);
        this.lastWeaponUsed = w;
        var heroCd: tool.Cooldown = this.hero.cd;
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd._setF(1342177280, cast((cast Data.item.byId.get("P_AttackSpeed_Combo") : Rows.ItemRow2).props.duration, Float) * heroCd2.baseFps, false);
        this.hero.pushScarf(-this.hero.dir);
        var flag: Bool;
        if (!Main.ME.options.assistMode.modeAuto) {
            var hero: en.Hero = this.hero;
            flag = hero.collisionMode == CollisionMode.Ladder || hero.collisionMode == CollisionMode.WallGrab;
        } else {
            flag = false;
        }
        if (flag) {
            this.hero.stopClimbing();
            var heroCd3: tool.Cooldown = this.hero.cd;
            var n: Int = 1256194048 | (this.hero.dir & 2097151);
            heroCd3._setF(n, 0.1 * this.hero.cd.baseFps, false);
            var heroCd4: tool.Cooldown = this.hero.cd;
            heroCd4._setF(736100352, this.hero.cd.baseFps, false);
        }
    }

    public function updateTutorials(): Void {
    }

    public function canPerformAutoHit(weapon: tool.Cooldown.Weapon): Bool {
        if (weapon == null) {
            return false;
        }
        if (!weapon.item.isGroup(4)) {
            return false;
        }
        if (!this.hero.controlsLocked() && this.hero.life > 0) {
            if (this.hero.affects[3].length <= 0) {
                var manuallyAttacking: Bool;
                manuallyAttacking = this.hero.controller.isAnyActionDown();
                if (this.hero.cd.fastCheck.exists(-1853882368) && manuallyAttacking) {
                    if (weapon != null) {
                        weapon.anticipateNext = false;
                        if (weapon.isCharging()) {
                            weapon.interrupt();
                        }
                    }
                    var heroCd: tool.Cooldown;
                    heroCd = this.hero.cd;
                    heroCd._setF(-1853882368, 2.0, false);
                } else {
                    if (!this.hero.cd.fastCheck.exists(-1853882368) && !manuallyAttacking && weapon != null && weapon.autoAimSpecialModeAuto(null) != -1) {
                        var heroCd2: tool.Cooldown;
                        heroCd2 = this.hero.cd;
                        heroCd2._setF(-1853882368, 2.0, false);
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    }

    public function autoBreakDoors(): Void {
        if (!this.hero.controlsLocked() && this.hero.life > 0) {
            if (this.hero.affects[3].length <= 0) {
                var meleeWeapon: tool.Cooldown.Weapon;
                meleeWeapon = this.findFirstMeleeWeapon();
                if (meleeWeapon != null) {
                    meleeWeapon.autoAimSpecialModeAuto(true);
                } else {
                    if (tool.hero.HeroWeaponsManager.defSword == null) {
                        var startSword: tool.InventItem;
                        startSword = tool.InventItem.fromItem("StartSword", null);
                        tool.hero.HeroWeaponsManager.defSword = new tool.weap.StartSword(this.hero, startSword);
                    } else {
                        var defSwordOwner: en.Hero;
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
}
