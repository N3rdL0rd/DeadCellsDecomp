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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.UpgradeShrine);

    public var item: tool.InventItem;
    public var floatCpt: Float;
    public var landed: Bool;
    public var dr: Float;
    public var rspd: Float;
    public var dxAfterFloat: Null<Float>;
    public var dyAfterFloat: Null<Float>;
    public var glows: Array<HSprite>;
    public var icon: Icon;
    public var brokenId: String;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        var var16: String = "";
        var var17: String;
        this.dr = 0.0;
        this.landed = false;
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
                var16 = enumParam48;
            case Active(enumParam49):
                var16 = enumParam49;
            case Talisman(enumParam50):
                var16 = enumParam50;
            case BagItem(enumParam51):
                var16 = enumParam51;
            case __D_Passive:
                var16 = null;
            case Consumable(enumParam52):
                var16 = enumParam52;
            case PreciousLoot(enumParam53):
                var16 = enumParam53;
            case Meta(enumParam54):
                var16 = enumParam54;
            case Perk(enumParam55):
                var16 = enumParam55;
            case Skin(enumParam56):
                var16 = enumParam56;
            case Head(enumParam57):
                var16 = enumParam57;
            case Aspect(enumParam58):
                var16 = enumParam58;
            case BossRushStatueUnlock(enumParam59):
                var16 = enumParam59;
        }
        if (var16 == null) {
            var17 = "steleLowBroken";
        } else {
            var17 = switch (var16) {
                case "AllUp", "AnyUp": "steleBroken";
                default: "steleLowBroken";
            }
        }
        this.brokenId = var17;
    }

    public override function initGfx(): Void {
        var k: String;
        var var6: String = "";
        super.initGfx();
        if (this.item == null) {
            k = this.brokenId;
        } else {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam254):
                    var6 = enumParam254;
                case Active(enumParam255):
                    var6 = enumParam255;
                case Talisman(enumParam256):
                    var6 = enumParam256;
                case BagItem(enumParam257):
                    var6 = enumParam257;
                case __D_Passive:
                    var6 = null;
                case Consumable(enumParam258):
                    var6 = enumParam258;
                case PreciousLoot(enumParam259):
                    var6 = enumParam259;
                case Meta(enumParam260):
                    var6 = enumParam260;
                case Perk(enumParam261):
                    var6 = enumParam261;
                case Skin(enumParam262):
                    var6 = enumParam262;
                case Head(enumParam263):
                    var6 = enumParam263;
                case Aspect(enumParam264):
                    var6 = enumParam264;
                case BossRushStatueUnlock(enumParam265):
                    var6 = enumParam265;
            }
            if (var6 == null) {
                k = "steleLow";
            } else {
                k = switch (var6) {
                    case "AllUp", "AnyUp": "stele";
                    default: "steleLow";
                }
            }
        }
        super.initSprite(Assets.gameElements, k, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.glows = ([] : Array<HSprite>);
        var var62: Null<Int> = 0;
        var var63: Null<Float> = 0.5;
        var var64: Null<Float> = cast 1;
        if (var64 == null) {
            var64 = 0.0;
        }
        if (var63 == null) {
            var63 = 0.0;
        }
        if (var62 == null) {
            var62 = 0;
        }
        var e: HSprite = new HSprite(Assets.gameElements, "steleGlow", var62, null);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = cast(var63, Float);
        ePivot.centerFactorY = cast(var64, Float);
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
        var var73: Null<Float> = 1.0;
        if (var73 == null) {
            var73 = 1.0;
        }
        var var35: Int = Std.int(cast(var73, Float) * 255.0) << 24 | color2;
        eColor.x = (var35 >> 16 & 255) / 255.0;
        eColor.y = (var35 >> 8 & 255) / 255.0;
        eColor.z = (var35 & 255) / 255.0;
        eColor.w = (var35 >>> 24) / 255.0;
        this.glows.push(e);
        var var84: Null<Int> = 0;
        var var85: Null<Float> = 0.5;
        var var86: Null<Float> = cast 1;
        if (var86 == null) {
            var86 = 0.0;
        }
        if (var85 == null) {
            var85 = 0.0;
        }
        if (var84 == null) {
            var84 = 0;
        }
        var e1: HSprite = new HSprite(Assets.gameElements, "steleGlow", var84, null);
        if (null != null) {
            null.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(var85, Float);
        e1Pivot.centerFactorY = cast(var86, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        this._level.scroller.addChildAt(e1, Const.DP_ROOM_BACK);
        e1.blendMode = h2d.BlendMode.Add;
        e1.alpha = 0.35;
        var35 = this.getColor();
        var e1Color: h3d.Vector = e1.color;
        var var105: Null<Float> = 1.0;
        if (var105 == null) {
            var105 = 1.0;
        }
        var var37: Int = Std.int(cast(var105, Float) * 255.0) << 24 | var35;
        e1Color.x = (var37 >> 16 & 255) / 255.0;
        e1Color.y = (var37 >> 8 & 255) / 255.0;
        e1Color.z = (var37 & 255) / 255.0;
        e1Color.w = (var37 >>> 24) / 255.0;
        this.glows.push(e1);
        var var125: Null<Int> = 0;
        var var126: Null<Float> = 0.5;
        var var127: Null<Float> = cast 1;
        if (var127 == null) {
            var127 = 0.0;
        }
        if (var126 == null) {
            var126 = 0.0;
        }
        if (var125 == null) {
            var125 = 0;
        }
        var e11: HSprite = new HSprite(Assets.gameElements, "steleGlow", var125, null);
        if (null != null) {
            null.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = cast(var126, Float);
        e11Pivot.centerFactorY = cast(var127, Float);
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (null != null) {
            e11.smooth = null;
        }
        this._level.scroller.addChildAt(e11, Const.DP_ROOM_BACK);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.35;
        var37 = this.getColor();
        var e11Color: h3d.Vector = e11.color;
        var var146: Null<Float> = 1.0;
        if (var146 == null) {
            var146 = 1.0;
        }
        var var152: Int = Std.int(cast(var146, Float) * 255.0) << 24 | var37;
        e11Color.x = (var152 >> 16 & 255) / 255.0;
        e11Color.y = (var152 >> 8 & 255) / 255.0;
        e11Color.z = (var152 & 255) / 255.0;
        e11Color.w = (var152 >>> 24) / 255.0;
        this.glows.push(e11);
        var var169: Null<Int> = 0;
        var var170: Null<Float> = 0.5;
        var var171: Null<Float> = cast 1;
        if (var171 == null) {
            var171 = 0.0;
        }
        if (var170 == null) {
            var170 = 0.0;
        }
        if (var169 == null) {
            var169 = 0;
        }
        e = new HSprite(Assets.gameElements, "steleGlow", var169, null);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = cast(var170, Float);
        ePivot2.centerFactorY = cast(var171, Float);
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
        var var192: Null<Float> = 1.0;
        if (var192 == null) {
            var192 = 1.0;
        }
        var var198: Int = Std.int(cast(var192, Float) * 255.0) << 24 | color3;
        eColor2.x = (var198 >> 16 & 255) / 255.0;
        eColor2.y = (var198 >> 8 & 255) / 255.0;
        eColor2.z = (var198 & 255) / 255.0;
        eColor2.w = (var198 >>> 24) / 255.0;
        this.glows.push(e);
        if (this.item != null) {
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam266):
                    var6 = enumParam266;
                case Active(enumParam267):
                    var6 = enumParam267;
                case Talisman(enumParam268):
                    var6 = enumParam268;
                case BagItem(enumParam269):
                    var6 = enumParam269;
                case __D_Passive:
                    var6 = null;
                case Consumable(enumParam270):
                    var6 = enumParam270;
                case PreciousLoot(enumParam271):
                    var6 = enumParam271;
                case Meta(enumParam272):
                    var6 = enumParam272;
                case Perk(enumParam273):
                    var6 = enumParam273;
                case Skin(enumParam274):
                    var6 = enumParam274;
                case Head(enumParam275):
                    var6 = enumParam275;
                case Aspect(enumParam276):
                    var6 = enumParam276;
                case BossRushStatueUnlock(enumParam277):
                    var6 = enumParam277;
            }
            this.icon = Icon.createItemIcon(var6, null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_BACK);
            super.createLight(this.getColor(), 2.5, cast 4, 0.6);
        }
        this._level.scroller.over(this.spr);
    }

    public function getColor(): Int {
        var var5: String = "";
        if (this.item == null) {
            return 2386126;
        }
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam32):
                var5 = enumParam32;
            case Active(enumParam33):
                var5 = enumParam33;
            case Talisman(enumParam34):
                var5 = enumParam34;
            case BagItem(enumParam35):
                var5 = enumParam35;
            case __D_Passive:
                var5 = null;
            case Consumable(enumParam36):
                var5 = enumParam36;
            case PreciousLoot(enumParam37):
                var5 = enumParam37;
            case Meta(enumParam38):
                var5 = enumParam38;
            case Perk(enumParam39):
                var5 = enumParam39;
            case Skin(enumParam40):
                var5 = enumParam40;
            case Head(enumParam41):
                var5 = enumParam41;
            case Aspect(enumParam42):
                var5 = enumParam42;
            case BossRushStatueUnlock(enumParam43):
                var5 = enumParam43;
        }
        if (var5 == null) {
            return 2386126;
        }
        switch (var5) {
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
        var var12: String = "";
        var var10: h2d.Tile = cast null;
        var var20: String;
        var var19: String = "";
        var var73: String;
        var var82: String;
        var var91: String;
        var var101: String;
        var var110: String;
        var var119: String;
        var var128: String;
        var var137: String;
        var var146: String;
        var var155: String;
        var var164: String;
        super.minimapTracking();
        if (this.item != null) {
            var minimap2: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var9):
                    var12 = var9;
                    var10 = Assets.getItem(var9);
                case Active(var39):
                    var12 = var39;
                    var10 = Assets.getItem(var39);
                case Talisman(var41):
                    var12 = var41;
                    var10 = Assets.getItem(var41);
                case BagItem(var43):
                    var12 = var43;
                    var10 = Assets.getItem(var43);
                case __D_Passive:
                    var10 = null;
                case Consumable(var46):
                    var12 = var46;
                    var10 = Assets.getItem(var46);
                case PreciousLoot(var48):
                    var12 = var48;
                    var10 = Assets.getItem(var48);
                case Meta(var50):
                    var12 = var50;
                    var10 = Assets.getItem(var50);
                case Perk(var52):
                    var12 = var52;
                    var10 = Assets.getItem(var52);
                case Skin(var54):
                    var12 = var54;
                    var10 = Assets.getItem(var54);
                case Head(var56):
                    var12 = var56;
                    var10 = Assets.getItem(var56);
                case Aspect(var58):
                    var12 = var58;
                    var10 = Assets.getItem(var58);
                case BossRushStatueUnlock(var60):
                    var12 = var60;
                    var10 = Assets.getItem(var60);
            }
            var item2: tool.InventItem = this.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var20 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var20 = "";
                    }
                    var19 = (var12 : LocaleString).add(var20);
                case Active(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var73 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var73 = "";
                    }
                    var19 = (var12 : LocaleString).add(var73);
                case Talisman(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var82 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var82 = "";
                    }
                    var19 = (var12 : LocaleString).add(var82);
                case BagItem(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var91 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var91 = "";
                    }
                    var19 = (var12 : LocaleString).add(var91);
                case __D_Passive:
                    var12 = "";
                    var19 = "";
                case Consumable(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var101 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var101 = "";
                    }
                    var19 = (var12 : LocaleString).add(var101);
                case PreciousLoot(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var110 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var110 = "";
                    }
                    var19 = (var12 : LocaleString).add(var110);
                case Meta(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var119 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var119 = "";
                    }
                    var19 = (var12 : LocaleString).add(var119);
                case Perk(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var128 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var128 = "";
                    }
                    var19 = (var12 : LocaleString).add(var128);
                case Skin(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var137 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var137 = "";
                    }
                    var19 = (var12 : LocaleString).add(var137);
                case Head(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var146 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var146 = "";
                    }
                    var19 = (var12 : LocaleString).add(var146);
                case Aspect(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var155 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var155 = "";
                    }
                    var19 = (var12 : LocaleString).add(var155);
                case BossRushStatueUnlock(_):
                    var12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var164 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var164 = "";
                    }
                    var19 = (var12 : LocaleString).add(var164);
            }
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam183):
                    var12 = enumParam183;
                case Active(enumParam184):
                    var12 = enumParam184;
                case Talisman(enumParam185):
                    var12 = enumParam185;
                case BagItem(enumParam186):
                    var12 = enumParam186;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam187):
                    var12 = enumParam187;
                case PreciousLoot(enumParam188):
                    var12 = enumParam188;
                case Meta(enumParam189):
                    var12 = enumParam189;
                case Perk(enumParam190):
                    var12 = enumParam190;
                case Skin(enumParam191):
                    var12 = enumParam191;
                case Head(enumParam192):
                    var12 = enumParam192;
                case Aspect(enumParam193):
                    var12 = enumParam193;
                case BossRushStatueUnlock(enumParam194):
                    var12 = enumParam194;
            }
            minimap2.track(this, null, null, null, null, var10, var19, var12);
        }
    }

    public override function onFocus(): Void {
        var onlyName: String;
        var var16: String;
        var var15: String = "";
        var onlyName2: String;
        var var49: String;
        var onlyName3: String;
        var var59: String;
        var onlyName4: String;
        var var69: String;
        var onlyName5: String;
        var var80: String;
        var onlyName6: String;
        var var90: String;
        var onlyName7: String;
        var var100: String;
        var onlyName8: String;
        var var110: String;
        var onlyName9: String;
        var var120: String;
        var onlyName10: String;
        var var130: String;
        var onlyName11: String;
        var var140: String;
        var onlyName12: String;
        var var150: String;
        super.onFocus();
        if (this.item != null) {
            var e: Tooltip = super.createLargeTip(cast 20);
            var item2: tool.InventItem = this.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(_):
                    onlyName = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var16 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var16 = "";
                    }
                    var15 = (onlyName : LocaleString).add(var16);
                case Active(_):
                    onlyName2 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var49 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var49 = "";
                    }
                    var15 = (onlyName2 : LocaleString).add(var49);
                case Talisman(_):
                    onlyName3 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var59 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var59 = "";
                    }
                    var15 = (onlyName3 : LocaleString).add(var59);
                case BagItem(_):
                    onlyName4 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var69 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var69 = "";
                    }
                    var15 = (onlyName4 : LocaleString).add(var69);
                case __D_Passive:
                    var15 = "";
                case Consumable(_):
                    onlyName5 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var80 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var80 = "";
                    }
                    var15 = (onlyName5 : LocaleString).add(var80);
                case PreciousLoot(_):
                    onlyName6 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var90 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var90 = "";
                    }
                    var15 = (onlyName6 : LocaleString).add(var90);
                case Meta(_):
                    onlyName7 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var100 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var100 = "";
                    }
                    var15 = (onlyName7 : LocaleString).add(var100);
                case Perk(_):
                    onlyName8 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var110 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var110 = "";
                    }
                    var15 = (onlyName8 : LocaleString).add(var110);
                case Skin(_):
                    onlyName9 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var120 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var120 = "";
                    }
                    var15 = (onlyName9 : LocaleString).add(var120);
                case Head(_):
                    onlyName10 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var130 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var130 = "";
                    }
                    var15 = (onlyName10 : LocaleString).add(var130);
                case Aspect(_):
                    onlyName11 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var140 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var140 = "";
                    }
                    var15 = (onlyName11 : LocaleString).add(var140);
                case BossRushStatueUnlock(_):
                    onlyName12 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var150 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var150 = "";
                    }
                    var15 = (onlyName12 : LocaleString).add(var150);
            }
            e.title(var15);
            e.text(this.item.getGameplayDesc(null), null, null);
            e.activate(GetText.inlineL113(Lang.t, "Prendre", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        var e: HSprite;
        var var78: Float;
        var var99: Float;
        var var25: Bool;
        var var135: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var153: Bool;
        super.postUpdate();
        this.floatCpt += super.get_tmod();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            var sprX: Float = this.spr.x;
            var var43: Float = this.spr.y - 27.0 + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            icon2.posChanged = true;
            icon2.x = sprX;
            icon2.posChanged = true;
            icon2.y = var43;
            var icon3: Icon = this.icon;
            icon3.posChanged = true;
            icon3.scaleX = this.spr.scaleX;
            var icon4: Icon = this.icon;
            icon4.posChanged = true;
            icon4.scaleY = this.spr.scaleY;
            var icon5: Icon = this.icon;
            var var54: Float = this.icon.rotation;
            while (var54 < -3.141592653589793) {
                var54 += 6.283185307179586;
            }
            while (var54 > 3.141592653589793) {
                var54 -= 6.283185307179586;
            }
            icon5.posChanged = true;
            icon5.rotation = var54;
        }
        var glowsLength: Int = this.glows.length;
        for (i in 0...glowsLength) {
            e = this.glows[i];
            if (this.item != null) {
                var78 = 0.7 + 0.2 * Math.sin(6.28 * i / this.glows.length + pr.Game.ME.ftime * 0.04);
                e.posChanged = true;
                e.scaleX = var78;
                var99 = 0.8 + 0.3 * Math.sin(0.5 + 3.14 * i / this.glows.length + pr.Game.ME.ftime * 0.04);
                e.posChanged = true;
                e.scaleY = var99;
            } else {
                e.posChanged = true;
                e.scaleX *= 0.96;
                e.posChanged = true;
                e.scaleY *= 0.94;
            }
            e.posChanged = true;
            e.x = (this.cx + this.xr) * 24.0;
            e.posChanged = true;
            e.y = (this.cy + this.yr) * 24.0 - 23.0;
        }
        if (this.item != null) {
            var cd2: tool.Cooldown = this.cd;
            var var128: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(423624704)) {
                var25 = true;
            } else {
                var135 = Math.ffloor(var128 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 == null || var135 >= get2.frames || !false) {
                    if (var135 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var135;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(423624704, var135);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var25 = false;
            }
            var153 = !var25;
        } else {
            var153 = false;
        }
        if (var153) {
            this._level.fx.upgradeShrine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 40.8, this.getColor());
        }
    }

    public function breakIt(): Void {
        var pivot2: SpritePivot;
        var var91: LibGroup;
        var var93: LibGroup;
        var var96: FrameData;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_scroll_breakglass.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.fx.brokenGlass((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.icon.set_visible(false);
        if (HUD.ME != null && HUD.ME.minimap != null) {
            HUD.ME.minimap.stopTracking(this);
        }
        super.removeAllLights(false);
        this.item = null;
        var spr2: HSprite = this.spr;
        var brokenId2: String = this.brokenId;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (brokenId2 == null) {
                spr2.groupName = null;
                spr2.group = null;
                spr2.frameData = null;
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (brokenId2 != null && brokenId2 != spr2.groupName) {
            spr2.groupName = brokenId2;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var91 = lib3.currentGroup;
            } else {
                var91 = lib3.groups.get(groupName2);
            }
            spr2.group = var91;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var93 = lib2.currentGroup;
            } else {
                var93 = lib2.groups.get(groupName3);
            }
            if (var93 == null) {
                var96 = null;
            } else {
                var96 = var93.frames[0];
            }
            spr2.frameData = var96;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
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
        var var5: LevelMap;
        var var73: LevelMap;
        var cx2: Int;
        var var75: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var98: LevelMap;
        var var100: Int;
        var var101: Int;
        var var118: LevelMap;
        var var121: LevelMap;
        var byCx: Int;
        var var126: Int;
        var byYr: Float;
        var var146: LevelMap;
        var groundYr2: Float;
        var var26: Bool;
        var var158: LevelMap;
        var var160: Int;
        var var161: Int;
        var var178: Bool;
        var var27: Null<Int>;
        var var28: Entity;
        var var32: Bool;
        var var181: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var213: Bool;
        var var254: Int;
        var var255: Int;
        var var256: Int;
        var var40: Int;
        var var258: LevelMap;
        var var291: LevelMap;
        var var45: Bool;
        var var345: LevelMap;
        var var347: Int;
        var var350: Int;
        var var48: Bool;
        var var49: SpotFlags;
        var var355: Int;
        var var361: LevelMap;
        var var22: LevelMap;
        var var52: Bool;
        var var452: LevelMap;
        var var454: Int;
        var var457: Int;
        var var53: Bool;
        var var462: SpotFlags;
        var var466: Int;
        var var471: Bool;
        var var474: Int;
        var var475: Int;
        var var477: Int;
        var var479: Int;
        var var480: Bool;
        var var481: Int;
        var var482: Int;
        var var483: Int;
        var var484: Int;
        var var486: Int;
        var var490: Int;
        var var57: Int;
        var var58: Int;
        var var491: Bool;
        var var60: Int;
        var var494: LevelMap;
        var wid2: Int;
        var var513: Bool;
        var wid3: Int;
        var var527: LevelMap;
        var var66: Bool;
        var var581: LevelMap;
        var var583: Int;
        var wid4: Int;
        var var586: Int;
        var var68: Bool;
        var var591: SpotFlags;
        var var595: Int;
        var var601: Int;
        var var607: Int;
        var var610: LevelMap;
        var wid5: Int;
        var var632: Bool;
        var wid6: Int;
        var var646: LevelMap;
        var var701: Bool;
        var var703: LevelMap;
        var var705: Int;
        var wid7: Int;
        var var708: Int;
        var var711: Bool;
        var var714: SpotFlags;
        var var718: Int;
        var var724: Int;
        var var728: Int;
        var var729: Int;
        var var730: Int;
        var var731: Int;
        var var69: ((Int, Int) -> Bool);
        var var735: Int;
        var var736: Int;
        var var738: Int;
        var var740: Int;
        var var741: Bool;
        var var742: Int;
        var var743: Int;
        var var744: Int;
        var var745: Int;
        var var749: Int;
        var var753: Int;
        var var754: Int;
        var var755: Int;
        var var756: Bool;
        var var759: Int;
        var var763: Int;
        var var769: Int;
        var var773: Int;
        var var778: LevelMap;
        var var791: Int;
        if (super.canBeActivated(by) && this.item != null) {
            if (this._level != null) {
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    if (this._level == null) {
                        var73 = null;
                    } else {
                        var73 = this._level.map;
                    }
                    cx2 = this.cx;
                    var75 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var73.wid || var75 < 0 || var75 >= var73.hei || var73.collisions[cx2 + var75 * var73.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var98 = null;
                                } else {
                                    var98 = this._level.map;
                                }
                                var100 = this.cx;
                                var101 = this.cy;
                                var20 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var98 = null;
                            } else {
                                var98 = this._level.map;
                            }
                            var100 = this.cx;
                            var101 = this.cy;
                            var20 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            if (by._level != null) {
                if (by._level == null) {
                    var118 = null;
                } else {
                    var118 = by._level.map;
                }
                if (var118 != null) {
                    if (by._level == null) {
                        var121 = null;
                    } else {
                        var121 = by._level.map;
                    }
                    byCx = by.cx;
                    var126 = by.cy + 1;
                    if (byCx < 0 || byCx >= var121.wid || var126 < 0 || var126 >= var121.hei || var121.collisions[byCx + var126 * var121.wid] & 1 != 0) {
                        byYr = by.yr;
                        if (by._level == null) {
                            var146 = null;
                        } else {
                            var146 = by._level.map;
                        }
                        groundYr2 = var146.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr2 && by.dy == 0.0) {
                            var26 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var158 = null;
                                } else {
                                    var158 = by._level.map;
                                }
                                var160 = by.cx;
                                var161 = by.cy;
                                var26 = var160 >= 0 && var160 < var158.wid && var161 >= 0 && var161 < var158.hei && var158.collisions[var160 + var161 * var158.wid] & 512 != 0;
                            } else {
                                var26 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var158 = null;
                            } else {
                                var158 = by._level.map;
                            }
                            var160 = by.cx;
                            var161 = by.cy;
                            var26 = var160 >= 0 && var160 < var158.wid && var161 >= 0 && var161 < var158.hei && var158.collisions[var160 + var161 * var158.wid] & 512 != 0;
                        } else {
                            var26 = false;
                        }
                    }
                } else {
                    var26 = false;
                }
            } else {
                var26 = false;
            }
        } else {
            var26 = false;
        }
        if (var26) {
            var178 = false;
            var27 = null;
            var28 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var32 = false;
            } else {
                if (by._level == null) {
                    var181 = null;
                } else {
                    var181 = by._level.map;
                }
                cx3 = this.cx;
                cy2 = this.cy;
                var32 = cx3 < 0 || cx3 >= var181.wid || cy2 < 0 || cy2 >= var181.hei || var181.collisions[cx3 + cy2 * var181.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var32) {
            var213 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
        } else {
            var var222: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var var233: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var var242: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var253: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (var27 != null) {
                var254 = var222;
                var255 = var233;
                var256 = var242;
                var40 = var253;
                if (by._level == null) {
                    var258 = null;
                } else {
                    var258 = by._level.map;
                }
                if (var222 >= 0 && var222 < var258.wid && var233 >= 0 && var233 < var258.hei) {
                    if (var222 < 0 || var222 >= var258.wid || var233 < 0 || var233 >= var258.hei || var258.collisions[var222 + var233 * var258.wid] & 1 != 0 && var258.collisions[var222 + var233 * var258.wid] & 4 == 0) {
                        if (var178) {
                            if (by._level == null) {
                                var291 = null;
                            } else {
                                var291 = by._level.map;
                            }
                            if (var222 >= 0 && var222 < var291.wid && var233 >= 0 && var233 < var291.hei) {
                                if (var291.collisions[var222 + var233 * var291.wid] & 8 != 0) {
                                    if (var222 < 0 || var222 >= var291.wid || var233 + 1 < 0 || var233 + 1 >= var291.hei || var291.collisions[var222 + (var233 + 1) * var291.wid] & 1 != 0) {
                                        var45 = var222 >= 0 && var222 < var291.wid && var233 - 1 >= 0 && var233 - 1 < var291.hei && var291.collisions[var222 + (var233 - 1) * var291.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    } else {
                        var45 = true;
                    }
                } else {
                    if (var178) {
                        if (by._level == null) {
                            var291 = null;
                        } else {
                            var291 = by._level.map;
                        }
                        if (var222 >= 0 && var222 < var291.wid && var233 >= 0 && var233 < var291.hei) {
                            if (var291.collisions[var222 + var233 * var291.wid] & 8 != 0) {
                                if (var222 < 0 || var222 >= var291.wid || var233 + 1 < 0 || var233 + 1 >= var291.hei || var291.collisions[var222 + (var233 + 1) * var291.wid] & 1 != 0) {
                                    var45 = var222 >= 0 && var222 < var291.wid && var233 - 1 >= 0 && var233 - 1 < var291.hei && var291.collisions[var222 + (var233 - 1) * var291.wid] & 512 != 0;
                                } else {
                                    var45 = true;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    } else {
                        var45 = false;
                    }
                }
                if (!var45) {
                    if (by._level == null) {
                        var345 = null;
                    } else {
                        var345 = by._level.map;
                    }
                    var347 = cast(var27, Int);
                    var350 = var222 + var233 * var345.wid;
                    if (var350 >= var345.fastSpots.length) {
                        var48 = false;
                    } else {
                        var49 = var345.fastSpots[var350];
                        if (var49 != null) {
                            if (var347 > 31) {
                                var355 = var49.high;
                            } else {
                                var355 = var49.low;
                            }
                            var48 = var355 & 1 << var347 != 0;
                        } else {
                            var48 = false;
                        }
                    }
                } else {
                    var48 = true;
                }
                if (var48) {
                    if (by._level == null) {
                        var361 = null;
                    } else {
                        var361 = by._level.map;
                    }
                    if (var242 >= 0 && var242 < var361.wid && var253 >= 0 && var253 < var361.hei) {
                        if (var242 < 0 || var242 >= var361.wid || var253 < 0 || var253 >= var361.hei || var361.collisions[var242 + var253 * var361.wid] & 1 != 0 && var361.collisions[var242 + var253 * var361.wid] & 4 == 0) {
                            if (var178) {
                                if (by._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = by._level.map;
                                }
                                if (var242 >= 0 && var242 < var22.wid && var253 >= 0 && var253 < var22.hei) {
                                    if (var22.collisions[var242 + var253 * var22.wid] & 8 != 0) {
                                        if (var242 < 0 || var242 >= var22.wid || var253 + 1 < 0 || var253 + 1 >= var22.hei || var22.collisions[var242 + (var253 + 1) * var22.wid] & 1 != 0) {
                                            var52 = var242 >= 0 && var242 < var22.wid && var253 - 1 >= 0 && var253 - 1 < var22.hei && var22.collisions[var242 + (var253 - 1) * var22.wid] & 512 != 0;
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = false;
                            }
                        } else {
                            var52 = true;
                        }
                    } else {
                        if (var178) {
                            if (by._level == null) {
                                var22 = null;
                            } else {
                                var22 = by._level.map;
                            }
                            if (var242 >= 0 && var242 < var22.wid && var253 >= 0 && var253 < var22.hei) {
                                if (var22.collisions[var242 + var253 * var22.wid] & 8 != 0) {
                                    if (var242 < 0 || var242 >= var22.wid || var253 + 1 < 0 || var253 + 1 >= var22.hei || var22.collisions[var242 + (var253 + 1) * var22.wid] & 1 != 0) {
                                        var52 = var242 >= 0 && var242 < var22.wid && var253 - 1 >= 0 && var253 - 1 < var22.hei && var22.collisions[var242 + (var253 - 1) * var22.wid] & 512 != 0;
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = false;
                            }
                        } else {
                            var52 = false;
                        }
                    }
                    if (!var52) {
                        if (by._level == null) {
                            var452 = null;
                        } else {
                            var452 = by._level.map;
                        }
                        var454 = cast(var27, Int);
                        var457 = var242 + var253 * var452.wid;
                        if (var457 >= var452.fastSpots.length) {
                            var53 = false;
                        } else {
                            var462 = var452.fastSpots[var457];
                            if (var462 != null) {
                                if (var454 > 31) {
                                    var466 = var462.high;
                                } else {
                                    var466 = var462.low;
                                }
                                var53 = var466 & 1 << var454 != 0;
                            } else {
                                var53 = false;
                            }
                        }
                    } else {
                        var53 = true;
                    }
                    var471 = !var53;
                } else {
                    var471 = true;
                }
                if (var471) {
                    var213 = false;
                } else {
                    var474 = var253 - var233;
                    var475 = var242 - var222;
                    var477 = (var474 < 0 ? -var474 : var474);
                    var479 = (var475 < 0 ? -var475 : var475);
                    var480 = var477 > var479;
                    if (var477 > var479) {
                        var254 = var233;
                        var255 = var222;
                        var256 = var253;
                        var40 = var242;
                    }
                    if (var256 < var254) {
                        var481 = var254;
                        var254 = var256;
                        var256 = var481;
                        var482 = var255;
                        var255 = var40;
                        var40 = var482;
                    }
                    var483 = var256 - var254;
                    var484 = var40 - var255;
                    var486 = Math.floor((var40 - var255 < 0 ? -var484 : var484));
                    var490 = Math.floor(var483 / 2.0);
                    var57 = var255;
                    var58 = (var255 < var40 ? 1 : -1);
                    var491 = true;
                    if (var480) {
                        var60 = var256 + 1;
                        for (var492 in var254...var60) {
                            if (var28._level == null) {
                                var494 = null;
                            } else {
                                var494 = var28._level.map;
                            }
                            if (var57 >= 0 && var57 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                if (var57 >= 0 && var57 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                    wid2 = var494.wid;
                                    var513 = var494.collisions[var57 + var492 * var494.wid] & 1 != 0;
                                } else {
                                    var513 = true;
                                }
                                if (var513) {
                                    wid3 = var494.wid;
                                    if (var494.collisions[var57 + var492 * var494.wid] & 4 == 0) {
                                        if (var178) {
                                            if (var28._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var28._level.map;
                                            }
                                            if (var57 >= 0 && var57 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                                if (var527.collisions[var57 + var492 * var527.wid] & 8 != 0) {
                                                    if (var57 < 0 || var57 >= var527.wid || var492 + 1 < 0 || var492 + 1 >= var527.hei || var527.collisions[var57 + (var492 + 1) * var527.wid] & 1 != 0) {
                                                        var66 = var57 >= 0 && var57 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var57 + (var492 - 1) * var527.wid] & 512 != 0;
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = true;
                                    }
                                } else {
                                    var66 = true;
                                }
                            } else {
                                if (var178) {
                                    if (var28._level == null) {
                                        var527 = null;
                                    } else {
                                        var527 = var28._level.map;
                                    }
                                    if (var57 >= 0 && var57 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                        if (var527.collisions[var57 + var492 * var527.wid] & 8 != 0) {
                                            if (var57 < 0 || var57 >= var527.wid || var492 + 1 < 0 || var492 + 1 >= var527.hei || var527.collisions[var57 + (var492 + 1) * var527.wid] & 1 != 0) {
                                                var66 = var57 >= 0 && var57 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var57 + (var492 - 1) * var527.wid] & 512 != 0;
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                } else {
                                    var66 = false;
                                }
                            }
                            if (!var66) {
                                if (var28._level == null) {
                                    var581 = null;
                                } else {
                                    var581 = var28._level.map;
                                }
                                var583 = cast(var27, Int);
                                wid4 = var581.wid;
                                var586 = var57 + var492 * var581.wid;
                                if (var586 >= var581.fastSpots.length) {
                                    var68 = false;
                                } else {
                                    var591 = var581.fastSpots[var586];
                                    if (var591 != null) {
                                        if (var583 > 31) {
                                            var595 = var591.high;
                                        } else {
                                            var595 = var591.low;
                                        }
                                        var68 = var595 & 1 << var583 != 0;
                                    } else {
                                        var68 = false;
                                    }
                                }
                            } else {
                                var68 = true;
                            }
                            if (!var68) {
                                var491 = false;
                                break;
                            }
                            var601 = var490 - var486;
                            var490 = var601;
                            if (var601 < 0) {
                                var57 += var58;
                                var490 += var483;
                            }
                        }
                    } else {
                        var607 = var256 + 1;
                        for (var608 in var254...var607) {
                            if (var28._level == null) {
                                var610 = null;
                            } else {
                                var610 = var28._level.map;
                            }
                            if (var608 >= 0 && var608 < var610.wid && var57 >= 0 && var57 < var610.hei) {
                                if (var608 >= 0 && var608 < var610.wid && var57 >= 0 && var57 < var610.hei) {
                                    wid5 = var610.wid;
                                    var632 = var610.collisions[var608 + var57 * var610.wid] & 1 != 0;
                                } else {
                                    var632 = true;
                                }
                                if (var632) {
                                    wid6 = var610.wid;
                                    if (var610.collisions[var608 + var57 * var610.wid] & 4 == 0) {
                                        if (var178) {
                                            if (var28._level == null) {
                                                var646 = null;
                                            } else {
                                                var646 = var28._level.map;
                                            }
                                            if (var608 >= 0 && var608 < var646.wid && var57 >= 0 && var57 < var646.hei) {
                                                if (var646.collisions[var608 + var57 * var646.wid] & 8 != 0) {
                                                    if (var608 < 0 || var608 >= var646.wid || var57 + 1 < 0 || var57 + 1 >= var646.hei || var646.collisions[var608 + (var57 + 1) * var646.wid] & 1 != 0) {
                                                        var701 = var608 >= 0 && var608 < var646.wid && var57 - 1 >= 0 && var57 - 1 < var646.hei && var646.collisions[var608 + (var57 - 1) * var646.wid] & 512 != 0;
                                                    } else {
                                                        var701 = true;
                                                    }
                                                } else {
                                                    var701 = false;
                                                }
                                            } else {
                                                var701 = false;
                                            }
                                        } else {
                                            var701 = false;
                                        }
                                    } else {
                                        var701 = true;
                                    }
                                } else {
                                    var701 = true;
                                }
                            } else {
                                if (var178) {
                                    if (var28._level == null) {
                                        var646 = null;
                                    } else {
                                        var646 = var28._level.map;
                                    }
                                    if (var608 >= 0 && var608 < var646.wid && var57 >= 0 && var57 < var646.hei) {
                                        if (var646.collisions[var608 + var57 * var646.wid] & 8 != 0) {
                                            if (var608 < 0 || var608 >= var646.wid || var57 + 1 < 0 || var57 + 1 >= var646.hei || var646.collisions[var608 + (var57 + 1) * var646.wid] & 1 != 0) {
                                                var701 = var608 >= 0 && var608 < var646.wid && var57 - 1 >= 0 && var57 - 1 < var646.hei && var646.collisions[var608 + (var57 - 1) * var646.wid] & 512 != 0;
                                            } else {
                                                var701 = true;
                                            }
                                        } else {
                                            var701 = false;
                                        }
                                    } else {
                                        var701 = false;
                                    }
                                } else {
                                    var701 = false;
                                }
                            }
                            if (!var701) {
                                if (var28._level == null) {
                                    var703 = null;
                                } else {
                                    var703 = var28._level.map;
                                }
                                var705 = cast(var27, Int);
                                wid7 = var703.wid;
                                var708 = var608 + var57 * var703.wid;
                                if (var708 >= var703.fastSpots.length) {
                                    var711 = false;
                                } else {
                                    var714 = var703.fastSpots[var708];
                                    if (var714 != null) {
                                        if (var705 > 31) {
                                            var718 = var714.high;
                                        } else {
                                            var718 = var714.low;
                                        }
                                        var711 = var718 & 1 << var705 != 0;
                                    } else {
                                        var711 = false;
                                    }
                                }
                            } else {
                                var711 = true;
                            }
                            if (!var711) {
                                var491 = false;
                                break;
                            }
                            var724 = var490 - var486;
                            var490 = var724;
                            if (var724 < 0) {
                                var57 += var58;
                                var490 += var483;
                            }
                        }
                    }
                    var213 = var491;
                }
            } else {
                var728 = var222;
                var729 = var233;
                var730 = var242;
                var731 = var253;
                if (var178) {
                    var69 = by.isPositionEmptyWithoutOneWay;
                } else {
                    var69 = by.isPositionEmpty;
                }
                if (var69(var222, var233) && var69(var242, var253)) {
                    var735 = var253 - var233;
                    var736 = var242 - var222;
                    var738 = (var735 < 0 ? -var735 : var735);
                    var740 = (var736 < 0 ? -var736 : var736);
                    var741 = var738 > var740;
                    if (var738 > var740) {
                        var728 = var233;
                        var729 = var222;
                        var730 = var253;
                        var731 = var242;
                    }
                    if (var730 < var728) {
                        var742 = var728;
                        var728 = var730;
                        var730 = var742;
                        var743 = var729;
                        var729 = var731;
                        var731 = var743;
                    }
                    var744 = var730 - var728;
                    var745 = var731 - var729;
                    var749 = Math.floor((var731 - var729 < 0 ? -var745 : var745));
                    var753 = Math.floor(var744 / 2.0);
                    var754 = var729;
                    var755 = (var729 < var731 ? 1 : -1);
                    var756 = true;
                    if (var741) {
                        var759 = var730 + 1;
                        for (var760 in var728...var759) {
                            if (!var69(var754, var760)) {
                                var756 = false;
                                break;
                            }
                            var763 = var753 - var749;
                            var753 = var763;
                            if (var763 < 0) {
                                var754 += var755;
                                var753 += var744;
                            }
                        }
                    } else {
                        var769 = var730 + 1;
                        for (var770 in var728...var769) {
                            if (!var69(var770, var754)) {
                                var756 = false;
                                break;
                            }
                            var773 = var753 - var749;
                            var753 = var773;
                            if (var773 < 0) {
                                var754 += var755;
                                var753 += var744;
                            }
                        }
                    }
                    var213 = var756;
                } else {
                    var213 = false;
                }
            }
        }
        if (!var213) {
            if (this._level == null) {
                var778 = null;
            } else {
                var778 = this._level.map;
            }
        } else {
            return true;
        }
        var cx4: Int = this.cx;
        var cy3: Int = this.cy;
        if (cx4 >= 0 && cx4 < var778.wid && cy3 >= 0 && cy3 < var778.hei) {
            var791 = var778.collisions[cx4 + cy3 * var778.wid];
        } else {
            return true;
        }
        return var791 & 1 != 0;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var17: String = "";
        var itemKind2: tool.InventItemKind;
        var var20: Bool;
        var itemKind3: tool.InventItemKind;
        var var21: Bool;
        var itemKind4: tool.InventItemKind;
        var var22: Bool;
        super.onActivate(by, lp);
        if (this._level.game.isScoring()) {
            new TierItemFoundScoring(by, this, this.item, this.icon.x, this.icon.y, null);
        } else {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam101):
                    var17 = enumParam101;
                case Active(enumParam102):
                    var17 = enumParam102;
                case Talisman(enumParam103):
                    var17 = enumParam103;
                case BagItem(enumParam104):
                    var17 = enumParam104;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam105):
                    var17 = enumParam105;
                case PreciousLoot(enumParam106):
                    var17 = enumParam106;
                case Meta(enumParam107):
                    var17 = enumParam107;
                case Perk(enumParam108):
                    var17 = enumParam108;
                case Skin(enumParam109):
                    var17 = enumParam109;
                case Head(enumParam110):
                    var17 = enumParam110;
                case Aspect(enumParam111):
                    var17 = enumParam111;
                case BossRushStatueUnlock(enumParam112):
                    var17 = enumParam112;
            }
            var var18: String = "TwitchAnyUp";
            if (var17 != "TwitchAnyUp") {
                itemKind2 = this.item.kind;
                switch (itemKind2) {
                    case Weapon(enumParam113):
                        var18 = enumParam113;
                    case Active(enumParam114):
                        var18 = enumParam114;
                    case Talisman(enumParam115):
                        var18 = enumParam115;
                    case BagItem(enumParam116):
                        var18 = enumParam116;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam117):
                        var18 = enumParam117;
                    case PreciousLoot(enumParam118):
                        var18 = enumParam118;
                    case Meta(enumParam119):
                        var18 = enumParam119;
                    case Perk(enumParam120):
                        var18 = enumParam120;
                    case Skin(enumParam121):
                        var18 = enumParam121;
                    case Head(enumParam122):
                        var18 = enumParam122;
                    case Aspect(enumParam123):
                        var18 = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        var18 = enumParam124;
                }
                var20 = var18 == "TwitchBTUp";
            } else {
                var20 = true;
            }
            if (!var20) {
                itemKind3 = this.item.kind;
                switch (itemKind3) {
                    case Weapon(enumParam125):
                        var18 = enumParam125;
                    case Active(enumParam126):
                        var18 = enumParam126;
                    case Talisman(enumParam127):
                        var18 = enumParam127;
                    case BagItem(enumParam128):
                        var18 = enumParam128;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam129):
                        var18 = enumParam129;
                    case PreciousLoot(enumParam130):
                        var18 = enumParam130;
                    case Meta(enumParam131):
                        var18 = enumParam131;
                    case Perk(enumParam132):
                        var18 = enumParam132;
                    case Skin(enumParam133):
                        var18 = enumParam133;
                    case Head(enumParam134):
                        var18 = enumParam134;
                    case Aspect(enumParam135):
                        var18 = enumParam135;
                    case BossRushStatueUnlock(enumParam136):
                        var18 = enumParam136;
                }
                var21 = var18 == "TwitchBSUp";
            } else {
                var21 = true;
            }
            if (!var21) {
                itemKind4 = this.item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam137):
                        var18 = enumParam137;
                    case Active(enumParam138):
                        var18 = enumParam138;
                    case Talisman(enumParam139):
                        var18 = enumParam139;
                    case BagItem(enumParam140):
                        var18 = enumParam140;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam141):
                        var18 = enumParam141;
                    case PreciousLoot(enumParam142):
                        var18 = enumParam142;
                    case Meta(enumParam143):
                        var18 = enumParam143;
                    case Perk(enumParam144):
                        var18 = enumParam144;
                    case Skin(enumParam145):
                        var18 = enumParam145;
                    case Head(enumParam146):
                        var18 = enumParam146;
                    case Aspect(enumParam147):
                        var18 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        var18 = enumParam148;
                }
                var22 = var18 == "TwitchTSUp";
            } else {
                var22 = true;
            }
            if (var22) {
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

    public override function getCLID(): Int {
        return en.inter.UpgradeShrine.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var bytesAlignBuffer4: hl.Bytes;
        var bytesAlignBuffer5: hl.Bytes;
        var out13: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out14: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out15: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var floatCpt2: Float = this.floatCpt;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), floatCpt2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, floatCpt2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var var38: Int = (this.landed ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out3.b);
        var pos2: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos2 + 1;
        b2[pos2] = var38;
        var dr2: Float = this.dr;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), dr2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, dr2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var rspd2: Float = this.rspd;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), rspd2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, rspd2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        if (this.dxAfterFloat == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = 1;
            var dxAfterFloat2: Float = cast(this.dxAfterFloat, Float);
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            if ((@:privateAccess out8.pos) & 3 == 0) {
                (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), dxAfterFloat2);
            } else {
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, dxAfterFloat2);
                ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out8.pos += 4;
        }
        if (this.dyAfterFloat == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = 1;
            var dyAfterFloat2: Float = cast(this.dyAfterFloat, Float);
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            if ((@:privateAccess out11.pos) & 3 == 0) {
                (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), dyAfterFloat2);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, dyAfterFloat2);
                ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out11.pos += 4;
        }
        var brokenId2: String = this.brokenId;
        if (brokenId2 == null) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out12.b);
            var pos7: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos7 + 1;
            b7[pos7] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(brokenId2, null);
            var var205: Int = ofString2.length + 1;
            if (var205 >= 0 && var205 < 128) {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b8 = (@:privateAccess out13.b);
                pos8 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos8 + 1;
                b8[pos8] = var205;
            } else {
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b9 = (@:privateAccess out14.b);
                pos9 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos9 + 1;
                b9[pos9] = 128;
                out15 = __ctx.out;
                if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                    (@:privateAccess out15.__expand(0));
                }
                (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), var205);
                @:privateAccess out15.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("floatCpt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("landed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("rspd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dxAfterFloat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("dyAfterFloat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("brokenId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.UpgradeShrine.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.landed = false;
        this.dr = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var18: String;
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.floatCpt = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.landed = input2.get(inPos2) != 0;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rspd = float3;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var41: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        if (input3.get(inPos3) == 0) {
            this.dxAfterFloat = null;
        } else {
            var float4: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.dxAfterFloat = float4;
        }
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var53: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        if (input4.get(inPos4) == 0) {
            this.dyAfterFloat = null;
        } else {
            var float5: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.dyAfterFloat = float5;
        }
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var67: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var69: Int = input5.get(inPos5);
        if (var69 == 128) {
            var69 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var69 == 0) {
            var18 = null;
        } else {
            var18 = __ctx.input.getString(__ctx.inPos, var69 - 1, null);
            __ctx.inPos += var69 - 1;
        }
        this.brokenId = var18;
    }
}
