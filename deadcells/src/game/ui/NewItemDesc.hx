// This file has been completely decompiled.
package ui;
import Options;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import ui.ControlLabel;
import ui.ImageVerticalAlign;
import ui.Process;
import ui.SynergyUIHandler;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;
import ui.icon.Icon;
import ui.icon.TierIcon;

class NewItemDesc extends h2d.Layers {
    public var ii: tool.InventItem;
    public var pprocess: Process;
    public var sellValue: Null<Int>;
    public var buyValue: Null<Int>;
    public var mainTier: String;
    public var useNeutralName: Bool;
    public var box: UIBox;
    public var scrollableContent: h2d.Layers;
    public var scrollableContentHeight: Float;
    public var scrollableMask: h2d.Mask;
    public var isIngame: Bool;
    public var wid: Int;
    public var hei: Int;

    public function new(process: Process, ii: tool.InventItem, askedWid: Float = -1.0, p: h2d.Object, includeSynergy: Bool = false, _useNeutralName: Bool = false) {
        var enumParam: String;
        var isAffectedByTier: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind2: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind3: tool.InventItemKind;
        super(p);
        this.buyValue = null;
        this.sellValue = null;
        this.isIngame = false;
        this.useNeutralName = _useNeutralName;
        this.pprocess = process;
        this.ii = ii;
        if (ii != null) {
            if (pr.Game.ME != null) {
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                if (ii._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var iiKind: tool.InventItemKind;
                    iiKind = ii.kind;
                    switch (iiKind) {
                        case Weapon(enumParam91):
                            enumParam = enumParam91;
                        case Active(enumParam92):
                            enumParam = enumParam92;
                        case Talisman(enumParam93):
                            enumParam = enumParam93;
                        case BagItem(enumParam94):
                            enumParam = enumParam94;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam95):
                            enumParam = enumParam95;
                        case PreciousLoot(enumParam96):
                            enumParam = enumParam96;
                        case Meta(enumParam97):
                            enumParam = enumParam97;
                        case Perk(enumParam98):
                            enumParam = enumParam98;
                        case Skin(enumParam99):
                            enumParam = enumParam99;
                        case Head(enumParam100):
                            enumParam = enumParam100;
                        case Aspect(enumParam101):
                            enumParam = enumParam101;
                        case BossRushStatueUnlock(enumParam102):
                            enumParam = enumParam102;
                    }
                    ii._itemData = dataItem.byId.get(enumParam);
                }
                isAffectedByTier = ii.isAffectedByTier(hero, ii._itemData.tier1);
            } else {
                isAffectedByTier = true;
            }
            if (isAffectedByTier) {
                if (ii._itemData == null) {
                    dataItem2 = Data.item;
                    iiKind2 = ii.kind;
                    switch (iiKind2) {
                        case Weapon(enumParam103):
                            enumParam = enumParam103;
                        case Active(enumParam104):
                            enumParam = enumParam104;
                        case Talisman(enumParam105):
                            enumParam = enumParam105;
                        case BagItem(enumParam106):
                            enumParam = enumParam106;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam107):
                            enumParam = enumParam107;
                        case PreciousLoot(enumParam108):
                            enumParam = enumParam108;
                        case Meta(enumParam109):
                            enumParam = enumParam109;
                        case Perk(enumParam110):
                            enumParam = enumParam110;
                        case Skin(enumParam111):
                            enumParam = enumParam111;
                        case Head(enumParam112):
                            enumParam = enumParam112;
                        case Aspect(enumParam113):
                            enumParam = enumParam113;
                        case BossRushStatueUnlock(enumParam114):
                            enumParam = enumParam114;
                    }
                    ii._itemData = dataItem2.byId.get(enumParam);
                }
                this.mainTier = ii._itemData.tier1;
            } else {
                if (ii._itemData == null) {
                    dataItem3 = Data.item;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(enumParam115):
                            enumParam = enumParam115;
                        case Active(enumParam116):
                            enumParam = enumParam116;
                        case Talisman(enumParam117):
                            enumParam = enumParam117;
                        case BagItem(enumParam118):
                            enumParam = enumParam118;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam119):
                            enumParam = enumParam119;
                        case PreciousLoot(enumParam120):
                            enumParam = enumParam120;
                        case Meta(enumParam121):
                            enumParam = enumParam121;
                        case Perk(enumParam122):
                            enumParam = enumParam122;
                        case Skin(enumParam123):
                            enumParam = enumParam123;
                        case Head(enumParam124):
                            enumParam = enumParam124;
                        case Aspect(enumParam125):
                            enumParam = enumParam125;
                        case BossRushStatueUnlock(enumParam126):
                            enumParam = enumParam126;
                    }
                    ii._itemData = dataItem3.byId.get(enumParam);
                }
                this.mainTier = ii._itemData.tier2;
            }
        }
        if (includeSynergy) {
            SynergyUIHandler.addIncludedItem(ii);
        }
        this.onResize(askedWid);
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function setItem(ii: tool.InventItem): Void {
        var hero: en.Hero;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind: tool.InventItemKind;
        var enumParam: String;
        var isAffectedByTier: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind2: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind3: tool.InventItemKind;
        this.ii = ii;
        if (ii != null) {
            if (pr.Game.ME != null) {
                hero = pr.Game.ME.hero;
                if (ii._itemData == null) {
                    dataItem = Data.item;
                    iiKind = ii.kind;
                    switch (iiKind) {
                        case Weapon(enumParam84):
                            enumParam = enumParam84;
                        case Active(enumParam85):
                            enumParam = enumParam85;
                        case Talisman(enumParam86):
                            enumParam = enumParam86;
                        case BagItem(enumParam87):
                            enumParam = enumParam87;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam88):
                            enumParam = enumParam88;
                        case PreciousLoot(enumParam89):
                            enumParam = enumParam89;
                        case Meta(enumParam90):
                            enumParam = enumParam90;
                        case Perk(enumParam91):
                            enumParam = enumParam91;
                        case Skin(enumParam92):
                            enumParam = enumParam92;
                        case Head(enumParam93):
                            enumParam = enumParam93;
                        case Aspect(enumParam94):
                            enumParam = enumParam94;
                        case BossRushStatueUnlock(enumParam95):
                            enumParam = enumParam95;
                    }
                    ii._itemData = dataItem.byId.get(enumParam);
                }
                isAffectedByTier = ii.isAffectedByTier(hero, ii._itemData.tier1);
            } else {
                isAffectedByTier = true;
            }
            if (isAffectedByTier) {
                if (ii._itemData == null) {
                    dataItem2 = Data.item;
                    iiKind2 = ii.kind;
                    switch (iiKind2) {
                        case Weapon(enumParam96):
                            enumParam = enumParam96;
                        case Active(enumParam97):
                            enumParam = enumParam97;
                        case Talisman(enumParam98):
                            enumParam = enumParam98;
                        case BagItem(enumParam99):
                            enumParam = enumParam99;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam100):
                            enumParam = enumParam100;
                        case PreciousLoot(enumParam101):
                            enumParam = enumParam101;
                        case Meta(enumParam102):
                            enumParam = enumParam102;
                        case Perk(enumParam103):
                            enumParam = enumParam103;
                        case Skin(enumParam104):
                            enumParam = enumParam104;
                        case Head(enumParam105):
                            enumParam = enumParam105;
                        case Aspect(enumParam106):
                            enumParam = enumParam106;
                        case BossRushStatueUnlock(enumParam107):
                            enumParam = enumParam107;
                    }
                    ii._itemData = dataItem2.byId.get(enumParam);
                }
                this.mainTier = ii._itemData.tier1;
            } else {
                if (ii._itemData == null) {
                    dataItem3 = Data.item;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(enumParam108):
                            enumParam = enumParam108;
                        case Active(enumParam109):
                            enumParam = enumParam109;
                        case Talisman(enumParam110):
                            enumParam = enumParam110;
                        case BagItem(enumParam111):
                            enumParam = enumParam111;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam112):
                            enumParam = enumParam112;
                        case PreciousLoot(enumParam113):
                            enumParam = enumParam113;
                        case Meta(enumParam114):
                            enumParam = enumParam114;
                        case Perk(enumParam115):
                            enumParam = enumParam115;
                        case Skin(enumParam116):
                            enumParam = enumParam116;
                        case Head(enumParam117):
                            enumParam = enumParam117;
                        case Aspect(enumParam118):
                            enumParam = enumParam118;
                        case BossRushStatueUnlock(enumParam119):
                            enumParam = enumParam119;
                    }
                    ii._itemData = dataItem3.byId.get(enumParam);
                }
                this.mainTier = ii._itemData.tier2;
            }
        }
        this.onResize(this.wid);
    }

    public function onResize(askedWid: Float = -1.0, askedHei: Float = -1.0): Void {
        var enumParam: String;
        var v02_2: Float;
        var ii10: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag: Bool;
        var drawBoxLegendaryOutline: UIBox;
        var realX: Float;
        var frameData2: FrameData;
        var realY3: Float;
        var realWid3: Float;
        var realHei2: Float;
        var iPoint: h2d.col.IPoint;
        var pivot3: SpritePivot;
        var rawTileHeight: Float;
        var pivot4: SpritePivot;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var ii3: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var flag2: Bool;
        var value: Int;
        var frameData3: FrameData;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var iPoint2: h2d.col.IPoint;
        var rawTileHeight2: Float;
        var value2: Int;
        var frameData4: FrameData;
        var realY5: Float;
        var realWid5: Float;
        var realHei5: Float;
        var iPoint3: h2d.col.IPoint;
        var rawTileHeight3: Float;
        var brutalityTier: Int;
        var tacticTier: Int;
        var survivalTier: Int;
        var hSprite2: HSprite;
        var pivot5: SpritePivot;
        var langT: GetText;
        var heartsCost: Int;
        var hSprite3: HSprite;
        var pivot6: SpritePivot;
        var langT2: GetText;
        var onlyName: String;
        var onlyName85: String;
        var mutationName2: String;
        var mainTier3: String;
        var onlyName2: String;
        var onlyName3: String;
        var onlyName4: String;
        var onlyName5: String;
        var onlyName6: String;
        var onlyName7: String;
        var onlyName8: String;
        var onlyName9: String;
        var onlyName10: String;
        var onlyName11: String;
        var onlyName12: String;
        var langT4: GetText;
        var kind8: tool.InventItemKind;
        var str: String;
        var str2: String;
        var str3: String;
        var str4: String;
        var str5: String;
        var str6: String;
        var str7: String;
        var str8: String;
        var str9: String;
        var str10: String;
        var str11: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var flag3: Bool;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var tier12: String;
        var langT5: GetText;
        var kind11: tool.InventItemKind;
        var str12: String;
        var str13: String;
        var str14: String;
        var str15: String;
        var str16: String;
        var str17: String;
        var str18: String;
        var str19: String;
        var str20: String;
        var str21: String;
        var str22: String;
        var str23: String;
        var langT6: GetText;
        var kind12: tool.InventItemKind;
        var str24: String;
        var str25: String;
        var str26: String;
        var str27: String;
        var str28: String;
        var str29: String;
        var str30: String;
        var str31: String;
        var str32: String;
        var str33: String;
        var str34: String;
        var str35: String;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var flag4: Bool;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var langT7: GetText;
        var kind15: tool.InventItemKind;
        var str36: String;
        var str37: String;
        var str38: String;
        var str39: String;
        var str40: String;
        var str41: String;
        var str42: String;
        var str43: String;
        var str44: String;
        var str45: String;
        var str46: String;
        var str47: String;
        var langT8: GetText;
        var kind16: tool.InventItemKind;
        var str48: String;
        var str49: String;
        var str50: String;
        var str51: String;
        var str52: String;
        var str53: String;
        var str54: String;
        var str55: String;
        var str56: String;
        var str57: String;
        var str58: String;
        var str59: String;
        var langT9: GetText;
        var kind17: tool.InventItemKind;
        var str60: String;
        var str61: String;
        var str62: String;
        var str63: String;
        var str64: String;
        var str65: String;
        var str66: String;
        var str67: String;
        var str68: String;
        var str69: String;
        var str70: String;
        var str71: String;
        var kind18: tool.InventItemKind;
        var str72: String;
        var str73: String;
        var str74: String;
        var str75: String;
        var str76: String;
        var str77: String;
        var str78: String;
        var str79: String;
        var str80: String;
        var str81: String;
        var str82: String;
        var str83: String;
        var langT10: GetText;
        var kind19: tool.InventItemKind;
        var str84: String;
        var str85: String;
        var str86: String;
        var str87: String;
        var str88: String;
        var str89: String;
        var str90: String;
        var str91: String;
        var str92: String;
        var str93: String;
        var str94: String;
        var langT11: GetText;
        var kind20: tool.InventItemKind;
        var str95: String;
        var str96: String;
        var str97: String;
        var str98: String;
        var str99: String;
        var str100: String;
        var str101: String;
        var str102: String;
        var str103: String;
        var str104: String;
        var str105: String;
        var langT12: GetText;
        var kind21: tool.InventItemKind;
        var str106: String;
        var str107: String;
        var str108: String;
        var str109: String;
        var str110: String;
        var str111: String;
        var str112: String;
        var str113: String;
        var str114: String;
        var str115: String;
        var str116: String;
        var kind22: tool.InventItemKind;
        var value3: Int;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind24: tool.InventItemKind;
        var flag5: Bool;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind25: tool.InventItemKind;
        var flag6: Bool;
        var n: Int;
        var frameData5: FrameData;
        var realX2: Float;
        var realWid6: Float;
        var realHei6: Float;
        var iPoint4: h2d.col.IPoint;
        var rawTileWidth: Float;
        var frameData6: FrameData;
        var realY6: Float;
        var realWid7: Float;
        var realHei7: Float;
        var iPoint5: h2d.col.IPoint;
        var rawTileHeight4: Float;
        var hasAffix: Bool;
        var ii5: tool.InventItem;
        var value4: Int;
        var affixesLength: Int;
        var value5: Int;
        var affixes2: Array<String>;
        var tile2: h2d.Tile;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var tile: h2d.Tile;
        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var bmp: h2d.Bitmap;
        var langT13: GetText;
        var ii6: tool.InventItem;
        var value6: Int;
        var value7: Int;
        var affixes3: Array<String>;
        var ii16: tool.InventItem;
        var value8: Int;
        var affixes4: Array<String>;
        var bmp3: Icon;
        var langT14: GetText;
        var ii7: tool.InventItem;
        var value9: Int;
        var affixes5: Array<String>;
        var ii17: tool.InventItem;
        var value10: Int;
        var affixes6: Array<String>;
        var langT15: GetText;
        var ii8: tool.InventItem;
        var affixesLength2: Int;
        var affixes7: Array<String>;
        var ii18: tool.InventItem;
        var affixesLength3: Int;
        var affixes8: Array<String>;
        var langT16: GetText;
        var ii9: tool.InventItem;
        var affixesLength4: Int;
        var affixes9: Array<String>;
        var value11: Float;
        var tier: String;
        var flowTierType: h2d.Flow;
        var bmp2: TierIcon;
        var text: Text;
        var value12: Float;
        var value13: Int;
        var n2: Int;
        var mainInfoBgFrameData: FrameData;
        var realX3: Float;
        var realY7: Float;
        var realWid8: Float;
        var realHei8: Float;
        var iPoint6: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight5: Float;
        var value14: Int;
        var scaleY: Float;
        var mainInfoBgFrameData2: FrameData;
        var realX6: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei3: Float;
        var iPoint7: h2d.col.IPoint;
        var rawTileHeight6: Float;
        var heightDiff: Float;
        var mainInfoBgFrameData3: FrameData;
        var realX4: Float;
        var realY8: Float;
        var realWid9: Float;
        var realHei9: Float;
        var iPoint8: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight7: Float;
        var value15: Float;
        var titleBgScaleY: Float;
        var titleBgFrameData: FrameData;
        var realX5: Float;
        var realY9: Float;
        var realWid10: Float;
        var realHei10: Float;
        var iPoint9: h2d.col.IPoint;
        var rawTileWidth4: Float;
        var rawTileHeight8: Float;
        var mainInfoBgFrameData4: FrameData;
        var realHei11: Float;
        var iPoint10: h2d.col.IPoint;
        var t: String;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind: tool.InventItemKind;
        var t2: String;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind27: tool.InventItemKind;
        var flag7: Bool;
        var affixBgFrameData: FrameData;
        var realWid11: Float;
        var realHei12: Float;
        var iPoint11: h2d.col.IPoint;
        var affixBgFrameData2: FrameData;
        var realY10: Float;
        var realWid12: Float;
        var realHei13: Float;
        var iPoint12: h2d.col.IPoint;
        var rawTileHeight9: Float;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var scrollableContent4: h2d.Object;
        var line: HSprite;
        var linePivot: SpritePivot;
        var wid3: Int;
        var value16: Int;
        var affixInfo: Text;
        var fromItem: tool.InventItem;
        var kind28: tool.InventItemKind;
        var str117: String;
        var str118: String;
        var mutationName: String;
        var str119: String;
        var str120: String;
        var str121: String;
        var str122: String;
        var str123: String;
        var str124: String;
        var str125: String;
        var str126: String;
        var str127: String;
        var str128: String;
        var str129: String;
        var fn: ((Dynamic, Dynamic) -> Int);
        var isLegendaryAffix: Bool;
        var scrollableContent5: h2d.Layers;
        var flag8: Null<Bool>;
        var main: Main;
        var options: Options;
        var imageVerticalAlign: ImageVerticalAlign;
        var map: haxe.ds.StringMap<Dynamic>;
        var get5: Dynamic;
        var wid4: Int;
        var pixelScale3: Float;
        var hasSynergyIcon: Bool;
        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get6: Dynamic;
        var get11: Rows.AffixRow;
        var icon: String;
        var dataAffix3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get7: Dynamic;
        var get12: Rows.AffixRow;
        var commonProps: Rows.AffixRowCommonProps;
        var commonPropsIsBadAffix: Null<Bool>;
        var dataAffix4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var get8: Dynamic;
        var dataAffix5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var get9: Dynamic;
        var dataAffix6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId7: haxe.ds.StringMap<Dynamic>;
        var get10: Dynamic;
        var dataAffix7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId8: haxe.ds.StringMap<Dynamic>;
        var ii21: tool.InventItem;
        var affixDesc: String;
        var textHeight: Int;
        var affixInfoScaleY: Float;
        var value17: Int;
        var value18: Int;
        var value19: Int;
        var flag9: Bool;
        var clScroll: ControlLabel;
        var value20: Float;
        var hei2: Int;
        var outerHeight: Int;
        var scrollableMask3: h2d.Mask;
        var str130: String;
        var clSell: ControlLabel;
        var n3: Int;
        var n4: Int;
        var hei3: Int;
        var hei: Int;
        var pprocess: Process;
        var wid5: Float;
        var customStageWidth: Int;
        var flag10: Bool;
        super.removeChildren();
        var askedWid2: Float = (askedWid == -1.0 ? Std.int(this.get_pixelScale() * 214.0) : askedWid);
        this.wid = Std.int(askedWid2);
        this.box = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        if (this.isIngame) {
            var key423="hud_alphaItemTooltip";         var guiById: haxe.ds.StringMap<Dynamic> = Data.gui.byId;
            var v02: Null<Float> = (cast guiById.get(key423) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + key423;
            }
            v02_2 = cast(v02, Float);
        } else {
            var flag:Bool;        if (this.ii != null) {
                var ii10 = this.ii;
                if (ii10._itemData == null) {
                    var dataItem2 = Data.item;
                    var kind3 = ii10.kind;
                    switch (kind3) {
                        case Weapon(enumParam3570):
                            enumParam = enumParam3570;
                        case Active(enumParam3571):
                            enumParam = enumParam3571;
                        case Talisman(enumParam3572):
                            enumParam = enumParam3572;
                        case BagItem(enumParam3573):
                            enumParam = enumParam3573;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam3574):
                            enumParam = enumParam3574;
                        case PreciousLoot(enumParam3575):
                            enumParam = enumParam3575;
                        case Meta(enumParam3576):
                            enumParam = enumParam3576;
                        case Perk(enumParam3577):
                            enumParam = enumParam3577;
                        case Skin(enumParam3578):
                            enumParam = enumParam3578;
                        case Head(enumParam3579):
                            enumParam = enumParam3579;
                        case Aspect(enumParam3580):
                            enumParam = enumParam3580;
                        case BossRushStatueUnlock(enumParam3581):
                            enumParam = enumParam3581;
                    }
                    ii10._itemData = dataItem2.byId.get(enumParam);
                }
                flag = ii10._itemData.group == 7;
            } else {
                flag = false;
            }
            v02_2 = (flag ? 0.2 : 0.5);
        }
        this.box.alpha = v02_2;
        super.addChild(this.box);
        var outlineColor: Int = 2109002;
        if (this.ii != null && this.ii.hasAffix("Colorless")) {
            outlineColor = 9737364;
        } else {
            if (this.ii == null) {
                outlineColor = 2109002;
            } else {
                if (this.mainTier != null) {
                    outlineColor = Main.ME.options.getTierColor(this.mainTier);
                }
            }
        }
        var outlineBox: UIBox = null;
        if (this.ii != null) {
            if (this.ii.hasAffix("Legendary")) {
                drawBoxLegendaryOutline = UIBox.drawBoxLegendaryOutline(0.0, 0.0, 1, 1, true);
            } else {
                drawBoxLegendaryOutline = UIBox.drawBoxOutline(0.0, 0.0, 0, 0, outlineColor, null);
            }
            outlineBox = drawBoxLegendaryOutline;
            super.addChild(outlineBox);
        }
        if (this.ii == null || !this.isIngame) {
            var realX:Float;        if (askedHei == -1.0) {
                realX = Std.int(this.get_pixelScale() * 147.0);
            } else {
                realX = askedHei;
            }
            this.hei = Std.int(realX);
            this.box.onResize(this.wid, this.hei);
            if (outlineBox != null) {
                outlineBox.onResize(this.wid, this.hei);
            }
        }
        if (this.ii == null) {
            return;
        }
        var titleBg: HSprite = null;
        var ii11: tool.InventItem = this.ii;
        if (ii11._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = ii11.kind;
            switch (kind4) {
                case Weapon(enumParam3582):
                    enumParam = enumParam3582;
                case Active(enumParam3583):
                    enumParam = enumParam3583;
                case Talisman(enumParam3584):
                    enumParam = enumParam3584;
                case BagItem(enumParam3585):
                    enumParam = enumParam3585;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam3586):
                    enumParam = enumParam3586;
                case PreciousLoot(enumParam3587):
                    enumParam = enumParam3587;
                case Meta(enumParam3588):
                    enumParam = enumParam3588;
                case Perk(enumParam3589):
                    enumParam = enumParam3589;
                case Skin(enumParam3590):
                    enumParam = enumParam3590;
                case Head(enumParam3591):
                    enumParam = enumParam3591;
                case Aspect(enumParam3592):
                    enumParam = enumParam3592;
                case BossRushStatueUnlock(enumParam3593):
                    enumParam = enumParam3593;
            }
            ii11._itemData = dataItem3.byId.get(enumParam);
        }
        if (ii11._itemData.group != 7) {
            var zzSmooth0: Null<Bool> = null;         var hSprite: HSprite = new HSprite(Assets.ui, "gradientTop",0);
            super.addChild(hSprite);
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (zzSmooth0 != null) {
                hSprite.smooth = zzSmooth0;
            }
            titleBg = hSprite;
            { var posX:Float = Std.int(this.get_pixelScale());
                var posY:Float = Std.int(this.get_pixelScale());
                var rpPos: Float = posX;
                titleBg.posChanged = true;
                @:bypassAccessor titleBg.x = rpPos;
                var rpPos2: Float = posY;
                titleBg.posChanged = true;
                @:bypassAccessor titleBg.y = rpPos2; }
            {         var n5: Int = this.wid - Std.int(this.get_pixelScale() * 2.0);
                if (!titleBg.destroyed && titleBg.lib != null && titleBg.groupName != null && titleBg.frameData != null) {
                    var frameData2 = hSprite.frameData;
                    hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
                    hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX:Float = frameData2.realX;
                    var realY3:Float = frameData2.realY;
                    var realWid3:Float = frameData2.realWid;
                    var realHei2:Float = frameData2.realHei;
                    iPoint = new h2d.col.IPoint();
                    pivot3 = hSprite.pivot;
                    if (!pivot3.isUndefined && !pivot3.usingFactor) {
                        @:bypassAccessor iPoint.x = -Std.int(hSprite.pivot.coordX + realX);
                        @:bypassAccessor iPoint.y = -Std.int(hSprite.pivot.coordY + realY3);
                    } else {
                        var rpPivot = hSprite.pivot;
                        if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                            @:bypassAccessor iPoint.x = -Std.int(realWid3 * hSprite.pivot.centerFactorX + realX);
                            @:bypassAccessor iPoint.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    var realX:Float = hSprite.rawTile.width;
                    var rawTileHeight:Float = hSprite.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    pivot4 = hSprite.pivot;
                    if (!pivot4.isUndefined && !pivot4.usingFactor) {
                        @:bypassAccessor iPoint.x = -Std.int(hSprite.pivot.coordX);
                        @:bypassAccessor iPoint.y = -Std.int(hSprite.pivot.coordY);
                    } else {
                        var rpPivot2 = hSprite.pivot;
                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                            @:bypassAccessor iPoint.x = -Std.int(realX * hSprite.pivot.centerFactorX);
                            @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                        }
                    }
                }
                titleBg.rawTile.dx = iPoint.x;
                titleBg.rawTile.dy = iPoint.y;
                titleBg.posChanged = true;
                var rpPos3: Float = n5 / titleBg.rawTile.width;
                @:bypassAccessor titleBg.scaleX = rpPos3; }
            var flag2:Bool;        var ii2: tool.InventItem = this.ii;
            if (ii2._itemData == null) {
                var dataItem4 = Data.item;
                var kind5 = ii2.kind;
                switch (kind5) {
                    case Weapon(enumParam3594):
                        enumParam = enumParam3594;
                    case Active(enumParam3595):
                        enumParam = enumParam3595;
                    case Talisman(enumParam3596):
                        enumParam = enumParam3596;
                    case BagItem(enumParam3597):
                        enumParam = enumParam3597;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam3598):
                        enumParam = enumParam3598;
                    case PreciousLoot(enumParam3599):
                        enumParam = enumParam3599;
                    case Meta(enumParam3600):
                        enumParam = enumParam3600;
                    case Perk(enumParam3601):
                        enumParam = enumParam3601;
                    case Skin(enumParam3602):
                        enumParam = enumParam3602;
                    case Head(enumParam3603):
                        enumParam = enumParam3603;
                    case Aspect(enumParam3604):
                        enumParam = enumParam3604;
                    case BossRushStatueUnlock(enumParam3605):
                        enumParam = enumParam3605;
                }
                ii2._itemData = dataItem4.byId.get(enumParam);
            }
            var itemData3: Rows.ItemRow2 = (cast ii2._itemData);
            if (itemData3.group != 4 && itemData3.group != 5 && itemData3.group != 6) {
                var ii3 = this.ii;
                if (ii3._itemData == null) {
                    var dataItem5 = Data.item;
                    var kind6 = ii3.kind;
                    switch (kind6) {
                        case Weapon(enumParam3606):
                            enumParam = enumParam3606;
                        case Active(enumParam3607):
                            enumParam = enumParam3607;
                        case Talisman(enumParam3608):
                            enumParam = enumParam3608;
                        case BagItem(enumParam3609):
                            enumParam = enumParam3609;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam3610):
                            enumParam = enumParam3610;
                        case PreciousLoot(enumParam3611):
                            enumParam = enumParam3611;
                        case Meta(enumParam3612):
                            enumParam = enumParam3612;
                        case Perk(enumParam3613):
                            enumParam = enumParam3613;
                        case Skin(enumParam3614):
                            enumParam = enumParam3614;
                        case Head(enumParam3615):
                            enumParam = enumParam3615;
                        case Aspect(enumParam3616):
                            enumParam = enumParam3616;
                        case BossRushStatueUnlock(enumParam3617):
                            enumParam = enumParam3617;
                    }
                    ii3._itemData = dataItem5.byId.get(enumParam);
                }
                var itemData2 = ii3._itemData;
                flag2 = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
            } else {
                flag2 = true;
            }
            if (flag2) {
                { var value = Std.int(this.get_pixelScale() * 56.0);
                    var iPoint2:h2d.col.IPoint;            if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
                        var frameData3 = hSprite.frameData;
                        hSprite.rawTile.setPosition(frameData3.x, frameData3.y);
                        hSprite.rawTile.setSize(frameData3.wid, frameData3.hei);
                        var realX:Float = frameData3.realX;
                        var realY4:Float = frameData3.realY;
                        var realWid4:Float = frameData3.realWid;
                        var realHei4:Float = frameData3.realHei;
                        iPoint2 = new h2d.col.IPoint();
                        var rpPivot3 = hSprite.pivot;
                        if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                            @:bypassAccessor iPoint2.x = -Std.int(hSprite.pivot.coordX + realX);
                            @:bypassAccessor iPoint2.y = -Std.int(hSprite.pivot.coordY + realY4);
                        } else {
                            var rpPivot4 = hSprite.pivot;
                            if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                @:bypassAccessor iPoint2.x = -Std.int(realWid4 * hSprite.pivot.centerFactorX + realX);
                                @:bypassAccessor iPoint2.y = -Std.int(realHei4 * hSprite.pivot.centerFactorY + realY4);
                            }
                        }
                    } else {
                        var realX:Float = hSprite.rawTile.width;
                        var rawTileHeight2:Float = hSprite.rawTile.height;
                        iPoint2 = new h2d.col.IPoint();
                        var rpPivot5 = hSprite.pivot;
                        if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                            @:bypassAccessor iPoint2.x = -Std.int(hSprite.pivot.coordX);
                            @:bypassAccessor iPoint2.y = -Std.int(hSprite.pivot.coordY);
                        } else {
                            var rpPivot6 = hSprite.pivot;
                            if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                                @:bypassAccessor iPoint2.x = -Std.int(realX * hSprite.pivot.centerFactorX);
                                @:bypassAccessor iPoint2.y = -Std.int(rawTileHeight2 * hSprite.pivot.centerFactorY);
                            }
                        }
                    }
                    hSprite.rawTile.dx = iPoint2.x;
                    hSprite.rawTile.dy = iPoint2.y;
                    hSprite.posChanged = true;
                    var rpPos4: Float = value / hSprite.rawTile.height;
                    @:bypassAccessor hSprite.scaleY = rpPos4; }
            } else {
                { var value2 = Std.int(this.get_pixelScale() * 29.0);
                    var iPoint3:h2d.col.IPoint;            if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
                        var frameData4 = hSprite.frameData;
                        hSprite.rawTile.setPosition(frameData4.x, frameData4.y);
                        hSprite.rawTile.setSize(frameData4.wid, frameData4.hei);
                        var realX:Float = frameData4.realX;
                        var realY5:Float = frameData4.realY;
                        var realWid5:Float = frameData4.realWid;
                        var realHei5:Float = frameData4.realHei;
                        iPoint3 = new h2d.col.IPoint();
                        var rpPivot7 = hSprite.pivot;
                        if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                            @:bypassAccessor iPoint3.x = -Std.int(hSprite.pivot.coordX + realX);
                            @:bypassAccessor iPoint3.y = -Std.int(hSprite.pivot.coordY + realY5);
                        } else {
                            var rpPivot8 = hSprite.pivot;
                            if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                                @:bypassAccessor iPoint3.x = -Std.int(realWid5 * hSprite.pivot.centerFactorX + realX);
                                @:bypassAccessor iPoint3.y = -Std.int(realHei5 * hSprite.pivot.centerFactorY + realY5);
                            }
                        }
                    } else {
                        var realX:Float = hSprite.rawTile.width;
                        var rawTileHeight3:Float = hSprite.rawTile.height;
                        iPoint3 = new h2d.col.IPoint();
                        var rpPivot9 = hSprite.pivot;
                        if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                            @:bypassAccessor iPoint3.x = -Std.int(hSprite.pivot.coordX);
                            @:bypassAccessor iPoint3.y = -Std.int(hSprite.pivot.coordY);
                        } else {
                            var rpPivot10 = hSprite.pivot;
                            if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                                @:bypassAccessor iPoint3.x = -Std.int(realX * hSprite.pivot.centerFactorX);
                                @:bypassAccessor iPoint3.y = -Std.int(rawTileHeight3 * hSprite.pivot.centerFactorY);
                            }
                        }
                    }
                    hSprite.rawTile.dx = iPoint3.x;
                    hSprite.rawTile.dy = iPoint3.y;
                    hSprite.posChanged = true;
                    var rpPos5: Float = value2 / hSprite.rawTile.height;
                    @:bypassAccessor hSprite.scaleY = rpPos5; }
            }
            titleBg.alpha = 0.2;
            this.colorize(titleBg, 16627754, 16769190, 11714781);
        }
        var iconWeapon: Skill = new Skill(null, this, false);
        iconWeapon.disableAmmo = true;
        iconWeapon.setVerboseAmmo(this.ii);
        iconWeapon.useItem(this.ii);
        var brutalityTier = if (pr.Game.ME == null)
        tool.InventItem.DEFAULT_TIER_IF_NULL
        else
        pr.Game.ME.hero.brutalityTier;
        var tacticTier = if (pr.Game.ME == null)
        tool.InventItem.DEFAULT_TIER_IF_NULL
        else
        pr.Game.ME.hero.tacticTier;
        var survivalTier = if (pr.Game.ME == null)
        tool.InventItem.DEFAULT_TIER_IF_NULL
        else
        pr.Game.ME.hero.survivalTier;
        var flowCD: h2d.Flow = null;
        var activeCD: Float = this.ii.getActiveCooldown(brutalityTier, tacticTier, survivalTier);
        if (activeCD > 0.0) {
            var flow: h2d.Flow = new h2d.Flow(this);
            flowCD = flow;
            flowCD.set_isVertical(true);
            flowCD.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            if (pr.Game.ME != null && pr.Game.ME.hero != null && Std.is(pr.Game.ME.hero, en.hero.Richter)) {
                var zzSmooth1: Null<Bool> = null;             hSprite2 = new HSprite(Assets.gameElements, "RichterHeart",0);
                if (flow != null) {
                    flow.addChild(hSprite2);
                }
                pivot5 = hSprite2.pivot;
                pivot5.centerFactorX = 0.0;
                pivot5.centerFactorY = 0.0;
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                if (zzSmooth1 != null) {
                    hSprite2.smooth = zzSmooth1;
                }
                { var realX = this.get_pixelScale() * 0.5;
                    var rpPos6: Float = realX;
                    hSprite2.posChanged = true;
                    @:bypassAccessor hSprite2.scaleX = rpPos6;
                    var rpPos7: Float = realX;
                    hSprite2.posChanged = true;
                    @:bypassAccessor hSprite2.scaleY = rpPos7; }
                langT = Lang.t;
                var heartsCost:Float=this.ii.getHeartsCost();
                var value21: Float = Math.pow(10.0, 1.0);
                var value22: Float = heartsCost * value21;
                Assets.makeText(langT.untranslated(Std.int((value22 > 0.0 ? value22 + 0.5 : (value22 < 0.0 ? value22 - 0.5 : 0.0))) / value21), null, null, flow);
            } else {
                var zzSmooth2: Null<Bool> = null;             hSprite3 = new HSprite(Assets.ui, "hourglass",0);
                if (flow != null) {
                    flow.addChild(hSprite3);
                }
                pivot6 = hSprite3.pivot;
                pivot6.centerFactorX = 0.0;
                pivot6.centerFactorY = 0.0;
                pivot6.usingFactor = true;
                pivot6.isUndefined = false;
                if (zzSmooth2 != null) {
                    hSprite3.smooth = zzSmooth2;
                }
                { var realX = this.get_pixelScale();
                    var rpPos8: Float = realX;
                    hSprite3.posChanged = true;
                    @:bypassAccessor hSprite3.scaleX = rpPos8;
                    var rpPos9: Float = realX;
                    hSprite3.posChanged = true;
                    @:bypassAccessor hSprite3.scaleY = rpPos9; }
                var langT2 = Lang.t;
                var realX = Math.pow(10.0, 1.0);
                var value23: Float = activeCD * realX;
                Assets.makeText(langT2.untranslated(Std.int((value23 > 0.0 ? value23 + 0.5 : (value23 < 0.0 ? value23 - 0.5 : 0.0))) / realX), null, null, flow);
            }
            var value24: Float = this.wid - flowCD.get_outerWidth() - Std.int(this.get_pixelScale() * 4.0);
            var combo: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 12);
            var value25: Float = (Std.int(iconWeapon.get_pixelScale() * combo) - flowCD.get_outerHeight()) * 0.5;
            var rpPos10: Float = value24;
            flowCD.posChanged = true;
            @:bypassAccessor flowCD.x = rpPos10;
            var rpPos11: Float = value25;
            flowCD.posChanged = true;
            @:bypassAccessor flowCD.y = rpPos11;
        }
        var nameText: Text = new Text(this, true, null, Main.ME.options.itemNameTextScale, null, null);
        var ii12: tool.InventItem = this.ii;
        var mainTier: String = this.mainTier;
        var useNeutralName: Bool = this.useNeutralName;
        var untranslated:String;
        {
            if (ii12.hasAffix("Legendary")) {
                var langT: GetText = Lang.t;
                var kind2: tool.InventItemKind = ii12.kind;
                switch (kind2) {
                    case Weapon(_):
                        var onlyName: String = ii12.getOnlyName(useNeutralName);
                        if (ii12.hasLevels()) {
                            mainTier3 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mainTier3 = "";
                        }
                        mainTier3 = mutationName2 = (onlyName : LocaleString).add(mainTier3);
                    case Active(_):
                        var onlyName2: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName2 : LocaleString).add(mutationName2);
                    case Talisman(_):
                        var onlyName3: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName3 : LocaleString).add(mutationName2);
                    case BagItem(_):
                        var onlyName4: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName4 : LocaleString).add(mutationName2);
                    case __D_Passive:
                        mainTier3 = "";
                    case Consumable(_):
                        var onlyName5: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName5 : LocaleString).add(mutationName2);
                    case PreciousLoot(_):
                        var onlyName6: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName6 : LocaleString).add(mutationName2);
                    case Meta(_):
                        var onlyName7: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName7 : LocaleString).add(mutationName2);
                    case Perk(_):
                        var onlyName8: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName8 : LocaleString).add(mutationName2);
                    case Skin(_):
                        var onlyName9: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName9 : LocaleString).add(mutationName2);
                    case Head(_):
                        var onlyName10: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName10 : LocaleString).add(mutationName2);
                    case Aspect(_):
                        var onlyName11: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName11 : LocaleString).add(mutationName2);
                    case BossRushStatueUnlock(_):
                        var onlyName12: String = ii12.getOnlyName(useNeutralName);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mainTier3 = (onlyName12 : LocaleString).add(mutationName2);
                }
                untranslated="{"; onlyName85="@LE}"; untranslated=langT.untranslated(untranslated + mainTier3 + onlyName85);
            } else {
                if (ii12.hasAffix("Colorless")) {
                    var langT2: GetText = Lang.t;
                    var kind3: tool.InventItemKind = ii12.kind;
                    switch (kind3) {
                        case Weapon(_):
                            var onlyName13: String = ii12.getOnlyName(useNeutralName);
                            if (ii12.hasLevels()) {
                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                mutationName2 = "";
                            }
                            onlyName85 = (onlyName13 : LocaleString).add(mutationName2);
                        case Active(_):
                            var onlyName14: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName14 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName15: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName15 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName16: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName16 : LocaleString).add(suffixText);
                        case __D_Passive:
                            onlyName85 = "";
                        case Consumable(_):
                            var onlyName17: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName17 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName18: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName18 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName19: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName19 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName20: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName20 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName21: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName21 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName22: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName22 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName23: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName23 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName24: String = ii12.getOnlyName(useNeutralName);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            onlyName85 = mutationName2 = (onlyName24 : LocaleString).add(suffixText);
                    }
                    untranslated = langT2.untranslated("{" + onlyName85 + "@CL}");
                } else {
                    var flag11: Bool;
                    if (mainTier == null) {
                        if (ii12._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = ii12.kind;
                            var mainTier3:String;                            switch (kind4) {
                                case Weapon(var631):
                                    onlyName85 = var631;
                                    mainTier3 = var631;
                                case Active(var632):
                                    onlyName85 = var632;
                                    mainTier3 = var632;
                                case Talisman(var633):
                                    onlyName85 = var633;
                                    mainTier3 = var633;
                                case BagItem(var634):
                                    onlyName85 = var634;
                                    mainTier3 = var634;
                                case __D_Passive:
                                    mainTier3 = null;
                                case Consumable(var636):
                                    onlyName85 = var636;
                                    mainTier3 = var636;
                                case PreciousLoot(var637):
                                    onlyName85 = var637;
                                    mainTier3 = var637;
                                case Meta(value2):
                                    onlyName85 = value2;
                                    mainTier3 = value2;
                                case Perk(var639):
                                    onlyName85 = var639;
                                    mainTier3 = var639;
                                case Skin(var640):
                                    onlyName85 = var640;
                                    mainTier3 = var640;
                                case Head(var641):
                                    onlyName85 = var641;
                                    mainTier3 = var641;
                                case Aspect(var642):
                                    onlyName85 = var642;
                                    mainTier3 = var642;
                                case BossRushStatueUnlock(var643):
                                    onlyName85 = var643;
                                    mainTier3 = var643;
                            }
                            ii12._itemData = dataItem.byId.get(mainTier3);
                        }
                        flag11 = ii12._itemData.tier1 != null;
                    } else {
                        flag11 = false;
                    }
                    if (flag11) {
                        if (ii12._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind5: tool.InventItemKind = ii12.kind;
                            var mainTier3:String;                            switch (kind5) {
                                case Weapon(var653):
                                    onlyName85 = var653;
                                    mainTier3 = var653;
                                case Active(var654):
                                    onlyName85 = var654;
                                    mainTier3 = var654;
                                case Talisman(var655):
                                    onlyName85 = var655;
                                    mainTier3 = var655;
                                case BagItem(var656):
                                    onlyName85 = var656;
                                    mainTier3 = var656;
                                case __D_Passive:
                                    mainTier3 = null;
                                case Consumable(var658):
                                    onlyName85 = var658;
                                    mainTier3 = var658;
                                case PreciousLoot(var659):
                                    onlyName85 = var659;
                                    mainTier3 = var659;
                                case Meta(var660):
                                    onlyName85 = var660;
                                    mainTier3 = var660;
                                case Perk(var661):
                                    onlyName85 = var661;
                                    mainTier3 = var661;
                                case Skin(var662):
                                    onlyName85 = var662;
                                    mainTier3 = var662;
                                case Head(var663):
                                    onlyName85 = var663;
                                    mainTier3 = var663;
                                case Aspect(var664):
                                    onlyName85 = var664;
                                    mainTier3 = var664;
                                case BossRushStatueUnlock(var665):
                                    onlyName85 = var665;
                                    mainTier3 = var665;
                            }
                            ii12._itemData = dataItem2.byId.get(mainTier3);
                        }
                        var tier12: String = ii12._itemData.tier1;
                        var deepShort = false;
                        if (ii12.hasAffix("Legendary")) {
                            var langT3: GetText = Lang.t;
                            var kind6: tool.InventItemKind = ii12.kind;
                            switch (kind6) {
                                case Weapon(_):
                                    var onlyName25: String = ii12.getOnlyName(deepShort);
                                    if (ii12.hasLevels()) {
                                        mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        mutationName2 = "";
                                    }
                                    mutationName2 = (onlyName25 : LocaleString).add(mutationName2);
                                case Active(_):
                                    var onlyName26: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName26 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName27: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName27 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName28: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName28 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    mutationName2 = "";
                                case Consumable(_):
                                    var onlyName29: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName29 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName30: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName30 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName31: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName31 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName32: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName32 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName33: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName33 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName34: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName34 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName35: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName35 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName36: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    mutationName2 = (onlyName36 : LocaleString).add(suffixText);
                            }
                            untranslated = langT3.untranslated("{" + mutationName2 + (onlyName85="@LE}"));
                        } else {
                            if (ii12.hasAffix("Colorless")) {
                                var langT4: GetText = Lang.t;
                                var kind7: tool.InventItemKind = ii12.kind;
                                switch (kind7) {
                                    case Weapon(_):
                                        var onlyName37: String = ii12.getOnlyName(deepShort);
                                        if (ii12.hasLevels()) {
                                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            mutationName2 = "";
                                        }
                                        mutationName2 = (onlyName37 : LocaleString).add(mutationName2);
                                    case Active(_):
                                        var onlyName38: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName38 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName39: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName39 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName40: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName40 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        mutationName2 = "";
                                    case Consumable(_):
                                        var onlyName41: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName41 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName42: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName42 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName43: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName43 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName44: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName44 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName45: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName45 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName46: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName46 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName47: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName47 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName48: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        mutationName2 = (onlyName48 : LocaleString).add(suffixText);
                                }
                                untranslated = langT4.untranslated("{" + mutationName2 + (onlyName85="@CL}"));
                            } else {
                                var flag12: Bool;
                                if (tier12 == null) {
                                    if (ii12._itemData == null) {
                                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind8: tool.InventItemKind = ii12.kind;
                                        switch (kind8) {
                                            case Weapon(var913):
                                                mutationName2 = var913;
                                                onlyName85 = var913;
                                            case Active(var914):
                                                mutationName2 = var914;
                                                onlyName85 = var914;
                                            case Talisman(var915):
                                                mutationName2 = var915;
                                                onlyName85 = var915;
                                            case BagItem(var916):
                                                mutationName2 = var916;
                                                onlyName85 = var916;
                                            case __D_Passive:
                                                onlyName85 = null;
                                            case Consumable(var918):
                                                mutationName2 = var918;
                                                onlyName85 = var918;
                                            case PreciousLoot(var919):
                                                mutationName2 = var919;
                                                onlyName85 = var919;
                                            case Meta(var920):
                                                mutationName2 = var920;
                                                onlyName85 = var920;
                                            case Perk(var921):
                                                mutationName2 = var921;
                                                onlyName85 = var921;
                                            case Skin(var922):
                                                mutationName2 = var922;
                                                onlyName85 = var922;
                                            case Head(str):
                                                mutationName2 = str;
                                                onlyName85 = str;
                                            case Aspect(var924):
                                                mutationName2 = var924;
                                                onlyName85 = var924;
                                            case BossRushStatueUnlock(var925):
                                                mutationName2 = var925;
                                                onlyName85 = var925;
                                        }
                                        ii12._itemData = dataItem3.byId.get(onlyName85);
                                    }
                                    flag12 = ii12._itemData.tier1 != (onlyName85 = null);
                                } else {
                                    flag12 = false;
                                }
                                if (flag12) {
                                    if (ii12._itemData == null) {
                                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind9: tool.InventItemKind = ii12.kind;
                                        switch (kind9) {
                                            case Weapon(enumParam3503):
                                                onlyName85 = mutationName2 = enumParam3503;
                                            case Active(enumParam3504):
                                                onlyName85 = mutationName2 = enumParam3504;
                                            case Talisman(enumParam3505):
                                                onlyName85 = mutationName2 = enumParam3505;
                                            case BagItem(enumParam3506):
                                                onlyName85 = mutationName2 = enumParam3506;
                                            case __D_Passive:
                                                onlyName85 = null;
                                            case Consumable(enumParam3507):
                                                onlyName85 = mutationName2 = enumParam3507;
                                            case PreciousLoot(enumParam3508):
                                                onlyName85 = mutationName2 = enumParam3508;
                                            case Meta(enumParam3509):
                                                onlyName85 = mutationName2 = enumParam3509;
                                            case Perk(enumParam3510):
                                                onlyName85 = mutationName2 = enumParam3510;
                                            case Skin(enumParam3511):
                                                onlyName85 = mutationName2 = enumParam3511;
                                            case Head(enumParam3512):
                                                onlyName85 = mutationName2 = enumParam3512;
                                            case Aspect(enumParam3513):
                                                onlyName85 = mutationName2 = enumParam3513;
                                            case BossRushStatueUnlock(enumParam3514):
                                                onlyName85 = mutationName2 = enumParam3514;
                                        }
                                        ii12._itemData = dataItem4.byId.get(onlyName85);
                                    }
                                    untranslated = ii12.getHtmlName(ii12._itemData.tier1);
                                } else {
                                    if (tier12 == "Brutality") {
                                        var langT5: GetText = Lang.t;
                                        var kind10: tool.InventItemKind = ii12.kind;
                                        switch (kind10) {
                                            case Weapon(_):
                                                var onlyName49: String = ii12.getOnlyName(deepShort);
                                                if (ii12.hasLevels()) {
                                                    mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    mutationName2 = "";
                                                }
                                                mutationName2 = (onlyName49 : LocaleString).add(mutationName2);
                                            case Active(_):
                                                var onlyName50: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName50 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName51: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName51 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName52: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName52 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                mutationName2 = "";
                                            case Consumable(_):
                                                var onlyName53: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName53 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName54: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName54 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName55: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName55 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName56: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName56 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName57: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName57 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName58: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName58 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName59: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName59 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName60: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                mutationName2 = (onlyName60 : LocaleString).add(suffixText);
                                        }
                                        untranslated = langT5.untranslated("{" + mutationName2 + (onlyName85="@BR}"));
                                    } else {
                                        if (tier12 == "Tactic") {
                                            var langT6: GetText = Lang.t;
                                            var kind11: tool.InventItemKind = ii12.kind;
                                            switch (kind11) {
                                                case Weapon(_):
                                                    var onlyName61: String = ii12.getOnlyName(deepShort);
                                                    if (ii12.hasLevels()) {
                                                        mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        mutationName2 = "";
                                                    }
                                                    mutationName2 = (onlyName61 : LocaleString).add(mutationName2);
                                                case Active(_):
                                                    var onlyName62: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName62 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName63: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName63 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName64: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName64 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    mutationName2 = "";
                                                case Consumable(_):
                                                    var onlyName65: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName65 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName66: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName66 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName67: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName67 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName68: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName68 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName69: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName69 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName70: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName70 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName71: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName71 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName72: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    mutationName2 = (onlyName72 : LocaleString).add(suffixText);
                                            }
                                            untranslated = langT6.untranslated("{" + mutationName2 + (onlyName85="@TA}"));
                                        } else {
                                            if (tier12 == (onlyName85="Survival")) {
                                                var langT7: GetText = Lang.t;
                                                var kind12: tool.InventItemKind = ii12.kind;
                                                switch (kind12) {
                                                    case Weapon(_):
                                                        var onlyName73: String = ii12.getOnlyName(deepShort);
                                                        if (ii12.hasLevels()) {
                                                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            mutationName2 = "";
                                                        }
                                                        mutationName2 = (onlyName73 : LocaleString).add(mutationName2);
                                                    case Active(_):
                                                        var onlyName74: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName74 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName75: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName75 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName76: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName76 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        mutationName2 = "";
                                                    case Consumable(_):
                                                        var onlyName77: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName77 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName78: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName78 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName79: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName79 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName80: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName80 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName81: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName81 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName82: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName82 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName83: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName83 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName84: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        mutationName2 = (onlyName84 : LocaleString).add(suffixText);
                                                }
                                                untranslated = langT7.untranslated("{" + mutationName2 + (onlyName85="@SU}"));
                                            } else {
                                                var kind13: tool.InventItemKind = ii12.kind;
                                                switch (kind13) {
                                                    case Weapon(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case Active(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        untranslated = onlyName85 = "";
                                                    case Consumable(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName85 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        untranslated = mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (mainTier == "Brutality") {
                            var langT8: GetText = Lang.t;
                            var kind14: tool.InventItemKind = ii12.kind;
                            switch (kind14) {
                                case Weapon(_):
                                    var onlyName97: String = ii12.getOnlyName(useNeutralName);
                                    if (ii12.hasLevels()) {
                                        mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        mutationName2 = "";
                                    }
                                    onlyName85 = (onlyName97 : LocaleString).add(mutationName2);
                                case Active(_):
                                    var onlyName98: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName98 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName99: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName99 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName100: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName100 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    onlyName85 = "";
                                case Consumable(_):
                                    var onlyName101: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName101 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName102: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName102 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName103: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName103 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName104: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName104 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName105: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName105 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName106: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName106 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName107: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName107 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName108: String = ii12.getOnlyName(useNeutralName);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    onlyName85 = mutationName2 = (onlyName108 : LocaleString).add(suffixText);
                            }
                            untranslated = langT8.untranslated("{" + onlyName85 + "@BR}");
                        } else {
                            if (mainTier == "Tactic") {
                                var langT9: GetText = Lang.t;
                                var kind15: tool.InventItemKind = ii12.kind;
                                switch (kind15) {
                                    case Weapon(_):
                                        var onlyName109: String = ii12.getOnlyName(useNeutralName);
                                        if (ii12.hasLevels()) {
                                            mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            mutationName2 = "";
                                        }
                                        onlyName85 = (onlyName109 : LocaleString).add(mutationName2);
                                    case Active(_):
                                        var onlyName110: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName110 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName111: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName111 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName112: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName112 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        onlyName85 = "";
                                    case Consumable(_):
                                        var onlyName113: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName113 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName114: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName114 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName115: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName115 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName116: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName116 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName117: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName117 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName118: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName118 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName119: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName119 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName120: String = ii12.getOnlyName(useNeutralName);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        onlyName85 = mutationName2 = (onlyName120 : LocaleString).add(suffixText);
                                }
                                untranslated = langT9.untranslated("{" + onlyName85 + "@TA}");
                            } else {
                                if (mainTier == "Survival") {
                                    var langT10: GetText = Lang.t;
                                    var kind16: tool.InventItemKind = ii12.kind;
                                    switch (kind16) {
                                        case Weapon(_):
                                            var onlyName121: String = ii12.getOnlyName(useNeutralName);
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            onlyName85 = (onlyName121 : LocaleString).add(mutationName2);
                                        case Active(_):
                                            var onlyName122: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName122 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName123: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName123 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName124: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName124 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            onlyName85 = "";
                                        case Consumable(_):
                                            var onlyName125: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName125 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName126: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName126 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName127: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName127 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName128: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName128 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName129: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName129 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName130: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName130 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName131: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName131 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName132: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            onlyName85 = mutationName2 = (onlyName132 : LocaleString).add(suffixText);
                                    }
                                    untranslated = langT10.untranslated("{" + onlyName85 + "@SU}");
                                } else {
                                    var kind17: tool.InventItemKind = ii12.kind;
                                    switch (kind17) {
                                        case Weapon(_):
                                            var onlyName133: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName133 : LocaleString).add(mutationName2);
                                        case Active(_):
                                            var onlyName134: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName134 : LocaleString).add(mutationName2);
                                        case Talisman(_):
                                            var onlyName135: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName135 : LocaleString).add(mutationName2);
                                        case BagItem(_):
                                            var onlyName136: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName136 : LocaleString).add(mutationName2);
                                        case __D_Passive:
                                            untranslated = "";
                                        case Consumable(_):
                                            var onlyName137: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName137 : LocaleString).add(mutationName2);
                                        case PreciousLoot(_):
                                            var onlyName138: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName138 : LocaleString).add(mutationName2);
                                        case Meta(_):
                                            var onlyName139: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName139 : LocaleString).add(mutationName2);
                                        case Perk(_):
                                            var onlyName140: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName140 : LocaleString).add(mutationName2);
                                        case Skin(_):
                                            var onlyName141: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName141 : LocaleString).add(mutationName2);
                                        case Head(_):
                                            var onlyName142: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName142 : LocaleString).add(mutationName2);
                                        case Aspect(_):
                                            var onlyName143: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName143 : LocaleString).add(mutationName2);
                                        case BossRushStatueUnlock(_):
                                            var onlyName144: String = ii12.getOnlyName(useNeutralName);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                mutationName2 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                mutationName2 = "";
                                            }
                                            untranslated = onlyName85 = (onlyName144 : LocaleString).add(mutationName2);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        nameText.set_text(untranslated);
        nameText.set_lineSpacing(-Std.int(this.get_pixelScale()*2.0));
        { var fullWid=this.wid;     var value26: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 2);
            var n6: Int = fullWid - Std.int(iconWeapon.get_pixelScale() * value26);
            var value3 = if (flowCD != null)
            flowCD.get_outerWidth()
            else
            0;
            nameText.maxWidthWanted = n6 - value3 - Std.int(this.get_pixelScale() * 2.0); }
        nameText.onResize();
        var str131:String;{     var value27: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 2);
            var value28 = Std.int(iconWeapon.get_pixelScale() * value27);
            str131="id_spacingIconName";     var guiById2: haxe.ds.StringMap<Dynamic> = Data.gui.byId;
            var v03: Null<Float> = (cast guiById2.get(mainTier3 = str131) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + str131;
            }
            var value29: Float = value28 + Std.int(this.get_pixelScale() * cast(v03, Float));
            var combined: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 12);
            var value30: Float = (Std.int(iconWeapon.get_pixelScale()*combined) - Std.int(nameText.get_textHeight() * nameText.scaleY)) * 0.5;
            var rpPos12: Float = value29;
            nameText.posChanged = true;
            @:bypassAccessor nameText.x = rpPos12;
            var rpPos13: Float = value30;
            nameText.posChanged = true;
            @:bypassAccessor nameText.y = rpPos13; }
        var iconY=iconWeapon.y;     var sizeCombo:Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 12);
        var lastY: Float = iconY + Std.int(iconWeapon.get_pixelScale() * sizeCombo);
        var ii13: tool.InventItem = this.ii;
        if (ii13._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind23: tool.InventItemKind = ii13.kind;
            switch (kind23) {
                case Weapon(enumParam3642):
                    onlyName85 = enumParam3642;
                    mainTier3 = enumParam3642;
                case Active(enumParam3643):
                    onlyName85 = enumParam3643;
                    mainTier3 = enumParam3643;
                case Talisman(enumParam3644):
                    onlyName85 = enumParam3644;
                    mainTier3 = enumParam3644;
                case BagItem(enumParam3645):
                    onlyName85 = enumParam3645;
                    mainTier3 = enumParam3645;
                case __D_Passive:
                    mainTier3 = null;
                case Consumable(enumParam3646):
                    onlyName85 = enumParam3646;
                    mainTier3 = enumParam3646;
                case PreciousLoot(enumParam3647):
                    onlyName85 = enumParam3647;
                    mainTier3 = enumParam3647;
                case Meta(enumParam3648):
                    onlyName85 = enumParam3648;
                    mainTier3 = enumParam3648;
                case Perk(enumParam3649):
                    onlyName85 = enumParam3649;
                    mainTier3 = enumParam3649;
                case Skin(enumParam3650):
                    onlyName85 = enumParam3650;
                    mainTier3 = enumParam3650;
                case Head(enumParam3651):
                    onlyName85 = enumParam3651;
                    mainTier3 = enumParam3651;
                case Aspect(enumParam3652):
                    onlyName85 = enumParam3652;
                    mainTier3 = enumParam3652;
                case BossRushStatueUnlock(enumParam3653):
                    onlyName85 = enumParam3653;
                    mainTier3 = enumParam3653;
            }
            ii13._itemData = dataItem10.byId.get(mainTier3);
        }
        var itemData4: Rows.ItemRow2 = (cast ii13._itemData);
        if (itemData4.group != 4 && itemData4.group != 5 && itemData4.group != 6) {
            var ii4: tool.InventItem = this.ii;
            if (ii4._itemData == null) {
                var dataItem11 = Data.item;
                var kind24 = ii4.kind;
                switch (kind24) {
                    case Weapon(enumParam3654):
                        onlyName85 = enumParam3654;
                        mainTier3 = enumParam3654;
                    case Active(enumParam3655):
                        onlyName85 = enumParam3655;
                        mainTier3 = enumParam3655;
                    case Talisman(enumParam3656):
                        onlyName85 = enumParam3656;
                        mainTier3 = enumParam3656;
                    case BagItem(enumParam3657):
                        onlyName85 = enumParam3657;
                        mainTier3 = enumParam3657;
                    case __D_Passive:
                        mainTier3 = null;
                    case Consumable(enumParam3658):
                        onlyName85 = enumParam3658;
                        mainTier3 = enumParam3658;
                    case PreciousLoot(enumParam3659):
                        onlyName85 = enumParam3659;
                        mainTier3 = enumParam3659;
                    case Meta(enumParam3660):
                        onlyName85 = enumParam3660;
                        mainTier3 = enumParam3660;
                    case Perk(enumParam3661):
                        onlyName85 = enumParam3661;
                        mainTier3 = enumParam3661;
                    case Skin(enumParam3662):
                        onlyName85 = enumParam3662;
                        mainTier3 = enumParam3662;
                    case Head(enumParam3663):
                        onlyName85 = enumParam3663;
                        mainTier3 = enumParam3663;
                    case Aspect(enumParam3664):
                        onlyName85 = enumParam3664;
                        mainTier3 = enumParam3664;
                    case BossRushStatueUnlock(enumParam3665):
                        onlyName85 = enumParam3665;
                        mainTier3 = enumParam3665;
                }
                ii4._itemData = dataItem11.byId.get(mainTier3);
            }
            var itemData5: Rows.ItemRow2 = (cast ii4._itemData);
            flag5 = itemData5.group == 0 || itemData5.group == 1 || itemData5.group == 2 || itemData5.group == 3;
        } else {
            flag5 = true;
        }
        if (!flag5) {
            var ii14: tool.InventItem = this.ii;
            if (ii14._itemData == null) {
                var dataItem12 = Data.item;
                var kind25 = ii14.kind;
                switch (kind25) {
                    case Weapon(enumParam3666):
                        onlyName85 = enumParam3666;
                        mainTier3 = enumParam3666;
                    case Active(enumParam3667):
                        onlyName85 = enumParam3667;
                        mainTier3 = enumParam3667;
                    case Talisman(enumParam3668):
                        onlyName85 = enumParam3668;
                        mainTier3 = enumParam3668;
                    case BagItem(enumParam3669):
                        onlyName85 = enumParam3669;
                        mainTier3 = enumParam3669;
                    case __D_Passive:
                        mainTier3 = null;
                    case Consumable(enumParam3670):
                        onlyName85 = enumParam3670;
                        mainTier3 = enumParam3670;
                    case PreciousLoot(enumParam3671):
                        onlyName85 = enumParam3671;
                        mainTier3 = enumParam3671;
                    case Meta(enumParam3672):
                        onlyName85 = enumParam3672;
                        mainTier3 = enumParam3672;
                    case Perk(enumParam3673):
                        onlyName85 = enumParam3673;
                        mainTier3 = enumParam3673;
                    case Skin(enumParam3674):
                        onlyName85 = enumParam3674;
                        mainTier3 = enumParam3674;
                    case Head(enumParam3675):
                        onlyName85 = enumParam3675;
                        mainTier3 = enumParam3675;
                    case Aspect(enumParam3676):
                        onlyName85 = enumParam3676;
                        mainTier3 = enumParam3676;
                    case BossRushStatueUnlock(enumParam3677):
                        onlyName85 = enumParam3677;
                        mainTier3 = enumParam3677;
                }
                ii14._itemData = dataItem12.byId.get(mainTier3);
            }
            flag6 = ii14._itemData.group == 7;
        } else {
            flag6 = true;
        }
        if (flag6) {
            var zzSmooth3: Null<Bool> = null;         var hSprite4: HSprite = new HSprite(Assets.ui, "walterWhite",0);
            super.addChild(hSprite4);
            var pivot7: SpritePivot = hSprite4.pivot;
            pivot7.centerFactorX = 0.0;
            pivot7.centerFactorY = 0.0;
            pivot7.usingFactor = true;
            pivot7.isUndefined = false;
            if (zzSmooth3 != null) {
                hSprite4.smooth = zzSmooth3;
            }
            var mainInfoBg: HSprite = hSprite4;
            {         var wid2: Int = this.wid;
                var n:Int;        if (outlineBox != null) {
                    n = Std.int(this.get_pixelScale() * 2.0);
                } else {
                    n = 0;
                }
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    var frameData5 = hSprite4.frameData;
                    hSprite4.rawTile.setPosition(frameData5.x, frameData5.y);
                    hSprite4.rawTile.setSize(frameData5.wid, frameData5.hei);
                    var realX2:Float = frameData5.realX;
                    var realY:Float = frameData5.realY;
                    var realWid6:Float = frameData5.realWid;
                    var realHei6:Float = frameData5.realHei;
                    iPoint4 = new h2d.col.IPoint();
                    var rpPivot11 = hSprite4.pivot;
                    if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                        @:bypassAccessor iPoint4.x = -Std.int(hSprite4.pivot.coordX + realX2);
                        @:bypassAccessor iPoint4.y = -Std.int(hSprite4.pivot.coordY + realY);
                    } else {
                        var rpPivot12 = hSprite4.pivot;
                        if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                            @:bypassAccessor iPoint4.x = -Std.int(realWid6 * hSprite4.pivot.centerFactorX + realX2);
                            @:bypassAccessor iPoint4.y = -Std.int(realHei6 * hSprite4.pivot.centerFactorY + realY);
                        }
                    }
                } else {
                    var rawTileWidth:Float = hSprite4.rawTile.width;
                    var realY:Float = hSprite4.rawTile.height;
                    iPoint4 = new h2d.col.IPoint();
                    var rpPivot13 = hSprite4.pivot;
                    if (!rpPivot13.isUndefined && !rpPivot13.usingFactor) {
                        @:bypassAccessor iPoint4.x = -Std.int(hSprite4.pivot.coordX);
                        @:bypassAccessor iPoint4.y = -Std.int(hSprite4.pivot.coordY);
                    } else {
                        var rpPivot14 = hSprite4.pivot;
                        if (!rpPivot14.isUndefined && rpPivot14.usingFactor) {
                            @:bypassAccessor iPoint4.x = -Std.int(rawTileWidth * hSprite4.pivot.centerFactorX);
                            @:bypassAccessor iPoint4.y = -Std.int(realY * hSprite4.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = iPoint4.x;
                mainInfoBg.rawTile.dy = iPoint4.y;
                mainInfoBg.posChanged = true;
                var rpPos14: Float = (wid2 - n) / mainInfoBg.rawTile.width;
                @:bypassAccessor mainInfoBg.scaleX = rpPos14; }
            var tile2:h2d.Tile;{         var n7: Int = Std.int(this.get_pixelScale() * 27.0);
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    var frameData6 = hSprite4.frameData;
                    hSprite4.rawTile.setPosition(frameData6.x, frameData6.y);
                    hSprite4.rawTile.setSize(frameData6.wid, frameData6.hei);
                    var realY:Float = frameData6.realX;
                    var realY6:Float = frameData6.realY;
                    var realWid7:Float = frameData6.realWid;
                    var realHei7:Float = frameData6.realHei;
                    iPoint5 = new h2d.col.IPoint();
                    var rpPivot15 = hSprite4.pivot;
                    if (!rpPivot15.isUndefined && !rpPivot15.usingFactor) {
                        @:bypassAccessor iPoint5.x = -Std.int(hSprite4.pivot.coordX + realY);
                        @:bypassAccessor iPoint5.y = -Std.int(hSprite4.pivot.coordY + realY6);
                    } else {
                        var rpPivot16 = hSprite4.pivot;
                        if (!rpPivot16.isUndefined && rpPivot16.usingFactor) {
                            @:bypassAccessor iPoint5.x = -Std.int(realWid7 * hSprite4.pivot.centerFactorX + realY);
                            @:bypassAccessor iPoint5.y = -Std.int(realHei7 * hSprite4.pivot.centerFactorY + realY6);
                        }
                    }
                } else {
                    var realY:Float = hSprite4.rawTile.width;
                    var rawTileHeight4:Float = hSprite4.rawTile.height;
                    iPoint5 = new h2d.col.IPoint();
                    var rpPivot17 = hSprite4.pivot;
                    if (!rpPivot17.isUndefined && !rpPivot17.usingFactor) {
                        @:bypassAccessor iPoint5.x = -Std.int(hSprite4.pivot.coordX);
                        @:bypassAccessor iPoint5.y = -Std.int(hSprite4.pivot.coordY);
                    } else {
                        var rpPivot18 = hSprite4.pivot;
                        if (!rpPivot18.isUndefined && rpPivot18.usingFactor) {
                            @:bypassAccessor iPoint5.x = -Std.int(realY * hSprite4.pivot.centerFactorX);
                            @:bypassAccessor iPoint5.y = -Std.int(rawTileHeight4 * hSprite4.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = iPoint5.x;
                mainInfoBg.rawTile.dy = iPoint5.y;
                mainInfoBg.posChanged = true;
                @:bypassAccessor mainInfoBg.scaleY=(n7:Float)/(tile2=mainInfoBg.rawTile).height; }
            mainInfoBg.alpha = 0.15;
            {var realY:Float;         if (outlineBox != null) {
                    realY = Std.int(this.get_pixelScale());
                } else {
                    realY = 0.0;
                }
                var rpPos15: Float = realY;
                mainInfoBg.posChanged = true;
                @:bypassAccessor mainInfoBg.x = rpPos15;
                var rpPos16: Float = lastY;
                mainInfoBg.posChanged = true;
                @:bypassAccessor mainInfoBg.y = rpPos16; }
            this.colorize(mainInfoBg, 16750592, 8487297, 11714781);
            var flowTierInfo: h2d.Flow = new h2d.Flow(this);
            flowTierInfo.set_isVertical(false);
            flowTierInfo.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            flowTierInfo.set_horizontalSpacing(Std.int(2.0 * this.get_pixelScale()));
            var ii15: tool.InventItem = this.ii;
            if (ii15.hasAffix("BrutalityUp")) {
                hasAffix = true;
            } else {
                if (ii15.hasAffix("SurvivalUp")) {
                    hasAffix = true;
                } else {
                    if (ii15.hasAffix("TacticUp")) {
                        hasAffix = true;
                    } else {
                        hasAffix = ii15.hasAffix("ColorlessUp");
                    }
                }
            }
            if (hasAffix) {
                var ii5 = this.ii; var key2830="ColorlessUp";
                var value4 = 0;
                for (value5 in 0...ii5.affixes.length) {
                    if (ii5.affixes[value5] == key2830) {
                        value4++;
                    }
                }
                if (value4 > 0) {
                    var mainTier3 = pr.Game.ME.hero.inventory.getMainTier(false);
                    switch (mainTier3) {
                        case "Brutality":
                            get2 = Data.truelle.byId.get("ColorlessBrutality");
                            tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                            tile2 = tile;
                        case "Survival":
                            get3 = Data.truelle.byId.get("ColorlessSurvival");
                            tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                            tile2 = tile;
                        case "Tactic":
                            get4 = Data.truelle.byId.get("ColorlessTactic");
                            tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                            tile2 = tile;
                        default:
                    }
                    bmp = new h2d.Bitmap(tile2, null);
                    var realY = this.get_pixelScale();
                    var rpPos17: Float = realY;
                    bmp.posChanged = true;
                    @:bypassAccessor bmp.scaleX = rpPos17;
                    var rpPos18: Float = realY;
                    bmp.posChanged = true;
                    @:bypassAccessor bmp.scaleY = rpPos18;
                    flowTierInfo.addChild(bmp);
                    var langT13 = Lang.t;
                    var ii6 = this.ii; var key2867="ColorlessUp";
                    var value6 = 0;
                    for (value7 in 0...ii6.affixes.length) {
                        if (ii6.affixes[value7] == key2867) {
                            value6++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT13.untranslated(value6), null, null, null));
                }
                var ii16 = this.ii;
                mainTier3="BrutalityUp";
                var value8 = 0;
                for (value7 in 0...ii16.affixes.length) {
                    if (ii16.affixes[value7] == mainTier3) {
                        value8++;
                    }
                }
                if (value8 > 0) {
                    bmp3 = Icon.createItemIcon("BrutalityUp", null);
                    var realY = this.get_pixelScale();
                    var rpPos19: Float = realY;
                    bmp3.posChanged = true;
                    @:bypassAccessor bmp3.scaleX = rpPos19;
                    var rpPos20: Float = realY;
                    bmp3.posChanged = true;
                    @:bypassAccessor bmp3.scaleY = rpPos20;
                    flowTierInfo.addChild(bmp3);
                    var langT14 = Lang.t;
                    var ii7 = this.ii; var key2899="BrutalityUp";
                    var value9 = 0;
                    for (i in 0...ii7.affixes.length) {
                        if (ii7.affixes[i] == key2899) {
                            value9++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT14.untranslated(value9), null, null, null));
                }
                var ii17 = this.ii;
                var key2911=onlyName85="TacticUp";
                var value10 = 0;
                for (i2 in 0...ii17.affixes.length) {
                    if (ii17.affixes[i2] == key2911) {
                        value10++;
                    }
                }
                if (value10 > 0) {
                    if (flowTierInfo.children.length > 0) {
                        flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                    }
                    bmp3 = Icon.createItemIcon("TacticUp", null);
                    var realY = this.get_pixelScale();
                    var rpPos21: Float = realY;
                    bmp3.posChanged = true;
                    @:bypassAccessor bmp3.scaleX = rpPos21;
                    var rpPos22: Float = realY;
                    bmp3.posChanged = true;
                    @:bypassAccessor bmp3.scaleY = rpPos22;
                    flowTierInfo.addChild(bmp3);
                    var langT15 = Lang.t;
                    var ii8 = this.ii; var key2934="TacticUp";
                    var value5 = 0;
                    for (i3 in 0...ii8.affixes.length) {
                        if (ii8.affixes[i3] == key2934) {
                            value5++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT15.untranslated(value5), null, null, null));
                }
                var ii18 = this.ii;
                var key2946=mutationName2="SurvivalUp";
                var value5 = 0;
                for (i4 in 0...ii18.affixes.length) {
                    if (ii18.affixes[i4] == key2946) {
                        value5++;
                    }
                }
                if (value5 > 0) {
                    if (flowTierInfo.children.length > 0) {
                        flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                    }
                    bmp3 = Icon.createItemIcon("SurvivalUp", null);
                    var realY = this.get_pixelScale();
                    var rpPos23: Float = realY;
                    bmp3.posChanged = true;
                    @:bypassAccessor bmp3.scaleX = rpPos23;
                    var rpPos24: Float = realY;
                    bmp3.posChanged = true;
                    @:bypassAccessor bmp3.scaleY = rpPos24;
                    flowTierInfo.addChild(bmp3);
                    var langT16 = Lang.t;
                    var ii9 = this.ii; var key2969="SurvivalUp";
                    var value7 = 0;
                    for (i5 in 0...ii9.affixes.length) {
                        if (ii9.affixes[i5] == key2969) {
                            value7++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT16.untranslated(value7), null, null, null));
                }
                flowTierInfo.reflow();
                var value11:Float = Std.int(this.wid - 4.0 * this.get_pixelScale() - flowTierInfo.get_outerWidth());
                var value7:Float = Std.int(43.5 * this.get_pixelScale() - flowTierInfo.get_outerHeight() * 0.5);
                var rpPos25: Float = value11;
                flowTierInfo.posChanged = true;
                @:bypassAccessor flowTierInfo.x = rpPos25;
                var rpPos26: Float = value7;
                flowTierInfo.posChanged = true;
                @:bypassAccessor flowTierInfo.y = rpPos26;
            }
            if (Main.ME.options.tierIcons && (this.mainTier != null || this.ii.hasAffix("Colorless"))) {
                if (this.ii.hasAffix("Colorless") && pr.Game.ME != null) {
                    tier = pr.Game.ME.hero.inventory.getMainTier(false);
                } else {
                    tier = this.mainTier;
                }
                var flowTierType = new h2d.Flow(this);
                flowTierType.set_isVertical(true);
                flowTierType.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
                bmp2 = new TierIcon(tier, null);
                { var realY=this.get_pixelScale()*0.6*Main.ME.options.itemNameTextScale;
                    var rpPos27: Float = realY;
                    bmp2.posChanged = true;
                    @:bypassAccessor bmp2.scaleX = rpPos27;
                    var rpPos28: Float = realY;
                    bmp2.posChanged = true;
                    @:bypassAccessor bmp2.scaleY = rpPos28; }
                flowTierType.addChild(bmp2);
                mainTier3 = Lang.getTierName(tier);
                text = Assets.makeText(mainTier3, null, null, flowTierType);
                text.customScale = Main.ME.options.itemNameTextScale;
                if (flowTierInfo.children.length > 0) {
                    flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                }
                flowTierInfo.addChild(flowTierType);
                var value12:Float = Std.int(this.wid - 4.0 * this.get_pixelScale() - flowTierInfo.get_outerWidth());
                var value13:Float = Std.int(43.5 * this.get_pixelScale() - flowTierInfo.get_outerHeight() * 0.5);
                var rpPos29: Float = value12;
                flowTierInfo.posChanged = true;
                @:bypassAccessor flowTierInfo.x = rpPos29;
                var rpPos30: Float = value13;
                flowTierInfo.posChanged = true;
                @:bypassAccessor flowTierInfo.y = rpPos30;
            }
            var mainInfo: Text = new Text(this, false, null, Main.ME.options.itemNameTextScale, null, null);
            {mainInfo.maxWidthWanted=this.wid-Std.int(this.get_pixelScale()*6.0)-(flowTierInfo!=null?flowTierInfo.get_outerWidth():0);
                mainInfo.onResize();}
            mainInfo.set_textColor(16777215);
            this.setWeaponMainInfo(mainInfo);
            {         var value31: Float = Std.int(this.get_pixelScale() * 3.0);
                var n8: Int = Std.int(this.get_pixelScale() * 43.5);
                var measuredHeight=mainInfo.get_textHeight() * mainInfo.scaleY;
                var value32:Float=n8 - Std.int(measuredHeight) * 0.5;
                var rpPos31: Float = value31;
                mainInfo.posChanged = true;
                @:bypassAccessor mainInfo.x = rpPos31;
                var rpPos32: Float = value32;
                mainInfo.posChanged = true;
                @:bypassAccessor mainInfo.y = rpPos32; }
            var mainInfoBgScaleY: Float = mainInfoBg.scaleY;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                mainInfoBgFrameData = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData.x, mainInfoBgFrameData.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData.wid, mainInfoBgFrameData.hei);
                var realX3:Float = mainInfoBgFrameData.realX;
                var realY7:Float = mainInfoBgFrameData.realY;
                var realWid8:Float = mainInfoBgFrameData.realWid;
                var realHei8:Float = mainInfoBgFrameData.realHei;
                iPoint6 = new h2d.col.IPoint();
                var rpPivot19 = mainInfoBg.pivot;
                if (!rpPivot19.isUndefined && !rpPivot19.usingFactor) {
                    @:bypassAccessor iPoint6.x = -Std.int(mainInfoBg.pivot.coordX + realX3);
                    @:bypassAccessor iPoint6.y = -Std.int(mainInfoBg.pivot.coordY + realY7);
                } else {
                    var rpPivot20 = mainInfoBg.pivot;
                    if (!rpPivot20.isUndefined && rpPivot20.usingFactor) {
                        @:bypassAccessor iPoint6.x = -Std.int(realWid8 * mainInfoBg.pivot.centerFactorX + realX3);
                        @:bypassAccessor iPoint6.y = -Std.int(realHei8 * mainInfoBg.pivot.centerFactorY + realY7);
                    }
                }
            } else {
                var rawTileWidth2:Float = mainInfoBg.rawTile.width;
                var rawTileHeight5:Float = mainInfoBg.rawTile.height;
                iPoint6 = new h2d.col.IPoint();
                var rpPivot21 = mainInfoBg.pivot;
                if (!rpPivot21.isUndefined && !rpPivot21.usingFactor) {
                    @:bypassAccessor iPoint6.x = -Std.int(mainInfoBg.pivot.coordX);
                    @:bypassAccessor iPoint6.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot22 = mainInfoBg.pivot;
                    if (!rpPivot22.isUndefined && rpPivot22.usingFactor) {
                        @:bypassAccessor iPoint6.x = -Std.int(rawTileWidth2 * mainInfoBg.pivot.centerFactorX);
                        @:bypassAccessor iPoint6.y = -Std.int(rawTileHeight5 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = iPoint6.x;
            mainInfoBg.rawTile.dy = iPoint6.y;
            var value33: Float = mainInfoBgScaleY * mainInfoBg.rawTile.height;
            if (value33 < (Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0))) {
                var value14 = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
                var scaleY = mainInfoBg.scaleY;
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    mainInfoBgFrameData2 = mainInfoBg.frameData;
                    mainInfoBg.rawTile.setPosition(mainInfoBgFrameData2.x, mainInfoBgFrameData2.y);
                    mainInfoBg.rawTile.setSize(mainInfoBgFrameData2.wid, mainInfoBgFrameData2.hei);
                    var realX6:Float = mainInfoBgFrameData2.realX;
                    var realY2:Float = mainInfoBgFrameData2.realY;
                    var realWid2:Float = mainInfoBgFrameData2.realWid;
                    var realHei3:Float = mainInfoBgFrameData2.realHei;
                    iPoint7 = new h2d.col.IPoint();
                    var rpPivot23 = mainInfoBg.pivot;
                    if (!rpPivot23.isUndefined && !rpPivot23.usingFactor) {
                        @:bypassAccessor iPoint7.x = -Std.int(mainInfoBg.pivot.coordX + realX6);
                        @:bypassAccessor iPoint7.y = -Std.int(mainInfoBg.pivot.coordY + realY2);
                    } else {
                        var rpPivot24 = mainInfoBg.pivot;
                        if (!rpPivot24.isUndefined && rpPivot24.usingFactor) {
                            @:bypassAccessor iPoint7.x = -Std.int(realWid2 * mainInfoBg.pivot.centerFactorX + realX6);
                            @:bypassAccessor iPoint7.y = -Std.int(realHei3 * mainInfoBg.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var realX6:Float = mainInfoBg.rawTile.width;
                    var rawTileHeight6:Float = mainInfoBg.rawTile.height;
                    iPoint7 = new h2d.col.IPoint();
                    var rpPivot25 = mainInfoBg.pivot;
                    if (!rpPivot25.isUndefined && !rpPivot25.usingFactor) {
                        @:bypassAccessor iPoint7.x = -Std.int(mainInfoBg.pivot.coordX);
                        @:bypassAccessor iPoint7.y = -Std.int(mainInfoBg.pivot.coordY);
                    } else {
                        var rpPivot26 = mainInfoBg.pivot;
                        if (!rpPivot26.isUndefined && rpPivot26.usingFactor) {
                            @:bypassAccessor iPoint7.x = -Std.int(realX6 * mainInfoBg.pivot.centerFactorX);
                            @:bypassAccessor iPoint7.y = -Std.int(rawTileHeight6 * mainInfoBg.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = iPoint7.x;
                mainInfoBg.rawTile.dy = iPoint7.y;
                var heightDiff = value14 - scaleY * mainInfoBg.rawTile.height;
                {var value7 = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
                    if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                        mainInfoBgFrameData3 = mainInfoBg.frameData;
                        mainInfoBg.rawTile.setPosition(mainInfoBgFrameData3.x, mainInfoBgFrameData3.y);
                        mainInfoBg.rawTile.setSize(mainInfoBgFrameData3.wid, mainInfoBgFrameData3.hei);
                        var realX4:Float = mainInfoBgFrameData3.realX;
                        var realY8:Float = mainInfoBgFrameData3.realY;
                        var realWid9:Float = mainInfoBgFrameData3.realWid;
                        var realHei9:Float = mainInfoBgFrameData3.realHei;
                        iPoint8 = new h2d.col.IPoint();
                        var rpPivot27 = mainInfoBg.pivot;
                        if (!rpPivot27.isUndefined && !rpPivot27.usingFactor) {
                            @:bypassAccessor iPoint8.x = -Std.int(mainInfoBg.pivot.coordX + realX4);
                            @:bypassAccessor iPoint8.y = -Std.int(mainInfoBg.pivot.coordY + realY8);
                        } else {
                            var rpPivot28 = mainInfoBg.pivot;
                            if (!rpPivot28.isUndefined && rpPivot28.usingFactor) {
                                @:bypassAccessor iPoint8.x = -Std.int(realWid9 * mainInfoBg.pivot.centerFactorX + realX4);
                                @:bypassAccessor iPoint8.y = -Std.int(realHei9 * mainInfoBg.pivot.centerFactorY + realY8);
                            }
                        }
                    } else {
                        var rawTileWidth3:Float = mainInfoBg.rawTile.width;
                        var rawTileHeight7:Float = mainInfoBg.rawTile.height;
                        iPoint8 = new h2d.col.IPoint();
                        var rpPivot29 = mainInfoBg.pivot;
                        if (!rpPivot29.isUndefined && !rpPivot29.usingFactor) {
                            @:bypassAccessor iPoint8.x = -Std.int(mainInfoBg.pivot.coordX);
                            @:bypassAccessor iPoint8.y = -Std.int(mainInfoBg.pivot.coordY);
                        } else {
                            var rpPivot30 = mainInfoBg.pivot;
                            if (!rpPivot30.isUndefined && rpPivot30.usingFactor) {
                                @:bypassAccessor iPoint8.x = -Std.int(rawTileWidth3 * mainInfoBg.pivot.centerFactorX);
                                @:bypassAccessor iPoint8.y = -Std.int(rawTileHeight7 * mainInfoBg.pivot.centerFactorY);
                            }
                        }
                    }
                    mainInfoBg.rawTile.dx = iPoint8.x;
                    mainInfoBg.rawTile.dy = iPoint8.y;
                    mainInfoBg.posChanged = true;
                    var rpPos33: Float = value7 / mainInfoBg.rawTile.height;
                    @:bypassAccessor mainInfoBg.scaleY = rpPos33;}
                { var value15:Float = mainInfo.y + Std.int(this.get_pixelScale() * 3.0);
                    var rpPos34: Float = value15;
                    mainInfo.posChanged = true;
                    @:bypassAccessor mainInfo.y = rpPos34; }
                if (titleBg != null) {
                    var titleBgScaleY = titleBg.scaleY;
                    if (!titleBg.destroyed && titleBg.lib != null && titleBg.groupName != null && titleBg.frameData != null) {
                        titleBgFrameData = titleBg.frameData;
                        titleBg.rawTile.setPosition(titleBgFrameData.x, titleBgFrameData.y);
                        titleBg.rawTile.setSize(titleBgFrameData.wid, titleBgFrameData.hei);
                        var realX5:Float = titleBgFrameData.realX;
                        var realY9:Float = titleBgFrameData.realY;
                        var realWid10:Float = titleBgFrameData.realWid;
                        var realHei10:Float = titleBgFrameData.realHei;
                        iPoint9 = new h2d.col.IPoint();
                        var rpPivot31 = titleBg.pivot;
                        if (!rpPivot31.isUndefined && !rpPivot31.usingFactor) {
                            @:bypassAccessor iPoint9.x = -Std.int(titleBg.pivot.coordX + realX5);
                            @:bypassAccessor iPoint9.y = -Std.int(titleBg.pivot.coordY + realY9);
                        } else {
                            var rpPivot32 = titleBg.pivot;
                            if (!rpPivot32.isUndefined && rpPivot32.usingFactor) {
                                @:bypassAccessor iPoint9.x = -Std.int(realWid10 * titleBg.pivot.centerFactorX + realX5);
                                @:bypassAccessor iPoint9.y = -Std.int(realHei10 * titleBg.pivot.centerFactorY + realY9);
                            }
                        }
                    } else {
                        var rawTileWidth4:Float = titleBg.rawTile.width;
                        var rawTileHeight8:Float = titleBg.rawTile.height;
                        iPoint9 = new h2d.col.IPoint();
                        var rpPivot33 = titleBg.pivot;
                        if (!rpPivot33.isUndefined && !rpPivot33.usingFactor) {
                            @:bypassAccessor iPoint9.x = -Std.int(titleBg.pivot.coordX);
                            @:bypassAccessor iPoint9.y = -Std.int(titleBg.pivot.coordY);
                        } else {
                            var rpPivot34 = titleBg.pivot;
                            if (!rpPivot34.isUndefined && rpPivot34.usingFactor) {
                                @:bypassAccessor iPoint9.x = -Std.int(rawTileWidth4 * titleBg.pivot.centerFactorX);
                                @:bypassAccessor iPoint9.y = -Std.int(rawTileHeight8 * titleBg.pivot.centerFactorY);
                            }
                        }
                    }
                    titleBg.rawTile.dx = iPoint9.x;
                    titleBg.rawTile.dy = iPoint9.y;
                    titleBg.posChanged = true;
                    var rpPos35: Float = titleBgScaleY + heightDiff / titleBg.rawTile.height;
                    @:bypassAccessor titleBg.scaleY = rpPos35;
                }
            }
            var mainInfoBgScaleY2: Float = mainInfoBg.scaleY;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                mainInfoBgFrameData4 = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData4.x, mainInfoBgFrameData4.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData4.wid, mainInfoBgFrameData4.hei);
                var realX7:Float = mainInfoBgFrameData4.realX;
                var scaleY:Float = mainInfoBgFrameData4.realY;
                var realX6:Float = mainInfoBgFrameData4.realWid;
                var realHei11:Float = mainInfoBgFrameData4.realHei;
                iPoint10 = new h2d.col.IPoint();
                var rpPivot35 = mainInfoBg.pivot;
                if (!rpPivot35.isUndefined && !rpPivot35.usingFactor) {
                    @:bypassAccessor iPoint10.x = -Std.int(mainInfoBg.pivot.coordX + realX7);
                    @:bypassAccessor iPoint10.y = -Std.int(mainInfoBg.pivot.coordY + scaleY);
                } else {
                    var rpPivot36 = mainInfoBg.pivot;
                    if (!rpPivot36.isUndefined && rpPivot36.usingFactor) {
                        @:bypassAccessor iPoint10.x = -Std.int(realX6 * mainInfoBg.pivot.centerFactorX + realX7);
                        @:bypassAccessor iPoint10.y = -Std.int(realHei11 * mainInfoBg.pivot.centerFactorY + scaleY);
                    }
                }
            } else {
                var realX7:Float = mainInfoBg.rawTile.width;
                var scaleY:Float = mainInfoBg.rawTile.height;
                iPoint10 = new h2d.col.IPoint();
                var rpPivot37 = mainInfoBg.pivot;
                if (!rpPivot37.isUndefined && !rpPivot37.usingFactor) {
                    @:bypassAccessor iPoint10.x = -Std.int(mainInfoBg.pivot.coordX);
                    @:bypassAccessor iPoint10.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot38 = mainInfoBg.pivot;
                    if (!rpPivot38.isUndefined && rpPivot38.usingFactor) {
                        @:bypassAccessor iPoint10.x = -Std.int(realX7 * mainInfoBg.pivot.centerFactorX);
                        @:bypassAccessor iPoint10.y = -Std.int(scaleY * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = iPoint10.x;
            mainInfoBg.rawTile.dy = iPoint10.y;
            lastY += mainInfoBgScaleY2 * mainInfoBg.rawTile.height;
        }
        lastY += Std.int(this.get_pixelScale() * 3.0);
        this.scrollableMask = new h2d.Mask(this.wid - Std.int(this.get_pixelScale() * 6.0), Std.int(this.hei - lastY) + Std.int(this.get_pixelScale()), this);
        {     var scrollableMask2: h2d.Mask = this.scrollableMask;
            var value5 = Std.int(this.get_pixelScale() * 3.0);
            var rpPos36: Float = value5;
            scrollableMask2.posChanged = true;
            @:bypassAccessor scrollableMask2.x = rpPos36;
            var rpPos37: Float = lastY;
            scrollableMask2.posChanged = true;
            @:bypassAccessor scrollableMask2.y = rpPos37; }
        this.scrollableContent = new h2d.Layers(this.scrollableMask);
        {     var scrollableContent2: h2d.Layers = this.scrollableContent;
            scrollableContent2.posChanged = true;
            var rpPos38: Float = 0.0;
            @:bypassAccessor scrollableContent2.x = rpPos38;
            scrollableContent2.posChanged = true;
            var rpPos39: Float = 0.0;
            @:bypassAccessor scrollableContent2.y = rpPos39; }
        var lastScrollableY: Float = Std.int(this.get_pixelScale() * 2.0);
        var descInfo: Text = null;
        var ii19: tool.InventItem = this.ii;
        if (ii19._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind26: tool.InventItemKind = ii19.kind;
            switch (kind26) {
                case Weapon(var2818):
                    onlyName85 = var2818;
                    mainTier3 = var2818;
                case Active(var2819):
                    onlyName85 = var2819;
                    mainTier3 = var2819;
                case Talisman(var2820):
                    onlyName85 = var2820;
                    mainTier3 = var2820;
                case BagItem(var2821):
                    onlyName85 = var2821;
                    mainTier3 = var2821;
                case __D_Passive:
                    mainTier3 = null;
                case Consumable(var2823):
                    onlyName85 = var2823;
                    mainTier3 = var2823;
                case PreciousLoot(var2824):
                    onlyName85 = var2824;
                    mainTier3 = var2824;
                case Meta(var2825):
                    onlyName85 = var2825;
                    mainTier3 = var2825;
                case Perk(var2826):
                    onlyName85 = var2826;
                    mainTier3 = var2826;
                case Skin(var2827):
                    onlyName85 = var2827;
                    mainTier3 = var2827;
                case Head(var2828):
                    onlyName85 = var2828;
                    mainTier3 = var2828;
                case Aspect(var2829):
                    onlyName85 = var2829;
                    mainTier3 = var2829;
                case BossRushStatueUnlock(var2830):
                    onlyName85 = var2830;
                    mainTier3 = var2830;
            }
            ii19._itemData = dataItem13.byId.get(mainTier3);
        }
        if (ii19._itemData.group != 7) {
            descInfo = new Text(this.scrollableContent, false, null, Main.ME.options.itemDescTextScale, ImageVerticalAlign.Middle, null);
            {         descInfo.maxWidthWanted = this.wid - Std.int(this.get_pixelScale() * 6.0);
                descInfo.onResize();}
            descInfo.set_textColor(16777215);
            var t = "";
            if (Main.ME.options.synergyFeedback) {
                var dataItem14 = Data.item;
                iiKind = this.ii.kind;
                switch (iiKind) {
                    case Weapon(enumParam3678):
                        mutationName2 = enumParam3678;
                        onlyName85 = enumParam3678;
                    case Active(enumParam3679):
                        mutationName2 = enumParam3679;
                        onlyName85 = enumParam3679;
                    case Talisman(enumParam3680):
                        mutationName2 = enumParam3680;
                        onlyName85 = enumParam3680;
                    case BagItem(enumParam3681):
                        mutationName2 = enumParam3681;
                        onlyName85 = enumParam3681;
                    case __D_Passive:
                        onlyName85 = null;
                    case Consumable(enumParam3682):
                        mutationName2 = enumParam3682;
                        onlyName85 = enumParam3682;
                    case PreciousLoot(enumParam3683):
                        mutationName2 = enumParam3683;
                        onlyName85 = enumParam3683;
                    case Meta(enumParam3684):
                        mutationName2 = enumParam3684;
                        onlyName85 = enumParam3684;
                    case Perk(enumParam3685):
                        mutationName2 = enumParam3685;
                        onlyName85 = enumParam3685;
                    case Skin(enumParam3686):
                        mutationName2 = enumParam3686;
                        onlyName85 = enumParam3686;
                    case Head(enumParam3687):
                        mutationName2 = enumParam3687;
                        onlyName85 = enumParam3687;
                    case Aspect(enumParam3688):
                        mutationName2 = enumParam3688;
                        onlyName85 = enumParam3688;
                    case BossRushStatueUnlock(enumParam3689):
                        mutationName2 = enumParam3689;
                        onlyName85 = enumParam3689;
                }
                var itemData:Rows.ItemRow2=cast dataItem14.byId.get(onlyName85); var tags=(cast itemData.synergy : Array<{ var tag: String; var trigger: Bool; }>); var syIndex=0; while(syIndex<tags.length){var index=syIndex++; var synergy = tags[index];
                    mutationName2 = SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                    t = t + mutationName2;
                }
            }
            onlyName85 = this.ii.getGameplayDesc(null);
            t2 = t + onlyName85;
            mainTier3=descInfo.set_text(t2);
            {         descInfo.posChanged = true;
                var rpPos40: Float = 0.0;
                @:bypassAccessor descInfo.x = rpPos40;
                var rpPos41: Float = lastScrollableY;
                descInfo.posChanged = true;
                @:bypassAccessor descInfo.y = rpPos41; }
            lastScrollableY += Std.int(descInfo.get_textHeight() * descInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
        }
        var affixBg: HSprite=null;
        if (!this.isIngame) {
            var ii20: tool.InventItem = this.ii;
            if (ii20._itemData == null) {
                var dataItem15 = Data.item;
                var kind27 = ii20.kind;
                switch (kind27) {
                    case Weapon(enumParam3690):
                        mainTier3 = enumParam3690;
                    case Active(enumParam3691):
                        mainTier3 = enumParam3691;
                    case Talisman(enumParam3692):
                        mainTier3 = enumParam3692;
                    case BagItem(enumParam3693):
                        mainTier3 = enumParam3693;
                    case __D_Passive:
                        mainTier3 = null;
                    case Consumable(enumParam3694):
                        mainTier3 = enumParam3694;
                    case PreciousLoot(enumParam3695):
                        mainTier3 = enumParam3695;
                    case Meta(enumParam3696):
                        mainTier3 = enumParam3696;
                    case Perk(enumParam3697):
                        mainTier3 = enumParam3697;
                    case Skin(enumParam3698):
                        mainTier3 = enumParam3698;
                    case Head(enumParam3699):
                        mainTier3 = enumParam3699;
                    case Aspect(enumParam3700):
                        mainTier3 = enumParam3700;
                    case BossRushStatueUnlock(enumParam3701):
                        mainTier3 = enumParam3701;
                }
                ii20._itemData = dataItem15.byId.get(mainTier3);
            }
            flag7 = ii20._itemData.group != 7;
        } else {
            flag7 = false;
        }
        if (flag7) {
            var n9: Null<Int> = 0;
            var centerFactorX: Null<Float> = cast 1;
            var centerFactorY: Null<Float> = cast 1;
            var zzSmooth4:Null<Bool>=null;         var scrollableContent3: h2d.Object = this.scrollableContent;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n9 == null) {
                n9 = 0;
            }
            affixBg = new HSprite(Assets.ui, "gradientBot", n9);
            if (scrollableContent3 != null) {
                scrollableContent3.addChild(affixBg);
            }
            var affixBgPivot: SpritePivot = affixBg.pivot;
            affixBgPivot.centerFactorX = cast(centerFactorX, Float);
            affixBgPivot.centerFactorY = cast(centerFactorY, Float);
            affixBgPivot.usingFactor = true;
            affixBgPivot.isUndefined = false;
            if (zzSmooth4 != null) {
                affixBg.smooth = zzSmooth4;
            }
            { var value7 = this.wid;
                if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                    affixBgFrameData = affixBg.frameData;
                    affixBg.rawTile.setPosition(affixBgFrameData.x, affixBgFrameData.y);
                    affixBg.rawTile.setSize(affixBgFrameData.wid, affixBgFrameData.hei);
                    var scaleY:Float = affixBgFrameData.realX;
                    var realX6:Float = affixBgFrameData.realY;
                    var realWid11:Float = affixBgFrameData.realWid;
                    var realHei12:Float = affixBgFrameData.realHei;
                    iPoint11 = new h2d.col.IPoint();
                    var rpPivot39 = affixBg.pivot;
                    if (!rpPivot39.isUndefined && !rpPivot39.usingFactor) {
                        @:bypassAccessor iPoint11.x = -Std.int(affixBg.pivot.coordX + scaleY);
                        @:bypassAccessor iPoint11.y = -Std.int(affixBg.pivot.coordY + realX6);
                    } else {
                        var rpPivot40 = affixBg.pivot;
                        if (!rpPivot40.isUndefined && rpPivot40.usingFactor) {
                            @:bypassAccessor iPoint11.x = -Std.int(realWid11 * affixBg.pivot.centerFactorX + scaleY);
                            @:bypassAccessor iPoint11.y = -Std.int(realHei12 * affixBg.pivot.centerFactorY + realX6);
                        }
                    }
                } else {
                    var scaleY:Float = affixBg.rawTile.width;
                    var realX6:Float = affixBg.rawTile.height;
                    iPoint11 = new h2d.col.IPoint();
                    var rpPivot41 = affixBg.pivot;
                    if (!rpPivot41.isUndefined && !rpPivot41.usingFactor) {
                        @:bypassAccessor iPoint11.x = -Std.int(affixBg.pivot.coordX);
                        @:bypassAccessor iPoint11.y = -Std.int(affixBg.pivot.coordY);
                    } else {
                        var rpPivot42 = affixBg.pivot;
                        if (!rpPivot42.isUndefined && rpPivot42.usingFactor) {
                            @:bypassAccessor iPoint11.x = -Std.int(scaleY * affixBg.pivot.centerFactorX);
                            @:bypassAccessor iPoint11.y = -Std.int(realX6 * affixBg.pivot.centerFactorY);
                        }
                    }
                }
                affixBg.rawTile.dx = iPoint11.x;
                affixBg.rawTile.dy = iPoint11.y;
                affixBg.posChanged = true;
                var rpPos42: Float = value7 / affixBg.rawTile.width;
                @:bypassAccessor affixBg.scaleX = rpPos42; }
            { var value7 = Std.int(this.get_pixelScale() * 56.0);
                if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                    affixBgFrameData2 = affixBg.frameData;
                    affixBg.rawTile.setPosition(affixBgFrameData2.x, affixBgFrameData2.y);
                    affixBg.rawTile.setSize(affixBgFrameData2.wid, affixBgFrameData2.hei);
                    var realX6:Float = affixBgFrameData2.realX;
                    var realY10:Float = affixBgFrameData2.realY;
                    var realWid12:Float = affixBgFrameData2.realWid;
                    var realHei13:Float = affixBgFrameData2.realHei;
                    iPoint12 = new h2d.col.IPoint();
                    var rpPivot43 = affixBg.pivot;
                    if (!rpPivot43.isUndefined && !rpPivot43.usingFactor) {
                        @:bypassAccessor iPoint12.x = -Std.int(affixBg.pivot.coordX + realX6);
                        @:bypassAccessor iPoint12.y = -Std.int(affixBg.pivot.coordY + realY10);
                    } else {
                        var rpPivot44 = affixBg.pivot;
                        if (!rpPivot44.isUndefined && rpPivot44.usingFactor) {
                            @:bypassAccessor iPoint12.x = -Std.int(realWid12 * affixBg.pivot.centerFactorX + realX6);
                            @:bypassAccessor iPoint12.y = -Std.int(realHei13 * affixBg.pivot.centerFactorY + realY10);
                        }
                    }
                } else {
                    var realX6:Float = affixBg.rawTile.width;
                    var rawTileHeight9:Float = affixBg.rawTile.height;
                    iPoint12 = new h2d.col.IPoint();
                    var rpPivot45 = affixBg.pivot;
                    if (!rpPivot45.isUndefined && !rpPivot45.usingFactor) {
                        @:bypassAccessor iPoint12.x = -Std.int(affixBg.pivot.coordX);
                        @:bypassAccessor iPoint12.y = -Std.int(affixBg.pivot.coordY);
                    } else {
                        var rpPivot46 = affixBg.pivot;
                        if (!rpPivot46.isUndefined && rpPivot46.usingFactor) {
                            @:bypassAccessor iPoint12.x = -Std.int(realX6 * affixBg.pivot.centerFactorX);
                            @:bypassAccessor iPoint12.y = -Std.int(rawTileHeight9 * affixBg.pivot.centerFactorY);
                        }
                    }
                }
                affixBg.rawTile.dx = iPoint12.x;
                affixBg.rawTile.dy = iPoint12.y;
                affixBg.posChanged = true;
                var rpPos43: Float = value7 / affixBg.rawTile.height;
                @:bypassAccessor affixBg.scaleY = rpPos43; }
            affixBg.alpha = 0.08;
            { var value7 = this.wid;
                var pixelScale2: Int = Std.int(this.get_pixelScale()); var pos44:Float=value7-pixelScale2;
                var value34: Float = lastScrollableY + this.hei - Std.int(this.get_pixelScale());
                var rpPos44: Float = pos44;
                affixBg.posChanged = true;
                @:bypassAccessor affixBg.x = rpPos44;
                var rpPos45: Float = value34;
                affixBg.posChanged = true;
                @:bypassAccessor affixBg.y = rpPos45; }
            this.colorize(affixBg, 15514148, 12566463, 11714781);
        }
        var list: Array<String> = ([] : Array<String>);
        for (affixe in this.ii.affixes) {
            var dataAffix = Data.affix;
            if ((cast dataAffix.byId.get(affixe) : Rows.AffixRow).group != 0 && (cast Data.affix.byId.get(affixe) : Rows.AffixRow).desc != null) {
                list.push(affixe);
            }
        }
        var a: Array<String> = list;
        if (a.length > 0 || this.ii.hasTag("NoAmmoPerk") || this.ii.hasTag("DualWeaponBase") || this.ii.hasTag("DualWeaponOffhand")) {
            if (descInfo != null) {
                var zzSmooth5: Null<Bool> = null;             scrollableContent4 = this.scrollableContent;
                line = new HSprite(Assets.ui, "walterWhite",0);
                if (scrollableContent4 != null) {
                    scrollableContent4.addChild(line);
                }
                linePivot = line.pivot;
                linePivot.centerFactorX = 0.0;
                linePivot.centerFactorY = 0.0;
                linePivot.usingFactor = true;
                linePivot.isUndefined = false;
                if (zzSmooth5 != null) {
                    line.smooth = zzSmooth5;
                }
                { var wid3 = this.wid;
                    var value16 = Std.int(this.get_pixelScale() * 6.0);
                    var rpPos46: Float = wid3 - value16;
                    line.posChanged = true;
                    @:bypassAccessor line.scaleX = rpPos46; }
                {             var scaleY = this.get_pixelScale();
                    var rpPos47: Float = scaleY;
                    line.posChanged = true;
                    @:bypassAccessor line.scaleY = rpPos47; }
                line.alpha = 0.2;
                {             line.posChanged = true;
                    var rpPos48: Float = 0.0;
                    @:bypassAccessor line.x = rpPos48;
                    var rpPos49: Float = lastScrollableY;
                    line.posChanged = true;
                    @:bypassAccessor line.y = rpPos49; }
                lastScrollableY += Std.int(this.get_pixelScale() * 3.0) + line.scaleY;
            }
            if (this.ii.hasTag("NoAmmoPerk")) {
                affixInfo = new Text(this.scrollableContent, false, null, Main.ME.options.itemDescTextScale, ImageVerticalAlign.Middle, null);
                affixInfo.set_textColor(cast(Text.COLORS.get("AF"), Int));
                {             affixInfo.maxWidthWanted = this.wid - Std.int(this.get_pixelScale() * 6.0);
                    affixInfo.onResize();}
                {             affixInfo.posChanged = true;
                    var rpPos50: Float = 0.0;
                    @:bypassAccessor affixInfo.x = rpPos50;
                    var rpPos51: Float = lastScrollableY;
                    affixInfo.posChanged = true;
                    @:bypassAccessor affixInfo.y = rpPos51; }
                var t = "";
                fromItem = tool.InventItem.fromItem("P_Ammo", null);
                var rpShortName = false;
                var kind28 = fromItem.kind;
                switch (kind28) {
                    case Weapon(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);
                        if (fromItem.hasLevels()) {
                            mutationName2 = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            mutationName2 = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(mutationName2);
                    case Active(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case Talisman(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case BagItem(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case __D_Passive:
                        mutationName2 = "";
                    case Consumable(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case PreciousLoot(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case Meta(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case Perk(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case Skin(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case Head(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case Aspect(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                    case BossRushStatueUnlock(_):
                        var onlyName85 = fromItem.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        mutationName2 = (onlyName85 : LocaleString).add(suffixText);
                }
                var onlyName85 = (t.length > 0 ? "\n" : "") + Lang.t.get("Ne profite pas de la mutation {::m::@CL}.",{ _m: mutationName2 });
                t2 = t + onlyName85;
                mainTier3 = affixInfo.set_text(t2);
                lastScrollableY += Std.int(affixInfo.get_textHeight() * affixInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
            }
            var isLegendaryAffix: ((String) -> Bool) = function(k: String): Bool {
                var enumParam2: String;
                if (!this.ii.hasAffix("Legendary")) {
                    return false;
                }
                var arg0Ii: tool.InventItem = this.ii;
                if (arg0Ii._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = arg0Ii.kind;
                    switch (kind2) {
                        case Weapon(enumParam43):
                            enumParam2 = enumParam43;
                        case Active(enumParam44):
                            enumParam2 = enumParam44;
                        case Talisman(enumParam45):
                            enumParam2 = enumParam45;
                        case BagItem(enumParam46):
                            enumParam2 = enumParam46;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam47):
                            enumParam2 = enumParam47;
                        case PreciousLoot(enumParam48):
                            enumParam2 = enumParam48;
                        case Meta(enumParam49):
                            enumParam2 = enumParam49;
                        case Perk(enumParam50):
                            enumParam2 = enumParam50;
                        case Skin(enumParam51):
                            enumParam2 = enumParam51;
                        case Head(enumParam52):
                            enumParam2 = enumParam52;
                        case Aspect(enumParam53):
                            enumParam2 = enumParam53;
                        case BossRushStatueUnlock(enumParam54):
                            enumParam2 = enumParam54;
                    }
                    arg0Ii._itemData = dataItem.byId.get(enumParam2);
                }
                var legendAffixes: Array<{var affix:String;}> = arg0Ii._itemData.legendAffixes;
                if (legendAffixes == null) {
                    return false;
                }
                var legendList=legendAffixes;var ai=0;while(ai<legendList.length){var affix=legendList[ai++];
                    if (k == affix.affix) {
                        return true;
                    }
                }
                return false;
            };
            var affixPriorityCompare: ((String, String) -> Int) = function(a: String, b: String): Int {
                var bSortPrio: Int;
                var aSortPrio: Int = (isLegendaryAffix(a) ? 999 : (cast Data.affix.byId.get(a) : Rows.AffixRow).sortPriority);
                var bSortPrio:Int = isLegendaryAffix(b) ? 999 : (cast Data.affix.byId.get(b) : Rows.AffixRow).sortPriority;
                return -Reflect.compare(aSortPrio, bSortPrio);
            };
            var affixPriorityCompare2: ((String, String) -> Int) = (a, b) -> affixPriorityCompare(a, b);
            list.sort(affixPriorityCompare2);
            for (k in a) {
                var isLegendaryAffix = isLegendaryAffix(k);
                var affixInfo = new Text(this.scrollableContent,false,null,Main.ME.options.itemDescTextScale,ImageVerticalAlign.Middle,null);
                affixInfo.set_textColor(cast((Text.COLORS.get(isLegendaryAffix?"LE":"AF"):Dynamic),Int));
                {             var wid4 = this.wid;
                    var pixelScale3 = this.get_pixelScale();
                    affixInfo.maxWidthWanted = wid4 - Std.int(pixelScale3 * 6.0); }
                affixInfo.onResize();
                {             affixInfo.posChanged = true;
                    var rpPos52: Float = 0.0;
                    @:bypassAccessor affixInfo.x = rpPos52;
                    var rpPos53: Float = lastScrollableY;
                    affixInfo.posChanged = true;
                    @:bypassAccessor affixInfo.y = rpPos53; }
                var t = "";
                var hasSynergyIcon = false;
                if (Main.ME.options.synergyFeedback) {
                    var dataAffix2 = Data.affix;
                    get6 = dataAffix2.byId.get(k);
                    get11 = get6;
                    var tags = get11.synergy; var syIndex=0; while(syIndex<tags.length){var index=syIndex++; var synergy = tags[index];
                        var mutationName2 = SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                        onlyName85 = t + mutationName2;
                        t = onlyName85;
                        hasSynergyIcon = true;
                    }
                }
                var icon:String; if (isLegendaryAffix) {
                    icon="{iconAffectLegendary@img}";
                } else {
                    var dataAffix3 = Data.affix;
                    get7 = dataAffix3.byId.get(k);
                    get12 = get7;
                    commonPropsIsBadAffix = get12.commonProps.isBadAffix;
                    if (cast(commonPropsIsBadAffix, Bool)) {
                        icon="{iconNegativeAffix@img}";
                    } else {
                        var dataAffix4 = Data.affix;
                        get8 = dataAffix4.byId.get(k);
                        onlyName85 = (cast get8 : Rows.AffixRow).id;
                        if (onlyName85 == "QuadDamage") {
                            icon="{iconAffectQuad@img}";
                        } else {
                            var dataAffix5 = Data.affix;
                            get9 = dataAffix5.byId.get(k);
                            onlyName85 = (cast get9 : Rows.AffixRow).id;
                            if (onlyName85 == "DoubleDamage") {
                                icon="{iconAffectDouble@img}";
                            } else {
                                var dataAffix6 = Data.affix;
                                get10 = dataAffix6.byId.get(k);
                                if ((cast get10 : Rows.AffixRow).id == "Leech") {
                                    icon="{iconAffectLeech@img}";
                                } else {
                                    var dataAffix7 = Data.affix;
                                    if ((cast dataAffix7.byId.get(k) : Rows.AffixRow).group == 3) { icon="{iconRare@img}"; } else if(hasSynergyIcon) { icon=""; } else { icon="{iconAffix@img}"; }
                                }
                            }
                        }
                    }
                }
                var t2=t+icon;
                var affixDesc = this.ii.getAffixDesc(k);
                t2 = t2 + affixDesc;
                affixInfo.set_text(t2);
                var textHeight:Float = affixInfo.get_textHeight();
                lastScrollableY += Std.int(textHeight * affixInfo.scaleY);
            }
            lastScrollableY += Std.int(this.get_pixelScale() * 3.0);
        }
        this.scrollableContentHeight = lastScrollableY;
        if (this.isIngame) {
            var scrollableContentHeight: Float = this.scrollableContentHeight;
            if (scrollableContentHeight > 0.0) {
                var value17 = Std.int(scrollableContentHeight + 0.5);
                value18 = (value17 < scrollableContentHeight ? value17 + 1 : value17);
            } else {
                if (scrollableContentHeight < 0.0) {
                    var value19 = Std.int(scrollableContentHeight - 0.5);
                    value18 = (value19 < scrollableContentHeight ? value19 + 1 : value19);
                } else {
                    value18 = 0;
                }
            }
            this.scrollableMask.height = value18;
        } else {
            if (this.scrollableMask == null) {
                flag9 = false;
            } else {
                flag9 = this.scrollableContentHeight > this.scrollableMask.height;
            }
            if (flag9) {
                clScroll = new ControlLabel([10, 12, 26, 27], Lang.t.untranslated(""), null, null, null, null);
                var value20:Float = this.wid - clScroll.get_outerWidth() >> 1;
                var hei2 = this.hei;
                var outerHeight = clScroll.get_outerHeight(); var pos55:Float=hei2-outerHeight;
                var rpPos54: Float = value20;
                clScroll.posChanged = true;
                @:bypassAccessor clScroll.x = rpPos54;
                var rpPos55: Float = pos55;
                clScroll.posChanged = true;
                @:bypassAccessor clScroll.y = rpPos55;
                super.addChild(clScroll);
                scrollableMask3 = this.scrollableMask;
                scrollableMask3.height -= clScroll.get_outerHeight();
            }
        }
        lastY += Std.int(this.get_pixelScale() * 3.0) + this.scrollableMask.height;
        if (this.isIngame) {
            var flowButton: h2d.Flow = new h2d.Flow(null);
            flowButton.set_isVertical(true);
            flowButton.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flowButton.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            flowButton.set_paddingTop(Std.int(this.get_pixelScale() * 3.0));
            super.addChild(flowButton);
            flowButton.addChild(new ControlLabel([6],this.buyValue!=null ? Lang.t.get("Acheter",null) : Lang.t.get("Prendre",null),false,null,false,null));
            var valid: Bool = true;
            if (this.sellValue != null) {
                clSell = new ControlLabel([6], Lang.t.get("Recycler ({::v::@GO}{iconCoin@img})",{ _v: this.sellValue }), true, null, false, null);
                flowButton.addChild(clSell);
            }
            flowButton.reflow();
            {         flowButton.posChanged = true;
                var rpPos56: Float = 0.0;
                @:bypassAccessor flowButton.x = rpPos56;
                var rpPos57: Float = lastY;
                flowButton.posChanged = true;
                @:bypassAccessor flowButton.y = rpPos57; }
            if (flowButton.get_outerWidth() >= this.wid) {
                valid = false;
            } else {
                n3 = this.wid - flowButton.get_outerWidth() >> 1;
                var rpPos58: Float = n3;
                flowButton.posChanged = true;
                @:bypassAccessor flowButton.x = rpPos58;
            }
            this.hei = Std.int(flowButton.y + flowButton.get_outerHeight() + Std.int(this.get_pixelScale() * 2.0));
            if (this.ii.hasAffix("Legendary")) {
                n4 = Std.int(this.get_pixelScale() * 112.0);
                hei3 = this.hei;
                hei = hei3 < n4 ? n4 : hei3;
                this.hei = hei;
            }
            this.box.onResize(this.wid, this.hei);
            outlineBox.onResize(this.wid, this.hei);
            if (!valid) {
                pprocess = this.pprocess;
                var wid5:Float=this.wid;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    customStageWidth = hxd.Window.getInstance().get_width();
                }
                var limit:Float=customStageWidth*0.4; flag10=wid5<limit;
            } else {
                flag10 = false;
            }
            if (flag10) {
                this.onResize(this.wid + Std.int(this.get_pixelScale() * 20.0));
            }
        }
    }

    public function setWeaponMainInfo(mainInfo: Text): Void {
        var inlineL113: String;
        var str: String;
        var baseDps: Int;
        var critDps: Int;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var ii7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData: Rows.ItemRow2;
        var inlineL113_2: String;
        var inlineL113_3: String;
        var str2: String;
        var str3: String;
        var ii8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var props: Rows.ItemRowProps;
        var str4: String;
        var langT: GetText;
        var ii2: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var str5: String;
        var str6: String;
        var ii9: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var itemData2: Rows.ItemRow2;
        var flag: Bool;
        var inlineL113_4: String;
        var inlineL113_5: String;
        var t: String = "";
        var getScaledValue: ((Dynamic, Int) -> Int) = function(_value: Dynamic, _tier: Int): Int {
        var typeof: Type.ValueType;
        var str7: String;
        var str: Array<Float>;
        var str8: Float;
        var value: Float;
        var seed: Float;
        var value2: Float;
        var value3: Float;
        var str9: Float;
        var str10: Float;
        var seed2: Float;
        var v: Float = 0.0;
        if (this.ii.hasTag("NoTierScaling")) {
            var rand: libs.Rand = null;
            var flag2: Bool = false;
            if (_value == null) {
                v = 0.0;
            } else {
                var typeof: Type.ValueType;
                typeof = Type.typeof(_value);
                switch (typeof) {
                    case TInt, TFloat:
                        v = cast(_value, Float);
                    case TBool:
                        v = (cast(_value, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var str: Array<Float>;
                        str = _value;
                        if (str.length == 1) {
                            if (flag2 || Cdb.NO_RANDOM) {
                                v = str[0];
                            } else {
                                var str8: Float = str[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = str8 * value;
                                v = (Type.typeof(str[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (flag2) {
                                v = (str[0] + str[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var str9: Float = str[0];
                                    var str11: Float = str[1];
                                    v = str9 + Math.random() * (str11 - str9);
                                } else {
                                    var str10: Float = str[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    v = str10 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (str[1] - str10);
                                }
                            }
                        }
                    case TClass(String):
                        v = cast(Std.parseInt("0x" + (_value == null ? null : Std.string(_value)).substr(1, 999)), Int);
                    default:
                        v = 0.0;
                }
            }
        } else {
            v = Const.scaleHeroValueToTier(_value, _tier);
        }
        return Std.int((v > 0.0 ? v + 0.5 : (v < 0.0 ? v - 0.5 : 0.0)));
    };
        var tier: Int = (pr.Game.ME == null ? tool.InventItem.DEFAULT_TIER_IF_NULL : pr.Game.ME.hero.getRelevantTierFor(this.ii));
        var ii3: tool.InventItem = this.ii;
        if (ii3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = ii3.kind;
            switch (kind2) {
                case Weapon(var17):
                    inlineL113 = var17;
                    str = var17;
                case Active(var57):
                    inlineL113 = var57;
                    str = var57;
                case Talisman(var58):
                    inlineL113 = var58;
                    str = var58;
                case BagItem(var59):
                    inlineL113 = var59;
                    str = var59;
                case __D_Passive:
                    str = null;
                case Consumable(var61):
                    inlineL113 = var61;
                    str = var61;
                case PreciousLoot(var62):
                    inlineL113 = var62;
                    str = var62;
                case Meta(var63):
                    inlineL113 = var63;
                    str = var63;
                case Perk(var64):
                    inlineL113 = var64;
                    str = var64;
                case Skin(var65):
                    inlineL113 = var65;
                    str = var65;
                case Head(value2):
                    inlineL113 = value2;
                    str = value2;
                case Aspect(var67):
                    inlineL113 = var67;
                    str = var67;
                case BossRushStatueUnlock(var68):
                    inlineL113 = var68;
                    str = var68;
            }
            ii3._itemData = dataItem.byId.get(str);
        }
        var itemData3: Rows.ItemRow2 = (cast ii3._itemData);
        if (itemData3.group != 4 && itemData3.group != 5 && itemData3.group != 6) {
            baseDps = 0;
        } else {
            baseDps = getScaledValue(this.ii.getBaseWeaponDPS(null), tier);
        }
        var ii4: tool.InventItem = this.ii;
        if (ii4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = ii4.kind;
            switch (kind3) {
                case Weapon(var83):
                    inlineL113 = var83;
                    str = var83;
                case Active(var84):
                    inlineL113 = var84;
                    str = var84;
                case Talisman(var85):
                    inlineL113 = var85;
                    str = var85;
                case BagItem(var86):
                    inlineL113 = var86;
                    str = var86;
                case __D_Passive:
                    str = null;
                case Consumable(var88):
                    inlineL113 = var88;
                    str = var88;
                case PreciousLoot(var89):
                    inlineL113 = var89;
                    str = var89;
                case Meta(var90):
                    inlineL113 = var90;
                    str = var90;
                case Perk(var91):
                    inlineL113 = var91;
                    str = var91;
                case Skin(var92):
                    inlineL113 = var92;
                    str = var92;
                case Head(var93):
                    inlineL113 = var93;
                    str = var93;
                case Aspect(var94):
                    inlineL113 = var94;
                    str = var94;
                case BossRushStatueUnlock(var95):
                    inlineL113 = var95;
                    str = var95;
            }
            ii4._itemData = dataItem2.byId.get(str);
        }
        var itemData4: Rows.ItemRow2 = (cast ii4._itemData);
        if (itemData4.group != 4 && itemData4.group != 5 && itemData4.group != 6) {
            critDps = 0;
        } else {
            critDps = getScaledValue(this.ii.getBaseWeaponDPS(true), tier);
        }
        var ii5: tool.InventItem = this.ii;
        if (ii5._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = ii5.kind;
            switch (kind4) {
                case Weapon(str10):
                    inlineL113 = str10;
                    str = str10;
                case Active(var114):
                    inlineL113 = var114;
                    str = var114;
                case Talisman(var115):
                    inlineL113 = var115;
                    str = var115;
                case BagItem(var116):
                    inlineL113 = var116;
                    str = var116;
                case __D_Passive:
                    str = null;
                case Consumable(var118):
                    inlineL113 = var118;
                    str = var118;
                case PreciousLoot(var119):
                    inlineL113 = var119;
                    str = var119;
                case Meta(var120):
                    inlineL113 = var120;
                    str = var120;
                case Perk(seed2):
                    inlineL113 = seed2;
                    str = seed2;
                case Skin(var122):
                    inlineL113 = var122;
                    str = var122;
                case Head(var123):
                    inlineL113 = var123;
                    str = var123;
                case Aspect(var124):
                    inlineL113 = var124;
                    str = var124;
                case BossRushStatueUnlock(var125):
                    inlineL113 = var125;
                    str = var125;
            }
            ii5._itemData = dataItem3.byId.get(str);
        }
        var itemData5: Rows.ItemRow2 = (cast ii5._itemData);
        if (itemData5.group != 4 && itemData5.group != 5 && itemData5.group != 6 || !ii5.hasTag("Shield")) {
            var ii6: tool.InventItem = this.ii;
            if (ii6._itemData == null) {
                dataItem4 = Data.item;
                kind5 = ii6.kind;
                switch (kind5) {
                    case Weapon(var177):
                        inlineL113 = var177;
                        str = var177;
                    case Active(var178):
                        inlineL113 = var178;
                        str = var178;
                    case Talisman(var179):
                        inlineL113 = var179;
                        str = var179;
                    case BagItem(var180):
                        inlineL113 = var180;
                        str = var180;
                    case __D_Passive:
                        str = null;
                    case Consumable(var182):
                        inlineL113 = var182;
                        str = var182;
                    case PreciousLoot(var183):
                        inlineL113 = var183;
                        str = var183;
                    case Meta(var184):
                        inlineL113 = var184;
                        str = var184;
                    case Perk(var185):
                        inlineL113 = var185;
                        str = var185;
                    case Skin(var186):
                        inlineL113 = var186;
                        str = var186;
                    case Head(var187):
                        inlineL113 = var187;
                        str = var187;
                    case Aspect(var188):
                        inlineL113 = var188;
                        str = var188;
                    case BossRushStatueUnlock(var189):
                        inlineL113 = var189;
                        str = var189;
                }
                ii6._itemData = dataItem4.byId.get(str);
            }
            var itemData6: Rows.ItemRow2 = (cast ii6._itemData);
            if (itemData6.group != 4 && itemData6.group != 5 && itemData6.group != 6 || baseDps <= 0) {
                ii7 = this.ii;
                if (ii7._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = ii7.kind;
                    switch (kind6) {
                        case Weapon(var231):
                            inlineL113 = var231;
                            str = var231;
                        case Active(var232):
                            inlineL113 = var232;
                            str = var232;
                        case Talisman(var233):
                            inlineL113 = var233;
                            str = var233;
                        case BagItem(var234):
                            inlineL113 = var234;
                            str = var234;
                        case __D_Passive:
                            str = null;
                        case Consumable(var236):
                            inlineL113 = var236;
                            str = var236;
                        case PreciousLoot(var237):
                            inlineL113 = var237;
                            str = var237;
                        case Meta(var238):
                            inlineL113 = var238;
                            str = var238;
                        case Perk(var239):
                            inlineL113 = var239;
                            str = var239;
                        case Skin(var240):
                            inlineL113 = var240;
                            str = var240;
                        case Head(var241):
                            inlineL113 = var241;
                            str = var241;
                        case Aspect(var242):
                            inlineL113 = var242;
                            str = var242;
                        case BossRushStatueUnlock(var243):
                            inlineL113 = var243;
                            str = var243;
                    }
                    ii7._itemData = dataItem5.byId.get(str);
                }
                itemData = (cast ii7._itemData);
                if (itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3) {
                    if (this.ii.hasTag("NoUse")) {
                        inlineL113_2 = Lang.t.get("Aucune utilisation",null);
                    } else {
                        inlineL113_2 = "";
                    }
                    t = t + inlineL113_2;
                    if (this.ii.activeHasDamage()) {
                        inlineL113_3 = Lang.t.get("Inflige ::d:: dégâts",{ _d: getScaledValue(this.ii.getBaseActiveDamage(), tier) });
                    } else {
                        inlineL113_3 = "";
                    }
                    t = t + inlineL113_3;
                    if (this.ii.activeHasDPS()) {
                        str2 = (t.length > 0 ? " - " : "");
                        inlineL113 = Lang.t.get("::d:: DPS",{ _d: getScaledValue(this.ii.getBaseActiveDPS(), tier) });
                        str3 = str2 + inlineL113;
                    } else {
                        str3 = "";
                    }
                    t = t + str3;
                    ii8 = this.ii;
                    if (ii8._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = ii8.kind;
                        switch (kind7) {
                            case Weapon(var294):
                                inlineL113 = var294;
                                str3 = var294;
                            case Active(var295):
                                inlineL113 = var295;
                                str3 = var295;
                            case Talisman(var296):
                                inlineL113 = var296;
                                str3 = var296;
                            case BagItem(var297):
                                inlineL113 = var297;
                                str3 = var297;
                            case __D_Passive:
                                str3 = null;
                            case Consumable(var299):
                                inlineL113 = var299;
                                str3 = var299;
                            case PreciousLoot(var300):
                                inlineL113 = var300;
                                str3 = var300;
                            case Meta(var301):
                                inlineL113 = var301;
                                str3 = var301;
                            case Perk(var302):
                                inlineL113 = var302;
                                str3 = var302;
                            case Skin(var303):
                                inlineL113 = var303;
                                str3 = var303;
                            case Head(var304):
                                inlineL113 = var304;
                                str3 = var304;
                            case Aspect(var305):
                                inlineL113 = var305;
                                str3 = var305;
                            case BossRushStatueUnlock(var306):
                                inlineL113 = var306;
                                str3 = var306;
                        }
                        ii8._itemData = dataItem6.byId.get(str3);
                    }
                    props = ii8._itemData.props;
                    if (props.duration != null) {
                        str4 = (t.length > 0 ? " " : "");
                        langT = Lang.t;
                        ii2 = this.ii;
                        if (ii2._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = ii2.kind;
                            switch (kind8) {
                                case Weapon(enumParam440):
                                    inlineL113 = enumParam440;
                                case Active(enumParam441):
                                    inlineL113 = enumParam441;
                                case Talisman(enumParam442):
                                    inlineL113 = enumParam442;
                                case BagItem(enumParam443):
                                    inlineL113 = enumParam443;
                                case __D_Passive:
                                    inlineL113 = null;
                                case Consumable(enumParam444):
                                    inlineL113 = enumParam444;
                                case PreciousLoot(enumParam445):
                                    inlineL113 = enumParam445;
                                case Meta(enumParam446):
                                    inlineL113 = enumParam446;
                                case Perk(enumParam447):
                                    inlineL113 = enumParam447;
                                case Skin(enumParam448):
                                    inlineL113 = enumParam448;
                                case Head(enumParam449):
                                    inlineL113 = enumParam449;
                                case Aspect(enumParam450):
                                    inlineL113 = enumParam450;
                                case BossRushStatueUnlock(enumParam451):
                                    inlineL113 = enumParam451;
                            }
                            ii2._itemData = dataItem7.byId.get(inlineL113);
                        }
                        str5 = str4 + langT.get("(::duration:: sec)",{ _duration: ii2._itemData.props.duration });
                    } else {
                        str5 = "";
                    }
                    str6 = str5;
                    t = t + str5;
                    if (!this.ii.activeHasDamage() && !this.ii.activeHasDPS()) {
                        ii9 = this.ii;
                        if (ii9._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = ii9.kind;
                            switch (kind9) {
                                case Weapon(enumParam452):
                                    str6 = enumParam452;
                                case Active(enumParam453):
                                    str6 = enumParam453;
                                case Talisman(enumParam454):
                                    str6 = enumParam454;
                                case BagItem(enumParam455):
                                    str6 = enumParam455;
                                case __D_Passive:
                                    str6 = null;
                                case Consumable(enumParam456):
                                    str6 = enumParam456;
                                case PreciousLoot(enumParam457):
                                    str6 = enumParam457;
                                case Meta(enumParam458):
                                    str6 = enumParam458;
                                case Perk(enumParam459):
                                    str6 = enumParam459;
                                case Skin(enumParam460):
                                    str6 = enumParam460;
                                case Head(enumParam461):
                                    str6 = enumParam461;
                                case Aspect(enumParam462):
                                    str6 = enumParam462;
                                case BossRushStatueUnlock(enumParam463):
                                    str6 = enumParam463;
                            }
                            ii9._itemData = dataItem8.byId.get(str6);
                        }
                        itemData2 = (cast ii9._itemData);
                        flag = (itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3) && (ii9.hasTag("Pet") || ii9.hasTag("PetBuff"));
                    } else {
                        flag = false;
                    }
                    if (flag && t == "") {
                        if (this.ii.getPetBaseActiveDPS() > 0.0) {
                            inlineL113_4 = Lang.t.get("::d:: DPS",{ _d: getScaledValue(this.ii.getPetBaseActiveDPS(), tier) });
                        } else {
                            inlineL113_4 = "";
                        }
                        t = t + inlineL113_4;
                    }
                }
            } else {
                if (!this.ii.hasTag("NoCritical") && !this.ii.hasTag("CritSameAsNormalInUI")) {
                    if (this.ii.hasTag("AlwaysCritical")) {
                        t = t + Lang.t.get("{::crit::@CC} DPS",{ _crit: critDps });
                    } else {
                        t = t + Lang.t.get("::val:: ({::crit::@CC}) DPS",{ _val: baseDps, _crit: critDps });
                    }
                } else {
                    t = t + Lang.t.get("::d:: DPS",{ _d: baseDps });
                }
            }
        } else {
            var base: Int = getScaledValue(this.ii.getBaseShieldDamage(false), tier);
            var crit: Int = getScaledValue(this.ii.getBaseShieldDamage(true), tier);
            var add: String = (Lang.t.get("Absorbe ::v::% dégâts",{ _v: this.ii.getShieldAbsorb() * 100.0 }) : LocaleString).add(" - ");
            if (this.ii.hasTag("NoCritical")) {
                inlineL113_5 = Lang.t.get("Inflige ::d:: dégâts",{ _d: base });
            } else {
                inlineL113_5 = Lang.t.get("::d:: ({::crit::@CC}) dégâts",{ _d: base, _crit: crit });
            }
            t = t + (add : LocaleString).add(inlineL113_5);
            var item: String = this.ii.getWeaponData().item;
            if (item == "AlucardShield") {
                t = t + (" - " : LocaleString).add(Lang.t.get("::val:: ({::crit::@CC}) DPS",{ _val: baseDps, _crit: critDps }));
            }
        }
        if (this.ii.getDamageBonus() > 0.0) {
            var str12: String = (t.length > 0 ? "\n" : "");
            t = t + str12 + Lang.t.get("Dégâts +::n::%",{ _n: Std.int(this.ii.getDamageBonus() * 100.0) });
        }
        if (this.ii.getDamageReduction() > 0.0) {
            var str13: String = (t.length > 0 ? "\n" : "");
            t = t + str13 + Lang.t.get("Dégâts subis -::n::%",{ _n: Std.int(this.ii.getDamageReduction() * 100.0) });
        }
        mainInfo.set_text(t);
    }

    public function colorize(spr: HSprite, colLegend: Int, defCol: Int, colorless: Int): Void {
        if (this.ii.hasAffix("Legendary")) {
            var sprColor: h3d.Vector = spr.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | colLegend;
            sprColor.x = (n >> 16 & 255) / 255.0;
            sprColor.y = (n >> 8 & 255) / 255.0;
            sprColor.z = (n & 255) / 255.0;
            sprColor.w = (n >>> 24) / 255.0;
        } else {
            if (this.ii.hasAffix("Colorless")) {
                var sprColor2: h3d.Vector;
                sprColor2 = spr.color;
                var value2: Null<Float>;
                value2 = 1.0;
                if (value2 == null) {
                    value2 = 1.0;
                }
                var n2: Int;
                n2 = Std.int(cast(value2, Float) * 255.0) << 24 | colorless;
                sprColor2.x = (n2 >> 16 & 255) / 255.0;
                sprColor2.y = (n2 >> 8 & 255) / 255.0;
                sprColor2.z = (n2 & 255) / 255.0;
                sprColor2.w = (n2 >>> 24) / 255.0;
            } else {
                if (this.mainTier != null) {
                    var tierColor: Int;
                    tierColor = Main.ME.options.getTierColor(this.mainTier);
                    var sprColor3: h3d.Vector;
                    sprColor3 = spr.color;
                    var value3: Null<Float>;
                    value3 = 1.0;
                    if (value3 == null) {
                        value3 = 1.0;
                    }
                    var n3: Int;
                    n3 = Std.int(cast(value3, Float) * 255.0) << 24 | tierColor;
                    sprColor3.x = (n3 >> 16 & 255) / 255.0;
                    sprColor3.y = (n3 >> 8 & 255) / 255.0;
                    sprColor3.z = (n3 & 255) / 255.0;
                    sprColor3.w = (n3 >>> 24) / 255.0;
                } else {
                    var sprColor4: h3d.Vector;
                    sprColor4 = spr.color;
                    var value4: Null<Float>;
                    value4 = 1.0;
                    if (value4 == null) {
                        value4 = 1.0;
                    }
                    var n4: Int;
                    n4 = Std.int(cast(value4, Float) * 255.0) << 24 | defCol;
                    sprColor4.x = (n4 >> 16 & 255) / 255.0;
                    sprColor4.y = (n4 >> 8 & 255) / 255.0;
                    sprColor4.z = (n4 & 255) / 255.0;
                    sprColor4.w = (n4 >>> 24) / 255.0;
                }
            }
        }
    }
}
