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
        super.onShieldCounterSuccessful(sourceAtk, fullParry);
        if (fullParry) {
            var item2: tool.InventItem = this.item;
            var enumParam: String;
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item2.kind;
                switch (kind2) {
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
                item2._itemData = dataItem.byId.get(enumParam);
            }
            var d: Null<Float> = item2._itemData.props.duration;
            this.owner.setAffectS(28, cast(d, Float));
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1497366528, cast(d, Float) * this.owner.cd.baseFps, false);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item3.kind;
                switch (kind3) {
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
                item3._itemData = dataItem2.byId.get(enumParam);
            }
            ownerCd2._setF(1499463680, (cast(d, Float) - cast(item3._itemData.props.duration2, Float)) * ownerCd3.baseFps, false);
            this.owner.bdx = 0.0;
            this.owner.dx = 0.0;
        }
    }

    public override function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        super.onOwnerAttackResultReceived(a);
        if (!this.item.hasAffix("MirrorCoating")) {
            return;
        }
        if (a.isBlocked()) {
            if (this.owner.affects[28].length > 0 && this.owner.cd.fastCheck.exists(1497366528)) {
                var flag: Bool;
                if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                    flag = false;
                } else {
                    var aSource: Entity;
                    aSource = a.source;
                    flag = aSource.life > 0 && !aSource.destroyed;
                }
                if (flag) {
                    super.onShieldBlock(a, false);
                    this.owner._level.fx.frontShieldHit(this.owner, 6921449);
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
                    this.playHitSfx(null, null);
                    super.shieldCounterAttack(a, false);
                }
            }
        }
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String = "beforeWarnEndRampartBubble";
        if (k == "beforeWarnEndRampartBubble") {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam62):
                        enumParam = enumParam62;
                    case Active(enumParam63):
                        enumParam = enumParam63;
                    case Talisman(enumParam64):
                        enumParam = enumParam64;
                    case BagItem(enumParam65):
                        enumParam = enumParam65;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam66):
                        enumParam = enumParam66;
                    case PreciousLoot(enumParam67):
                        enumParam = enumParam67;
                    case Meta(enumParam68):
                        enumParam = enumParam68;
                    case Perk(enumParam69):
                        enumParam = enumParam69;
                    case Skin(enumParam70):
                        enumParam = enumParam70;
                    case Head(enumParam71):
                        enumParam = enumParam71;
                    case Aspect(enumParam72):
                        enumParam = enumParam72;
                    case BossRushStatueUnlock(enumParam73):
                        enumParam = enumParam73;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            ownerCd._setF(1501560832, cast(item._itemData.props.duration2, Float) * ownerCd2.baseFps, false);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var enumParam: String;
        var flag: Bool;
        if (this.owner.cd.fastCheck.exists(1501560832)) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var ownerCd: tool.Cooldown = this.owner.cd;
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam116):
                        enumParam = enumParam116;
                    case Active(enumParam117):
                        enumParam = enumParam117;
                    case Talisman(enumParam118):
                        enumParam = enumParam118;
                    case BagItem(enumParam119):
                        enumParam = enumParam119;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam120):
                        enumParam = enumParam120;
                    case PreciousLoot(enumParam121):
                        enumParam = enumParam121;
                    case Meta(enumParam122):
                        enumParam = enumParam122;
                    case Perk(enumParam123):
                        enumParam = enumParam123;
                    case Skin(enumParam124):
                        enumParam = enumParam124;
                    case Head(enumParam125):
                        enumParam = enumParam125;
                    case Aspect(enumParam126):
                        enumParam = enumParam126;
                    case BossRushStatueUnlock(enumParam127):
                        enumParam = enumParam127;
                }
                item2._itemData = dataItem.byId.get(enumParam);
            }
            var value: Float = cast(item2._itemData.props.tick, Float) * ownerCd.baseFps;
            var flag2: Bool;
            if (ownerCd2.fastCheck.exists(1503657984)) {
                flag2 = true;
            } else {
                ownerCd2._setF(1503657984, value, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var get3: tool.Cooldown.ToolCdInst = this.owner.cd.fastCheck.get(1501560832);
            var frames: Float = (get3 == null ? 0.0 : get3.frames);
            var value2: Float = frames / this.owner.cd.baseFps;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item3.kind;
                switch (kind3) {
                    case Weapon(enumParam128):
                        enumParam = enumParam128;
                    case Active(enumParam129):
                        enumParam = enumParam129;
                    case Talisman(enumParam130):
                        enumParam = enumParam130;
                    case BagItem(enumParam131):
                        enumParam = enumParam131;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam132):
                        enumParam = enumParam132;
                    case PreciousLoot(enumParam133):
                        enumParam = enumParam133;
                    case Meta(enumParam134):
                        enumParam = enumParam134;
                    case Perk(enumParam135):
                        enumParam = enumParam135;
                    case Skin(enumParam136):
                        enumParam = enumParam136;
                    case Head(enumParam137):
                        enumParam = enumParam137;
                    case Aspect(enumParam138):
                        enumParam = enumParam138;
                    case BossRushStatueUnlock(enumParam139):
                        enumParam = enumParam139;
                }
                item3._itemData = dataItem2.byId.get(enumParam);
            }
            var lastWarning: Bool = value2 < cast(item3._itemData.props.tick, Float);
            this.owner._level.fx.shieldWarning(this.owner, (lastWarning ? 16711680 : 16737792), 1.0);
        }
    }
}
