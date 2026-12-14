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
        var var8: String = "";
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam39):
                    var8 = enumParam39;
                case Active(enumParam40):
                    var8 = enumParam40;
                case Talisman(enumParam41):
                    var8 = enumParam41;
                case BagItem(enumParam42):
                    var8 = enumParam42;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam43):
                    var8 = enumParam43;
                case PreciousLoot(enumParam44):
                    var8 = enumParam44;
                case Meta(enumParam45):
                    var8 = enumParam45;
                case Perk(enumParam46):
                    var8 = enumParam46;
                case Skin(enumParam47):
                    var8 = enumParam47;
                case Head(enumParam48):
                    var8 = enumParam48;
                case Aspect(enumParam49):
                    var8 = enumParam49;
                case BossRushStatueUnlock(enumParam50):
                    var8 = enumParam50;
            }
            item2._itemData = dataItem.byId.get(var8);
        }
        var k: String = item2._itemData.commonProps.item;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon != null && weapon.wInfos.item == k) {
                return weapon;
            }
        }
        return null;
    }

    public override function consumeAmmo(): Bool {
        var var15: Bool;
        var var13: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind2: tool.InventItemKind;
        var var20: Bool;
        var var25: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind4: tool.InventItemKind;
        var var26: Bool;
        var var28: Int;
        var var27: Int;
        var var168: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind6: tool.InventItemKind;
        var var194: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind7: tool.InventItemKind;
        var var30: Bool;
        var var37: Bool;
        var mainItemKind8: tool.InventItemKind;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind9: tool.InventItemKind;
        var var38: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind10: tool.InventItemKind;
        var var39: Bool;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind11: tool.InventItemKind;
        var var326: Float;
        var cdInst: tool.Cooldown.CdInst;
        var mainItem: tool.InventItem = this.getMainWeapon().item;
        if (mainItem == null) {
            return false;
        }
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var15 = false;
        } else {
            var mainItemKind: tool.InventItemKind = mainItem.kind;
            switch (mainItemKind) {
                case Weapon(enumParam346):
                    var13 = enumParam346;
                case Active(enumParam347):
                    var13 = enumParam347;
                case Talisman(enumParam348):
                    var13 = enumParam348;
                case BagItem(enumParam349):
                    var13 = enumParam349;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam350):
                    var13 = enumParam350;
                case PreciousLoot(enumParam351):
                    var13 = enumParam351;
                case Meta(enumParam352):
                    var13 = enumParam352;
                case Perk(enumParam353):
                    var13 = enumParam353;
                case Skin(enumParam354):
                    var13 = enumParam354;
                case Head(enumParam355):
                    var13 = enumParam355;
                case Aspect(enumParam356):
                    var13 = enumParam356;
                case BossRushStatueUnlock(enumParam357):
                    var13 = enumParam357;
            }
            var15 = var13 != null;
        }
        if (var15) {
            if (mainItem._itemData == null) {
                dataItem = Data.item;
                mainItemKind2 = mainItem.kind;
                switch (mainItemKind2) {
                    case Weapon(enumParam358):
                        var13 = enumParam358;
                    case Active(enumParam359):
                        var13 = enumParam359;
                    case Talisman(enumParam360):
                        var13 = enumParam360;
                    case BagItem(enumParam361):
                        var13 = enumParam361;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam362):
                        var13 = enumParam362;
                    case PreciousLoot(enumParam363):
                        var13 = enumParam363;
                    case Meta(enumParam364):
                        var13 = enumParam364;
                    case Perk(enumParam365):
                        var13 = enumParam365;
                    case Skin(enumParam366):
                        var13 = enumParam366;
                    case Head(enumParam367):
                        var13 = enumParam367;
                    case Aspect(enumParam368):
                        var13 = enumParam368;
                    case BossRushStatueUnlock(enumParam369):
                        var13 = enumParam369;
                }
                mainItem._itemData = dataItem.byId.get(var13);
            }
            var20 = mainItem._itemData.commonProps.ammo != null;
        } else {
            var20 = false;
        }
        if (!var20) {
            return true;
        }
        if (mainItem.ammo <= 0) {
            return false;
        }
        var var87: Int = mainItem.ammo - 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var25 = false;
        } else {
            var mainItemKind3: tool.InventItemKind = mainItem.kind;
            switch (mainItemKind3) {
                case Weapon(enumParam370):
                    var13 = enumParam370;
                case Active(enumParam371):
                    var13 = enumParam371;
                case Talisman(enumParam372):
                    var13 = enumParam372;
                case BagItem(enumParam373):
                    var13 = enumParam373;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam374):
                    var13 = enumParam374;
                case PreciousLoot(enumParam375):
                    var13 = enumParam375;
                case Meta(enumParam376):
                    var13 = enumParam376;
                case Perk(enumParam377):
                    var13 = enumParam377;
                case Skin(enumParam378):
                    var13 = enumParam378;
                case Head(enumParam379):
                    var13 = enumParam379;
                case Aspect(enumParam380):
                    var13 = enumParam380;
                case BossRushStatueUnlock(enumParam381):
                    var13 = enumParam381;
            }
            var25 = var13 != null;
        }
        if (var25) {
            if (mainItem._itemData == null) {
                dataItem2 = Data.item;
                mainItemKind4 = mainItem.kind;
                switch (mainItemKind4) {
                    case Weapon(enumParam382):
                        var13 = enumParam382;
                    case Active(enumParam383):
                        var13 = enumParam383;
                    case Talisman(enumParam384):
                        var13 = enumParam384;
                    case BagItem(enumParam385):
                        var13 = enumParam385;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam386):
                        var13 = enumParam386;
                    case PreciousLoot(enumParam387):
                        var13 = enumParam387;
                    case Meta(enumParam388):
                        var13 = enumParam388;
                    case Perk(enumParam389):
                        var13 = enumParam389;
                    case Skin(enumParam390):
                        var13 = enumParam390;
                    case Head(enumParam391):
                        var13 = enumParam391;
                    case Aspect(enumParam392):
                        var13 = enumParam392;
                    case BossRushStatueUnlock(enumParam393):
                        var13 = enumParam393;
                }
                mainItem._itemData = dataItem2.byId.get(var13);
            }
            var26 = mainItem._itemData.commonProps.ammo != null;
        } else {
            var26 = false;
        }
        if (var26) {
            var maxAmmo: Int = mainItem.getMaxAmmo();
            if (var87 < 0) {
                var28 = 0;
            } else {
                if (maxAmmo < var87) {
                    var28 = maxAmmo;
                } else {
                    var28 = var87;
                }
            }
            var27 = var28;
        } else {
            var27 = var87;
        }
        mainItem.ammo = var27;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var168 = false;
        } else {
            var mainItemKind5: tool.InventItemKind = mainItem.kind;
            switch (mainItemKind5) {
                case Weapon(enumParam394):
                    var13 = enumParam394;
                case Active(enumParam395):
                    var13 = enumParam395;
                case Talisman(enumParam396):
                    var13 = enumParam396;
                case BagItem(enumParam397):
                    var13 = enumParam397;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam398):
                    var13 = enumParam398;
                case PreciousLoot(enumParam399):
                    var13 = enumParam399;
                case Meta(enumParam400):
                    var13 = enumParam400;
                case Perk(enumParam401):
                    var13 = enumParam401;
                case Skin(enumParam402):
                    var13 = enumParam402;
                case Head(enumParam403):
                    var13 = enumParam403;
                case Aspect(enumParam404):
                    var13 = enumParam404;
                case BossRushStatueUnlock(enumParam405):
                    var13 = enumParam405;
            }
            var168 = var13 != null;
        }
        if (var168) {
            if (mainItem._itemData == null) {
                dataItem3 = Data.item;
                mainItemKind6 = mainItem.kind;
                switch (mainItemKind6) {
                    case Weapon(enumParam406):
                        var13 = enumParam406;
                    case Active(enumParam407):
                        var13 = enumParam407;
                    case Talisman(enumParam408):
                        var13 = enumParam408;
                    case BagItem(enumParam409):
                        var13 = enumParam409;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam410):
                        var13 = enumParam410;
                    case PreciousLoot(enumParam411):
                        var13 = enumParam411;
                    case Meta(enumParam412):
                        var13 = enumParam412;
                    case Perk(enumParam413):
                        var13 = enumParam413;
                    case Skin(enumParam414):
                        var13 = enumParam414;
                    case Head(enumParam415):
                        var13 = enumParam415;
                    case Aspect(enumParam416):
                        var13 = enumParam416;
                    case BossRushStatueUnlock(enumParam417):
                        var13 = enumParam417;
                }
                mainItem._itemData = dataItem3.byId.get(var13);
            }
            var194 = mainItem._itemData.commonProps.ammo != null;
        } else {
            var194 = false;
        }
        if (var194) {
            if (mainItem._itemData == null) {
                dataItem4 = Data.item;
                mainItemKind7 = mainItem.kind;
                switch (mainItemKind7) {
                    case Weapon(enumParam418):
                        var13 = enumParam418;
                    case Active(enumParam419):
                        var13 = enumParam419;
                    case Talisman(enumParam420):
                        var13 = enumParam420;
                    case BagItem(enumParam421):
                        var13 = enumParam421;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam422):
                        var13 = enumParam422;
                    case PreciousLoot(enumParam423):
                        var13 = enumParam423;
                    case Meta(enumParam424):
                        var13 = enumParam424;
                    case Perk(enumParam425):
                        var13 = enumParam425;
                    case Skin(enumParam426):
                        var13 = enumParam426;
                    case Head(enumParam427):
                        var13 = enumParam427;
                    case Aspect(enumParam428):
                        var13 = enumParam428;
                    case BossRushStatueUnlock(enumParam429):
                        var13 = enumParam429;
                }
                mainItem._itemData = dataItem4.byId.get(var13);
            }
            var30 = cast(mainItem._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
        } else {
            var30 = false;
        }
        if (var30) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var222: Int = 1109393408 | (mainItem.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var37 = false;
            } else {
                mainItemKind8 = mainItem.kind;
                switch (mainItemKind8) {
                    case Weapon(enumParam430):
                        var13 = enumParam430;
                    case Active(enumParam431):
                        var13 = enumParam431;
                    case Talisman(enumParam432):
                        var13 = enumParam432;
                    case BagItem(enumParam433):
                        var13 = enumParam433;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam434):
                        var13 = enumParam434;
                    case PreciousLoot(enumParam435):
                        var13 = enumParam435;
                    case Meta(enumParam436):
                        var13 = enumParam436;
                    case Perk(enumParam437):
                        var13 = enumParam437;
                    case Skin(enumParam438):
                        var13 = enumParam438;
                    case Head(enumParam439):
                        var13 = enumParam439;
                    case Aspect(enumParam440):
                        var13 = enumParam440;
                    case BossRushStatueUnlock(enumParam441):
                        var13 = enumParam441;
                }
                var37 = var13 != null;
            }
            if (var37) {
                if (mainItem._itemData == null) {
                    dataItem5 = Data.item;
                    mainItemKind9 = mainItem.kind;
                    switch (mainItemKind9) {
                        case Weapon(enumParam442):
                            var13 = enumParam442;
                        case Active(enumParam443):
                            var13 = enumParam443;
                        case Talisman(enumParam444):
                            var13 = enumParam444;
                        case BagItem(enumParam445):
                            var13 = enumParam445;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam446):
                            var13 = enumParam446;
                        case PreciousLoot(enumParam447):
                            var13 = enumParam447;
                        case Meta(enumParam448):
                            var13 = enumParam448;
                        case Perk(enumParam449):
                            var13 = enumParam449;
                        case Skin(enumParam450):
                            var13 = enumParam450;
                        case Head(enumParam451):
                            var13 = enumParam451;
                        case Aspect(enumParam452):
                            var13 = enumParam452;
                        case BossRushStatueUnlock(enumParam453):
                            var13 = enumParam453;
                    }
                    mainItem._itemData = dataItem5.byId.get(var13);
                }
                var38 = mainItem._itemData.commonProps.ammo != null;
            } else {
                var38 = false;
            }
            if (var38) {
                if (mainItem._itemData == null) {
                    dataItem6 = Data.item;
                    mainItemKind10 = mainItem.kind;
                    switch (mainItemKind10) {
                        case Weapon(enumParam454):
                            var13 = enumParam454;
                        case Active(enumParam455):
                            var13 = enumParam455;
                        case Talisman(enumParam456):
                            var13 = enumParam456;
                        case BagItem(enumParam457):
                            var13 = enumParam457;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam458):
                            var13 = enumParam458;
                        case PreciousLoot(enumParam459):
                            var13 = enumParam459;
                        case Meta(enumParam460):
                            var13 = enumParam460;
                        case Perk(enumParam461):
                            var13 = enumParam461;
                        case Skin(enumParam462):
                            var13 = enumParam462;
                        case Head(enumParam463):
                            var13 = enumParam463;
                        case Aspect(enumParam464):
                            var13 = enumParam464;
                        case BossRushStatueUnlock(enumParam465):
                            var13 = enumParam465;
                    }
                    mainItem._itemData = dataItem6.byId.get(var13);
                }
                var39 = cast(mainItem._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                var39 = false;
            }
            if (var39) {
                if (mainItem._itemData == null) {
                    dataItem7 = Data.item;
                    mainItemKind11 = mainItem.kind;
                    switch (mainItemKind11) {
                        case Weapon(enumParam466):
                            var13 = enumParam466;
                        case Active(enumParam467):
                            var13 = enumParam467;
                        case Talisman(enumParam468):
                            var13 = enumParam468;
                        case BagItem(enumParam469):
                            var13 = enumParam469;
                        case __D_Passive:
                            var13 = null;
                        case Consumable(enumParam470):
                            var13 = enumParam470;
                        case PreciousLoot(enumParam471):
                            var13 = enumParam471;
                        case Meta(enumParam472):
                            var13 = enumParam472;
                        case Perk(enumParam473):
                            var13 = enumParam473;
                        case Skin(enumParam474):
                            var13 = enumParam474;
                        case Head(enumParam475):
                            var13 = enumParam475;
                        case Aspect(enumParam476):
                            var13 = enumParam476;
                        case BossRushStatueUnlock(enumParam477):
                            var13 = enumParam477;
                    }
                    mainItem._itemData = dataItem7.byId.get(var13);
                }
                var326 = cast(mainItem._itemData.commonProps.ammoRecoveryStart, Float);
            } else {
                var326 = 0.0;
            }
            var var331: Float = Math.ffloor(var326 * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(var222);
            if (get2 == null || var331 >= get2.frames || !false) {
                if (var331 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var331;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var222, var331);
                        ownerCd.fastCheck.set(var222, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
        this.updateAmmoHud();
        return true;
    }

    public override function updateAmmoHud(): Void {
        var var14: Bool;
        var mainItemKind: tool.InventItemKind;
        var var12: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var mainItemKind2: tool.InventItemKind;
        var var20: Bool;
        var var62: Bool;
        var mainItem: tool.InventItem = this.getMainWeapon().item;
        if (mainItem != null) {
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var14 = false;
            } else {
                mainItemKind = mainItem.kind;
                switch (mainItemKind) {
                    case Weapon(enumParam65):
                        var12 = enumParam65;
                    case Active(enumParam66):
                        var12 = enumParam66;
                    case Talisman(enumParam67):
                        var12 = enumParam67;
                    case BagItem(enumParam68):
                        var12 = enumParam68;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam69):
                        var12 = enumParam69;
                    case PreciousLoot(enumParam70):
                        var12 = enumParam70;
                    case Meta(enumParam71):
                        var12 = enumParam71;
                    case Perk(enumParam72):
                        var12 = enumParam72;
                    case Skin(enumParam73):
                        var12 = enumParam73;
                    case Head(enumParam74):
                        var12 = enumParam74;
                    case Aspect(enumParam75):
                        var12 = enumParam75;
                    case BossRushStatueUnlock(enumParam76):
                        var12 = enumParam76;
                }
                var14 = var12 != null;
            }
            if (var14) {
                if (mainItem._itemData == null) {
                    dataItem = Data.item;
                    mainItemKind2 = mainItem.kind;
                    switch (mainItemKind2) {
                        case Weapon(enumParam77):
                            var12 = enumParam77;
                        case Active(enumParam78):
                            var12 = enumParam78;
                        case Talisman(enumParam79):
                            var12 = enumParam79;
                        case BagItem(enumParam80):
                            var12 = enumParam80;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam81):
                            var12 = enumParam81;
                        case PreciousLoot(enumParam82):
                            var12 = enumParam82;
                        case Meta(enumParam83):
                            var12 = enumParam83;
                        case Perk(enumParam84):
                            var12 = enumParam84;
                        case Skin(enumParam85):
                            var12 = enumParam85;
                        case Head(enumParam86):
                            var12 = enumParam86;
                        case Aspect(enumParam87):
                            var12 = enumParam87;
                        case BossRushStatueUnlock(enumParam88):
                            var12 = enumParam88;
                    }
                    mainItem._itemData = dataItem.byId.get(var12);
                }
                var20 = mainItem._itemData.commonProps.ammo != null;
            } else {
                var20 = false;
            }
            var62 = !var20;
        } else {
            var62 = true;
        }
        if (var62) {
            return;
        }
        HUD.ME.updateAmmo(mainItem);
    }
}
