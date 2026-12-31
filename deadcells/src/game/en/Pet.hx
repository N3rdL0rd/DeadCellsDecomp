// This file has been completely decompiled.
package en;

import achievements.EAchievement;
import tool.skill.OldSkill;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import tool.Cooldown.Weapon;

class Pet extends Entity {
    public static function find(e: Entity, i: tool.InventItem): en.Pet {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var inlineL41: Array<en.Pet> = pr.Level.inlineL41(e._level.entitiesByClass, 48197);
        for (se in inlineL41) {
            if (se.life > 0 && !se.destroyed && se.parent == e && se.item.permanentId == i.permanentId) {
                return se;
            }
        }
        return null;
    }

    public static function tryToBuff(e: Entity, i: tool.InventItem): Null<Bool> {
        var pe: en.Pet = en.Pet.find(e, i);
        if (pe == null) {
            return null;
        }
        if (pe.canBuff()) {
            pe.buff(i);
            return true;
        }
        return false;
    }

    @:s public var item: tool.InventItem;
    public var _baseInfCache: Rows.ItemRow2;
    public var _buffedInfCache: Rows.ItemRow2;
    @:s public var target: Entity;
    @:s public var petIdx: Int;
    @:s public var canBePet: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        super(lvl, x, y);
        this.parent = p;
        this.item = i;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        this.isAlwaysUpdated = true;
        super.bump(0.0, -0.15, null);
        this.petIdx = 0;
        var i2: Int = 0;
        var e: en.Pet = null;
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>)) {
            e = e2;
            if (e.life > 0 && !e.destroyed) {
                var i1_2: Int;
                i1_2 = i2;
                i2++;
                e.petIdx = i1_2;
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>)) {
            if (e != this && e.life > 0 && !e.destroyed && e.parent == this.parent && e.item.permanentId == this.item.permanentId) {
                e.destroy();
            }
        }
        super.setAffectS(73, 99999.0);
        this.canBePet = false;
        this.needsLongPress = true;
    }

    @:generated public static var __eclids: Array<Int> = [48197, 38538];

    public override function init(): Void {
        super.init();
        this.delayer.addS(null, function() {
        if ((pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>).length + (pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>).length >= 2) {
            Achievements.setAchievement(EAchievement.FEAT_TWO_PETS);
        }
    }, 0.5);
        if ((cast this.parent : en.Hero) != null && (cast this.parent : en.Hero).heroSignals != null) {
            this.subscribeToHeroSignals((cast this.parent : en.Hero));
        }
        this._level.game.gameSignals.heroInitDone.add(this.subscribeToHeroSignals, null, null, null);
    }

    public function subscribeToHeroSignals(hero: en.Hero): Void {
        var heroSignals: tool.signals.HeroSignals = hero.heroSignals;
        heroSignals.attackDealtSignal.add(this.onParentAttackResultDealt, null, null, null);
        heroSignals.attackReceivedSignal.add(this.onParentAttackResultReceived, null, null, null);
        heroSignals.damagedSignal.add(this.onParentDamaged, null, null, null);
        this._level.game.gameSignals.heroInitDone.remove(this.subscribeToHeroSignals);
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineActivesColor;
        if (Main.ME.options.outlineActives) {
            super.enableOutline();
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var heroSignals: tool.signals.HeroSignals = (cast this.parent : en.Hero).heroSignals;
        heroSignals.attackDealtSignal.remove(this.onParentAttackResultDealt);
        heroSignals.attackReceivedSignal.remove(this.onParentAttackResultReceived);
        heroSignals.damagedSignal.remove(this.onParentDamaged);
    }

    public function depop(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(236978176, 1.0, false);
        this.destroy();
        for (i in (cast this.parent : en.Hero).inventory.items) {
            if (i.hasTag("PetBuff") && i.permanentId == this.item.permanentId) {
                var oldCD: Float;
                if ((cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i) != null) {
                    var oldSkill: OldSkill;
                    oldSkill = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i);
                    oldCD = oldSkill.framesToSec(oldSkill.coolDownF);
                } else {
                    oldCD = 0.0;
                }
                var rep: tool.InventItem;
                rep = (cast this.parent : en.Hero).transformInventoryItem(i, null);
                if (rep != null) {
                    var s: OldSkill;
                    s = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(rep);
                    if (s != null && oldCD < s.framesToSec(s.coolDownMaxF)) {
                        (cast this.parent : en.Hero).startCooldownForItem(rep, null);
                    }
                }
            }
        }
    }

    public function onParentAttackResultReceived(a: tool.atk.AttackData): Void {
        if (ui.Console.ME.flags.exists("pet") && this.life > 0 && !this.destroyed && Std.is(this.parent, en.Hero)) {
            ui.Console.ME.log('atkResult: ${Std.string(this)} ${Std.string(a)}', 16711680);
        }
    }

    public function onParentAttackResultDealt(a: tool.atk.AttackData, target: Entity): Void {
        if (ui.Console.ME.flags.exists("pet") && this.life > 0 && !this.destroyed && Std.is(this.parent, en.Hero)) {
            ui.Console.ME.log('atk Dealt on ${Std.string(target)}: ${Std.string(this)} ${Std.string(a)}', 16711680);
        }
    }

    public function onParentDamaged(a: tool.atk.AttackData): Void {
        if (ui.Console.ME.flags.exists("pet") && this.life > 0 && !this.destroyed && Std.is(this.parent, en.Hero)) {
            ui.Console.ME.log('parent damaged: ${Std.string(this)} ${Std.string(a)}', 16711680);
        }
    }

    public function lockAiS(sec: Float): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(486539264, sec * this.cd.baseFps, false);
        }
    }

    public function aiLocked(): Bool {
        return this.cd.fastCheck.exists(486539264);
    }

    public function unlockAi(): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(486539264);
        }
    }

    public function interruptSkills(): Void {
    }

    public function canBuff(): Bool {
        return true;
    }

    public function buff(buffItem: tool.InventItem): Void {
        var buffedInfCache: Rows.ItemRow2;
        var item3: tool.InventItem;
        var itemData: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        if (this.cd != null) {
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    itemData = (cast item3.getItemData());
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                commonProps2 = itemData.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        item5 = this.item;
                        itemData2 = (cast item5.getItemData());
                        this._baseInfCache = itemData2;
                        buffedInfCache = itemData2;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item6 = this.item;
                        itemData3 = (cast item6.getItemData());
                        this._baseInfCache = itemData3;
                    } else {
                        itemData3 = this._baseInfCache;
                    }
                    commonProps3 = itemData3.commonProps;
                    item7 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                    this._buffedInfCache = item7;
                    buffedInfCache = item7;
                }
            }
            cd3._setF(230686720, cast(buffedInfCache.props.duration, Float) * cd2.baseFps, false);
            this.onBuff(buffItem);
        }
    }

    public function debuff(buffItem: tool.InventItem): Void {
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(230686720);
            this.onDebuff(buffItem);
        }
    }

    public function onBuff(buffItem: tool.InventItem): Void {
    }

    public function onDebuff(buffItem: tool.InventItem): Void {
    }

    public function onTargetLost(): Void {
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (this.cd != null) {
            super.onCooldownEnd(k, subIndex);
            if (k == "buffed") {
                this.debuff(null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public function onHeroTeleport(): Void {
        this.target = null;
        var parent3: Entity = this.parent;
        var parent2: Entity = this.parent;
        super.setPosPixel((parent3.cx + parent3.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5);
    }

    public function initTarget(): Void {
        this.target = null;
    }

    public function playIdleAnim(): Void {
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        var buffedInfCache: Rows.ItemRow2;
        var item3: tool.InventItem;
        var itemData: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var inventory: tool.Inventory;
        var buffedInfCache2: Rows.ItemRow2;
        var item8: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        var item10: tool.InventItem;
        var itemData5: Rows.ItemRow2;
        var item11: tool.InventItem;
        var itemData6: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item12: Rows.ItemRow2;
        var flag2: Bool;
        var flag3: Bool;
        super.fixedUpdate();
        var itemInParentInventory: Bool = false;
        for (i in cast(this.parent, en.Hero).inventory.items) {
            if (this.item.permanentId == i.permanentId) {
                itemInParentInventory = true;
                break;
            }
        }
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (!flag && itemInParentInventory) {
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    itemData = (cast item3.getItemData());
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                commonProps2 = itemData.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        item5 = this.item;
                        itemData2 = (cast item5.getItemData());
                        this._baseInfCache = itemData2;
                        buffedInfCache = itemData2;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item6 = this.item;
                        itemData3 = (cast item6.getItemData());
                        this._baseInfCache = itemData3;
                    } else {
                        itemData3 = this._baseInfCache;
                    }
                    commonProps3 = itemData3.commonProps;
                    item7 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                    this._buffedInfCache = item7;
                    buffedInfCache = item7;
                }
            }
            if (buffedInfCache != null) {
                inventory = (cast this.parent : en.Hero).inventory;
                if (this._buffedInfCache != null) {
                    buffedInfCache2 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item8 = this.item;
                        itemData4 = (cast item8.getItemData());
                        this._baseInfCache = itemData4;
                    } else {
                        itemData4 = this._baseInfCache;
                    }
                    commonProps4 = itemData4.commonProps;
                    item9 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                    if (item9 == null) {
                        if (this._baseInfCache == null) {
                            item10 = this.item;
                            itemData5 = (cast item10.getItemData());
                            this._baseInfCache = itemData5;
                            buffedInfCache2 = itemData5;
                        } else {
                            buffedInfCache2 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item11 = this.item;
                            itemData6 = (cast item11.getItemData());
                            this._baseInfCache = itemData6;
                        } else {
                            itemData6 = this._baseInfCache;
                        }
                        commonProps5 = itemData6.commonProps;
                        item12 = (cast ((cast commonProps5 : Data.Item_commonProps).item));
                        this._buffedInfCache = item12;
                        buffedInfCache2 = item12;
                    }
                }
                flag2 = !inventory.hasItem(buffedInfCache2.id);
            } else {
                flag2 = false;
            }
        } else {
            flag2 = true;
        }
        if (flag2) {
            this.depop();
            return;
        }
        if (this.item != null && Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) != this.parent.getRelevantTierFor(this.item)) {
            var relevantTierFor: Int = this.parent.getRelevantTierFor(this.item);
            super.setBrutalityTier(relevantTierFor);
            super.setSurvivalTier(relevantTierFor);
            super.setTacticTier(relevantTierFor);
        }
        if (this.target != null) {
            var target: Entity = this.target;
            flag3 = !(target.life > 0 && !target.destroyed);
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.target = null;
            this.onTargetLost();
        }
        if (!this.aiLocked()) {
            if (this.target == null && !this.cd._hasSetF(488636416, 0.1 * this.cd.baseFps, false)) {
                this.initTarget();
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function onLeaveMap(): Void {
        if (this.parent != null && this._level != null) {
            super.setPosCase(this.parent.cx, this.parent.cy, null, null);
        } else {
            super.onLeaveMap();
        }
    }

    public override function destroy(): Void {
        if (!this.cd.fastCheck.exists(236978176)) {
            tool.log.LogUtils.logWarning("Pet is being destroyed in an unusual way", cast { fileName: "src/en/Pet.hx", lineNumber: 299, className: "en.Pet", methodName: "destroy" });
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(236978176);
        super.destroy();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.canBePet && this._level.map.infos.group == 1;
    }

    public override function onFocus(): Void {
        if (this.canBeActivated((cast this.parent : en.Hero))) {
            var lt: LightTip = super.createLightTip(null);
            lt.addControlLabel([6], Lang.t.get("U30_PAT_ACTION",null), true);
        }
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        this.lockAiS(1.0);
        if (longPress) {
            this.petReaction();
        } else {
            this.noPetReaction();
        }
    }

    public function noPetReaction(): Void {
    }

    public function petReaction(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Pet.__eclids;
    }
}
