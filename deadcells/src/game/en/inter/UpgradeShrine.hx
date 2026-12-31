// This file has been completely decompiled.
package en.inter;

import cine.TierItemFound;
import cine.TierItemFoundScoring;
import cine.TwitchUpItemFound;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;

class UpgradeShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [17614, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var floatCpt: Float;
    @:s public var landed: Bool = false;
    @:s public var dr: Float = 0.0;
    @:s public var rspd: Float;
    @:s public var dxAfterFloat: Null<Float>;
    @:s public var dyAfterFloat: Null<Float>;
    public var glows: Array<HSprite>;
    public var icon: Icon;
    @:s public var brokenId: String;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        var enumParam: String;
        var brokenId: String;
        this.item = i;
        super(lvl, x, y);
        this.xr = 0.5;
        this.floatCpt = 0.0;
        this.hei = 72.0;
        this.radius = 24.0;
        super.disableAllPhysics();
        this.rspd = (0.04 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        this.activationPriority = 1.0;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam48):
                enumParam = enumParam48;
            case Active(enumParam49):
                enumParam = enumParam49;
            case Talisman(enumParam50):
                enumParam = enumParam50;
            case BagItem(enumParam51):
                enumParam = enumParam51;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam52):
                enumParam = enumParam52;
            case PreciousLoot(enumParam53):
                enumParam = enumParam53;
            case Meta(enumParam54):
                enumParam = enumParam54;
            case Perk(enumParam55):
                enumParam = enumParam55;
            case Skin(enumParam56):
                enumParam = enumParam56;
            case Head(enumParam57):
                enumParam = enumParam57;
            case Aspect(enumParam58):
                enumParam = enumParam58;
            case BossRushStatueUnlock(enumParam59):
                enumParam = enumParam59;
        }
        if (enumParam == null) {
            brokenId = "steleLowBroken";
        } else {
            brokenId = switch (enumParam) {
                case "AllUp", "AnyUp": "steleBroken";
                default: "steleLowBroken";
            }
        }
        this.brokenId = brokenId;
    }

    public override function initGfx(): Void {
        var enumParam: String;
        super.initGfx();
        var k: String;
        if (this.item == null) {
            k = this.brokenId;
        } else {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam254):
                    enumParam = enumParam254;
                case Active(enumParam255):
                    enumParam = enumParam255;
                case Talisman(enumParam256):
                    enumParam = enumParam256;
                case BagItem(enumParam257):
                    enumParam = enumParam257;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam258):
                    enumParam = enumParam258;
                case PreciousLoot(enumParam259):
                    enumParam = enumParam259;
                case Meta(enumParam260):
                    enumParam = enumParam260;
                case Perk(enumParam261):
                    enumParam = enumParam261;
                case Skin(enumParam262):
                    enumParam = enumParam262;
                case Head(enumParam263):
                    enumParam = enumParam263;
                case Aspect(enumParam264):
                    enumParam = enumParam264;
                case BossRushStatueUnlock(enumParam265):
                    enumParam = enumParam265;
            }
            if (enumParam == null) {
                k = "steleLow";
            } else {
                k = switch (enumParam) {
                    case "AllUp", "AnyUp": "stele";
                    default: "steleLow";
                }
            }
        }
        super.initSprite(Assets.gameElements, k, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.glows = ([] : Array<HSprite>);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var e: HSprite = new HSprite(Assets.gameElements, "steleGlow", n);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = cast(centerFactorX, Float);
        ePivot.centerFactorY = cast(centerFactorY, Float);
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.35;
        var color2: Int = this.getColor();
        var eColor: h3d.Vector = e.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | color2;
        eColor.x = (color >> 16 & 255) / 255.0;
        eColor.y = (color >> 8 & 255) / 255.0;
        eColor.z = (color & 255) / 255.0;
        eColor.w = (color >>> 24) / 255.0;
        this.glows.push(e);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var e1: HSprite = new HSprite(Assets.gameElements, "steleGlow", n2);
        if (null != null) {
            null.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(centerFactorX2, Float);
        e1Pivot.centerFactorY = cast(centerFactorY2, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        this._level.scroller.addChildAt(e1, Const.DP_ROOM_BACK);
        e1.blendMode = h2d.BlendMode.Add;
        e1.alpha = 0.35;
        color = this.getColor();
        var e1Color: h3d.Vector = e1.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var color4: Int = Std.int(cast(value2, Float) * 255.0) << 24 | color;
        e1Color.x = (color4 >> 16 & 255) / 255.0;
        e1Color.y = (color4 >> 8 & 255) / 255.0;
        e1Color.z = (color4 & 255) / 255.0;
        e1Color.w = (color4 >>> 24) / 255.0;
        this.glows.push(e1);
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var e11: HSprite = new HSprite(Assets.gameElements, "steleGlow", n3);
        if (null != null) {
            null.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = cast(centerFactorX3, Float);
        e11Pivot.centerFactorY = cast(centerFactorY3, Float);
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (null != null) {
            e11.smooth = null;
        }
        this._level.scroller.addChildAt(e11, Const.DP_ROOM_BACK);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.35;
        color4 = this.getColor();
        var e11Color: h3d.Vector = e11.color;
        var value3: Null<Float> = 1.0;
        if (value3 == null) {
            value3 = 1.0;
        }
        var n4: Int = Std.int(cast(value3, Float) * 255.0) << 24 | color4;
        e11Color.x = (n4 >> 16 & 255) / 255.0;
        e11Color.y = (n4 >> 8 & 255) / 255.0;
        e11Color.z = (n4 & 255) / 255.0;
        e11Color.w = (n4 >>> 24) / 255.0;
        this.glows.push(e11);
        var n5: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = cast 1;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        e = new HSprite(Assets.gameElements, "steleGlow", n5);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = cast(centerFactorX4, Float);
        ePivot2.centerFactorY = cast(centerFactorY4, Float);
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.35;
        var color3: Int = this.getColor();
        var eColor2: h3d.Vector = e.color;
        var value4: Null<Float> = 1.0;
        if (value4 == null) {
            value4 = 1.0;
        }
        var n6: Int = Std.int(cast(value4, Float) * 255.0) << 24 | color3;
        eColor2.x = (n6 >> 16 & 255) / 255.0;
        eColor2.y = (n6 >> 8 & 255) / 255.0;
        eColor2.z = (n6 & 255) / 255.0;
        eColor2.w = (n6 >>> 24) / 255.0;
        this.glows.push(e);
        if (this.item != null) {
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam266):
                    enumParam = enumParam266;
                case Active(enumParam267):
                    enumParam = enumParam267;
                case Talisman(enumParam268):
                    enumParam = enumParam268;
                case BagItem(enumParam269):
                    enumParam = enumParam269;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam270):
                    enumParam = enumParam270;
                case PreciousLoot(enumParam271):
                    enumParam = enumParam271;
                case Meta(enumParam272):
                    enumParam = enumParam272;
                case Perk(enumParam273):
                    enumParam = enumParam273;
                case Skin(enumParam274):
                    enumParam = enumParam274;
                case Head(enumParam275):
                    enumParam = enumParam275;
                case Aspect(enumParam276):
                    enumParam = enumParam276;
                case BossRushStatueUnlock(enumParam277):
                    enumParam = enumParam277;
            }
            this.icon = Icon.createItemIcon(enumParam, null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
            super.createLight(this.getColor(), 2.5, cast 4, 0.6);
        }
        this._level.scroller.over(this.spr);
    }

    public function getColor(): Int {
        var enumParam: String;
        if (this.item == null) {
            return 2386126;
        }
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam32):
                enumParam = enumParam32;
            case Active(enumParam33):
                enumParam = enumParam33;
            case Talisman(enumParam34):
                enumParam = enumParam34;
            case BagItem(enumParam35):
                enumParam = enumParam35;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam36):
                enumParam = enumParam36;
            case PreciousLoot(enumParam37):
                enumParam = enumParam37;
            case Meta(enumParam38):
                enumParam = enumParam38;
            case Perk(enumParam39):
                enumParam = enumParam39;
            case Skin(enumParam40):
                enumParam = enumParam40;
            case Head(enumParam41):
                enumParam = enumParam41;
            case Aspect(enumParam42):
                enumParam = enumParam42;
            case BossRushStatueUnlock(enumParam43):
                enumParam = enumParam43;
        }
        if (enumParam == null) {
            return 2386126;
        }
        switch (enumParam) {
            case "AllUp", "AnyUp":
                return 15167512;
            case "BSUp":
                return 9553754;
            case "BTUp":
                return 13521802;
            case "BrutalityUp":
                return 14231096;
            case "SurvivalUp":
                return 11258166;
            case "TSUp":
                return 5990828;
            case "TacticUp":
                return 3500490;
            default:
                return 2386126;
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.item != null) {
            var minimap: MiniMap = HUD.ME.minimap;
            var onlyName: String;
            var item3: h2d.Tile;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var9):
                    onlyName = var9;
                    item3 = Assets.getItem(var9);
                case Active(var39):
                    onlyName = var39;
                    item3 = Assets.getItem(var39);
                case Talisman(var41):
                    onlyName = var41;
                    item3 = Assets.getItem(var41);
                case BagItem(var43):
                    onlyName = var43;
                    item3 = Assets.getItem(var43);
                case __D_Passive:
                    item3 = null;
                case Consumable(var46):
                    onlyName = var46;
                    item3 = Assets.getItem(var46);
                case PreciousLoot(var48):
                    onlyName = var48;
                    item3 = Assets.getItem(var48);
                case Meta(var50):
                    onlyName = var50;
                    item3 = Assets.getItem(var50);
                case Perk(var52):
                    onlyName = var52;
                    item3 = Assets.getItem(var52);
                case Skin(var54):
                    onlyName = var54;
                    item3 = Assets.getItem(var54);
                case Head(var56):
                    onlyName = var56;
                    item3 = Assets.getItem(var56);
                case Aspect(var58):
                    onlyName = var58;
                    item3 = Assets.getItem(var58);
                case BossRushStatueUnlock(var60):
                    onlyName = var60;
                    item3 = Assets.getItem(var60);
            }
            var item: tool.InventItem = this.item;
            var kind: tool.InventItemKind = item.kind;
            var str: String;
            switch (kind) {
                case Weapon(_):
                    onlyName = item.getOnlyName(false);
                    var str2: String;
                    if (item.hasLevels()) {
                        str2 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str2 = "";
                    }
                    str = (onlyName : LocaleString).add(str2);
                case Active(_):
                    onlyName = item.getOnlyName(false);
                    var str3: String;
                    if (item.hasLevels()) {
                        str3 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str3 = "";
                    }
                    str = (onlyName : LocaleString).add(str3);
                case Talisman(_):
                    onlyName = item.getOnlyName(false);
                    var str4: String;
                    if (item.hasLevels()) {
                        str4 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str4 = "";
                    }
                    str = (onlyName : LocaleString).add(str4);
                case BagItem(_):
                    onlyName = item.getOnlyName(false);
                    var str5: String;
                    if (item.hasLevels()) {
                        str5 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str5 = "";
                    }
                    str = (onlyName : LocaleString).add(str5);
                case __D_Passive:
                    onlyName = "";
                    str = "";
                case Consumable(_):
                    onlyName = item.getOnlyName(false);
                    var str6: String;
                    if (item.hasLevels()) {
                        str6 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str6 = "";
                    }
                    str = (onlyName : LocaleString).add(str6);
                case PreciousLoot(_):
                    onlyName = item.getOnlyName(false);
                    var str7: String;
                    if (item.hasLevels()) {
                        str7 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str7 = "";
                    }
                    str = (onlyName : LocaleString).add(str7);
                case Meta(_):
                    onlyName = item.getOnlyName(false);
                    var str8: String;
                    if (item.hasLevels()) {
                        str8 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str8 = "";
                    }
                    str = (onlyName : LocaleString).add(str8);
                case Perk(_):
                    onlyName = item.getOnlyName(false);
                    var str9: String;
                    if (item.hasLevels()) {
                        str9 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str9 = "";
                    }
                    str = (onlyName : LocaleString).add(str9);
                case Skin(_):
                    onlyName = item.getOnlyName(false);
                    var str10: String;
                    if (item.hasLevels()) {
                        str10 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str10 = "";
                    }
                    str = (onlyName : LocaleString).add(str10);
                case Head(_):
                    onlyName = item.getOnlyName(false);
                    var str11: String;
                    if (item.hasLevels()) {
                        str11 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str11 = "";
                    }
                    str = (onlyName : LocaleString).add(str11);
                case Aspect(_):
                    onlyName = item.getOnlyName(false);
                    var str12: String;
                    if (item.hasLevels()) {
                        str12 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str12 = "";
                    }
                    str = (onlyName : LocaleString).add(str12);
                case BossRushStatueUnlock(_):
                    onlyName = item.getOnlyName(false);
                    var str13: String;
                    if (item.hasLevels()) {
                        str13 = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str13 = "";
                    }
                    str = (onlyName : LocaleString).add(str13);
            }
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam183):
                    onlyName = enumParam183;
                case Active(enumParam184):
                    onlyName = enumParam184;
                case Talisman(enumParam185):
                    onlyName = enumParam185;
                case BagItem(enumParam186):
                    onlyName = enumParam186;
                case __D_Passive:
                    onlyName = null;
                case Consumable(enumParam187):
                    onlyName = enumParam187;
                case PreciousLoot(enumParam188):
                    onlyName = enumParam188;
                case Meta(enumParam189):
                    onlyName = enumParam189;
                case Perk(enumParam190):
                    onlyName = enumParam190;
                case Skin(enumParam191):
                    onlyName = enumParam191;
                case Head(enumParam192):
                    onlyName = enumParam192;
                case Aspect(enumParam193):
                    onlyName = enumParam193;
                case BossRushStatueUnlock(enumParam194):
                    onlyName = enumParam194;
            }
            minimap.track(this, null, null, null, null, item3, str, onlyName);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.item != null) {
            var e: Tooltip = super.createLargeTip(cast 20);
            var item: tool.InventItem = this.item;
            var onlyName: String;
            var str: String;
            var str2: String;
            switch (item.kind) {
                case Weapon(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Active(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Talisman(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case BagItem(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case __D_Passive:
                    str2 = "";
                case Consumable(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case PreciousLoot(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Meta(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Perk(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Skin(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Head(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case Aspect(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
                case BossRushStatueUnlock(_):
                    onlyName = item.getOnlyName(false);
                    if (item.hasLevels()) {
                        str = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        str = "";
                    }
                    str2 = (onlyName : LocaleString).add(str);
            }
            e.title(str2);
            e.text(this.item.getGameplayDesc(null), null, null);
            e.activate(GetText.inlineL113(Lang.t, "Prendre", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.floatCpt += super.get_tmod();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            var sprX: Float = this.spr.x;
            var y: Float = this.spr.y - 27.0 + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            icon2.x = sprX;
            icon2.y = y;
            var icon3: Icon = this.icon;
            icon3.scaleX = this.spr.scaleX;
            var icon4: Icon = this.icon;
            icon4.scaleY = this.spr.scaleY;
            var icon5: Icon = this.icon;
            var rotation: Float = this.icon.rotation;
            while (rotation < -3.141592653589793) {
                rotation += 6.283185307179586;
            }
            while (rotation > 3.141592653589793) {
                rotation -= 6.283185307179586;
            }
            icon5.rotation = rotation;
        }
        var glowsLength: Int = this.glows.length;
        for (i in 0...glowsLength) {
            var e: HSprite;
            e = this.glows[i];
            if (this.item != null) {
                var scaleX: Float;
                scaleX = 0.7 + 0.2 * Math.sin(6.28 * i / this.glows.length + pr.Game.ME.ftime * 0.04);
                e.scaleX = scaleX;
                var scaleY: Float;
                scaleY = 0.8 + 0.3 * Math.sin(0.5 + 3.14 * i / this.glows.length + pr.Game.ME.ftime * 0.04);
                e.scaleY = scaleY;
            } else {
                e.scaleX *= 0.96;
                e.scaleY *= 0.94;
            }
            e.x = (this.cx + this.xr) * 24.0;
            e.y = (this.cy + this.yr) * 24.0 - 23.0;
        }
        if (this.item != null && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.upgradeShrine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 40.8, this.getColor());
        }
    }

    public function breakIt(): Void {
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_scroll_breakglass.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.fx.brokenGlass((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.icon.set_visible(false);
        if (HUD.ME != null && HUD.ME.minimap != null) {
            HUD.ME.minimap.stopTracking(this);
        }
        super.removeAllLights(false);
        this.item = null;
        this.spr.set(null, this.brokenId);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        this.icon = null;
        for (e in this.glows) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.glows = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var flag2: Bool;
        var levelMap8: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var hasColl: Bool;
        var levelMap9: LevelMap;
        var flag3: Bool;
        var levelMap10: LevelMap;
        var levelMap11: LevelMap;
        var flag4: Bool;
        var levelMap12: LevelMap;
        var flag5: Bool;
        var n: Int;
        var levelMap13: LevelMap;
        var levelMap14: LevelMap;
        var flag6: Bool;
        var levelMap15: LevelMap;
        var flag7: Bool;
        var n2: Int;
        var flag8: Bool;
        var levelMap16: LevelMap;
        var flag9: Bool;
        var levelMap17: LevelMap;
        var flag10: Bool;
        var levelMap18: LevelMap;
        var flag11: Bool;
        var n4: Int;
        var levelMap19: LevelMap;
        var flag12: Bool;
        var levelMap20: LevelMap;
        var flag13: Bool;
        var levelMap21: LevelMap;
        var flag14: Bool;
        var n5: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var levelMap22: LevelMap;
        var collision: Int;
        flag = super.canBeActivated(by) && this.item != null && this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, (this.cy + 1)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var levelMap4: LevelMap = (this._level == null ? null : this._level.map); var cx: Int = this.cx; var cy: Int = this.cy; cx >= 0 && cx < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[cx + cy * levelMap4.wid] & 512 != 0; }));
        flag2 = flag && by._level != null && (by._level == null ? null : by._level.map) != null && ((by._level == null ? null : by._level.map).hasColl(by.cx, (by.cy + 1)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0 || !by.ignoreSlopes && Math.abs(by.dy) < 0.1 && ({ var levelMap8: LevelMap = (by._level == null ? null : by._level.map); var cx2: Int = by.cx; var cy2: Int = by.cy; cx2 >= 0 && cx2 < levelMap8.wid && cy2 >= 0 && cy2 < levelMap8.hei && levelMap8.collisions[cx2 + cy2 * levelMap8.wid] & 512 != 0; }));
        if (flag2) {
            var flag15: Bool = false;
            var n6: Null<Int> = null;
            var by2: Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                levelMap9 = (by._level == null ? null : by._level.map);
                hasColl = levelMap9.hasColl(this.cx, this.cy);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            flag3 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
        } else {
            var n7: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var n8: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var n9: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var n10: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (n6 != null) {
                var n11: Int = n7;
                var n12: Int = n8;
                var n13: Int = n9;
                var n14: Int = n10;
                levelMap10 = (by._level == null ? null : by._level.map);
                if (!(n7 >= 0 && n7 < levelMap10.wid && n8 >= 0 && n8 < levelMap10.hei) || levelMap10.hasColl(n7, n8) && levelMap10.collisions[n7 + n8 * levelMap10.wid] & 4 == 0) {
                    if (flag15) {
                        levelMap11 = (by._level == null ? null : by._level.map);
                        if (n7 >= 0 && n7 < levelMap11.wid && n8 >= 0 && n8 < levelMap11.hei) {
                            if (levelMap11.collisions[n7 + n8 * levelMap11.wid] & 8 != 0) {
                                if (levelMap11.hasColl(n7, n8 + 1)) {
                                    var rtIndex = n8 - 1;
                                    flag4 = n7 >= 0 && n7 < levelMap11.wid && rtIndex >= 0 && rtIndex < levelMap11.hei && levelMap11.collisions[n7 + (rtIndex) * levelMap11.wid] & 512 != 0;
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = true;
                }
                if (!flag4) {
                    levelMap12 = (by._level == null ? null : by._level.map);
                    var n15: Int = cast(n6, Int);
                    var n16: Int = n7 + n8 * levelMap12.wid;
                    if (n16 >= levelMap12.fastSpots.length) {
                        flag5 = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap12.fastSpots[n16];
                        if (fastSpot != null && (n15 > 31 ? fastSpot.high : fastSpot.low) & 1 << n15 != 0) { flag5 = true; } else { flag5 = false; }
                    }
                } else {
                    flag5 = true;
                }
                if (flag5) {
                    levelMap13 = (by._level == null ? null : by._level.map);
                    if (!(n9 >= 0 && n9 < levelMap13.wid && n10 >= 0 && n10 < levelMap13.hei) || levelMap13.hasColl(n9, n10) && levelMap13.collisions[n9 + n10 * levelMap13.wid] & 4 == 0) {
                        if (flag15) {
                            levelMap14 = (by._level == null ? null : by._level.map);
                            if (n9 >= 0 && n9 < levelMap14.wid && n10 >= 0 && n10 < levelMap14.hei) {
                                if (levelMap14.collisions[n9 + n10 * levelMap14.wid] & 8 != 0) {
                                    if (levelMap14.hasColl(n9, n10 + 1)) {
                                        var rtIndex = n10 - 1;
                                        flag6 = n9 >= 0 && n9 < levelMap14.wid && rtIndex >= 0 && rtIndex < levelMap14.hei && levelMap14.collisions[n9 + (rtIndex) * levelMap14.wid] & 512 != 0;
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = true;
                    }
                    if (!flag6) {
                        levelMap15 = (by._level == null ? null : by._level.map);
                        var n17: Int = cast(n6, Int);
                        var n18: Int = n9 + n10 * levelMap15.wid;
                        if (n18 >= levelMap15.fastSpots.length) {
                            flag7 = false;
                        } else {
                            var fastSpot2: SpotFlags = levelMap15.fastSpots[n18];
                            if (fastSpot2 != null && (n17 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n17 != 0) { flag7 = true; } else { flag7 = false; }
                        }
                    } else {
                        flag7 = true;
                    }
                    flag8 = !flag7;
                } else {
                    flag8 = true;
                }
                if (flag8) {
                    flag3 = false;
                } else {
                    var n19: Int = n10 - n8;
                    var n20: Int = n9 - n7;
                    var n21: Int = (n19 < 0 ? -n19 : n19);
                    var n22: Int = (n20 < 0 ? -n20 : n20);
                    var flag16: Bool = n21 > n22;
                    if (flag16) {
                        n11 = n8;
                        n12 = n7;
                        n13 = n10;
                        n14 = n9;
                    }
                    if (n13 < n11) {
                        var swapValue4 = n11;
                        n11 = n13;
                        n13 = swapValue4;
                        var swapValue3 = n12;
                        n12 = n14;
                        n14 = swapValue3;
                    }
                    var n23: Int = n13 - n11;
                    var n24: Int = n14 - n12;
                    var n25: Int = Math.floor(cast((n24 < 0 ? -n24 : n24), Int));
                    var n26: Int = Math.floor(n23 / 2.0);
                    var n27: Int = n12;
                    var n3: Int = (n12 < n14 ? 1 : -1);
                    var flag17: Bool = true;
                    if (flag16) {
                        for (i in n11...(n13 + 1)) {
                            levelMap16 = (by2._level == null ? null : by2._level.map);
                            if (!(n27 >= 0 && n27 < levelMap16.wid && i >= 0 && i < levelMap16.hei) || (n27 >= 0 && n27 < levelMap16.wid && i >= 0 && i < levelMap16.hei ? levelMap16.collisions[n27 + i * levelMap16.wid] & 1 != 0 : true) && levelMap16.collisions[n27 + i * levelMap16.wid] & 4 == 0) {
                                if (flag15) {
                                    levelMap17 = (by2._level == null ? null : by2._level.map);
                                    if (n27 >= 0 && n27 < levelMap17.wid && i >= 0 && i < levelMap17.hei) {
                                        if (levelMap17.collisions[n27 + i * levelMap17.wid] & 8 != 0) {
                                            if (levelMap17.hasColl(n27, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag10 = n27 >= 0 && n27 < levelMap17.wid && rtIndex >= 0 && rtIndex < levelMap17.hei && levelMap17.collisions[n27 + (rtIndex) * levelMap17.wid] & 512 != 0;
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = true;
                            }
                            if (!flag10) {
                                levelMap18 = (by2._level == null ? null : by2._level.map);
                                var n28: Int = cast(n6, Int);
                                var n29: Int = n27 + i * levelMap18.wid;
                                if (n29 >= levelMap18.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpot3: SpotFlags = levelMap18.fastSpots[n29];
                                    if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag11 = true; } else { flag11 = false; }
                                }
                            } else {
                                flag11 = true;
                            }
                            if (!flag11) {
                                flag17 = false;
                                break;
                            }
                            var n30: Int = n26 - n25;
                            n26 = n30;
                            if (n30 < 0) {
                                n27 += n3;
                                n26 += n23;
                            }
                        }
                    } else {
                        for (i2 in n11...(n13 + 1)) {
                            levelMap19 = (by2._level == null ? null : by2._level.map);
                            if (!(i2 >= 0 && i2 < levelMap19.wid && n27 >= 0 && n27 < levelMap19.hei) || (i2 >= 0 && i2 < levelMap19.wid && n27 >= 0 && n27 < levelMap19.hei ? levelMap19.collisions[i2 + n27 * levelMap19.wid] & 1 != 0 : true) && levelMap19.collisions[i2 + n27 * levelMap19.wid] & 4 == 0) {
                                if (flag15) {
                                    levelMap20 = (by2._level == null ? null : by2._level.map);
                                    if (i2 >= 0 && i2 < levelMap20.wid && n27 >= 0 && n27 < levelMap20.hei) {
                                        if (levelMap20.collisions[i2 + n27 * levelMap20.wid] & 8 != 0) {
                                            if (levelMap20.hasColl(i2, n27 + 1)) {
                                                var rtIndex = n27 - 1;
                                                flag13 = i2 >= 0 && i2 < levelMap20.wid && rtIndex >= 0 && rtIndex < levelMap20.hei && levelMap20.collisions[i2 + (rtIndex) * levelMap20.wid] & 512 != 0;
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = false;
                                }
                            } else {
                                flag13 = true;
                            }
                            if (!flag13) {
                                levelMap21 = (by2._level == null ? null : by2._level.map);
                                var n31: Int = cast(n6, Int);
                                var n32: Int = i2 + n27 * levelMap21.wid;
                                if (n32 >= levelMap21.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    var fastSpot4: SpotFlags = levelMap21.fastSpots[n32];
                                    if (fastSpot4 != null && (n31 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n31 != 0) { flag14 = true; } else { flag14 = false; }
                                }
                            } else {
                                flag14 = true;
                            }
                            if (!flag14) {
                                flag17 = false;
                                break;
                            }
                            var n33: Int = n26 - n25;
                            n26 = n33;
                            if (n33 < 0) {
                                n27 += n3;
                                n26 += n23;
                            }
                        }
                    }
                    flag3 = flag17;
                }
            } else {
                var n34: Int = n7;
                var n35: Int = n8;
                var n36: Int = n9;
                var n37: Int = n10;
                isPositionEmptyWithoutOneWay = (flag15 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                if (!(isPositionEmptyWithoutOneWay(n7, n8) && isPositionEmptyWithoutOneWay(n9, n10))) {
                    flag3 = false;
                } else {
                    var n38: Int = n10 - n8;
                    var n39: Int = n9 - n7;
                    var n40: Int = (n38 < 0 ? -n38 : n38);
                    var n41: Int = (n39 < 0 ? -n39 : n39);
                    var flag18: Bool = n40 > n41;
                    if (flag18) {
                        n34 = n8;
                        n35 = n7;
                        n36 = n10;
                        n37 = n9;
                    }
                    if (n36 < n34) {
                        var swapValue2 = n34;
                        n34 = n36;
                        n36 = swapValue2;
                        var swapValue = n35;
                        n35 = n37;
                        n37 = swapValue;
                    }
                    var n42: Int = n36 - n34;
                    var n43: Int = n37 - n35;
                    var n44: Int = Math.floor(cast((n43 < 0 ? -n43 : n43), Int));
                    var n45: Int = Math.floor(n42 / 2.0);
                    var n46: Int = n35;
                    var n47: Int = (n35 < n37 ? 1 : -1);
                    var flag19: Bool = true;
                    if (flag18) {
                        for (i3 in n34...(n36 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                flag19 = false;
                                break;
                            }
                            var n48: Int = n45 - n44;
                            n45 = n48;
                            if (n48 < 0) {
                                n46 += n47;
                                n45 += n42;
                            }
                        }
                    } else {
                        for (i4 in n34...(n36 + 1)) {
                            if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                flag19 = false;
                                break;
                            }
                            var n49: Int = n45 - n44;
                            n45 = n49;
                            if (n49 < 0) {
                                n46 += n47;
                                n45 += n42;
                            }
                        }
                    }
                    flag3 = flag19;
                }
            }
        }
        if (!flag3) {
            levelMap22 = (this._level == null ? null : this._level.map);
        } else {
            return true;
        }
        var cx4: Int = this.cx;
        var cy3: Int = this.cy;
        if (cx4 >= 0 && cx4 < levelMap22.wid && cy3 >= 0 && cy3 < levelMap22.hei) {
            collision = levelMap22.collisions[cx4 + cy3 * levelMap22.wid];
        } else {
            return true;
        }
        return collision & 1 != 0;
            }
        return false;
}

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var enumParam: String;
        var itemKind2: tool.InventItemKind;
        var flag: Bool;
        var itemKind3: tool.InventItemKind;
        var flag2: Bool;
        var itemKind4: tool.InventItemKind;
        var flag3: Bool;
        super.onActivate(by, lp);
        if (this._level.game.isScoring()) {
            new TierItemFoundScoring(by, this, this.item, this.icon.x, this.icon.y, null);
        } else {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam101):
                    enumParam = enumParam101;
                case Active(enumParam102):
                    enumParam = enumParam102;
                case Talisman(enumParam103):
                    enumParam = enumParam103;
                case BagItem(enumParam104):
                    enumParam = enumParam104;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam105):
                    enumParam = enumParam105;
                case PreciousLoot(enumParam106):
                    enumParam = enumParam106;
                case Meta(enumParam107):
                    enumParam = enumParam107;
                case Perk(enumParam108):
                    enumParam = enumParam108;
                case Skin(enumParam109):
                    enumParam = enumParam109;
                case Head(enumParam110):
                    enumParam = enumParam110;
                case Aspect(enumParam111):
                    enumParam = enumParam111;
                case BossRushStatueUnlock(enumParam112):
                    enumParam = enumParam112;
            }
            var enumParam2: String = "TwitchAnyUp";
            if (enumParam != "TwitchAnyUp") {
                itemKind2 = this.item.kind;
                switch (itemKind2) {
                    case Weapon(enumParam113):
                        enumParam2 = enumParam113;
                    case Active(enumParam114):
                        enumParam2 = enumParam114;
                    case Talisman(enumParam115):
                        enumParam2 = enumParam115;
                    case BagItem(enumParam116):
                        enumParam2 = enumParam116;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam117):
                        enumParam2 = enumParam117;
                    case PreciousLoot(enumParam118):
                        enumParam2 = enumParam118;
                    case Meta(enumParam119):
                        enumParam2 = enumParam119;
                    case Perk(enumParam120):
                        enumParam2 = enumParam120;
                    case Skin(enumParam121):
                        enumParam2 = enumParam121;
                    case Head(enumParam122):
                        enumParam2 = enumParam122;
                    case Aspect(enumParam123):
                        enumParam2 = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        enumParam2 = enumParam124;
                }
                flag = enumParam2 == "TwitchBTUp";
            } else {
                flag = true;
            }
            if (!flag) {
                itemKind3 = this.item.kind;
                switch (itemKind3) {
                    case Weapon(enumParam125):
                        enumParam2 = enumParam125;
                    case Active(enumParam126):
                        enumParam2 = enumParam126;
                    case Talisman(enumParam127):
                        enumParam2 = enumParam127;
                    case BagItem(enumParam128):
                        enumParam2 = enumParam128;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam129):
                        enumParam2 = enumParam129;
                    case PreciousLoot(enumParam130):
                        enumParam2 = enumParam130;
                    case Meta(enumParam131):
                        enumParam2 = enumParam131;
                    case Perk(enumParam132):
                        enumParam2 = enumParam132;
                    case Skin(enumParam133):
                        enumParam2 = enumParam133;
                    case Head(enumParam134):
                        enumParam2 = enumParam134;
                    case Aspect(enumParam135):
                        enumParam2 = enumParam135;
                    case BossRushStatueUnlock(enumParam136):
                        enumParam2 = enumParam136;
                }
                flag2 = enumParam2 == "TwitchBSUp";
            } else {
                flag2 = true;
            }
            if (!flag2) {
                itemKind4 = this.item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam137):
                        enumParam2 = enumParam137;
                    case Active(enumParam138):
                        enumParam2 = enumParam138;
                    case Talisman(enumParam139):
                        enumParam2 = enumParam139;
                    case BagItem(enumParam140):
                        enumParam2 = enumParam140;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam141):
                        enumParam2 = enumParam141;
                    case PreciousLoot(enumParam142):
                        enumParam2 = enumParam142;
                    case Meta(enumParam143):
                        enumParam2 = enumParam143;
                    case Perk(enumParam144):
                        enumParam2 = enumParam144;
                    case Skin(enumParam145):
                        enumParam2 = enumParam145;
                    case Head(enumParam146):
                        enumParam2 = enumParam146;
                    case Aspect(enumParam147):
                        enumParam2 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        enumParam2 = enumParam148;
                }
                flag3 = enumParam2 == "TwitchTSUp";
            } else {
                flag3 = true;
            }
            if (flag3) {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            } else {
                new TierItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(this.item != null && this.isOnScreen && this.visible);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.UpgradeShrine.__eclids;
    }
}
