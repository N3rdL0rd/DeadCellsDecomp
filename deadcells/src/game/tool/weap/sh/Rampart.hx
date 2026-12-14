// This file has been completely decompiled.
package tool.weap.sh;

import tool.Cooldown.Weapon;
import en.Active;
class Rampart extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockRampart";
        this.parryAnimId = "blockEndRampart";
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var cdInst: tool.Cooldown.CdInst;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var cdInst2: tool.Cooldown.CdInst;
        super.onShieldCounterSuccessful(sourceAtk, fullParry);
        if (fullParry) {
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam129):
                        var13 = enumParam129;
                    case Active(enumParam130):
                        var13 = enumParam130;
                    case Talisman(enumParam131):
                        var13 = enumParam131;
                    case BagItem(enumParam132):
                        var13 = enumParam132;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam133):
                        var13 = enumParam133;
                    case PreciousLoot(enumParam134):
                        var13 = enumParam134;
                    case Meta(enumParam135):
                        var13 = enumParam135;
                    case Perk(enumParam136):
                        var13 = enumParam136;
                    case Skin(enumParam137):
                        var13 = enumParam137;
                    case Head(enumParam138):
                        var13 = enumParam138;
                    case Aspect(enumParam139):
                        var13 = enumParam139;
                    case BossRushStatueUnlock(enumParam140):
                        var13 = enumParam140;
                }
                item2._itemData = dataItem.byId.get(var13);
            }
            var d: Null<Float> = item2._itemData.props.duration;
            this.owner.setAffectS(28, cast(d, Float), 0.0, null);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var53: Float = Math.ffloor(cast(d, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1497366528);
            if (get2 == null || var53 >= get2.frames || !false) {
                if (var53 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var53;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1497366528, var53);
                        ownerCd.fastCheck.set(1497366528, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item3.kind;
                switch (kind3) {
                    case Weapon(enumParam141):
                        var13 = enumParam141;
                    case Active(enumParam142):
                        var13 = enumParam142;
                    case Talisman(enumParam143):
                        var13 = enumParam143;
                    case BagItem(enumParam144):
                        var13 = enumParam144;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam145):
                        var13 = enumParam145;
                    case PreciousLoot(enumParam146):
                        var13 = enumParam146;
                    case Meta(enumParam147):
                        var13 = enumParam147;
                    case Perk(enumParam148):
                        var13 = enumParam148;
                    case Skin(enumParam149):
                        var13 = enumParam149;
                    case Head(enumParam150):
                        var13 = enumParam150;
                    case Aspect(enumParam151):
                        var13 = enumParam151;
                    case BossRushStatueUnlock(enumParam152):
                        var13 = enumParam152;
                }
                item3._itemData = dataItem2.byId.get(var13);
            }
            var var104: Float = Math.ffloor((cast(d, Float) - cast(item3._itemData.props.duration2, Float)) * ownerCd3.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(1499463680);
            if (get3 == null || var104 >= get3.frames || !false) {
                if (var104 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var104;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1499463680, var104);
                        ownerCd2.fastCheck.set(1499463680, cdInst2);
                        ownerCd2.cdList.push(cdInst2);
                    }
                }
            }
            this.owner.bdx = 0.0;
            this.owner.dx = 0.0;
        }
    }

    public override function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        var var49: Bool;
        var aSource: Entity;
        var owner3: en.Hero;
        var owner2: en.Hero;
        super.onOwnerAttackResultReceived(a);
        if (!this.item.hasAffix("MirrorCoating")) {
            return;
        }
        if (a.isBlocked()) {
            if (this.owner.affects[28].length > 0 && this.owner.cd.fastCheck.exists(1497366528)) {
                if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                    var49 = false;
                } else {
                    aSource = a.source;
                    var49 = aSource.life > 0 && !aSource.destroyed;
                }
                if (var49) {
                    super.onShieldBlock(a, false);
                    this.owner._level.fx.frontShieldHit(this.owner, 6921449);
                    owner3 = this.owner;
                    owner2 = this.owner;
                    this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
                    super.playHitSfx(null, null, false, null, null);
                    super.shieldCounterAttack(a, false);
                }
            }
        }
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        var var5: String = "beforeWarnEndRampartBubble";
        if (k == "beforeWarnEndRampartBubble") {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam62):
                        var5 = enumParam62;
                    case Active(enumParam63):
                        var5 = enumParam63;
                    case Talisman(enumParam64):
                        var5 = enumParam64;
                    case BagItem(enumParam65):
                        var5 = enumParam65;
                    case __D_Passive:
                        var5 = null;
                    case Consumable(enumParam66):
                        var5 = enumParam66;
                    case PreciousLoot(enumParam67):
                        var5 = enumParam67;
                    case Meta(enumParam68):
                        var5 = enumParam68;
                    case Perk(enumParam69):
                        var5 = enumParam69;
                    case Skin(enumParam70):
                        var5 = enumParam70;
                    case Head(enumParam71):
                        var5 = enumParam71;
                    case Aspect(enumParam72):
                        var5 = enumParam72;
                    case BossRushStatueUnlock(enumParam73):
                        var5 = enumParam73;
                }
                item2._itemData = dataItem.byId.get(var5);
            }
            var var46: Float = Math.ffloor(cast(item2._itemData.props.duration2, Float) * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1501560832);
            if (get2 == null || var46 >= get2.frames || !false) {
                if (var46 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var46;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1501560832, var46);
                        ownerCd.fastCheck.set(1501560832, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var14: String = "";
        var var21: Bool;
        var var54: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var71: Bool;
        var var79: Float;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        super.postUpdate();
        if (this.owner.cd.fastCheck.exists(1501560832)) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var ownerCd: tool.Cooldown = this.owner.cd;
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam116):
                        var14 = enumParam116;
                    case Active(enumParam117):
                        var14 = enumParam117;
                    case Talisman(enumParam118):
                        var14 = enumParam118;
                    case BagItem(enumParam119):
                        var14 = enumParam119;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam120):
                        var14 = enumParam120;
                    case PreciousLoot(enumParam121):
                        var14 = enumParam121;
                    case Meta(enumParam122):
                        var14 = enumParam122;
                    case Perk(enumParam123):
                        var14 = enumParam123;
                    case Skin(enumParam124):
                        var14 = enumParam124;
                    case Head(enumParam125):
                        var14 = enumParam125;
                    case Aspect(enumParam126):
                        var14 = enumParam126;
                    case BossRushStatueUnlock(enumParam127):
                        var14 = enumParam127;
                }
                item2._itemData = dataItem.byId.get(var14);
            }
            var var48: Float = cast(item2._itemData.props.tick, Float) * ownerCd.baseFps;
            if (ownerCd2.fastCheck.exists(1503657984)) {
                var21 = true;
            } else {
                var54 = Math.ffloor(var48 * 1000.0) / 1000.0;
                get2 = ownerCd2.fastCheck.get(1503657984);
                if (get2 == null || var54 >= get2.frames || !false) {
                    if (var54 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var54;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1503657984, var54);
                            ownerCd2.fastCheck.set(1503657984, cdInst);
                            ownerCd2.cdList.push(cdInst);
                        }
                    }
                }
                var21 = false;
            }
            var71 = !var21;
        } else {
            var71 = false;
        }
        if (var71) {
            var get3: tool.Cooldown.CdInst = this.owner.cd.fastCheck.get(1501560832);
            if (get3 == null) {
                var79 = 0.0;
            } else {
                var79 = get3.frames;
            }
            var var83: Float = var79 / this.owner.cd.baseFps;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item3.kind;
                switch (kind3) {
                    case Weapon(enumParam128):
                        var14 = enumParam128;
                    case Active(enumParam129):
                        var14 = enumParam129;
                    case Talisman(enumParam130):
                        var14 = enumParam130;
                    case BagItem(enumParam131):
                        var14 = enumParam131;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam132):
                        var14 = enumParam132;
                    case PreciousLoot(enumParam133):
                        var14 = enumParam133;
                    case Meta(enumParam134):
                        var14 = enumParam134;
                    case Perk(enumParam135):
                        var14 = enumParam135;
                    case Skin(enumParam136):
                        var14 = enumParam136;
                    case Head(enumParam137):
                        var14 = enumParam137;
                    case Aspect(enumParam138):
                        var14 = enumParam138;
                    case BossRushStatueUnlock(enumParam139):
                        var14 = enumParam139;
                }
                item3._itemData = dataItem2.byId.get(var14);
            }
            var lastWarning: Bool = var83 < cast(item3._itemData.props.tick, Float);
            this.owner._level.fx.shieldWarning(this.owner, (lastWarning ? 16711680 : 16737792), 1.0);
        }
    }
}
