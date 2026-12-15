// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.UIBox;
import ui.icon.Icon;

import libs.Process as Pkg_libs_Process;
import libs.misc.TType;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.TierSelect.TierInfo as Pkg_ui_TierSelect_TierInfo;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_24360;
enum __ClosureCtx_24352 {
    Ctx(arg0: Int, arg1: Float, arg2: Array<Float>, arg3: Array<Int>, arg4: Array<Int>, arg5: Array<Float>, arg6: TierInfo);
}

class TierInfo {
    public var hero: en.Hero;
    public var wrapper: h2d.Layers;
    public var box: UIBox;
    public var fName: h2d.Flow;
    public var wid: Int;
    public var hei: Int;
    public var ii: tool.InventItem;
    public var tier: String;
    public var inter: h2d.Interactive;
    public var brutIncrease: Int;
    public var tactIncrease: Int;
    public var survIncrease: Int;
    public var scroll: HSprite;
    public var mainInfo: Text;
    public var descInfo: Text;

    public function new(parent: h2d.Flow, hero: en.Hero, wid: Int, hei: Int, ii: tool.InventItem, mainTier: String) {
        var var33: String = "";
        var onlyName: String;
        var var314: String;
        var var49: String = "";
        var onlyName2: String;
        var var322: String;
        var onlyName3: String;
        var var331: String;
        var onlyName4: String;
        var var340: String;
        var onlyName5: String;
        var var350: String;
        var onlyName6: String;
        var var359: String;
        var onlyName7: String;
        var var368: String;
        var onlyName8: String;
        var var377: String;
        var onlyName9: String;
        var var386: String;
        var onlyName10: String;
        var var395: String;
        var onlyName11: String;
        var var404: String;
        var onlyName12: String;
        var var413: String;
        var langT2: GetText;
        var iiKind3: tool.InventItemKind;
        var onlyName13: String;
        var var431: String;
        var var50: String = "";
        var onlyName14: String;
        var var439: String;
        var onlyName15: String;
        var var448: String;
        var onlyName16: String;
        var var457: String;
        var onlyName17: String;
        var var467: String;
        var onlyName18: String;
        var var476: String;
        var onlyName19: String;
        var var485: String;
        var onlyName20: String;
        var var494: String;
        var onlyName21: String;
        var var503: String;
        var onlyName22: String;
        var var512: String;
        var onlyName23: String;
        var var521: String;
        var onlyName24: String;
        var var530: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var var83: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind5: tool.InventItemKind;
        var tier12: String;
        var langT3: GetText;
        var iiKind6: tool.InventItemKind;
        var onlyName25: String;
        var var586: String;
        var var51: String = "";
        var onlyName26: String;
        var var594: String;
        var onlyName27: String;
        var var603: String;
        var onlyName28: String;
        var var612: String;
        var onlyName29: String;
        var var622: String;
        var onlyName30: String;
        var var631: String;
        var onlyName31: String;
        var var640: String;
        var onlyName32: String;
        var var649: String;
        var onlyName33: String;
        var var658: String;
        var onlyName34: String;
        var var667: String;
        var onlyName35: String;
        var var676: String;
        var onlyName36: String;
        var var685: String;
        var langT4: GetText;
        var iiKind7: tool.InventItemKind;
        var onlyName37: String;
        var var702: String;
        var onlyName38: String;
        var var711: String;
        var onlyName39: String;
        var var720: String;
        var onlyName40: String;
        var var729: String;
        var onlyName41: String;
        var var739: String;
        var onlyName42: String;
        var var748: String;
        var onlyName43: String;
        var var757: String;
        var onlyName44: String;
        var var766: String;
        var onlyName45: String;
        var var775: String;
        var onlyName46: String;
        var var784: String;
        var onlyName47: String;
        var var793: String;
        var onlyName48: String;
        var var802: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind8: tool.InventItemKind;
        var var110: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind9: tool.InventItemKind;
        var langT5: GetText;
        var iiKind10: tool.InventItemKind;
        var onlyName49: String;
        var var864: String;
        var onlyName50: String;
        var var873: String;
        var onlyName51: String;
        var var882: String;
        var onlyName52: String;
        var var891: String;
        var onlyName53: String;
        var var901: String;
        var onlyName54: String;
        var var910: String;
        var onlyName55: String;
        var var919: String;
        var onlyName56: String;
        var var928: String;
        var onlyName57: String;
        var var937: String;
        var onlyName58: String;
        var var946: String;
        var onlyName59: String;
        var var955: String;
        var onlyName60: String;
        var var964: String;
        var langT6: GetText;
        var iiKind11: tool.InventItemKind;
        var onlyName61: String;
        var var981: String;
        var onlyName62: String;
        var var990: String;
        var onlyName63: String;
        var var999: String;
        var onlyName64: String;
        var var1008: String;
        var onlyName65: String;
        var var1018: String;
        var onlyName66: String;
        var var1027: String;
        var onlyName67: String;
        var var1036: String;
        var onlyName68: String;
        var var1045: String;
        var onlyName69: String;
        var var1054: String;
        var onlyName70: String;
        var var1063: String;
        var onlyName71: String;
        var var1072: String;
        var onlyName72: String;
        var var1081: String;
        var langT7: GetText;
        var iiKind12: tool.InventItemKind;
        var onlyName73: String;
        var var1098: String;
        var onlyName74: String;
        var var1107: String;
        var onlyName75: String;
        var var1116: String;
        var onlyName76: String;
        var var1125: String;
        var onlyName77: String;
        var var1135: String;
        var onlyName78: String;
        var var1144: String;
        var onlyName79: String;
        var var1153: String;
        var onlyName80: String;
        var var1162: String;
        var onlyName81: String;
        var var1171: String;
        var onlyName82: String;
        var var1180: String;
        var onlyName83: String;
        var var1189: String;
        var onlyName84: String;
        var var1198: String;
        var iiKind13: tool.InventItemKind;
        var onlyName85: String;
        var var1211: String;
        var onlyName86: String;
        var var1219: String;
        var onlyName87: String;
        var var1227: String;
        var onlyName88: String;
        var var1235: String;
        var onlyName89: String;
        var var1243: String;
        var onlyName90: String;
        var var1251: String;
        var onlyName91: String;
        var var1259: String;
        var onlyName92: String;
        var var1267: String;
        var onlyName93: String;
        var var1275: String;
        var onlyName94: String;
        var var1283: String;
        var onlyName95: String;
        var var1291: String;
        var onlyName96: String;
        var var1299: String;
        var langT8: GetText;
        var iiKind14: tool.InventItemKind;
        var onlyName97: String;
        var var1312: String;
        var onlyName98: String;
        var var1321: String;
        var onlyName99: String;
        var var1330: String;
        var onlyName100: String;
        var var1339: String;
        var onlyName101: String;
        var var1349: String;
        var onlyName102: String;
        var var1358: String;
        var onlyName103: String;
        var var1367: String;
        var onlyName104: String;
        var var1376: String;
        var onlyName105: String;
        var var1385: String;
        var onlyName106: String;
        var var1394: String;
        var onlyName107: String;
        var var1403: String;
        var onlyName108: String;
        var var1412: String;
        var langT9: GetText;
        var iiKind15: tool.InventItemKind;
        var onlyName109: String;
        var var1429: String;
        var onlyName110: String;
        var var1438: String;
        var onlyName111: String;
        var var1447: String;
        var onlyName112: String;
        var var1456: String;
        var onlyName113: String;
        var var1466: String;
        var onlyName114: String;
        var var1475: String;
        var onlyName115: String;
        var var1484: String;
        var onlyName116: String;
        var var1493: String;
        var onlyName117: String;
        var var1502: String;
        var onlyName118: String;
        var var1511: String;
        var onlyName119: String;
        var var1520: String;
        var onlyName120: String;
        var var1529: String;
        var langT10: GetText;
        var iiKind16: tool.InventItemKind;
        var onlyName121: String;
        var var1545: String;
        var onlyName122: String;
        var var1554: String;
        var onlyName123: String;
        var var1563: String;
        var onlyName124: String;
        var var1572: String;
        var onlyName125: String;
        var var1582: String;
        var onlyName126: String;
        var var1591: String;
        var onlyName127: String;
        var var1600: String;
        var onlyName128: String;
        var var1609: String;
        var onlyName129: String;
        var var1618: String;
        var onlyName130: String;
        var var1627: String;
        var onlyName131: String;
        var var1636: String;
        var onlyName132: String;
        var var1645: String;
        var iiKind17: tool.InventItemKind;
        var var1658: String;
        var var1666: String;
        var var1674: String;
        var var1682: String;
        var var1691: String;
        var var1699: String;
        var var1707: String;
        var var1715: String;
        var var1723: String;
        var var1731: String;
        var var1739: String;
        var var1747: String;
        var var221: h2d.col.IPoint;
        var var1857: h2d.col.IPoint;
        var var1923: h2d.col.IPoint;
        var var217: Int;
        var var2058: h2d.col.IPoint;
        var var2126: h2d.col.IPoint;
        var var2414: h2d.col.IPoint;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind18: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var2548: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var isAffectedByTier2: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind19: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var var2572: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var2575: Bool;
        var f: h2d.Flow;
        var fPerkY: Float;
        var var2584: h2d.FlowAlign;
        var pixelScale5: Float;
        var pixelScale6: Float;
        var var2594: Int;
        var pKind: tool.InventItemKind;
        var icon: Icon;
        var pixelScale7: Float;
        var gameplayDesc2: String;
        var t: Text;
        var iconTile: h2d.Tile;
        var tileWidth: Float;
        var pixelScale8: Float;
        var var2628: Int;
        var fHorizontalSpacing: Int;
        var var2630: Int;
        var fPaddingLeft: Int;
        this.survIncrease = 1;
        this.tactIncrease = 1;
        this.brutIncrease = 1;
        this.hero = hero;
        this.wid = wid;
        this.hei = hei;
        this.ii = ii;
        this.tier = mainTier;
        this.wrapper = new h2d.Layers(parent);
        var wrapper2: h2d.Layers = this.wrapper;
        this.box = UIBox.drawBoxMain(wid, hei, 0, 0, 0, null);
        this.box.alpha = 0.25;
        this.wrapper.addChild(this.box);
        var outlineColor: Int = 6052956;
        if (ii == null) {
            outlineColor = 2109002;
        } else {
            if (this.tier != null) {
                outlineColor = Main.ME.options.getTierColor(this.tier);
            }
        }
        var outlineBox: UIBox = UIBox.drawBoxOutline(wid, hei, 0, 0, outlineColor, null);
        this.wrapper.addChild(outlineBox);
        this.fName = new h2d.Flow(this.wrapper);
        this.fName.set_minWidth(this.fName.set_maxWidth(wid));
        this.fName.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        this.fName.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fName.set_verticalAlign(h2d.FlowAlign.Middle);
        var fName2: h2d.Flow = this.fName;
        var var22: Int = Std.int(this.get_pixelScale() * 5.0);
        fName2.set_paddingTop(var22);
        fName2.set_paddingBottom(var22);
        var iiKind: tool.InventItemKind = ii.kind;
        switch (iiKind) {
            case Weapon(enumParam2643):
                var33 = enumParam2643;
            case Active(enumParam2644):
                var33 = enumParam2644;
            case Talisman(enumParam2645):
                var33 = enumParam2645;
            case BagItem(enumParam2646):
                var33 = enumParam2646;
            case __D_Passive:
                var33 = null;
            case Consumable(enumParam2647):
                var33 = enumParam2647;
            case PreciousLoot(enumParam2648):
                var33 = enumParam2648;
            case Meta(enumParam2649):
                var33 = enumParam2649;
            case Perk(enumParam2650):
                var33 = enumParam2650;
            case Skin(enumParam2651):
                var33 = enumParam2651;
            case Head(enumParam2652):
                var33 = enumParam2652;
            case Aspect(enumParam2653):
                var33 = enumParam2653;
            case BossRushStatueUnlock(enumParam2654):
                var33 = enumParam2654;
        }
        var iconWeapon: Icon = Icon.createItemIcon(var33, this.fName);
        var pixelScale: Float = this.get_pixelScale();
        iconWeapon.posChanged = true;
        iconWeapon.scaleX = pixelScale;
        iconWeapon.posChanged = true;
        iconWeapon.scaleY = pixelScale;
        var nameText: Text = new Text(this.fName, true, null);
        var tier3: String = this.tier;
        var var34: String = "Legendary";
        if (ii.hasAffix("Legendary")) {
            var langT: GetText = Lang.t;
            var iiKind2: tool.InventItemKind = ii.kind;
            switch (iiKind2) {
                case Weapon(_):
                    onlyName = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var314 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var314 = "";
                    }
                    var49 = (onlyName : LocaleString).add(var314);
                case Active(_):
                    onlyName2 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var322 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var322 = "";
                    }
                    var49 = (onlyName2 : LocaleString).add(var322);
                case Talisman(_):
                    onlyName3 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var331 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var331 = "";
                    }
                    var49 = (onlyName3 : LocaleString).add(var331);
                case BagItem(_):
                    onlyName4 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var340 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var340 = "";
                    }
                    var49 = (onlyName4 : LocaleString).add(var340);
                case __D_Passive:
                    var49 = "";
                case Consumable(_):
                    onlyName5 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var350 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var350 = "";
                    }
                    var49 = (onlyName5 : LocaleString).add(var350);
                case PreciousLoot(_):
                    onlyName6 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var359 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var359 = "";
                    }
                    var49 = (onlyName6 : LocaleString).add(var359);
                case Meta(_):
                    onlyName7 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var368 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var368 = "";
                    }
                    var49 = (onlyName7 : LocaleString).add(var368);
                case Perk(_):
                    onlyName8 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var377 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var377 = "";
                    }
                    var49 = (onlyName8 : LocaleString).add(var377);
                case Skin(_):
                    onlyName9 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var386 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var386 = "";
                    }
                    var49 = (onlyName9 : LocaleString).add(var386);
                case Head(_):
                    onlyName10 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var395 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var395 = "";
                    }
                    var49 = (onlyName10 : LocaleString).add(var395);
                case Aspect(_):
                    onlyName11 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var404 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var404 = "";
                    }
                    var49 = (onlyName11 : LocaleString).add(var404);
                case BossRushStatueUnlock(_):
                    onlyName12 = ii.getOnlyName(false);
                    if (ii.hasLevels()) {
                        var413 = (" " : LocaleString).add(ii.getNameSuffix());
                    } else {
                        var413 = "";
                    }
                    var49 = (onlyName12 : LocaleString).add(var413);
            }
            var34 = langT.untranslated("{" + var49 + "@LE}");
        } else {
            if (ii.hasAffix("Colorless")) {
                langT2 = Lang.t;
                iiKind3 = ii.kind;
                switch (iiKind3) {
                    case Weapon(_):
                        onlyName13 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var431 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var431 = "";
                        }
                        var50 = (onlyName13 : LocaleString).add(var431);
                    case Active(_):
                        onlyName14 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var439 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var439 = "";
                        }
                        var50 = (onlyName14 : LocaleString).add(var439);
                    case Talisman(_):
                        onlyName15 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var448 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var448 = "";
                        }
                        var50 = (onlyName15 : LocaleString).add(var448);
                    case BagItem(_):
                        onlyName16 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var457 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var457 = "";
                        }
                        var50 = (onlyName16 : LocaleString).add(var457);
                    case __D_Passive:
                        var50 = "";
                    case Consumable(_):
                        onlyName17 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var467 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var467 = "";
                        }
                        var50 = (onlyName17 : LocaleString).add(var467);
                    case PreciousLoot(_):
                        onlyName18 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var476 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var476 = "";
                        }
                        var50 = (onlyName18 : LocaleString).add(var476);
                    case Meta(_):
                        onlyName19 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var485 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var485 = "";
                        }
                        var50 = (onlyName19 : LocaleString).add(var485);
                    case Perk(_):
                        onlyName20 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var494 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var494 = "";
                        }
                        var50 = (onlyName20 : LocaleString).add(var494);
                    case Skin(_):
                        onlyName21 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var503 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var503 = "";
                        }
                        var50 = (onlyName21 : LocaleString).add(var503);
                    case Head(_):
                        onlyName22 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var512 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var512 = "";
                        }
                        var50 = (onlyName22 : LocaleString).add(var512);
                    case Aspect(_):
                        onlyName23 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var521 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var521 = "";
                        }
                        var50 = (onlyName23 : LocaleString).add(var521);
                    case BossRushStatueUnlock(_):
                        onlyName24 = ii.getOnlyName(false);
                        if (ii.hasLevels()) {
                            var530 = (" " : LocaleString).add(ii.getNameSuffix());
                        } else {
                            var530 = "";
                        }
                        var50 = (onlyName24 : LocaleString).add(var530);
                }
                var34 = langT2.untranslated("{" + var50 + "@CL}");
            } else {
                if (tier3 == null) {
                    if (ii._itemData == null) {
                        dataItem = Data.item;
                        iiKind4 = ii.kind;
                        switch (iiKind4) {
                            case Weapon(var538):
                                var50 = var538;
                                var49 = var538;
                            case Active(var539):
                                var50 = var539;
                                var49 = var539;
                            case Talisman(var540):
                                var50 = var540;
                                var49 = var540;
                            case BagItem(var541):
                                var50 = var541;
                                var49 = var541;
                            case __D_Passive:
                                var49 = null;
                            case Consumable(var543):
                                var50 = var543;
                                var49 = var543;
                            case PreciousLoot(var544):
                                var50 = var544;
                                var49 = var544;
                            case Meta(var545):
                                var50 = var545;
                                var49 = var545;
                            case Perk(var546):
                                var50 = var546;
                                var49 = var546;
                            case Skin(var547):
                                var50 = var547;
                                var49 = var547;
                            case Head(var548):
                                var50 = var548;
                                var49 = var548;
                            case Aspect(var549):
                                var50 = var549;
                                var49 = var549;
                            case BossRushStatueUnlock(var550):
                                var50 = var550;
                                var49 = var550;
                        }
                        ii._itemData = dataItem.byId.get(var49);
                    }
                    var83 = ii._itemData.tier1 != null;
                } else {
                    var83 = false;
                }
                if (var83) {
                    if (ii._itemData == null) {
                        dataItem2 = Data.item;
                        iiKind5 = ii.kind;
                        switch (iiKind5) {
                            case Weapon(var558):
                                var50 = var558;
                                var49 = var558;
                            case Active(var559):
                                var50 = var559;
                                var49 = var559;
                            case Talisman(var560):
                                var50 = var560;
                                var49 = var560;
                            case BagItem(var561):
                                var50 = var561;
                                var49 = var561;
                            case __D_Passive:
                                var49 = null;
                            case Consumable(var563):
                                var50 = var563;
                                var49 = var563;
                            case PreciousLoot(var564):
                                var50 = var564;
                                var49 = var564;
                            case Meta(var565):
                                var50 = var565;
                                var49 = var565;
                            case Perk(var566):
                                var50 = var566;
                                var49 = var566;
                            case Skin(var567):
                                var50 = var567;
                                var49 = var567;
                            case Head(var568):
                                var50 = var568;
                                var49 = var568;
                            case Aspect(var569):
                                var50 = var569;
                                var49 = var569;
                            case BossRushStatueUnlock(var570):
                                var50 = var570;
                                var49 = var570;
                        }
                        ii._itemData = dataItem2.byId.get(var49);
                    }
                    tier12 = ii._itemData.tier1;
                    if (ii.hasAffix("Legendary")) {
                        langT3 = Lang.t;
                        iiKind6 = ii.kind;
                        switch (iiKind6) {
                            case Weapon(_):
                                onlyName25 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var586 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var586 = "";
                                }
                                var51 = (onlyName25 : LocaleString).add(var586);
                            case Active(_):
                                onlyName26 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var594 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var594 = "";
                                }
                                var51 = (onlyName26 : LocaleString).add(var594);
                            case Talisman(_):
                                onlyName27 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var603 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var603 = "";
                                }
                                var51 = (onlyName27 : LocaleString).add(var603);
                            case BagItem(_):
                                onlyName28 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var612 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var612 = "";
                                }
                                var51 = (onlyName28 : LocaleString).add(var612);
                            case __D_Passive:
                                var51 = "";
                            case Consumable(_):
                                onlyName29 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var622 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var622 = "";
                                }
                                var51 = (onlyName29 : LocaleString).add(var622);
                            case PreciousLoot(_):
                                onlyName30 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var631 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var631 = "";
                                }
                                var51 = (onlyName30 : LocaleString).add(var631);
                            case Meta(_):
                                onlyName31 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var640 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var640 = "";
                                }
                                var51 = (onlyName31 : LocaleString).add(var640);
                            case Perk(_):
                                onlyName32 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var649 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var649 = "";
                                }
                                var51 = (onlyName32 : LocaleString).add(var649);
                            case Skin(_):
                                onlyName33 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var658 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var658 = "";
                                }
                                var51 = (onlyName33 : LocaleString).add(var658);
                            case Head(_):
                                onlyName34 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var667 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var667 = "";
                                }
                                var51 = (onlyName34 : LocaleString).add(var667);
                            case Aspect(_):
                                onlyName35 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var676 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var676 = "";
                                }
                                var51 = (onlyName35 : LocaleString).add(var676);
                            case BossRushStatueUnlock(_):
                                onlyName36 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var685 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var685 = "";
                                }
                                var51 = (onlyName36 : LocaleString).add(var685);
                        }
                        var49 = langT3.untranslated("{" + var51 + "@LE}");
                        var34 = var49;
                    } else {
                        if (ii.hasAffix("Colorless")) {
                            langT4 = Lang.t;
                            iiKind7 = ii.kind;
                            switch (iiKind7) {
                                case Weapon(_):
                                    onlyName37 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var702 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var702 = "";
                                    }
                                    var51 = (onlyName37 : LocaleString).add(var702);
                                case Active(_):
                                    onlyName38 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var711 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var711 = "";
                                    }
                                    var51 = (onlyName38 : LocaleString).add(var711);
                                case Talisman(_):
                                    onlyName39 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var720 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var720 = "";
                                    }
                                    var51 = (onlyName39 : LocaleString).add(var720);
                                case BagItem(_):
                                    onlyName40 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var729 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var729 = "";
                                    }
                                    var51 = (onlyName40 : LocaleString).add(var729);
                                case __D_Passive:
                                    var51 = "";
                                case Consumable(_):
                                    onlyName41 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var739 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var739 = "";
                                    }
                                    var51 = (onlyName41 : LocaleString).add(var739);
                                case PreciousLoot(_):
                                    onlyName42 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var748 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var748 = "";
                                    }
                                    var51 = (onlyName42 : LocaleString).add(var748);
                                case Meta(_):
                                    onlyName43 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var757 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var757 = "";
                                    }
                                    var51 = (onlyName43 : LocaleString).add(var757);
                                case Perk(_):
                                    onlyName44 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var766 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var766 = "";
                                    }
                                    var51 = (onlyName44 : LocaleString).add(var766);
                                case Skin(_):
                                    onlyName45 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var775 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var775 = "";
                                    }
                                    var51 = (onlyName45 : LocaleString).add(var775);
                                case Head(_):
                                    onlyName46 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var784 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var784 = "";
                                    }
                                    var51 = (onlyName46 : LocaleString).add(var784);
                                case Aspect(_):
                                    onlyName47 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var793 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var793 = "";
                                    }
                                    var51 = (onlyName47 : LocaleString).add(var793);
                                case BossRushStatueUnlock(_):
                                    onlyName48 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var802 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var802 = "";
                                    }
                                    var51 = (onlyName48 : LocaleString).add(var802);
                            }
                            var49 = langT4.untranslated("{" + var51 + "@CL}");
                            var34 = var49;
                        } else {
                            if (tier12 == null) {
                                if (ii._itemData == null) {
                                    dataItem3 = Data.item;
                                    iiKind8 = ii.kind;
                                    switch (iiKind8) {
                                        case Weapon(var813):
                                            var51 = var813;
                                            var50 = var813;
                                        case Active(var814):
                                            var51 = var814;
                                            var50 = var814;
                                        case Talisman(var815):
                                            var51 = var815;
                                            var50 = var815;
                                        case BagItem(var816):
                                            var51 = var816;
                                            var50 = var816;
                                        case __D_Passive:
                                            var50 = null;
                                        case Consumable(var818):
                                            var51 = var818;
                                            var50 = var818;
                                        case PreciousLoot(var819):
                                            var51 = var819;
                                            var50 = var819;
                                        case Meta(var820):
                                            var51 = var820;
                                            var50 = var820;
                                        case Perk(var821):
                                            var51 = var821;
                                            var50 = var821;
                                        case Skin(var822):
                                            var51 = var822;
                                            var50 = var822;
                                        case Head(var823):
                                            var51 = var823;
                                            var50 = var823;
                                        case Aspect(var824):
                                            var51 = var824;
                                            var50 = var824;
                                        case BossRushStatueUnlock(var825):
                                            var51 = var825;
                                            var50 = var825;
                                    }
                                    ii._itemData = dataItem3.byId.get(var50);
                                }
                                var110 = ii._itemData.tier1 != null;
                            } else {
                                var110 = false;
                            }
                            if (var110) {
                                if (ii._itemData == null) {
                                    dataItem4 = Data.item;
                                    iiKind9 = ii.kind;
                                    switch (iiKind9) {
                                        case Weapon(enumParam2655):
                                            var50 = enumParam2655;
                                        case Active(enumParam2656):
                                            var50 = enumParam2656;
                                        case Talisman(enumParam2657):
                                            var50 = enumParam2657;
                                        case BagItem(enumParam2658):
                                            var50 = enumParam2658;
                                        case __D_Passive:
                                            var50 = null;
                                        case Consumable(enumParam2659):
                                            var50 = enumParam2659;
                                        case PreciousLoot(enumParam2660):
                                            var50 = enumParam2660;
                                        case Meta(enumParam2661):
                                            var50 = enumParam2661;
                                        case Perk(enumParam2662):
                                            var50 = enumParam2662;
                                        case Skin(enumParam2663):
                                            var50 = enumParam2663;
                                        case Head(enumParam2664):
                                            var50 = enumParam2664;
                                        case Aspect(enumParam2665):
                                            var50 = enumParam2665;
                                        case BossRushStatueUnlock(enumParam2666):
                                            var50 = enumParam2666;
                                    }
                                    ii._itemData = dataItem4.byId.get(var50);
                                }
                                var49 = ii.getHtmlName(ii._itemData.tier1);
                                var34 = var49;
                            } else {
                                if (tier12 == "Brutality") {
                                    langT5 = Lang.t;
                                    iiKind10 = ii.kind;
                                    switch (iiKind10) {
                                        case Weapon(_):
                                            onlyName49 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var864 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var864 = "";
                                            }
                                            var51 = (onlyName49 : LocaleString).add(var864);
                                        case Active(_):
                                            onlyName50 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var873 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var873 = "";
                                            }
                                            var51 = (onlyName50 : LocaleString).add(var873);
                                        case Talisman(_):
                                            onlyName51 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var882 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var882 = "";
                                            }
                                            var51 = (onlyName51 : LocaleString).add(var882);
                                        case BagItem(_):
                                            onlyName52 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var891 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var891 = "";
                                            }
                                            var51 = (onlyName52 : LocaleString).add(var891);
                                        case __D_Passive:
                                            var51 = "";
                                        case Consumable(_):
                                            onlyName53 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var901 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var901 = "";
                                            }
                                            var51 = (onlyName53 : LocaleString).add(var901);
                                        case PreciousLoot(_):
                                            onlyName54 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var910 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var910 = "";
                                            }
                                            var51 = (onlyName54 : LocaleString).add(var910);
                                        case Meta(_):
                                            onlyName55 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var919 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var919 = "";
                                            }
                                            var51 = (onlyName55 : LocaleString).add(var919);
                                        case Perk(_):
                                            onlyName56 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var928 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var928 = "";
                                            }
                                            var51 = (onlyName56 : LocaleString).add(var928);
                                        case Skin(_):
                                            onlyName57 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var937 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var937 = "";
                                            }
                                            var51 = (onlyName57 : LocaleString).add(var937);
                                        case Head(_):
                                            onlyName58 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var946 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var946 = "";
                                            }
                                            var51 = (onlyName58 : LocaleString).add(var946);
                                        case Aspect(_):
                                            onlyName59 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var955 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var955 = "";
                                            }
                                            var51 = (onlyName59 : LocaleString).add(var955);
                                        case BossRushStatueUnlock(_):
                                            onlyName60 = ii.getOnlyName(false);
                                            if (ii.hasLevels()) {
                                                var964 = (" " : LocaleString).add(ii.getNameSuffix());
                                            } else {
                                                var964 = "";
                                            }
                                            var51 = (onlyName60 : LocaleString).add(var964);
                                    }
                                    var49 = langT5.untranslated("{" + var51 + "@BR}");
                                    var34 = var49;
                                } else {
                                    if (tier12 == "Tactic") {
                                        langT6 = Lang.t;
                                        iiKind11 = ii.kind;
                                        switch (iiKind11) {
                                            case Weapon(_):
                                                onlyName61 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var981 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var981 = "";
                                                }
                                                var51 = (onlyName61 : LocaleString).add(var981);
                                            case Active(_):
                                                onlyName62 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var990 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var990 = "";
                                                }
                                                var51 = (onlyName62 : LocaleString).add(var990);
                                            case Talisman(_):
                                                onlyName63 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var999 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var999 = "";
                                                }
                                                var51 = (onlyName63 : LocaleString).add(var999);
                                            case BagItem(_):
                                                onlyName64 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1008 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1008 = "";
                                                }
                                                var51 = (onlyName64 : LocaleString).add(var1008);
                                            case __D_Passive:
                                                var51 = "";
                                            case Consumable(_):
                                                onlyName65 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1018 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1018 = "";
                                                }
                                                var51 = (onlyName65 : LocaleString).add(var1018);
                                            case PreciousLoot(_):
                                                onlyName66 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1027 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1027 = "";
                                                }
                                                var51 = (onlyName66 : LocaleString).add(var1027);
                                            case Meta(_):
                                                onlyName67 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1036 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1036 = "";
                                                }
                                                var51 = (onlyName67 : LocaleString).add(var1036);
                                            case Perk(_):
                                                onlyName68 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1045 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1045 = "";
                                                }
                                                var51 = (onlyName68 : LocaleString).add(var1045);
                                            case Skin(_):
                                                onlyName69 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1054 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1054 = "";
                                                }
                                                var51 = (onlyName69 : LocaleString).add(var1054);
                                            case Head(_):
                                                onlyName70 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1063 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1063 = "";
                                                }
                                                var51 = (onlyName70 : LocaleString).add(var1063);
                                            case Aspect(_):
                                                onlyName71 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1072 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1072 = "";
                                                }
                                                var51 = (onlyName71 : LocaleString).add(var1072);
                                            case BossRushStatueUnlock(_):
                                                onlyName72 = ii.getOnlyName(false);
                                                if (ii.hasLevels()) {
                                                    var1081 = (" " : LocaleString).add(ii.getNameSuffix());
                                                } else {
                                                    var1081 = "";
                                                }
                                                var51 = (onlyName72 : LocaleString).add(var1081);
                                        }
                                        var49 = langT6.untranslated("{" + var51 + "@TA}");
                                        var34 = var49;
                                    } else {
                                        var49 = tier12;
                                        if (tier12 == "Survival") {
                                            langT7 = Lang.t;
                                            iiKind12 = ii.kind;
                                            switch (iiKind12) {
                                                case Weapon(_):
                                                    onlyName73 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1098 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1098 = "";
                                                    }
                                                    var51 = (onlyName73 : LocaleString).add(var1098);
                                                case Active(_):
                                                    onlyName74 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1107 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1107 = "";
                                                    }
                                                    var51 = (onlyName74 : LocaleString).add(var1107);
                                                case Talisman(_):
                                                    onlyName75 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1116 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1116 = "";
                                                    }
                                                    var51 = (onlyName75 : LocaleString).add(var1116);
                                                case BagItem(_):
                                                    onlyName76 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1125 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1125 = "";
                                                    }
                                                    var51 = (onlyName76 : LocaleString).add(var1125);
                                                case __D_Passive:
                                                    var51 = "";
                                                case Consumable(_):
                                                    onlyName77 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1135 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1135 = "";
                                                    }
                                                    var51 = (onlyName77 : LocaleString).add(var1135);
                                                case PreciousLoot(_):
                                                    onlyName78 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1144 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1144 = "";
                                                    }
                                                    var51 = (onlyName78 : LocaleString).add(var1144);
                                                case Meta(_):
                                                    onlyName79 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1153 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1153 = "";
                                                    }
                                                    var51 = (onlyName79 : LocaleString).add(var1153);
                                                case Perk(_):
                                                    onlyName80 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1162 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1162 = "";
                                                    }
                                                    var51 = (onlyName80 : LocaleString).add(var1162);
                                                case Skin(_):
                                                    onlyName81 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1171 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1171 = "";
                                                    }
                                                    var51 = (onlyName81 : LocaleString).add(var1171);
                                                case Head(_):
                                                    onlyName82 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1180 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1180 = "";
                                                    }
                                                    var51 = (onlyName82 : LocaleString).add(var1180);
                                                case Aspect(_):
                                                    onlyName83 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1189 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1189 = "";
                                                    }
                                                    var51 = (onlyName83 : LocaleString).add(var1189);
                                                case BossRushStatueUnlock(_):
                                                    onlyName84 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1198 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1198 = "";
                                                    }
                                                    var51 = (onlyName84 : LocaleString).add(var1198);
                                            }
                                            var49 = langT7.untranslated("{" + var51 + "@SU}");
                                            var34 = var49;
                                        } else {
                                            iiKind13 = ii.kind;
                                            switch (iiKind13) {
                                                case Weapon(enumParam2667):
                                                    var49 = enumParam2667;
                                                    onlyName85 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1211 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1211 = "";
                                                    }
                                                    var34 = (onlyName85 : LocaleString).add(var1211);
                                                case Active(enumParam2668):
                                                    var49 = enumParam2668;
                                                    onlyName86 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1219 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1219 = "";
                                                    }
                                                    var34 = (onlyName86 : LocaleString).add(var1219);
                                                case Talisman(enumParam2669):
                                                    var49 = enumParam2669;
                                                    onlyName87 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1227 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1227 = "";
                                                    }
                                                    var34 = (onlyName87 : LocaleString).add(var1227);
                                                case BagItem(enumParam2670):
                                                    var49 = enumParam2670;
                                                    onlyName88 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1235 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1235 = "";
                                                    }
                                                    var34 = (onlyName88 : LocaleString).add(var1235);
                                                case __D_Passive:
                                                    var34 = "";
                                                case Consumable(enumParam2671):
                                                    var49 = enumParam2671;
                                                    onlyName89 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1243 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1243 = "";
                                                    }
                                                    var34 = (onlyName89 : LocaleString).add(var1243);
                                                case PreciousLoot(enumParam2672):
                                                    var49 = enumParam2672;
                                                    onlyName90 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1251 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1251 = "";
                                                    }
                                                    var34 = (onlyName90 : LocaleString).add(var1251);
                                                case Meta(enumParam2673):
                                                    var49 = enumParam2673;
                                                    onlyName91 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1259 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1259 = "";
                                                    }
                                                    var34 = (onlyName91 : LocaleString).add(var1259);
                                                case Perk(enumParam2674):
                                                    var49 = enumParam2674;
                                                    onlyName92 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1267 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1267 = "";
                                                    }
                                                    var34 = (onlyName92 : LocaleString).add(var1267);
                                                case Skin(enumParam2675):
                                                    var49 = enumParam2675;
                                                    onlyName93 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1275 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1275 = "";
                                                    }
                                                    var34 = (onlyName93 : LocaleString).add(var1275);
                                                case Head(enumParam2676):
                                                    var49 = enumParam2676;
                                                    onlyName94 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1283 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1283 = "";
                                                    }
                                                    var34 = (onlyName94 : LocaleString).add(var1283);
                                                case Aspect(enumParam2677):
                                                    var49 = enumParam2677;
                                                    onlyName95 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1291 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1291 = "";
                                                    }
                                                    var34 = (onlyName95 : LocaleString).add(var1291);
                                                case BossRushStatueUnlock(enumParam2678):
                                                    var49 = enumParam2678;
                                                    onlyName96 = ii.getOnlyName(false);
                                                    if (ii.hasLevels()) {
                                                        var1299 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    } else {
                                                        var1299 = "";
                                                    }
                                                    var34 = (onlyName96 : LocaleString).add(var1299);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (tier3 == "Brutality") {
                        langT8 = Lang.t;
                        iiKind14 = ii.kind;
                        switch (iiKind14) {
                            case Weapon(_):
                                onlyName97 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1312 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1312 = "";
                                }
                                var50 = (onlyName97 : LocaleString).add(var1312);
                            case Active(_):
                                onlyName98 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1321 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1321 = "";
                                }
                                var50 = (onlyName98 : LocaleString).add(var1321);
                            case Talisman(_):
                                onlyName99 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1330 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1330 = "";
                                }
                                var50 = (onlyName99 : LocaleString).add(var1330);
                            case BagItem(_):
                                onlyName100 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1339 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1339 = "";
                                }
                                var50 = (onlyName100 : LocaleString).add(var1339);
                            case __D_Passive:
                                var50 = "";
                            case Consumable(_):
                                onlyName101 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1349 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1349 = "";
                                }
                                var50 = (onlyName101 : LocaleString).add(var1349);
                            case PreciousLoot(_):
                                onlyName102 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1358 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1358 = "";
                                }
                                var50 = (onlyName102 : LocaleString).add(var1358);
                            case Meta(_):
                                onlyName103 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1367 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1367 = "";
                                }
                                var50 = (onlyName103 : LocaleString).add(var1367);
                            case Perk(_):
                                onlyName104 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1376 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1376 = "";
                                }
                                var50 = (onlyName104 : LocaleString).add(var1376);
                            case Skin(_):
                                onlyName105 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1385 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1385 = "";
                                }
                                var50 = (onlyName105 : LocaleString).add(var1385);
                            case Head(_):
                                onlyName106 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1394 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1394 = "";
                                }
                                var50 = (onlyName106 : LocaleString).add(var1394);
                            case Aspect(_):
                                onlyName107 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1403 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1403 = "";
                                }
                                var50 = (onlyName107 : LocaleString).add(var1403);
                            case BossRushStatueUnlock(_):
                                onlyName108 = ii.getOnlyName(false);
                                if (ii.hasLevels()) {
                                    var1412 = (" " : LocaleString).add(ii.getNameSuffix());
                                } else {
                                    var1412 = "";
                                }
                                var50 = (onlyName108 : LocaleString).add(var1412);
                        }
                        var34 = langT8.untranslated("{" + var50 + "@BR}");
                    } else {
                        if (tier3 == "Tactic") {
                            langT9 = Lang.t;
                            iiKind15 = ii.kind;
                            switch (iiKind15) {
                                case Weapon(_):
                                    onlyName109 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1429 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1429 = "";
                                    }
                                    var50 = (onlyName109 : LocaleString).add(var1429);
                                case Active(_):
                                    onlyName110 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1438 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1438 = "";
                                    }
                                    var50 = (onlyName110 : LocaleString).add(var1438);
                                case Talisman(_):
                                    onlyName111 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1447 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1447 = "";
                                    }
                                    var50 = (onlyName111 : LocaleString).add(var1447);
                                case BagItem(_):
                                    onlyName112 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1456 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1456 = "";
                                    }
                                    var50 = (onlyName112 : LocaleString).add(var1456);
                                case __D_Passive:
                                    var50 = "";
                                case Consumable(_):
                                    onlyName113 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1466 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1466 = "";
                                    }
                                    var50 = (onlyName113 : LocaleString).add(var1466);
                                case PreciousLoot(_):
                                    onlyName114 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1475 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1475 = "";
                                    }
                                    var50 = (onlyName114 : LocaleString).add(var1475);
                                case Meta(_):
                                    onlyName115 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1484 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1484 = "";
                                    }
                                    var50 = (onlyName115 : LocaleString).add(var1484);
                                case Perk(_):
                                    onlyName116 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1493 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1493 = "";
                                    }
                                    var50 = (onlyName116 : LocaleString).add(var1493);
                                case Skin(_):
                                    onlyName117 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1502 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1502 = "";
                                    }
                                    var50 = (onlyName117 : LocaleString).add(var1502);
                                case Head(_):
                                    onlyName118 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1511 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1511 = "";
                                    }
                                    var50 = (onlyName118 : LocaleString).add(var1511);
                                case Aspect(_):
                                    onlyName119 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1520 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1520 = "";
                                    }
                                    var50 = (onlyName119 : LocaleString).add(var1520);
                                case BossRushStatueUnlock(_):
                                    onlyName120 = ii.getOnlyName(false);
                                    if (ii.hasLevels()) {
                                        var1529 = (" " : LocaleString).add(ii.getNameSuffix());
                                    } else {
                                        var1529 = "";
                                    }
                                    var50 = (onlyName120 : LocaleString).add(var1529);
                            }
                            var34 = langT9.untranslated("{" + var50 + "@TA}");
                        } else {
                            var49 = "Survival";
                            if (tier3 == "Survival") {
                                langT10 = Lang.t;
                                iiKind16 = ii.kind;
                                switch (iiKind16) {
                                    case Weapon(_):
                                        onlyName121 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1545 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1545 = "";
                                        }
                                        var50 = (onlyName121 : LocaleString).add(var1545);
                                    case Active(_):
                                        onlyName122 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1554 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1554 = "";
                                        }
                                        var50 = (onlyName122 : LocaleString).add(var1554);
                                    case Talisman(_):
                                        onlyName123 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1563 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1563 = "";
                                        }
                                        var50 = (onlyName123 : LocaleString).add(var1563);
                                    case BagItem(_):
                                        onlyName124 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1572 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1572 = "";
                                        }
                                        var50 = (onlyName124 : LocaleString).add(var1572);
                                    case __D_Passive:
                                        var50 = "";
                                    case Consumable(_):
                                        onlyName125 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1582 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1582 = "";
                                        }
                                        var50 = (onlyName125 : LocaleString).add(var1582);
                                    case PreciousLoot(_):
                                        onlyName126 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1591 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1591 = "";
                                        }
                                        var50 = (onlyName126 : LocaleString).add(var1591);
                                    case Meta(_):
                                        onlyName127 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1600 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1600 = "";
                                        }
                                        var50 = (onlyName127 : LocaleString).add(var1600);
                                    case Perk(_):
                                        onlyName128 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1609 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1609 = "";
                                        }
                                        var50 = (onlyName128 : LocaleString).add(var1609);
                                    case Skin(_):
                                        onlyName129 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1618 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1618 = "";
                                        }
                                        var50 = (onlyName129 : LocaleString).add(var1618);
                                    case Head(_):
                                        onlyName130 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1627 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1627 = "";
                                        }
                                        var50 = (onlyName130 : LocaleString).add(var1627);
                                    case Aspect(_):
                                        onlyName131 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1636 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1636 = "";
                                        }
                                        var50 = (onlyName131 : LocaleString).add(var1636);
                                    case BossRushStatueUnlock(_):
                                        onlyName132 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1645 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1645 = "";
                                        }
                                        var50 = (onlyName132 : LocaleString).add(var1645);
                                }
                                var34 = langT10.untranslated("{" + var50 + "@SU}");
                            } else {
                                iiKind17 = ii.kind;
                                switch (iiKind17) {
                                    case Weapon(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1658 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1658 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1658);
                                    case Active(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1666 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1666 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1666);
                                    case Talisman(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1674 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1674 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1674);
                                    case BagItem(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1682 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1682 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1682);
                                    case __D_Passive:
                                        var49 = "";
                                        var34 = "";
                                    case Consumable(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1691 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1691 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1691);
                                    case PreciousLoot(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1699 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1699 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1699);
                                    case Meta(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1707 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1707 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1707);
                                    case Perk(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1715 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1715 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1715);
                                    case Skin(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1723 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1723 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1723);
                                    case Head(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1731 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1731 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1731);
                                    case Aspect(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1739 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1739 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1739);
                                    case BossRushStatueUnlock(_):
                                        var49 = ii.getOnlyName(false);
                                        if (ii.hasLevels()) {
                                            var1747 = (" " : LocaleString).add(ii.getNameSuffix());
                                        } else {
                                            var1747 = "";
                                        }
                                        var34 = (var49 : LocaleString).add(var1747);
                                }
                            }
                        }
                    }
                }
            }
        }
        nameText.set_text(var34);
        this.fName.reflow();
        var wrapper3: h2d.Layers = this.wrapper;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (wrapper3 != null) {
            wrapper3.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            line.smooth = zzSmooth0;
        }
        var var29: Int = wid - Std.int(this.get_pixelScale() * 6.0);
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData.x, lineFrameData.y);
            line.rawTile.setSize(lineFrameData.wid, lineFrameData.hei);
            var realX2: Float = lineFrameData.realX;
            var realY2: Float = lineFrameData.realY;
            var realWid2: Float = lineFrameData.realWid;
            var realHei2: Float = lineFrameData.realHei;
            var221 = new h2d.col.IPoint();
            if (!line.pivot.isUndefined && !line.pivot.usingFactor) {
                var221.x = -Std.int(line.pivot.coordX + realX2);
                var221.y = -Std.int(line.pivot.coordY + realY2);
            } else {
                if (!line.pivot.isUndefined && line.pivot.usingFactor) {
                    var221.x = -Std.int(realWid2 * line.pivot.centerFactorX + realX2);
                    var221.y = -Std.int(realHei2 * line.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line.rawTile.width;
            var rawTileHeight: Float = line.rawTile.height;
            var221 = new h2d.col.IPoint();
            if (!line.pivot.isUndefined && !line.pivot.usingFactor) {
                var221.x = -Std.int(line.pivot.coordX);
                var221.y = -Std.int(line.pivot.coordY);
            } else {
                if (!line.pivot.isUndefined && line.pivot.usingFactor) {
                    var221.x = -Std.int(rawTileWidth * line.pivot.centerFactorX);
                    var221.y = -Std.int(rawTileHeight * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = var221.x;
        line.rawTile.dy = var221.y;
        line.posChanged = true;
        line.scaleX = var29 / line.rawTile.width;
        var pixelScale2: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale2;
        line.alpha = 0.2;
        var var1819: Float = Std.int(this.get_pixelScale() * 3.0);
        var var1829: Float = this.fName.y + this.fName.get_outerHeight() + Std.int(this.get_pixelScale() * 2.0);
        line.posChanged = true;
        line.x = var1819;
        line.posChanged = true;
        line.y = var1829;
        var wrapper4: h2d.Layers = this.wrapper;
        var mainInfoBg: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (wrapper4 != null) {
            wrapper4.addChild(mainInfoBg);
        }
        var mainInfoBgPivot: SpritePivot = mainInfoBg.pivot;
        mainInfoBgPivot.centerFactorX = 0.0;
        mainInfoBgPivot.centerFactorY = 0.0;
        mainInfoBgPivot.usingFactor = true;
        mainInfoBgPivot.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            mainInfoBg.smooth = zzSmooth1;
        }
        var var213: Int = wid - Std.int(this.get_pixelScale() * 2.0);
        if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
            var mainInfoBgFrameData: FrameData = mainInfoBg.frameData;
            mainInfoBg.rawTile.setPosition(mainInfoBgFrameData.x, mainInfoBgFrameData.y);
            mainInfoBg.rawTile.setSize(mainInfoBgFrameData.wid, mainInfoBgFrameData.hei);
            var realX3: Float = mainInfoBgFrameData.realX;
            var realY3: Float = mainInfoBgFrameData.realY;
            var realWid3: Float = mainInfoBgFrameData.realWid;
            var realHei3: Float = mainInfoBgFrameData.realHei;
            var1857 = new h2d.col.IPoint();
            if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                var1857.x = -Std.int(mainInfoBg.pivot.coordX + realX3);
                var1857.y = -Std.int(mainInfoBg.pivot.coordY + realY3);
            } else {
                if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                    var1857.x = -Std.int(realWid3 * mainInfoBg.pivot.centerFactorX + realX3);
                    var1857.y = -Std.int(realHei3 * mainInfoBg.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = mainInfoBg.rawTile.width;
            var rawTileHeight2: Float = mainInfoBg.rawTile.height;
            var1857 = new h2d.col.IPoint();
            if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                var1857.x = -Std.int(mainInfoBg.pivot.coordX);
                var1857.y = -Std.int(mainInfoBg.pivot.coordY);
            } else {
                if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                    var1857.x = -Std.int(rawTileWidth2 * mainInfoBg.pivot.centerFactorX);
                    var1857.y = -Std.int(rawTileHeight2 * mainInfoBg.pivot.centerFactorY);
                }
            }
        }
        mainInfoBg.rawTile.dx = var1857.x;
        mainInfoBg.rawTile.dy = var1857.y;
        mainInfoBg.posChanged = true;
        mainInfoBg.scaleX = var213 / mainInfoBg.rawTile.width;
        var213 = Std.int(this.get_pixelScale() * 40.0);
        if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
            var mainInfoBgFrameData2: FrameData = mainInfoBg.frameData;
            mainInfoBg.rawTile.setPosition(mainInfoBgFrameData2.x, mainInfoBgFrameData2.y);
            mainInfoBg.rawTile.setSize(mainInfoBgFrameData2.wid, mainInfoBgFrameData2.hei);
            var realX4: Float = mainInfoBgFrameData2.realX;
            var realY4: Float = mainInfoBgFrameData2.realY;
            var realWid4: Float = mainInfoBgFrameData2.realWid;
            var realHei4: Float = mainInfoBgFrameData2.realHei;
            var1923 = new h2d.col.IPoint();
            if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                var1923.x = -Std.int(mainInfoBg.pivot.coordX + realX4);
                var1923.y = -Std.int(mainInfoBg.pivot.coordY + realY4);
            } else {
                if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                    var1923.x = -Std.int(realWid4 * mainInfoBg.pivot.centerFactorX + realX4);
                    var1923.y = -Std.int(realHei4 * mainInfoBg.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = mainInfoBg.rawTile.width;
            var rawTileHeight3: Float = mainInfoBg.rawTile.height;
            var1923 = new h2d.col.IPoint();
            if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                var1923.x = -Std.int(mainInfoBg.pivot.coordX);
                var1923.y = -Std.int(mainInfoBg.pivot.coordY);
            } else {
                if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                    var1923.x = -Std.int(rawTileWidth3 * mainInfoBg.pivot.centerFactorX);
                    var1923.y = -Std.int(rawTileHeight3 * mainInfoBg.pivot.centerFactorY);
                }
            }
        }
        mainInfoBg.rawTile.dx = var1923.x;
        mainInfoBg.rawTile.dy = var1923.y;
        mainInfoBg.posChanged = true;
        mainInfoBg.scaleY = var213 / mainInfoBg.rawTile.height;
        mainInfoBg.alpha = 0.15;
        var213 = Std.int(this.get_pixelScale());
        mainInfoBg.posChanged = true;
        mainInfoBg.x = var213;
        mainInfoBg.posChanged = true;
        mainInfoBg.y = line.y;
        if (this.tier == null) {
            var mainInfoBgColor: h3d.Vector = mainInfoBg.color;
            var var232: Null<Float> = 1.0;
            if (var232 == null) {
                var232 = 1.0;
            }
            var213 = Std.int(cast(var232, Float) * 255.0) << 24 | 12566463;
            mainInfoBgColor.x = (var213 >> 16 & 255) / 255.0;
            mainInfoBgColor.y = (var213 >> 8 & 255) / 255.0;
            mainInfoBgColor.z = (var213 & 255) / 255.0;
            mainInfoBgColor.w = (var213 >>> 24) / 255.0;
        } else {
            var213 = Main.ME.options.getTierColor(this.tier);
            var mainInfoBgColor2: h3d.Vector = mainInfoBg.color;
            var var2005: Null<Float> = 1.0;
            if (var2005 == null) {
                var2005 = 1.0;
            }
            var217 = Std.int(cast(var2005, Float) * 255.0) << 24 | var213;
            mainInfoBgColor2.x = (var217 >> 16 & 255) / 255.0;
            mainInfoBgColor2.y = (var217 >> 8 & 255) / 255.0;
            mainInfoBgColor2.z = (var217 & 255) / 255.0;
            mainInfoBgColor2.w = (var217 >>> 24) / 255.0;
        }
        var var2028: Null<Int> = 0;
        var var2030: Null<Float> = cast 1;
        var var2032: Null<Float> = cast 1;
        var wrapper5: h2d.Layers = this.wrapper;
        if (var2032 == null) {
            var2032 = 0.0;
        }
        if (var2030 == null) {
            var2030 = 0.0;
        }
        if (var2028 == null) {
            var2028 = 0;
        }
        var affixBg: HSprite = new HSprite(Assets.ui, "gradientBot", var2028, null);
        if (wrapper5 != null) {
            wrapper5.addChild(affixBg);
        }
        var affixBgPivot: SpritePivot = affixBg.pivot;
        affixBgPivot.centerFactorX = cast(var2030, Float);
        affixBgPivot.centerFactorY = cast(var2032, Float);
        affixBgPivot.usingFactor = true;
        affixBgPivot.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            affixBg.smooth = zzSmooth2;
        }
        if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
            var affixBgFrameData: FrameData = affixBg.frameData;
            affixBg.rawTile.setPosition(affixBgFrameData.x, affixBgFrameData.y);
            affixBg.rawTile.setSize(affixBgFrameData.wid, affixBgFrameData.hei);
            var realX5: Float = affixBgFrameData.realX;
            var realY5: Float = affixBgFrameData.realY;
            var realWid5: Float = affixBgFrameData.realWid;
            var realHei5: Float = affixBgFrameData.realHei;
            var2058 = new h2d.col.IPoint();
            if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                var2058.x = -Std.int(affixBg.pivot.coordX + realX5);
                var2058.y = -Std.int(affixBg.pivot.coordY + realY5);
            } else {
                if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                    var2058.x = -Std.int(realWid5 * affixBg.pivot.centerFactorX + realX5);
                    var2058.y = -Std.int(realHei5 * affixBg.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = affixBg.rawTile.width;
            var rawTileHeight4: Float = affixBg.rawTile.height;
            var2058 = new h2d.col.IPoint();
            if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                var2058.x = -Std.int(affixBg.pivot.coordX);
                var2058.y = -Std.int(affixBg.pivot.coordY);
            } else {
                if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                    var2058.x = -Std.int(rawTileWidth4 * affixBg.pivot.centerFactorX);
                    var2058.y = -Std.int(rawTileHeight4 * affixBg.pivot.centerFactorY);
                }
            }
        }
        affixBg.rawTile.dx = var2058.x;
        affixBg.rawTile.dy = var2058.y;
        affixBg.posChanged = true;
        affixBg.scaleX = wid / affixBg.rawTile.width;
        var217 = Std.int(this.get_pixelScale() * 56.0);
        if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
            var affixBgFrameData2: FrameData = affixBg.frameData;
            affixBg.rawTile.setPosition(affixBgFrameData2.x, affixBgFrameData2.y);
            affixBg.rawTile.setSize(affixBgFrameData2.wid, affixBgFrameData2.hei);
            var realX6: Float = affixBgFrameData2.realX;
            var realY6: Float = affixBgFrameData2.realY;
            var realWid6: Float = affixBgFrameData2.realWid;
            var realHei6: Float = affixBgFrameData2.realHei;
            var2126 = new h2d.col.IPoint();
            if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                var2126.x = -Std.int(affixBg.pivot.coordX + realX6);
                var2126.y = -Std.int(affixBg.pivot.coordY + realY6);
            } else {
                if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                    var2126.x = -Std.int(realWid6 * affixBg.pivot.centerFactorX + realX6);
                    var2126.y = -Std.int(realHei6 * affixBg.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = affixBg.rawTile.width;
            var rawTileHeight5: Float = affixBg.rawTile.height;
            var2126 = new h2d.col.IPoint();
            if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                var2126.x = -Std.int(affixBg.pivot.coordX);
                var2126.y = -Std.int(affixBg.pivot.coordY);
            } else {
                if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                    var2126.x = -Std.int(rawTileWidth5 * affixBg.pivot.centerFactorX);
                    var2126.y = -Std.int(rawTileHeight5 * affixBg.pivot.centerFactorY);
                }
            }
        }
        affixBg.rawTile.dx = var2126.x;
        affixBg.rawTile.dy = var2126.y;
        affixBg.posChanged = true;
        affixBg.scaleY = var217 / affixBg.rawTile.height;
        affixBg.alpha = 0.15;
        var var2180: Float = wid - Std.int(this.get_pixelScale());
        var var230: Int = Std.int(this.get_pixelScale());
        affixBg.posChanged = true;
        affixBg.x = var2180;
        affixBg.posChanged = true;
        affixBg.y = hei - var230;
        if (this.tier == null) {
            var affixBgColor: h3d.Vector = affixBg.color;
            var var2188: Null<Float> = 1.0;
            if (var2188 == null) {
                var2188 = 1.0;
            }
            var217 = Std.int(cast(var2188, Float) * 255.0) << 24 | 12566463;
            affixBgColor.x = (var217 >> 16 & 255) / 255.0;
            affixBgColor.y = (var217 >> 8 & 255) / 255.0;
            affixBgColor.z = (var217 & 255) / 255.0;
            affixBgColor.w = (var217 >>> 24) / 255.0;
        } else {
            var217 = Main.ME.options.getTierColor(this.tier);
            var affixBgColor2: h3d.Vector = affixBg.color;
            var var2217: Null<Float> = 1.0;
            if (var2217 == null) {
                var2217 = 1.0;
            }
            var230 = Std.int(cast(var2217, Float) * 255.0) << 24 | var217;
            affixBgColor2.x = (var230 >> 16 & 255) / 255.0;
            affixBgColor2.y = (var230 >> 8 & 255) / 255.0;
            affixBgColor2.z = (var230 & 255) / 255.0;
            affixBgColor2.w = (var230 >>> 24) / 255.0;
        }
        var var2247: Null<Int> = 0;
        var var2249: Null<Float> = cast 1;
        var var2251: Null<Float> = cast 1;
        var wrapper6: h2d.Layers = this.wrapper;
        if (var2251 == null) {
            var2251 = 0.0;
        }
        if (var2249 == null) {
            var2249 = 0.0;
        }
        if (var2247 == null) {
            var2247 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "iconTacticBig", var2247, null);
        if (wrapper6 != null) {
            wrapper6.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var2249, Float);
        pivot2.centerFactorY = cast(var2251, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite.smooth = zzSmooth3;
        }
        this.scroll = hSprite;
        var scroll2: HSprite = this.scroll;
        scroll2.posChanged = true;
        scroll2.x = wid;
        scroll2.posChanged = true;
        scroll2.y = hei;
        var scroll3: HSprite = this.scroll;
        var pixelScale3: Float = this.get_pixelScale();
        scroll3.posChanged = true;
        scroll3.scaleX = pixelScale3;
        scroll3.posChanged = true;
        scroll3.scaleY = pixelScale3;
        this.mainInfo = new Text(this.wrapper, true, null);
        var mainInfo3: Text = this.mainInfo;
        mainInfo3.maxWidthWanted = wid - Std.int(this.get_pixelScale() * 6.0);
        mainInfo3.onResize();
        this.mainInfo.set_textColor(16777215);
        this.descInfo = new Text(this.wrapper, true, null);
        var descInfo2: Text = this.descInfo;
        descInfo2.maxWidthWanted = wid - Std.int(this.get_pixelScale() * 6.0);
        descInfo2.onResize();
        this.descInfo.set_textColor(16777215);
        this.updateTexts();
        var scroll4: HSprite = this.scroll;
        var230 = Main.ME.options.getTierColor(this.tier);
        var color3: h3d.Vector = scroll4.color;
        var var2308: Null<Float> = 1.0;
        if (var2308 == null) {
            var2308 = 1.0;
        }
        var var2316: Int = Std.int(cast(var2308, Float) * 255.0) << 24 | var230;
        color3.x = (var2316 >> 16 & 255) / 255.0;
        color3.y = (var2316 >> 8 & 255) / 255.0;
        color3.z = (var2316 & 255) / 255.0;
        color3.w = (var2316 >>> 24) / 255.0;
        var mainInfo4: Text = this.mainInfo;
        var var2344: Float = Std.int(this.get_pixelScale() * 3.0);
        var230 = Std.int(this.get_pixelScale() * 40.0);
        var mainInfo2: Text = this.mainInfo;
        var var2351: Float = mainInfo2.get_textHeight() * mainInfo2.scaleY;
        var var2358: Float = mainInfoBg.y + (var230 - Std.int(var2351)) * 0.5;
        mainInfo4.posChanged = true;
        mainInfo4.x = var2344;
        mainInfo4.posChanged = true;
        mainInfo4.y = var2358;
        var descInfo3: Text = this.descInfo;
        var var2365: Float = Std.int(this.get_pixelScale() * 3.0);
        var var2368: Float = this.get_pixelScale() * 40.0;
        var var2376: Float = mainInfoBg.y + Std.int(var2368) + Std.int(this.get_pixelScale() * 2.0);
        descInfo3.posChanged = true;
        descInfo3.x = var2365;
        descInfo3.posChanged = true;
        descInfo3.y = var2376;
        var wrapper7: h2d.Layers = this.wrapper;
        line = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (wrapper7 != null) {
            wrapper7.addChild(line);
        }
        var linePivot2: SpritePivot = line.pivot;
        linePivot2.centerFactorX = 0.0;
        linePivot2.centerFactorY = 0.0;
        linePivot2.usingFactor = true;
        linePivot2.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            line.smooth = zzSmooth4;
        }
        var var2394: Int = wid - Std.int(this.get_pixelScale() * 6.0);
        if (!line.destroyed && line.lib != null && line.groupName != null && line.frameData != null) {
            var lineFrameData2: FrameData = line.frameData;
            line.rawTile.setPosition(lineFrameData2.x, lineFrameData2.y);
            line.rawTile.setSize(lineFrameData2.wid, lineFrameData2.hei);
            var realX7: Float = lineFrameData2.realX;
            var realY7: Float = lineFrameData2.realY;
            var realWid7: Float = lineFrameData2.realWid;
            var realHei7: Float = lineFrameData2.realHei;
            var2414 = new h2d.col.IPoint();
            if (!line.pivot.isUndefined && !line.pivot.usingFactor) {
                var2414.x = -Std.int(line.pivot.coordX + realX7);
                var2414.y = -Std.int(line.pivot.coordY + realY7);
            } else {
                if (!line.pivot.isUndefined && line.pivot.usingFactor) {
                    var2414.x = -Std.int(realWid7 * line.pivot.centerFactorX + realX7);
                    var2414.y = -Std.int(realHei7 * line.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = line.rawTile.width;
            var rawTileHeight6: Float = line.rawTile.height;
            var2414 = new h2d.col.IPoint();
            if (!line.pivot.isUndefined && !line.pivot.usingFactor) {
                var2414.x = -Std.int(line.pivot.coordX);
                var2414.y = -Std.int(line.pivot.coordY);
            } else {
                if (!line.pivot.isUndefined && line.pivot.usingFactor) {
                    var2414.x = -Std.int(rawTileWidth6 * line.pivot.centerFactorX);
                    var2414.y = -Std.int(rawTileHeight6 * line.pivot.centerFactorY);
                }
            }
        }
        line.rawTile.dx = var2414.x;
        line.rawTile.dy = var2414.y;
        line.posChanged = true;
        line.scaleX = var2394 / line.rawTile.width;
        var pixelScale4: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale4;
        line.alpha = 0.2;
        var var2493: Float = Std.int(this.get_pixelScale() * 3.0);
        var descInfoY: Float = this.descInfo.y;
        var descInfo4: Text = this.descInfo;
        var var2509: Float = descInfoY + Std.int(descInfo4.get_textHeight() * descInfo4.scaleY) + Std.int(this.get_pixelScale() * 2.0);
        line.posChanged = true;
        line.x = var2493;
        line.posChanged = true;
        line.y = var2509;
        var fPerk: h2d.Flow = new h2d.Flow(this.wrapper);
        fPerk.set_isVertical(true);
        var var2517: Float = this.get_pixelScale() * 2.0;
        var var2521: Float = line.y + Std.int(var2517);
        fPerk.posChanged = true;
        fPerk.y = var2521;
        for (p in hero.inventory.getAllPerks()) {
            if (ii._itemData == null) {
                dataItem5 = Data.item;
                iiKind18 = ii.kind;
                switch (iiKind18) {
                    case Weapon(enumParam2691):
                        var49 = enumParam2691;
                    case Active(enumParam2692):
                        var49 = enumParam2692;
                    case Talisman(enumParam2693):
                        var49 = enumParam2693;
                    case BagItem(enumParam2694):
                        var49 = enumParam2694;
                    case __D_Passive:
                        var49 = null;
                    case Consumable(enumParam2695):
                        var49 = enumParam2695;
                    case PreciousLoot(enumParam2696):
                        var49 = enumParam2696;
                    case Meta(enumParam2697):
                        var49 = enumParam2697;
                    case Perk(enumParam2698):
                        var49 = enumParam2698;
                    case Skin(enumParam2699):
                        var49 = enumParam2699;
                    case Head(enumParam2700):
                        var49 = enumParam2700;
                    case Aspect(enumParam2701):
                        var49 = enumParam2701;
                    case BossRushStatueUnlock(enumParam2702):
                        var49 = enumParam2702;
                }
                byId2 = dataItem5.byId;
                ii._itemData = dataItem5.byId.get(var49);
            }
            var2548 = ii._itemData;
            isAffectedByTier2 = p.isAffectedByTier(hero, ii._itemData.tier1);
            if (!isAffectedByTier2) {
                if (ii._itemData == null) {
                    dataItem6 = Data.item;
                    iiKind19 = ii.kind;
                    switch (iiKind19) {
                        case Weapon(enumParam2703):
                            var49 = enumParam2703;
                        case Active(enumParam2704):
                            var49 = enumParam2704;
                        case Talisman(enumParam2705):
                            var49 = enumParam2705;
                        case BagItem(enumParam2706):
                            var49 = enumParam2706;
                        case __D_Passive:
                            var49 = null;
                        case Consumable(enumParam2707):
                            var49 = enumParam2707;
                        case PreciousLoot(enumParam2708):
                            var49 = enumParam2708;
                        case Meta(enumParam2709):
                            var49 = enumParam2709;
                        case Perk(enumParam2710):
                            var49 = enumParam2710;
                        case Skin(enumParam2711):
                            var49 = enumParam2711;
                        case Head(enumParam2712):
                            var49 = enumParam2712;
                        case Aspect(enumParam2713):
                            var49 = enumParam2713;
                        case BossRushStatueUnlock(enumParam2714):
                            var49 = enumParam2714;
                    }
                    byId3 = dataItem6.byId;
                    ii._itemData = dataItem6.byId.get(var49);
                }
                var2572 = ii._itemData;
                var2575 = !p.isAffectedByTier(hero, ii._itemData.tier2);
            } else {
                var2575 = false;
            }
            if (var2575) {
                continue;
            }
            f = new h2d.Flow(fPerk);
            fPerkY = fPerk.y;
            f.set_minHeight(Std.int((hei - fPerk.y) / 3.0));
            var2584 = h2d.FlowAlign.Middle;
            f.set_verticalAlign(var2584);
            pixelScale5 = this.get_pixelScale();
            f.set_horizontalSpacing(Std.int(pixelScale5 * 3.0));
            pixelScale6 = this.get_pixelScale();
            var2594 = Std.int(pixelScale6 * 5.0);
            f.set_paddingLeft(var2594);
            f.set_paddingRight(var2594);
            f.set_maxWidth(wid);
            pKind = p.kind;
            switch (pKind) {
                case Weapon(enumParam2679):
                    var49 = enumParam2679;
                case Active(enumParam2680):
                    var49 = enumParam2680;
                case Talisman(enumParam2681):
                    var49 = enumParam2681;
                case BagItem(enumParam2682):
                    var49 = enumParam2682;
                case __D_Passive:
                    var49 = null;
                case Consumable(enumParam2683):
                    var49 = enumParam2683;
                case PreciousLoot(enumParam2684):
                    var49 = enumParam2684;
                case Meta(enumParam2685):
                    var49 = enumParam2685;
                case Perk(enumParam2686):
                    var49 = enumParam2686;
                case Skin(enumParam2687):
                    var49 = enumParam2687;
                case Head(enumParam2688):
                    var49 = enumParam2688;
                case Aspect(enumParam2689):
                    var49 = enumParam2689;
                case BossRushStatueUnlock(enumParam2690):
                    var49 = enumParam2690;
            }
            icon = Icon.createItemIcon(var49, f);
            pixelScale7 = this.get_pixelScale();
            icon.posChanged = true;
            icon.scaleX = pixelScale7;
            icon.posChanged = true;
            icon.scaleY = pixelScale7;
            gameplayDesc2 = p.getGameplayDesc(1);
            t = Assets.makeText(gameplayDesc2, null, null, f);
            iconTile = icon.tile;
            tileWidth = icon.tile.width;
            pixelScale8 = this.get_pixelScale();
            var2628 = wid - Std.int(pixelScale8 * tileWidth);
            fHorizontalSpacing = f.horizontalSpacing;
            var2630 = var2628 - f.horizontalSpacing;
            fPaddingLeft = f.paddingLeft;
            t.maxWidthWanted = var2630 - f.paddingLeft * 2;
            t.onResize();
        }
        this.inter = new h2d.Interactive(wid, hei, this.wrapper, null);
    }

    public function get_brutTier(): Int {
        return this.hero.brutalityTier;
    }

    public function get_tactTier(): Int {
        return this.hero.tacticTier;
    }

    public function get_survTier(): Int {
        return this.hero.survivalTier;
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function getBaseLife(): Int {
        var heroInventory: tool.Inventory = this.hero.inventory;
        var brutTier: Int = this.get_brutTier();
        var tactTier: Int = this.get_tactTier();
        var survTier: Int = this.get_survTier();
        return Const.scaleHeroLifeToTier(cast 100, heroInventory, brutTier, tactTier, survTier);
    }

    public function updateTexts(): Void {
        var baseLife: Int = this.getBaseLife();
        var scaleFactor: Float = 1.15;
        var var26: Float = 100.0 * (scaleFactor - 1.0);
        var roundedScaleFactor: Int = Std.int((100.0 * (scaleFactor - 1.0) > 0.0 ? var26 + 0.5 : (var26 < 0.0 ? var26 - 0.5 : 0.0)));
        var totalScale: Array<Float> = ([] : Array<Float>);
        var scaledLife: Array<Int> = ([] : Array<Int>);
        var lifeDelta: Array<Int> = ([] : Array<Int>);
        var lifeDeltaPct: Array<Float> = ([] : Array<Float>);
        var calculateScale: ((Int, Int, Int, Int) -> Void) = (__lam0: Int, __lam1: Int, __lam2: Int, __lam3: Int) -> __anon_37607(__ClosureCtx_24352.Ctx(baseLife, scaleFactor, totalScale, scaledLife, lifeDelta, lifeDeltaPct, this), __lam0, __lam1, __lam2, __lam3);
        var tier2: String = this.tier;
        switch (tier2) {
            case "Brutality":
                calculateScale(this.get_brutTier(), this.brutIncrease, 0, 0);
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% damage on {BRUTALITY@BR} objects (Total: +::total::%). || Stat damage desc", { _prct: roundedScaleFactor, _total: totalScale[0] }));
            case "Survival":
                calculateScale(this.get_survTier(), 0, 0, this.survIncrease);
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% damage on {SURVIVAL@SU} objects (Total: +::total::%).", { _prct: roundedScaleFactor, _total: totalScale[0] }));
            case "Tactic":
                calculateScale(this.get_tactTier(), 0, this.tactIncrease, 0);
                this.mainInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% damage on {TACTIC@TA} objects (Total: +::total::%).", { _prct: roundedScaleFactor, _total: totalScale[0] }));
        }
        if (lifeDeltaPct[0] > 0.0) {
            this.descInfo.set_text(GetText.inlineL113(Lang.t, "+::prct::% PV.", { _prct: lifeDeltaPct[0] }));
        }
    }

    public function setSelected(tw: Tweenie, selected: Bool, instant: Bool = false): Void {
        var wrapperAlpha: Float = (selected ? 1.0 : 0.55);
        if (instant) {
            this.wrapper.alpha = wrapperAlpha;
        } else {
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var getter1: (Void -> Dynamic) = () -> cast this.wrapper.alpha;
            var setter1: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.wrapper.alpha = cast(_setV, Float); };
            var _tween: Tween = tw.create_(getter1, setter1,  null, wrapperAlpha, null, cast(v02, Float) * 1000.0);
        }
    }

    public static function __anon_37607(baseLife: __ClosureCtx_24352, scaleFactor: Int, totalScale: Int, scaledLife: Int, lifeDelta: Int): Void {
        var var25: Float = 100.0 * (Math.pow((switch (baseLife) { case __ClosureCtx_24352.Ctx(_, __param, _, _, _, _, _): __param; }), scaleFactor) - 1.0);
        var var7: Int = Std.int((var25 > 0.0 ? var25 + 0.5 : (var25 < 0.0 ? var25 - 0.5 : 0.0)));
        var var10: Array<Float> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, __param, _, _, _, _): __param; });
        var10[0] = var7;
        var heroInventory: tool.Inventory = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).hero.inventory;
        var var38: Int = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).get_brutTier() + totalScale;
        var var41: Int = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).get_tactTier() + scaledLife;
        var survTier: Int = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, _, __param): __param; }).get_survTier();
        var scaleHeroLifeToTier2: Int = Const.scaleHeroLifeToTier(cast 100, heroInventory, var38, var41, survTier + lifeDelta);
        var var19: Array<Int> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, __param, _, _, _): __param; });
        var19[0] = scaleHeroLifeToTier2;
        var var49: Array<Int> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, __param, _, _): __param; });
        var49[0] = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, __param, _, _, _): __param; })[0] - (switch (baseLife) { case __ClosureCtx_24352.Ctx(__param, _, _, _, _, _, _): __param; });
        var var75: Float = 100 * (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, __param, _, _): __param; })[0] / (switch (baseLife) { case __ClosureCtx_24352.Ctx(__param, _, _, _, _, _, _): __param; });
        var var80: Int = Std.int((var75 > 0.0 ? var75 + 0.5 : (var75 < 0.0 ? var75 - 0.5 : 0.0)));
        var var81: Array<Float> = (switch (baseLife) { case __ClosureCtx_24352.Ctx(_, _, _, _, _, __param, _): __param; });
        var81[0] = var80;
    }
}

class TierSelect extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var sourceEnt: Entity;
    public var hero: en.Hero;
    public var fb: FlowBox;
    public var title: Text;
    public var line: HSprite;
    public var selection: h2d.TileGroup.ScaleGrid;
    public var selectionAlphaOverride: Null<Float>;
    public var selectionBlinkTime: Float;
    public var fTier: h2d.Flow;
    public var tiers: Array<Pkg_ui_TierSelect_TierInfo>;
    public var curTierId: Int;
    public var ii: tool.InventItem;
    public var closing: Bool;
    public var hasPerkAffected: Bool;
    public var tiersWid: Int;
    public var tiersHei: Int;

    public function new(hero: en.Hero, sourceEnt: Entity, i: tool.InventItem) {
        var var61: String = "";
        var var65: Bool;
        var var66: Bool;
        var hasBr: Bool;
        var var70: Bool;
        var var71: Bool;
        var hasTa: Bool;
        var var74: Bool;
        var var75: Bool;
        var hasSu: Bool;
        var var357: Int;
        var var86: (Void -> Float);
        var var88: ((Float) -> Void);
        var var369: Int;
        this.hasPerkAffected = false;
        super(Main.ME);
        this.ii = i;
        this.sourceEnt = sourceEnt;
        this.hero = hero;
        this.closing = false;
        pr.Game.ME.modalPause();
        pr.Game.ME.hud.hideRightAndPerks(null);
        this.controller = Boot.ME.controller.createAccess("modal", true);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 5, cast 7);
        this.root.addChildAt(this.fb, 0);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "CHOISISSEZ 1 AMÉLIORATION", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var fb2: FlowBox = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fb2 != null) {
            fb2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            hSprite.smooth = zzSmooth5;
        }
        this.line = hSprite;
        this.line.alpha = 0.2;
        var var45: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(1);
        var45[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var45));
        this.fTier = new h2d.Flow(this.fb);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        var iiKind: tool.InventItemKind = this.ii.kind;
        switch (iiKind) {
            case Weapon(enumParam381):
                var61 = enumParam381;
            case Active(enumParam382):
                var61 = enumParam382;
            case Talisman(enumParam383):
                var61 = enumParam383;
            case BagItem(enumParam384):
                var61 = enumParam384;
            case __D_Passive:
                var61 = null;
            case Consumable(enumParam385):
                var61 = enumParam385;
            case PreciousLoot(enumParam386):
                var61 = enumParam386;
            case Meta(enumParam387):
                var61 = enumParam387;
            case Perk(enumParam388):
                var61 = enumParam388;
            case Skin(enumParam389):
                var61 = enumParam389;
            case Head(enumParam390):
                var61 = enumParam390;
            case Aspect(enumParam391):
                var61 = enumParam391;
            case BossRushStatueUnlock(enumParam392):
                var61 = enumParam392;
        }
        var var62: String = "AnyUp";
        if (var61 != "AnyUp") {
            var iiKind2: tool.InventItemKind = this.ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam417):
                    var62 = enumParam417;
                case Active(enumParam418):
                    var62 = enumParam418;
                case Talisman(enumParam419):
                    var62 = enumParam419;
                case BagItem(enumParam420):
                    var62 = enumParam420;
                case __D_Passive:
                    var62 = null;
                case Consumable(enumParam421):
                    var62 = enumParam421;
                case PreciousLoot(enumParam422):
                    var62 = enumParam422;
                case Meta(enumParam423):
                    var62 = enumParam423;
                case Perk(enumParam424):
                    var62 = enumParam424;
                case Skin(enumParam425):
                    var62 = enumParam425;
                case Head(enumParam426):
                    var62 = enumParam426;
                case Aspect(enumParam427):
                    var62 = enumParam427;
                case BossRushStatueUnlock(enumParam428):
                    var62 = enumParam428;
            }
            var65 = var62 == "BTUp";
        } else {
            var65 = true;
        }
        if (!var65) {
            var iiKind5: tool.InventItemKind = this.ii.kind;
            switch (iiKind5) {
                case Weapon(enumParam429):
                    var62 = enumParam429;
                case Active(enumParam430):
                    var62 = enumParam430;
                case Talisman(enumParam431):
                    var62 = enumParam431;
                case BagItem(enumParam432):
                    var62 = enumParam432;
                case __D_Passive:
                    var62 = null;
                case Consumable(enumParam433):
                    var62 = enumParam433;
                case PreciousLoot(enumParam434):
                    var62 = enumParam434;
                case Meta(enumParam435):
                    var62 = enumParam435;
                case Perk(enumParam436):
                    var62 = enumParam436;
                case Skin(enumParam437):
                    var62 = enumParam437;
                case Head(enumParam438):
                    var62 = enumParam438;
                case Aspect(enumParam439):
                    var62 = enumParam439;
                case BossRushStatueUnlock(enumParam440):
                    var62 = enumParam440;
            }
            var66 = var62 == "BSUp";
        } else {
            var66 = true;
        }
        if (!var66) {
            var iiKind6: tool.InventItemKind = this.ii.kind;
            switch (iiKind6) {
                case Weapon(enumParam441):
                    var62 = enumParam441;
                case Active(enumParam442):
                    var62 = enumParam442;
                case Talisman(enumParam443):
                    var62 = enumParam443;
                case BagItem(enumParam444):
                    var62 = enumParam444;
                case __D_Passive:
                    var62 = null;
                case Consumable(enumParam445):
                    var62 = enumParam445;
                case PreciousLoot(enumParam446):
                    var62 = enumParam446;
                case Meta(enumParam447):
                    var62 = enumParam447;
                case Perk(enumParam448):
                    var62 = enumParam448;
                case Skin(enumParam449):
                    var62 = enumParam449;
                case Head(enumParam450):
                    var62 = enumParam450;
                case Aspect(enumParam451):
                    var62 = enumParam451;
                case BossRushStatueUnlock(enumParam452):
                    var62 = enumParam452;
            }
            hasBr = var62 == "QuarterUp";
        } else {
            hasBr = true;
        }
        var iiKind7: tool.InventItemKind = this.ii.kind;
        switch (iiKind7) {
            case Weapon(enumParam393):
                var62 = enumParam393;
            case Active(enumParam394):
                var62 = enumParam394;
            case Talisman(enumParam395):
                var62 = enumParam395;
            case BagItem(enumParam396):
                var62 = enumParam396;
            case __D_Passive:
                var62 = null;
            case Consumable(enumParam397):
                var62 = enumParam397;
            case PreciousLoot(enumParam398):
                var62 = enumParam398;
            case Meta(enumParam399):
                var62 = enumParam399;
            case Perk(enumParam400):
                var62 = enumParam400;
            case Skin(enumParam401):
                var62 = enumParam401;
            case Head(enumParam402):
                var62 = enumParam402;
            case Aspect(enumParam403):
                var62 = enumParam403;
            case BossRushStatueUnlock(enumParam404):
                var62 = enumParam404;
        }
        var var220: String = "AnyUp";
        if (var62 != "AnyUp") {
            var iiKind3: tool.InventItemKind = this.ii.kind;
            switch (iiKind3) {
                case Weapon(enumParam453):
                    var220 = enumParam453;
                case Active(enumParam454):
                    var220 = enumParam454;
                case Talisman(enumParam455):
                    var220 = enumParam455;
                case BagItem(enumParam456):
                    var220 = enumParam456;
                case __D_Passive:
                    var220 = null;
                case Consumable(enumParam457):
                    var220 = enumParam457;
                case PreciousLoot(enumParam458):
                    var220 = enumParam458;
                case Meta(enumParam459):
                    var220 = enumParam459;
                case Perk(enumParam460):
                    var220 = enumParam460;
                case Skin(enumParam461):
                    var220 = enumParam461;
                case Head(enumParam462):
                    var220 = enumParam462;
                case Aspect(enumParam463):
                    var220 = enumParam463;
                case BossRushStatueUnlock(enumParam464):
                    var220 = enumParam464;
            }
            var70 = var220 == "BTUp";
        } else {
            var70 = true;
        }
        if (!var70) {
            var iiKind8: tool.InventItemKind = this.ii.kind;
            switch (iiKind8) {
                case Weapon(enumParam465):
                    var220 = enumParam465;
                case Active(enumParam466):
                    var220 = enumParam466;
                case Talisman(enumParam467):
                    var220 = enumParam467;
                case BagItem(enumParam468):
                    var220 = enumParam468;
                case __D_Passive:
                    var220 = null;
                case Consumable(enumParam469):
                    var220 = enumParam469;
                case PreciousLoot(enumParam470):
                    var220 = enumParam470;
                case Meta(enumParam471):
                    var220 = enumParam471;
                case Perk(enumParam472):
                    var220 = enumParam472;
                case Skin(enumParam473):
                    var220 = enumParam473;
                case Head(enumParam474):
                    var220 = enumParam474;
                case Aspect(enumParam475):
                    var220 = enumParam475;
                case BossRushStatueUnlock(enumParam476):
                    var220 = enumParam476;
            }
            var71 = var220 == "TSUp";
        } else {
            var71 = true;
        }
        if (!var71) {
            var iiKind9: tool.InventItemKind = this.ii.kind;
            switch (iiKind9) {
                case Weapon(enumParam477):
                    var220 = enumParam477;
                case Active(enumParam478):
                    var220 = enumParam478;
                case Talisman(enumParam479):
                    var220 = enumParam479;
                case BagItem(enumParam480):
                    var220 = enumParam480;
                case __D_Passive:
                    var220 = null;
                case Consumable(enumParam481):
                    var220 = enumParam481;
                case PreciousLoot(enumParam482):
                    var220 = enumParam482;
                case Meta(enumParam483):
                    var220 = enumParam483;
                case Perk(enumParam484):
                    var220 = enumParam484;
                case Skin(enumParam485):
                    var220 = enumParam485;
                case Head(enumParam486):
                    var220 = enumParam486;
                case Aspect(enumParam487):
                    var220 = enumParam487;
                case BossRushStatueUnlock(enumParam488):
                    var220 = enumParam488;
            }
            hasTa = var220 == "QuarterUp";
        } else {
            hasTa = true;
        }
        var iiKind10: tool.InventItemKind = this.ii.kind;
        switch (iiKind10) {
            case Weapon(enumParam405):
                var220 = enumParam405;
            case Active(enumParam406):
                var220 = enumParam406;
            case Talisman(enumParam407):
                var220 = enumParam407;
            case BagItem(enumParam408):
                var220 = enumParam408;
            case __D_Passive:
                var220 = null;
            case Consumable(enumParam409):
                var220 = enumParam409;
            case PreciousLoot(enumParam410):
                var220 = enumParam410;
            case Meta(enumParam411):
                var220 = enumParam411;
            case Perk(enumParam412):
                var220 = enumParam412;
            case Skin(enumParam413):
                var220 = enumParam413;
            case Head(enumParam414):
                var220 = enumParam414;
            case Aspect(enumParam415):
                var220 = enumParam415;
            case BossRushStatueUnlock(enumParam416):
                var220 = enumParam416;
        }
        var var287: String = "AnyUp";
        if (var220 != "AnyUp") {
            var iiKind4: tool.InventItemKind = this.ii.kind;
            switch (iiKind4) {
                case Weapon(enumParam489):
                    var287 = enumParam489;
                case Active(enumParam490):
                    var287 = enumParam490;
                case Talisman(enumParam491):
                    var287 = enumParam491;
                case BagItem(enumParam492):
                    var287 = enumParam492;
                case __D_Passive:
                    var287 = null;
                case Consumable(enumParam493):
                    var287 = enumParam493;
                case PreciousLoot(enumParam494):
                    var287 = enumParam494;
                case Meta(enumParam495):
                    var287 = enumParam495;
                case Perk(enumParam496):
                    var287 = enumParam496;
                case Skin(enumParam497):
                    var287 = enumParam497;
                case Head(enumParam498):
                    var287 = enumParam498;
                case Aspect(enumParam499):
                    var287 = enumParam499;
                case BossRushStatueUnlock(enumParam500):
                    var287 = enumParam500;
            }
            var74 = var287 == "TSUp";
        } else {
            var74 = true;
        }
        if (!var74) {
            var iiKind11: tool.InventItemKind = this.ii.kind;
            switch (iiKind11) {
                case Weapon(enumParam501):
                    var287 = enumParam501;
                case Active(enumParam502):
                    var287 = enumParam502;
                case Talisman(enumParam503):
                    var287 = enumParam503;
                case BagItem(enumParam504):
                    var287 = enumParam504;
                case __D_Passive:
                    var287 = null;
                case Consumable(enumParam505):
                    var287 = enumParam505;
                case PreciousLoot(enumParam506):
                    var287 = enumParam506;
                case Meta(enumParam507):
                    var287 = enumParam507;
                case Perk(enumParam508):
                    var287 = enumParam508;
                case Skin(enumParam509):
                    var287 = enumParam509;
                case Head(enumParam510):
                    var287 = enumParam510;
                case Aspect(enumParam511):
                    var287 = enumParam511;
                case BossRushStatueUnlock(enumParam512):
                    var287 = enumParam512;
            }
            var75 = var287 == "BSUp";
        } else {
            var75 = true;
        }
        if (!var75) {
            var iiKind12: tool.InventItemKind = this.ii.kind;
            switch (iiKind12) {
                case Weapon(enumParam513):
                    var287 = enumParam513;
                case Active(enumParam514):
                    var287 = enumParam514;
                case Talisman(enumParam515):
                    var287 = enumParam515;
                case BagItem(enumParam516):
                    var287 = enumParam516;
                case __D_Passive:
                    var287 = null;
                case Consumable(enumParam517):
                    var287 = enumParam517;
                case PreciousLoot(enumParam518):
                    var287 = enumParam518;
                case Meta(enumParam519):
                    var287 = enumParam519;
                case Perk(enumParam520):
                    var287 = enumParam520;
                case Skin(enumParam521):
                    var287 = enumParam521;
                case Head(enumParam522):
                    var287 = enumParam522;
                case Aspect(enumParam523):
                    var287 = enumParam523;
                case BossRushStatueUnlock(enumParam524):
                    var287 = enumParam524;
            }
            hasSu = var287 == "QuarterUp";
        } else {
            hasSu = true;
        }
        for (p in hero.inventory.getAllPerks()) {
            if (p.isAffectedByTier(hero, "Brutality") && hasBr || p.isAffectedByTier(hero, "Tactic") && hasTa || p.isAffectedByTier(hero, "Survival") && hasSu) {
                this.hasPerkAffected = true;
                break;
            }
        }
        this.fTier.onBeforeReflow = () -> __anon_37610(__ClosureCtx_24360.Ctx(hasBr, hasTa, hasSu, this));
        this.curTierId = 0;
        this.firstOnResize();
        var fb3: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var357 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var357 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y -= var357;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var85: (Void -> Dynamic) = () -> this.fb.y;
        if (var85 == null) {
            var86 = null;
        } else {
            var86 = () -> cast(var85(), Float);
        }
        var var87: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var88 = var87;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var369 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var369 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var86, var88, null, fbY + var369, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 100.0);
    };
    }

    public function get_tiersWid(): Int {
        var var6: String = "";
        var var9: Bool;
        var iiKind: tool.InventItemKind = this.ii.kind;
        switch (iiKind) {
            case Weapon(enumParam45):
                var6 = enumParam45;
            case Active(enumParam46):
                var6 = enumParam46;
            case Talisman(enumParam47):
                var6 = enumParam47;
            case BagItem(enumParam48):
                var6 = enumParam48;
            case __D_Passive:
                var6 = null;
            case Consumable(enumParam49):
                var6 = enumParam49;
            case PreciousLoot(enumParam50):
                var6 = enumParam50;
            case Meta(enumParam51):
                var6 = enumParam51;
            case Perk(enumParam52):
                var6 = enumParam52;
            case Skin(enumParam53):
                var6 = enumParam53;
            case Head(enumParam54):
                var6 = enumParam54;
            case Aspect(enumParam55):
                var6 = enumParam55;
            case BossRushStatueUnlock(enumParam56):
                var6 = enumParam56;
        }
        var var7: String = "AnyUp";
        if (var6 != "AnyUp") {
            var iiKind2: tool.InventItemKind = this.ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam57):
                    var7 = enumParam57;
                case Active(enumParam58):
                    var7 = enumParam58;
                case Talisman(enumParam59):
                    var7 = enumParam59;
                case BagItem(enumParam60):
                    var7 = enumParam60;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam61):
                    var7 = enumParam61;
                case PreciousLoot(enumParam62):
                    var7 = enumParam62;
                case Meta(enumParam63):
                    var7 = enumParam63;
                case Perk(enumParam64):
                    var7 = enumParam64;
                case Skin(enumParam65):
                    var7 = enumParam65;
                case Head(enumParam66):
                    var7 = enumParam66;
                case Aspect(enumParam67):
                    var7 = enumParam67;
                case BossRushStatueUnlock(enumParam68):
                    var7 = enumParam68;
            }
            var9 = var7 == "QuarterUp";
        } else {
            var9 = true;
        }
        return Std.int(cast(this.fTier.minWidth, Int) / (var9 ? 3 : 2));
    }

    public function get_tiersHei(): Int {
        var var19: Int;
        var var18: Float = pr.Game.ME.hud.leftFlowT.localToGlobal(null).y - Std.int(this.get_pixelScale() * 30.0) * 2;
        if (this.hasPerkAffected) {
            var19 = 0;
        } else {
            var19 = Std.int(this.get_pixelScale() * 40.0);
        }
        return Std.int(var18 - var19);
    }

    public function firstOnResize(): Void {
        this.onResize();
    }

    public function addTier(wid: Int, hei: Int, ii: tool.InventItem, mainTier: String): Void {
        var tierInfo: Pkg_ui_TierSelect_TierInfo = new Pkg_ui_TierSelect_TierInfo(this.fTier, this.hero, wid, hei, ii, mainTier);
        tierInfo.inter.onMove = (this_) -> {
        var curTierId2: Int = this.curTierId;
        if (curTierId2 != this.tiers.indexOf(tierInfo, null)) {
            var indexOf2: Int = this.tiers.indexOf(tierInfo, null);
            this.select(indexOf2);
        }
        return;
    };
        tierInfo.inter.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.validate();
        }
    };
        this.tiers.push(tierInfo);
        var tw2: Tweenie = this.tw;
        var curTierId3: Int = this.curTierId;
        var indexOf3: Int = this.tiers.indexOf(tierInfo, null);
        tierInfo.setSelected(tw2, curTierId3 == indexOf3, true);
    }

    public function select(id: Int, instant: Bool = false): Void {
        var var133: (Void -> Float);
        var var45: ((Float) -> Void);
        var var163: (Void -> Float);
        var var165: ((Float) -> Void);
        var var200: (Void -> Float);
        var var202: ((Float) -> Void);
        var var237: (Void -> Float);
        var var239: ((Float) -> Void);
        if (id == this.tiers.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.tiers.length - 1;
        }
        var prevId: Int = this.curTierId;
        this.curTierId = id;
        if (prevId != this.curTierId) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        if (instant) {
            var selection2: h2d.TileGroup.ScaleGrid = this.selection;
            var var62: Float = this.tiers[this.curTierId].wrapper.x - Std.int(this.get_pixelScale() * 4.0);
            var var74: Float = this.tiers[this.curTierId].wrapper.y - Std.int(this.get_pixelScale() * 4.0);
            selection2.posChanged = true;
            selection2.x = var62;
            selection2.posChanged = true;
            selection2.y = var74;
            var selection4: h2d.TileGroup.ScaleGrid = this.selection;
            var wid2: Int = this.tiers[this.curTierId].wid;
            var var34: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale: Float = this.get_pixelScale();
            selection4.set_width(Std.int((wid2 + var34) / pixelScale));
            var selection3: h2d.TileGroup.ScaleGrid = this.selection;
            var hei2: Int = this.tiers[this.curTierId].hei;
            var var35: Int = Std.int(this.get_pixelScale() * 8.0);
            var pixelScale2: Float = this.get_pixelScale();
            selection3.set_height(Std.int((hei2 + var35) / pixelScale2));
        } else {
            var tw2: Tweenie = this.tw;
            var var128: Float = this.tiers[this.curTierId].wrapper.x - Std.int(this.get_pixelScale() * 4.0);
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var43: (Void -> Dynamic) = () -> this.selection.x;
            if (var43 == null) {
                var133 = null;
            } else {
                var133 = () -> cast(var43(), Float);
            }
            var var44: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Selection: h2d.TileGroup.ScaleGrid = this.selection;
        arg0Selection.posChanged = true;
        arg0Selection.x = cast(_setV, Float);
    };
            var45 = var44;
            var _tween: Tween = tw2.create_(var133, var45, null, var128, TType.TEaseOut, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var var152: Float = this.tiers[this.curTierId].wrapper.y - Std.int(this.get_pixelScale() * 4.0);
            var v03: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var162: (Void -> Dynamic) = () -> this.selection.y;
            if (var162 == null) {
                var163 = null;
            } else {
                var163 = () -> cast(var162(), Float);
            }
            var var164: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Selection: h2d.TileGroup.ScaleGrid = this.selection;
        arg0Selection.posChanged = true;
        arg0Selection.y = cast(_setV, Float);
    };
            var165 = var164;
            _tween = tw3.create_(var163, var165, null, var152, TType.TEaseOut, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var wid3: Int = this.tiers[this.curTierId].wid;
            var var184: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale3: Float = this.get_pixelScale();
            var var189: Float = (wid3 + var184) / pixelScale3;
            var v04: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var199: (Void -> Dynamic) = () -> this.selection.width;
            if (var199 == null) {
                var200 = null;
            } else {
                var200 = () -> cast(var199(), Float);
            }
            var var201: ((Dynamic) -> Void) = (_setV) -> this.selection.set_width(cast(_setV, Int));
            var202 = var201;
            _tween = tw4.create_(var200, var202, null, var189, TType.TEaseOut, cast(v04, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var hei3: Int = this.tiers[this.curTierId].hei;
            var var221: Int = Std.int(this.get_pixelScale() * 8.0);
            var pixelScale4: Float = this.get_pixelScale();
            var var226: Float = (hei3 + var221) / pixelScale4;
            var v05: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var236: (Void -> Dynamic) = () -> this.selection.height;
            if (var236 == null) {
                var237 = null;
            } else {
                var237 = () -> cast(var236(), Float);
            }
            var var238: ((Dynamic) -> Void) = (_setV) -> this.selection.set_height(cast(_setV, Int));
            var239 = var238;
            _tween = tw5.create_(var237, var239, null, var226, TType.TEaseOut, cast(v05, Float) * 1000.0);
        }
        for (tier in this.tiers) {
            tier.setSelected(this.tw, this.tiers[this.curTierId] == tier, instant);
        }
        this.updateCursor();
    }

    public function updateCursor(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var19: String = "";
        if (!this.closing && pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            var hud2: HUD = pr.Game.ME.hud;
            var hero2: en.Hero = this.hero;
            var ii2: tool.InventItem = this.tiers[this.curTierId].ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam44):
                        var19 = enumParam44;
                    case Active(enumParam45):
                        var19 = enumParam45;
                    case Talisman(enumParam46):
                        var19 = enumParam46;
                    case BagItem(enumParam47):
                        var19 = enumParam47;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam48):
                        var19 = enumParam48;
                    case PreciousLoot(enumParam49):
                        var19 = enumParam49;
                    case Meta(enumParam50):
                        var19 = enumParam50;
                    case Perk(enumParam51):
                        var19 = enumParam51;
                    case Skin(enumParam52):
                        var19 = enumParam52;
                    case Head(enumParam53):
                        var19 = enumParam53;
                    case Aspect(enumParam54):
                        var19 = enumParam54;
                    case BossRushStatueUnlock(enumParam55):
                        var19 = enumParam55;
                }
                ii2._itemData = dataItem.byId.get(var19);
            }
            hud2.showBuffFor(hero2, ii2._itemData.tier1);
        }
    }

    public function validate(): Void {
        var var14: String = "";
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var var69: (Void -> Float);
        var var71: ((Float) -> Void);
        var var77: Int;
        this.select(this.curTierId);
        this.hero.applyItemPickEffect(this.sourceEnt, this.tiers[this.curTierId].ii);
        var iiKind: tool.InventItemKind = this.tiers[this.curTierId].ii.kind;
        switch (iiKind) {
            case Weapon(enumParam88):
                var14 = enumParam88;
            case Active(enumParam89):
                var14 = enumParam89;
            case Talisman(enumParam90):
                var14 = enumParam90;
            case BagItem(enumParam91):
                var14 = enumParam91;
            case __D_Passive:
                var14 = null;
            case Consumable(enumParam92):
                var14 = enumParam92;
            case PreciousLoot(enumParam93):
                var14 = enumParam93;
            case Meta(enumParam94):
                var14 = enumParam94;
            case Perk(enumParam95):
                var14 = enumParam95;
            case Skin(enumParam96):
                var14 = enumParam96;
            case Head(enumParam97):
                var14 = enumParam97;
            case Aspect(enumParam98):
                var14 = enumParam98;
            case BossRushStatueUnlock(enumParam99):
                var14 = enumParam99;
        }
        pr.Game.ME.data.tierDistribution.registerPick(var14, null);
        this.closing = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hideBuffs();
            pr.Game.ME.resume();
        }
        var tw2: Tweenie = this.tw;
        var var24: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var24 == null) {
            var25 = null;
        } else {
            var25 = () -> cast(var24(), Float);
        }
        var var26: ((Dynamic) -> Void) = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
        var27 = var26;
        tw2.create_(var25, var27, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;
        var var68: (Void -> Dynamic) = () -> this.fb.y;
        if (var68 == null) {
            var69 = null;
        } else {
            var69 = () -> cast(var68(), Float);
        }
        var var70: ((Dynamic) -> Void) = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
        var71 = var70;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var77 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var77 = hxd.Window.getInstance().get_height();
        }
        tw3.create_(var69, var71, null, fbY - var77, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.showRightAndPerks(null);
        }
    }

    public override function onResize(): Void {
        var var27: h2d.col.IPoint;
        var var135: Int;
        super.onResize();
        this.fTier.reflow();
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var55: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = var55;
        this.title.onResize();
        var line2: HSprite = this.line;
        var fTierMinWidth: Null<Int> = this.fTier.minWidth;
        var var60: Float = this.get_pixelScale() * 12.0;
        var var61: Int = cast(fTierMinWidth, Int) - Std.int(var60);
        var line3: HSprite = this.line;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var27 = new h2d.col.IPoint();
            var pivot2: SpritePivot = line3.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                var27.x = -Std.int(line3.pivot.coordX + realX2);
                var27.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var27.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var27.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var27 = new h2d.col.IPoint();
            var pivot3: SpritePivot = line3.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var27.x = -Std.int(line3.pivot.coordX);
                var27.y = -Std.int(line3.pivot.coordY);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var27.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var27.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var27.x;
        line3.rawTile.dy = var27.y;
        line2.posChanged = true;
        line2.scaleX = var61 / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale;
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var135 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var135 = hxd.Window.getInstance().get_width();
        }
        var fbBox: UIBox = this.fb.box;
        var var148: Float = Std.int(var135 - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var y2: Float = pr.Game.ME.hud.leftFlowT.localToGlobal(null).y;
        var fbBox2: UIBox = this.fb.box;
        var var167: Int = Std.int(y2 - (fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2)) >> 1;
        fb2.posChanged = true;
        fb2.x = var148;
        fb2.posChanged = true;
        fb2.y = var167;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var pixelScale2: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale2;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale2;
        this.select(this.curTierId, true);
    }

    public override function update(): Void {
        var controller2: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var68: Int;
        var var76: Bool;
        var var80: Int;
        var var18: Bool;
        var var92: Int;
        var var20: Bool;
        var var102: Bool;
        var var122: Bool;
        var cd2: Cooldown;
        var var140: Float;
        var var28: CdInst;
        var var160: CdInst;
        var cd3: Cooldown;
        var var185: Float;
        var var188: CdInst;
        var var209: CdInst;
        var controller3: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var268: Int;
        var var278: Bool;
        var var282: Int;
        var var292: Bool;
        var var296: Int;
        var var33: Bool;
        var var306: Bool;
        var var326: Bool;
        var cd4: Cooldown;
        var var351: Float;
        var var354: CdInst;
        var var375: CdInst;
        var cd5: Cooldown;
        var var401: Float;
        var var404: CdInst;
        var var425: CdInst;
        var parent4: tool.Controller;
        var var482: Int;
        var var492: Bool;
        var var496: Int;
        var var506: Bool;
        var var510: Int;
        var var34: Bool;
        var var520: Bool;
        super.update();
        if (this.controller != null) {
            if (this.curTierId < this.tiers.length - 1) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent2 = controller2.parent;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                        var68 = parent2.get_bindings().primary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var68 >= 0) {
                            var76 = hxd.Key.isDown(var68);
                        } else {
                            var76 = false;
                        }
                        if (!var76) {
                            var80 = parent2.get_bindings().secondary[13];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var80 >= 0) {
                                var18 = hxd.Key.isDown(var80);
                            } else {
                                var18 = false;
                            }
                        } else {
                            var18 = true;
                        }
                        if (!var18) {
                            var92 = parent2.get_bindings().third[13];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var92 >= 0) {
                                var20 = hxd.Key.isDown(var92);
                            } else {
                                var20 = false;
                            }
                            var102 = var20;
                        } else {
                            var102 = true;
                        }
                    } else {
                        var102 = true;
                    }
                    var122 = var102 || parent2.padIsDown(parent2.defaultInputsForDir(13)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(13)[1]);
                } else {
                    var122 = false;
                }
            } else {
                var122 = false;
            }
            if (var122 && !this.cd.fastCheck.exists(54525952)) {
                this.select(this.curTierId + 1);
                cd2 = this.cd;
                var140 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var28 = cd2._getCdObject(54525952);
                if (var28 == null || !(var140 < var28.frames) || !false) {
                    if (var140 <= 0.0) {
                        if (var28 != null) {
                            cd2.cdList.remove(var28);
                            var28.frames = 0.0;
                            var28.cb = null;
                            cd2.fastCheck.remove(var28.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var28 != null) {
                            var28.frames = var140;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var140));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var140 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var160 = cd2._getCdObject(54525952);
                            if (var160 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var160.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var185 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var188 = cd3._getCdObject(218103808);
                if (var188 == null || !(var185 < var188.frames) || !false) {
                    if (var185 <= 0.0) {
                        if (var188 != null) {
                            cd3.cdList.remove(var188);
                            var188.frames = 0.0;
                            var188.cb = null;
                            cd3.fastCheck.remove(var188.k);
                        }
                    } else {
                        cd3.fastCheck.set(218103808, true);
                        if (var188 != null) {
                            var188.frames = var185;
                        } else {
                            cd3.cdList.push(new CdInst(218103808, var185));
                        }
                    }
                    var zzCb1: (Void -> Dynamic) = null;
                    if (zzCb1 != null) {
                        if (var185 <= 0.0) {
                            (zzCb1 : () -> Dynamic)();
                        } else {
                            var209 = cd3._getCdObject(218103808);
                            if (var209 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var209.cb = null;
                        }
                    }
                }
            }
            if (this.curTierId > 0) {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent3 = controller3.parent;
                    if (!parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11]) && !parent3.padIsDown(parent3.get_bindings().padC[11])) {
                        var268 = parent3.get_bindings().primary[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var268 >= 0) {
                            var278 = hxd.Key.isDown(var268);
                        } else {
                            var278 = false;
                        }
                        if (!var278) {
                            var282 = parent3.get_bindings().secondary[11];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var282 >= 0) {
                                var292 = hxd.Key.isDown(var282);
                            } else {
                                var292 = false;
                            }
                        } else {
                            var292 = true;
                        }
                        if (!var292) {
                            var296 = parent3.get_bindings().third[11];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var296 >= 0) {
                                var33 = hxd.Key.isDown(var296);
                            } else {
                                var33 = false;
                            }
                            var306 = var33;
                        } else {
                            var306 = true;
                        }
                    } else {
                        var306 = true;
                    }
                    var326 = var306 || parent3.padIsDown(parent3.defaultInputsForDir(11)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(11)[1]);
                } else {
                    var326 = false;
                }
            } else {
                var326 = false;
            }
            if (var326 && !this.cd.fastCheck.exists(54525952)) {
                this.select(this.curTierId - 1);
                cd4 = this.cd;
                var351 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var354 = cd4._getCdObject(54525952);
                if (var354 == null || !(var351 < var354.frames) || !false) {
                    if (var351 <= 0.0) {
                        if (var354 != null) {
                            cd4.cdList.remove(var354);
                            var354.frames = 0.0;
                            var354.cb = null;
                            cd4.fastCheck.remove(var354.k);
                        }
                    } else {
                        cd4.fastCheck.set(54525952, true);
                        if (var354 != null) {
                            var354.frames = var351;
                        } else {
                            cd4.cdList.push(new CdInst(54525952, var351));
                        }
                    }
                    var zzCb2: (Void -> Dynamic) = null;
                    if (zzCb2 != null) {
                        if (var351 <= 0.0) {
                            (zzCb2 : () -> Dynamic)();
                        } else {
                            var375 = cd4._getCdObject(54525952);
                            if (var375 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var375.cb = null;
                        }
                    }
                }
                cd5 = this.cd;
                var401 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var404 = cd5._getCdObject(218103808);
                if (var404 == null || !(var401 < var404.frames) || !false) {
                    if (var401 <= 0.0) {
                        if (var404 != null) {
                            cd5.cdList.remove(var404);
                            var404.frames = 0.0;
                            var404.cb = null;
                            cd5.fastCheck.remove(var404.k);
                        }
                    } else {
                        cd5.fastCheck.set(218103808, true);
                        if (var404 != null) {
                            var404.frames = var401;
                        } else {
                            cd5.cdList.push(new CdInst(218103808, var401));
                        }
                    }
                    var zzCb3: (Void -> Dynamic) = null;
                    if (zzCb3 != null) {
                        if (var401 <= 0.0) {
                            (zzCb3 : () -> Dynamic)();
                        } else {
                            var425 = cd5._getCdObject(218103808);
                            if (var425 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var425.cb = null;
                        }
                    }
                }
            }
            this.checkForFastCancel();
            var controller4: tool.Controller.ControllerAccess = this.controller;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent4 = controller4.parent;
                if (!parent4.padIsPressed(parent4.get_bindings().padA[14]) && !parent4.padIsPressed(parent4.get_bindings().padB[14]) && !parent4.padIsPressed(parent4.get_bindings().padC[14])) {
                    var482 = parent4.get_bindings().primary[14];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var482 >= 0) {
                        var492 = hxd.Key.isPressed(var482);
                    } else {
                        var492 = false;
                    }
                    if (!var492) {
                        var496 = parent4.get_bindings().secondary[14];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var496 >= 0) {
                            var506 = hxd.Key.isPressed(var496);
                        } else {
                            var506 = false;
                        }
                    } else {
                        var506 = true;
                    }
                    if (!var506) {
                        var510 = parent4.get_bindings().third[14];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var510 >= 0) {
                            var34 = hxd.Key.isPressed(var510);
                        } else {
                            var34 = false;
                        }
                        var520 = var34;
                    } else {
                        var520 = true;
                    }
                } else {
                    var520 = true;
                }
            } else {
                var520 = false;
            }
            if (var520) {
                this.validate();
            }
        }
        this.selectionBlinkTime += this.tmod;
    }

    public function checkForFastCancel(): Void {
        var var59: Int;
        var var67: Bool;
        var var71: Int;
        var var18: Bool;
        var var83: Int;
        var var20: Bool;
        var var93: Bool;
        var var113: Bool;
        var parent3: tool.Controller;
        var var155: Int;
        var var165: Bool;
        var var169: Int;
        var var178: Bool;
        var var182: Int;
        var var22: Bool;
        var var192: Bool;
        var var212: Bool;
        var var215: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                var59 = parent2.get_bindings().primary[13];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var59 >= 0) {
                    var67 = hxd.Key.isDown(var59);
                } else {
                    var67 = false;
                }
                if (!var67) {
                    var71 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var71 >= 0) {
                        var18 = hxd.Key.isDown(var71);
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var83 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var83 >= 0) {
                        var20 = hxd.Key.isDown(var83);
                    } else {
                        var20 = false;
                    }
                    var93 = var20;
                } else {
                    var93 = true;
                }
            } else {
                var93 = true;
            }
            var113 = var93 || parent2.padIsDown(parent2.defaultInputsForDir(13)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(13)[1]);
        } else {
            var113 = false;
        }
        if (!var113) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent3 = controller3.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11]) && !parent3.padIsDown(parent3.get_bindings().padC[11])) {
                    var155 = parent3.get_bindings().primary[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var155 >= 0) {
                        var165 = hxd.Key.isDown(var155);
                    } else {
                        var165 = false;
                    }
                    if (!var165) {
                        var169 = parent3.get_bindings().secondary[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var169 >= 0) {
                            var178 = hxd.Key.isDown(var169);
                        } else {
                            var178 = false;
                        }
                    } else {
                        var178 = true;
                    }
                    if (!var178) {
                        var182 = parent3.get_bindings().third[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var182 >= 0) {
                            var22 = hxd.Key.isDown(var182);
                        } else {
                            var22 = false;
                        }
                        var192 = var22;
                    } else {
                        var192 = true;
                    }
                } else {
                    var192 = true;
                }
                var212 = var192 || parent3.padIsDown(parent3.defaultInputsForDir(11)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(11)[1]);
            } else {
                var212 = false;
            }
            var215 = !var212;
        } else {
            var215 = false;
        }
        if (var215) {
            var cd2: Cooldown = this.cd;
            for (var26 in cd2.cdList) {
                if (var26.k == 218103808) {
                    cd2.cdList.remove(var26);
                    var26.frames = 0.0;
                    var26.cb = null;
                    cd2.fastCheck.remove(var26.k);
                    break;
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.selectionAlphaOverride != null) {
            this.selection.alpha = cast(this.selectionAlphaOverride, Float);
        } else {
            var var17: Float = this.selectionBlinkTime * 0.1;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var var22: Float = 0.2 * Math.cos(var17 * cast(v02, Float));
            this.selection.alpha = 0.8 + var22;
        }
    }

    public static function __anon_37610(hasBr: __ClosureCtx_24360): Void {
        var var42: Int;
        var var17: String = "";
        var var26: Bool;
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.removeChildren();
        var fTier3: h2d.Flow = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier;
        var fTier2: h2d.Flow = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var42 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var42 = hxd.Window.getInstance().get_width();
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        var var45: Float = var42 * (cast(v02, Float) * 0.01);
        var iiKind: tool.InventItemKind = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).ii.kind;
        switch (iiKind) {
            case Weapon(enumParam128):
                var17 = enumParam128;
            case Active(enumParam129):
                var17 = enumParam129;
            case Talisman(enumParam130):
                var17 = enumParam130;
            case BagItem(enumParam131):
                var17 = enumParam131;
            case __D_Passive:
                var17 = null;
            case Consumable(enumParam132):
                var17 = enumParam132;
            case PreciousLoot(enumParam133):
                var17 = enumParam133;
            case Meta(enumParam134):
                var17 = enumParam134;
            case Perk(enumParam135):
                var17 = enumParam135;
            case Skin(enumParam136):
                var17 = enumParam136;
            case Head(enumParam137):
                var17 = enumParam137;
            case Aspect(enumParam138):
                var17 = enumParam138;
            case BossRushStatueUnlock(enumParam139):
                var17 = enumParam139;
        }
        var var24: String = "AnyUp";
        if (var17 != "AnyUp") {
            var iiKind2: tool.InventItemKind = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).ii.kind;
            switch (iiKind2) {
                case Weapon(enumParam140):
                    var24 = enumParam140;
                case Active(enumParam141):
                    var24 = enumParam141;
                case Talisman(enumParam142):
                    var24 = enumParam142;
                case BagItem(enumParam143):
                    var24 = enumParam143;
                case __D_Passive:
                    var24 = null;
                case Consumable(enumParam144):
                    var24 = enumParam144;
                case PreciousLoot(enumParam145):
                    var24 = enumParam145;
                case Meta(enumParam146):
                    var24 = enumParam146;
                case Perk(enumParam147):
                    var24 = enumParam147;
                case Skin(enumParam148):
                    var24 = enumParam148;
                case Head(enumParam149):
                    var24 = enumParam149;
                case Aspect(enumParam150):
                    var24 = enumParam150;
                case BossRushStatueUnlock(enumParam151):
                    var24 = enumParam151;
            }
            var26 = var24 == "QuarterUp";
        } else {
            var26 = true;
        }
        fTier3.set_minWidth(fTier2.set_maxWidth(Std.int(var45 * (var26 ? 1.0 : 0.6666666666666666))));
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.set_horizontalSpacing(Std.int((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_pixelScale() * 5.0));
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).tiers = ([] : Array<Pkg_ui_TierSelect_TierInfo>);
        if ((switch (hasBr) { case __ClosureCtx_24360.Ctx(__param, _, _, _): __param; })) {
            var tiersWid: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersWid();
            var tiersHei: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersHei();
            var fromItem2: tool.InventItem = tool.InventItem.fromItem("BrutalityUp", null);
            (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).addTier(tiersWid, tiersHei, fromItem2, "Brutality");
        }
        if ((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, __param, _, _): __param; })) {
            var tiersWid2: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersWid();
            var tiersHei2: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersHei();
            var fromItem3: tool.InventItem = tool.InventItem.fromItem("TacticUp", null);
            (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).addTier(tiersWid2, tiersHei2, fromItem3, "Tactic");
        }
        if ((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, __param, _): __param; })) {
            var tiersWid3: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersWid();
            var tiersHei3: Int = (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).get_tiersHei();
            var fromItem4: tool.InventItem = tool.InventItem.fromItem("SurvivalUp", null);
            (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).addTier(tiersWid3, tiersHei3, fromItem4, "Survival");
        }
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.addChild((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).selection);
        (switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).fTier.getProperties((switch (hasBr) { case __ClosureCtx_24360.Ctx(_, _, _, __param): __param; }).selection).set_isAbsolute(true);
    }
}
