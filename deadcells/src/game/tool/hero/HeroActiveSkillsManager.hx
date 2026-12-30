// This file has been completely decompiled.
package tool.hero;

import tool.skill.OldSkill;

import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class HeroActiveSkill implements hxbit.Serializable {
    @:s public var posId: Int;
    @:s public var entities: Array<en.Active>;
    @:s public var timers: { var chargeF: Float; var coolDownF: Float; };
    public var key: Int;
    public var skill: OldSkill;
    public var uiSnd: hxd.res.Sound;
    public var maxUses: Int;
    public var cdPerUseF: Float;
    public var oldCdF: Float;
    public var hasMultipleUses: Bool;
    public function new(p: Int) {
        this.posId = p;
        this.entities = ([] : Array<en.Active>);
    }

    public function get_usesLeft(): Int {
        var cooldownMaxF: Float = this.skill.coolDownMaxF;
        var cooldownF: Float = this.skill.coolDownF;
        if (cooldownMaxF < cooldownF) {
            return 0;
        }
        return Std.int((cooldownMaxF - cooldownF) / this.cdPerUseF);
    }

    public function getNextUseCooldownF(): Float {
        if (this.skill == null) {
            return 0.0;
        }
        var cdLeftF: Float = this.skill.coolDownMaxF - this.skill.coolDownF;
        var cdOfNextUseF: Float = cdLeftF - this.cdPerUseF * this.get_usesLeft();
        if (cdOfNextUseF < 0.0) {
            return this.cdPerUseF;
        }
        return cdOfNextUseF;
    }

    public function getNextUseCooldownRatio(): Float {
        return this.getNextUseCooldownF() / this.cdPerUseF;
    }

    public function dispose(): Void {
        this.skill.destroyed = true;
        this.killEntities();
        this.entities = null;
    }

    public function prepareSave(): Bool {
        if (this.skill != null) {
            this.timers = this.skill.getTimersState();
        }
        return true;
    }

    public function init(s: OldSkill): Void {
        this.skill = s;
    }

    public function restoreTimers(): Void {
        if (this.skill != null) {
            this.skill.setTimersState(this.timers);
        }
    }

    public function registerEntity(e: en.Active, unshift: Bool = false): Void {
        if (this.entities == null) {
            return;
        }
        if (unshift) {
            this.entities.unshift(e);
        } else {
            this.entities.push(e);
        }
    }

    public function gcEntities(): Void {
        for (entity in this.entities.copy()) {
            if (entity == null || !entity.destroyed) {
                continue;
            }
            this.entities.remove(entity);
        }
    }

    public function killEntities(threshold: Int = 0): Void {
        if (this.entities == null) {
            return;
        }
        var entityCount: Int = 0;
        for (entity in this.entities.copy()) {
            if (entity == null) {
                continue;
            }
            entityCount++;
            if (threshold > 0 && entityCount < threshold) {
                continue;
            }
            if (!entity.destroyed && entity._level == pr.Game.ME.curLevel) {
                entity.kill();
            } else {
                entity.destroy();
            }
            this.entities.remove(entity);
        }
    }

    public function countEntities(): Int {
        if (this.entities == null) {
            return 0;
        }
        var entityCount: Int = 0;
        for (entity in this.entities) {
            if (entity != null) {
                entityCount++;
            }
        }
        return entityCount;
    }

    public function useActiveItem(ii: tool.InventItem): Void {
        this.skill.useActiveItem(ii);
        this.maxUses = 1;
        if (ii.hasAffix("DoubleUse")) {
            this.maxUses = 2;
        }
        this.hasMultipleUses = this.maxUses > 1;
        this.initCdPerUse();
    }

    public function initCdPerUse(): Void {
        this.cdPerUseF = this.skill.coolDownMaxF / this.maxUses;
        if (this.maxUses > 1) {
            this.skill.dynHasCooldown = () -> this.get_usesLeft() <= 0;
        }
    }

    public function startCooldown(overrideS: Null<Float>): Void {
        if (this.maxUses > 1 && overrideS == null) {
            var skill2: OldSkill = this.skill;
            var curCdS: Float = skill2.framesToSec(skill2.coolDownF);
            var cdPerUseS: Float = Main.ME.framesToSec(this.cdPerUseF);
            this.skill.startCooldown(curCdS + cdPerUseS);
        } else {
            this.skill.startCooldown(overrideS);
        }
    }

}

class HeroActiveSkillsManager extends tool.HeroManager {
    @:s public var activeSkills: haxe.ds.Vector<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>;
    @:s public var savedCooldowns: haxe.ds.IntMap<Float>;
    @:s public var passivePowers: haxe.ds.Vector<PassivePower>;
    public var __atkRunningPowers: Array<Power> = ([] : Array<Power>);
    public var __internalRunningPowers: Array<Power> = ([] : Array<Power>);
    @:s public var skillControlLocks: haxe.ds.IntMap<Array<String>> = [0 => ([] : Array<String>), 1 => ([] : Array<String>)];

    public function new(h: en.Hero) {
        super(h);
        this.savedCooldowns = new haxe.ds.IntMap<Float>();
    }

    public override function init(): Void {
        super.init();
        this.hero.inventory.nbActives = this.activeSkills.length;
        var onActiveSkill: (Int, Float) -> Void = this.onActiveSkill;
        for (id in 0...this.activeSkills.length) {
            var var10: ((Float) -> Void);
            var10 = (r: Float) -> onActiveSkill(id, r);
            var s: OldSkill;
            s = new OldSkill("active" + id, this.hero, var10);
            s.dynOnCharging = function(r): Void { this.hero._level.fx.chargeCaster(this.hero, r, 65535); };
            s.startCooldownAutomatically = false;
            var activeSkill: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
            activeSkill = this.activeSkills[id];
            activeSkill.init(s);
        }
        for (i in 0...this.passivePowers.length) {
            if (this.passivePowers[i] != null) {
                this.passivePowers[i].init();
            }
        }
        this.initSkills();
    }

    public function initSkills(): Void {
    }

    public override function dispose(): Void {
        super.dispose();
        for (as in this.activeSkills) {
            as.dispose();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        this.updateSkills();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (as in this.activeSkills) {
            as.gcEntities();
            if (as.skill != null) {
                as.oldCdF = as.skill.coolDownF;
            }
        }
    }

    public function addSkillLock(str: String, id: Int = -1): Void {
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<String>; } = this.skillControlLocks.iterator();
            while (lock.hasNext()) {
                var lock1: Array<String>;
                lock1 = cast lock.next();
                var var21: Int;
                var21 = -1;
                var var22: Int;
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
                    HUD.ME.setPowerFade(id, true);
                }
                id++;
            }
        } else {
            var var28: Int = -1;
            var var29: Int = -1;
            for (var33 in (cast this.skillControlLocks.get(id) : Array<String>)) {
                var29++;
                if (var33 == str) {
                    var28 = var29;
                    break;
                }
            }
            if (var28 < 0) {
                (this.skillControlLocks.get(id)).push(str);
                HUD.ME.setPowerFade(id, true);
            }
        }
    }

    public function removeSkillLock(str: String, id: Int = -1): Void {
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<String>; } = this.skillControlLocks.iterator();
            while (lock.hasNext()) {
                var lock1: Array<String>;
                lock1 = lock.next();
                lock1.remove(str);
                HUD.ME.setPowerFade(id, false);
                id++;
            }
        } else {
            (this.skillControlLocks.get(id)).remove(str);
            HUD.ME.setPowerFade(id, false);
        }
    }

    public function applyHudLockFade(): Void {
        var length2: Int = (this.skillControlLocks.get(0)).length;
        if (length2 > 0) {
            HUD.ME.setPowerFade(0, true);
        }
        var length3: Int = (this.skillControlLocks.get(1)).length;
        if (length3 > 0) {
            HUD.ME.setPowerFade(1, true);
        }
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        super.onOwnerCooldownEnd(k, subIndex);
        if (k == "autoTransformItem") {
            var item: tool.InventItem = this.hero.inventory.getByPermanentId(subIndex);
            var new_item: tool.InventItem = (item != null ? this.hero.transformInventoryItem(item, null) : null);
            var skill: OldSkill = (new_item != null ? this.getOldSkill(new_item) : null);
            if (skill != null && this.hero.cd.fastCheck.exists(253755392 | (new_item.permanentId & 2097151))) {
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.hero.cd.fastCheck.get(253755392 | (new_item.permanentId & 2097151));
                var var20: Float = (get2 == null ? 0.0 : get2.frames);
                var cdSkill: Float;
                cdSkill = var20 / this.hero.cd.baseFps;
                var heroCd: tool.Cooldown;
                heroCd = this.hero.cd;
                var get3: tool.Cooldown.ToolCdInst;
                get3 = heroCd.fastCheck.get(253755392 | (new_item.permanentId & 2097151));
                if (get3 != null) {
                    heroCd.cdList.remove(get3);
                    get3.frames = 0.0;
                    heroCd.fastCheck.remove(get3.k);
                }
                skill.startCooldown(cdSkill);
            }
            if (item != null && item.hasTag("PassivePower") && item.posID < this.passivePowers.length) {
                if (this.passivePowers[item.posID] != null) {
                    this.passivePowers[item.posID].kill(false);
                }
            }
            this.hero.onBuffEnds();
        }
    }

    public function updateSkills(): Void {
        for (slot in 0...this.activeSkills.length) {
            var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
            as = this.activeSkills[slot];
            var heroController: tool.Controller.ControllerAccess;
            heroController = this.hero.controller;
            var var104: Bool = heroController.isPressed(as.key);
            if (var104 && this.canUseActiveSkill(slot)) {
                var var126: Bool;
                if (!this.hero.cd.fastCheck.exists(-1851785216) && as.skill.isReady()) {
                    if (this.hero.controlsLocked() && !this.hero.weaponsManager.tryToCancelCharge(false)) {
                        var activeOn: tool.InventItem;
                        activeOn = this.hero.inventory.getActiveOn(slot);
                        var126 = this.hero._level != null && this.hero._level.getRunningPowers(pow.CollectorSpin, this.hero, activeOn, cast this.__atkRunningPowers).length > 0;
                    } else {
                        var126 = true;
                    }
                } else {
                    var126 = false;
                }
                if (var126) {
                    this.hero.cd._setF(-1849688064 | (slot & 2097151), this.hero.cd.baseFps, false);
                    as.skill.prepare(null);
                    var hero2: en.Hero;
                    hero2 = this.hero;
                    if (hero2.collisionMode == CollisionMode.Ladder || hero2.collisionMode == CollisionMode.WallGrab) {
                        this.hero.stopClimbing();
                    }
                    this.hero.cd._setF(-1847590912 | (slot & 2097151), this.hero.cd.baseFps, false);
                } else {
                    if (!this.hero.cd._hasSetF(-1849688064 | (slot & 2097151), 0.3 * this.hero.cd.baseFps, false)) {
                        this.hudGetSkillPower(slot).highlight(16711680, 0.3);
                        Audio.ME.playUIEvent(as.uiSnd, null);
                    }
                }
            }
        }
    }

    public function hasChargingSkill(): Bool {
        for (as in this.activeSkills) {
            if (as.skill != null && as.skill.chargeF > 0.0) {
                return true;
            }
        }
        return false;
    }

    public function getOldSkill(item: tool.InventItem): OldSkill {
        var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill = this.getActiveSkill(item);
        if (as == null) {
            return null;
        }
        return as.skill;
    }

    public function getActiveSkill(item: tool.InventItem): tool.hero.HeroActiveSkillsManager.HeroActiveSkill {
        var posId: Int = -1;
        var inventoryNbActives: Int = this.hero.inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            if (this.hero.inventory.getActiveOn(i) == item) {
                posId = i;
                break;
            }
        }
        for (as in this.activeSkills) {
            if (as.posId == posId) {
                return as;
            }
        }
        return null;
    }

    public function interrupt(): Void {
        for (as in this.activeSkills) {
            if (as.skill != null && as.skill.chargeF > 0.0) {
                as.skill.interrupt();
            }
        }
    }

    public function reduceAllActiveCooldowns(sec: Float): Void {
        var activeSkillsLength: Int = this.activeSkills.length;
        var skill: Skill;
        for (i in 0...activeSkillsLength) {
            skill = this.hudGetSkillPower(i);
            if (skill != null) {
                if (this.activeSkills[i].skill.coolDownF > 0.0) {
                    skill.popCdr(sec);
                }
            }
        }
        for (as in this.activeSkills) {
            var asSkill: OldSkill;
            asSkill = as.skill;
            if (asSkill.coolDownF > 0.0) {
                asSkill.coolDownF -= asSkill.secToFrames(sec);
                if (asSkill.coolDownF <= 0.0) {
                    asSkill.dynOnCoolDownComplete();
                }
            }
        }
    }

    public function prepareSave(): Bool {
        for (as in this.activeSkills) {
            if (!as.prepareSave()) {
                return false;
            }
        }
        return true;
    }

    public function interruptPowers(pc: Class<Dynamic>): Void {
        var hero2: en.Hero = this.hero;
        if (hero2.life <= 0 || hero2.destroyed) {
            return;
        }
        var runningPowers: Array<Power> = cast this.hero._level.getRunningPowers(pc, this.hero, null, cast this.__atkRunningPowers);
        for (p in runningPowers) {
            if (!p.destroyed) {
                p.destroyed = true;
                if (!p.owner.destroyed && p.owner._level != null) {
                    p.onEnd();
                }
            }
        }
    }

    public function hasAnySpeedBuff(): Bool {
        return false;
    }

    public function speedBuffTimeLeftS(): Float {
        return 0.0;
    }

    public function getRunSpeedMul(): Float {
        return 0.0;
    }

    public function getDodgeSpeedMul(): Float {
        return 0.0;
    }

    public function getClimbSpeedMul(): Float {
        return 0.0;
    }

    public function killEntities(): Void {
        for (as in this.activeSkills) {
            as.killEntities();
        }
    }

    public function saveItemCooldowns(): Void {
        if (ui.Console.ME.flags.exists("itemId")) {
            ui.Console.ME.log("saveItemCooldowns called", 16758272);
        }
        if (this.savedCooldowns == null) {
            this.savedCooldowns = new haxe.ds.IntMap<Float>();
        }
        var activeSkillsLength: Int = this.activeSkills.length;
        for (posId in 0...activeSkillsLength) {
            var activeItem: tool.InventItem;
            activeItem = this.hero.inventory.getActiveOn(posId);
            if (activeItem != null) {
                this._saveItemCooldown(activeItem, this.activeSkills[posId].skill);
            }
        }
    }

    public function _saveItemCooldown(i: tool.InventItem, s: OldSkill): Void {
        if (ui.Console.ME.flags.exists("itemId")) {
            var var30: ui.Console = ui.Console.ME;
            var var34: String = "   -> saved: " + Std.string(i) + " => ";
            var hero2: en.Hero = this.hero;
            var framesToSec2: Float = s.framesToSec(s.coolDownF);
            var var15: Float;
            if (0 >= 1) {
                var15 = Std.int((framesToSec2 > 0.0 ? framesToSec2 + 0.5 : (framesToSec2 < 0.0 ? framesToSec2 - 0.5 : 0.0)));
            } else {
                var var42: Float;
                var42 = Math.pow(10.0, cast 1);
                var var43: Float;
                var43 = framesToSec2 * var42;
                var15 = Std.int((framesToSec2 * var42 > 0.0 ? var43 + 0.5 : (var43 < 0.0 ? var43 - 0.5 : 0.0))) / var42;
            }
            var30.log(var34 + var15 + "s", 16758272);
        }
        this.savedCooldowns.set(i.permanentId, this.hero._level.game.data.gameTimeS + s.framesToSec(s.coolDownF));
    }

    public function restoreItemCooldowns(): Void {
        if (this.savedCooldowns == null) {
            return;
        }
        if (ui.Console.ME.flags.exists("itemId")) {
            ui.Console.ME.log("restoreItemCooldowns called", 65535);
        }
        for (posId in 0...this.activeSkills.length) {
            var i: tool.InventItem = this.hero.inventory.getActiveOn(posId);
            if (i != null && this.savedCooldowns.exists(i.permanentId)) {
                var t: Float = cast(this.savedCooldowns.get(i.permanentId), Float) - this.hero._level.game.data.gameTimeS;
                if (t > 0.0) {
                    if (ui.Console.ME.flags.exists("itemId")) {
                        var var53: ui.Console = ui.Console.ME;
                        var var62: String = '   ->restored: ${Std.string(i)} - ${i.permanentId} => ';
                        var hero2: en.Hero = this.hero;
                        var var28: Int;
                        var var70: Float;
                        var precision: Int = 1;
                        if (0 >= precision) {
                            var28 = Std.int((t > 0.0 ? t + 0.5 : (t < 0.0 ? t - 0.5 : 0.0)));
                            var70 = var28;
                        } else {
                            var var73: Float = Math.pow(10.0, precision);
                            var28 = libs.MLib.round(t * var73);
                            var70 = var28 / var73;
                        }
                        var var85: Int = 65535;
                        var53.log(var62 + var70 + "s", 65535);
                    }
                    var skill2: OldSkill = this.activeSkills[posId].skill;
                    var secToFrames2: Float = skill2.secToFrames(t);
                    skill2.coolDownF = secToFrames2;
                    skill2.onSetCooldown(secToFrames2);
                }
            }
        }
    }

    public function clearSavedItemCooldowns(): Void {
        this.savedCooldowns = new haxe.ds.IntMap<Float>();
    }

    public function onEquippedItemsUpdated(duringHeroInit: Bool, duringItemTransform: Bool): Void {
        var s: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
        var i: tool.InventItem;
        var hudSkill: Skill;
        var passivePower: PassivePower;
        var itemPosID: Int;
        var item: tool.InventItem;
        if (!duringHeroInit && !duringItemTransform) {
            this.killEntities();
        }
        var activeSkillsLength: Int = this.activeSkills.length;
        for (posId in 0...activeSkillsLength) {
            s = this.activeSkills[posId];
            i = this.hero.inventory.getActiveOn(posId);
            if (i != null) {
                s.useActiveItem(i);
                if (!duringItemTransform) {
                    i.removeAllAffixes("ShopRerolled");
                }
                hudSkill = this.hudGetSkillPower(posId);
                hudSkill.allowPartialAmmo = true;
                hudSkill.hasAmmo = () -> s.maxUses > 1;
                hudSkill.getMaxAmmo = () -> s.maxUses;
                hudSkill.getAmmo = () -> s.get_usesLeft() + s.getNextUseCooldownRatio();
            }
        }
        this.restoreItemCooldowns();
        var passivePowersLength: Int = this.passivePowers.length;
        var var34: Array<PassivePower> = ([] : Array<PassivePower>);
        if (passivePowersLength > 0) {
            var34[passivePowersLength - 1] = cast null;
        }
        var tempPassivePowersArray: Array<PassivePower> = var34;
        var passivePowersLength2: Int = this.passivePowers.length;
        for (posId in 0...passivePowersLength2) {
            passivePower = this.passivePowers[posId];
            if (passivePower != null) {
                if (passivePower.item.posID < 0) {
                    passivePower.kill(false);
                    tempPassivePowersArray[posId] = null;
                } else {
                    itemPosID = passivePower.item.posID;
                    tempPassivePowersArray[itemPosID] = passivePower;
                }
            }
        }
        var passivePowersLength3: Int = this.passivePowers.length;
        for (posId in 0...passivePowersLength3) {
            passivePower = tempPassivePowersArray[posId];
            if (passivePower == null) {
                item = this.hero.inventory.getActiveOn(posId);
                if (item != null && item.hasTag("PassivePower")) {
                    passivePower = PassivePower.create(this.hero, item);
                    passivePower.item.removeAllAffixes("ShopRerolled");
                }
            }
            this.passivePowers[posId] = passivePower;
        }
    }

    public function onItemTransformDone(oldItem: tool.InventItem, newItem: tool.InventItem): Void {
        if (this.hero.cd.fastCheck.exists(251658240 | (oldItem.permanentId & 2097151))) {
            var heroCd2: tool.Cooldown = this.hero.cd;
            var get2: tool.Cooldown.ToolCdInst = heroCd2.fastCheck.get(251658240 | (oldItem.permanentId & 2097151));
            if (get2 != null) {
                heroCd2.cdList.remove(get2);
                get2.frames = 0.0;
                heroCd2.fastCheck.remove(get2.k);
            }
        }
        if (oldItem.hasTag("AutoTransformInto")) {
            var skill: OldSkill = this.getOldSkill(newItem);
            if (skill != null) {
                if (this.hero.cd.fastCheck.exists(253755392 | (newItem.permanentId & 2097151))) {
                    var get4: tool.Cooldown.ToolCdInst;
                    get4 = this.hero.cd.fastCheck.get(253755392 | (newItem.permanentId & 2097151));
                    var var63: Float = (get4 == null ? 0.0 : get4.frames);
                    var cdSkill: Float;
                    cdSkill = var63 / this.hero.cd.baseFps;
                    var heroCd3: tool.Cooldown;
                    heroCd3 = this.hero.cd;
                    var get3: tool.Cooldown.ToolCdInst;
                    get3 = heroCd3.fastCheck.get(253755392 | (newItem.permanentId & 2097151));
                    if (get3 != null) {
                        heroCd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        heroCd3.fastCheck.remove(get3.k);
                    }
                    skill.startCooldown(cdSkill);
                } else {
                    skill.resetCoolDown();
                }
            }
        }
        if (newItem.hasTag("AutoTransformInto")) {
            var heroCd4: tool.Cooldown = this.hero.cd;
            var var89: Int = 251658240 | (newItem.permanentId & 2097151);
            var heroCd: tool.Cooldown = this.hero.cd;
            if (newItem._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var newItemKind: tool.InventItemKind;
                newItemKind = newItem.kind;
                var var25: String;
                switch (newItemKind) {
                    case Weapon(enumParam169):
                        var25 = enumParam169;
                    case Active(enumParam170):
                        var25 = enumParam170;
                    case Talisman(enumParam171):
                        var25 = enumParam171;
                    case BagItem(enumParam172):
                        var25 = enumParam172;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam173):
                        var25 = enumParam173;
                    case PreciousLoot(enumParam174):
                        var25 = enumParam174;
                    case Meta(enumParam175):
                        var25 = enumParam175;
                    case Perk(enumParam176):
                        var25 = enumParam176;
                    case Skin(enumParam177):
                        var25 = enumParam177;
                    case Head(enumParam178):
                        var25 = enumParam178;
                    case Aspect(enumParam179):
                        var25 = enumParam179;
                    case BossRushStatueUnlock(enumParam180):
                        var25 = enumParam180;
                }
                newItem._itemData = dataItem.byId.get(var25);
            }
            heroCd4._setF(var89, cast(newItem._itemData.commonProps.autoTransformAfter, Float) * heroCd.baseFps, false);
            var s: OldSkill = this.getOldSkill(newItem);
            if (s != null) {
                var heroCd5: tool.Cooldown;
                heroCd5 = this.hero.cd;
                var var138: Int;
                var138 = 253755392 | (newItem.permanentId & 2097151);
                var heroCd6: tool.Cooldown;
                heroCd6 = this.hero.cd;
                heroCd5._setF(var138, s.framesToSec(s.coolDownF) * heroCd6.baseFps, false);
                s.resetCoolDown();
            }
        }
    }

    public function onLevelChanged(): Void {
        for (passivePower in this.passivePowers) {
            if (passivePower != null) {
                passivePower.onLevelChanged(this.hero._level);
            }
        }
    }

    public function hudGetSkillPower(idx: Int): Skill {
        if (HUD.ME == null || idx < 0 || idx >= HUD.ME.skillPowers.length) {
            return null;
        }
        return HUD.ME.skillPowers[idx];
    }

    public function resetCooldownForItem(item: tool.InventItem): Void {
        var s: OldSkill = this.getOldSkill(item);
        if (s != null) {
            s.resetCoolDown();
            this.saveItemCooldowns();
        } else {
            this.savedCooldowns.set(item.permanentId, this.hero._level.game.data.gameTimeS);
        }
        if (ui.Console.ME.flags.exists("itemId")) {
            ui.Console.ME.log("Reset cooldown for item: " + Std.string(item), 16167152);
        }
    }

    public function startCooldownForItem(item: tool.InventItem, overrideTime: Null<Float>): Void {
        var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill = this.getActiveSkill(item);
        if (as != null && as.skill != null) {
            as.startCooldown(overrideTime);
            this.saveItemCooldowns();
        } else if (item != null) {
            var baseCD: Float = item.getActiveCooldown(this.hero.brutalityTier, this.hero.tacticTier, this.hero.survivalTier);
            this.savedCooldowns.set(item.permanentId, this.hero._level.game.data.gameTimeS + cast(overrideTime == null ? baseCD : overrideTime, Float));
        }
        if (ui.Console.ME.flags.exists("itemId")) {
            var var38: ui.Console = ui.Console.ME;
            var var42: String = "Set cooldown for item: " + Std.string(item) + " to => ";
            var hero2: en.Hero = this.hero;
            var asSkill: OldSkill = as.skill;
            var framesToSec2: Float = asSkill.framesToSec(asSkill.coolDownF);
            var precision: Int = 1;
            var var54: Float;
            if (precision <= 0) {
                var54 = Std.int((framesToSec2 > 0.0 ? framesToSec2 + 0.5 : (framesToSec2 < 0.0 ? framesToSec2 - 0.5 : 0.0)));
            } else {
                var pow: Float = Math.pow(10.0, precision);
                var t: Float = framesToSec2 * pow;
                var54 = Std.int((t > 0.0 ? t + 0.5 : (t < 0.0 ? t - 0.5 : 0.0))) / pow;
            }
            var38.log(var42 + var54 + "s", 65462);
        }
    }

    public function reduceCooldownForItem(item: tool.InventItem, sec: Float): Void {
        var skill: OldSkill = this.getOldSkill(item);
        var baseCD: Float = item.getActiveCooldown(this.hero.brutalityTier, this.hero.tacticTier, this.hero.survivalTier);
        this.startCooldownForItem(item, baseCD - sec);
        if (ui.Console.ME.flags.exists("itemId")) {
            var var30: ui.Console = ui.Console.ME;
            var var34: String = "Reduced cooldown for item: " + Std.string(item) + " to => ";
            var hero2: en.Hero = this.hero;
            var framesToSec2: Float = skill.framesToSec(skill.coolDownF);
            var var11: Float;
            if (0 >= 1) {
                var11 = Std.int((framesToSec2 > 0.0 ? framesToSec2 + 0.5 : (framesToSec2 < 0.0 ? framesToSec2 - 0.5 : 0.0)));
            } else {
                var var47: Float;
                var47 = Math.pow(10.0, cast 1);
                var var48: Float;
                var48 = framesToSec2 * var47;
                var11 = Std.int((framesToSec2 * var47 > 0.0 ? var48 + 0.5 : (var48 < 0.0 ? var48 - 0.5 : 0.0))) / var47;
            }
            var30.log(var34 + var11 + "s", 65462);
        }
    }

    public function resetPetItems(): Void {
        for (i in this.hero.inventory.items.copy()) {
            if (i.hasTag("PetBuff")) {
                var ni: tool.InventItem;
                ni = this.hero.transformInventoryItem(i, null);
                this.getOldSkill(ni).resetCoolDown();
            }
        }
    }

    public function onTryApplyAttackResult(a: tool.atk.AttackData): Bool {
        for (passivePower in this.passivePowers) {
            if (passivePower != null && !passivePower.onBeforeOwnerApplyAttackResult(a)) {
                return false;
            }
        }
        return true;
    }

    public function onActiveSkill(id: Int, ratio: Float): Void {
        var ts: tool.hero.HeroActiveSkillsManager.HeroActiveSkill = this.activeSkills[id];
        ts.killEntities(ts.maxUses);
        ts.startCooldown(null);
        var i: tool.InventItem = this.hero.inventory.getActiveOn(id);
        if (i == null) {
            return;
        }
        this.hero.weaponsManager.cancelWeaponsAnticipation();
        this.hero.onInvisibilityBreakingAction();
        this.useSkillItem(id, i);
        if (!this.hero.cd.fastCheck.exists(482344960) && !i.hasTag("ActivatedWithDelay")) {
            this.onSkillSuccess(i, id);
        }
        if (i.hasTag("SingleUse")) {
            this.hero.inventory.remove(i);
            this.hero.onEquipedItemsChange(true, false, true);
        }
        var hasTag2: Bool = i.hasTag("TransformOnUse");
        if (hasTag2) {
            i = this.hero.transformInventoryItem(i, null);
        }
    }

    public function onSkillSuccess(i: tool.InventItem, id: Int): Void {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(482344960);
        this.hero.triggerOnUseAffixes(i);
        var var44: String;
        if (i.hasAffix("ArrowSalve") && !this.hero.cd.fastCheck.exists(484442112)) {
            var inf: Rows.AffixRow = Data.affix.byId.get("ArrowSalve");
            var heroCd2: tool.Cooldown = this.hero.cd;
            heroCd2._setF(484442112, cast(inf.props.coolDown, Float) * this.hero.cd.baseFps, false);
            var h: Int = 20;
            var n: Null<Int> = inf.props.count;
            for (j in 0...n) {
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromHero(this.hero, inf.props.power, this.hero.getRelevantTierFor(i));
                a.breachBonus = -1.0;
                a.addTag(12);
                var hero2: Entity;
                hero2 = this.hero;
                var var131: Float;
                var131 = (this.hero.dir == 1 ? 0.0 : 3.14);
                var var148: Null<Float>;
                {
                    var var144: Float;
                    if (cast((null : Null<Bool>), Bool)) {
                        var144 = (1.2 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
                    } else {
                        var144 = 1.2 + Math.random() * 0.30000000000000004;
                    }
                    var148 = var144;
                }
                if (var148 == null) {
                    var148 = 1.0;
                }
                var b: en.Bullet;
                b = new en.Bullet(hero2, a, var131, var148, "smallArrow");
                b.init();
        {
                    var bSpr: HSprite;
                    bSpr = b.spr;
                    var rpPage: SpriteLib = null;
                    var rpFrame = 0;
                    bSpr.set(rpPage, "magicArrow", rpFrame);
        }
                var var225: Float;
                var225 = Math.random() * 8.0 * (Std.random(2) * 2 - 1);
                var var226: Float;
                var226 = h;
                var rpOff = cast((null : Null<Bool>), Bool) ? Math.random() * 0.5 * (Std.random(2) * 2 - 1) : Math.random() * 0.5;
                b.offsetOrigin(var225, var226 * rpOff * (j % 2 == 0 ? -1 : 1));
                b.tail = en.BulletTail.Line(33023, 0.7, null);
                var var249: Float;
                var249 = 0.4 * j / cast(n, Int);
                var var259 = var249 + Math.random() * 0.02 * (Std.random(2) * 2 - 1);
                b.bulletDelayF = (var259 <= 0.0 ? 0.0 : 60.0 * var259);
            }
        }
        var inf1: Rows.ItemRow2;
        var var58: Float;
        if (this.hero.inventory.hasItem("P_DmgSkl")) {
            if (this.hero.affects[121].length <= 0) {
                inf1 = Data.item.byId.get("P_DmgSkl");
                var propsPower: Dynamic;
                propsPower = inf1.props.power;
                var var282: Float;
                var trR0_var2: libs.Rand = null;
                var trR0_var3: Bool = false;
                if (propsPower == null) {
                    var282 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(propsPower);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            var282 = cast(propsPower, Float);
                        case TBool:
                            var282 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float>;
                            trR0_var15 = propsPower;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    var282 = trR0_var15[0];
                                } else {
                                    var trR0_var41: Float = trR0_var15[0];
                                    var trR0_var19: Float;
                                    if (trR0_var2 == null) {
                                        trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var51;
                                        trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR0_var63: Float = trR0_var41 * trR0_var19;
                                    var282 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    var282 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        var282 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        var282 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var282 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var282 = 0.0;
                    }
                }
                var dmg = Const.scaleHeroValueToTier(var282, this.hero.getRelevantPerkTier(inf1.id));
                this.hero.setAffectS(121, cast(inf1.props.duration, Float), dmg, null);
            }
        }
        if (this.hero.inventory.hasItem("P_DmgSkillRanged")) {
            if (this.hero.affects[122].length <= 0) {
                inf1 = Data.item.byId.get("P_DmgSkillRanged");
                var propsPower2: Dynamic;
                propsPower2 = inf1.props.power;
                var var414: Float;
                var trR1_var2: libs.Rand = null;
                var trR1_var3: Bool = false;
                if (propsPower2 == null) {
                    var414 = 0.0;
                } else {
                    var trR1_typeof2: Type.ValueType = Type.typeof(propsPower2);
                    switch (trR1_typeof2) {
                        case TInt, TFloat:
                            var414 = cast(propsPower2, Float);
                        case TBool:
                            var414 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR1_var15: Array<Float>;
                            trR1_var15 = propsPower2;
                            if (trR1_var15.length == 1) {
                                if (trR1_var3 || Cdb.NO_RANDOM) {
                                    var414 = trR1_var15[0];
                                } else {
                                    var trR1_var41: Float = trR1_var15[0];
                                    var trR1_var19: Float;
                                    if (trR1_var2 == null) {
                                        trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var51;
                                        trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR1_var63: Float = trR1_var41 * trR1_var19;
                                    var414 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                }
                            } else {
                                if (trR1_var3) {
                                    var414 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                } else {
                                    if (trR1_var2 == null) {
                                        var trR1_var94: Float = trR1_var15[0];
                                        var trR1_var100: Float = trR1_var15[1];
                                        var414 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                    } else {
                                        var trR1_var110: Float = trR1_var15[0];
                                        var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var118;
                                        var414 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var414 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                        default:
                            var414 = 0.0;
                    }
                }
                var dmg = Const.scaleHeroValueToTier(var414, this.hero.getRelevantPerkTier(inf1.id));
                this.hero.setAffectS(122, cast(inf1.props.duration, Float), dmg, null);
            }
        }
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(enumParam571):
                var44 = enumParam571;
            case Active(enumParam572):
                var44 = enumParam572;
            case Talisman(enumParam573):
                var44 = enumParam573;
            case BagItem(enumParam574):
                var44 = enumParam574;
            case __D_Passive:
                var44 = null;
            case Consumable(enumParam575):
                var44 = enumParam575;
            case PreciousLoot(enumParam576):
                var44 = enumParam576;
            case Meta(enumParam577):
                var44 = enumParam577;
            case Perk(enumParam578):
                var44 = enumParam578;
            case Skin(enumParam579):
                var44 = enumParam579;
            case Head(enumParam580):
                var44 = enumParam580;
            case Aspect(enumParam581):
                var44 = enumParam581;
            case BossRushStatueUnlock(enumParam582):
                var44 = enumParam582;
        }
        this.hero.heroSignals.skillActivatedSignal.dispatch(var44, id);
    }

    public function useSkillItem(id: Int, i: tool.InventItem): Void {
    }

    public function canUseActiveSkill(id: Int): Bool {
        var i: tool.InventItem = this.hero.inventory.getActiveOn(id);
        if (i == null) {
            return false;
        }
        var length2: Int = (this.skillControlLocks.get(id)).length;
        if (length2 > 0) {
            return false;
        }
        if (i.hasTag("MoveHero") && this.hero.moveBlocked()) {
            var hero3: en.Hero = this.hero;
            var hero2: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, null);
            return false;
        }
        if (i.hasTag("NoUse")) {
            if (i.hasTag("Depleted") && i.hasTag("RefillOnFlaskUse")) {
                this.hero.popError(GetText.inlineL113(Lang.t, "Objet épuisé (voir description).", null), null);
            } else {
                this.hero.popError(GetText.inlineL113(Lang.t, "Ça ne sert à rien.", null), null);
            }
        } else {
            return true;
        }
        return false;
    }

}
