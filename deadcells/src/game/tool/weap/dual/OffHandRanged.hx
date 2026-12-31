// This file has been completely decompiled.
package tool.weap.dual;

import ui.HUD;
import tool.Cooldown.Weapon;
import en.Active;

class OffHandRanged extends tool.weap.BaseBow {
    public function new(owner: en.Hero, item: tool.InventItem) {
        super(owner, item);
    }

    public function getMainWeapon(): tool.Cooldown.Weapon {
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam39):
                    enumParam = enumParam39;
                case Active(enumParam40):
                    enumParam = enumParam40;
                case Talisman(enumParam41):
                    enumParam = enumParam41;
                case BagItem(enumParam42):
                    enumParam = enumParam42;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam43):
                    enumParam = enumParam43;
                case PreciousLoot(enumParam44):
                    enumParam = enumParam44;
                case Meta(enumParam45):
                    enumParam = enumParam45;
                case Perk(enumParam46):
                    enumParam = enumParam46;
                case Skin(enumParam47):
                    enumParam = enumParam47;
                case Head(enumParam48):
                    enumParam = enumParam48;
                case Aspect(enumParam49):
                    enumParam = enumParam49;
                case BossRushStatueUnlock(enumParam50):
                    enumParam = enumParam50;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var k: String = item._itemData.commonProps.item;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon != null && weapon.wInfos.item == k) {
                return weapon;
            }
        }
        return null;
    }

    public override function consumeAmmo(): Bool {
        var mainItem: tool.InventItem = this.getMainWeapon().item;
        if (mainItem == null) {
            return false;
        }
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var mainItemKind: tool.InventItemKind = mainItem.kind;
            switch (mainItemKind) {
                case Weapon(enumParam346):
                    enumParam = enumParam346;
                case Active(enumParam347):
                    enumParam = enumParam347;
                case Talisman(enumParam348):
                    enumParam = enumParam348;
                case BagItem(enumParam349):
                    enumParam = enumParam349;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam350):
                    enumParam = enumParam350;
                case PreciousLoot(enumParam351):
                    enumParam = enumParam351;
                case Meta(enumParam352):
                    enumParam = enumParam352;
                case Perk(enumParam353):
                    enumParam = enumParam353;
                case Skin(enumParam354):
                    enumParam = enumParam354;
                case Head(enumParam355):
                    enumParam = enumParam355;
                case Aspect(enumParam356):
                    enumParam = enumParam356;
                case BossRushStatueUnlock(enumParam357):
                    enumParam = enumParam357;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (mainItem._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var mainItemKind2: tool.InventItemKind;
                mainItemKind2 = mainItem.kind;
                switch (mainItemKind2) {
                    case Weapon(enumParam358):
                        enumParam = enumParam358;
                    case Active(enumParam359):
                        enumParam = enumParam359;
                    case Talisman(enumParam360):
                        enumParam = enumParam360;
                    case BagItem(enumParam361):
                        enumParam = enumParam361;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam362):
                        enumParam = enumParam362;
                    case PreciousLoot(enumParam363):
                        enumParam = enumParam363;
                    case Meta(enumParam364):
                        enumParam = enumParam364;
                    case Perk(enumParam365):
                        enumParam = enumParam365;
                    case Skin(enumParam366):
                        enumParam = enumParam366;
                    case Head(enumParam367):
                        enumParam = enumParam367;
                    case Aspect(enumParam368):
                        enumParam = enumParam368;
                    case BossRushStatueUnlock(enumParam369):
                        enumParam = enumParam369;
                }
                mainItem._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = mainItem._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return true;
        }
        if (mainItem.ammo <= 0) {
            return false;
        }
        var n: Int = mainItem.ammo - 1;
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            var mainItemKind3: tool.InventItemKind = mainItem.kind;
            switch (mainItemKind3) {
                case Weapon(enumParam370):
                    enumParam = enumParam370;
                case Active(enumParam371):
                    enumParam = enumParam371;
                case Talisman(enumParam372):
                    enumParam = enumParam372;
                case BagItem(enumParam373):
                    enumParam = enumParam373;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam374):
                    enumParam = enumParam374;
                case PreciousLoot(enumParam375):
                    enumParam = enumParam375;
                case Meta(enumParam376):
                    enumParam = enumParam376;
                case Perk(enumParam377):
                    enumParam = enumParam377;
                case Skin(enumParam378):
                    enumParam = enumParam378;
                case Head(enumParam379):
                    enumParam = enumParam379;
                case Aspect(enumParam380):
                    enumParam = enumParam380;
                case BossRushStatueUnlock(enumParam381):
                    enumParam = enumParam381;
            }
            flag3 = enumParam != null;
        }
        var flag4: Bool;
        if (flag3) {
            if (mainItem._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var mainItemKind4: tool.InventItemKind;
                mainItemKind4 = mainItem.kind;
                switch (mainItemKind4) {
                    case Weapon(enumParam382):
                        enumParam = enumParam382;
                    case Active(enumParam383):
                        enumParam = enumParam383;
                    case Talisman(enumParam384):
                        enumParam = enumParam384;
                    case BagItem(enumParam385):
                        enumParam = enumParam385;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam386):
                        enumParam = enumParam386;
                    case PreciousLoot(enumParam387):
                        enumParam = enumParam387;
                    case Meta(enumParam388):
                        enumParam = enumParam388;
                    case Perk(enumParam389):
                        enumParam = enumParam389;
                    case Skin(enumParam390):
                        enumParam = enumParam390;
                    case Head(enumParam391):
                        enumParam = enumParam391;
                    case Aspect(enumParam392):
                        enumParam = enumParam392;
                    case BossRushStatueUnlock(enumParam393):
                        enumParam = enumParam393;
                }
                mainItem._itemData = dataItem2.byId.get(enumParam);
            }
            flag4 = mainItem._itemData.commonProps.ammo != null;
        } else {
            flag4 = false;
        }
        var ammo: Int;
        if (flag4) {
            var maxAmmo: Int = mainItem.getMaxAmmo();
            var maxAmmo2: Int;
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = n;
        }
        @:bypassAccessor mainItem.ammo = ammo;
        var flag5: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag5 = false;
        } else {
            var mainItemKind5: tool.InventItemKind = mainItem.kind;
            switch (mainItemKind5) {
                case Weapon(enumParam394):
                    enumParam = enumParam394;
                case Active(enumParam395):
                    enumParam = enumParam395;
                case Talisman(enumParam396):
                    enumParam = enumParam396;
                case BagItem(enumParam397):
                    enumParam = enumParam397;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam398):
                    enumParam = enumParam398;
                case PreciousLoot(enumParam399):
                    enumParam = enumParam399;
                case Meta(enumParam400):
                    enumParam = enumParam400;
                case Perk(enumParam401):
                    enumParam = enumParam401;
                case Skin(enumParam402):
                    enumParam = enumParam402;
                case Head(enumParam403):
                    enumParam = enumParam403;
                case Aspect(enumParam404):
                    enumParam = enumParam404;
                case BossRushStatueUnlock(enumParam405):
                    enumParam = enumParam405;
            }
            flag5 = enumParam != null;
        }
        var flag6: Bool;
        if (flag5) {
            if (mainItem._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var mainItemKind6: tool.InventItemKind;
                mainItemKind6 = mainItem.kind;
                switch (mainItemKind6) {
                    case Weapon(enumParam406):
                        enumParam = enumParam406;
                    case Active(enumParam407):
                        enumParam = enumParam407;
                    case Talisman(enumParam408):
                        enumParam = enumParam408;
                    case BagItem(enumParam409):
                        enumParam = enumParam409;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam410):
                        enumParam = enumParam410;
                    case PreciousLoot(enumParam411):
                        enumParam = enumParam411;
                    case Meta(enumParam412):
                        enumParam = enumParam412;
                    case Perk(enumParam413):
                        enumParam = enumParam413;
                    case Skin(enumParam414):
                        enumParam = enumParam414;
                    case Head(enumParam415):
                        enumParam = enumParam415;
                    case Aspect(enumParam416):
                        enumParam = enumParam416;
                    case BossRushStatueUnlock(enumParam417):
                        enumParam = enumParam417;
                }
                mainItem._itemData = dataItem3.byId.get(enumParam);
            }
            flag6 = mainItem._itemData.commonProps.ammo != null;
        } else {
            flag6 = false;
        }
        var flag7: Bool;
        if (flag6) {
            if (mainItem._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var mainItemKind7: tool.InventItemKind;
                mainItemKind7 = mainItem.kind;
                switch (mainItemKind7) {
                    case Weapon(enumParam418):
                        enumParam = enumParam418;
                    case Active(enumParam419):
                        enumParam = enumParam419;
                    case Talisman(enumParam420):
                        enumParam = enumParam420;
                    case BagItem(enumParam421):
                        enumParam = enumParam421;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam422):
                        enumParam = enumParam422;
                    case PreciousLoot(enumParam423):
                        enumParam = enumParam423;
                    case Meta(enumParam424):
                        enumParam = enumParam424;
                    case Perk(enumParam425):
                        enumParam = enumParam425;
                    case Skin(enumParam426):
                        enumParam = enumParam426;
                    case Head(enumParam427):
                        enumParam = enumParam427;
                    case Aspect(enumParam428):
                        enumParam = enumParam428;
                    case BossRushStatueUnlock(enumParam429):
                        enumParam = enumParam429;
                }
                mainItem._itemData = dataItem4.byId.get(enumParam);
            }
            flag7 = cast(mainItem._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
        } else {
            flag7 = false;
        }
        if (flag7) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n2: Int = 1109393408 | (mainItem.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var flag8: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag8 = false;
            } else {
                var mainItemKind8: tool.InventItemKind;
                mainItemKind8 = mainItem.kind;
                switch (mainItemKind8) {
                    case Weapon(enumParam430):
                        enumParam = enumParam430;
                    case Active(enumParam431):
                        enumParam = enumParam431;
                    case Talisman(enumParam432):
                        enumParam = enumParam432;
                    case BagItem(enumParam433):
                        enumParam = enumParam433;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam434):
                        enumParam = enumParam434;
                    case PreciousLoot(enumParam435):
                        enumParam = enumParam435;
                    case Meta(enumParam436):
                        enumParam = enumParam436;
                    case Perk(enumParam437):
                        enumParam = enumParam437;
                    case Skin(enumParam438):
                        enumParam = enumParam438;
                    case Head(enumParam439):
                        enumParam = enumParam439;
                    case Aspect(enumParam440):
                        enumParam = enumParam440;
                    case BossRushStatueUnlock(enumParam441):
                        enumParam = enumParam441;
                }
                flag8 = enumParam != null;
            }
            var flag9: Bool;
            if (flag8) {
                if (mainItem._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var mainItemKind9: tool.InventItemKind;
                    mainItemKind9 = mainItem.kind;
                    switch (mainItemKind9) {
                        case Weapon(enumParam442):
                            enumParam = enumParam442;
                        case Active(enumParam443):
                            enumParam = enumParam443;
                        case Talisman(enumParam444):
                            enumParam = enumParam444;
                        case BagItem(enumParam445):
                            enumParam = enumParam445;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam446):
                            enumParam = enumParam446;
                        case PreciousLoot(enumParam447):
                            enumParam = enumParam447;
                        case Meta(enumParam448):
                            enumParam = enumParam448;
                        case Perk(enumParam449):
                            enumParam = enumParam449;
                        case Skin(enumParam450):
                            enumParam = enumParam450;
                        case Head(enumParam451):
                            enumParam = enumParam451;
                        case Aspect(enumParam452):
                            enumParam = enumParam452;
                        case BossRushStatueUnlock(enumParam453):
                            enumParam = enumParam453;
                    }
                    mainItem._itemData = dataItem5.byId.get(enumParam);
                }
                flag9 = mainItem._itemData.commonProps.ammo != null;
            } else {
                flag9 = false;
            }
            var flag10: Bool;
            if (flag9) {
                if (mainItem._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var mainItemKind10: tool.InventItemKind;
                    mainItemKind10 = mainItem.kind;
                    switch (mainItemKind10) {
                        case Weapon(enumParam454):
                            enumParam = enumParam454;
                        case Active(enumParam455):
                            enumParam = enumParam455;
                        case Talisman(enumParam456):
                            enumParam = enumParam456;
                        case BagItem(enumParam457):
                            enumParam = enumParam457;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam458):
                            enumParam = enumParam458;
                        case PreciousLoot(enumParam459):
                            enumParam = enumParam459;
                        case Meta(enumParam460):
                            enumParam = enumParam460;
                        case Perk(enumParam461):
                            enumParam = enumParam461;
                        case Skin(enumParam462):
                            enumParam = enumParam462;
                        case Head(enumParam463):
                            enumParam = enumParam463;
                        case Aspect(enumParam464):
                            enumParam = enumParam464;
                        case BossRushStatueUnlock(enumParam465):
                            enumParam = enumParam465;
                    }
                    mainItem._itemData = dataItem6.byId.get(enumParam);
                }
                flag10 = cast(mainItem._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag10 = false;
            }
            var ammoRecoveryStart: Float;
            if (flag10) {
                if (mainItem._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem7 = Data.item;
                    var mainItemKind11: tool.InventItemKind;
                    mainItemKind11 = mainItem.kind;
                    switch (mainItemKind11) {
                        case Weapon(enumParam466):
                            enumParam = enumParam466;
                        case Active(enumParam467):
                            enumParam = enumParam467;
                        case Talisman(enumParam468):
                            enumParam = enumParam468;
                        case BagItem(enumParam469):
                            enumParam = enumParam469;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam470):
                            enumParam = enumParam470;
                        case PreciousLoot(enumParam471):
                            enumParam = enumParam471;
                        case Meta(enumParam472):
                            enumParam = enumParam472;
                        case Perk(enumParam473):
                            enumParam = enumParam473;
                        case Skin(enumParam474):
                            enumParam = enumParam474;
                        case Head(enumParam475):
                            enumParam = enumParam475;
                        case Aspect(enumParam476):
                            enumParam = enumParam476;
                        case BossRushStatueUnlock(enumParam477):
                            enumParam = enumParam477;
                    }
                    mainItem._itemData = dataItem7.byId.get(enumParam);
                }
                ammoRecoveryStart = cast(mainItem._itemData.commonProps.ammoRecoveryStart, Float);
            } else {
                ammoRecoveryStart = 0.0;
            }
            ownerCd._setF(n2, ammoRecoveryStart * ownerCd2.baseFps, false);
        }
        this.updateAmmoHud();
        return true;
    }

    public override function updateAmmoHud(): Void {
        var mainItem: tool.InventItem = this.getMainWeapon().item;
        var flag: Bool;
        if (mainItem != null) {
            var flag2: Bool;
            var enumParam: String;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag2 = false;
            } else {
                var mainItemKind: tool.InventItemKind;
                mainItemKind = mainItem.kind;
                switch (mainItemKind) {
                    case Weapon(enumParam65):
                        enumParam = enumParam65;
                    case Active(enumParam66):
                        enumParam = enumParam66;
                    case Talisman(enumParam67):
                        enumParam = enumParam67;
                    case BagItem(enumParam68):
                        enumParam = enumParam68;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam69):
                        enumParam = enumParam69;
                    case PreciousLoot(enumParam70):
                        enumParam = enumParam70;
                    case Meta(enumParam71):
                        enumParam = enumParam71;
                    case Perk(enumParam72):
                        enumParam = enumParam72;
                    case Skin(enumParam73):
                        enumParam = enumParam73;
                    case Head(enumParam74):
                        enumParam = enumParam74;
                    case Aspect(enumParam75):
                        enumParam = enumParam75;
                    case BossRushStatueUnlock(enumParam76):
                        enumParam = enumParam76;
                }
                flag2 = enumParam != null;
            }
            var flag3: Bool;
            if (flag2) {
                if (mainItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var mainItemKind2: tool.InventItemKind;
                    mainItemKind2 = mainItem.kind;
                    switch (mainItemKind2) {
                        case Weapon(enumParam77):
                            enumParam = enumParam77;
                        case Active(enumParam78):
                            enumParam = enumParam78;
                        case Talisman(enumParam79):
                            enumParam = enumParam79;
                        case BagItem(enumParam80):
                            enumParam = enumParam80;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam81):
                            enumParam = enumParam81;
                        case PreciousLoot(enumParam82):
                            enumParam = enumParam82;
                        case Meta(enumParam83):
                            enumParam = enumParam83;
                        case Perk(enumParam84):
                            enumParam = enumParam84;
                        case Skin(enumParam85):
                            enumParam = enumParam85;
                        case Head(enumParam86):
                            enumParam = enumParam86;
                        case Aspect(enumParam87):
                            enumParam = enumParam87;
                        case BossRushStatueUnlock(enumParam88):
                            enumParam = enumParam88;
                    }
                    mainItem._itemData = dataItem.byId.get(enumParam);
                }
                flag3 = mainItem._itemData.commonProps.ammo != null;
            } else {
                flag3 = false;
            }
            flag = !flag3;
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        HUD.ME.updateAmmo(mainItem);
    }
}
