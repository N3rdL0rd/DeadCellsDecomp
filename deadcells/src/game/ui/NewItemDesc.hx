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

    public function new(process: Process, ii: tool.InventItem, askedWid: Float = -1.0, p: h2d.Object<Dynamic>, includeSynergy: Bool = false, _useNeutralName: Bool = false) {
        var var22: String;
        var var25: Bool;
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
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                if (ii._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var iiKind: tool.InventItemKind;
                    iiKind = ii.kind;
                    switch (iiKind) {
                        case Weapon(enumParam91):
                            var22 = enumParam91;
                        case Active(enumParam92):
                            var22 = enumParam92;
                        case Talisman(enumParam93):
                            var22 = enumParam93;
                        case BagItem(enumParam94):
                            var22 = enumParam94;
                        case __D_Passive:
                            var22 = null;
                        case Consumable(enumParam95):
                            var22 = enumParam95;
                        case PreciousLoot(enumParam96):
                            var22 = enumParam96;
                        case Meta(enumParam97):
                            var22 = enumParam97;
                        case Perk(enumParam98):
                            var22 = enumParam98;
                        case Skin(enumParam99):
                            var22 = enumParam99;
                        case Head(enumParam100):
                            var22 = enumParam100;
                        case Aspect(enumParam101):
                            var22 = enumParam101;
                        case BossRushStatueUnlock(enumParam102):
                            var22 = enumParam102;
                    }
                    ii._itemData = dataItem.byId.get(var22);
                }
                var25 = ii.isAffectedByTier(hero2, ii._itemData.tier1);
            } else {
                var25 = true;
            }
            if (var25) {
                if (ii._itemData == null) {
                    dataItem2 = Data.item;
                    iiKind2 = ii.kind;
                    switch (iiKind2) {
                        case Weapon(enumParam103):
                            var22 = enumParam103;
                        case Active(enumParam104):
                            var22 = enumParam104;
                        case Talisman(enumParam105):
                            var22 = enumParam105;
                        case BagItem(enumParam106):
                            var22 = enumParam106;
                        case __D_Passive:
                            var22 = null;
                        case Consumable(enumParam107):
                            var22 = enumParam107;
                        case PreciousLoot(enumParam108):
                            var22 = enumParam108;
                        case Meta(enumParam109):
                            var22 = enumParam109;
                        case Perk(enumParam110):
                            var22 = enumParam110;
                        case Skin(enumParam111):
                            var22 = enumParam111;
                        case Head(enumParam112):
                            var22 = enumParam112;
                        case Aspect(enumParam113):
                            var22 = enumParam113;
                        case BossRushStatueUnlock(enumParam114):
                            var22 = enumParam114;
                    }
                    ii._itemData = dataItem2.byId.get(var22);
                }
                this.mainTier = ii._itemData.tier1;
            } else {
                if (ii._itemData == null) {
                    dataItem3 = Data.item;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(enumParam115):
                            var22 = enumParam115;
                        case Active(enumParam116):
                            var22 = enumParam116;
                        case Talisman(enumParam117):
                            var22 = enumParam117;
                        case BagItem(enumParam118):
                            var22 = enumParam118;
                        case __D_Passive:
                            var22 = null;
                        case Consumable(enumParam119):
                            var22 = enumParam119;
                        case PreciousLoot(enumParam120):
                            var22 = enumParam120;
                        case Meta(enumParam121):
                            var22 = enumParam121;
                        case Perk(enumParam122):
                            var22 = enumParam122;
                        case Skin(enumParam123):
                            var22 = enumParam123;
                        case Head(enumParam124):
                            var22 = enumParam124;
                        case Aspect(enumParam125):
                            var22 = enumParam125;
                        case BossRushStatueUnlock(enumParam126):
                            var22 = enumParam126;
                    }
                    ii._itemData = dataItem3.byId.get(var22);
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
        var hero2: en.Hero;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind: tool.InventItemKind;
        var var12: String;
        var var15: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind2: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind3: tool.InventItemKind;
        this.ii = ii;
        if (ii != null) {
            if (pr.Game.ME != null) {
                hero2 = pr.Game.ME.hero;
                if (ii._itemData == null) {
                    dataItem = Data.item;
                    iiKind = ii.kind;
                    switch (iiKind) {
                        case Weapon(enumParam84):
                            var12 = enumParam84;
                        case Active(enumParam85):
                            var12 = enumParam85;
                        case Talisman(enumParam86):
                            var12 = enumParam86;
                        case BagItem(enumParam87):
                            var12 = enumParam87;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam88):
                            var12 = enumParam88;
                        case PreciousLoot(enumParam89):
                            var12 = enumParam89;
                        case Meta(enumParam90):
                            var12 = enumParam90;
                        case Perk(enumParam91):
                            var12 = enumParam91;
                        case Skin(enumParam92):
                            var12 = enumParam92;
                        case Head(enumParam93):
                            var12 = enumParam93;
                        case Aspect(enumParam94):
                            var12 = enumParam94;
                        case BossRushStatueUnlock(enumParam95):
                            var12 = enumParam95;
                    }
                    ii._itemData = dataItem.byId.get(var12);
                }
                var15 = ii.isAffectedByTier(hero2, ii._itemData.tier1);
            } else {
                var15 = true;
            }
            if (var15) {
                if (ii._itemData == null) {
                    dataItem2 = Data.item;
                    iiKind2 = ii.kind;
                    switch (iiKind2) {
                        case Weapon(enumParam96):
                            var12 = enumParam96;
                        case Active(enumParam97):
                            var12 = enumParam97;
                        case Talisman(enumParam98):
                            var12 = enumParam98;
                        case BagItem(enumParam99):
                            var12 = enumParam99;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam100):
                            var12 = enumParam100;
                        case PreciousLoot(enumParam101):
                            var12 = enumParam101;
                        case Meta(enumParam102):
                            var12 = enumParam102;
                        case Perk(enumParam103):
                            var12 = enumParam103;
                        case Skin(enumParam104):
                            var12 = enumParam104;
                        case Head(enumParam105):
                            var12 = enumParam105;
                        case Aspect(enumParam106):
                            var12 = enumParam106;
                        case BossRushStatueUnlock(enumParam107):
                            var12 = enumParam107;
                    }
                    ii._itemData = dataItem2.byId.get(var12);
                }
                this.mainTier = ii._itemData.tier1;
            } else {
                if (ii._itemData == null) {
                    dataItem3 = Data.item;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(enumParam108):
                            var12 = enumParam108;
                        case Active(enumParam109):
                            var12 = enumParam109;
                        case Talisman(enumParam110):
                            var12 = enumParam110;
                        case BagItem(enumParam111):
                            var12 = enumParam111;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam112):
                            var12 = enumParam112;
                        case PreciousLoot(enumParam113):
                            var12 = enumParam113;
                        case Meta(enumParam114):
                            var12 = enumParam114;
                        case Perk(enumParam115):
                            var12 = enumParam115;
                        case Skin(enumParam116):
                            var12 = enumParam116;
                        case Head(enumParam117):
                            var12 = enumParam117;
                        case Aspect(enumParam118):
                            var12 = enumParam118;
                        case BossRushStatueUnlock(enumParam119):
                            var12 = enumParam119;
                    }
                    ii._itemData = dataItem3.byId.get(var12);
                }
                this.mainTier = ii._itemData.tier2;
            }
        }
        this.onResize(this.wid);
    }

    public function onResize(askedWid: Float = -1.0, askedHei: Float = -1.0): Void {
        var var23: String;
        var var337: Float;
        var ii10: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var31: Bool;
        var var36: UIBox;
        var var37: Float;
        var frameData2: FrameData;
        var realY3: Float;
        var realWid3: Float;
        var realHei2: Float;
        var var57: h2d.col.IPoint;
        var pivot3: SpritePivot;
        var rawTileHeight: Float;
        var pivot4: SpritePivot;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var ii3: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var535: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var544: Bool;
        var var547: Int;
        var frameData3: FrameData;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var566: h2d.col.IPoint;
        var rawTileHeight2: Float;
        var var638: Int;
        var frameData4: FrameData;
        var realY5: Float;
        var realWid5: Float;
        var realHei5: Float;
        var var657: h2d.col.IPoint;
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
        var var92: String;
        var var93: String;
        var var91: String;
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
        var var923: String;
        var var928: String;
        var var933: String;
        var var939: String;
        var var944: String;
        var var949: String;
        var var954: String;
        var var959: String;
        var var964: String;
        var var969: String;
        var var974: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var120: Bool;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var tier12: String;
        var langT5: GetText;
        var kind11: tool.InventItemKind;
        var var1029: String;
        var var1034: String;
        var var1041: String;
        var var1048: String;
        var var1055: String;
        var var1062: String;
        var var1069: String;
        var var1076: String;
        var var1083: String;
        var var1090: String;
        var var1097: String;
        var var1104: String;
        var langT6: GetText;
        var kind12: tool.InventItemKind;
        var var1113: String;
        var var1119: String;
        var var1126: String;
        var var1133: String;
        var var1140: String;
        var var1147: String;
        var var1154: String;
        var var1161: String;
        var var1168: String;
        var var1175: String;
        var var1182: String;
        var var1189: String;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var var147: Bool;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var langT7: GetText;
        var kind15: tool.InventItemKind;
        var var1215: String;
        var var1221: String;
        var var1228: String;
        var var1235: String;
        var var1242: String;
        var var1249: String;
        var var1256: String;
        var var1263: String;
        var var1270: String;
        var var1277: String;
        var var1284: String;
        var var1291: String;
        var langT8: GetText;
        var kind16: tool.InventItemKind;
        var var1300: String;
        var var1306: String;
        var var1313: String;
        var var1320: String;
        var var1327: String;
        var var1334: String;
        var var1341: String;
        var var1348: String;
        var var1355: String;
        var var1362: String;
        var var1369: String;
        var var1376: String;
        var langT9: GetText;
        var kind17: tool.InventItemKind;
        var var1385: String;
        var var1391: String;
        var var1398: String;
        var var1405: String;
        var var1412: String;
        var var1419: String;
        var var1426: String;
        var var1433: String;
        var var1440: String;
        var var1447: String;
        var var1454: String;
        var var1461: String;
        var kind18: tool.InventItemKind;
        var var1468: String;
        var var1472: String;
        var var1476: String;
        var var1480: String;
        var var1484: String;
        var var1488: String;
        var var1492: String;
        var var1496: String;
        var var1500: String;
        var var1504: String;
        var var1508: String;
        var var1512: String;
        var langT10: GetText;
        var kind19: tool.InventItemKind;
        var var1525: String;
        var var1530: String;
        var var1535: String;
        var var1541: String;
        var var1546: String;
        var var1551: String;
        var var1556: String;
        var var1561: String;
        var var1566: String;
        var var1571: String;
        var var1576: String;
        var langT11: GetText;
        var kind20: tool.InventItemKind;
        var var1593: String;
        var var1598: String;
        var var1603: String;
        var var1609: String;
        var var1614: String;
        var var1619: String;
        var var1624: String;
        var var1629: String;
        var var1634: String;
        var var1639: String;
        var var1644: String;
        var langT12: GetText;
        var kind21: tool.InventItemKind;
        var var1661: String;
        var var1666: String;
        var var1671: String;
        var var1677: String;
        var var1682: String;
        var var1687: String;
        var var1692: String;
        var var1697: String;
        var var1702: String;
        var var1707: String;
        var var1712: String;
        var kind22: tool.InventItemKind;
        var var1782: Int;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind24: tool.InventItemKind;
        var var1857: Bool;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind25: tool.InventItemKind;
        var var250: Bool;
        var var1884: Int;
        var frameData5: FrameData;
        var realX2: Float;
        var realWid6: Float;
        var realHei6: Float;
        var var1902: h2d.col.IPoint;
        var rawTileWidth: Float;
        var frameData6: FrameData;
        var realY6: Float;
        var realWid7: Float;
        var realHei7: Float;
        var var1993: h2d.col.IPoint;
        var rawTileHeight4: Float;
        var var2082: Bool;
        var ii5: tool.InventItem;
        var var2089: Int;
        var affixesLength: Int;
        var var244: Int;
        var affixes2: Array<String>;
        var var5510: h2d.Tile;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var tile: h2d.Tile;
        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var bmp: h2d.Bitmap;
        var langT13: GetText;
        var ii6: tool.InventItem;
        var var2180: Int;
        var var257: Int;
        var affixes3: Array<String>;
        var ii16: tool.InventItem;
        var var2191: Int;
        var affixes4: Array<String>;
        var bmp1: Icon;
        var langT14: GetText;
        var ii7: tool.InventItem;
        var var2203: Int;
        var affixes5: Array<String>;
        var ii17: tool.InventItem;
        var var2215: Int;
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
        var var2280: Float;
        var tier: String;
        var flowTierType: h2d.Flow;
        var bmp2: TierIcon;
        var text: Text;
        var var2338: Float;
        var var2347: Int;
        var var2364: Int;
        var mainInfoBgFrameData: FrameData;
        var realX3: Float;
        var realY7: Float;
        var realWid8: Float;
        var realHei8: Float;
        var var2407: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight5: Float;
        var var2481: Int;
        var var278: Float;
        var mainInfoBgFrameData2: FrameData;
        var var279: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei3: Float;
        var var2489: h2d.col.IPoint;
        var rawTileHeight6: Float;
        var heightDiff: Float;
        var mainInfoBgFrameData3: FrameData;
        var realX4: Float;
        var realY8: Float;
        var realWid9: Float;
        var realHei9: Float;
        var var2561: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight7: Float;
        var var2632: Float;
        var titleBgScaleY: Float;
        var titleBgFrameData: FrameData;
        var realX5: Float;
        var realY9: Float;
        var realWid10: Float;
        var realHei10: Float;
        var var2646: h2d.col.IPoint;
        var rawTileWidth4: Float;
        var rawTileHeight8: Float;
        var mainInfoBgFrameData4: FrameData;
        var realHei11: Float;
        var var2714: h2d.col.IPoint;
        var t: String;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind: tool.InventItemKind;
        var t1: String;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind27: tool.InventItemKind;
        var var293: Bool;
        var affixBgFrameData: FrameData;
        var realWid11: Float;
        var realHei12: Float;
        var var2923: h2d.col.IPoint;
        var affixBgFrameData2: FrameData;
        var realY10: Float;
        var realWid12: Float;
        var realHei13: Float;
        var var3009: h2d.col.IPoint;
        var rawTileHeight9: Float;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var scrollableContent4: h2d.Object<Dynamic>;
        var line: HSprite;
        var linePivot: SpritePivot;
        var wid3: Int;
        var var3133: Int;
        var affixInfo: Text;
        var fromItem2: tool.InventItem;
        var kind28: tool.InventItemKind;
        var var9310: String;
        var var3176: String;
        var mutationName: String;
        var var3182: String;
        var var3189: String;
        var var3196: String;
        var var3203: String;
        var var3210: String;
        var var3217: String;
        var var3224: String;
        var var3231: String;
        var var3238: String;
        var var3245: String;
        var var3252: String;
        var var317: ((Dynamic, Dynamic) -> Int);
        var isLegendaryAffix1: Bool;
        var scrollableContent5: h2d.Layers;
        var var3278: Null<Bool>;
        var var3281: Main;
        var options2: Options;
        var var3283: ImageVerticalAlign;
        var var3286: haxe.ds.StringMap<Dynamic>;
        var get5: Dynamic;
        var wid4: Int;
        var pixelScale3: Float;
        var hasSynergyIcon: Bool;
        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get6: Dynamic;
        var var3308: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
        var icon: String;
        var dataAffix3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get7: Dynamic;
        var var3321: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
        var commonProps2: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; };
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
        var var3366: Int;
        var var3370: Int;
        var var3374: Int;
        var var3381: Bool;
        var clScroll: ControlLabel;
        var var3419: Float;
        var hei2: Int;
        var outerHeight: Int;
        var scrollableMask3: h2d.Mask;
        var var3469: String;
        var clSell: ControlLabel;
        var var3511: Int;
        var var3530: Int;
        var hei3: Int;
        var var3532: Int;
        var pprocess2: Process;
        var wid5: Float;
        var var3545: Int;
        var var3547: Bool;
        super.removeChildren();
        var var329: Float = (askedWid == -1.0 ? Std.int(this.get_pixelScale() * 214.0) : askedWid);
        this.wid = Std.int(var329);
        this.box = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        if (this.isIngame) {
            var key423="hud_alphaItemTooltip";         var guiById: haxe.ds.StringMap<Dynamic> = Data.gui.byId;
            var v02: Null<Float> = (cast guiById.get(key423) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + key423;
            }
            var337 = cast(v02, Float);
        } else {
            var var31:Bool;        if (this.ii != null) {
                var ii10 = this.ii;
                if (ii10._itemData == null) {
                    var dataItem2 = Data.item;
                    var kind3 = ii10.kind;
                    switch (kind3) {
                        case Weapon(enumParam3570):
                            var23 = enumParam3570;
                        case Active(enumParam3571):
                            var23 = enumParam3571;
                        case Talisman(enumParam3572):
                            var23 = enumParam3572;
                        case BagItem(enumParam3573):
                            var23 = enumParam3573;
                        case __D_Passive:
                            var23 = null;
                        case Consumable(enumParam3574):
                            var23 = enumParam3574;
                        case PreciousLoot(enumParam3575):
                            var23 = enumParam3575;
                        case Meta(enumParam3576):
                            var23 = enumParam3576;
                        case Perk(enumParam3577):
                            var23 = enumParam3577;
                        case Skin(enumParam3578):
                            var23 = enumParam3578;
                        case Head(enumParam3579):
                            var23 = enumParam3579;
                        case Aspect(enumParam3580):
                            var23 = enumParam3580;
                        case BossRushStatueUnlock(enumParam3581):
                            var23 = enumParam3581;
                    }
                    ii10._itemData = dataItem2.byId.get(var23);
                }
                var31 = ii10._itemData.group == 7;
            } else {
                var31 = false;
            }
            var337 = (var31 ? 0.2 : 0.5);
        }
        this.box.alpha = var337;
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
                var36 = UIBox.drawBoxLegendaryOutline(0.0, 0.0, 1, 1, true);
            } else {
                var36 = UIBox.drawBoxOutline(0.0, 0.0, 0, 0, outlineColor, null);
            }
            outlineBox = var36;
            super.addChild(outlineBox);
        }
        if (this.ii == null || !this.isIngame) {
            var var37:Float;        if (askedHei == -1.0) {
                var37 = Std.int(this.get_pixelScale() * 147.0);
            } else {
                var37 = askedHei;
            }
            this.hei = Std.int(var37);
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
                    var23 = enumParam3582;
                case Active(enumParam3583):
                    var23 = enumParam3583;
                case Talisman(enumParam3584):
                    var23 = enumParam3584;
                case BagItem(enumParam3585):
                    var23 = enumParam3585;
                case __D_Passive:
                    var23 = null;
                case Consumable(enumParam3586):
                    var23 = enumParam3586;
                case PreciousLoot(enumParam3587):
                    var23 = enumParam3587;
                case Meta(enumParam3588):
                    var23 = enumParam3588;
                case Perk(enumParam3589):
                    var23 = enumParam3589;
                case Skin(enumParam3590):
                    var23 = enumParam3590;
                case Head(enumParam3591):
                    var23 = enumParam3591;
                case Aspect(enumParam3592):
                    var23 = enumParam3592;
                case BossRushStatueUnlock(enumParam3593):
                    var23 = enumParam3593;
            }
            ii11._itemData = dataItem3.byId.get(var23);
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
                titleBg.x = rpPos;
                var rpPos2: Float = posY;
                titleBg.posChanged = true;
                titleBg.y = rpPos2; }
            {         var var52: Int = this.wid - Std.int(this.get_pixelScale() * 2.0);
                if (!titleBg.destroyed && titleBg.lib != null && titleBg.groupName != null && titleBg.frameData != null) {
                    var frameData2 = hSprite.frameData;
                    hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
                    hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var var37:Float = frameData2.realX;
                    var realY3:Float = frameData2.realY;
                    var realWid3:Float = frameData2.realWid;
                    var realHei2:Float = frameData2.realHei;
                    var57 = new h2d.col.IPoint();
                    pivot3 = hSprite.pivot;
                    if (!pivot3.isUndefined && !pivot3.usingFactor) {
                        var57.x = -Std.int(hSprite.pivot.coordX + var37);
                        var57.y = -Std.int(hSprite.pivot.coordY + realY3);
                    } else {
                        var rpPivot = hSprite.pivot;
                        if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                            var57.x = -Std.int(realWid3 * hSprite.pivot.centerFactorX + var37);
                            var57.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    var var37:Float = hSprite.rawTile.width;
                    var rawTileHeight:Float = hSprite.rawTile.height;
                    var57 = new h2d.col.IPoint();
                    pivot4 = hSprite.pivot;
                    if (!pivot4.isUndefined && !pivot4.usingFactor) {
                        var57.x = -Std.int(hSprite.pivot.coordX);
                        var57.y = -Std.int(hSprite.pivot.coordY);
                    } else {
                        var rpPivot2 = hSprite.pivot;
                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                            var57.x = -Std.int(var37 * hSprite.pivot.centerFactorX);
                            var57.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                        }
                    }
                }
                titleBg.rawTile.dx = var57.x;
                titleBg.rawTile.dy = var57.y;
                titleBg.posChanged = true;
                var rpPos3: Float = var52 / titleBg.rawTile.width;
                titleBg.scaleX = rpPos3; }
            var var544:Bool;        var ii2: tool.InventItem = this.ii;
            if (ii2._itemData == null) {
                var dataItem4 = Data.item;
                var kind5 = ii2.kind;
                switch (kind5) {
                    case Weapon(enumParam3594):
                        var23 = enumParam3594;
                    case Active(enumParam3595):
                        var23 = enumParam3595;
                    case Talisman(enumParam3596):
                        var23 = enumParam3596;
                    case BagItem(enumParam3597):
                        var23 = enumParam3597;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam3598):
                        var23 = enumParam3598;
                    case PreciousLoot(enumParam3599):
                        var23 = enumParam3599;
                    case Meta(enumParam3600):
                        var23 = enumParam3600;
                    case Perk(enumParam3601):
                        var23 = enumParam3601;
                    case Skin(enumParam3602):
                        var23 = enumParam3602;
                    case Head(enumParam3603):
                        var23 = enumParam3603;
                    case Aspect(enumParam3604):
                        var23 = enumParam3604;
                    case BossRushStatueUnlock(enumParam3605):
                        var23 = enumParam3605;
                }
                ii2._itemData = dataItem4.byId.get(var23);
            }
            var var508: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            if (var508.group != 4 && var508.group != 5 && var508.group != 6) {
                var ii3 = this.ii;
                if (ii3._itemData == null) {
                    var dataItem5 = Data.item;
                    var kind6 = ii3.kind;
                    switch (kind6) {
                        case Weapon(enumParam3606):
                            var23 = enumParam3606;
                        case Active(enumParam3607):
                            var23 = enumParam3607;
                        case Talisman(enumParam3608):
                            var23 = enumParam3608;
                        case BagItem(enumParam3609):
                            var23 = enumParam3609;
                        case __D_Passive:
                            var23 = null;
                        case Consumable(enumParam3610):
                            var23 = enumParam3610;
                        case PreciousLoot(enumParam3611):
                            var23 = enumParam3611;
                        case Meta(enumParam3612):
                            var23 = enumParam3612;
                        case Perk(enumParam3613):
                            var23 = enumParam3613;
                        case Skin(enumParam3614):
                            var23 = enumParam3614;
                        case Head(enumParam3615):
                            var23 = enumParam3615;
                        case Aspect(enumParam3616):
                            var23 = enumParam3616;
                        case BossRushStatueUnlock(enumParam3617):
                            var23 = enumParam3617;
                    }
                    ii3._itemData = dataItem5.byId.get(var23);
                }
                var var535 = ii3._itemData;
                var544 = var535.group == 0 || var535.group == 1 || var535.group == 2 || var535.group == 3;
            } else {
                var544 = true;
            }
            if (var544) {
                { var var547 = Std.int(this.get_pixelScale() * 56.0);
                    var var566:h2d.col.IPoint;            if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
                        var frameData3 = hSprite.frameData;
                        hSprite.rawTile.setPosition(frameData3.x, frameData3.y);
                        hSprite.rawTile.setSize(frameData3.wid, frameData3.hei);
                        var var37:Float = frameData3.realX;
                        var realY4:Float = frameData3.realY;
                        var realWid4:Float = frameData3.realWid;
                        var realHei4:Float = frameData3.realHei;
                        var566 = new h2d.col.IPoint();
                        var rpPivot3 = hSprite.pivot;
                        if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                            var566.x = -Std.int(hSprite.pivot.coordX + var37);
                            var566.y = -Std.int(hSprite.pivot.coordY + realY4);
                        } else {
                            var rpPivot4 = hSprite.pivot;
                            if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                var566.x = -Std.int(realWid4 * hSprite.pivot.centerFactorX + var37);
                                var566.y = -Std.int(realHei4 * hSprite.pivot.centerFactorY + realY4);
                            }
                        }
                    } else {
                        var var37:Float = hSprite.rawTile.width;
                        var rawTileHeight2:Float = hSprite.rawTile.height;
                        var566 = new h2d.col.IPoint();
                        var rpPivot5 = hSprite.pivot;
                        if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                            var566.x = -Std.int(hSprite.pivot.coordX);
                            var566.y = -Std.int(hSprite.pivot.coordY);
                        } else {
                            var rpPivot6 = hSprite.pivot;
                            if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                                var566.x = -Std.int(var37 * hSprite.pivot.centerFactorX);
                                var566.y = -Std.int(rawTileHeight2 * hSprite.pivot.centerFactorY);
                            }
                        }
                    }
                    hSprite.rawTile.dx = var566.x;
                    hSprite.rawTile.dy = var566.y;
                    hSprite.posChanged = true;
                    var rpPos4: Float = var547 / hSprite.rawTile.height;
                    hSprite.scaleY = rpPos4; }
            } else {
                { var var638 = Std.int(this.get_pixelScale() * 29.0);
                    var var657:h2d.col.IPoint;            if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
                        var frameData4 = hSprite.frameData;
                        hSprite.rawTile.setPosition(frameData4.x, frameData4.y);
                        hSprite.rawTile.setSize(frameData4.wid, frameData4.hei);
                        var var37:Float = frameData4.realX;
                        var realY5:Float = frameData4.realY;
                        var realWid5:Float = frameData4.realWid;
                        var realHei5:Float = frameData4.realHei;
                        var657 = new h2d.col.IPoint();
                        var rpPivot7 = hSprite.pivot;
                        if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                            var657.x = -Std.int(hSprite.pivot.coordX + var37);
                            var657.y = -Std.int(hSprite.pivot.coordY + realY5);
                        } else {
                            var rpPivot8 = hSprite.pivot;
                            if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                                var657.x = -Std.int(realWid5 * hSprite.pivot.centerFactorX + var37);
                                var657.y = -Std.int(realHei5 * hSprite.pivot.centerFactorY + realY5);
                            }
                        }
                    } else {
                        var var37:Float = hSprite.rawTile.width;
                        var rawTileHeight3:Float = hSprite.rawTile.height;
                        var657 = new h2d.col.IPoint();
                        var rpPivot9 = hSprite.pivot;
                        if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                            var657.x = -Std.int(hSprite.pivot.coordX);
                            var657.y = -Std.int(hSprite.pivot.coordY);
                        } else {
                            var rpPivot10 = hSprite.pivot;
                            if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                                var657.x = -Std.int(var37 * hSprite.pivot.centerFactorX);
                                var657.y = -Std.int(rawTileHeight3 * hSprite.pivot.centerFactorY);
                            }
                        }
                    }
                    hSprite.rawTile.dx = var657.x;
                    hSprite.rawTile.dy = var657.y;
                    hSprite.posChanged = true;
                    var rpPos5: Float = var638 / hSprite.rawTile.height;
                    hSprite.scaleY = rpPos5; }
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
            flowCD.set_horizontalAlign(h2d.FlowAlign.Middle);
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
                { var var37 = this.get_pixelScale() * 0.5;
                    var rpPos6: Float = var37;
                    hSprite2.posChanged = true;
                    hSprite2.scaleX = rpPos6;
                    var rpPos7: Float = var37;
                    hSprite2.posChanged = true;
                    hSprite2.scaleY = rpPos7; }
                langT = Lang.t;
                var heartsCost:Float=this.ii.getHeartsCost();
                var var779: Float = Math.pow(10.0, 1.0);
                var var780: Float = heartsCost * var779;
                Assets.makeText(langT.untranslated(Std.int((var780 > 0.0 ? var780 + 0.5 : (var780 < 0.0 ? var780 - 0.5 : 0.0))) / var779), null, null, flow);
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
                { var var37 = this.get_pixelScale();
                    var rpPos8: Float = var37;
                    hSprite3.posChanged = true;
                    hSprite3.scaleX = rpPos8;
                    var rpPos9: Float = var37;
                    hSprite3.posChanged = true;
                    hSprite3.scaleY = rpPos9; }
                var langT2 = Lang.t;
                var var37 = Math.pow(10.0, 1.0);
                var var807: Float = activeCD * var37;
                Assets.makeText(langT2.untranslated(Std.int((var807 > 0.0 ? var807 + 0.5 : (var807 < 0.0 ? var807 - 0.5 : 0.0))) / var37), null, null, flow);
            }
            var var822: Float = this.wid - flowCD.get_outerWidth() - Std.int(this.get_pixelScale() * 4.0);
            var combo: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 12);
            var var835: Float = (Std.int(iconWeapon.get_pixelScale() * combo) - flowCD.get_outerHeight()) * 0.5;
            var rpPos10: Float = var822;
            flowCD.posChanged = true;
            flowCD.x = rpPos10;
            var rpPos11: Float = var835;
            flowCD.posChanged = true;
            flowCD.y = rpPos11;
        }
        var nameText: Text = new Text(this, true, null, Main.ME.options.itemNameTextScale, null, null);
        var ii12: tool.InventItem = this.ii;
        var mainTier2: String = this.mainTier;
        var useNeutralName2: Bool = this.useNeutralName;
        var var846:String;
        {
            if (ii12.hasAffix("Legendary")) {
                var langT: GetText = Lang.t;
                var kind2: tool.InventItemKind = ii12.kind;
                switch (kind2) {
                    case Weapon(_):
                        var onlyName: String = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var91 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var91 = "";
                        }
                        var91 = var93 = (onlyName : LocaleString).add(var91);
                    case Active(_):
                        var onlyName2: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName2 : LocaleString).add(var93);
                    case Talisman(_):
                        var onlyName3: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName3 : LocaleString).add(var93);
                    case BagItem(_):
                        var onlyName4: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName4 : LocaleString).add(var93);
                    case __D_Passive:
                        var91 = "";
                    case Consumable(_):
                        var onlyName5: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName5 : LocaleString).add(var93);
                    case PreciousLoot(_):
                        var onlyName6: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName6 : LocaleString).add(var93);
                    case Meta(_):
                        var onlyName7: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName7 : LocaleString).add(var93);
                    case Perk(_):
                        var onlyName8: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName8 : LocaleString).add(var93);
                    case Skin(_):
                        var onlyName9: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName9 : LocaleString).add(var93);
                    case Head(_):
                        var onlyName10: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName10 : LocaleString).add(var93);
                    case Aspect(_):
                        var onlyName11: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName11 : LocaleString).add(var93);
                    case BossRushStatueUnlock(_):
                        var onlyName12: String = ii12.getOnlyName(useNeutralName2);
                        var suffixText: String;
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var91 = (onlyName12 : LocaleString).add(var93);
                }
                var846="{"; var92="@LE}"; var846=langT.untranslated(var846 + var91 + var92);
            } else {
                if (ii12.hasAffix("Colorless")) {
                    var langT2: GetText = Lang.t;
                    var kind3: tool.InventItemKind = ii12.kind;
                    switch (kind3) {
                        case Weapon(_):
                            var onlyName13: String = ii12.getOnlyName(useNeutralName2);
                            if (ii12.hasLevels()) {
                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                var93 = "";
                            }
                            var92 = (onlyName13 : LocaleString).add(var93);
                        case Active(_):
                            var onlyName14: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName14 : LocaleString).add(suffixText);
                        case Talisman(_):
                            var onlyName15: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName15 : LocaleString).add(suffixText);
                        case BagItem(_):
                            var onlyName16: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName16 : LocaleString).add(suffixText);
                        case __D_Passive:
                            var92 = "";
                        case Consumable(_):
                            var onlyName17: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName17 : LocaleString).add(suffixText);
                        case PreciousLoot(_):
                            var onlyName18: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName18 : LocaleString).add(suffixText);
                        case Meta(_):
                            var onlyName19: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName19 : LocaleString).add(suffixText);
                        case Perk(_):
                            var onlyName20: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName20 : LocaleString).add(suffixText);
                        case Skin(_):
                            var onlyName21: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName21 : LocaleString).add(suffixText);
                        case Head(_):
                            var onlyName22: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName22 : LocaleString).add(suffixText);
                        case Aspect(_):
                            var onlyName23: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName23 : LocaleString).add(suffixText);
                        case BossRushStatueUnlock(_):
                            var onlyName24: String = ii12.getOnlyName(useNeutralName2);
                            var suffixText: String;
                            if (ii12.hasLevels()) {
                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                            } else {
                                suffixText = "";
                            }
                            var92 = var93 = (onlyName24 : LocaleString).add(suffixText);
                    }
                    var846 = langT2.untranslated("{" + var92 + "@CL}");
                } else {
                    var var58: Bool;
                    if (mainTier2 == null) {
                        if (ii12._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = ii12.kind;
                            var var91:String;                            switch (kind4) {
                                case Weapon(var631):
                                    var92 = var631;
                                    var91 = var631;
                                case Active(var632):
                                    var92 = var632;
                                    var91 = var632;
                                case Talisman(var633):
                                    var92 = var633;
                                    var91 = var633;
                                case BagItem(var634):
                                    var92 = var634;
                                    var91 = var634;
                                case __D_Passive:
                                    var91 = null;
                                case Consumable(var636):
                                    var92 = var636;
                                    var91 = var636;
                                case PreciousLoot(var637):
                                    var92 = var637;
                                    var91 = var637;
                                case Meta(var638):
                                    var92 = var638;
                                    var91 = var638;
                                case Perk(var639):
                                    var92 = var639;
                                    var91 = var639;
                                case Skin(var640):
                                    var92 = var640;
                                    var91 = var640;
                                case Head(var641):
                                    var92 = var641;
                                    var91 = var641;
                                case Aspect(var642):
                                    var92 = var642;
                                    var91 = var642;
                                case BossRushStatueUnlock(var643):
                                    var92 = var643;
                                    var91 = var643;
                            }
                            ii12._itemData = dataItem.byId.get(var91);
                        }
                        var58 = ii12._itemData.tier1 != null;
                    } else {
                        var58 = false;
                    }
                    if (var58) {
                        if (ii12._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind5: tool.InventItemKind = ii12.kind;
                            var var91:String;                            switch (kind5) {
                                case Weapon(var653):
                                    var92 = var653;
                                    var91 = var653;
                                case Active(var654):
                                    var92 = var654;
                                    var91 = var654;
                                case Talisman(var655):
                                    var92 = var655;
                                    var91 = var655;
                                case BagItem(var656):
                                    var92 = var656;
                                    var91 = var656;
                                case __D_Passive:
                                    var91 = null;
                                case Consumable(var658):
                                    var92 = var658;
                                    var91 = var658;
                                case PreciousLoot(var659):
                                    var92 = var659;
                                    var91 = var659;
                                case Meta(var660):
                                    var92 = var660;
                                    var91 = var660;
                                case Perk(var661):
                                    var92 = var661;
                                    var91 = var661;
                                case Skin(var662):
                                    var92 = var662;
                                    var91 = var662;
                                case Head(var663):
                                    var92 = var663;
                                    var91 = var663;
                                case Aspect(var664):
                                    var92 = var664;
                                    var91 = var664;
                                case BossRushStatueUnlock(var665):
                                    var92 = var665;
                                    var91 = var665;
                            }
                            ii12._itemData = dataItem2.byId.get(var91);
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
                                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var93 = "";
                                    }
                                    var93 = (onlyName25 : LocaleString).add(var93);
                                case Active(_):
                                    var onlyName26: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName26 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName27: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName27 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName28: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName28 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    var93 = "";
                                case Consumable(_):
                                    var onlyName29: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName29 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName30: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName30 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName31: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName31 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName32: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName32 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName33: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName33 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName34: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName34 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName35: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName35 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName36: String = ii12.getOnlyName(deepShort);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var93 = (onlyName36 : LocaleString).add(suffixText);
                            }
                            var846 = langT3.untranslated("{" + var93 + (var92="@LE}"));
                        } else {
                            if (ii12.hasAffix("Colorless")) {
                                var langT4: GetText = Lang.t;
                                var kind7: tool.InventItemKind = ii12.kind;
                                switch (kind7) {
                                    case Weapon(_):
                                        var onlyName37: String = ii12.getOnlyName(deepShort);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var93 = (onlyName37 : LocaleString).add(var93);
                                    case Active(_):
                                        var onlyName38: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName38 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName39: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName39 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName40: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName40 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var93 = "";
                                    case Consumable(_):
                                        var onlyName41: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName41 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName42: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName42 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName43: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName43 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName44: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName44 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName45: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName45 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName46: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName46 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName47: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName47 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName48: String = ii12.getOnlyName(deepShort);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var93 = (onlyName48 : LocaleString).add(suffixText);
                                }
                                var846 = langT4.untranslated("{" + var93 + (var92="@CL}"));
                            } else {
                                var var85: Bool;
                                if (tier12 == null) {
                                    if (ii12._itemData == null) {
                                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind8: tool.InventItemKind = ii12.kind;
                                        switch (kind8) {
                                            case Weapon(var913):
                                                var93 = var913;
                                                var92 = var913;
                                            case Active(var914):
                                                var93 = var914;
                                                var92 = var914;
                                            case Talisman(var915):
                                                var93 = var915;
                                                var92 = var915;
                                            case BagItem(var916):
                                                var93 = var916;
                                                var92 = var916;
                                            case __D_Passive:
                                                var92 = null;
                                            case Consumable(var918):
                                                var93 = var918;
                                                var92 = var918;
                                            case PreciousLoot(var919):
                                                var93 = var919;
                                                var92 = var919;
                                            case Meta(var920):
                                                var93 = var920;
                                                var92 = var920;
                                            case Perk(var921):
                                                var93 = var921;
                                                var92 = var921;
                                            case Skin(var922):
                                                var93 = var922;
                                                var92 = var922;
                                            case Head(var923):
                                                var93 = var923;
                                                var92 = var923;
                                            case Aspect(var924):
                                                var93 = var924;
                                                var92 = var924;
                                            case BossRushStatueUnlock(var925):
                                                var93 = var925;
                                                var92 = var925;
                                        }
                                        ii12._itemData = dataItem3.byId.get(var92);
                                    }
                                    var85 = ii12._itemData.tier1 != (var92 = null);
                                } else {
                                    var85 = false;
                                }
                                if (var85) {
                                    if (ii12._itemData == null) {
                                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind9: tool.InventItemKind = ii12.kind;
                                        switch (kind9) {
                                            case Weapon(enumParam3503):
                                                var92 = var93 = enumParam3503;
                                            case Active(enumParam3504):
                                                var92 = var93 = enumParam3504;
                                            case Talisman(enumParam3505):
                                                var92 = var93 = enumParam3505;
                                            case BagItem(enumParam3506):
                                                var92 = var93 = enumParam3506;
                                            case __D_Passive:
                                                var92 = null;
                                            case Consumable(enumParam3507):
                                                var92 = var93 = enumParam3507;
                                            case PreciousLoot(enumParam3508):
                                                var92 = var93 = enumParam3508;
                                            case Meta(enumParam3509):
                                                var92 = var93 = enumParam3509;
                                            case Perk(enumParam3510):
                                                var92 = var93 = enumParam3510;
                                            case Skin(enumParam3511):
                                                var92 = var93 = enumParam3511;
                                            case Head(enumParam3512):
                                                var92 = var93 = enumParam3512;
                                            case Aspect(enumParam3513):
                                                var92 = var93 = enumParam3513;
                                            case BossRushStatueUnlock(enumParam3514):
                                                var92 = var93 = enumParam3514;
                                        }
                                        ii12._itemData = dataItem4.byId.get(var92);
                                    }
                                    var846 = ii12.getHtmlName(ii12._itemData.tier1);
                                } else {
                                    if (tier12 == "Brutality") {
                                        var langT5: GetText = Lang.t;
                                        var kind10: tool.InventItemKind = ii12.kind;
                                        switch (kind10) {
                                            case Weapon(_):
                                                var onlyName49: String = ii12.getOnlyName(deepShort);
                                                if (ii12.hasLevels()) {
                                                    var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var93 = "";
                                                }
                                                var93 = (onlyName49 : LocaleString).add(var93);
                                            case Active(_):
                                                var onlyName50: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName50 : LocaleString).add(suffixText);
                                            case Talisman(_):
                                                var onlyName51: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName51 : LocaleString).add(suffixText);
                                            case BagItem(_):
                                                var onlyName52: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName52 : LocaleString).add(suffixText);
                                            case __D_Passive:
                                                var93 = "";
                                            case Consumable(_):
                                                var onlyName53: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName53 : LocaleString).add(suffixText);
                                            case PreciousLoot(_):
                                                var onlyName54: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName54 : LocaleString).add(suffixText);
                                            case Meta(_):
                                                var onlyName55: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName55 : LocaleString).add(suffixText);
                                            case Perk(_):
                                                var onlyName56: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName56 : LocaleString).add(suffixText);
                                            case Skin(_):
                                                var onlyName57: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName57 : LocaleString).add(suffixText);
                                            case Head(_):
                                                var onlyName58: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName58 : LocaleString).add(suffixText);
                                            case Aspect(_):
                                                var onlyName59: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName59 : LocaleString).add(suffixText);
                                            case BossRushStatueUnlock(_):
                                                var onlyName60: String = ii12.getOnlyName(deepShort);
                                                var suffixText: String;
                                                if (ii12.hasLevels()) {
                                                    suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    suffixText = "";
                                                }
                                                var93 = (onlyName60 : LocaleString).add(suffixText);
                                        }
                                        var846 = langT5.untranslated("{" + var93 + (var92="@BR}"));
                                    } else {
                                        if (tier12 == "Tactic") {
                                            var langT6: GetText = Lang.t;
                                            var kind11: tool.InventItemKind = ii12.kind;
                                            switch (kind11) {
                                                case Weapon(_):
                                                    var onlyName61: String = ii12.getOnlyName(deepShort);
                                                    if (ii12.hasLevels()) {
                                                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var93 = "";
                                                    }
                                                    var93 = (onlyName61 : LocaleString).add(var93);
                                                case Active(_):
                                                    var onlyName62: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName62 : LocaleString).add(suffixText);
                                                case Talisman(_):
                                                    var onlyName63: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName63 : LocaleString).add(suffixText);
                                                case BagItem(_):
                                                    var onlyName64: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName64 : LocaleString).add(suffixText);
                                                case __D_Passive:
                                                    var93 = "";
                                                case Consumable(_):
                                                    var onlyName65: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName65 : LocaleString).add(suffixText);
                                                case PreciousLoot(_):
                                                    var onlyName66: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName66 : LocaleString).add(suffixText);
                                                case Meta(_):
                                                    var onlyName67: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName67 : LocaleString).add(suffixText);
                                                case Perk(_):
                                                    var onlyName68: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName68 : LocaleString).add(suffixText);
                                                case Skin(_):
                                                    var onlyName69: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName69 : LocaleString).add(suffixText);
                                                case Head(_):
                                                    var onlyName70: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName70 : LocaleString).add(suffixText);
                                                case Aspect(_):
                                                    var onlyName71: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName71 : LocaleString).add(suffixText);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName72: String = ii12.getOnlyName(deepShort);
                                                    var suffixText: String;
                                                    if (ii12.hasLevels()) {
                                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        suffixText = "";
                                                    }
                                                    var93 = (onlyName72 : LocaleString).add(suffixText);
                                            }
                                            var846 = langT6.untranslated("{" + var93 + (var92="@TA}"));
                                        } else {
                                            if (tier12 == (var92="Survival")) {
                                                var langT7: GetText = Lang.t;
                                                var kind12: tool.InventItemKind = ii12.kind;
                                                switch (kind12) {
                                                    case Weapon(_):
                                                        var onlyName73: String = ii12.getOnlyName(deepShort);
                                                        if (ii12.hasLevels()) {
                                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            var93 = "";
                                                        }
                                                        var93 = (onlyName73 : LocaleString).add(var93);
                                                    case Active(_):
                                                        var onlyName74: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName74 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var onlyName75: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName75 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var onlyName76: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName76 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        var93 = "";
                                                    case Consumable(_):
                                                        var onlyName77: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName77 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var onlyName78: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName78 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var onlyName79: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName79 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var onlyName80: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName80 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var onlyName81: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName81 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var onlyName82: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName82 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var onlyName83: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName83 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName84: String = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var93 = (onlyName84 : LocaleString).add(suffixText);
                                                }
                                                var846 = langT7.untranslated("{" + var93 + (var92="@SU}"));
                                            } else {
                                                var kind13: tool.InventItemKind = ii12.kind;
                                                switch (kind13) {
                                                    case Weapon(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case Active(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case Talisman(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case BagItem(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case __D_Passive:
                                                        var846 = var92 = "";
                                                    case Consumable(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case PreciousLoot(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case Meta(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case Perk(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case Skin(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case Head(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case Aspect(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                    case BossRushStatueUnlock(_):
                                                        var92 = ii12.getOnlyName(deepShort);
                                                        var suffixText: String;
                                                        if (ii12.hasLevels()) {
                                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                                        } else {
                                                            suffixText = "";
                                                        }
                                                        var846 = var93 = (var92 : LocaleString).add(suffixText);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (mainTier2 == "Brutality") {
                            var langT8: GetText = Lang.t;
                            var kind14: tool.InventItemKind = ii12.kind;
                            switch (kind14) {
                                case Weapon(_):
                                    var onlyName97: String = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var93 = "";
                                    }
                                    var92 = (onlyName97 : LocaleString).add(var93);
                                case Active(_):
                                    var onlyName98: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName98 : LocaleString).add(suffixText);
                                case Talisman(_):
                                    var onlyName99: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName99 : LocaleString).add(suffixText);
                                case BagItem(_):
                                    var onlyName100: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName100 : LocaleString).add(suffixText);
                                case __D_Passive:
                                    var92 = "";
                                case Consumable(_):
                                    var onlyName101: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName101 : LocaleString).add(suffixText);
                                case PreciousLoot(_):
                                    var onlyName102: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName102 : LocaleString).add(suffixText);
                                case Meta(_):
                                    var onlyName103: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName103 : LocaleString).add(suffixText);
                                case Perk(_):
                                    var onlyName104: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName104 : LocaleString).add(suffixText);
                                case Skin(_):
                                    var onlyName105: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName105 : LocaleString).add(suffixText);
                                case Head(_):
                                    var onlyName106: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName106 : LocaleString).add(suffixText);
                                case Aspect(_):
                                    var onlyName107: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName107 : LocaleString).add(suffixText);
                                case BossRushStatueUnlock(_):
                                    var onlyName108: String = ii12.getOnlyName(useNeutralName2);
                                    var suffixText: String;
                                    if (ii12.hasLevels()) {
                                        suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        suffixText = "";
                                    }
                                    var92 = var93 = (onlyName108 : LocaleString).add(suffixText);
                            }
                            var846 = langT8.untranslated("{" + var92 + "@BR}");
                        } else {
                            if (mainTier2 == "Tactic") {
                                var langT9: GetText = Lang.t;
                                var kind15: tool.InventItemKind = ii12.kind;
                                switch (kind15) {
                                    case Weapon(_):
                                        var onlyName109: String = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (onlyName109 : LocaleString).add(var93);
                                    case Active(_):
                                        var onlyName110: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName110 : LocaleString).add(suffixText);
                                    case Talisman(_):
                                        var onlyName111: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName111 : LocaleString).add(suffixText);
                                    case BagItem(_):
                                        var onlyName112: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName112 : LocaleString).add(suffixText);
                                    case __D_Passive:
                                        var92 = "";
                                    case Consumable(_):
                                        var onlyName113: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName113 : LocaleString).add(suffixText);
                                    case PreciousLoot(_):
                                        var onlyName114: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName114 : LocaleString).add(suffixText);
                                    case Meta(_):
                                        var onlyName115: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName115 : LocaleString).add(suffixText);
                                    case Perk(_):
                                        var onlyName116: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName116 : LocaleString).add(suffixText);
                                    case Skin(_):
                                        var onlyName117: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName117 : LocaleString).add(suffixText);
                                    case Head(_):
                                        var onlyName118: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName118 : LocaleString).add(suffixText);
                                    case Aspect(_):
                                        var onlyName119: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName119 : LocaleString).add(suffixText);
                                    case BossRushStatueUnlock(_):
                                        var onlyName120: String = ii12.getOnlyName(useNeutralName2);
                                        var suffixText: String;
                                        if (ii12.hasLevels()) {
                                            suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            suffixText = "";
                                        }
                                        var92 = var93 = (onlyName120 : LocaleString).add(suffixText);
                                }
                                var846 = langT9.untranslated("{" + var92 + "@TA}");
                            } else {
                                if (mainTier2 == "Survival") {
                                    var langT10: GetText = Lang.t;
                                    var kind16: tool.InventItemKind = ii12.kind;
                                    switch (kind16) {
                                        case Weapon(_):
                                            var onlyName121: String = ii12.getOnlyName(useNeutralName2);
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var92 = (onlyName121 : LocaleString).add(var93);
                                        case Active(_):
                                            var onlyName122: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName122 : LocaleString).add(suffixText);
                                        case Talisman(_):
                                            var onlyName123: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName123 : LocaleString).add(suffixText);
                                        case BagItem(_):
                                            var onlyName124: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName124 : LocaleString).add(suffixText);
                                        case __D_Passive:
                                            var92 = "";
                                        case Consumable(_):
                                            var onlyName125: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName125 : LocaleString).add(suffixText);
                                        case PreciousLoot(_):
                                            var onlyName126: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName126 : LocaleString).add(suffixText);
                                        case Meta(_):
                                            var onlyName127: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName127 : LocaleString).add(suffixText);
                                        case Perk(_):
                                            var onlyName128: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName128 : LocaleString).add(suffixText);
                                        case Skin(_):
                                            var onlyName129: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName129 : LocaleString).add(suffixText);
                                        case Head(_):
                                            var onlyName130: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName130 : LocaleString).add(suffixText);
                                        case Aspect(_):
                                            var onlyName131: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName131 : LocaleString).add(suffixText);
                                        case BossRushStatueUnlock(_):
                                            var onlyName132: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                suffixText = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                suffixText = "";
                                            }
                                            var92 = var93 = (onlyName132 : LocaleString).add(suffixText);
                                    }
                                    var846 = langT10.untranslated("{" + var92 + "@SU}");
                                } else {
                                    var kind17: tool.InventItemKind = ii12.kind;
                                    switch (kind17) {
                                        case Weapon(_):
                                            var onlyName133: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName133 : LocaleString).add(var93);
                                        case Active(_):
                                            var onlyName134: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName134 : LocaleString).add(var93);
                                        case Talisman(_):
                                            var onlyName135: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName135 : LocaleString).add(var93);
                                        case BagItem(_):
                                            var onlyName136: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName136 : LocaleString).add(var93);
                                        case __D_Passive:
                                            var846 = "";
                                        case Consumable(_):
                                            var onlyName137: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName137 : LocaleString).add(var93);
                                        case PreciousLoot(_):
                                            var onlyName138: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName138 : LocaleString).add(var93);
                                        case Meta(_):
                                            var onlyName139: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName139 : LocaleString).add(var93);
                                        case Perk(_):
                                            var onlyName140: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName140 : LocaleString).add(var93);
                                        case Skin(_):
                                            var onlyName141: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName141 : LocaleString).add(var93);
                                        case Head(_):
                                            var onlyName142: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName142 : LocaleString).add(var93);
                                        case Aspect(_):
                                            var onlyName143: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName143 : LocaleString).add(var93);
                                        case BossRushStatueUnlock(_):
                                            var onlyName144: String = ii12.getOnlyName(useNeutralName2);
                                            var suffixText: String;
                                            if (ii12.hasLevels()) {
                                                var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var93 = "";
                                            }
                                            var846 = var92 = (onlyName144 : LocaleString).add(var93);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        nameText.set_text(var846);
        nameText.set_lineSpacing(-Std.int(this.get_pixelScale()*2.0));
        { var fullWid=this.wid;     var var1776: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 2);
            var var1781: Int = fullWid - Std.int(iconWeapon.get_pixelScale() * var1776);
            var var1782 = if (flowCD != null)
            flowCD.get_outerWidth()
            else
            0;
            nameText.maxWidthWanted = var1781 - var1782 - Std.int(this.get_pixelScale() * 2.0); }
        nameText.onResize();
        var var1795:String;{     var var1791: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 2);
            var var76 = Std.int(iconWeapon.get_pixelScale() * var1791);
            var1795="id_spacingIconName";     var guiById2: haxe.ds.StringMap<Dynamic> = Data.gui.byId;
            var v03: Null<Float> = (cast guiById2.get(var91 = var1795) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + var1795;
            }
            var var1807: Float = var76 + Std.int(this.get_pixelScale() * cast(v03, Float));
            var combined: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 12);
            var var1821: Float = (Std.int(iconWeapon.get_pixelScale()*combined) - Std.int(nameText.get_textHeight() * nameText.scaleY)) * 0.5;
            var rpPos12: Float = var1807;
            nameText.posChanged = true;
            nameText.x = rpPos12;
            var rpPos13: Float = var1821;
            nameText.posChanged = true;
            nameText.y = rpPos13; }
        var iconY=iconWeapon.y;     var sizeCombo:Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 12);
        var lastY: Float = iconY + Std.int(iconWeapon.get_pixelScale() * sizeCombo);
        var ii13: tool.InventItem = this.ii;
        if (ii13._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind23: tool.InventItemKind = ii13.kind;
            switch (kind23) {
                case Weapon(enumParam3642):
                    var92 = enumParam3642;
                    var91 = enumParam3642;
                case Active(enumParam3643):
                    var92 = enumParam3643;
                    var91 = enumParam3643;
                case Talisman(enumParam3644):
                    var92 = enumParam3644;
                    var91 = enumParam3644;
                case BagItem(enumParam3645):
                    var92 = enumParam3645;
                    var91 = enumParam3645;
                case __D_Passive:
                    var91 = null;
                case Consumable(enumParam3646):
                    var92 = enumParam3646;
                    var91 = enumParam3646;
                case PreciousLoot(enumParam3647):
                    var92 = enumParam3647;
                    var91 = enumParam3647;
                case Meta(enumParam3648):
                    var92 = enumParam3648;
                    var91 = enumParam3648;
                case Perk(enumParam3649):
                    var92 = enumParam3649;
                    var91 = enumParam3649;
                case Skin(enumParam3650):
                    var92 = enumParam3650;
                    var91 = enumParam3650;
                case Head(enumParam3651):
                    var92 = enumParam3651;
                    var91 = enumParam3651;
                case Aspect(enumParam3652):
                    var92 = enumParam3652;
                    var91 = enumParam3652;
                case BossRushStatueUnlock(enumParam3653):
                    var92 = enumParam3653;
                    var91 = enumParam3653;
            }
            ii13._itemData = dataItem10.byId.get(var91);
        }
        var var1841: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii13._itemData);
        if (var1841.group != 4 && var1841.group != 5 && var1841.group != 6) {
            var ii4: tool.InventItem = this.ii;
            if (ii4._itemData == null) {
                var dataItem11 = Data.item;
                var kind24 = ii4.kind;
                switch (kind24) {
                    case Weapon(enumParam3654):
                        var92 = enumParam3654;
                        var91 = enumParam3654;
                    case Active(enumParam3655):
                        var92 = enumParam3655;
                        var91 = enumParam3655;
                    case Talisman(enumParam3656):
                        var92 = enumParam3656;
                        var91 = enumParam3656;
                    case BagItem(enumParam3657):
                        var92 = enumParam3657;
                        var91 = enumParam3657;
                    case __D_Passive:
                        var91 = null;
                    case Consumable(enumParam3658):
                        var92 = enumParam3658;
                        var91 = enumParam3658;
                    case PreciousLoot(enumParam3659):
                        var92 = enumParam3659;
                        var91 = enumParam3659;
                    case Meta(enumParam3660):
                        var92 = enumParam3660;
                        var91 = enumParam3660;
                    case Perk(enumParam3661):
                        var92 = enumParam3661;
                        var91 = enumParam3661;
                    case Skin(enumParam3662):
                        var92 = enumParam3662;
                        var91 = enumParam3662;
                    case Head(enumParam3663):
                        var92 = enumParam3663;
                        var91 = enumParam3663;
                    case Aspect(enumParam3664):
                        var92 = enumParam3664;
                        var91 = enumParam3664;
                    case BossRushStatueUnlock(enumParam3665):
                        var92 = enumParam3665;
                        var91 = enumParam3665;
                }
                ii4._itemData = dataItem11.byId.get(var91);
            }
            var var1852: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii4._itemData);
            var1857 = var1852.group == 0 || var1852.group == 1 || var1852.group == 2 || var1852.group == 3;
        } else {
            var1857 = true;
        }
        if (!var1857) {
            var ii14: tool.InventItem = this.ii;
            if (ii14._itemData == null) {
                var dataItem12 = Data.item;
                var kind25 = ii14.kind;
                switch (kind25) {
                    case Weapon(enumParam3666):
                        var92 = enumParam3666;
                        var91 = enumParam3666;
                    case Active(enumParam3667):
                        var92 = enumParam3667;
                        var91 = enumParam3667;
                    case Talisman(enumParam3668):
                        var92 = enumParam3668;
                        var91 = enumParam3668;
                    case BagItem(enumParam3669):
                        var92 = enumParam3669;
                        var91 = enumParam3669;
                    case __D_Passive:
                        var91 = null;
                    case Consumable(enumParam3670):
                        var92 = enumParam3670;
                        var91 = enumParam3670;
                    case PreciousLoot(enumParam3671):
                        var92 = enumParam3671;
                        var91 = enumParam3671;
                    case Meta(enumParam3672):
                        var92 = enumParam3672;
                        var91 = enumParam3672;
                    case Perk(enumParam3673):
                        var92 = enumParam3673;
                        var91 = enumParam3673;
                    case Skin(enumParam3674):
                        var92 = enumParam3674;
                        var91 = enumParam3674;
                    case Head(enumParam3675):
                        var92 = enumParam3675;
                        var91 = enumParam3675;
                    case Aspect(enumParam3676):
                        var92 = enumParam3676;
                        var91 = enumParam3676;
                    case BossRushStatueUnlock(enumParam3677):
                        var92 = enumParam3677;
                        var91 = enumParam3677;
                }
                ii14._itemData = dataItem12.byId.get(var91);
            }
            var250 = ii14._itemData.group == 7;
        } else {
            var250 = true;
        }
        if (var250) {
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
                var var1884:Int;        if (outlineBox != null) {
                    var1884 = Std.int(this.get_pixelScale() * 2.0);
                } else {
                    var1884 = 0;
                }
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    var frameData5 = hSprite4.frameData;
                    hSprite4.rawTile.setPosition(frameData5.x, frameData5.y);
                    hSprite4.rawTile.setSize(frameData5.wid, frameData5.hei);
                    var realX2:Float = frameData5.realX;
                    var var245:Float = frameData5.realY;
                    var realWid6:Float = frameData5.realWid;
                    var realHei6:Float = frameData5.realHei;
                    var1902 = new h2d.col.IPoint();
                    var rpPivot11 = hSprite4.pivot;
                    if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                        var1902.x = -Std.int(hSprite4.pivot.coordX + realX2);
                        var1902.y = -Std.int(hSprite4.pivot.coordY + var245);
                    } else {
                        var rpPivot12 = hSprite4.pivot;
                        if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                            var1902.x = -Std.int(realWid6 * hSprite4.pivot.centerFactorX + realX2);
                            var1902.y = -Std.int(realHei6 * hSprite4.pivot.centerFactorY + var245);
                        }
                    }
                } else {
                    var rawTileWidth:Float = hSprite4.rawTile.width;
                    var var245:Float = hSprite4.rawTile.height;
                    var1902 = new h2d.col.IPoint();
                    var rpPivot13 = hSprite4.pivot;
                    if (!rpPivot13.isUndefined && !rpPivot13.usingFactor) {
                        var1902.x = -Std.int(hSprite4.pivot.coordX);
                        var1902.y = -Std.int(hSprite4.pivot.coordY);
                    } else {
                        var rpPivot14 = hSprite4.pivot;
                        if (!rpPivot14.isUndefined && rpPivot14.usingFactor) {
                            var1902.x = -Std.int(rawTileWidth * hSprite4.pivot.centerFactorX);
                            var1902.y = -Std.int(var245 * hSprite4.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = var1902.x;
                mainInfoBg.rawTile.dy = var1902.y;
                mainInfoBg.posChanged = true;
                var rpPos14: Float = (wid2 - var1884) / mainInfoBg.rawTile.width;
                mainInfoBg.scaleX = rpPos14; }
            var mainInfoBgRawTile:h2d.Tile;{         var var1974: Int = Std.int(this.get_pixelScale() * 27.0);
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    var frameData6 = hSprite4.frameData;
                    hSprite4.rawTile.setPosition(frameData6.x, frameData6.y);
                    hSprite4.rawTile.setSize(frameData6.wid, frameData6.hei);
                    var var245:Float = frameData6.realX;
                    var realY6:Float = frameData6.realY;
                    var realWid7:Float = frameData6.realWid;
                    var realHei7:Float = frameData6.realHei;
                    var1993 = new h2d.col.IPoint();
                    var rpPivot15 = hSprite4.pivot;
                    if (!rpPivot15.isUndefined && !rpPivot15.usingFactor) {
                        var1993.x = -Std.int(hSprite4.pivot.coordX + var245);
                        var1993.y = -Std.int(hSprite4.pivot.coordY + realY6);
                    } else {
                        var rpPivot16 = hSprite4.pivot;
                        if (!rpPivot16.isUndefined && rpPivot16.usingFactor) {
                            var1993.x = -Std.int(realWid7 * hSprite4.pivot.centerFactorX + var245);
                            var1993.y = -Std.int(realHei7 * hSprite4.pivot.centerFactorY + realY6);
                        }
                    }
                } else {
                    var var245:Float = hSprite4.rawTile.width;
                    var rawTileHeight4:Float = hSprite4.rawTile.height;
                    var1993 = new h2d.col.IPoint();
                    var rpPivot17 = hSprite4.pivot;
                    if (!rpPivot17.isUndefined && !rpPivot17.usingFactor) {
                        var1993.x = -Std.int(hSprite4.pivot.coordX);
                        var1993.y = -Std.int(hSprite4.pivot.coordY);
                    } else {
                        var rpPivot18 = hSprite4.pivot;
                        if (!rpPivot18.isUndefined && rpPivot18.usingFactor) {
                            var1993.x = -Std.int(var245 * hSprite4.pivot.centerFactorX);
                            var1993.y = -Std.int(rawTileHeight4 * hSprite4.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = var1993.x;
                mainInfoBg.rawTile.dy = var1993.y;
                mainInfoBg.posChanged = true;
                mainInfoBg.scaleY=(var1974:Float)/(mainInfoBgRawTile=mainInfoBg.rawTile).height; }
            mainInfoBg.alpha = 0.15;
            {var var245:Float;         if (outlineBox != null) {
                    var245 = Std.int(this.get_pixelScale());
                } else {
                    var245 = 0.0;
                }
                var rpPos15: Float = var245;
                mainInfoBg.posChanged = true;
                mainInfoBg.x = rpPos15;
                var rpPos16: Float = lastY;
                mainInfoBg.posChanged = true;
                mainInfoBg.y = rpPos16; }
            this.colorize(mainInfoBg, 16750592, 8487297, 11714781);
            var flowTierInfo: h2d.Flow = new h2d.Flow(this);
            flowTierInfo.set_isVertical(false);
            flowTierInfo.set_verticalAlign(h2d.FlowAlign.Middle);
            flowTierInfo.set_horizontalSpacing(Std.int(2.0 * this.get_pixelScale()));
            var ii15: tool.InventItem = this.ii;
            if (ii15.hasAffix("BrutalityUp")) {
                var2082 = true;
            } else {
                if (ii15.hasAffix("SurvivalUp")) {
                    var2082 = true;
                } else {
                    if (ii15.hasAffix("TacticUp")) {
                        var2082 = true;
                    } else {
                        var2082 = ii15.hasAffix("ColorlessUp");
                    }
                }
            }
            if (var2082) {
                var ii5 = this.ii; var key2830="ColorlessUp";
                var var2089 = 0;
                for (var244 in 0...ii5.affixes.length) {
                    if (ii5.affixes[var244] == key2830) {
                        var2089++;
                    }
                }
                if (var2089 > 0) {
                    var var91 = pr.Game.ME.hero.inventory.getMainTier(false);
                    switch (var91) {
                        case "Brutality":
                            get2 = Data.truelle.byId.get("ColorlessBrutality");
                            tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                            mainInfoBgRawTile = tile;
                        case "Survival":
                            get3 = Data.truelle.byId.get("ColorlessSurvival");
                            tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                            mainInfoBgRawTile = tile;
                        case "Tactic":
                            get4 = Data.truelle.byId.get("ColorlessTactic");
                            tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                            mainInfoBgRawTile = tile;
                        default:
                    }
                    bmp = new h2d.Bitmap(mainInfoBgRawTile, null);
                    var var245 = this.get_pixelScale();
                    var rpPos17: Float = var245;
                    bmp.posChanged = true;
                    bmp.scaleX = rpPos17;
                    var rpPos18: Float = var245;
                    bmp.posChanged = true;
                    bmp.scaleY = rpPos18;
                    flowTierInfo.addChild(bmp);
                    var langT13 = Lang.t;
                    var ii6 = this.ii; var key2867="ColorlessUp";
                    var var2180 = 0;
                    for (var257 in 0...ii6.affixes.length) {
                        if (ii6.affixes[var257] == key2867) {
                            var2180++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT13.untranslated(var2180), null, null, null));
                }
                var ii16 = this.ii;
                var91="BrutalityUp";
                var var2191 = 0;
                for (var257 in 0...ii16.affixes.length) {
                    if (ii16.affixes[var257] == var91) {
                        var2191++;
                    }
                }
                if (var2191 > 0) {
                    bmp1 = Icon.createItemIcon("BrutalityUp", null);
                    var var245 = this.get_pixelScale();
                    var rpPos19: Float = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleX = rpPos19;
                    var rpPos20: Float = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleY = rpPos20;
                    flowTierInfo.addChild(bmp1);
                    var langT14 = Lang.t;
                    var ii7 = this.ii; var key2899="BrutalityUp";
                    var var2203 = 0;
                    for (var2205 in 0...ii7.affixes.length) {
                        if (ii7.affixes[var2205] == key2899) {
                            var2203++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT14.untranslated(var2203), null, null, null));
                }
                var ii17 = this.ii;
                var key2911=var92="TacticUp";
                var var2215 = 0;
                for (var2217 in 0...ii17.affixes.length) {
                    if (ii17.affixes[var2217] == key2911) {
                        var2215++;
                    }
                }
                if (var2215 > 0) {
                    if (flowTierInfo.children.length > 0) {
                        flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                    }
                    bmp1 = Icon.createItemIcon("TacticUp", null);
                    var var245 = this.get_pixelScale();
                    var rpPos21: Float = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleX = rpPos21;
                    var rpPos22: Float = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleY = rpPos22;
                    flowTierInfo.addChild(bmp1);
                    var langT15 = Lang.t;
                    var ii8 = this.ii; var key2934="TacticUp";
                    var var244 = 0;
                    for (var2231 in 0...ii8.affixes.length) {
                        if (ii8.affixes[var2231] == key2934) {
                            var244++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT15.untranslated(var244), null, null, null));
                }
                var ii18 = this.ii;
                var key2946=var93="SurvivalUp";
                var var244 = 0;
                for (var2245 in 0...ii18.affixes.length) {
                    if (ii18.affixes[var2245] == key2946) {
                        var244++;
                    }
                }
                if (var244 > 0) {
                    if (flowTierInfo.children.length > 0) {
                        flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                    }
                    bmp1 = Icon.createItemIcon("SurvivalUp", null);
                    var var245 = this.get_pixelScale();
                    var rpPos23: Float = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleX = rpPos23;
                    var rpPos24: Float = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleY = rpPos24;
                    flowTierInfo.addChild(bmp1);
                    var langT16 = Lang.t;
                    var ii9 = this.ii; var key2969="SurvivalUp";
                    var var257 = 0;
                    for (var2265 in 0...ii9.affixes.length) {
                        if (ii9.affixes[var2265] == key2969) {
                            var257++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT16.untranslated(var257), null, null, null));
                }
                flowTierInfo.reflow();
                var var2280:Float = Std.int(this.wid - 4.0 * this.get_pixelScale() - flowTierInfo.get_outerWidth());
                var var257:Float = Std.int(43.5 * this.get_pixelScale() - flowTierInfo.get_outerHeight() * 0.5);
                var rpPos25: Float = var2280;
                flowTierInfo.posChanged = true;
                flowTierInfo.x = rpPos25;
                var rpPos26: Float = var257;
                flowTierInfo.posChanged = true;
                flowTierInfo.y = rpPos26;
            }
            if (Main.ME.options.tierIcons && (this.mainTier != null || this.ii.hasAffix("Colorless"))) {
                if (this.ii.hasAffix("Colorless") && pr.Game.ME != null) {
                    tier = pr.Game.ME.hero.inventory.getMainTier(false);
                } else {
                    tier = this.mainTier;
                }
                var flowTierType = new h2d.Flow(this);
                flowTierType.set_isVertical(true);
                flowTierType.set_horizontalAlign(h2d.FlowAlign.Middle);
                bmp2 = new TierIcon(tier, null);
                { var var245=this.get_pixelScale()*0.6*Main.ME.options.itemNameTextScale;
                    var rpPos27: Float = var245;
                    bmp2.posChanged = true;
                    bmp2.scaleX = rpPos27;
                    var rpPos28: Float = var245;
                    bmp2.posChanged = true;
                    bmp2.scaleY = rpPos28; }
                flowTierType.addChild(bmp2);
                var91 = Lang.getTierName(tier);
                text = Assets.makeText(var91, null, null, flowTierType);
                text.customScale = Main.ME.options.itemNameTextScale;
                if (flowTierInfo.children.length > 0) {
                    flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                }
                flowTierInfo.addChild(flowTierType);
                var var2338:Float = Std.int(this.wid - 4.0 * this.get_pixelScale() - flowTierInfo.get_outerWidth());
                var var2347:Float = Std.int(43.5 * this.get_pixelScale() - flowTierInfo.get_outerHeight() * 0.5);
                var rpPos29: Float = var2338;
                flowTierInfo.posChanged = true;
                flowTierInfo.x = rpPos29;
                var rpPos30: Float = var2347;
                flowTierInfo.posChanged = true;
                flowTierInfo.y = rpPos30;
            }
            var mainInfo: Text = new Text(this, false, null, Main.ME.options.itemNameTextScale, null, null);
            {mainInfo.maxWidthWanted=this.wid-Std.int(this.get_pixelScale()*6.0)-(flowTierInfo!=null?flowTierInfo.get_outerWidth():0);
                mainInfo.onResize();}
            mainInfo.set_textColor(16777215);
            this.setWeaponMainInfo(mainInfo);
            {         var var2373: Float = Std.int(this.get_pixelScale() * 3.0);
                var var2377: Int = Std.int(this.get_pixelScale() * 43.5);
                var measuredHeight=mainInfo.get_textHeight() * mainInfo.scaleY;
                var var2384:Float=var2377 - Std.int(measuredHeight) * 0.5;
                var rpPos31: Float = var2373;
                mainInfo.posChanged = true;
                mainInfo.x = rpPos31;
                var rpPos32: Float = var2384;
                mainInfo.posChanged = true;
                mainInfo.y = rpPos32; }
            var mainInfoBgScaleY: Float = mainInfoBg.scaleY;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                mainInfoBgFrameData = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData.x, mainInfoBgFrameData.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData.wid, mainInfoBgFrameData.hei);
                var realX3:Float = mainInfoBgFrameData.realX;
                var realY7:Float = mainInfoBgFrameData.realY;
                var realWid8:Float = mainInfoBgFrameData.realWid;
                var realHei8:Float = mainInfoBgFrameData.realHei;
                var2407 = new h2d.col.IPoint();
                var rpPivot19 = mainInfoBg.pivot;
                if (!rpPivot19.isUndefined && !rpPivot19.usingFactor) {
                    var2407.x = -Std.int(mainInfoBg.pivot.coordX + realX3);
                    var2407.y = -Std.int(mainInfoBg.pivot.coordY + realY7);
                } else {
                    var rpPivot20 = mainInfoBg.pivot;
                    if (!rpPivot20.isUndefined && rpPivot20.usingFactor) {
                        var2407.x = -Std.int(realWid8 * mainInfoBg.pivot.centerFactorX + realX3);
                        var2407.y = -Std.int(realHei8 * mainInfoBg.pivot.centerFactorY + realY7);
                    }
                }
            } else {
                var rawTileWidth2:Float = mainInfoBg.rawTile.width;
                var rawTileHeight5:Float = mainInfoBg.rawTile.height;
                var2407 = new h2d.col.IPoint();
                var rpPivot21 = mainInfoBg.pivot;
                if (!rpPivot21.isUndefined && !rpPivot21.usingFactor) {
                    var2407.x = -Std.int(mainInfoBg.pivot.coordX);
                    var2407.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot22 = mainInfoBg.pivot;
                    if (!rpPivot22.isUndefined && rpPivot22.usingFactor) {
                        var2407.x = -Std.int(rawTileWidth2 * mainInfoBg.pivot.centerFactorX);
                        var2407.y = -Std.int(rawTileHeight5 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = var2407.x;
            mainInfoBg.rawTile.dy = var2407.y;
            var var2466: Float = mainInfoBgScaleY * mainInfoBg.rawTile.height;
            if (var2466 < (Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0))) {
                var var2481 = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
                var var278 = mainInfoBg.scaleY;
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    mainInfoBgFrameData2 = mainInfoBg.frameData;
                    mainInfoBg.rawTile.setPosition(mainInfoBgFrameData2.x, mainInfoBgFrameData2.y);
                    mainInfoBg.rawTile.setSize(mainInfoBgFrameData2.wid, mainInfoBgFrameData2.hei);
                    var var279:Float = mainInfoBgFrameData2.realX;
                    var realY2:Float = mainInfoBgFrameData2.realY;
                    var realWid2:Float = mainInfoBgFrameData2.realWid;
                    var realHei3:Float = mainInfoBgFrameData2.realHei;
                    var2489 = new h2d.col.IPoint();
                    var rpPivot23 = mainInfoBg.pivot;
                    if (!rpPivot23.isUndefined && !rpPivot23.usingFactor) {
                        var2489.x = -Std.int(mainInfoBg.pivot.coordX + var279);
                        var2489.y = -Std.int(mainInfoBg.pivot.coordY + realY2);
                    } else {
                        var rpPivot24 = mainInfoBg.pivot;
                        if (!rpPivot24.isUndefined && rpPivot24.usingFactor) {
                            var2489.x = -Std.int(realWid2 * mainInfoBg.pivot.centerFactorX + var279);
                            var2489.y = -Std.int(realHei3 * mainInfoBg.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var var279:Float = mainInfoBg.rawTile.width;
                    var rawTileHeight6:Float = mainInfoBg.rawTile.height;
                    var2489 = new h2d.col.IPoint();
                    var rpPivot25 = mainInfoBg.pivot;
                    if (!rpPivot25.isUndefined && !rpPivot25.usingFactor) {
                        var2489.x = -Std.int(mainInfoBg.pivot.coordX);
                        var2489.y = -Std.int(mainInfoBg.pivot.coordY);
                    } else {
                        var rpPivot26 = mainInfoBg.pivot;
                        if (!rpPivot26.isUndefined && rpPivot26.usingFactor) {
                            var2489.x = -Std.int(var279 * mainInfoBg.pivot.centerFactorX);
                            var2489.y = -Std.int(rawTileHeight6 * mainInfoBg.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = var2489.x;
                mainInfoBg.rawTile.dy = var2489.y;
                var heightDiff = var2481 - var278 * mainInfoBg.rawTile.height;
                {var var257 = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
                    if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                        mainInfoBgFrameData3 = mainInfoBg.frameData;
                        mainInfoBg.rawTile.setPosition(mainInfoBgFrameData3.x, mainInfoBgFrameData3.y);
                        mainInfoBg.rawTile.setSize(mainInfoBgFrameData3.wid, mainInfoBgFrameData3.hei);
                        var realX4:Float = mainInfoBgFrameData3.realX;
                        var realY8:Float = mainInfoBgFrameData3.realY;
                        var realWid9:Float = mainInfoBgFrameData3.realWid;
                        var realHei9:Float = mainInfoBgFrameData3.realHei;
                        var2561 = new h2d.col.IPoint();
                        var rpPivot27 = mainInfoBg.pivot;
                        if (!rpPivot27.isUndefined && !rpPivot27.usingFactor) {
                            var2561.x = -Std.int(mainInfoBg.pivot.coordX + realX4);
                            var2561.y = -Std.int(mainInfoBg.pivot.coordY + realY8);
                        } else {
                            var rpPivot28 = mainInfoBg.pivot;
                            if (!rpPivot28.isUndefined && rpPivot28.usingFactor) {
                                var2561.x = -Std.int(realWid9 * mainInfoBg.pivot.centerFactorX + realX4);
                                var2561.y = -Std.int(realHei9 * mainInfoBg.pivot.centerFactorY + realY8);
                            }
                        }
                    } else {
                        var rawTileWidth3:Float = mainInfoBg.rawTile.width;
                        var rawTileHeight7:Float = mainInfoBg.rawTile.height;
                        var2561 = new h2d.col.IPoint();
                        var rpPivot29 = mainInfoBg.pivot;
                        if (!rpPivot29.isUndefined && !rpPivot29.usingFactor) {
                            var2561.x = -Std.int(mainInfoBg.pivot.coordX);
                            var2561.y = -Std.int(mainInfoBg.pivot.coordY);
                        } else {
                            var rpPivot30 = mainInfoBg.pivot;
                            if (!rpPivot30.isUndefined && rpPivot30.usingFactor) {
                                var2561.x = -Std.int(rawTileWidth3 * mainInfoBg.pivot.centerFactorX);
                                var2561.y = -Std.int(rawTileHeight7 * mainInfoBg.pivot.centerFactorY);
                            }
                        }
                    }
                    mainInfoBg.rawTile.dx = var2561.x;
                    mainInfoBg.rawTile.dy = var2561.y;
                    mainInfoBg.posChanged = true;
                    var rpPos33: Float = var257 / mainInfoBg.rawTile.height;
                    mainInfoBg.scaleY = rpPos33;}
                { var var2632:Float = mainInfo.y + Std.int(this.get_pixelScale() * 3.0);
                    var rpPos34: Float = var2632;
                    mainInfo.posChanged = true;
                    mainInfo.y = rpPos34; }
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
                        var2646 = new h2d.col.IPoint();
                        var rpPivot31 = titleBg.pivot;
                        if (!rpPivot31.isUndefined && !rpPivot31.usingFactor) {
                            var2646.x = -Std.int(titleBg.pivot.coordX + realX5);
                            var2646.y = -Std.int(titleBg.pivot.coordY + realY9);
                        } else {
                            var rpPivot32 = titleBg.pivot;
                            if (!rpPivot32.isUndefined && rpPivot32.usingFactor) {
                                var2646.x = -Std.int(realWid10 * titleBg.pivot.centerFactorX + realX5);
                                var2646.y = -Std.int(realHei10 * titleBg.pivot.centerFactorY + realY9);
                            }
                        }
                    } else {
                        var rawTileWidth4:Float = titleBg.rawTile.width;
                        var rawTileHeight8:Float = titleBg.rawTile.height;
                        var2646 = new h2d.col.IPoint();
                        var rpPivot33 = titleBg.pivot;
                        if (!rpPivot33.isUndefined && !rpPivot33.usingFactor) {
                            var2646.x = -Std.int(titleBg.pivot.coordX);
                            var2646.y = -Std.int(titleBg.pivot.coordY);
                        } else {
                            var rpPivot34 = titleBg.pivot;
                            if (!rpPivot34.isUndefined && rpPivot34.usingFactor) {
                                var2646.x = -Std.int(rawTileWidth4 * titleBg.pivot.centerFactorX);
                                var2646.y = -Std.int(rawTileHeight8 * titleBg.pivot.centerFactorY);
                            }
                        }
                    }
                    titleBg.rawTile.dx = var2646.x;
                    titleBg.rawTile.dy = var2646.y;
                    titleBg.posChanged = true;
                    var rpPos35: Float = titleBgScaleY + heightDiff / titleBg.rawTile.height;
                    titleBg.scaleY = rpPos35;
                }
            }
            var mainInfoBgScaleY2: Float = mainInfoBg.scaleY;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                mainInfoBgFrameData4 = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData4.x, mainInfoBgFrameData4.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData4.wid, mainInfoBgFrameData4.hei);
                var var253:Float = mainInfoBgFrameData4.realX;
                var var278:Float = mainInfoBgFrameData4.realY;
                var var279:Float = mainInfoBgFrameData4.realWid;
                var realHei11:Float = mainInfoBgFrameData4.realHei;
                var2714 = new h2d.col.IPoint();
                var rpPivot35 = mainInfoBg.pivot;
                if (!rpPivot35.isUndefined && !rpPivot35.usingFactor) {
                    var2714.x = -Std.int(mainInfoBg.pivot.coordX + var253);
                    var2714.y = -Std.int(mainInfoBg.pivot.coordY + var278);
                } else {
                    var rpPivot36 = mainInfoBg.pivot;
                    if (!rpPivot36.isUndefined && rpPivot36.usingFactor) {
                        var2714.x = -Std.int(var279 * mainInfoBg.pivot.centerFactorX + var253);
                        var2714.y = -Std.int(realHei11 * mainInfoBg.pivot.centerFactorY + var278);
                    }
                }
            } else {
                var var253:Float = mainInfoBg.rawTile.width;
                var var278:Float = mainInfoBg.rawTile.height;
                var2714 = new h2d.col.IPoint();
                var rpPivot37 = mainInfoBg.pivot;
                if (!rpPivot37.isUndefined && !rpPivot37.usingFactor) {
                    var2714.x = -Std.int(mainInfoBg.pivot.coordX);
                    var2714.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    var rpPivot38 = mainInfoBg.pivot;
                    if (!rpPivot38.isUndefined && rpPivot38.usingFactor) {
                        var2714.x = -Std.int(var253 * mainInfoBg.pivot.centerFactorX);
                        var2714.y = -Std.int(var278 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = var2714.x;
            mainInfoBg.rawTile.dy = var2714.y;
            lastY += mainInfoBgScaleY2 * mainInfoBg.rawTile.height;
        }
        lastY += Std.int(this.get_pixelScale() * 3.0);
        this.scrollableMask = new h2d.Mask(this.wid - Std.int(this.get_pixelScale() * 6.0), Std.int(this.hei - lastY) + Std.int(this.get_pixelScale()), this);
        {     var scrollableMask2: h2d.Mask = this.scrollableMask;
            var var244 = Std.int(this.get_pixelScale() * 3.0);
            var rpPos36: Float = var244;
            scrollableMask2.posChanged = true;
            scrollableMask2.x = rpPos36;
            var rpPos37: Float = lastY;
            scrollableMask2.posChanged = true;
            scrollableMask2.y = rpPos37; }
        this.scrollableContent = new h2d.Layers(this.scrollableMask);
        {     var scrollableContent2: h2d.Layers = this.scrollableContent;
            scrollableContent2.posChanged = true;
            var rpPos38: Float = 0.0;
            scrollableContent2.x = rpPos38;
            scrollableContent2.posChanged = true;
            var rpPos39: Float = 0.0;
            scrollableContent2.y = rpPos39; }
        var lastScrollableY: Float = Std.int(this.get_pixelScale() * 2.0);
        var descInfo: Text = null;
        var ii19: tool.InventItem = this.ii;
        if (ii19._itemData == null) {
            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind26: tool.InventItemKind = ii19.kind;
            switch (kind26) {
                case Weapon(var2818):
                    var92 = var2818;
                    var91 = var2818;
                case Active(var2819):
                    var92 = var2819;
                    var91 = var2819;
                case Talisman(var2820):
                    var92 = var2820;
                    var91 = var2820;
                case BagItem(var2821):
                    var92 = var2821;
                    var91 = var2821;
                case __D_Passive:
                    var91 = null;
                case Consumable(var2823):
                    var92 = var2823;
                    var91 = var2823;
                case PreciousLoot(var2824):
                    var92 = var2824;
                    var91 = var2824;
                case Meta(var2825):
                    var92 = var2825;
                    var91 = var2825;
                case Perk(var2826):
                    var92 = var2826;
                    var91 = var2826;
                case Skin(var2827):
                    var92 = var2827;
                    var91 = var2827;
                case Head(var2828):
                    var92 = var2828;
                    var91 = var2828;
                case Aspect(var2829):
                    var92 = var2829;
                    var91 = var2829;
                case BossRushStatueUnlock(var2830):
                    var92 = var2830;
                    var91 = var2830;
            }
            ii19._itemData = dataItem13.byId.get(var91);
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
                        var93 = enumParam3678;
                        var92 = enumParam3678;
                    case Active(enumParam3679):
                        var93 = enumParam3679;
                        var92 = enumParam3679;
                    case Talisman(enumParam3680):
                        var93 = enumParam3680;
                        var92 = enumParam3680;
                    case BagItem(enumParam3681):
                        var93 = enumParam3681;
                        var92 = enumParam3681;
                    case __D_Passive:
                        var92 = null;
                    case Consumable(enumParam3682):
                        var93 = enumParam3682;
                        var92 = enumParam3682;
                    case PreciousLoot(enumParam3683):
                        var93 = enumParam3683;
                        var92 = enumParam3683;
                    case Meta(enumParam3684):
                        var93 = enumParam3684;
                        var92 = enumParam3684;
                    case Perk(enumParam3685):
                        var93 = enumParam3685;
                        var92 = enumParam3685;
                    case Skin(enumParam3686):
                        var93 = enumParam3686;
                        var92 = enumParam3686;
                    case Head(enumParam3687):
                        var93 = enumParam3687;
                        var92 = enumParam3687;
                    case Aspect(enumParam3688):
                        var93 = enumParam3688;
                        var92 = enumParam3688;
                    case BossRushStatueUnlock(enumParam3689):
                        var93 = enumParam3689;
                        var92 = enumParam3689;
                }
                var itemData:{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }=cast dataItem14.byId.get(var92); var tags=(cast itemData.synergy : Array<{ var tag: String; var trigger: Bool; }>); var syIndex=0; while(syIndex<tags.length){var index=syIndex++; var synergy = tags[index];
                    var93 = SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                    t = t + var93;
                }
            }
            var92 = this.ii.getGameplayDesc(null);
            t1 = t + var92;
            var91=descInfo.set_text(t1);
            {         descInfo.posChanged = true;
                var rpPos40: Float = 0.0;
                descInfo.x = rpPos40;
                var rpPos41: Float = lastScrollableY;
                descInfo.posChanged = true;
                descInfo.y = rpPos41; }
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
                        var91 = enumParam3690;
                    case Active(enumParam3691):
                        var91 = enumParam3691;
                    case Talisman(enumParam3692):
                        var91 = enumParam3692;
                    case BagItem(enumParam3693):
                        var91 = enumParam3693;
                    case __D_Passive:
                        var91 = null;
                    case Consumable(enumParam3694):
                        var91 = enumParam3694;
                    case PreciousLoot(enumParam3695):
                        var91 = enumParam3695;
                    case Meta(enumParam3696):
                        var91 = enumParam3696;
                    case Perk(enumParam3697):
                        var91 = enumParam3697;
                    case Skin(enumParam3698):
                        var91 = enumParam3698;
                    case Head(enumParam3699):
                        var91 = enumParam3699;
                    case Aspect(enumParam3700):
                        var91 = enumParam3700;
                    case BossRushStatueUnlock(enumParam3701):
                        var91 = enumParam3701;
                }
                ii20._itemData = dataItem15.byId.get(var91);
            }
            var293 = ii20._itemData.group != 7;
        } else {
            var293 = false;
        }
        if (var293) {
            var var2893: Null<Int> = 0;
            var var2894: Null<Float> = cast 1;
            var var25: Null<Float> = cast 1;
            var zzSmooth4:Null<Bool>=null;         var scrollableContent3: h2d.Object<Dynamic> = this.scrollableContent;
            if (var25 == null) {
                var25 = 0.0;
            }
            if (var2894 == null) {
                var2894 = 0.0;
            }
            if (var2893 == null) {
                var2893 = 0;
            }
            affixBg = new HSprite(Assets.ui, "gradientBot", var2893);
            if (scrollableContent3 != null) {
                scrollableContent3.addChild(affixBg);
            }
            var affixBgPivot: SpritePivot = affixBg.pivot;
            affixBgPivot.centerFactorX = cast(var2894, Float);
            affixBgPivot.centerFactorY = cast(var25, Float);
            affixBgPivot.usingFactor = true;
            affixBgPivot.isUndefined = false;
            if (zzSmooth4 != null) {
                affixBg.smooth = zzSmooth4;
            }
            { var var257 = this.wid;
                if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                    affixBgFrameData = affixBg.frameData;
                    affixBg.rawTile.setPosition(affixBgFrameData.x, affixBgFrameData.y);
                    affixBg.rawTile.setSize(affixBgFrameData.wid, affixBgFrameData.hei);
                    var var278:Float = affixBgFrameData.realX;
                    var var279:Float = affixBgFrameData.realY;
                    var realWid11:Float = affixBgFrameData.realWid;
                    var realHei12:Float = affixBgFrameData.realHei;
                    var2923 = new h2d.col.IPoint();
                    var rpPivot39 = affixBg.pivot;
                    if (!rpPivot39.isUndefined && !rpPivot39.usingFactor) {
                        var2923.x = -Std.int(affixBg.pivot.coordX + var278);
                        var2923.y = -Std.int(affixBg.pivot.coordY + var279);
                    } else {
                        var rpPivot40 = affixBg.pivot;
                        if (!rpPivot40.isUndefined && rpPivot40.usingFactor) {
                            var2923.x = -Std.int(realWid11 * affixBg.pivot.centerFactorX + var278);
                            var2923.y = -Std.int(realHei12 * affixBg.pivot.centerFactorY + var279);
                        }
                    }
                } else {
                    var var278:Float = affixBg.rawTile.width;
                    var var279:Float = affixBg.rawTile.height;
                    var2923 = new h2d.col.IPoint();
                    var rpPivot41 = affixBg.pivot;
                    if (!rpPivot41.isUndefined && !rpPivot41.usingFactor) {
                        var2923.x = -Std.int(affixBg.pivot.coordX);
                        var2923.y = -Std.int(affixBg.pivot.coordY);
                    } else {
                        var rpPivot42 = affixBg.pivot;
                        if (!rpPivot42.isUndefined && rpPivot42.usingFactor) {
                            var2923.x = -Std.int(var278 * affixBg.pivot.centerFactorX);
                            var2923.y = -Std.int(var279 * affixBg.pivot.centerFactorY);
                        }
                    }
                }
                affixBg.rawTile.dx = var2923.x;
                affixBg.rawTile.dy = var2923.y;
                affixBg.posChanged = true;
                var rpPos42: Float = var257 / affixBg.rawTile.width;
                affixBg.scaleX = rpPos42; }
            { var var257 = Std.int(this.get_pixelScale() * 56.0);
                if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                    affixBgFrameData2 = affixBg.frameData;
                    affixBg.rawTile.setPosition(affixBgFrameData2.x, affixBgFrameData2.y);
                    affixBg.rawTile.setSize(affixBgFrameData2.wid, affixBgFrameData2.hei);
                    var var279:Float = affixBgFrameData2.realX;
                    var realY10:Float = affixBgFrameData2.realY;
                    var realWid12:Float = affixBgFrameData2.realWid;
                    var realHei13:Float = affixBgFrameData2.realHei;
                    var3009 = new h2d.col.IPoint();
                    var rpPivot43 = affixBg.pivot;
                    if (!rpPivot43.isUndefined && !rpPivot43.usingFactor) {
                        var3009.x = -Std.int(affixBg.pivot.coordX + var279);
                        var3009.y = -Std.int(affixBg.pivot.coordY + realY10);
                    } else {
                        var rpPivot44 = affixBg.pivot;
                        if (!rpPivot44.isUndefined && rpPivot44.usingFactor) {
                            var3009.x = -Std.int(realWid12 * affixBg.pivot.centerFactorX + var279);
                            var3009.y = -Std.int(realHei13 * affixBg.pivot.centerFactorY + realY10);
                        }
                    }
                } else {
                    var var279:Float = affixBg.rawTile.width;
                    var rawTileHeight9:Float = affixBg.rawTile.height;
                    var3009 = new h2d.col.IPoint();
                    var rpPivot45 = affixBg.pivot;
                    if (!rpPivot45.isUndefined && !rpPivot45.usingFactor) {
                        var3009.x = -Std.int(affixBg.pivot.coordX);
                        var3009.y = -Std.int(affixBg.pivot.coordY);
                    } else {
                        var rpPivot46 = affixBg.pivot;
                        if (!rpPivot46.isUndefined && rpPivot46.usingFactor) {
                            var3009.x = -Std.int(var279 * affixBg.pivot.centerFactorX);
                            var3009.y = -Std.int(rawTileHeight9 * affixBg.pivot.centerFactorY);
                        }
                    }
                }
                affixBg.rawTile.dx = var3009.x;
                affixBg.rawTile.dy = var3009.y;
                affixBg.posChanged = true;
                var rpPos43: Float = var257 / affixBg.rawTile.height;
                affixBg.scaleY = rpPos43; }
            affixBg.alpha = 0.08;
            { var var257 = this.wid;
                var pixelScale2: Int = Std.int(this.get_pixelScale()); var pos44:Float=var257-pixelScale2;
                var var3087: Float = lastScrollableY + this.hei - Std.int(this.get_pixelScale());
                var rpPos44: Float = pos44;
                affixBg.posChanged = true;
                affixBg.x = rpPos44;
                var rpPos45: Float = var3087;
                affixBg.posChanged = true;
                affixBg.y = rpPos45; }
            this.colorize(affixBg, 15514148, 12566463, 11714781);
        }
        var var3093: Array<String> = ([] : Array<String>);
        for (var3097 in this.ii.affixes) {
            var dataAffix = Data.affix;
            if ((cast dataAffix.byId.get(var3097) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).group != 0 && (cast Data.affix.byId.get(var3097) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).desc != null) {
                var3093.push(var3097);
            }
        }
        var a: Array<String> = var3093;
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
                    var var3133 = Std.int(this.get_pixelScale() * 6.0);
                    var rpPos46: Float = wid3 - var3133;
                    line.posChanged = true;
                    line.scaleX = rpPos46; }
                {             var var278 = this.get_pixelScale();
                    var rpPos47: Float = var278;
                    line.posChanged = true;
                    line.scaleY = rpPos47; }
                line.alpha = 0.2;
                {             line.posChanged = true;
                    var rpPos48: Float = 0.0;
                    line.x = rpPos48;
                    var rpPos49: Float = lastScrollableY;
                    line.posChanged = true;
                    line.y = rpPos49; }
                lastScrollableY += Std.int(this.get_pixelScale() * 3.0) + line.scaleY;
            }
            if (this.ii.hasTag("NoAmmoPerk")) {
                affixInfo = new Text(this.scrollableContent, false, null, Main.ME.options.itemDescTextScale, ImageVerticalAlign.Middle, null);
                affixInfo.set_textColor(cast(Text.COLORS.get("AF"), Int));
                {             affixInfo.maxWidthWanted = this.wid - Std.int(this.get_pixelScale() * 6.0);
                    affixInfo.onResize();}
                {             affixInfo.posChanged = true;
                    var rpPos50: Float = 0.0;
                    affixInfo.x = rpPos50;
                    var rpPos51: Float = lastScrollableY;
                    affixInfo.posChanged = true;
                    affixInfo.y = rpPos51; }
                var t = "";
                fromItem2 = tool.InventItem.fromItem("P_Ammo", null);
                var rpShortName = false;
                var kind28 = fromItem2.kind;
                switch (kind28) {
                    case Weapon(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);
                        if (fromItem2.hasLevels()) {
                            var93 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var93 = (var92 : LocaleString).add(var93);
                    case Active(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case Talisman(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case BagItem(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case __D_Passive:
                        var93 = "";
                    case Consumable(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case PreciousLoot(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case Meta(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case Perk(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case Skin(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case Head(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case Aspect(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                    case BossRushStatueUnlock(_):
                        var var92 = fromItem2.getOnlyName(rpShortName);var suffixText:String;
                        if (fromItem2.hasLevels()) {
                            suffixText = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            suffixText = "";
                        }
                        var93 = (var92 : LocaleString).add(suffixText);
                }
                var var92 = (t.length > 0 ? "\n" : "") + GetText.inlineL113(Lang.t, "Ne profite pas de la mutation {::m::@CL}.", { _m: var93 });
                t1 = t + var92;
                var91 = affixInfo.set_text(t1);
                lastScrollableY += Std.int(affixInfo.get_textHeight() * affixInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
            }
            var isLegendaryAffix: ((String) -> Bool) = function(k: String): Bool {
                var var11: String;
                if (!this.ii.hasAffix("Legendary")) {
                    return false;
                }
                var arg0Ii: tool.InventItem = this.ii;
                if (arg0Ii._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = arg0Ii.kind;
                    switch (kind2) {
                        case Weapon(enumParam43):
                            var11 = enumParam43;
                        case Active(enumParam44):
                            var11 = enumParam44;
                        case Talisman(enumParam45):
                            var11 = enumParam45;
                        case BagItem(enumParam46):
                            var11 = enumParam46;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam47):
                            var11 = enumParam47;
                        case PreciousLoot(enumParam48):
                            var11 = enumParam48;
                        case Meta(enumParam49):
                            var11 = enumParam49;
                        case Perk(enumParam50):
                            var11 = enumParam50;
                        case Skin(enumParam51):
                            var11 = enumParam51;
                        case Head(enumParam52):
                            var11 = enumParam52;
                        case Aspect(enumParam53):
                            var11 = enumParam53;
                        case BossRushStatueUnlock(enumParam54):
                            var11 = enumParam54;
                    }
                    arg0Ii._itemData = dataItem.byId.get(var11);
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
                var aSortPrio: Int = (isLegendaryAffix(a) ? 999 : (cast Data.affix.byId.get(a) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).sortPriority);
                var bSortPrio:Int = isLegendaryAffix(b) ? 999 : (cast Data.affix.byId.get(b) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).sortPriority;
                return -Reflect.compare(aSortPrio, bSortPrio);
            };
            var var316: ((String, String) -> Int) = (a, b) -> affixPriorityCompare(a, b);
            var3093.sort(var316);
            for (k in a) {
                var isLegendaryAffix1 = isLegendaryAffix(k);
                var affixInfo = new Text(this.scrollableContent,false,null,Main.ME.options.itemDescTextScale,ImageVerticalAlign.Middle,null);
                affixInfo.set_textColor(cast((Text.COLORS.get(isLegendaryAffix1?"LE":"AF"):Dynamic),Int));
                {             var wid4 = this.wid;
                    var pixelScale3 = this.get_pixelScale();
                    affixInfo.maxWidthWanted = wid4 - Std.int(pixelScale3 * 6.0); }
                affixInfo.onResize();
                {             affixInfo.posChanged = true;
                    var rpPos52: Float = 0.0;
                    affixInfo.x = rpPos52;
                    var rpPos53: Float = lastScrollableY;
                    affixInfo.posChanged = true;
                    affixInfo.y = rpPos53; }
                var t = "";
                var hasSynergyIcon = false;
                if (Main.ME.options.synergyFeedback) {
                    var dataAffix2 = Data.affix;
                    get6 = dataAffix2.byId.get(k);
                    var3308 = get6;
                    var tags = var3308.synergy; var syIndex=0; while(syIndex<tags.length){var index=syIndex++; var synergy = tags[index];
                        var var93 = SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                        var92 = t + var93;
                        t = var92;
                        hasSynergyIcon = true;
                    }
                }
                var icon:String; if (isLegendaryAffix1) {
                    icon="{iconAffectLegendary@img}";
                } else {
                    var dataAffix3 = Data.affix;
                    get7 = dataAffix3.byId.get(k);
                    var3321 = get7;
                    commonPropsIsBadAffix = var3321.commonProps.isBadAffix;
                    if (cast(commonPropsIsBadAffix, Bool)) {
                        icon="{iconNegativeAffix@img}";
                    } else {
                        var dataAffix4 = Data.affix;
                        get8 = dataAffix4.byId.get(k);
                        var92 = (cast get8 : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).id;
                        if (var92 == "QuadDamage") {
                            icon="{iconAffectQuad@img}";
                        } else {
                            var dataAffix5 = Data.affix;
                            get9 = dataAffix5.byId.get(k);
                            var92 = (cast get9 : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).id;
                            if (var92 == "DoubleDamage") {
                                icon="{iconAffectDouble@img}";
                            } else {
                                var dataAffix6 = Data.affix;
                                get10 = dataAffix6.byId.get(k);
                                if ((cast get10 : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).id == "Leech") {
                                    icon="{iconAffectLeech@img}";
                                } else {
                                    var dataAffix7 = Data.affix;
                                    if ((cast dataAffix7.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).group == 3) { icon="{iconRare@img}"; } else if(hasSynergyIcon) { icon=""; } else { icon="{iconAffix@img}"; }
                                }
                            }
                        }
                    }
                }
                var t1=t+icon;
                var affixDesc = this.ii.getAffixDesc(k);
                t1 = t1 + affixDesc;
                affixInfo.set_text(t1);
                var textHeight:Float = affixInfo.get_textHeight();
                lastScrollableY += Std.int(textHeight * affixInfo.scaleY);
            }
            lastScrollableY += Std.int(this.get_pixelScale() * 3.0);
        }
        this.scrollableContentHeight = lastScrollableY;
        if (this.isIngame) {
            var scrollableContentHeight2: Float = this.scrollableContentHeight;
            if (scrollableContentHeight2 > 0.0) {
                var var3366 = Std.int(scrollableContentHeight2 + 0.5);
                var3370 = (var3366 < scrollableContentHeight2 ? var3366 + 1 : var3366);
            } else {
                if (scrollableContentHeight2 < 0.0) {
                    var var3374 = Std.int(scrollableContentHeight2 - 0.5);
                    var3370 = (var3374 < scrollableContentHeight2 ? var3374 + 1 : var3374);
                } else {
                    var3370 = 0;
                }
            }
            this.scrollableMask.height = var3370;
        } else {
            if (this.scrollableMask == null) {
                var3381 = false;
            } else {
                var3381 = this.scrollableContentHeight > this.scrollableMask.height;
            }
            if (var3381) {
                clScroll = new ControlLabel([10, 12, 26, 27], Lang.t.untranslated(""), null, null, null, null);
                var var3419:Float = this.wid - clScroll.get_outerWidth() >> 1;
                var hei2 = this.hei;
                var outerHeight = clScroll.get_outerHeight(); var pos55:Float=hei2-outerHeight;
                var rpPos54: Float = var3419;
                clScroll.posChanged = true;
                clScroll.x = rpPos54;
                var rpPos55: Float = pos55;
                clScroll.posChanged = true;
                clScroll.y = rpPos55;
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
            flowButton.set_horizontalAlign(h2d.FlowAlign.Middle);
            flowButton.set_paddingTop(Std.int(this.get_pixelScale() * 3.0));
            super.addChild(flowButton);
            flowButton.addChild(new ControlLabel([6],this.buyValue!=null ? GetText.inlineL113(Lang.t,"Acheter",null) : GetText.inlineL113(Lang.t,"Prendre",null),false,null,false,null));
            var valid: Bool = true;
            if (this.sellValue != null) {
                clSell = new ControlLabel([6], GetText.inlineL113(Lang.t, "Recycler ({::v::@GO}{iconCoin@img})", { _v: this.sellValue }), true, null, false, null);
                flowButton.addChild(clSell);
            }
            flowButton.reflow();
            {         flowButton.posChanged = true;
                var rpPos56: Float = 0.0;
                flowButton.x = rpPos56;
                var rpPos57: Float = lastY;
                flowButton.posChanged = true;
                flowButton.y = rpPos57; }
            if (flowButton.get_outerWidth() >= this.wid) {
                valid = false;
            } else {
                var3511 = this.wid - flowButton.get_outerWidth() >> 1;
                var rpPos58: Float = var3511;
                flowButton.posChanged = true;
                flowButton.x = rpPos58;
            }
            this.hei = Std.int(flowButton.y + flowButton.get_outerHeight() + Std.int(this.get_pixelScale() * 2.0));
            if (this.ii.hasAffix("Legendary")) {
                var3530 = Std.int(this.get_pixelScale() * 112.0);
                hei3 = this.hei;
                var3532 = hei3 < var3530 ? var3530 : hei3;
                this.hei = var3532;
            }
            this.box.onResize(this.wid, this.hei);
            outlineBox.onResize(this.wid, this.hei);
            if (!valid) {
                pprocess2 = this.pprocess;
                var wid5:Float=this.wid;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var3545 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var3545 = hxd.Window.getInstance().get_width();
                }
                var limit:Float=var3545*0.4; var3547=wid5<limit;
            } else {
                var3547 = false;
            }
            if (var3547) {
                this.onResize(this.wid + Std.int(this.get_pixelScale() * 20.0));
            }
        }
    }

    public function setWeaponMainInfo(mainInfo: Text): Void {
        var var19: String;
        var var18: String;
        var baseDps: Int;
        var critDps: Int;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var ii7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var247: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var262: String;
        var var273: String;
        var var278: String;
        var var287: String;
        var ii8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var313: String;
        var langT: GetText;
        var ii2: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var343: String;
        var var345: String;
        var ii9: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var var373: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var385: Bool;
        var var398: String;
        var var157: String;
        var t: String = "";
        var getScaledValue: ((Dynamic, Int) -> Int) = function(_value: Dynamic, _tier: Int): Int {
        var typeof2: Type.ValueType;
        var var29: String;
        var var18: Array<Float>;
        var var44: Float;
        var var22: Float;
        var var54: Float;
        var var66: Float;
        var var79: Float;
        var var97: Float;
        var var113: Float;
        var var121: Float;
        var v: Float = 0.0;
        if (this.ii.hasTag("NoTierScaling")) {
            var var7: libs.Rand = null;
            var var30: Bool = false;
            if (_value == null) {
                v = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(_value);
                switch (typeof2) {
                    case TInt, TFloat:
                        v = cast(_value, Float);
                    case TBool:
                        v = (cast(_value, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var var18: Array<Float>;
                        var18 = _value;
                        if (var18.length == 1) {
                            if (var30 || Cdb.NO_RANDOM) {
                                v = var18[0];
                            } else {
                                var var44: Float = var18[0];
                                var var22: Float;
                                if (var7 == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var54: Float = (var7.seed * 16807.0) % 2147483647.0;
                                    var7.seed = var54;
                                    var22 = 0.9 + ((Std.int(var54) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var66: Float = var44 * var22;
                                v = (Type.typeof(var18[0]) == Type.ValueType.TInt ? Std.int((var66 > 0.0 ? var66 + 0.5 : (var66 < 0.0 ? var66 - 0.5 : 0.0))) : var66);
                            }
                        } else {
                            if (var30) {
                                v = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (var7 == null) {
                                    var var97: Float = var18[0];
                                    var var103: Float = var18[1];
                                    v = var97 + Math.random() * (var103 - var97);
                                } else {
                                    var var113: Float = var18[0];
                                    var var121: Float = (var7.seed * 16807.0) % 2147483647.0;
                                    var7.seed = var121;
                                    v = var113 + ((Std.int(var121) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var113);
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
                    var19 = var17;
                    var18 = var17;
                case Active(var57):
                    var19 = var57;
                    var18 = var57;
                case Talisman(var58):
                    var19 = var58;
                    var18 = var58;
                case BagItem(var59):
                    var19 = var59;
                    var18 = var59;
                case __D_Passive:
                    var18 = null;
                case Consumable(var61):
                    var19 = var61;
                    var18 = var61;
                case PreciousLoot(var62):
                    var19 = var62;
                    var18 = var62;
                case Meta(var63):
                    var19 = var63;
                    var18 = var63;
                case Perk(var64):
                    var19 = var64;
                    var18 = var64;
                case Skin(var65):
                    var19 = var65;
                    var18 = var65;
                case Head(var66):
                    var19 = var66;
                    var18 = var66;
                case Aspect(var67):
                    var19 = var67;
                    var18 = var67;
                case BossRushStatueUnlock(var68):
                    var19 = var68;
                    var18 = var68;
            }
            ii3._itemData = dataItem.byId.get(var18);
        }
        var var70: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii3._itemData);
        if (var70.group != 4 && var70.group != 5 && var70.group != 6) {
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
                    var19 = var83;
                    var18 = var83;
                case Active(var84):
                    var19 = var84;
                    var18 = var84;
                case Talisman(var85):
                    var19 = var85;
                    var18 = var85;
                case BagItem(var86):
                    var19 = var86;
                    var18 = var86;
                case __D_Passive:
                    var18 = null;
                case Consumable(var88):
                    var19 = var88;
                    var18 = var88;
                case PreciousLoot(var89):
                    var19 = var89;
                    var18 = var89;
                case Meta(var90):
                    var19 = var90;
                    var18 = var90;
                case Perk(var91):
                    var19 = var91;
                    var18 = var91;
                case Skin(var92):
                    var19 = var92;
                    var18 = var92;
                case Head(var93):
                    var19 = var93;
                    var18 = var93;
                case Aspect(var94):
                    var19 = var94;
                    var18 = var94;
                case BossRushStatueUnlock(var95):
                    var19 = var95;
                    var18 = var95;
            }
            ii4._itemData = dataItem2.byId.get(var18);
        }
        var var99: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii4._itemData);
        if (var99.group != 4 && var99.group != 5 && var99.group != 6) {
            critDps = 0;
        } else {
            critDps = getScaledValue(this.ii.getBaseWeaponDPS(true), tier);
        }
        var ii5: tool.InventItem = this.ii;
        if (ii5._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = ii5.kind;
            switch (kind4) {
                case Weapon(var113):
                    var19 = var113;
                    var18 = var113;
                case Active(var114):
                    var19 = var114;
                    var18 = var114;
                case Talisman(var115):
                    var19 = var115;
                    var18 = var115;
                case BagItem(var116):
                    var19 = var116;
                    var18 = var116;
                case __D_Passive:
                    var18 = null;
                case Consumable(var118):
                    var19 = var118;
                    var18 = var118;
                case PreciousLoot(var119):
                    var19 = var119;
                    var18 = var119;
                case Meta(var120):
                    var19 = var120;
                    var18 = var120;
                case Perk(var121):
                    var19 = var121;
                    var18 = var121;
                case Skin(var122):
                    var19 = var122;
                    var18 = var122;
                case Head(var123):
                    var19 = var123;
                    var18 = var123;
                case Aspect(var124):
                    var19 = var124;
                    var18 = var124;
                case BossRushStatueUnlock(var125):
                    var19 = var125;
                    var18 = var125;
            }
            ii5._itemData = dataItem3.byId.get(var18);
        }
        var var129: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii5._itemData);
        if (var129.group != 4 && var129.group != 5 && var129.group != 6 || !ii5.hasTag("Shield")) {
            var ii6: tool.InventItem = this.ii;
            if (ii6._itemData == null) {
                dataItem4 = Data.item;
                kind5 = ii6.kind;
                switch (kind5) {
                    case Weapon(var177):
                        var19 = var177;
                        var18 = var177;
                    case Active(var178):
                        var19 = var178;
                        var18 = var178;
                    case Talisman(var179):
                        var19 = var179;
                        var18 = var179;
                    case BagItem(var180):
                        var19 = var180;
                        var18 = var180;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(var182):
                        var19 = var182;
                        var18 = var182;
                    case PreciousLoot(var183):
                        var19 = var183;
                        var18 = var183;
                    case Meta(var184):
                        var19 = var184;
                        var18 = var184;
                    case Perk(var185):
                        var19 = var185;
                        var18 = var185;
                    case Skin(var186):
                        var19 = var186;
                        var18 = var186;
                    case Head(var187):
                        var19 = var187;
                        var18 = var187;
                    case Aspect(var188):
                        var19 = var188;
                        var18 = var188;
                    case BossRushStatueUnlock(var189):
                        var19 = var189;
                        var18 = var189;
                }
                ii6._itemData = dataItem4.byId.get(var18);
            }
            var var193: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii6._itemData);
            if (var193.group != 4 && var193.group != 5 && var193.group != 6 || baseDps <= 0) {
                ii7 = this.ii;
                if (ii7._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = ii7.kind;
                    switch (kind6) {
                        case Weapon(var231):
                            var19 = var231;
                            var18 = var231;
                        case Active(var232):
                            var19 = var232;
                            var18 = var232;
                        case Talisman(var233):
                            var19 = var233;
                            var18 = var233;
                        case BagItem(var234):
                            var19 = var234;
                            var18 = var234;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(var236):
                            var19 = var236;
                            var18 = var236;
                        case PreciousLoot(var237):
                            var19 = var237;
                            var18 = var237;
                        case Meta(var238):
                            var19 = var238;
                            var18 = var238;
                        case Perk(var239):
                            var19 = var239;
                            var18 = var239;
                        case Skin(var240):
                            var19 = var240;
                            var18 = var240;
                        case Head(var241):
                            var19 = var241;
                            var18 = var241;
                        case Aspect(var242):
                            var19 = var242;
                            var18 = var242;
                        case BossRushStatueUnlock(var243):
                            var19 = var243;
                            var18 = var243;
                    }
                    ii7._itemData = dataItem5.byId.get(var18);
                }
                var247 = (cast ii7._itemData);
                if (var247.group == 0 || var247.group == 1 || var247.group == 2 || var247.group == 3) {
                    if (this.ii.hasTag("NoUse")) {
                        var262 = GetText.inlineL113(Lang.t, "Aucune utilisation", null);
                    } else {
                        var262 = "";
                    }
                    t = t + var262;
                    if (this.ii.activeHasDamage()) {
                        var273 = GetText.inlineL113(Lang.t, "Inflige ::d:: dégâts", { _d: getScaledValue(this.ii.getBaseActiveDamage(), tier) });
                    } else {
                        var273 = "";
                    }
                    t = t + var273;
                    if (this.ii.activeHasDPS()) {
                        var278 = (t.length > 0 ? " - " : "");
                        var19 = GetText.inlineL113(Lang.t, "::d:: DPS", { _d: getScaledValue(this.ii.getBaseActiveDPS(), tier) });
                        var287 = var278 + var19;
                    } else {
                        var287 = "";
                    }
                    t = t + var287;
                    ii8 = this.ii;
                    if (ii8._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = ii8.kind;
                        switch (kind7) {
                            case Weapon(var294):
                                var19 = var294;
                                var287 = var294;
                            case Active(var295):
                                var19 = var295;
                                var287 = var295;
                            case Talisman(var296):
                                var19 = var296;
                                var287 = var296;
                            case BagItem(var297):
                                var19 = var297;
                                var287 = var297;
                            case __D_Passive:
                                var287 = null;
                            case Consumable(var299):
                                var19 = var299;
                                var287 = var299;
                            case PreciousLoot(var300):
                                var19 = var300;
                                var287 = var300;
                            case Meta(var301):
                                var19 = var301;
                                var287 = var301;
                            case Perk(var302):
                                var19 = var302;
                                var287 = var302;
                            case Skin(var303):
                                var19 = var303;
                                var287 = var303;
                            case Head(var304):
                                var19 = var304;
                                var287 = var304;
                            case Aspect(var305):
                                var19 = var305;
                                var287 = var305;
                            case BossRushStatueUnlock(var306):
                                var19 = var306;
                                var287 = var306;
                        }
                        ii8._itemData = dataItem6.byId.get(var287);
                    }
                    props2 = ii8._itemData.props;
                    if (props2.duration != null) {
                        var313 = (t.length > 0 ? " " : "");
                        langT = Lang.t;
                        ii2 = this.ii;
                        if (ii2._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = ii2.kind;
                            switch (kind8) {
                                case Weapon(enumParam440):
                                    var19 = enumParam440;
                                case Active(enumParam441):
                                    var19 = enumParam441;
                                case Talisman(enumParam442):
                                    var19 = enumParam442;
                                case BagItem(enumParam443):
                                    var19 = enumParam443;
                                case __D_Passive:
                                    var19 = null;
                                case Consumable(enumParam444):
                                    var19 = enumParam444;
                                case PreciousLoot(enumParam445):
                                    var19 = enumParam445;
                                case Meta(enumParam446):
                                    var19 = enumParam446;
                                case Perk(enumParam447):
                                    var19 = enumParam447;
                                case Skin(enumParam448):
                                    var19 = enumParam448;
                                case Head(enumParam449):
                                    var19 = enumParam449;
                                case Aspect(enumParam450):
                                    var19 = enumParam450;
                                case BossRushStatueUnlock(enumParam451):
                                    var19 = enumParam451;
                            }
                            ii2._itemData = dataItem7.byId.get(var19);
                        }
                        var343 = var313 + GetText.inlineL113(langT, "(::duration:: sec)", { _duration: ii2._itemData.props.duration });
                    } else {
                        var343 = "";
                    }
                    var345 = var343;
                    t = t + var343;
                    if (!this.ii.activeHasDamage() && !this.ii.activeHasDPS()) {
                        ii9 = this.ii;
                        if (ii9._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = ii9.kind;
                            switch (kind9) {
                                case Weapon(enumParam452):
                                    var345 = enumParam452;
                                case Active(enumParam453):
                                    var345 = enumParam453;
                                case Talisman(enumParam454):
                                    var345 = enumParam454;
                                case BagItem(enumParam455):
                                    var345 = enumParam455;
                                case __D_Passive:
                                    var345 = null;
                                case Consumable(enumParam456):
                                    var345 = enumParam456;
                                case PreciousLoot(enumParam457):
                                    var345 = enumParam457;
                                case Meta(enumParam458):
                                    var345 = enumParam458;
                                case Perk(enumParam459):
                                    var345 = enumParam459;
                                case Skin(enumParam460):
                                    var345 = enumParam460;
                                case Head(enumParam461):
                                    var345 = enumParam461;
                                case Aspect(enumParam462):
                                    var345 = enumParam462;
                                case BossRushStatueUnlock(enumParam463):
                                    var345 = enumParam463;
                            }
                            ii9._itemData = dataItem8.byId.get(var345);
                        }
                        var373 = (cast ii9._itemData);
                        var385 = (var373.group == 0 || var373.group == 1 || var373.group == 2 || var373.group == 3) && (ii9.hasTag("Pet") || ii9.hasTag("PetBuff"));
                    } else {
                        var385 = false;
                    }
                    if (var385 && t == "") {
                        if (this.ii.getPetBaseActiveDPS() > 0.0) {
                            var398 = GetText.inlineL113(Lang.t, "::d:: DPS", { _d: getScaledValue(this.ii.getPetBaseActiveDPS(), tier) });
                        } else {
                            var398 = "";
                        }
                        t = t + var398;
                    }
                }
            } else {
                if (!this.ii.hasTag("NoCritical") && !this.ii.hasTag("CritSameAsNormalInUI")) {
                    if (this.ii.hasTag("AlwaysCritical")) {
                        t = t + GetText.inlineL113(Lang.t, "{::crit::@CC} DPS", { _crit: critDps });
                    } else {
                        t = t + GetText.inlineL113(Lang.t, "::val:: ({::crit::@CC}) DPS", { _val: baseDps, _crit: critDps });
                    }
                } else {
                    t = t + GetText.inlineL113(Lang.t, "::d:: DPS", { _d: baseDps });
                }
            }
        } else {
            var base: Int = getScaledValue(this.ii.getBaseShieldDamage(false), tier);
            var crit: Int = getScaledValue(this.ii.getBaseShieldDamage(true), tier);
            var add2: String = (GetText.inlineL113(Lang.t, "Absorbe ::v::% dégâts", { _v: this.ii.getShieldAbsorb() * 100.0 }) : LocaleString).add(" - ");
            if (this.ii.hasTag("NoCritical")) {
                var157 = GetText.inlineL113(Lang.t, "Inflige ::d:: dégâts", { _d: base });
            } else {
                var157 = GetText.inlineL113(Lang.t, "::d:: ({::crit::@CC}) dégâts", { _d: base, _crit: crit });
            }
            t = t + (add2 : LocaleString).add(var157);
            var item3: String = this.ii.getWeaponData().item;
            if (item3 == "AlucardShield") {
                t = t + (" - " : LocaleString).add(GetText.inlineL113(Lang.t, "::val:: ({::crit::@CC}) DPS", { _val: baseDps, _crit: critDps }));
            }
        }
        if (this.ii.getDamageBonus() > 0.0) {
            var var405: String = (t.length > 0 ? "\n" : "");
            t = t + var405 + GetText.inlineL113(Lang.t, "Dégâts +::n::%", { _n: Std.int(this.ii.getDamageBonus() * 100.0) });
        }
        if (this.ii.getDamageReduction() > 0.0) {
            var var422: String = (t.length > 0 ? "\n" : "");
            t = t + var422 + GetText.inlineL113(Lang.t, "Dégâts subis -::n::%", { _n: Std.int(this.ii.getDamageReduction() * 100.0) });
        }
        mainInfo.set_text(t);
    }

    public function colorize(spr: HSprite, colLegend: Int, defCol: Int, colorless: Int): Void {
        if (this.ii.hasAffix("Legendary")) {
            var sprColor: h3d.Vector = spr.color;
            var var11: Null<Float> = 1.0;
            if (var11 == null) {
                var11 = 1.0;
            }
            var var25: Int = Std.int(cast(var11, Float) * 255.0) << 24 | colLegend;
            sprColor.x = (var25 >> 16 & 255) / 255.0;
            sprColor.y = (var25 >> 8 & 255) / 255.0;
            sprColor.z = (var25 & 255) / 255.0;
            sprColor.w = (var25 >>> 24) / 255.0;
        } else {
            if (this.ii.hasAffix("Colorless")) {
                var sprColor2: h3d.Vector;
                sprColor2 = spr.color;
                var var54: Null<Float>;
                var54 = 1.0;
                if (var54 == null) {
                    var54 = 1.0;
                }
                var var63: Int;
                var63 = Std.int(cast(var54, Float) * 255.0) << 24 | colorless;
                sprColor2.x = (var63 >> 16 & 255) / 255.0;
                sprColor2.y = (var63 >> 8 & 255) / 255.0;
                sprColor2.z = (var63 & 255) / 255.0;
                sprColor2.w = (var63 >>> 24) / 255.0;
            } else {
                if (this.mainTier != null) {
                    var tierColor: Int;
                    tierColor = Main.ME.options.getTierColor(this.mainTier);
                    var sprColor3: h3d.Vector;
                    sprColor3 = spr.color;
                    var var93: Null<Float>;
                    var93 = 1.0;
                    if (var93 == null) {
                        var93 = 1.0;
                    }
                    var var102: Int;
                    var102 = Std.int(cast(var93, Float) * 255.0) << 24 | tierColor;
                    sprColor3.x = (var102 >> 16 & 255) / 255.0;
                    sprColor3.y = (var102 >> 8 & 255) / 255.0;
                    sprColor3.z = (var102 & 255) / 255.0;
                    sprColor3.w = (var102 >>> 24) / 255.0;
                } else {
                    var sprColor4: h3d.Vector;
                    sprColor4 = spr.color;
                    var var128: Null<Float>;
                    var128 = 1.0;
                    if (var128 == null) {
                        var128 = 1.0;
                    }
                    var var137: Int;
                    var137 = Std.int(cast(var128, Float) * 255.0) << 24 | defCol;
                    sprColor4.x = (var137 >> 16 & 255) / 255.0;
                    sprColor4.y = (var137 >> 8 & 255) / 255.0;
                    sprColor4.z = (var137 & 255) / 255.0;
                    sprColor4.w = (var137 >>> 24) / 255.0;
                }
            }
        }
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String = (var1 == null ? null : Std.string(var1));
        var var4: String = (var2 == null ? null : Std.string(var2));
        return var0(var3, var4);
    }
}
