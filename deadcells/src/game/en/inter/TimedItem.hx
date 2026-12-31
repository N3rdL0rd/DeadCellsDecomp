// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;

class TimedItem extends en.Interactive {
    public static var __eclids: Array<Int> = [20707, 47977, 38538];

    @:s public var item: tool.InventItem;
    public var icon: Icon;
    public var floatCpt: Float;
    @:s public var limitS: Float;
    @:s public var frozenTime: Null<Float>;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, sec: Float) {
        var enumParam: String;
        var str: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var highActivationPriority: Bool;
        this.item = i;
        super(lvl, x, y);
        this.limitS = sec;
        this.floatCpt = 0.0;
        this.hei = 31.200000000000003;
        this.radius = 14.399999999999999;
        super.disableAllPhysics();
        this.xr = 0.5;
        this.yr = 1.0;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(var13):
                enumParam = var13;
                str = var13;
            case Active(var29):
                enumParam = var29;
                str = var29;
            case Talisman(var30):
                enumParam = var30;
                str = var30;
            case BagItem(var31):
                enumParam = var31;
                str = var31;
            case __D_Passive:
                str = null;
            case Consumable(var33):
                enumParam = var33;
                str = var33;
            case PreciousLoot(var34):
                enumParam = var34;
                str = var34;
            case Meta(var35):
                enumParam = var35;
                str = var35;
            case Perk(var36):
                enumParam = var36;
                str = var36;
            case Skin(var37):
                enumParam = var37;
                str = var37;
            case Head(var38):
                enumParam = var38;
                str = var38;
            case Aspect(var39):
                enumParam = var39;
                str = var39;
            case BossRushStatueUnlock(var40):
                enumParam = var40;
                str = var40;
        }
        if (str != null) {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam64):
                        enumParam = enumParam64;
                    case Active(enumParam65):
                        enumParam = enumParam65;
                    case Talisman(enumParam66):
                        enumParam = enumParam66;
                    case BagItem(enumParam67):
                        enumParam = enumParam67;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam68):
                        enumParam = enumParam68;
                    case PreciousLoot(enumParam69):
                        enumParam = enumParam69;
                    case Meta(enumParam70):
                        enumParam = enumParam70;
                    case Perk(enumParam71):
                        enumParam = enumParam71;
                    case Skin(enumParam72):
                        enumParam = enumParam72;
                    case Head(enumParam73):
                        enumParam = enumParam73;
                    case Aspect(enumParam74):
                        enumParam = enumParam74;
                    case BossRushStatueUnlock(enumParam75):
                        enumParam = enumParam75;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            highActivationPriority = cast(item._itemData.commonProps.highActivationPriority, Bool);
        } else {
            highActivationPriority = false;
        }
        if (highActivationPriority) {
            this.activationPriority = 10.0;
        } else {
            this.activationPriority = 1.0;
        }
        super.setAffectS(31, 99999.0);
    }

    public override function initGfx(): Void {
        var enumParam: String;
        super.initGfx();
        super.initSprite(Assets.gameElements, "steleWeapon", 0.5, cast 1, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        if (this.item != null) {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam52):
                    enumParam = enumParam52;
                case Active(enumParam53):
                    enumParam = enumParam53;
                case Talisman(enumParam54):
                    enumParam = enumParam54;
                case BagItem(enumParam55):
                    enumParam = enumParam55;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam56):
                    enumParam = enumParam56;
                case PreciousLoot(enumParam57):
                    enumParam = enumParam57;
                case Meta(enumParam58):
                    enumParam = enumParam58;
                case Perk(enumParam59):
                    enumParam = enumParam59;
                case Skin(enumParam60):
                    enumParam = enumParam60;
                case Head(enumParam61):
                    enumParam = enumParam61;
                case Aspect(enumParam62):
                    enumParam = enumParam62;
                case BossRushStatueUnlock(enumParam63):
                    enumParam = enumParam63;
            }
            this.icon = Icon.createItemIcon(enumParam, null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
        this.updateRender();
        super.setPermanentLightTip(Lang.t.untranslated(""), null, Direction.Up);
    }

    public function updateRender(): Void {
        if (this.icon != null) {
            var flag: Bool;
            if (this.visible) {
                var flag2: Bool;
                if (this.frozenTime == null) {
                    var value: Float;
                    value = this.limitS - this._level.game.data.gameTimeS;
                    flag2 = (value < 0.0 ? 0.0 : value) > 0.0;
                } else {
                    flag2 = true;
                }
                flag = flag2 && this.item != null;
            } else {
                flag = false;
            }
            this.icon.set_visible(flag);
        }
        var flag3: Bool;
        if (this.frozenTime == null) {
            var value2: Float = this.limitS - this._level.game.data.gameTimeS;
            flag3 = (value2 < 0.0 ? 0.0 : value2) > 0.0;
        } else {
            flag3 = true;
        }
        var dpRoomMain: Int = (flag3 && this.item != null ? Const.DP_ROOM_MAIN : Const.DP_ROOM_BACK);
        this.setDepth(dpRoomMain);
        var flag4: Bool;
        if (this.frozenTime == null) {
            var value3: Float = this.limitS - this._level.game.data.gameTimeS;
            flag4 = (value3 < 0.0 ? 0.0 : value3) > 0.0;
        } else {
            flag4 = true;
        }
        if (!flag4 || this.item == null) {
            this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function minimapTracking(): Void {
        var flag: Bool;
        var onlyName: String;
        var item3: h2d.Tile;
        var str: String;
        super.minimapTracking();
        if (this.frozenTime == null) {
            var value: Float = this.limitS - this._level.game.data.gameTimeS;
            flag = (value < 0.0 ? 0.0 : value) > 0.0;
        } else {
            flag = true;
        }
        if (flag && this.item != null) {
            var minimap: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var17):
                    onlyName = var17;
                    item3 = Assets.getItem(var17);
                case Active(var49):
                    onlyName = var49;
                    item3 = Assets.getItem(var49);
                case Talisman(var51):
                    onlyName = var51;
                    item3 = Assets.getItem(var51);
                case BagItem(var53):
                    onlyName = var53;
                    item3 = Assets.getItem(var53);
                case __D_Passive:
                    item3 = null;
                case Consumable(var56):
                    onlyName = var56;
                    item3 = Assets.getItem(var56);
                case PreciousLoot(var58):
                    onlyName = var58;
                    item3 = Assets.getItem(var58);
                case Meta(var60):
                    onlyName = var60;
                    item3 = Assets.getItem(var60);
                case Perk(var62):
                    onlyName = var62;
                    item3 = Assets.getItem(var62);
                case Skin(var64):
                    onlyName = var64;
                    item3 = Assets.getItem(var64);
                case Head(var66):
                    onlyName = var66;
                    item3 = Assets.getItem(var66);
                case Aspect(var68):
                    onlyName = var68;
                    item3 = Assets.getItem(var68);
                case BossRushStatueUnlock(var70):
                    onlyName = var70;
                    item3 = Assets.getItem(var70);
            }
            var item: tool.InventItem = this.item;
            var rtNeutral: Bool = false;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case Active(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    onlyName = "";
                    str = "";
                case Consumable(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case Meta(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case Perk(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case Skin(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case Head(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    onlyName = item.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (item.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (onlyName : LocaleString).add(rtSuffix);
            }
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam194):
                    onlyName = enumParam194;
                case Active(enumParam195):
                    onlyName = enumParam195;
                case Talisman(enumParam196):
                    onlyName = enumParam196;
                case BagItem(enumParam197):
                    onlyName = enumParam197;
                case __D_Passive:
                    onlyName = null;
                case Consumable(enumParam198):
                    onlyName = enumParam198;
                case PreciousLoot(enumParam199):
                    onlyName = enumParam199;
                case Meta(enumParam200):
                    onlyName = enumParam200;
                case Perk(enumParam201):
                    onlyName = enumParam201;
                case Skin(enumParam202):
                    onlyName = enumParam202;
                case Head(enumParam203):
                    onlyName = enumParam203;
                case Aspect(enumParam204):
                    onlyName = enumParam204;
                case BossRushStatueUnlock(enumParam205):
                    onlyName = enumParam205;
            }
            minimap.track(this, null, null, null, null, item3, str, onlyName);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.item == null && this.frozenTime != null) {
            return;
        }
        var flag: Bool;
        if (this.frozenTime == null) {
            var value: Float = this.limitS - this._level.game.data.gameTimeS;
            flag = (value < 0.0 ? 0.0 : value) > 0.0;
        } else {
            flag = true;
        }
        if (flag && this.item != null) {
            var e: Tooltip = super.createLargeTip(null);
            e.newItem(this.item, null, (this.item != null && this.item.canBeSold(null) && !this._level.game.isScoring() ? this.item.getSellValue(null) : null));
        } else {
            var e1: LightTip = super.createLightTip(null);
            e1.setDelayS(1.0);
            e1.addActivate(GetText.inlineL113(Lang.t, "Examiner", null), null, null);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (this.item == null && this.frozenTime != null) {
            return false;
        }
        var flag: Bool;
        if (super.canBeActivated(by)) {
            flag = by._level != null && (by._level == null ? null : by._level.map) != null && ((by._level == null ? null : by._level.map).hasColl(by.cx, by.cy + 1) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0 || !by.ignoreSlopes && Math.abs(by.dy) < 0.1 && ({ var slopeMap: LevelMap = (by._level == null ? null : by._level.map); var slopeX: Int = by.cx; var slopeY: Int = by.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        var flag2: Bool;
        var n: Null<Int>;
        var by2: Entity;
        var hasColl: Bool;
        if (flag) {
            flag2 = false;
            n = null;
            by2 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                hasColl = false;
            } else {
                var levelMap: LevelMap;
                levelMap = (by._level == null ? null : by._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            }
        } else {
            return false;
        }
        var flag3: Bool;
        if (hasColl) {
            flag3 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
        } else {
            var n2: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var n3: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var n4: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var n5: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (n != null) {
                var n6: Int;
                n6 = n2;
                var n7: Int;
                n7 = n3;
                var n8: Int;
                n8 = n4;
                var n9: Int;
                n9 = n5;
                var levelMap2: LevelMap;
                levelMap2 = (by._level == null ? null : by._level.map);
                var levelMap3: LevelMap;
                var flag4: Bool;
                if ((n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) && (!(levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0))) {
                    flag4 = true;
                } else {
                    if (flag2) {
                        levelMap3 = (by._level == null ? null : by._level.map);
                        if ((n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0)) {
                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                flag4 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                            } else {
                                flag4 = true;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = false;
                    }
                }
                var flag5: Bool;
                if (!flag4) {
                    var levelMap4: LevelMap;
                    levelMap4 = (by._level == null ? null : by._level.map);
                    var n10: Int;
                    n10 = cast(n, Int);
                    var n11: Int;
                    n11 = n2 + n3 * levelMap4.wid;
                    if (n11 >= levelMap4.fastSpots.length) {
                        flag5 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap4.fastSpots[n11];
                        if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (flag5) {
                    var levelMap5: LevelMap;
                    levelMap5 = (by._level == null ? null : by._level.map);
                    var levelMap6: LevelMap;
                    var flag7: Bool;
                    if ((n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) && (!(levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0))) {
                        flag7 = true;
                    } else {
                        if (flag2) {
                            levelMap6 = (by._level == null ? null : by._level.map);
                            if ((n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0)) {
                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                    flag7 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                } else {
                                    flag7 = true;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = false;
                        }
                    }
                    var flag8: Bool;
                    if (!flag7) {
                        var levelMap7: LevelMap;
                        levelMap7 = (by._level == null ? null : by._level.map);
                        var n12: Int;
                        n12 = cast(n, Int);
                        var n13: Int;
                        n13 = n4 + n5 * levelMap7.wid;
                        if (n13 >= levelMap7.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot2: SpotFlags;
                            fastSpot2 = levelMap7.fastSpots[n13];
                            if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                        }
                    } else {
                        flag8 = true;
                    }
                    flag6 = !flag8;
                } else {
                    flag6 = true;
                }
                if (flag6) {
                    flag3 = false;
                } else {
                    var n14: Int;
                    n14 = n5 - n3;
                    var n15: Int;
                    n15 = n4 - n2;
                    var n16: Int;
                    n16 = (n14 < 0 ? -n14 : n14);
                    var n17: Int;
                    n17 = (n15 < 0 ? -n15 : n15);
                    var flag9: Bool;
                    flag9 = n16 > n17;
                    if (flag9) {
                        n6 = n3;
                        n7 = n2;
                        n8 = n5;
                        n9 = n4;
                    }
                    if (n8 < n6) {
                        var n18: Int;
                        n18 = n6;
                        n6 = n8;
                        n8 = n18;
                        var n19: Int;
                        n19 = n7;
                        n7 = n9;
                        n9 = n19;
                    }
                    var n20: Int;
                    n20 = n8 - n6;
                    var n21: Int;
                    n21 = n9 - n7;
                    var n22: Int;
                    var n23: Int = (n21 < 0 ? -n21 : n21);
                    n22 = Math.floor(n23);
                    var n24: Int;
                    n24 = Math.floor(n20 / 2.0);
                    var n25: Int;
                    n25 = n7;
                    var n26: Int;
                    n26 = (n7 < n9 ? 1 : -1);
                    var flag10: Bool;
                    flag10 = true;
                    if (flag9) {
                        var n27: Int;
                        n27 = n8 + 1;
                        for (i in n6...n27) {
                            var levelMap8: LevelMap;
                            levelMap8 = (by2._level == null ? null : by2._level.map);
                            var levelMap9: LevelMap;
                            var flag11: Bool;
                            if (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                var flag12: Bool;
                                if (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                    var wid2: Int;
                                    wid2 = levelMap8.wid;
                                    flag12 = levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0;
                                } else {
                                    flag12 = true;
                                }
                                if (flag12) {
                                    var wid3: Int;
                                    wid3 = levelMap8.wid;
                                    if (levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                        if (flag2) {
                                            levelMap9 = (by2._level == null ? null : by2._level.map);
                                            if ((n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    flag11 = ({ var probeY: Int = i - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                } else {
                                    flag11 = true;
                                }
                            } else {
                                if (flag2) {
                                    levelMap9 = (by2._level == null ? null : by2._level.map);
                                    if ((n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0)) {
                                        if (levelMap9.hasColl(n25, i + 1)) {
                                            flag11 = ({ var probeY: Int = i - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; });
                                        } else {
                                            flag11 = true;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            }
                            var flag13: Bool;
                            if (!flag11) {
                                var levelMap10: LevelMap;
                                levelMap10 = (by2._level == null ? null : by2._level.map);
                                var n28: Int;
                                n28 = cast(n, Int);
                                var wid4: Int;
                                wid4 = levelMap10.wid;
                                var n29: Int;
                                n29 = n25 + i * levelMap10.wid;
                                if (n29 >= levelMap10.fastSpots.length) {
                                    flag13 = false;
                                } else {
                                    var fastSpot3: SpotFlags;
                                    fastSpot3 = levelMap10.fastSpots[n29];
                                    if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag13 = true; } else { flag13 = false; }
                                }
                            } else {
                                flag13 = true;
                            }
                            if (!flag13) {
                                flag10 = false;
                                break;
                            }
                            var n30: Int;
                            n30 = n24 - n22;
                            n24 = n30;
                            if (n30 < 0) {
                                n25 += n26;
                                n24 += n20;
                            }
                        }
                    } else {
                        var n31: Int;
                        n31 = n8 + 1;
                        for (i2 in n6...n31) {
                            var levelMap11: LevelMap;
                            levelMap11 = (by2._level == null ? null : by2._level.map);
                            var levelMap12: LevelMap;
                            var flag14: Bool;
                            if (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                var flag15: Bool;
                                if (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                    var wid5: Int;
                                    wid5 = levelMap11.wid;
                                    flag15 = levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0;
                                } else {
                                    flag15 = true;
                                }
                                if (flag15) {
                                    var wid6: Int;
                                    wid6 = levelMap11.wid;
                                    if (levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                        if (flag2) {
                                            levelMap12 = (by2._level == null ? null : by2._level.map);
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) && (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    flag14 = ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag14 = true;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                } else {
                                    flag14 = true;
                                }
                            } else {
                                if (flag2) {
                                    levelMap12 = (by2._level == null ? null : by2._level.map);
                                    if ((i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) && (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0)) {
                                        if (levelMap12.hasColl(i2, n25 + 1)) {
                                            flag14 = ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                        } else {
                                            flag14 = true;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = false;
                                }
                            }
                            var flag16: Bool;
                            if (!flag14) {
                                var levelMap13: LevelMap;
                                levelMap13 = (by2._level == null ? null : by2._level.map);
                                var n32: Int;
                                n32 = cast(n, Int);
                                var wid7: Int;
                                wid7 = levelMap13.wid;
                                var n33: Int;
                                n33 = i2 + n25 * levelMap13.wid;
                                if (n33 >= levelMap13.fastSpots.length) {
                                    flag16 = false;
                                } else {
                                    var fastSpot4: SpotFlags;
                                    fastSpot4 = levelMap13.fastSpots[n33];
                                    if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag16 = true; } else { flag16 = false; }
                                }
                            } else {
                                flag16 = true;
                            }
                            if (!flag16) {
                                flag10 = false;
                                break;
                            }
                            var n34: Int;
                            n34 = n24 - n22;
                            n24 = n34;
                            if (n34 < 0) {
                                n25 += n26;
                                n24 += n20;
                            }
                        }
                    }
                    flag3 = flag10;
                }
            } else {
                var n35: Int;
                n35 = n2;
                var n36: Int;
                n36 = n3;
                var n37: Int;
                n37 = n4;
                var n38: Int;
                n38 = n5;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                if (flag2) {
                    isPositionEmptyWithoutOneWay = by.isPositionEmptyWithoutOneWay;
                } else {
                    isPositionEmptyWithoutOneWay = by.isPositionEmpty;
                }
                if (isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5)) {
                    var n39: Int;
                    n39 = n5 - n3;
                    var n40: Int;
                    n40 = n4 - n2;
                    var n41: Int;
                    n41 = (n39 < 0 ? -n39 : n39);
                    var n42: Int;
                    n42 = (n40 < 0 ? -n40 : n40);
                    var flag17: Bool;
                    flag17 = n41 > n42;
                    if (flag17) {
                        n35 = n3;
                        n36 = n2;
                        n37 = n5;
                        n38 = n4;
                    }
                    if (n37 < n35) {
                        var n43: Int;
                        n43 = n35;
                        n35 = n37;
                        n37 = n43;
                        var n44: Int;
                        n44 = n36;
                        n36 = n38;
                        n38 = n44;
                    }
                    var n45: Int;
                    n45 = n37 - n35;
                    var n46: Int;
                    n46 = n38 - n36;
                    var n47: Int;
                    var n48: Int = (n46 < 0 ? -n46 : n46);
                    n47 = Math.floor(n48);
                    var n49: Int;
                    n49 = Math.floor(n45 / 2.0);
                    var n50: Int;
                    n50 = n36;
                    var n51: Int;
                    n51 = (n36 < n38 ? 1 : -1);
                    var flag18: Bool;
                    flag18 = true;
                    if (flag17) {
                        var n52: Int;
                        n52 = n37 + 1;
                        for (i3 in n35...n52) {
                            if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                                flag18 = false;
                                break;
                            }
                            var n53: Int;
                            n53 = n49 - n47;
                            n49 = n53;
                            if (n53 < 0) {
                                n50 += n51;
                                n49 += n45;
                            }
                        }
                    } else {
                        var n54: Int;
                        n54 = n37 + 1;
                        for (i4 in n35...n54) {
                            if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                                flag18 = false;
                                break;
                            }
                            var n55: Int;
                            n55 = n49 - n47;
                            n49 = n55;
                            if (n55 < 0) {
                                n50 += n51;
                                n49 += n45;
                            }
                        }
                    }
                    flag3 = flag18;
                } else {
                    flag3 = false;
                }
            }
        }
        var levelMap14: LevelMap;
        if (!flag3) {
            levelMap14 = (this._level == null ? null : this._level.map);
        } else {
            return true;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        var collision: Int;
        if (cx3 >= 0 && cx3 < levelMap14.wid && cy3 >= 0 && cy3 < levelMap14.hei) {
            collision = levelMap14.collisions[cx3 + cy3 * levelMap14.wid];
        } else {
            return true;
        }
        return collision & 1 != 0;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
    var flag: Bool;
    super.onActivate(by, lp);
    if (this.frozenTime == null) {
        var value: Float = this.limitS - this._level.game.data.gameTimeS;
        flag = (value < 0.0 ? 0.0 : value) > 0.0;
    } else {
        flag = true;
    }
    if (!(flag && this.item != null)) {
        var inlineL113: String = GetText.inlineL113(Lang.t, "Ce qui se trouvait sur cet autel a disparu il y a ::t::...", { _t: Lang.ftime(this._level.game.data.gameTimeS - this.limitS, true, null) });
        if (by.life > 0 && !by.destroyed) {
            by.say(inlineL113, null, null, null);
            if (by.lastSay != null) {
                var byCd: tool.Cooldown = by.cd;
                var byCd2: tool.Cooldown = by.cd;
                var get2: tool.Cooldown.ToolCdInst = by.cd.fastCheck.get(226492416);
                var frames: Float;
                if (get2 == null) {
                    frames = 0.0;
                } else {
                    frames = get2.frames;
                }
                byCd._setF(226492416, frames / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
        return;
    }
    if (lp) {
        if (this.item != null && this.item.canBeSold(null) && !this._level.game.isScoring()) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
            this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
            var _createMoney: ((Int) -> Void);
            _createMoney = (this_) -> {
                var e: en.Loot = en.Loot.create(LootType.MoneyGem(this_), this._level, this.cx, this.cy);
                e.allocateTo(by);
                e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
                e.dy = -(0.2 + Math.random() * 0.39999999999999997);
                return;
            };
            var v: Int = this.item.getSellValue(null);
            var stacks: Int = (v < 6 ? v : 6);
            var value2: Float = v / stacks;
            var stack: Int = Const.getIdealMobTier(Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))));
            while (v > 0) {
                _createMoney(v < stack ? v : stack);
                v -= stack;
                if (v <= 0) {
                    break;
                }
            }
            by.onItemRecycling(this.item);
            super.destroy();
        } else {
            super.popError(GetText.inlineL113(Lang.t, "Impossible de vendre cet objet.", null), null);
        }
    } else {
        if (!this.item.isUsefulFor(by)) {
            super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
        } else {
            by.pickItem(this, this.item, function(ok: Bool) {
                if (ok) {
                    this.removeAllAffects(31);
                    this.item = null;
                    var arg0Icon: Icon = this.icon;
                    if (arg0Icon != null && arg0Icon.parent != null) {
                        arg0Icon.parent.removeChild(arg0Icon);
                    }
                    this.icon = null;
                    this.updateRender();
                }
            });
        }
    }
}

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.isOutOfGame) {
            if (this.icon != null) {
                this.icon.set_visible(false);
            }
        } else {
            this.updateRender();
        }
    }

    public override function postUpdate(): Void {
        var enumParam: String;
        var item2: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag: Bool;
        var icon3: Icon;
        var y: Float;
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.x = this.spr.x;
            icon2.y = this.spr.y - 38.0;
            var flag2: Bool;
            if (this.frozenTime == null) {
                var value: Float;
                value = this.limitS - this._level.game.data.gameTimeS;
                flag2 = (value < 0.0 ? 0.0 : value) > 0.0;
            } else {
                flag2 = true;
            }
            if (flag2 && this.item != null && this.item != null) {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam102):
                            enumParam = enumParam102;
                        case Active(enumParam103):
                            enumParam = enumParam103;
                        case Talisman(enumParam104):
                            enumParam = enumParam104;
                        case BagItem(enumParam105):
                            enumParam = enumParam105;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam106):
                            enumParam = enumParam106;
                        case PreciousLoot(enumParam107):
                            enumParam = enumParam107;
                        case Meta(enumParam108):
                            enumParam = enumParam108;
                        case Perk(enumParam109):
                            enumParam = enumParam109;
                        case Skin(enumParam110):
                            enumParam = enumParam110;
                        case Head(enumParam111):
                            enumParam = enumParam111;
                        case Aspect(enumParam112):
                            enumParam = enumParam112;
                        case BossRushStatueUnlock(enumParam113):
                            enumParam = enumParam113;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                if (item3._itemData != null) {
                    item2 = this.item;
                    if (item2._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item2.kind;
                        switch (kind3) {
                            case Weapon(enumParam114):
                                enumParam = enumParam114;
                            case Active(enumParam115):
                                enumParam = enumParam115;
                            case Talisman(enumParam116):
                                enumParam = enumParam116;
                            case BagItem(enumParam117):
                                enumParam = enumParam117;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam118):
                                enumParam = enumParam118;
                            case PreciousLoot(enumParam119):
                                enumParam = enumParam119;
                            case Meta(enumParam120):
                                enumParam = enumParam120;
                            case Perk(enumParam121):
                                enumParam = enumParam121;
                            case Skin(enumParam122):
                                enumParam = enumParam122;
                            case Head(enumParam123):
                                enumParam = enumParam123;
                            case Aspect(enumParam124):
                                enumParam = enumParam124;
                            case BossRushStatueUnlock(enumParam125):
                                enumParam = enumParam125;
                        }
                        item2._itemData = dataItem2.byId.get(enumParam);
                    }
                    flag = item2._itemData.commonProps.disableFloatAnim != true;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
                icon3 = this.icon;
                y = icon3.y + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
                icon3.y = y;
                this.floatCpt += super.get_tmod();
            }
            var icon4: Icon = this.icon;
            icon4.scaleX = this.spr.scaleX;
            var icon5: Icon = this.icon;
            icon5.scaleY = this.spr.scaleY;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var canRecycle: Bool;
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            canRecycle = this._level.game.data.cgData.numRecycling > 0;
        } else {
            var user: User = (this._level == null ? null : this._level.game.user);
            canRecycle = user.itemMeta.canRecycle();
        }
        this.needsLongPress = canRecycle;
        this.permanentLT.offY = -10.0 * this._level.scroller.scaleY;
        var flag: Bool;
        if (this.frozenTime == null) {
            var value: Float = this.limitS - this._level.game.data.gameTimeS;
            flag = (value < 0.0 ? 0.0 : value) > 0.0;
        } else {
            flag = true;
        }
        if (flag && this.item != null && this.frozenTime == null) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    if (e == null) {
                        value3 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var value4: Float;
                        value4 = cx2 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var value5: Float;
                        value5 = value4 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var value6: Float;
                        value6 = cy3 + this.yr;
                        var hei: Float;
                        hei = this.hei;
                        var value7: Float;
                        value7 = value6 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var value8: Float;
                        value8 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var value9: Float;
                        value9 = value8 - 0.020833333333333332 * e.hei;
                        value3 = value5 * value5 + (value7 - value9) * (value7 - value9);
                    }
                    value2 = Math.sqrt(value3);
                }
                var tr0Var397_2: Bool;
                if (value2 <= 5.0) {
                    var flag2: Bool;
                    var tr0Var165: LevelMap;
                    var tr0Var27: LevelMap;
                    var tr0Var251: LevelMap;
                    var tr0Var267: LevelMap;
                    var tr0Var40: LevelMap;
                    var tr0Var358: LevelMap;
                    var tr0Var390: Int;
                    var tr0Var651: Int;
                    var tr0RtFlag0:Bool = false;
                    var tr0RtLimit0:Null<Int> = null;
                    var tr0RtOwner0:Entity = this;
                    var tr0Var24: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0Var22: LevelMap = (this._level == null ? null : this._level.map);
                        var tr0HCx: Int = e.cx;
                        var tr0HCy: Int = e.cy;
                        tr0Var24 = tr0Var22.hasColl(tr0HCx, tr0HCy);
                    } else {
                        tr0Var24 = false;
                    }
                    if (tr0Var24) {
                        tr0Var397_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0RtLimit0 != null) {
                            var tr0Var163: Int = tr0Var132;
                            var tr0Var34: Int = tr0Var140;
                            var tr0Var35: Int = tr0Var149;
                            var tr0Var36: Int = tr0Var162;
                            if ((this : Entity)._level == null) {
                                tr0Var165 = null;
                            } else {
                                tr0Var165 = (this : Entity)._level.map;
                            }
                            var tr0Var42: Bool;
                            if (!(tr0Var132 >= 0 && tr0Var132 < tr0Var165.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var165.hei) || tr0Var165.hasColl(tr0Var132, tr0Var140) && tr0Var165.collisions[tr0Var132 + tr0Var140 * tr0Var165.wid] & 4 == 0) {
                                if (tr0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var27 = null;
                                    } else {
                                        tr0Var27 = (this : Entity)._level.map;
                                    }
                                    if (tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var27.hei) {
                                        if (tr0Var27.collisions[tr0Var132 + tr0Var140 * tr0Var27.wid] & 8 != 0) {
                                            if (tr0Var27.hasColl(tr0Var132, tr0Var140 + 1)) {
                                                var tr0RtIndex = tr0Var140 - 1;
                                                tr0Var42 = tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var27.hei && tr0Var27.collisions[tr0Var132 + (tr0RtIndex) * tr0Var27.wid] & 512 != 0;
                                            } else {
                                                tr0Var42 = true;
                                            }
                                        } else {
                                            tr0Var42 = false;
                                        }
                                    } else {
                                        tr0Var42 = false;
                                    }
                                } else {
                                    tr0Var42 = false;
                                }
                            } else {
                                tr0Var42 = true;
                            }
                            var tr0Var45: Bool;
                            if (!tr0Var42) {
                                if ((this : Entity)._level == null) {
                                    tr0Var251 = null;
                                } else {
                                    tr0Var251 = (this : Entity)._level.map;
                                }
                                var tr0Var253: Int = cast(tr0RtLimit0, Int);
                                var tr0Var256: Int = tr0Var132 + tr0Var140 * tr0Var251.wid;
                                if (tr0Var256 >= tr0Var251.fastSpots.length) {
                                    tr0Var45 = false;
                                } else {
                                    var tr0Var46: SpotFlags = tr0Var251.fastSpots[tr0Var256];
                                    if (tr0Var46 != null && (tr0Var253 > 31 ? tr0Var46.high : tr0Var46.low) & 1 << tr0Var253 != 0) { tr0Var45 = true; } else { tr0Var45 = false; }
                                }
                            } else {
                                tr0Var45 = true;
                            }
                            var tr0Var377: Bool;
                            if (tr0Var45) {
                                if ((this : Entity)._level == null) {
                                    tr0Var267 = null;
                                } else {
                                    tr0Var267 = (this : Entity)._level.map;
                                }
                                var tr0Var49: Bool;
                                if (!(tr0Var149 >= 0 && tr0Var149 < tr0Var267.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var267.hei) || tr0Var267.hasColl(tr0Var149, tr0Var162) && tr0Var267.collisions[tr0Var149 + tr0Var162 * tr0Var267.wid] & 4 == 0) {
                                    if (tr0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0Var40 = null;
                                        } else {
                                            tr0Var40 = (this : Entity)._level.map;
                                        }
                                        if (tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var40.hei) {
                                            if (tr0Var40.collisions[tr0Var149 + tr0Var162 * tr0Var40.wid] & 8 != 0) {
                                                if (tr0Var40.hasColl(tr0Var149, tr0Var162 + 1)) {
                                                    var tr0RtIndex = tr0Var162 - 1;
                                                    tr0Var49 = tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var40.hei && tr0Var40.collisions[tr0Var149 + (tr0RtIndex) * tr0Var40.wid] & 512 != 0;
                                                } else {
                                                    tr0Var49 = true;
                                                }
                                            } else {
                                                tr0Var49 = false;
                                            }
                                        } else {
                                            tr0Var49 = false;
                                        }
                                    } else {
                                        tr0Var49 = false;
                                    }
                                } else {
                                    tr0Var49 = true;
                                }
                                var tr0Var50: Bool;
                                if (!tr0Var49) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var358 = null;
                                    } else {
                                        tr0Var358 = (this : Entity)._level.map;
                                    }
                                    var tr0Var360: Int = cast(tr0RtLimit0, Int);
                                    var tr0Var363: Int = tr0Var149 + tr0Var162 * tr0Var358.wid;
                                    if (tr0Var363 >= tr0Var358.fastSpots.length) {
                                        tr0Var50 = false;
                                    } else {
                                        var tr0Var368: SpotFlags = tr0Var358.fastSpots[tr0Var363];
                                        if (tr0Var368 != null && (tr0Var360 > 31 ? tr0Var368.high : tr0Var368.low) & 1 << tr0Var360 != 0) { tr0Var50 = true; } else { tr0Var50 = false; }
                                    }
                                } else {
                                    tr0Var50 = true;
                                }
                                tr0Var377 = !tr0Var50;
                            } else {
                                tr0Var377 = true;
                            }
                            if (tr0Var377) {
                                tr0Var397_2 = false;
                            } else {
                                var tr0Var380: Int = tr0Var162 - tr0Var140;
                                var tr0Var381: Int = tr0Var149 - tr0Var132;
                                var tr0Var383: Int = (tr0Var380 < 0 ? -tr0Var380 : tr0Var380);
                                var tr0Var385: Int = (tr0Var381 < 0 ? -tr0Var381 : tr0Var381);
                                var tr0Var386: Bool = tr0Var383 > tr0Var385;
                                if (tr0Var386) {
                                    tr0Var163 = tr0Var140;
                                    tr0Var34 = tr0Var132;
                                    tr0Var35 = tr0Var162;
                                    tr0Var36 = tr0Var149;
                                }
                                if (tr0Var35 < tr0Var163) {
                                    var tr0Var387: Int = tr0Var163;
                                    tr0Var163 = tr0Var35;
                                    tr0Var35 = tr0Var387;
                                    var tr0Var388: Int = tr0Var34;
                                    tr0Var34 = tr0Var36;
                                    tr0Var36 = tr0Var388;
                                }
                                var tr0Var389: Int = tr0Var35 - tr0Var163;
                                var tr0Var390: Int = tr0Var36 - tr0Var34;
                                var tr0Var392T: Int = (tr0Var390 < 0 ? -tr0Var390 : tr0Var390);
                                var tr0Var392: Int = Math.floor(tr0Var392T);
                                var tr0Var396: Int = Math.floor(tr0Var389 / 2.0);
                                var tr0Var54: Int = tr0Var34;
                                var tr0Var55: Int = (tr0Var34 < tr0Var36 ? 1 : -1);
                                var tr0Var397: Bool = true;
                                if (tr0Var386) {
                                    for (tr0Var398 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var400: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var63: Bool;
                                        if (!(tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei) || (tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei ? tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 1 != 0 : true) && tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var433: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var433.hei) {
                                                    if (tr0Var433.collisions[tr0Var54 + tr0Var398 * tr0Var433.wid] & 8 != 0) {
                                                        if (tr0Var433.hasColl(tr0Var54, tr0Var398 + 1)) {
                                                            var tr0RtIndex = tr0Var398 - 1;
                                                            tr0Var63 = tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var433.hei && tr0Var433.collisions[tr0Var54 + (tr0RtIndex) * tr0Var433.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var63 = true;
                                                        }
                                                    } else {
                                                        tr0Var63 = false;
                                                    }
                                                } else {
                                                    tr0Var63 = false;
                                                }
                                            } else {
                                                tr0Var63 = false;
                                            }
                                        } else {
                                            tr0Var63 = true;
                                        }
                                        var tr0Var65: Bool;
                                        if (!tr0Var63) {
                                            var tr0Var487: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var489: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var492: Int = tr0Var54 + tr0Var398 * tr0Var487.wid;
                                            if (tr0Var492 >= tr0Var487.fastSpots.length) {
                                                tr0Var65 = false;
                                            } else {
                                                var tr0Var497: SpotFlags = tr0Var487.fastSpots[tr0Var492];
                                                if (tr0Var497 != null && (tr0Var489 > 31 ? tr0Var497.high : tr0Var497.low) & 1 << tr0Var489 != 0) { tr0Var65 = true; } else { tr0Var65 = false; }
                                            }
                                        } else {
                                            tr0Var65 = true;
                                        }
                                        if (!tr0Var65) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                } else {
                                    for (tr0Var514 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var516: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var607: Bool;
                                        if (!(tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei) || (tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei ? tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 1 != 0 : true) && tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var552: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var552.hei) {
                                                    if (tr0Var552.collisions[tr0Var514 + tr0Var54 * tr0Var552.wid] & 8 != 0) {
                                                        if (tr0Var552.hasColl(tr0Var514, tr0Var54 + 1)) {
                                                            var tr0RtIndex = tr0Var54 - 1;
                                                            tr0Var607 = tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var552.hei && tr0Var552.collisions[tr0Var514 + (tr0RtIndex) * tr0Var552.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var607 = true;
                                                        }
                                                    } else {
                                                        tr0Var607 = false;
                                                    }
                                                } else {
                                                    tr0Var607 = false;
                                                }
                                            } else {
                                                tr0Var607 = false;
                                            }
                                        } else {
                                            tr0Var607 = true;
                                        }
                                        var tr0Var617: Bool;
                                        if (!tr0Var607) {
                                            var tr0Var609: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var611: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var614: Int = tr0Var514 + tr0Var54 * tr0Var609.wid;
                                            if (tr0Var614 >= tr0Var609.fastSpots.length) {
                                                tr0Var617 = false;
                                            } else {
                                                var tr0Var620: SpotFlags = tr0Var609.fastSpots[tr0Var614];
                                                if (tr0Var620 != null && (tr0Var611 > 31 ? tr0Var620.high : tr0Var620.low) & 1 << tr0Var611 != 0) { tr0Var617 = true; } else { tr0Var617 = false; }
                                            }
                                        } else {
                                            tr0Var617 = true;
                                        }
                                        if (!tr0Var617) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                }
                                tr0Var397_2 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                tr0Var397_2 = false;
                            } else {
                                var tr0Var641: Int = tr0Var162 - tr0Var140;
                                var tr0Var642: Int = tr0Var149 - tr0Var132;
                                var tr0Var644: Int = (tr0Var641 < 0 ? -tr0Var641 : tr0Var641);
                                var tr0Var646: Int = (tr0Var642 < 0 ? -tr0Var642 : tr0Var642);
                                var tr0Var647: Bool = tr0Var644 > tr0Var646;
                                if (tr0Var647) {
                                    tr0Var634 = tr0Var140;
                                    tr0Var635 = tr0Var132;
                                    tr0Var636 = tr0Var162;
                                    tr0Var637 = tr0Var149;
                                }
                                if (tr0Var636 < tr0Var634) {
                                    var tr0Var648: Int = tr0Var634;
                                    tr0Var634 = tr0Var636;
                                    tr0Var636 = tr0Var648;
                                    var tr0Var649: Int = tr0Var635;
                                    tr0Var635 = tr0Var637;
                                    tr0Var637 = tr0Var649;
                                }
                                var tr0Var650: Int = tr0Var636 - tr0Var634;
                                var tr0Var651: Int = tr0Var637 - tr0Var635;
                                var tr0Var655T: Int = (tr0Var651 < 0 ? -tr0Var651 : tr0Var651);
                                var tr0Var655: Int = Math.floor(tr0Var655T);
                                var tr0Var659: Int = Math.floor(tr0Var650 / 2.0);
                                var tr0Var660: Int = tr0Var635;
                                var tr0Var661: Int = (tr0Var635 < tr0Var637 ? 1 : -1);
                                var tr0Var662: Bool = true;
                                if (tr0Var647) {
                                    for (tr0Var666 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var660, tr0Var666)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                } else {
                                    for (tr0Var676 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var676, tr0Var660)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                }
                                tr0Var397_2 = tr0Var662;
                            }
                        }
                    }
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    var level2: pr.Level;
                    level2 = this._level;
                    var fx2: Fx;
                    fx2 = this._level.fx;
                    var icon2: Icon;
                    icon2 = this.icon;
                    var iconX: Float;
                    iconX = this.icon.x;
                    var icon3: Icon;
                    icon3 = this.icon;
                    fx2.timedItemReached(iconX, this.icon.y, 11067136);
                    var level3: pr.Level;
                    level3 = this._level;
                    var game: pr.Game;
                    game = this._level.game;
                    var data: tool.GameData;
                    data = game.data;
                    var value10: Float;
                    value10 = this.limitS - game.data.gameTimeS;
                    this.frozenTime = (value10 < 0.0 ? 0.0 : value10) + 1.0;
                    this.updateRender();
                    var level4: pr.Level;
                    level4 = this._level;
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/inter/rune_ping.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
                    break;
                }
            }
        }
        var value11: Float = this.limitS - this._level.game.data.gameTimeS;
        var remain: Float = (value11 < 0.0 ? 0.0 : value11) + 1.0;
        if (this.frozenTime != null) {
            if (this.item != null) {
                this.pText.set_text(Lang.ftime(cast(this.frozenTime, Float), null, null));
                this.pText.set_textColor(9226015);
            } else {
                this.pText.set_text(Lang.t.untranslated(""));
            }
        } else {
            if (this._level.game.data.gameTimeS >= this.limitS) {
                if (!this.cd._hasSetF(606076928, 99999.0 * this.cd.baseFps, false)) {
                    this._level.fx.timedItemMissed(this.icon.x, this.icon.y, 12657182);
                    this.item = null;
                    var icon4: Icon;
                    icon4 = this.icon;
                    if (icon4 != null && icon4.parent != null) {
                        icon4.parent.removeChild(icon4);
                    }
                    this.icon = null;
                    this.updateRender();
                }
                this.pText.set_text(Lang.t.untranslated(""));
            } else {
                this.pText.set_text(Lang.ftime(remain, null, null));
                this.pText.set_textColor((remain > 10.0 ? 16777215 : 16711680));
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TimedItem.__eclids;
    }
}
