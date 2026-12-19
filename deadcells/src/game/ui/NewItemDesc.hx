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
        var var779: Float;
        var var780: Float;
        var hSprite3: HSprite;
        var pivot6: SpritePivot;
        var langT2: GetText;
        var var807: Float;
        var onlyName: String;
        var var92: String;
        var var93: String = "";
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
        var scrollableContent4: h2d.Layers;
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
            var guiById: haxe.ds.StringMap<Dynamic> = Data.gui.byId;
            var23 = "hud_alphaItemTooltip";
            var v02: Null<Float> = (cast guiById.get("hud_alphaItemTooltip") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "hud_alphaItemTooltip";
            }
            var337 = cast(v02, Float);
        } else {
            if (this.ii != null) {
                ii10 = this.ii;
                if (ii10._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = ii10.kind;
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
            if (askedHei == -1.0) {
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
        var group2: Int = ii11._itemData.group;
        if (group2 != 7) {
            var hSprite: HSprite = new HSprite(Assets.ui, "gradientTop");
            super.addChild(hSprite);
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            var zzSmooth0: Null<Bool> = null;
            if (zzSmooth0 != null) {
                hSprite.smooth = zzSmooth0;
            }
            titleBg = hSprite;
            var37 = Std.int(this.get_pixelScale());
            var pixelScale: Int = Std.int(this.get_pixelScale());
            titleBg.posChanged = true;
            titleBg.x = var37;
            titleBg.posChanged = true;
            titleBg.y = pixelScale;
            var var52: Int = this.wid - Std.int(this.get_pixelScale() * 2.0);
            if (!titleBg.destroyed && titleBg.lib != null && titleBg.groupName != null && titleBg.frameData != null) {
                frameData2 = hSprite.frameData;
                hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
                hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
                var37 = frameData2.realX;
                realY3 = frameData2.realY;
                realWid3 = frameData2.realWid;
                realHei2 = frameData2.realHei;
                var57 = new h2d.col.IPoint();
                pivot3 = hSprite.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    var57.x = -Std.int(hSprite.pivot.coordX + var37);
                    var57.y = -Std.int(hSprite.pivot.coordY + realY3);
                } else {
                    if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                        var57.x = -Std.int(realWid3 * hSprite.pivot.centerFactorX + var37);
                        var57.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var37 = hSprite.rawTile.width;
                rawTileHeight = hSprite.rawTile.height;
                var57 = new h2d.col.IPoint();
                pivot4 = hSprite.pivot;
                if (!pivot4.isUndefined && !pivot4.usingFactor) {
                    var57.x = -Std.int(hSprite.pivot.coordX);
                    var57.y = -Std.int(hSprite.pivot.coordY);
                } else {
                    if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                        var57.x = -Std.int(var37 * hSprite.pivot.centerFactorX);
                        var57.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                    }
                }
            }
            titleBg.rawTile.dx = var57.x;
            titleBg.rawTile.dy = var57.y;
            titleBg.posChanged = true;
            titleBg.scaleX = var52 / titleBg.rawTile.width;
            var ii2: tool.InventItem = this.ii;
            if (ii2._itemData == null) {
                dataItem4 = Data.item;
                kind5 = ii2.kind;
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
                ii3 = this.ii;
                if (ii3._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = ii3.kind;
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
                var535 = (cast ii3._itemData);
                var544 = var535.group == 0 || var535.group == 1 || var535.group == 2 || var535.group == 3;
            } else {
                var544 = true;
            }
            if (var544) {
                var547 = Std.int(this.get_pixelScale() * 56.0);
                if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
                    frameData3 = hSprite.frameData;
                    hSprite.rawTile.setPosition(frameData3.x, frameData3.y);
                    hSprite.rawTile.setSize(frameData3.wid, frameData3.hei);
                    var37 = frameData3.realX;
                    realY4 = frameData3.realY;
                    realWid4 = frameData3.realWid;
                    realHei4 = frameData3.realHei;
                    var566 = new h2d.col.IPoint();
                    if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                        var566.x = -Std.int(hSprite.pivot.coordX + var37);
                        var566.y = -Std.int(hSprite.pivot.coordY + realY4);
                    } else {
                        if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                            var566.x = -Std.int(realWid4 * hSprite.pivot.centerFactorX + var37);
                            var566.y = -Std.int(realHei4 * hSprite.pivot.centerFactorY + realY4);
                        }
                    }
                } else {
                    var37 = hSprite.rawTile.width;
                    rawTileHeight2 = hSprite.rawTile.height;
                    var566 = new h2d.col.IPoint();
                    if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                        var566.x = -Std.int(hSprite.pivot.coordX);
                        var566.y = -Std.int(hSprite.pivot.coordY);
                    } else {
                        if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                            var566.x = -Std.int(var37 * hSprite.pivot.centerFactorX);
                            var566.y = -Std.int(rawTileHeight2 * hSprite.pivot.centerFactorY);
                        }
                    }
                }
                hSprite.rawTile.dx = var566.x;
                hSprite.rawTile.dy = var566.y;
                hSprite.posChanged = true;
                hSprite.scaleY = var547 / hSprite.rawTile.height;
            } else {
                var638 = Std.int(this.get_pixelScale() * 29.0);
                if (!hSprite.destroyed && hSprite.lib != null && hSprite.groupName != null && hSprite.frameData != null) {
                    frameData4 = hSprite.frameData;
                    hSprite.rawTile.setPosition(frameData4.x, frameData4.y);
                    hSprite.rawTile.setSize(frameData4.wid, frameData4.hei);
                    var37 = frameData4.realX;
                    realY5 = frameData4.realY;
                    realWid5 = frameData4.realWid;
                    realHei5 = frameData4.realHei;
                    var657 = new h2d.col.IPoint();
                    if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                        var657.x = -Std.int(hSprite.pivot.coordX + var37);
                        var657.y = -Std.int(hSprite.pivot.coordY + realY5);
                    } else {
                        if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                            var657.x = -Std.int(realWid5 * hSprite.pivot.centerFactorX + var37);
                            var657.y = -Std.int(realHei5 * hSprite.pivot.centerFactorY + realY5);
                        }
                    }
                } else {
                    var37 = hSprite.rawTile.width;
                    rawTileHeight3 = hSprite.rawTile.height;
                    var657 = new h2d.col.IPoint();
                    if (!hSprite.pivot.isUndefined && !hSprite.pivot.usingFactor) {
                        var657.x = -Std.int(hSprite.pivot.coordX);
                        var657.y = -Std.int(hSprite.pivot.coordY);
                    } else {
                        if (!hSprite.pivot.isUndefined && hSprite.pivot.usingFactor) {
                            var657.x = -Std.int(var37 * hSprite.pivot.centerFactorX);
                            var657.y = -Std.int(rawTileHeight3 * hSprite.pivot.centerFactorY);
                        }
                    }
                }
                hSprite.rawTile.dx = var657.x;
                hSprite.rawTile.dy = var657.y;
                hSprite.posChanged = true;
                hSprite.scaleY = var638 / hSprite.rawTile.height;
            }
            titleBg.alpha = 0.2;
            this.colorize(titleBg, 16627754, 16769190, 11714781);
        }
        var iconWeapon: Skill = new Skill(null, this, false);
        iconWeapon.disableAmmo = true;
        iconWeapon.setVerboseAmmo(this.ii);
        iconWeapon.useItem(this.ii);
        if (pr.Game.ME == null) {
            brutalityTier = tool.InventItem.DEFAULT_TIER_IF_NULL;
        } else {
            brutalityTier = pr.Game.ME.hero.brutalityTier;
        }
        if (pr.Game.ME == null) {
            tacticTier = tool.InventItem.DEFAULT_TIER_IF_NULL;
        } else {
            tacticTier = pr.Game.ME.hero.tacticTier;
        }
        if (pr.Game.ME == null) {
            survivalTier = tool.InventItem.DEFAULT_TIER_IF_NULL;
        } else {
            survivalTier = pr.Game.ME.hero.survivalTier;
        }
        var flowCD: h2d.Flow = null;
        var activeCD: Float = this.ii.getActiveCooldown(brutalityTier, tacticTier, survivalTier);
        if (activeCD > 0.0) {
            var flow: h2d.Flow = new h2d.Flow(this);
            flowCD = flow;
            flowCD.set_isVertical(true);
            flowCD.set_horizontalAlign(h2d.FlowAlign.Middle);
            if (pr.Game.ME != null && pr.Game.ME.hero != null && Std.is(pr.Game.ME.hero, en.hero.Richter)) {
                hSprite2 = new HSprite(Assets.gameElements, "RichterHeart");
                if (flow != null) {
                    flow.addChild(hSprite2);
                }
                pivot5 = hSprite2.pivot;
                pivot5.centerFactorX = 0.0;
                pivot5.centerFactorY = 0.0;
                pivot5.usingFactor = true;
                pivot5.isUndefined = false;
                var zzSmooth1: Null<Bool> = null;
                if (zzSmooth1 != null) {
                    hSprite2.smooth = zzSmooth1;
                }
                var37 = this.get_pixelScale() * 0.5;
                hSprite2.posChanged = true;
                hSprite2.scaleX = var37;
                hSprite2.posChanged = true;
                hSprite2.scaleY = var37;
                langT = Lang.t;
                heartsCost = this.ii.getHeartsCost();
                var779 = Math.pow(10.0, 1.0);
                var780 = heartsCost * var779;
                Assets.makeText(langT.untranslated(Std.int((var780 > 0.0 ? var780 + 0.5 : (var780 < 0.0 ? var780 - 0.5 : 0.0))) / var779), null, null, flow);
            } else {
                hSprite3 = new HSprite(Assets.ui, "hourglass");
                if (flow != null) {
                    flow.addChild(hSprite3);
                }
                pivot6 = hSprite3.pivot;
                pivot6.centerFactorX = 0.0;
                pivot6.centerFactorY = 0.0;
                pivot6.usingFactor = true;
                pivot6.isUndefined = false;
                var zzSmooth2: Null<Bool> = null;
                if (zzSmooth2 != null) {
                    hSprite3.smooth = zzSmooth2;
                }
                var37 = this.get_pixelScale();
                hSprite3.posChanged = true;
                hSprite3.scaleX = var37;
                hSprite3.posChanged = true;
                hSprite3.scaleY = var37;
                langT2 = Lang.t;
                var37 = Math.pow(10.0, 1.0);
                var807 = activeCD * var37;
                Assets.makeText(langT2.untranslated(Std.int((activeCD * var37 > 0.0 ? var807 + 0.5 : (var807 < 0.0 ? var807 - 0.5 : 0.0))) / var37), null, null, flow);
            }
            var var822: Float = this.wid - flowCD.get_outerWidth() - Std.int(this.get_pixelScale() * 4.0);
            var var823: Int = Skill.ICONBG_SIZE;
            var var825: Int = (iconWeapon.mainBg == null ? 0 : 12);
            var var835: Float = (Std.int(iconWeapon.get_pixelScale() * (var823 + var825)) - flowCD.get_outerHeight()) * 0.5;
            flowCD.posChanged = true;
            flowCD.x = var822;
            flowCD.posChanged = true;
            flowCD.y = var835;
        }
        var nameText: Text = new Text(this, true, null, Main.ME.options.itemNameTextScale, null, null);
        var ii12: tool.InventItem = this.ii;
        var mainTier2: String = this.mainTier;
        var useNeutralName2: Bool = this.useNeutralName;
        var var846: String = "Legendary";
        if (ii12.hasAffix("Legendary")) {
            var langT3: GetText = Lang.t;
            var kind7: tool.InventItemKind = ii12.kind;
            switch (kind7) {
                case Weapon(_):
                    onlyName = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var92 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var92 = "";
                    }
                    var93 = (onlyName : LocaleString).add(var92);
                    var91 = var93;
                case Active(_):
                    onlyName2 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName2 : LocaleString).add(var93);
                    var91 = var92;
                case Talisman(_):
                    onlyName3 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName3 : LocaleString).add(var93);
                    var91 = var92;
                case BagItem(_):
                    onlyName4 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName4 : LocaleString).add(var93);
                    var91 = var92;
                case __D_Passive:
                    var91 = "";
                case Consumable(_):
                    onlyName5 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName5 : LocaleString).add(var93);
                    var91 = var92;
                case PreciousLoot(_):
                    onlyName6 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName6 : LocaleString).add(var93);
                    var91 = var92;
                case Meta(_):
                    onlyName7 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName7 : LocaleString).add(var93);
                    var91 = var92;
                case Perk(_):
                    onlyName8 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName8 : LocaleString).add(var93);
                    var91 = var92;
                case Skin(_):
                    onlyName9 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName9 : LocaleString).add(var93);
                    var91 = var92;
                case Head(_):
                    onlyName10 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName10 : LocaleString).add(var93);
                    var91 = var92;
                case Aspect(_):
                    onlyName11 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName11 : LocaleString).add(var93);
                    var91 = var92;
                case BossRushStatueUnlock(_):
                    onlyName12 = ii12.getOnlyName(useNeutralName2);
                    if (ii12.hasLevels()) {
                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var92 = (onlyName12 : LocaleString).add(var93);
                    var91 = var92;
            }
            var846 = langT3.untranslated("{" + var91 + "@LE}");
        } else {
            if (ii12.hasAffix("Colorless")) {
                langT4 = Lang.t;
                kind8 = ii12.kind;
                switch (kind8) {
                    case Weapon(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var93 = "";
                        }
                        var92 = (var91 : LocaleString).add(var93);
                    case Active(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var923 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var923 = "";
                        }
                        var93 = (var91 : LocaleString).add(var923);
                        var92 = var93;
                    case Talisman(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var928 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var928 = "";
                        }
                        var93 = (var91 : LocaleString).add(var928);
                        var92 = var93;
                    case BagItem(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var933 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var933 = "";
                        }
                        var93 = (var91 : LocaleString).add(var933);
                        var92 = var93;
                    case __D_Passive:
                        var92 = "";
                    case Consumable(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var939 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var939 = "";
                        }
                        var93 = (var91 : LocaleString).add(var939);
                        var92 = var93;
                    case PreciousLoot(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var944 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var944 = "";
                        }
                        var93 = (var91 : LocaleString).add(var944);
                        var92 = var93;
                    case Meta(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var949 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var949 = "";
                        }
                        var93 = (var91 : LocaleString).add(var949);
                        var92 = var93;
                    case Perk(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var954 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var954 = "";
                        }
                        var93 = (var91 : LocaleString).add(var954);
                        var92 = var93;
                    case Skin(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var959 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var959 = "";
                        }
                        var93 = (var91 : LocaleString).add(var959);
                        var92 = var93;
                    case Head(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var964 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var964 = "";
                        }
                        var93 = (var91 : LocaleString).add(var964);
                        var92 = var93;
                    case Aspect(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var969 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var969 = "";
                        }
                        var93 = (var91 : LocaleString).add(var969);
                        var92 = var93;
                    case BossRushStatueUnlock(_):
                        var91 = ii12.getOnlyName(useNeutralName2);
                        if (ii12.hasLevels()) {
                            var974 = (" " : LocaleString).add(ii12.getNameSuffix());
                        } else {
                            var974 = "";
                        }
                        var93 = (var91 : LocaleString).add(var974);
                        var92 = var93;
                }
                var846 = langT4.untranslated("{" + var92 + "@CL}");
            } else {
                if (mainTier2 == null) {
                    if (ii12._itemData == null) {
                        dataItem6 = Data.item;
                        kind9 = ii12.kind;
                        switch (kind9) {
                            case Weapon(var983):
                                var92 = var983;
                                var91 = var983;
                            case Active(var984):
                                var92 = var984;
                                var91 = var984;
                            case Talisman(var985):
                                var92 = var985;
                                var91 = var985;
                            case BagItem(var986):
                                var92 = var986;
                                var91 = var986;
                            case __D_Passive:
                                var91 = null;
                            case Consumable(var988):
                                var92 = var988;
                                var91 = var988;
                            case PreciousLoot(var989):
                                var92 = var989;
                                var91 = var989;
                            case Meta(var990):
                                var92 = var990;
                                var91 = var990;
                            case Perk(var991):
                                var92 = var991;
                                var91 = var991;
                            case Skin(var992):
                                var92 = var992;
                                var91 = var992;
                            case Head(var993):
                                var92 = var993;
                                var91 = var993;
                            case Aspect(var994):
                                var92 = var994;
                                var91 = var994;
                            case BossRushStatueUnlock(var995):
                                var92 = var995;
                                var91 = var995;
                        }
                        ii12._itemData = dataItem6.byId.get(var91);
                    }
                    var120 = ii12._itemData.tier1 != null;
                } else {
                    var120 = false;
                }
                if (var120) {
                    if (ii12._itemData == null) {
                        dataItem7 = Data.item;
                        kind10 = ii12.kind;
                        switch (kind10) {
                            case Weapon(var1005):
                                var92 = var1005;
                                var91 = var1005;
                            case Active(var1006):
                                var92 = var1006;
                                var91 = var1006;
                            case Talisman(var1007):
                                var92 = var1007;
                                var91 = var1007;
                            case BagItem(var1008):
                                var92 = var1008;
                                var91 = var1008;
                            case __D_Passive:
                                var91 = null;
                            case Consumable(var1010):
                                var92 = var1010;
                                var91 = var1010;
                            case PreciousLoot(var1011):
                                var92 = var1011;
                                var91 = var1011;
                            case Meta(var1012):
                                var92 = var1012;
                                var91 = var1012;
                            case Perk(var1013):
                                var92 = var1013;
                                var91 = var1013;
                            case Skin(var1014):
                                var92 = var1014;
                                var91 = var1014;
                            case Head(var1015):
                                var92 = var1015;
                                var91 = var1015;
                            case Aspect(var1016):
                                var92 = var1016;
                                var91 = var1016;
                            case BossRushStatueUnlock(var1017):
                                var92 = var1017;
                                var91 = var1017;
                        }
                        ii12._itemData = dataItem7.byId.get(var91);
                    }
                    tier12 = ii12._itemData.tier1;
                    if (ii12.hasAffix("Legendary")) {
                        langT5 = Lang.t;
                        kind11 = ii12.kind;
                        switch (kind11) {
                            case Weapon(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1029 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1029 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1029);
                            case Active(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1034 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1034 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1034);
                            case Talisman(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1041 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1041 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1041);
                            case BagItem(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1048 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1048 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1048);
                            case __D_Passive:
                                var93 = "";
                            case Consumable(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1055 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1055 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1055);
                            case PreciousLoot(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1062 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1062 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1062);
                            case Meta(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1069 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1069 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1069);
                            case Perk(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1076 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1076 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1076);
                            case Skin(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1083 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1083 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1083);
                            case Head(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1090 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1090 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1090);
                            case Aspect(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1097 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1097 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1097);
                            case BossRushStatueUnlock(_):
                                var92 = ii12.getOnlyName(false);
                                if (ii12.hasLevels()) {
                                    var1104 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1104 = "";
                                }
                                var93 = (var92 : LocaleString).add(var1104);
                        }
                        var91 = "{" + var93;
                        var91 = var91 + "@LE}";
                        var91 = langT5.untranslated(var91);
                        var846 = var91;
                    } else {
                        if (ii12.hasAffix("Colorless")) {
                            langT6 = Lang.t;
                            kind12 = ii12.kind;
                            switch (kind12) {
                                case Weapon(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1113 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1113 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1113);
                                case Active(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1119 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1119 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1119);
                                case Talisman(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1126 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1126 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1126);
                                case BagItem(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1133 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1133 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1133);
                                case __D_Passive:
                                    var93 = "";
                                case Consumable(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1140 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1140 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1140);
                                case PreciousLoot(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1147 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1147 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1147);
                                case Meta(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1154 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1154 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1154);
                                case Perk(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1161 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1161 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1161);
                                case Skin(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1168 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1168 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1168);
                                case Head(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1175 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1175 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1175);
                                case Aspect(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1182 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1182 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1182);
                                case BossRushStatueUnlock(_):
                                    var92 = ii12.getOnlyName(false);
                                    if (ii12.hasLevels()) {
                                        var1189 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1189 = "";
                                    }
                                    var93 = (var92 : LocaleString).add(var1189);
                            }
                            var91 = "{" + var93;
                            var91 = var91 + "@CL}";
                            var91 = langT6.untranslated(var91);
                            var846 = var91;
                        } else {
                            if (tier12 == null) {
                                if (ii12._itemData == null) {
                                    dataItem8 = Data.item;
                                    kind13 = ii12.kind;
                                    switch (kind13) {
                                        case Weapon(enumParam3618):
                                            var91 = enumParam3618;
                                            var93 = enumParam3618;
                                            var92 = enumParam3618;
                                        case Active(enumParam3619):
                                            var91 = enumParam3619;
                                            var93 = enumParam3619;
                                            var92 = enumParam3619;
                                        case Talisman(enumParam3620):
                                            var91 = enumParam3620;
                                            var93 = enumParam3620;
                                            var92 = enumParam3620;
                                        case BagItem(enumParam3621):
                                            var91 = enumParam3621;
                                            var93 = enumParam3621;
                                            var92 = enumParam3621;
                                        case __D_Passive:
                                            var92 = null;
                                        case Consumable(enumParam3622):
                                            var91 = enumParam3622;
                                            var93 = enumParam3622;
                                            var92 = enumParam3622;
                                        case PreciousLoot(enumParam3623):
                                            var91 = enumParam3623;
                                            var93 = enumParam3623;
                                            var92 = enumParam3623;
                                        case Meta(enumParam3624):
                                            var91 = enumParam3624;
                                            var93 = enumParam3624;
                                            var92 = enumParam3624;
                                        case Perk(enumParam3625):
                                            var91 = enumParam3625;
                                            var93 = enumParam3625;
                                            var92 = enumParam3625;
                                        case Skin(enumParam3626):
                                            var91 = enumParam3626;
                                            var93 = enumParam3626;
                                            var92 = enumParam3626;
                                        case Head(enumParam3627):
                                            var91 = enumParam3627;
                                            var93 = enumParam3627;
                                            var92 = enumParam3627;
                                        case Aspect(enumParam3628):
                                            var91 = enumParam3628;
                                            var93 = enumParam3628;
                                            var92 = enumParam3628;
                                        case BossRushStatueUnlock(enumParam3629):
                                            var91 = enumParam3629;
                                            var93 = enumParam3629;
                                            var92 = enumParam3629;
                                    }
                                    ii12._itemData = dataItem8.byId.get(var92);
                                }
                                var147 = ii12._itemData.tier1 != null;
                            } else {
                                var147 = false;
                            }
                            if (var147) {
                                if (ii12._itemData == null) {
                                    dataItem9 = Data.item;
                                    kind14 = ii12.kind;
                                    switch (kind14) {
                                        case Weapon(enumParam3630):
                                            var91 = enumParam3630;
                                            var93 = enumParam3630;
                                            var92 = enumParam3630;
                                        case Active(enumParam3631):
                                            var91 = enumParam3631;
                                            var93 = enumParam3631;
                                            var92 = enumParam3631;
                                        case Talisman(enumParam3632):
                                            var91 = enumParam3632;
                                            var93 = enumParam3632;
                                            var92 = enumParam3632;
                                        case BagItem(enumParam3633):
                                            var91 = enumParam3633;
                                            var93 = enumParam3633;
                                            var92 = enumParam3633;
                                        case __D_Passive:
                                            var92 = null;
                                        case Consumable(enumParam3634):
                                            var91 = enumParam3634;
                                            var93 = enumParam3634;
                                            var92 = enumParam3634;
                                        case PreciousLoot(enumParam3635):
                                            var91 = enumParam3635;
                                            var93 = enumParam3635;
                                            var92 = enumParam3635;
                                        case Meta(enumParam3636):
                                            var91 = enumParam3636;
                                            var93 = enumParam3636;
                                            var92 = enumParam3636;
                                        case Perk(enumParam3637):
                                            var91 = enumParam3637;
                                            var93 = enumParam3637;
                                            var92 = enumParam3637;
                                        case Skin(enumParam3638):
                                            var91 = enumParam3638;
                                            var93 = enumParam3638;
                                            var92 = enumParam3638;
                                        case Head(enumParam3639):
                                            var91 = enumParam3639;
                                            var93 = enumParam3639;
                                            var92 = enumParam3639;
                                        case Aspect(enumParam3640):
                                            var91 = enumParam3640;
                                            var93 = enumParam3640;
                                            var92 = enumParam3640;
                                        case BossRushStatueUnlock(enumParam3641):
                                            var91 = enumParam3641;
                                            var93 = enumParam3641;
                                            var92 = enumParam3641;
                                    }
                                    ii12._itemData = dataItem9.byId.get(var92);
                                }
                                var846 = ii12.getHtmlName(ii12._itemData.tier1);
                            } else {
                                var92 = "Brutality";
                                if (tier12 == "Brutality") {
                                    langT7 = Lang.t;
                                    kind15 = ii12.kind;
                                    switch (kind15) {
                                        case Weapon(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1215 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1215 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1215);
                                        case Active(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1221 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1221 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1221);
                                        case Talisman(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1228 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1228 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1228);
                                        case BagItem(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1235 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1235 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1235);
                                        case __D_Passive:
                                            var93 = "";
                                        case Consumable(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1242 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1242 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1242);
                                        case PreciousLoot(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1249 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1249 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1249);
                                        case Meta(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1256 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1256 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1256);
                                        case Perk(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1263 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1263 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1263);
                                        case Skin(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1270 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1270 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1270);
                                        case Head(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1277 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1277 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1277);
                                        case Aspect(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1284 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1284 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1284);
                                        case BossRushStatueUnlock(_):
                                            var92 = ii12.getOnlyName(false);
                                            if (ii12.hasLevels()) {
                                                var1291 = (" " : LocaleString).add(ii12.getNameSuffix());
                                            } else {
                                                var1291 = "";
                                            }
                                            var93 = (var92 : LocaleString).add(var1291);
                                    }
                                    var91 = "{" + var93;
                                    var91 = var91 + "@BR}";
                                    var91 = langT7.untranslated(var91);
                                    var846 = var91;
                                } else {
                                    var92 = "Tactic";
                                    if (tier12 == "Tactic") {
                                        langT8 = Lang.t;
                                        kind16 = ii12.kind;
                                        switch (kind16) {
                                            case Weapon(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1300 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1300 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1300);
                                            case Active(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1306 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1306 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1306);
                                            case Talisman(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1313 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1313 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1313);
                                            case BagItem(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1320 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1320 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1320);
                                            case __D_Passive:
                                                var93 = "";
                                            case Consumable(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1327 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1327 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1327);
                                            case PreciousLoot(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1334 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1334 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1334);
                                            case Meta(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1341 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1341 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1341);
                                            case Perk(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1348 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1348 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1348);
                                            case Skin(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1355 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1355 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1355);
                                            case Head(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1362 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1362 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1362);
                                            case Aspect(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1369 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1369 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1369);
                                            case BossRushStatueUnlock(_):
                                                var92 = ii12.getOnlyName(false);
                                                if (ii12.hasLevels()) {
                                                    var1376 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                } else {
                                                    var1376 = "";
                                                }
                                                var93 = (var92 : LocaleString).add(var1376);
                                        }
                                        var91 = "{" + var93;
                                        var91 = var91 + "@TA}";
                                        var91 = langT8.untranslated(var91);
                                        var846 = var91;
                                    } else {
                                        var92 = "Survival";
                                        if (tier12 == "Survival") {
                                            langT9 = Lang.t;
                                            kind17 = ii12.kind;
                                            switch (kind17) {
                                                case Weapon(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1385 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1385 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1385);
                                                case Active(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1391 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1391 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1391);
                                                case Talisman(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1398 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1398 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1398);
                                                case BagItem(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1405 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1405 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1405);
                                                case __D_Passive:
                                                    var93 = "";
                                                case Consumable(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1412 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1412 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1412);
                                                case PreciousLoot(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1419 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1419 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1419);
                                                case Meta(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1426 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1426 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1426);
                                                case Perk(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1433 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1433 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1433);
                                                case Skin(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1440 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1440 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1440);
                                                case Head(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1447 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1447 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1447);
                                                case Aspect(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1454 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1454 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1454);
                                                case BossRushStatueUnlock(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1461 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1461 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1461);
                                            }
                                            var91 = "{" + var93;
                                            var91 = var91 + "@SU}";
                                            var91 = langT9.untranslated(var91);
                                            var846 = var91;
                                        } else {
                                            kind18 = ii12.kind;
                                            switch (kind18) {
                                                case Weapon(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1468 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1468 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1468);
                                                    var846 = var93;
                                                case Active(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1472 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1472 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1472);
                                                    var846 = var93;
                                                case Talisman(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1476 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1476 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1476);
                                                    var846 = var93;
                                                case BagItem(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1480 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1480 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1480);
                                                    var846 = var93;
                                                case __D_Passive:
                                                    var92 = "";
                                                    var846 = "";
                                                case Consumable(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1484 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1484 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1484);
                                                    var846 = var93;
                                                case PreciousLoot(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1488 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1488 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1488);
                                                    var846 = var93;
                                                case Meta(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1492 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1492 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1492);
                                                    var846 = var93;
                                                case Perk(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1496 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1496 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1496);
                                                    var846 = var93;
                                                case Skin(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1500 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1500 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1500);
                                                    var846 = var93;
                                                case Head(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1504 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1504 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1504);
                                                    var846 = var93;
                                                case Aspect(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1508 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1508 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1508);
                                                    var846 = var93;
                                                case BossRushStatueUnlock(_):
                                                    var92 = ii12.getOnlyName(false);
                                                    if (ii12.hasLevels()) {
                                                        var1512 = (" " : LocaleString).add(ii12.getNameSuffix());
                                                    } else {
                                                        var1512 = "";
                                                    }
                                                    var93 = (var92 : LocaleString).add(var1512);
                                                    var846 = var93;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (mainTier2 == "Brutality") {
                        langT10 = Lang.t;
                        kind19 = ii12.kind;
                        switch (kind19) {
                            case Weapon(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var93 = "";
                                }
                                var92 = (var91 : LocaleString).add(var93);
                            case Active(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1525 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1525 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1525);
                                var92 = var93;
                            case Talisman(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1530 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1530 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1530);
                                var92 = var93;
                            case BagItem(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1535 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1535 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1535);
                                var92 = var93;
                            case __D_Passive:
                                var92 = "";
                            case Consumable(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1541 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1541 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1541);
                                var92 = var93;
                            case PreciousLoot(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1546 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1546 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1546);
                                var92 = var93;
                            case Meta(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1551 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1551 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1551);
                                var92 = var93;
                            case Perk(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1556 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1556 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1556);
                                var92 = var93;
                            case Skin(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1561 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1561 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1561);
                                var92 = var93;
                            case Head(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1566 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1566 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1566);
                                var92 = var93;
                            case Aspect(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1571 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1571 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1571);
                                var92 = var93;
                            case BossRushStatueUnlock(_):
                                var91 = ii12.getOnlyName(useNeutralName2);
                                if (ii12.hasLevels()) {
                                    var1576 = (" " : LocaleString).add(ii12.getNameSuffix());
                                } else {
                                    var1576 = "";
                                }
                                var93 = (var91 : LocaleString).add(var1576);
                                var92 = var93;
                        }
                        var846 = langT10.untranslated("{" + var92 + "@BR}");
                    } else {
                        if (mainTier2 == "Tactic") {
                            langT11 = Lang.t;
                            kind20 = ii12.kind;
                            switch (kind20) {
                                case Weapon(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var93 = "";
                                    }
                                    var92 = (var91 : LocaleString).add(var93);
                                case Active(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1593 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1593 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1593);
                                    var92 = var93;
                                case Talisman(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1598 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1598 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1598);
                                    var92 = var93;
                                case BagItem(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1603 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1603 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1603);
                                    var92 = var93;
                                case __D_Passive:
                                    var92 = "";
                                case Consumable(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1609 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1609 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1609);
                                    var92 = var93;
                                case PreciousLoot(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1614 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1614 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1614);
                                    var92 = var93;
                                case Meta(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1619 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1619 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1619);
                                    var92 = var93;
                                case Perk(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1624 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1624 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1624);
                                    var92 = var93;
                                case Skin(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1629 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1629 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1629);
                                    var92 = var93;
                                case Head(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1634 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1634 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1634);
                                    var92 = var93;
                                case Aspect(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1639 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1639 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1639);
                                    var92 = var93;
                                case BossRushStatueUnlock(_):
                                    var91 = ii12.getOnlyName(useNeutralName2);
                                    if (ii12.hasLevels()) {
                                        var1644 = (" " : LocaleString).add(ii12.getNameSuffix());
                                    } else {
                                        var1644 = "";
                                    }
                                    var93 = (var91 : LocaleString).add(var1644);
                                    var92 = var93;
                            }
                            var846 = langT11.untranslated("{" + var92 + "@TA}");
                        } else {
                            if (mainTier2 == "Survival") {
                                langT12 = Lang.t;
                                kind21 = ii12.kind;
                                switch (kind21) {
                                    case Weapon(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                    case Active(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1661 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1661 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1661);
                                        var92 = var93;
                                    case Talisman(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1666 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1666 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1666);
                                        var92 = var93;
                                    case BagItem(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1671 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1671 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1671);
                                        var92 = var93;
                                    case __D_Passive:
                                        var92 = "";
                                    case Consumable(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1677 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1677 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1677);
                                        var92 = var93;
                                    case PreciousLoot(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1682 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1682 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1682);
                                        var92 = var93;
                                    case Meta(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1687 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1687 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1687);
                                        var92 = var93;
                                    case Perk(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1692 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1692 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1692);
                                        var92 = var93;
                                    case Skin(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1697 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1697 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1697);
                                        var92 = var93;
                                    case Head(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1702 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1702 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1702);
                                        var92 = var93;
                                    case Aspect(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1707 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1707 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1707);
                                        var92 = var93;
                                    case BossRushStatueUnlock(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var1712 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var1712 = "";
                                        }
                                        var93 = (var91 : LocaleString).add(var1712);
                                        var92 = var93;
                                }
                                var846 = langT12.untranslated("{" + var92 + "@SU}");
                            } else {
                                kind22 = ii12.kind;
                                switch (kind22) {
                                    case Weapon(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case Active(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case Talisman(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case BagItem(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case __D_Passive:
                                        var846 = "";
                                    case Consumable(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case PreciousLoot(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case Meta(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case Perk(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case Skin(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case Head(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case Aspect(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                    case BossRushStatueUnlock(_):
                                        var91 = ii12.getOnlyName(useNeutralName2);
                                        if (ii12.hasLevels()) {
                                            var93 = (" " : LocaleString).add(ii12.getNameSuffix());
                                        } else {
                                            var93 = "";
                                        }
                                        var92 = (var91 : LocaleString).add(var93);
                                        var846 = var92;
                                }
                            }
                        }
                    }
                }
            }
        }
        nameText.set_text(var846);
        var var76: Int = Std.int(this.get_pixelScale() * 2.0);
        var76 = -var76;
        nameText.set_lineSpacing(var76);
        var var1776: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 2);
        var var1781: Int = this.wid - Std.int(iconWeapon.get_pixelScale() * var1776);
        if (flowCD != null) {
            var1782 = flowCD.get_outerWidth();
        } else {
            var1782 = 0;
        }
        nameText.maxWidthWanted = var1781 - var1782 - Std.int(this.get_pixelScale() * 2.0);
        nameText.onResize();
        var var1791: Float = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 2);
        var76 = Std.int(iconWeapon.get_pixelScale() * var1791);
        var var1795: String = "id_spacingIconName";
        var guiById2: haxe.ds.StringMap<Dynamic> = Data.gui.byId;
        var91 = "id_spacingIconName";
        var v03: Null<Float> = (cast guiById2.get("id_spacingIconName") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "id_spacingIconName";
        }
        var var1807: Float = var76 + Std.int(this.get_pixelScale() * cast(v03, Float));
        var var1809: Int = Skill.ICONBG_SIZE;
        var var1811: Int = (iconWeapon.mainBg == null ? 0 : 12);
        var var245: Float = iconWeapon.get_pixelScale();
        var245 *= var1809 + var1811;
        var var1821: Float = (Std.int(var245) - Std.int(nameText.get_textHeight() * nameText.scaleY)) * 0.5;
        nameText.posChanged = true;
        nameText.x = var1807;
        nameText.posChanged = true;
        nameText.y = var1821;
        var76 = Skill.ICONBG_SIZE + (iconWeapon.mainBg == null ? 0 : 12);
        var lastY: Float = iconWeapon.y + Std.int(iconWeapon.get_pixelScale() * var76);
        var ii13: tool.InventItem = this.ii;
        if (ii13._itemData == null) {
            var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind23: tool.InventItemKind = ii13.kind;
            switch (kind23) {
                case Weapon(enumParam3642):
                    var1795 = enumParam3642;
                    var92 = enumParam3642;
                    var91 = enumParam3642;
                case Active(enumParam3643):
                    var1795 = enumParam3643;
                    var92 = enumParam3643;
                    var91 = enumParam3643;
                case Talisman(enumParam3644):
                    var1795 = enumParam3644;
                    var92 = enumParam3644;
                    var91 = enumParam3644;
                case BagItem(enumParam3645):
                    var1795 = enumParam3645;
                    var92 = enumParam3645;
                    var91 = enumParam3645;
                case __D_Passive:
                    var91 = null;
                case Consumable(enumParam3646):
                    var1795 = enumParam3646;
                    var92 = enumParam3646;
                    var91 = enumParam3646;
                case PreciousLoot(enumParam3647):
                    var1795 = enumParam3647;
                    var92 = enumParam3647;
                    var91 = enumParam3647;
                case Meta(enumParam3648):
                    var1795 = enumParam3648;
                    var92 = enumParam3648;
                    var91 = enumParam3648;
                case Perk(enumParam3649):
                    var1795 = enumParam3649;
                    var92 = enumParam3649;
                    var91 = enumParam3649;
                case Skin(enumParam3650):
                    var1795 = enumParam3650;
                    var92 = enumParam3650;
                    var91 = enumParam3650;
                case Head(enumParam3651):
                    var1795 = enumParam3651;
                    var92 = enumParam3651;
                    var91 = enumParam3651;
                case Aspect(enumParam3652):
                    var1795 = enumParam3652;
                    var92 = enumParam3652;
                    var91 = enumParam3652;
                case BossRushStatueUnlock(enumParam3653):
                    var1795 = enumParam3653;
                    var92 = enumParam3653;
                    var91 = enumParam3653;
            }
            ii13._itemData = dataItem10.byId.get(var1795);
        }
        var var1841: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii13._itemData);
        if (var1841.group != 4 && var1841.group != 5 && var1841.group != 6) {
            var ii4: tool.InventItem = this.ii;
            if (ii4._itemData == null) {
                dataItem11 = Data.item;
                kind24 = ii4.kind;
                switch (kind24) {
                    case Weapon(enumParam3654):
                        var1795 = enumParam3654;
                        var92 = enumParam3654;
                        var91 = enumParam3654;
                    case Active(enumParam3655):
                        var1795 = enumParam3655;
                        var92 = enumParam3655;
                        var91 = enumParam3655;
                    case Talisman(enumParam3656):
                        var1795 = enumParam3656;
                        var92 = enumParam3656;
                        var91 = enumParam3656;
                    case BagItem(enumParam3657):
                        var1795 = enumParam3657;
                        var92 = enumParam3657;
                        var91 = enumParam3657;
                    case __D_Passive:
                        var91 = null;
                    case Consumable(enumParam3658):
                        var1795 = enumParam3658;
                        var92 = enumParam3658;
                        var91 = enumParam3658;
                    case PreciousLoot(enumParam3659):
                        var1795 = enumParam3659;
                        var92 = enumParam3659;
                        var91 = enumParam3659;
                    case Meta(enumParam3660):
                        var1795 = enumParam3660;
                        var92 = enumParam3660;
                        var91 = enumParam3660;
                    case Perk(enumParam3661):
                        var1795 = enumParam3661;
                        var92 = enumParam3661;
                        var91 = enumParam3661;
                    case Skin(enumParam3662):
                        var1795 = enumParam3662;
                        var92 = enumParam3662;
                        var91 = enumParam3662;
                    case Head(enumParam3663):
                        var1795 = enumParam3663;
                        var92 = enumParam3663;
                        var91 = enumParam3663;
                    case Aspect(enumParam3664):
                        var1795 = enumParam3664;
                        var92 = enumParam3664;
                        var91 = enumParam3664;
                    case BossRushStatueUnlock(enumParam3665):
                        var1795 = enumParam3665;
                        var92 = enumParam3665;
                        var91 = enumParam3665;
                }
                ii4._itemData = dataItem11.byId.get(var1795);
            }
            var var1852: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii4._itemData);
            var1857 = var1852.group == 0 || var1852.group == 1 || var1852.group == 2 || var1852.group == 3;
        } else {
            var1857 = true;
        }
        if (!var1857) {
            var ii14: tool.InventItem = this.ii;
            if (ii14._itemData == null) {
                dataItem12 = Data.item;
                kind25 = ii14.kind;
                switch (kind25) {
                    case Weapon(enumParam3666):
                        var1795 = enumParam3666;
                        var92 = enumParam3666;
                        var91 = enumParam3666;
                    case Active(enumParam3667):
                        var1795 = enumParam3667;
                        var92 = enumParam3667;
                        var91 = enumParam3667;
                    case Talisman(enumParam3668):
                        var1795 = enumParam3668;
                        var92 = enumParam3668;
                        var91 = enumParam3668;
                    case BagItem(enumParam3669):
                        var1795 = enumParam3669;
                        var92 = enumParam3669;
                        var91 = enumParam3669;
                    case __D_Passive:
                        var91 = null;
                    case Consumable(enumParam3670):
                        var1795 = enumParam3670;
                        var92 = enumParam3670;
                        var91 = enumParam3670;
                    case PreciousLoot(enumParam3671):
                        var1795 = enumParam3671;
                        var92 = enumParam3671;
                        var91 = enumParam3671;
                    case Meta(enumParam3672):
                        var1795 = enumParam3672;
                        var92 = enumParam3672;
                        var91 = enumParam3672;
                    case Perk(enumParam3673):
                        var1795 = enumParam3673;
                        var92 = enumParam3673;
                        var91 = enumParam3673;
                    case Skin(enumParam3674):
                        var1795 = enumParam3674;
                        var92 = enumParam3674;
                        var91 = enumParam3674;
                    case Head(enumParam3675):
                        var1795 = enumParam3675;
                        var92 = enumParam3675;
                        var91 = enumParam3675;
                    case Aspect(enumParam3676):
                        var1795 = enumParam3676;
                        var92 = enumParam3676;
                        var91 = enumParam3676;
                    case BossRushStatueUnlock(enumParam3677):
                        var1795 = enumParam3677;
                        var92 = enumParam3677;
                        var91 = enumParam3677;
                }
                ii14._itemData = dataItem12.byId.get(var1795);
            }
            var250 = ii14._itemData.group == 7;
        } else {
            var250 = true;
        }
        if (var250) {
            var hSprite4: HSprite = new HSprite(Assets.ui, "walterWhite");
            super.addChild(hSprite4);
            var pivot7: SpritePivot = hSprite4.pivot;
            pivot7.centerFactorX = 0.0;
            pivot7.centerFactorY = 0.0;
            pivot7.usingFactor = true;
            pivot7.isUndefined = false;
            var zzSmooth3: Null<Bool> = null;
            if (zzSmooth3 != null) {
                hSprite4.smooth = zzSmooth3;
            }
            var mainInfoBg: HSprite = hSprite4;
            var wid2: Int = this.wid;
            if (outlineBox != null) {
                var1884 = Std.int(this.get_pixelScale() * 2.0);
            } else {
                var1884 = 0;
            }
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                frameData5 = hSprite4.frameData;
                hSprite4.rawTile.setPosition(frameData5.x, frameData5.y);
                hSprite4.rawTile.setSize(frameData5.wid, frameData5.hei);
                realX2 = frameData5.realX;
                var245 = frameData5.realY;
                realWid6 = frameData5.realWid;
                realHei6 = frameData5.realHei;
                var1902 = new h2d.col.IPoint();
                if (!hSprite4.pivot.isUndefined && !hSprite4.pivot.usingFactor) {
                    var1902.x = -Std.int(hSprite4.pivot.coordX + realX2);
                    var1902.y = -Std.int(hSprite4.pivot.coordY + var245);
                } else {
                    if (!hSprite4.pivot.isUndefined && hSprite4.pivot.usingFactor) {
                        var1902.x = -Std.int(realWid6 * hSprite4.pivot.centerFactorX + realX2);
                        var1902.y = -Std.int(realHei6 * hSprite4.pivot.centerFactorY + var245);
                    }
                }
            } else {
                rawTileWidth = hSprite4.rawTile.width;
                var245 = hSprite4.rawTile.height;
                var1902 = new h2d.col.IPoint();
                if (!hSprite4.pivot.isUndefined && !hSprite4.pivot.usingFactor) {
                    var1902.x = -Std.int(hSprite4.pivot.coordX);
                    var1902.y = -Std.int(hSprite4.pivot.coordY);
                } else {
                    if (!hSprite4.pivot.isUndefined && hSprite4.pivot.usingFactor) {
                        var1902.x = -Std.int(rawTileWidth * hSprite4.pivot.centerFactorX);
                        var1902.y = -Std.int(var245 * hSprite4.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = var1902.x;
            mainInfoBg.rawTile.dy = var1902.y;
            mainInfoBg.posChanged = true;
            mainInfoBg.scaleX = (wid2 - var1884) / mainInfoBg.rawTile.width;
            var var1974: Int = Std.int(this.get_pixelScale() * 27.0);
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                frameData6 = hSprite4.frameData;
                hSprite4.rawTile.setPosition(frameData6.x, frameData6.y);
                hSprite4.rawTile.setSize(frameData6.wid, frameData6.hei);
                var245 = frameData6.realX;
                realY6 = frameData6.realY;
                realWid7 = frameData6.realWid;
                realHei7 = frameData6.realHei;
                var1993 = new h2d.col.IPoint();
                if (!hSprite4.pivot.isUndefined && !hSprite4.pivot.usingFactor) {
                    var1993.x = -Std.int(hSprite4.pivot.coordX + var245);
                    var1993.y = -Std.int(hSprite4.pivot.coordY + realY6);
                } else {
                    if (!hSprite4.pivot.isUndefined && hSprite4.pivot.usingFactor) {
                        var1993.x = -Std.int(realWid7 * hSprite4.pivot.centerFactorX + var245);
                        var1993.y = -Std.int(realHei7 * hSprite4.pivot.centerFactorY + realY6);
                    }
                }
            } else {
                var245 = hSprite4.rawTile.width;
                rawTileHeight4 = hSprite4.rawTile.height;
                var1993 = new h2d.col.IPoint();
                if (!hSprite4.pivot.isUndefined && !hSprite4.pivot.usingFactor) {
                    var1993.x = -Std.int(hSprite4.pivot.coordX);
                    var1993.y = -Std.int(hSprite4.pivot.coordY);
                } else {
                    if (!hSprite4.pivot.isUndefined && hSprite4.pivot.usingFactor) {
                        var1993.x = -Std.int(var245 * hSprite4.pivot.centerFactorX);
                        var1993.y = -Std.int(rawTileHeight4 * hSprite4.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = var1993.x;
            mainInfoBg.rawTile.dy = var1993.y;
            mainInfoBg.posChanged = true;
            var245 = var1974;
            var mainInfoBgRawTile: h2d.Tile = mainInfoBg.rawTile;
            var245 /= mainInfoBgRawTile.height;
            mainInfoBg.scaleY = var245;
            mainInfoBg.alpha = 0.15;
            if (outlineBox != null) {
                var245 = Std.int(this.get_pixelScale());
            } else {
                var245 = 0.0;
            }
            mainInfoBg.posChanged = true;
            mainInfoBg.x = var245;
            mainInfoBg.posChanged = true;
            mainInfoBg.y = lastY;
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
                ii5 = this.ii;
                var2089 = 0;
                affixesLength = ii5.affixes.length;
                for (var244 in 0...affixesLength) {
                    affixes2 = cast ii5.affixes;
                    if (ii5.affixes[var244] == "ColorlessUp") {
                        var2089++;
                    }
                }
                if (var2089 > 0) {
                    var91 = pr.Game.ME.hero.inventory.getMainTier(false);
                    switch (var91) {
                        case "Brutality":
                            get2 = Data.truelle.byId.get("ColorlessBrutality");
                            tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                            var5510 = tile;
                        case "Survival":
                            get3 = Data.truelle.byId.get("ColorlessSurvival");
                            tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                            var5510 = tile;
                        case "Tactic":
                            get4 = Data.truelle.byId.get("ColorlessTactic");
                            tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                            var5510 = tile;
                        default:
                            var5510 = mainInfoBgRawTile;
                    }
                    bmp = new h2d.Bitmap(var5510, null);
                    var245 = this.get_pixelScale();
                    bmp.posChanged = true;
                    bmp.scaleX = var245;
                    bmp.posChanged = true;
                    bmp.scaleY = var245;
                    flowTierInfo.addChild(bmp);
                    langT13 = Lang.t;
                    ii6 = this.ii;
                    var2180 = 0;
                    var244 = ii6.affixes.length;
                    for (var257 in 0...var244) {
                        affixes3 = cast ii6.affixes;
                        if (ii6.affixes[var257] == "ColorlessUp") {
                            var2180++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT13.untranslated(var2180), null, null, null));
                }
                ii16 = this.ii;
                var91 = "BrutalityUp";
                var2191 = 0;
                var244 = ii16.affixes.length;
                for (var257 in 0...var244) {
                    affixes4 = cast ii16.affixes;
                    if (ii16.affixes[var257] == "BrutalityUp") {
                        var2191++;
                    }
                }
                if (var2191 > 0) {
                    bmp1 = Icon.createItemIcon("BrutalityUp", null);
                    var245 = this.get_pixelScale();
                    bmp1.posChanged = true;
                    bmp1.scaleX = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleY = var245;
                    flowTierInfo.addChild(bmp1);
                    langT14 = Lang.t;
                    ii7 = this.ii;
                    var2203 = 0;
                    var257 = ii7.affixes.length;
                    for (var2205 in 0...var257) {
                        affixes5 = cast ii7.affixes;
                        if (ii7.affixes[var2205] == "BrutalityUp") {
                            var2203++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT14.untranslated(var2203), null, null, null));
                }
                ii17 = this.ii;
                var92 = "TacticUp";
                var2215 = 0;
                var257 = ii17.affixes.length;
                for (var2217 in 0...var257) {
                    affixes6 = cast ii17.affixes;
                    if (ii17.affixes[var2217] == "TacticUp") {
                        var2215++;
                    }
                }
                if (var2215 > 0) {
                    if (flowTierInfo.children.length > 0) {
                        flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                    }
                    bmp1 = Icon.createItemIcon("TacticUp", null);
                    var245 = this.get_pixelScale();
                    bmp1.posChanged = true;
                    bmp1.scaleX = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleY = var245;
                    flowTierInfo.addChild(bmp1);
                    langT15 = Lang.t;
                    ii8 = this.ii;
                    var244 = 0;
                    affixesLength2 = ii8.affixes.length;
                    for (var2231 in 0...affixesLength2) {
                        affixes7 = cast ii8.affixes;
                        if (ii8.affixes[var2231] == "TacticUp") {
                            var244++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT15.untranslated(var244), null, null, null));
                }
                ii18 = this.ii;
                var93 = "SurvivalUp";
                var244 = 0;
                affixesLength3 = ii18.affixes.length;
                for (var2245 in 0...affixesLength3) {
                    affixes8 = cast ii18.affixes;
                    if (ii18.affixes[var2245] == "SurvivalUp") {
                        var244++;
                    }
                }
                if (var244 > 0) {
                    if (flowTierInfo.children.length > 0) {
                        flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                    }
                    bmp1 = Icon.createItemIcon("SurvivalUp", null);
                    var245 = this.get_pixelScale();
                    bmp1.posChanged = true;
                    bmp1.scaleX = var245;
                    bmp1.posChanged = true;
                    bmp1.scaleY = var245;
                    flowTierInfo.addChild(bmp1);
                    langT16 = Lang.t;
                    ii9 = this.ii;
                    var257 = 0;
                    affixesLength4 = ii9.affixes.length;
                    for (var2265 in 0...affixesLength4) {
                        affixes9 = cast ii9.affixes;
                        if (ii9.affixes[var2265] == "SurvivalUp") {
                            var257++;
                        }
                    }
                    flowTierInfo.addChild(Assets.makeText(langT16.untranslated(var257), null, null, null));
                }
                flowTierInfo.reflow();
                var245 = this.wid - 4.0 * this.get_pixelScale();
                var245 -= flowTierInfo.get_outerWidth();
                var2280 = Std.int(var245);
                var257 = Std.int(43.5 * this.get_pixelScale() - flowTierInfo.get_outerHeight() * 0.5);
                flowTierInfo.posChanged = true;
                flowTierInfo.x = var2280;
                flowTierInfo.posChanged = true;
                flowTierInfo.y = var257;
            }
            if (Main.ME.options.tierIcons && (this.mainTier != null || this.ii.hasAffix("Colorless"))) {
                if (this.ii.hasAffix("Colorless") && pr.Game.ME != null) {
                    tier = pr.Game.ME.hero.inventory.getMainTier(false);
                } else {
                    tier = this.mainTier;
                }
                flowTierType = new h2d.Flow(this);
                flowTierType.set_isVertical(true);
                flowTierType.set_horizontalAlign(h2d.FlowAlign.Middle);
                bmp2 = new TierIcon(tier, null);
                var245 = this.get_pixelScale() * 0.6;
                var245 *= Main.ME.options.itemNameTextScale;
                bmp2.posChanged = true;
                bmp2.scaleX = var245;
                bmp2.posChanged = true;
                bmp2.scaleY = var245;
                flowTierType.addChild(bmp2);
                var91 = Lang.getTierName(tier);
                text = Assets.makeText(var91, null, null, flowTierType);
                text.customScale = Main.ME.options.itemNameTextScale;
                if (flowTierInfo.children.length > 0) {
                    flowTierInfo.addSpacing(Std.int(4.0 * this.get_pixelScale()));
                }
                flowTierInfo.addChild(flowTierType);
                var245 = this.wid - 4.0 * this.get_pixelScale();
                var245 -= flowTierInfo.get_outerWidth();
                var2338 = Std.int(var245);
                var2347 = Std.int(43.5 * this.get_pixelScale() - flowTierInfo.get_outerHeight() * 0.5);
                flowTierInfo.posChanged = true;
                flowTierInfo.x = var2338;
                flowTierInfo.posChanged = true;
                flowTierInfo.y = var2347;
            }
            var mainInfo: Text = new Text(this, false, null, Main.ME.options.itemNameTextScale, null, null);
            var var2363: Int = this.wid - Std.int(this.get_pixelScale() * 6.0);
            if (flowTierInfo != null) {
                var2364 = flowTierInfo.get_outerWidth();
            } else {
                var2364 = 0;
            }
            mainInfo.maxWidthWanted = var2363 - var2364;
            mainInfo.onResize();
            mainInfo.set_textColor(16777215);
            this.setWeaponMainInfo(mainInfo);
            var var2373: Float = Std.int(this.get_pixelScale() * 3.0);
            var var2377: Int = Std.int(this.get_pixelScale() * 43.5);
            var var253: Float = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) * 0.5;
            var var2384: Float = var2377 - var253;
            mainInfo.posChanged = true;
            mainInfo.x = var2373;
            mainInfo.posChanged = true;
            mainInfo.y = var2384;
            var mainInfoBgScaleY: Float = mainInfoBg.scaleY;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                mainInfoBgFrameData = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData.x, mainInfoBgFrameData.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData.wid, mainInfoBgFrameData.hei);
                realX3 = mainInfoBgFrameData.realX;
                realY7 = mainInfoBgFrameData.realY;
                realWid8 = mainInfoBgFrameData.realWid;
                realHei8 = mainInfoBgFrameData.realHei;
                var2407 = new h2d.col.IPoint();
                if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                    var2407.x = -Std.int(mainInfoBg.pivot.coordX + realX3);
                    var2407.y = -Std.int(mainInfoBg.pivot.coordY + realY7);
                } else {
                    if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                        var2407.x = -Std.int(realWid8 * mainInfoBg.pivot.centerFactorX + realX3);
                        var2407.y = -Std.int(realHei8 * mainInfoBg.pivot.centerFactorY + realY7);
                    }
                }
            } else {
                rawTileWidth2 = mainInfoBg.rawTile.width;
                rawTileHeight5 = mainInfoBg.rawTile.height;
                var2407 = new h2d.col.IPoint();
                if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                    var2407.x = -Std.int(mainInfoBg.pivot.coordX);
                    var2407.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                        var2407.x = -Std.int(rawTileWidth2 * mainInfoBg.pivot.centerFactorX);
                        var2407.y = -Std.int(rawTileHeight5 * mainInfoBg.pivot.centerFactorY);
                    }
                }
            }
            mainInfoBg.rawTile.dx = var2407.x;
            mainInfoBg.rawTile.dy = var2407.y;
            var var2466: Float = mainInfoBgScaleY * mainInfoBg.rawTile.height;
            var253 = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
            if (var2466 < var253) {
                var2481 = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
                var278 = mainInfoBg.scaleY;
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    mainInfoBgFrameData2 = mainInfoBg.frameData;
                    mainInfoBg.rawTile.setPosition(mainInfoBgFrameData2.x, mainInfoBgFrameData2.y);
                    mainInfoBg.rawTile.setSize(mainInfoBgFrameData2.wid, mainInfoBgFrameData2.hei);
                    var279 = mainInfoBgFrameData2.realX;
                    realY2 = mainInfoBgFrameData2.realY;
                    realWid2 = mainInfoBgFrameData2.realWid;
                    realHei3 = mainInfoBgFrameData2.realHei;
                    var2489 = new h2d.col.IPoint();
                    if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                        var2489.x = -Std.int(mainInfoBg.pivot.coordX + var279);
                        var2489.y = -Std.int(mainInfoBg.pivot.coordY + realY2);
                    } else {
                        if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                            var2489.x = -Std.int(realWid2 * mainInfoBg.pivot.centerFactorX + var279);
                            var2489.y = -Std.int(realHei3 * mainInfoBg.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var279 = mainInfoBg.rawTile.width;
                    rawTileHeight6 = mainInfoBg.rawTile.height;
                    var2489 = new h2d.col.IPoint();
                    if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                        var2489.x = -Std.int(mainInfoBg.pivot.coordX);
                        var2489.y = -Std.int(mainInfoBg.pivot.coordY);
                    } else {
                        if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                            var2489.x = -Std.int(var279 * mainInfoBg.pivot.centerFactorX);
                            var2489.y = -Std.int(rawTileHeight6 * mainInfoBg.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = var2489.x;
                mainInfoBg.rawTile.dy = var2489.y;
                heightDiff = var2481 - var278 * mainInfoBg.rawTile.height;
                var257 = Std.int(mainInfo.get_textHeight() * mainInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
                if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                    mainInfoBgFrameData3 = mainInfoBg.frameData;
                    mainInfoBg.rawTile.setPosition(mainInfoBgFrameData3.x, mainInfoBgFrameData3.y);
                    mainInfoBg.rawTile.setSize(mainInfoBgFrameData3.wid, mainInfoBgFrameData3.hei);
                    realX4 = mainInfoBgFrameData3.realX;
                    realY8 = mainInfoBgFrameData3.realY;
                    realWid9 = mainInfoBgFrameData3.realWid;
                    realHei9 = mainInfoBgFrameData3.realHei;
                    var2561 = new h2d.col.IPoint();
                    if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                        var2561.x = -Std.int(mainInfoBg.pivot.coordX + realX4);
                        var2561.y = -Std.int(mainInfoBg.pivot.coordY + realY8);
                    } else {
                        if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                            var2561.x = -Std.int(realWid9 * mainInfoBg.pivot.centerFactorX + realX4);
                            var2561.y = -Std.int(realHei9 * mainInfoBg.pivot.centerFactorY + realY8);
                        }
                    }
                } else {
                    rawTileWidth3 = mainInfoBg.rawTile.width;
                    rawTileHeight7 = mainInfoBg.rawTile.height;
                    var2561 = new h2d.col.IPoint();
                    if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                        var2561.x = -Std.int(mainInfoBg.pivot.coordX);
                        var2561.y = -Std.int(mainInfoBg.pivot.coordY);
                    } else {
                        if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                            var2561.x = -Std.int(rawTileWidth3 * mainInfoBg.pivot.centerFactorX);
                            var2561.y = -Std.int(rawTileHeight7 * mainInfoBg.pivot.centerFactorY);
                        }
                    }
                }
                mainInfoBg.rawTile.dx = var2561.x;
                mainInfoBg.rawTile.dy = var2561.y;
                mainInfoBg.posChanged = true;
                mainInfoBg.scaleY = var257 / mainInfoBg.rawTile.height;
                var2632 = mainInfo.y + Std.int(this.get_pixelScale() * 3.0);
                mainInfo.posChanged = true;
                mainInfo.y = var2632;
                if (titleBg != null) {
                    titleBgScaleY = titleBg.scaleY;
                    if (!titleBg.destroyed && titleBg.lib != null && titleBg.groupName != null && titleBg.frameData != null) {
                        titleBgFrameData = titleBg.frameData;
                        titleBg.rawTile.setPosition(titleBgFrameData.x, titleBgFrameData.y);
                        titleBg.rawTile.setSize(titleBgFrameData.wid, titleBgFrameData.hei);
                        realX5 = titleBgFrameData.realX;
                        realY9 = titleBgFrameData.realY;
                        realWid10 = titleBgFrameData.realWid;
                        realHei10 = titleBgFrameData.realHei;
                        var2646 = new h2d.col.IPoint();
                        if (!titleBg.pivot.isUndefined && !titleBg.pivot.usingFactor) {
                            var2646.x = -Std.int(titleBg.pivot.coordX + realX5);
                            var2646.y = -Std.int(titleBg.pivot.coordY + realY9);
                        } else {
                            if (!titleBg.pivot.isUndefined && titleBg.pivot.usingFactor) {
                                var2646.x = -Std.int(realWid10 * titleBg.pivot.centerFactorX + realX5);
                                var2646.y = -Std.int(realHei10 * titleBg.pivot.centerFactorY + realY9);
                            }
                        }
                    } else {
                        rawTileWidth4 = titleBg.rawTile.width;
                        rawTileHeight8 = titleBg.rawTile.height;
                        var2646 = new h2d.col.IPoint();
                        if (!titleBg.pivot.isUndefined && !titleBg.pivot.usingFactor) {
                            var2646.x = -Std.int(titleBg.pivot.coordX);
                            var2646.y = -Std.int(titleBg.pivot.coordY);
                        } else {
                            if (!titleBg.pivot.isUndefined && titleBg.pivot.usingFactor) {
                                var2646.x = -Std.int(rawTileWidth4 * titleBg.pivot.centerFactorX);
                                var2646.y = -Std.int(rawTileHeight8 * titleBg.pivot.centerFactorY);
                            }
                        }
                    }
                    titleBg.rawTile.dx = var2646.x;
                    titleBg.rawTile.dy = var2646.y;
                    titleBg.posChanged = true;
                    titleBg.scaleY = titleBgScaleY + heightDiff / titleBg.rawTile.height;
                }
            }
            var mainInfoBgScaleY2: Float = mainInfoBg.scaleY;
            if (!mainInfoBg.destroyed && mainInfoBg.lib != null && mainInfoBg.groupName != null && mainInfoBg.frameData != null) {
                mainInfoBgFrameData4 = mainInfoBg.frameData;
                mainInfoBg.rawTile.setPosition(mainInfoBgFrameData4.x, mainInfoBgFrameData4.y);
                mainInfoBg.rawTile.setSize(mainInfoBgFrameData4.wid, mainInfoBgFrameData4.hei);
                var253 = mainInfoBgFrameData4.realX;
                var278 = mainInfoBgFrameData4.realY;
                var279 = mainInfoBgFrameData4.realWid;
                realHei11 = mainInfoBgFrameData4.realHei;
                var2714 = new h2d.col.IPoint();
                if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                    var2714.x = -Std.int(mainInfoBg.pivot.coordX + var253);
                    var2714.y = -Std.int(mainInfoBg.pivot.coordY + var278);
                } else {
                    if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
                        var2714.x = -Std.int(var279 * mainInfoBg.pivot.centerFactorX + var253);
                        var2714.y = -Std.int(realHei11 * mainInfoBg.pivot.centerFactorY + var278);
                    }
                }
            } else {
                var253 = mainInfoBg.rawTile.width;
                var278 = mainInfoBg.rawTile.height;
                var2714 = new h2d.col.IPoint();
                if (!mainInfoBg.pivot.isUndefined && !mainInfoBg.pivot.usingFactor) {
                    var2714.x = -Std.int(mainInfoBg.pivot.coordX);
                    var2714.y = -Std.int(mainInfoBg.pivot.coordY);
                } else {
                    if (!mainInfoBg.pivot.isUndefined && mainInfoBg.pivot.usingFactor) {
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
        var scrollableMask2: h2d.Mask = this.scrollableMask;
        var244 = Std.int(this.get_pixelScale() * 3.0);
        scrollableMask2.posChanged = true;
        scrollableMask2.x = var244;
        scrollableMask2.posChanged = true;
        scrollableMask2.y = lastY;
        this.scrollableContent = new h2d.Layers(this.scrollableMask);
        var scrollableContent2: h2d.Layers = this.scrollableContent;
        scrollableContent2.posChanged = true;
        scrollableContent2.x = 0.0;
        scrollableContent2.posChanged = true;
        scrollableContent2.y = 0.0;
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
        var244 = ii19._itemData.group;
        if (var244 != 7) {
            descInfo = new Text(this.scrollableContent, false, null, Main.ME.options.itemDescTextScale, ImageVerticalAlign.Middle, null);
            descInfo.maxWidthWanted = this.wid - Std.int(this.get_pixelScale() * 6.0);
            descInfo.onResize();
            descInfo.set_textColor(16777215);
            t = "";
            if (Main.ME.options.synergyFeedback) {
                dataItem14 = Data.item;
                iiKind = this.ii.kind;
                switch (iiKind) {
                    case Weapon(enumParam3678):
                        var91 = enumParam3678;
                        var93 = enumParam3678;
                        var92 = enumParam3678;
                    case Active(enumParam3679):
                        var91 = enumParam3679;
                        var93 = enumParam3679;
                        var92 = enumParam3679;
                    case Talisman(enumParam3680):
                        var91 = enumParam3680;
                        var93 = enumParam3680;
                        var92 = enumParam3680;
                    case BagItem(enumParam3681):
                        var91 = enumParam3681;
                        var93 = enumParam3681;
                        var92 = enumParam3681;
                    case __D_Passive:
                        var92 = null;
                    case Consumable(enumParam3682):
                        var91 = enumParam3682;
                        var93 = enumParam3682;
                        var92 = enumParam3682;
                    case PreciousLoot(enumParam3683):
                        var91 = enumParam3683;
                        var93 = enumParam3683;
                        var92 = enumParam3683;
                    case Meta(enumParam3684):
                        var91 = enumParam3684;
                        var93 = enumParam3684;
                        var92 = enumParam3684;
                    case Perk(enumParam3685):
                        var91 = enumParam3685;
                        var93 = enumParam3685;
                        var92 = enumParam3685;
                    case Skin(enumParam3686):
                        var91 = enumParam3686;
                        var93 = enumParam3686;
                        var92 = enumParam3686;
                    case Head(enumParam3687):
                        var91 = enumParam3687;
                        var93 = enumParam3687;
                        var92 = enumParam3687;
                    case Aspect(enumParam3688):
                        var91 = enumParam3688;
                        var93 = enumParam3688;
                        var92 = enumParam3688;
                    case BossRushStatueUnlock(enumParam3689):
                        var91 = enumParam3689;
                        var93 = enumParam3689;
                        var92 = enumParam3689;
                }
                for (synergy in (cast (cast dataItem14.byId.get(var92) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).synergy : Array<{ var tag: String; var trigger: Bool; }>)) {
                    var93 = synergy.tag;
                    var93 = SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                    t = t + var93;
                }
            }
            var92 = this.ii.getGameplayDesc(null);
            t1 = t + var92;
            var91 = descInfo.set_text(t1);
            descInfo.posChanged = true;
            descInfo.x = 0.0;
            descInfo.posChanged = true;
            descInfo.y = lastScrollableY;
            lastScrollableY += Std.int(descInfo.get_textHeight() * descInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
        }
        var affixBg: HSprite;
        if (!this.isIngame) {
            var ii20: tool.InventItem = this.ii;
            if (ii20._itemData == null) {
                dataItem15 = Data.item;
                kind27 = ii20.kind;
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
            var scrollableContent3: h2d.Layers = this.scrollableContent;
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
            var zzSmooth4: Null<Bool> = null;
            if (zzSmooth4 != null) {
                affixBg.smooth = zzSmooth4;
            }
            var257 = this.wid;
            if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                affixBgFrameData = affixBg.frameData;
                affixBg.rawTile.setPosition(affixBgFrameData.x, affixBgFrameData.y);
                affixBg.rawTile.setSize(affixBgFrameData.wid, affixBgFrameData.hei);
                var278 = affixBgFrameData.realX;
                var279 = affixBgFrameData.realY;
                realWid11 = affixBgFrameData.realWid;
                realHei12 = affixBgFrameData.realHei;
                var2923 = new h2d.col.IPoint();
                if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                    var2923.x = -Std.int(affixBg.pivot.coordX + var278);
                    var2923.y = -Std.int(affixBg.pivot.coordY + var279);
                } else {
                    if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                        var2923.x = -Std.int(realWid11 * affixBg.pivot.centerFactorX + var278);
                        var2923.y = -Std.int(realHei12 * affixBg.pivot.centerFactorY + var279);
                    }
                }
            } else {
                var278 = affixBg.rawTile.width;
                var279 = affixBg.rawTile.height;
                var2923 = new h2d.col.IPoint();
                if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                    var2923.x = -Std.int(affixBg.pivot.coordX);
                    var2923.y = -Std.int(affixBg.pivot.coordY);
                } else {
                    if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                        var2923.x = -Std.int(var278 * affixBg.pivot.centerFactorX);
                        var2923.y = -Std.int(var279 * affixBg.pivot.centerFactorY);
                    }
                }
            }
            affixBg.rawTile.dx = var2923.x;
            affixBg.rawTile.dy = var2923.y;
            affixBg.posChanged = true;
            affixBg.scaleX = var257 / affixBg.rawTile.width;
            var257 = Std.int(this.get_pixelScale() * 56.0);
            if (!affixBg.destroyed && affixBg.lib != null && affixBg.groupName != null && affixBg.frameData != null) {
                affixBgFrameData2 = affixBg.frameData;
                affixBg.rawTile.setPosition(affixBgFrameData2.x, affixBgFrameData2.y);
                affixBg.rawTile.setSize(affixBgFrameData2.wid, affixBgFrameData2.hei);
                var279 = affixBgFrameData2.realX;
                realY10 = affixBgFrameData2.realY;
                realWid12 = affixBgFrameData2.realWid;
                realHei13 = affixBgFrameData2.realHei;
                var3009 = new h2d.col.IPoint();
                if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                    var3009.x = -Std.int(affixBg.pivot.coordX + var279);
                    var3009.y = -Std.int(affixBg.pivot.coordY + realY10);
                } else {
                    if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                        var3009.x = -Std.int(realWid12 * affixBg.pivot.centerFactorX + var279);
                        var3009.y = -Std.int(realHei13 * affixBg.pivot.centerFactorY + realY10);
                    }
                }
            } else {
                var279 = affixBg.rawTile.width;
                rawTileHeight9 = affixBg.rawTile.height;
                var3009 = new h2d.col.IPoint();
                if (!affixBg.pivot.isUndefined && !affixBg.pivot.usingFactor) {
                    var3009.x = -Std.int(affixBg.pivot.coordX);
                    var3009.y = -Std.int(affixBg.pivot.coordY);
                } else {
                    if (!affixBg.pivot.isUndefined && affixBg.pivot.usingFactor) {
                        var3009.x = -Std.int(var279 * affixBg.pivot.centerFactorX);
                        var3009.y = -Std.int(rawTileHeight9 * affixBg.pivot.centerFactorY);
                    }
                }
            }
            affixBg.rawTile.dx = var3009.x;
            affixBg.rawTile.dy = var3009.y;
            affixBg.posChanged = true;
            affixBg.scaleY = var257 / affixBg.rawTile.height;
            affixBg.alpha = 0.08;
            var257 = this.wid;
            var pixelScale2: Int = Std.int(this.get_pixelScale());
            var var3087: Float = lastScrollableY + this.hei - Std.int(this.get_pixelScale());
            affixBg.posChanged = true;
            affixBg.x = var257 - pixelScale2;
            affixBg.posChanged = true;
            affixBg.y = var3087;
            this.colorize(affixBg, 15514148, 12566463, 11714781);
        }
        var var3093: Array<String> = ([] : Array<String>);
        for (var3097 in this.ii.affixes) {
            dataAffix = Data.affix;
            byId2 = dataAffix.byId;
            if ((cast dataAffix.byId.get(var3097) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).group != 0 && (cast Data.affix.byId.get(var3097) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).desc != null) {
                var3093.push(var3097);
            }
        }
        var a: Array<String> = var3093;
        if (a.length > 0 || this.ii.hasTag("NoAmmoPerk") || this.ii.hasTag("DualWeaponBase") || this.ii.hasTag("DualWeaponOffhand")) {
            if (descInfo != null) {
                scrollableContent4 = this.scrollableContent;
                line = new HSprite(Assets.ui, "walterWhite");
                if (scrollableContent4 != null) {
                    scrollableContent4.addChild(line);
                }
                linePivot = line.pivot;
                linePivot.centerFactorX = 0.0;
                linePivot.centerFactorY = 0.0;
                linePivot.usingFactor = true;
                linePivot.isUndefined = false;
                var zzSmooth5: Null<Bool> = null;
                if (zzSmooth5 != null) {
                    line.smooth = zzSmooth5;
                }
                wid3 = this.wid;
                var3133 = Std.int(this.get_pixelScale() * 6.0);
                line.posChanged = true;
                line.scaleX = wid3 - var3133;
                var278 = this.get_pixelScale();
                line.posChanged = true;
                line.scaleY = var278;
                line.alpha = 0.2;
                line.posChanged = true;
                line.x = 0.0;
                line.posChanged = true;
                line.y = lastScrollableY;
                lastScrollableY += Std.int(this.get_pixelScale() * 3.0) + line.scaleY;
            }
            if (this.ii.hasTag("NoAmmoPerk")) {
                affixInfo = new Text(this.scrollableContent, false, null, Main.ME.options.itemDescTextScale, ImageVerticalAlign.Middle, null);
                affixInfo.set_textColor(cast(Text.COLORS.get("AF"), Int));
                affixInfo.maxWidthWanted = this.wid - Std.int(this.get_pixelScale() * 6.0);
                affixInfo.onResize();
                affixInfo.posChanged = true;
                affixInfo.x = 0.0;
                affixInfo.posChanged = true;
                affixInfo.y = lastScrollableY;
                t = "";
                fromItem2 = tool.InventItem.fromItem("P_Ammo", null);
                kind28 = fromItem2.kind;
                switch (kind28) {
                    case Weapon(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3176 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3176 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3176);
                        var9310 = mutationName;
                    case Active(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3182 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3182 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3182);
                        var9310 = mutationName;
                    case Talisman(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3189 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3189 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3189);
                        var9310 = mutationName;
                    case BagItem(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3196 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3196 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3196);
                        var9310 = mutationName;
                    case __D_Passive:
                        var9310 = "";
                    case Consumable(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3203 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3203 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3203);
                        var9310 = mutationName;
                    case PreciousLoot(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3210 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3210 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3210);
                        var9310 = mutationName;
                    case Meta(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3217 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3217 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3217);
                        var9310 = mutationName;
                    case Perk(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3224 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3224 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3224);
                        var9310 = mutationName;
                    case Skin(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3231 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3231 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3231);
                        var9310 = mutationName;
                    case Head(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3238 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3238 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3238);
                        var9310 = mutationName;
                    case Aspect(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3245 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3245 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3245);
                        var9310 = mutationName;
                    case BossRushStatueUnlock(_):
                        var92 = fromItem2.getOnlyName(false);
                        if (fromItem2.hasLevels()) {
                            var3252 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                        } else {
                            var3252 = "";
                        }
                        mutationName = (var92 : LocaleString).add(var3252);
                        var9310 = mutationName;
                    default:
                        var9310 = var93;
                }
                var92 = (t.length > 0 ? "\n" : "") + GetText.inlineL113(Lang.t, "Ne profite pas de la mutation {::m::@CL}.", { _m: var9310 });
                t1 = t + var92;
                var91 = affixInfo.set_text(t1);
                lastScrollableY += Std.int(affixInfo.get_textHeight() * affixInfo.scaleY) + Std.int(this.get_pixelScale() * 3.0);
            }
            var isLegendaryAffix: ((String) -> Bool) = function(k: String): Bool {
        var var11: String = "";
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
        var legendAffixes: Array<Dynamic> = arg0Ii._itemData.legendAffixes;
        if (legendAffixes == null) {
            return false;
        }
        for (affix in legendAffixes) {
            if (k == affix.affix) {
                return true;
            }
        }
        return false;
    };
            var affixPriorityCompare: ((String, String) -> Int) = function(a: String, b: String): Int {
        var bSortPrio: Int;
        var aSortPrio: Int = (isLegendaryAffix(a) ? 999 : (cast Data.affix.byId.get(a) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).sortPriority);
        if (isLegendaryAffix(b)) {
            bSortPrio = 999;
        } else {
            bSortPrio = (cast Data.affix.byId.get(b) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).sortPriority;
        }
        return -Reflect.compare(aSortPrio, bSortPrio);
    };
            var var316: ((String, String) -> Int) = (a, b) -> affixPriorityCompare(a, b);
            if (var316 == null) {
                var317 = null;
            } else {
                var317 = (__anon_6724).bind(var316, _, _);
            }
            var3093.sort(var317);
            for (k in a) {
                isLegendaryAffix1 = isLegendaryAffix(k);
                scrollableContent5 = this.scrollableContent;
                var3278 = false;
                var3281 = Main.ME;
                options2 = var3281.options;
                var279 = var3281.options.itemDescTextScale;
                var3283 = ImageVerticalAlign.Middle;
                affixInfo = new Text(scrollableContent5, var3278, null, var279, var3283, null);
                var3286 = Text.COLORS;
                var91 = (isLegendaryAffix1 ? "LE" : "AF");
                get5 = var3286.get(var91);
                affixInfo.set_textColor(cast(get5, Int));
                wid4 = this.wid;
                pixelScale3 = this.get_pixelScale();
                affixInfo.maxWidthWanted = wid4 - Std.int(pixelScale3 * 6.0);
                affixInfo.onResize();
                affixInfo.posChanged = true;
                affixInfo.x = 0.0;
                affixInfo.posChanged = true;
                affixInfo.y = lastScrollableY;
                t = "";
                hasSynergyIcon = false;
                if (Main.ME.options.synergyFeedback) {
                    dataAffix2 = Data.affix;
                    byId3 = dataAffix2.byId;
                    get6 = dataAffix2.byId.get(k);
                    var3308 = get6;
                    for (synergy in var3308.synergy) {
                        var93 = synergy.tag;
                        var93 = SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                        var92 = t + var93;
                        t = var92;
                        hasSynergyIcon = true;
                    }
                }
                if (isLegendaryAffix1) {
                    icon = "{iconAffectLegendary@img}";
                } else {
                    dataAffix3 = Data.affix;
                    byId4 = dataAffix3.byId;
                    get7 = dataAffix3.byId.get(k);
                    var3321 = get7;
                    commonProps2 = var3321.commonProps;
                    commonPropsIsBadAffix = var3321.commonProps.isBadAffix;
                    if (cast(commonPropsIsBadAffix, Bool)) {
                        icon = "{iconNegativeAffix@img}";
                    } else {
                        dataAffix4 = Data.affix;
                        byId5 = dataAffix4.byId;
                        get8 = dataAffix4.byId.get(k);
                        var92 = (cast get8 : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).id;
                        if (var92 == "QuadDamage") {
                            icon = "{iconAffectQuad@img}";
                        } else {
                            dataAffix5 = Data.affix;
                            byId6 = dataAffix5.byId;
                            get9 = dataAffix5.byId.get(k);
                            var92 = (cast get9 : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).id;
                            if (var92 == "DoubleDamage") {
                                icon = "{iconAffectDouble@img}";
                            } else {
                                dataAffix6 = Data.affix;
                                byId7 = dataAffix6.byId;
                                get10 = dataAffix6.byId.get(k);
                                if ((cast get10 : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).id == "Leech") {
                                    icon = "{iconAffectLeech@img}";
                                } else {
                                    dataAffix7 = Data.affix;
                                    byId8 = dataAffix7.byId;
                                    icon = ((cast dataAffix7.byId.get(k) : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).group == 3 ? "{iconRare@img}" : (hasSynergyIcon ? "" : "{iconAffix@img}"));
                                }
                            }
                        }
                    }
                }
                t1 = t + icon;
                ii21 = this.ii;
                affixDesc = this.ii.getAffixDesc(k);
                t1 = t1 + affixDesc;
                affixInfo.set_text(t1);
                textHeight = affixInfo.get_textHeight();
                affixInfoScaleY = affixInfo.scaleY;
                lastScrollableY += Std.int(textHeight * affixInfo.scaleY);
            }
            lastScrollableY += Std.int(this.get_pixelScale() * 3.0);
        }
        this.scrollableContentHeight = lastScrollableY;
        if (this.isIngame) {
            var scrollableContentHeight2: Float = this.scrollableContentHeight;
            if (scrollableContentHeight2 > 0.0) {
                var3366 = Std.int(scrollableContentHeight2 + 0.5);
                var3370 = (var3366 < scrollableContentHeight2 ? var3366 + 1 : var3366);
            } else {
                if (scrollableContentHeight2 < 0.0) {
                    var3374 = Std.int(scrollableContentHeight2 - 0.5);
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
                var3419 = this.wid - clScroll.get_outerWidth() >> 1;
                hei2 = this.hei;
                outerHeight = clScroll.get_outerHeight();
                clScroll.posChanged = true;
                clScroll.x = var3419;
                clScroll.posChanged = true;
                clScroll.y = hei2 - outerHeight;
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
            var var3463: Array<Int> = [6];
            if (this.buyValue != null) {
                var3469 = GetText.inlineL113(Lang.t, "Acheter", null);
            } else {
                var3469 = GetText.inlineL113(Lang.t, "Prendre", null);
            }
            flowButton.addChild(new ControlLabel(var3463, var3469, false, null, false, null));
            var valid: Bool = true;
            if (this.sellValue != null) {
                clSell = new ControlLabel([6], GetText.inlineL113(Lang.t, "Recycler ({::v::@GO}{iconCoin@img})", { _v: this.sellValue }), true, null, false, null);
                flowButton.addChild(clSell);
            }
            flowButton.reflow();
            flowButton.posChanged = true;
            flowButton.x = 0.0;
            flowButton.posChanged = true;
            flowButton.y = lastY;
            if (flowButton.get_outerWidth() >= this.wid) {
                valid = false;
            } else {
                var3511 = this.wid - flowButton.get_outerWidth() >> 1;
                flowButton.posChanged = true;
                flowButton.x = var3511;
            }
            this.hei = Std.int(flowButton.y + flowButton.get_outerHeight() + Std.int(this.get_pixelScale() * 2.0));
            if (this.ii.hasAffix("Legendary")) {
                var3530 = Std.int(this.get_pixelScale() * 112.0);
                hei3 = this.hei;
                if (hei3 < var3530) {
                    var3532 = var3530;
                } else {
                    var3532 = hei3;
                }
                this.hei = var3532;
            }
            this.box.onResize(this.wid, this.hei);
            outlineBox.onResize(this.wid, this.hei);
            if (!valid) {
                pprocess2 = this.pprocess;
                wid5 = this.wid;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var3545 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var3545 = hxd.Window.getInstance().get_width();
                }
                var3547 = wid5 < var3545 * 0.4;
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
            if (_value == null) {
                v = 0.0;
            } else {
                typeof2 = Type.typeof(_value);
                switch (typeof2) {
                    case TInt, TFloat:
                        v = cast(_value, Float);
                    case TBool:
                        v = (cast(_value, Bool) == true ? 1.0 : 0.0);
                    case TClass(kind2):
                        if (kind2 != hl.types.ArrayBase) {
                            if (kind2 != String) {
                                v = 0.0;
                            } else {
                                if (_value == null) {
                                    var29 = null;
                                } else {
                                    var29 = Std.string(_value);
                                }
                                v = cast(Std.parseInt("0x" + var29.substr(1, 999)), Int);
                            }
                        } else {
                            var18 = _value;
                            if (var18.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var44 = var18[0];
                                    if (null == null) {
                                        var22 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var54 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var54;
                                        var22 = 0.9 + ((Std.int(var54) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var66 = var44 * var22;
                                    if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                        var79 = Std.int((var66 > 0.0 ? var66 + 0.5 : (var66 < 0.0 ? var66 - 0.5 : 0.0)));
                                    } else {
                                        var79 = var66;
                                    }
                                    v = var79;
                                } else {
                                    v = var18[0];
                                }
                            } else {
                                if (false) {
                                    v = (var18[0] + var18[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var97 = var18[0];
                                        v = var97 + Math.random() * (var18[1] - var97);
                                    } else {
                                        var113 = var18[0];
                                        var121 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var121;
                                        v = var113 + ((Std.int(var121) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var113);
                                    }
                                }
                            }
                        }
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
