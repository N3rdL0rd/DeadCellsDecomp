// This file has been completely decompiled.
package tool.weap.sh;

import ui.HUD;
import tool.Cooldown.Weapon;
import en.Active;

class HoldShield extends tool.weap.BaseShield {
    public var shieldFrames: Float;
    public var parriedOnce: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam37):
                    enumParam = enumParam37;
                case Active(enumParam38):
                    enumParam = enumParam38;
                case Talisman(enumParam39):
                    enumParam = enumParam39;
                case BagItem(enumParam40):
                    enumParam = enumParam40;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam41):
                    enumParam = enumParam41;
                case PreciousLoot(enumParam42):
                    enumParam = enumParam42;
                case Meta(enumParam43):
                    enumParam = enumParam43;
                case Perk(enumParam44):
                    enumParam = enumParam44;
                case Skin(enumParam45):
                    enumParam = enumParam45;
                case Head(enumParam46):
                    enumParam = enumParam46;
                case Aspect(enumParam47):
                    enumParam = enumParam47;
                case BossRushStatueUnlock(enumParam48):
                    enumParam = enumParam48;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        this.shieldFrames = cast(item._itemData.props.duration, Float) * 30.0;
        this.holdAnimId = "blockHoldShield";
        this.parryAnimId = "blockEndHoldShield";
        this.addFrames(0.0);
    }

    public override function onShieldChargeStart(): Void {
        super.onShieldChargeStart();
        this.parriedOnce = false;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam73):
                    enumParam = enumParam73;
                case Active(enumParam74):
                    enumParam = enumParam74;
                case Talisman(enumParam75):
                    enumParam = enumParam75;
                case BagItem(enumParam76):
                    enumParam = enumParam76;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam77):
                    enumParam = enumParam77;
                case PreciousLoot(enumParam78):
                    enumParam = enumParam78;
                case Meta(enumParam79):
                    enumParam = enumParam79;
                case Perk(enumParam80):
                    enumParam = enumParam80;
                case Skin(enumParam81):
                    enumParam = enumParam81;
                case Head(enumParam82):
                    enumParam = enumParam82;
                case Aspect(enumParam83):
                    enumParam = enumParam83;
                case BossRushStatueUnlock(enumParam84):
                    enumParam = enumParam84;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf = item._itemData;
        this.owner.cd._unsetK(1480589312);
        this.owner.cd._setF(1482686464, cast(inf.props.castTime, Float) * this.owner.cd.baseFps, false);
    }

    public override function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        super.onOwnerAttackResultReceived(a);
        var flag: Bool;
        if (a.hitResult == HitResult.Block && this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && !this.owner.cd._hasSetF(1484783616, 0.1 * this.owner.cd.baseFps, false)) {
            super.playHitSfx(null, null);
            if (!this.parriedOnce) {
                this.owner._level.fx.shieldWarning(this.owner, 26367, 1.0);
            }
            this.parriedOnce = true;
        }
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam34):
                        enumParam = enumParam34;
                    case Active(enumParam35):
                        enumParam = enumParam35;
                    case Talisman(enumParam36):
                        enumParam = enumParam36;
                    case BagItem(enumParam37):
                        enumParam = enumParam37;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam38):
                        enumParam = enumParam38;
                    case PreciousLoot(enumParam39):
                        enumParam = enumParam39;
                    case Meta(enumParam40):
                        enumParam = enumParam40;
                    case Perk(enumParam41):
                        enumParam = enumParam41;
                    case Skin(enumParam42):
                        enumParam = enumParam42;
                    case Head(enumParam43):
                        enumParam = enumParam43;
                    case Aspect(enumParam44):
                        enumParam = enumParam44;
                    case BossRushStatueUnlock(enumParam45):
                        enumParam = enumParam45;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            this.addFrames(cast(item._itemData.props.bonus, Float) * 30.0);
        }
    }

    public override function dynOnFxFrame(cinf2: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
    }

    public function getRatioLoss(): Float {
        if (this.parriedOnce) {
            return 1.0;
        }
        return cast(this.itemInf.props.prct, Float);
    }

    public override function onShieldHolding(ratio: Float): Void {
        super.onShieldHolding(ratio);
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = !(owner.life > 0 && !owner.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (ratio >= 0.4 && this.owner.cd.fastCheck.exists(1482686464) && !this.owner.cd._hasSetF(1486880768, 0.03 * this.owner.cd.baseFps, false)) {
            this.owner._level.fx.chargeCaster(this.owner, 1.0 - this.owner.cd._getRatio(1482686464), 2137311);
        }
        if (!this.owner.cd.fastCheck.exists(1482686464)) {
            if (this.shieldFrames > 0.0) {
                var item: tool.InventItem;
                item = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var enumParam: String;
                    switch (item.kind) {
                        case Weapon(enumParam331):
                            enumParam = enumParam331;
                        case Active(enumParam332):
                            enumParam = enumParam332;
                        case Talisman(enumParam333):
                            enumParam = enumParam333;
                        case BagItem(enumParam334):
                            enumParam = enumParam334;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam335):
                            enumParam = enumParam335;
                        case PreciousLoot(enumParam336):
                            enumParam = enumParam336;
                        case Meta(enumParam337):
                            enumParam = enumParam337;
                        case Perk(enumParam338):
                            enumParam = enumParam338;
                        case Skin(enumParam339):
                            enumParam = enumParam339;
                        case Head(enumParam340):
                            enumParam = enumParam340;
                        case Aspect(enumParam341):
                            enumParam = enumParam341;
                        case BossRushStatueUnlock(enumParam342):
                            enumParam = enumParam342;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                var inf = item._itemData;
                if (!this.owner.cd._hasSetF(1480589312, 99999.0 * this.owner.cd.baseFps, false)) {
                    super.playReleaseSfx(null, null);
                }
                this.owner.setAffectS(28, 0.1);
                this.addFrames(-1.0 * ((pr.Game.ME == null ? 1.0 : pr.Game.ME.tmod)) * this.getRatioLoss());
                this.owner.cd._setF(1488977920, cast(inf.props.lock, Float) * this.owner.cd.baseFps, false);
                this.owner.onInvisibilityBreakingAction();
                var value: Float;
                value = this.shieldFrames / 30.0;
                var int: Float;
                int = 1.0 - (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
                if (int > 0.0 && !this.owner.cd._hasSetF(1491075072, (0.15 - int * 0.09) * this.owner.cd.baseFps, false)) {
                    var value2: Float;
                    value2 = (((2080480 : UInt) >>> 16) : UInt);
                    var value3: Float;
                    value3 = value2 + ((((16711680 : UInt) >>> 16) : UInt) - value2) * int;
                    var value4: Float;
                    value4 = (((2080480 : UInt) >>> 8 & 255) : UInt);
                    var value5: Float;
                    value5 = value4 + ((((16711680 : UInt) >>> 8 & 255) : UInt) - value4) * int;
                    var value6: Float;
                    value6 = (((2080480 : UInt) & 255) : UInt);
                    var value7: Float;
                    value7 = value6 + ((((16711680 : UInt) & 255) : UInt) - value6) * int;
                    this.owner._level.fx.shieldWarning(this.owner, Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))), int);
                }
            } else {
                this.owner.cd._setF(1488977920, 0.2 * this.owner.cd.baseFps, true);
            }
        }
    }

    public function addFrames(f: Float): Void {
        var value: Float = this.shieldFrames += f;
        var item2: tool.InventItem = this.item;
        var enumParam: String;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam149):
                    enumParam = enumParam149;
                case Active(enumParam150):
                    enumParam = enumParam150;
                case Talisman(enumParam151):
                    enumParam = enumParam151;
                case BagItem(enumParam152):
                    enumParam = enumParam152;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam153):
                    enumParam = enumParam153;
                case PreciousLoot(enumParam154):
                    enumParam = enumParam154;
                case Meta(enumParam155):
                    enumParam = enumParam155;
                case Perk(enumParam156):
                    enumParam = enumParam156;
                case Skin(enumParam157):
                    enumParam = enumParam157;
                case Head(enumParam158):
                    enumParam = enumParam158;
                case Aspect(enumParam159):
                    enumParam = enumParam159;
                case BossRushStatueUnlock(enumParam160):
                    enumParam = enumParam160;
            }
            item2._itemData = dataItem.byId.get(enumParam);
        }
        var value2: Float = cast(item2._itemData.props.duration, Float) * 30.0;
        shieldFrames = value < 0.0 ? 0.0 : (value2 < value ? value2 : value);
        var item3: tool.InventItem = this.item;
        var shieldFrames2: Float = this.shieldFrames;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam161):
                    enumParam = enumParam161;
                case Active(enumParam162):
                    enumParam = enumParam162;
                case Talisman(enumParam163):
                    enumParam = enumParam163;
                case BagItem(enumParam164):
                    enumParam = enumParam164;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam165):
                    enumParam = enumParam165;
                case PreciousLoot(enumParam166):
                    enumParam = enumParam166;
                case Meta(enumParam167):
                    enumParam = enumParam167;
                case Perk(enumParam168):
                    enumParam = enumParam168;
                case Skin(enumParam169):
                    enumParam = enumParam169;
                case Head(enumParam170):
                    enumParam = enumParam170;
                case Aspect(enumParam171):
                    enumParam = enumParam171;
                case BossRushStatueUnlock(enumParam172):
                    enumParam = enumParam172;
            }
            item4._itemData = dataItem2.byId.get(enumParam);
        }
        var value3: Float = shieldFrames2 / (cast(item4._itemData.props.duration, Float) * 30.0) * this.item.getMaxAmmo();
        var n: Int;
        if (value3 > 0.0) {
            var n2: Int = Std.int(value3 + 0.5);
            n = (n2 < value3 ? n2 + 1 : n2);
        } else {
            if (value3 < 0.0) {
                var n3: Int;
                n3 = Std.int(value3 - 0.5);
                n = (n3 < value3 ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var flag: Bool;
        if (!(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo)) {
            var kind4: tool.InventItemKind = item3.kind;
            switch (kind4) {
                case Weapon(enumParam173):
                    enumParam = enumParam173;
                case Active(enumParam174):
                    enumParam = enumParam174;
                case Talisman(enumParam175):
                    enumParam = enumParam175;
                case BagItem(enumParam176):
                    enumParam = enumParam176;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam177):
                    enumParam = enumParam177;
                case PreciousLoot(enumParam178):
                    enumParam = enumParam178;
                case Meta(enumParam179):
                    enumParam = enumParam179;
                case Perk(enumParam180):
                    enumParam = enumParam180;
                case Skin(enumParam181):
                    enumParam = enumParam181;
                case Head(enumParam182):
                    enumParam = enumParam182;
                case Aspect(enumParam183):
                    enumParam = enumParam183;
                case BossRushStatueUnlock(enumParam184):
                    enumParam = enumParam184;
            }
            flag = enumParam != null;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            if (item3._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item3.kind;
                switch (kind5) {
                    case Weapon(enumParam185):
                        enumParam = enumParam185;
                    case Active(enumParam186):
                        enumParam = enumParam186;
                    case Talisman(enumParam187):
                        enumParam = enumParam187;
                    case BagItem(enumParam188):
                        enumParam = enumParam188;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam189):
                        enumParam = enumParam189;
                    case PreciousLoot(enumParam190):
                        enumParam = enumParam190;
                    case Meta(enumParam191):
                        enumParam = enumParam191;
                    case Perk(enumParam192):
                        enumParam = enumParam192;
                    case Skin(enumParam193):
                        enumParam = enumParam193;
                    case Head(enumParam194):
                        enumParam = enumParam194;
                    case Aspect(enumParam195):
                        enumParam = enumParam195;
                    case BossRushStatueUnlock(enumParam196):
                        enumParam = enumParam196;
                }
                item3._itemData = dataItem3.byId.get(enumParam);
            }
            flag2 = item3._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo2: Int;
        if (flag2) {
            var maxAmmo: Int = item3.getMaxAmmo();
            maxAmmo2 = n < 0 ? 0 : (maxAmmo < n ? maxAmmo : n);
        } else {
            maxAmmo2 = n;
        }
        @:bypassAccessor item3.ammo = maxAmmo2;
        HUD.ME.updateAmmo(this.item);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var shieldFrames: Float = this.shieldFrames;
        var item3: tool.InventItem = this.item;
        var enumParam: String;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam68):
                    enumParam = enumParam68;
                case Active(enumParam69):
                    enumParam = enumParam69;
                case Talisman(enumParam70):
                    enumParam = enumParam70;
                case BagItem(enumParam71):
                    enumParam = enumParam71;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam72):
                    enumParam = enumParam72;
                case PreciousLoot(enumParam73):
                    enumParam = enumParam73;
                case Meta(enumParam74):
                    enumParam = enumParam74;
                case Perk(enumParam75):
                    enumParam = enumParam75;
                case Skin(enumParam76):
                    enumParam = enumParam76;
                case Head(enumParam77):
                    enumParam = enumParam77;
                case Aspect(enumParam78):
                    enumParam = enumParam78;
                case BossRushStatueUnlock(enumParam79):
                    enumParam = enumParam79;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        var value: Float = cast(item3._itemData.props.duration, Float) * 30.0;
        if (shieldFrames < value && !this.owner.cd.fastCheck.exists(1488977920)) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam80):
                        enumParam = enumParam80;
                    case Active(enumParam81):
                        enumParam = enumParam81;
                    case Talisman(enumParam82):
                        enumParam = enumParam82;
                    case BagItem(enumParam83):
                        enumParam = enumParam83;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam84):
                        enumParam = enumParam84;
                    case PreciousLoot(enumParam85):
                        enumParam = enumParam85;
                    case Meta(enumParam86):
                        enumParam = enumParam86;
                    case Perk(enumParam87):
                        enumParam = enumParam87;
                    case Skin(enumParam88):
                        enumParam = enumParam88;
                    case Head(enumParam89):
                        enumParam = enumParam89;
                    case Aspect(enumParam90):
                        enumParam = enumParam90;
                    case BossRushStatueUnlock(enumParam91):
                        enumParam = enumParam91;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            var inf: Rows.ItemRow2 = item4._itemData;
            this.addFrames(cast(inf.props.duration, Float) / cast(inf.props.effectCharge, Float));
        }
    }
}
