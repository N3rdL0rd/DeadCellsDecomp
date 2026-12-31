// This file has been completely decompiled.
package en;

import achievements.EAchievement;
import tool.skill.OldSkill;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var i1: Int = 0;
        var e: en.Pet = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>)) {
            e = e_it;
            if (e.life > 0 && !e.destroyed) {
                var i1_2: Int;
                i1_2 = i1;
                i1++;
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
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
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam117):
                                enumParam = enumParam117;
                            case Active(enumParam118):
                                enumParam = enumParam118;
                            case Talisman(enumParam119):
                                enumParam = enumParam119;
                            case BagItem(enumParam120):
                                enumParam = enumParam120;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam121):
                                enumParam = enumParam121;
                            case PreciousLoot(enumParam122):
                                enumParam = enumParam122;
                            case Meta(enumParam123):
                                enumParam = enumParam123;
                            case Perk(enumParam124):
                                enumParam = enumParam124;
                            case Skin(enumParam125):
                                enumParam = enumParam125;
                            case Head(enumParam126):
                                enumParam = enumParam126;
                            case Aspect(enumParam127):
                                enumParam = enumParam127;
                            case BossRushStatueUnlock(enumParam128):
                                enumParam = enumParam128;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item3._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                commonProps2 = itemData.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item5.kind;
                            switch (kind3) {
                                case Weapon(enumParam129):
                                    enumParam = enumParam129;
                                case Active(enumParam130):
                                    enumParam = enumParam130;
                                case Talisman(enumParam131):
                                    enumParam = enumParam131;
                                case BagItem(enumParam132):
                                    enumParam = enumParam132;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam133):
                                    enumParam = enumParam133;
                                case PreciousLoot(enumParam134):
                                    enumParam = enumParam134;
                                case Meta(enumParam135):
                                    enumParam = enumParam135;
                                case Perk(enumParam136):
                                    enumParam = enumParam136;
                                case Skin(enumParam137):
                                    enumParam = enumParam137;
                                case Head(enumParam138):
                                    enumParam = enumParam138;
                                case Aspect(enumParam139):
                                    enumParam = enumParam139;
                                case BossRushStatueUnlock(enumParam140):
                                    enumParam = enumParam140;
                            }
                            item5._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item5._itemData);
                        this._baseInfCache = itemData2;
                        buffedInfCache = itemData2;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item6 = this.item;
                        if (item6._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item6.kind;
                            switch (kind4) {
                                case Weapon(enumParam141):
                                    enumParam = enumParam141;
                                case Active(enumParam142):
                                    enumParam = enumParam142;
                                case Talisman(enumParam143):
                                    enumParam = enumParam143;
                                case BagItem(enumParam144):
                                    enumParam = enumParam144;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam145):
                                    enumParam = enumParam145;
                                case PreciousLoot(enumParam146):
                                    enumParam = enumParam146;
                                case Meta(enumParam147):
                                    enumParam = enumParam147;
                                case Perk(enumParam148):
                                    enumParam = enumParam148;
                                case Skin(enumParam149):
                                    enumParam = enumParam149;
                                case Head(enumParam150):
                                    enumParam = enumParam150;
                                case Aspect(enumParam151):
                                    enumParam = enumParam151;
                                case BossRushStatueUnlock(enumParam152):
                                    enumParam = enumParam152;
                            }
                            item6._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item6._itemData);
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
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var itemData3: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var inventory: tool.Inventory;
        var buffedInfCache2: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var itemData4: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item9: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData5: Rows.ItemRow2;
        var item11: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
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
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam255):
                                enumParam = enumParam255;
                            case Active(enumParam256):
                                enumParam = enumParam256;
                            case Talisman(enumParam257):
                                enumParam = enumParam257;
                            case BagItem(enumParam258):
                                enumParam = enumParam258;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam259):
                                enumParam = enumParam259;
                            case PreciousLoot(enumParam260):
                                enumParam = enumParam260;
                            case Meta(enumParam261):
                                enumParam = enumParam261;
                            case Perk(enumParam262):
                                enumParam = enumParam262;
                            case Skin(enumParam263):
                                enumParam = enumParam263;
                            case Head(enumParam264):
                                enumParam = enumParam264;
                            case Aspect(enumParam265):
                                enumParam = enumParam265;
                            case BossRushStatueUnlock(enumParam266):
                                enumParam = enumParam266;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item3._itemData);
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                commonProps2 = itemData.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item5.kind;
                            switch (kind3) {
                                case Weapon(enumParam267):
                                    enumParam = enumParam267;
                                case Active(enumParam268):
                                    enumParam = enumParam268;
                                case Talisman(enumParam269):
                                    enumParam = enumParam269;
                                case BagItem(enumParam270):
                                    enumParam = enumParam270;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam271):
                                    enumParam = enumParam271;
                                case PreciousLoot(enumParam272):
                                    enumParam = enumParam272;
                                case Meta(enumParam273):
                                    enumParam = enumParam273;
                                case Perk(enumParam274):
                                    enumParam = enumParam274;
                                case Skin(enumParam275):
                                    enumParam = enumParam275;
                                case Head(enumParam276):
                                    enumParam = enumParam276;
                                case Aspect(enumParam277):
                                    enumParam = enumParam277;
                                case BossRushStatueUnlock(enumParam278):
                                    enumParam = enumParam278;
                            }
                            item5._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item5._itemData);
                        this._baseInfCache = itemData2;
                        buffedInfCache = itemData2;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item6 = this.item;
                        if (item6._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item6.kind;
                            switch (kind4) {
                                case Weapon(enumParam279):
                                    enumParam = enumParam279;
                                case Active(enumParam280):
                                    enumParam = enumParam280;
                                case Talisman(enumParam281):
                                    enumParam = enumParam281;
                                case BagItem(enumParam282):
                                    enumParam = enumParam282;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam283):
                                    enumParam = enumParam283;
                                case PreciousLoot(enumParam284):
                                    enumParam = enumParam284;
                                case Meta(enumParam285):
                                    enumParam = enumParam285;
                                case Perk(enumParam286):
                                    enumParam = enumParam286;
                                case Skin(enumParam287):
                                    enumParam = enumParam287;
                                case Head(enumParam288):
                                    enumParam = enumParam288;
                                case Aspect(enumParam289):
                                    enumParam = enumParam289;
                                case BossRushStatueUnlock(enumParam290):
                                    enumParam = enumParam290;
                            }
                            item6._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item6._itemData);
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
                        if (item8._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item8.kind;
                            switch (kind5) {
                                case Weapon(enumParam291):
                                    enumParam = enumParam291;
                                case Active(enumParam292):
                                    enumParam = enumParam292;
                                case Talisman(enumParam293):
                                    enumParam = enumParam293;
                                case BagItem(enumParam294):
                                    enumParam = enumParam294;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam295):
                                    enumParam = enumParam295;
                                case PreciousLoot(enumParam296):
                                    enumParam = enumParam296;
                                case Meta(enumParam297):
                                    enumParam = enumParam297;
                                case Perk(enumParam298):
                                    enumParam = enumParam298;
                                case Skin(enumParam299):
                                    enumParam = enumParam299;
                                case Head(enumParam300):
                                    enumParam = enumParam300;
                                case Aspect(enumParam301):
                                    enumParam = enumParam301;
                                case BossRushStatueUnlock(enumParam302):
                                    enumParam = enumParam302;
                            }
                            item8._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item8._itemData);
                        this._baseInfCache = itemData4;
                    } else {
                        itemData4 = this._baseInfCache;
                    }
                    commonProps4 = itemData4.commonProps;
                    item9 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                    if (item9 == null) {
                        if (this._baseInfCache == null) {
                            item10 = this.item;
                            if (item10._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item10.kind;
                                switch (kind6) {
                                    case Weapon(enumParam303):
                                        enumParam = enumParam303;
                                    case Active(enumParam304):
                                        enumParam = enumParam304;
                                    case Talisman(enumParam305):
                                        enumParam = enumParam305;
                                    case BagItem(enumParam306):
                                        enumParam = enumParam306;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam307):
                                        enumParam = enumParam307;
                                    case PreciousLoot(enumParam308):
                                        enumParam = enumParam308;
                                    case Meta(enumParam309):
                                        enumParam = enumParam309;
                                    case Perk(enumParam310):
                                        enumParam = enumParam310;
                                    case Skin(enumParam311):
                                        enumParam = enumParam311;
                                    case Head(enumParam312):
                                        enumParam = enumParam312;
                                    case Aspect(enumParam313):
                                        enumParam = enumParam313;
                                    case BossRushStatueUnlock(enumParam314):
                                        enumParam = enumParam314;
                                }
                                item10._itemData = dataItem5.byId.get(enumParam);
                            }
                            itemData5 = (cast item10._itemData);
                            this._baseInfCache = itemData5;
                            buffedInfCache2 = itemData5;
                        } else {
                            buffedInfCache2 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item11 = this.item;
                            if (item11._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item11.kind;
                                switch (kind7) {
                                    case Weapon(enumParam315):
                                        enumParam = enumParam315;
                                    case Active(enumParam316):
                                        enumParam = enumParam316;
                                    case Talisman(enumParam317):
                                        enumParam = enumParam317;
                                    case BagItem(enumParam318):
                                        enumParam = enumParam318;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam319):
                                        enumParam = enumParam319;
                                    case PreciousLoot(enumParam320):
                                        enumParam = enumParam320;
                                    case Meta(enumParam321):
                                        enumParam = enumParam321;
                                    case Perk(enumParam322):
                                        enumParam = enumParam322;
                                    case Skin(enumParam323):
                                        enumParam = enumParam323;
                                    case Head(enumParam324):
                                        enumParam = enumParam324;
                                    case Aspect(enumParam325):
                                        enumParam = enumParam325;
                                    case BossRushStatueUnlock(enumParam326):
                                        enumParam = enumParam326;
                                }
                                item11._itemData = dataItem6.byId.get(enumParam);
                            }
                            itemData6 = (cast item11._itemData);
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
            lt.addControlLabel([6], GetText.inlineL113(Lang.t, "U30_PAT_ACTION", null), true);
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
