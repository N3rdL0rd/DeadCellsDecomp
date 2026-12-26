// This file has been completely decompiled.
package ui.sel;

import ui.sel.GridSelector;
import ui.HUD;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.ColorMap;
import shader.DirLighted;
import shader.GlowKey;
import shader.NormalMap;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Text;
import ui.icon.Icon;

class HeadSelector extends GridSelector {
    public var heroSpr: HSprite;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;
    public var headContainer: h2d.Object<Dynamic>;
    public var heads: Array<{ var head: tool.HeroHead; var id: String; }>;
    public var userSkin: String;
    public var userHead: String;
    public var curHeadId: Int;
    public var rightFlowHei: Int;
    public var rightFlowWid: Int;
    public var nameText: Text;
    public var descText: Text;
    public var hintText: Text;
    public var lockedSprite: HSprite;

    public function new() {
        this.rightFlowWid = 192;
        this.rightFlowHei = 192;
        this.userSkin = pr.Game.ME.user.heroSkin;
        this.userHead = pr.Game.ME.user.heroHeadSkin;
        super();
    }

    public override function get_wid(): Int {
        return 6;
    }

    public override function setControlLabel(): Void {
        var cond: (Void -> Bool) = null;
        super.createControlLabel([cast { acts: [14], label: Lang.t.get("Valider", null), cond: cond }, cast { acts: [16], label: Lang.t.get("Retour", null), cond: cond }]);
    }

    public override function pauseGame(): Void {
        HUD.ME.hide(null);
    }

    public override function initGrid(): Void {
        var heroHead: tool.HeroHead;
        var var36: pr.Game;
        var user2: User;
        var hasUnlockedItem2: Bool;
        var var41: ((Dynamic, Dynamic) -> Int);
        this.heads = ([] : Array<{ var head: tool.HeroHead; var id: String; }>);
        var i: Int = 0;
        this.headContainer = new h2d.Object<Dynamic>(this.root);
        this.createHeroSpr();
        var get2: SpriteLib = Assets.lib.get("atlas/customHead.atlas");
        var var13: Null<Float> = 0.5;
        var var14: Null<Float> = 0.5;
        var headContainer2: h2d.Object<Dynamic> = this.headContainer;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "noHead", 0, null);
        if (headContainer2 != null) {
            headContainer2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var13, Float);
        pivot2.centerFactorY = cast(var14, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.lockedSprite = hSprite;
        this.lockedSprite.set_visible(false);
        var availableHeads: Array<{ var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }> = cast (cast (Data.customHead.all)).copy();
        for (headInf in availableHeads) {
            heroHead = null;
            var36 = pr.Game.ME;
            user2 = var36.user;
            hasUnlockedItem2 = var36.user.itemMeta.hasUnlockedItem(headInf.item);
            if (hasUnlockedItem2) {
                heroHead = this.createHeroHead(headInf);
            }
            i++;
            this.heads.push(cast { id: headInf.item, head: heroHead });
        }
        var heads2: Array<{ var head: tool.HeroHead; var id: String; }> = cast this.heads;
        if (((a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1)) == null) {
            var41 = null;
        } else {
            var41 = (a, b) -> (pr.Game.ME.user.itemMeta.hasUnlockedItem(a.id) && !pr.Game.ME.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1);
        }
        heads2.sort(var41);
        super.initEntries(this.heads.length);
        var headsLength: Int = this.heads.length;
        for (i in 0...headsLength) {
            if (this.heads[i].id == this.userHead) {
                this.curHeadId = i;
                break;
            }
        }
        super.disableScrollTweenOnce();
        super.selectEntry(this.entries[this.curHeadId]);
    }

    public function createHeroSpr(): Void {
        this.heroSpr = null;
        var userSkinInfos: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = (cast pr.Game.ME.user.getHeroSkinInfos());
        var get2: SpriteLib = Assets.lib.get("atlas/heroSkins.atlas");
        var var12: Null<Float> = 0.5;
        var var13: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var headContainer2: h2d.Object<Dynamic> = this.headContainer;
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var12 == null) {
            var12 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, userSkinInfos.model + "_idle", 0, null);
        if (headContainer2 != null) {
            headContainer2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var12, Float);
        pivot2.centerFactorY = cast(var13, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        this.heroSpr = hSprite;
        this.heroSpr.get_anim().play(userSkinInfos.model + "_idle", null, null).loop(null);
        this.heroSpr.get_anim().genSpeed = 0.5;
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/heroSkins_tracks.json"));
        (cast this.heroSpr.addShader(new DirLighted()) : DirLighted);
        var normalMap: h3d.mat.Texture = ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/heroSkins0_n.png", hxd.res.Image); }) : hxd.res.Image));
        normalMap.set_filter(h3d.mat.Filter.Nearest);
        var normalShader: NormalMap = new NormalMap(normalMap);
        (cast this.heroSpr.addShader(normalShader) : NormalMap);
        var skinInfo: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = Cdb.getSkinInfo(userSkinInfos.item);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = tool.CdbTypeConverter.getGlowData(cast skinInfo);
        var glowShader: GlowKey = (cast this.heroSpr.getShader(GlowKey) : GlowKey);
        if (glowShader == null) {
            glowShader = new GlowKey(null);
            (cast this.heroSpr.addShader(glowShader) : GlowKey);
        }
        glowShader.setGlowDatas(colorsData);
        var map: h3d.mat.Texture = Assets.getHeroColorMap(userSkinInfos);
        if (map != null) {
            (cast this.heroSpr.addShader(new ColorMap(map)) : ColorMap);
        }
    }

    public function createHeroHead(headInf: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; }): tool.HeroHead {
        var heroHead: tool.HeroHead = pr.Game.ME.hero.createHead();
        heroHead.forcedCustomHead = headInf;
        heroHead.init(pr.Game.ME.curLevel, this.headContainer, true);
        if (heroHead.customHeadSpr != null) {
            heroHead.customHeadSpr.blendMode = h2d.BlendMode.Alpha;
        }
        if (heroHead.eye != null) {
            heroHead.eye.blendMode = h2d.BlendMode.Alpha;
        }
        heroHead.heroHasHead = false;
        return heroHead;
    }

    public override function initRightFlow(): Void {
        this.rightFlow = FlowBox.createBoxValidation(null, cast 5, cast 5, false, null);
        this.rightFlow.set_isVertical(true);
        this.rightFlow.set_verticalAlign(this.rightFlow.set_horizontalAlign(h2d.FlowAlign.Middle));
        this.mainFlow.addChild(this.rightFlow);
        this.nameText = Assets.makeText(Lang.t.untranslated(""), null, true, null);
        this.nameText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.nameText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.nameText);
        this.descText = Assets.makeText(Lang.t.untranslated(""), null, null, null);
        this.descText.set_textColor(cast(Text.COLORS.get("ST"), Int));
        this.descText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.descText);
        this.hintText = Assets.makeText(Lang.t.untranslated(""), null, null, null);
        this.hintText.set_textAlign(h2d.Align.MultilineCenter);
        this.root.addChild(this.hintText);
    }

    public override function isEntryLocked(i: Int): Bool {
        return !pr.Game.ME.user.itemMeta.hasUnlockedItem(this.heads[i].id);
    }

    public function isEntryIncompatible(i: Int): Bool {
        var heroSkin = Main.ME.user.getHeroSkinInfos();
        if (heroSkin == null) {
            return false;
        }
        var headId = this.heads[i].id;
        var incompatibleHeads = heroSkin.incompatibleHeads;
        var index = 0;
        while (index < incompatibleHeads.length) {
            if (incompatibleHeads[index++].head == headId) {
                return true;
            }
        }
        return !heroSkin.head;
    }

    public override function getIconBmp(i: Int, p: h2d.Object<Dynamic>): h2d.Object<Dynamic> {
        var icon: Icon = Icon.createItemIcon(this.heads[i].id, p);
        if (this.isEntryIncompatible(i)) {
            icon.alpha = 0.3;
        }
        return icon;
    }

    public function setHeadVisibility(head: { var head: tool.HeroHead; var id: String; }, visible: Bool): Void {
        if (head == null) {
            return;
        }
        if (head.head != null) {
            head.head.heroHasHead = visible;
        }
    }

    public override function beforeUpdateSelection(): Void {
        var var2: { var head: tool.HeroHead; var id: String; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]);
        this.setHeadVisibility(var2, false);
    }

    public override function updateRightFlow(): Void {
        var var13: { var head: tool.HeroHead; var id: String; };
        var var353: { var head: tool.HeroHead; var id: String; };
        var nameText2: Text;
        var var383: { var head: tool.HeroHead; var id: String; };
        var fromItem2: tool.InventItem;
        var var397: String;
        var langT: GetText;
        var kind2: tool.InventItemKind;
        var onlyName: String;
        var var404: String;
        var var25: String;
        var onlyName2: String;
        var var412: String;
        var onlyName3: String;
        var var421: String;
        var onlyName4: String;
        var var430: String;
        var onlyName5: String;
        var var440: String;
        var onlyName6: String;
        var var449: String;
        var onlyName7: String;
        var var458: String;
        var onlyName8: String;
        var var467: String;
        var onlyName9: String;
        var var476: String;
        var onlyName10: String;
        var var485: String;
        var onlyName11: String;
        var var494: String;
        var onlyName12: String;
        var var503: String;
        var langT2: GetText;
        var kind3: tool.InventItemKind;
        var onlyName13: String;
        var var522: String;
        var var26: String;
        var onlyName14: String;
        var var530: String;
        var onlyName15: String;
        var var539: String;
        var onlyName16: String;
        var var548: String;
        var onlyName17: String;
        var var558: String;
        var onlyName18: String;
        var var567: String;
        var onlyName19: String;
        var var576: String;
        var onlyName20: String;
        var var585: String;
        var onlyName21: String;
        var var594: String;
        var onlyName22: String;
        var var603: String;
        var onlyName23: String;
        var var612: String;
        var onlyName24: String;
        var var621: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var58: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier12: String;
        var langT3: GetText;
        var kind6: tool.InventItemKind;
        var onlyName25: String;
        var var682: String;
        var var27: String;
        var onlyName26: String;
        var var690: String;
        var onlyName27: String;
        var var699: String;
        var onlyName28: String;
        var var708: String;
        var onlyName29: String;
        var var718: String;
        var onlyName30: String;
        var var727: String;
        var onlyName31: String;
        var var736: String;
        var onlyName32: String;
        var var745: String;
        var onlyName33: String;
        var var754: String;
        var onlyName34: String;
        var var763: String;
        var onlyName35: String;
        var var772: String;
        var onlyName36: String;
        var var781: String;
        var langT4: GetText;
        var kind7: tool.InventItemKind;
        var onlyName37: String;
        var var800: String;
        var onlyName38: String;
        var var809: String;
        var onlyName39: String;
        var var818: String;
        var onlyName40: String;
        var var827: String;
        var onlyName41: String;
        var var837: String;
        var onlyName42: String;
        var var846: String;
        var onlyName43: String;
        var var855: String;
        var onlyName44: String;
        var var864: String;
        var onlyName45: String;
        var var873: String;
        var onlyName46: String;
        var var882: String;
        var onlyName47: String;
        var var891: String;
        var onlyName48: String;
        var var900: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var85: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var langT5: GetText;
        var kind10: tool.InventItemKind;
        var onlyName49: String;
        var var967: String;
        var onlyName50: String;
        var var976: String;
        var onlyName51: String;
        var var985: String;
        var onlyName52: String;
        var var994: String;
        var onlyName53: String;
        var var1004: String;
        var onlyName54: String;
        var var1013: String;
        var onlyName55: String;
        var var1022: String;
        var onlyName56: String;
        var var1031: String;
        var onlyName57: String;
        var var1040: String;
        var onlyName58: String;
        var var1049: String;
        var onlyName59: String;
        var var1058: String;
        var onlyName60: String;
        var var1067: String;
        var langT6: GetText;
        var kind11: tool.InventItemKind;
        var onlyName61: String;
        var var1086: String;
        var onlyName62: String;
        var var1095: String;
        var onlyName63: String;
        var var1104: String;
        var onlyName64: String;
        var var1113: String;
        var onlyName65: String;
        var var1123: String;
        var onlyName66: String;
        var var1132: String;
        var onlyName67: String;
        var var1141: String;
        var onlyName68: String;
        var var1150: String;
        var onlyName69: String;
        var var1159: String;
        var onlyName70: String;
        var var1168: String;
        var onlyName71: String;
        var var1177: String;
        var onlyName72: String;
        var var1186: String;
        var langT7: GetText;
        var kind12: tool.InventItemKind;
        var onlyName73: String;
        var var1205: String;
        var onlyName74: String;
        var var1214: String;
        var onlyName75: String;
        var var1223: String;
        var onlyName76: String;
        var var1232: String;
        var onlyName77: String;
        var var1242: String;
        var onlyName78: String;
        var var1251: String;
        var onlyName79: String;
        var var1260: String;
        var onlyName80: String;
        var var1269: String;
        var onlyName81: String;
        var var1278: String;
        var onlyName82: String;
        var var1287: String;
        var onlyName83: String;
        var var1296: String;
        var onlyName84: String;
        var var1305: String;
        var kind13: tool.InventItemKind;
        var onlyName85: String;
        var var1321: String;
        var onlyName86: String;
        var var1330: String;
        var onlyName87: String;
        var var1339: String;
        var onlyName88: String;
        var var1348: String;
        var onlyName89: String;
        var var1358: String;
        var onlyName90: String;
        var var1367: String;
        var onlyName91: String;
        var var1376: String;
        var onlyName92: String;
        var var1385: String;
        var onlyName93: String;
        var var1394: String;
        var onlyName94: String;
        var var1403: String;
        var onlyName95: String;
        var var1412: String;
        var onlyName96: String;
        var var1421: String;
        var langT8: GetText;
        var kind14: tool.InventItemKind;
        var onlyName97: String;
        var var1435: String;
        var onlyName98: String;
        var var1444: String;
        var onlyName99: String;
        var var1453: String;
        var onlyName100: String;
        var var1462: String;
        var onlyName101: String;
        var var1472: String;
        var onlyName102: String;
        var var1481: String;
        var onlyName103: String;
        var var1490: String;
        var onlyName104: String;
        var var1499: String;
        var onlyName105: String;
        var var1508: String;
        var onlyName106: String;
        var var1517: String;
        var onlyName107: String;
        var var1526: String;
        var onlyName108: String;
        var var1535: String;
        var langT9: GetText;
        var kind15: tool.InventItemKind;
        var onlyName109: String;
        var var1554: String;
        var onlyName110: String;
        var var1563: String;
        var onlyName111: String;
        var var1572: String;
        var onlyName112: String;
        var var1581: String;
        var onlyName113: String;
        var var1591: String;
        var onlyName114: String;
        var var1600: String;
        var onlyName115: String;
        var var1609: String;
        var onlyName116: String;
        var var1618: String;
        var onlyName117: String;
        var var1627: String;
        var onlyName118: String;
        var var1636: String;
        var onlyName119: String;
        var var1645: String;
        var onlyName120: String;
        var var1654: String;
        var langT10: GetText;
        var kind16: tool.InventItemKind;
        var onlyName121: String;
        var var1673: String;
        var onlyName122: String;
        var var1682: String;
        var onlyName123: String;
        var var1691: String;
        var onlyName124: String;
        var var1700: String;
        var onlyName125: String;
        var var1710: String;
        var onlyName126: String;
        var var1719: String;
        var onlyName127: String;
        var var1728: String;
        var onlyName128: String;
        var var1737: String;
        var onlyName129: String;
        var var1746: String;
        var onlyName130: String;
        var var1755: String;
        var onlyName131: String;
        var var1764: String;
        var onlyName132: String;
        var var1773: String;
        var kind17: tool.InventItemKind;
        var onlyName133: String;
        var var1789: String;
        var onlyName134: String;
        var var1798: String;
        var onlyName135: String;
        var var1807: String;
        var onlyName136: String;
        var var1816: String;
        var onlyName137: String;
        var var1826: String;
        var onlyName138: String;
        var var1835: String;
        var onlyName139: String;
        var var1844: String;
        var onlyName140: String;
        var var1853: String;
        var onlyName141: String;
        var var1862: String;
        var onlyName142: String;
        var var1871: String;
        var onlyName143: String;
        var var1880: String;
        var onlyName144: String;
        var var1889: String;
        var var1905: { var head: tool.HeroHead; var id: String; };
        var heroSkin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; };
        var nameText3: Text;
        var var1928: { var head: tool.HeroHead; var id: String; };
        var fromItem3: tool.InventItem;
        var var1942: String;
        var langT11: GetText;
        var kind18: tool.InventItemKind;
        var onlyName145: String;
        var var1953: String;
        var onlyName146: String;
        var var1962: String;
        var onlyName147: String;
        var var1971: String;
        var onlyName148: String;
        var var1980: String;
        var onlyName149: String;
        var var1990: String;
        var onlyName150: String;
        var var1999: String;
        var onlyName151: String;
        var var2008: String;
        var onlyName152: String;
        var var2017: String;
        var onlyName153: String;
        var var2026: String;
        var onlyName154: String;
        var var2035: String;
        var onlyName155: String;
        var var2044: String;
        var onlyName156: String;
        var var2053: String;
        var langT12: GetText;
        var kind19: tool.InventItemKind;
        var onlyName157: String;
        var var2072: String;
        var onlyName158: String;
        var var2081: String;
        var onlyName159: String;
        var var2090: String;
        var onlyName160: String;
        var var2099: String;
        var onlyName161: String;
        var var2109: String;
        var onlyName162: String;
        var var2118: String;
        var onlyName163: String;
        var var2127: String;
        var onlyName164: String;
        var var2136: String;
        var onlyName165: String;
        var var2145: String;
        var onlyName166: String;
        var var2154: String;
        var onlyName167: String;
        var var2163: String;
        var onlyName168: String;
        var var2172: String;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind20: tool.InventItemKind;
        var var210: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind21: tool.InventItemKind;
        var tier13: String;
        var langT13: GetText;
        var kind22: tool.InventItemKind;
        var onlyName169: String;
        var var2237: String;
        var onlyName170: String;
        var var2246: String;
        var onlyName171: String;
        var var2255: String;
        var onlyName172: String;
        var var2264: String;
        var onlyName173: String;
        var var2274: String;
        var onlyName174: String;
        var var2283: String;
        var onlyName175: String;
        var var2292: String;
        var onlyName176: String;
        var var2301: String;
        var onlyName177: String;
        var var2310: String;
        var onlyName178: String;
        var var2319: String;
        var onlyName179: String;
        var var2328: String;
        var onlyName180: String;
        var var2337: String;
        var langT14: GetText;
        var kind23: tool.InventItemKind;
        var onlyName181: String;
        var var2356: String;
        var onlyName182: String;
        var var2365: String;
        var onlyName183: String;
        var var2374: String;
        var onlyName184: String;
        var var2383: String;
        var onlyName185: String;
        var var2393: String;
        var onlyName186: String;
        var var2402: String;
        var onlyName187: String;
        var var2411: String;
        var onlyName188: String;
        var var2420: String;
        var onlyName189: String;
        var var2429: String;
        var onlyName190: String;
        var var2438: String;
        var onlyName191: String;
        var var2447: String;
        var onlyName192: String;
        var var2456: String;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind24: tool.InventItemKind;
        var var236: Bool;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind25: tool.InventItemKind;
        var langT15: GetText;
        var kind26: tool.InventItemKind;
        var onlyName193: String;
        var var2523: String;
        var onlyName194: String;
        var var2532: String;
        var onlyName195: String;
        var var2541: String;
        var onlyName196: String;
        var var2550: String;
        var onlyName197: String;
        var var2560: String;
        var onlyName198: String;
        var var2569: String;
        var onlyName199: String;
        var var2578: String;
        var onlyName200: String;
        var var2587: String;
        var onlyName201: String;
        var var2596: String;
        var onlyName202: String;
        var var2605: String;
        var onlyName203: String;
        var var2614: String;
        var onlyName204: String;
        var var2623: String;
        var langT16: GetText;
        var kind27: tool.InventItemKind;
        var onlyName205: String;
        var var2642: String;
        var onlyName206: String;
        var var2651: String;
        var onlyName207: String;
        var var2660: String;
        var onlyName208: String;
        var var2669: String;
        var onlyName209: String;
        var var2679: String;
        var onlyName210: String;
        var var2688: String;
        var onlyName211: String;
        var var2697: String;
        var onlyName212: String;
        var var2706: String;
        var onlyName213: String;
        var var2715: String;
        var onlyName214: String;
        var var2724: String;
        var onlyName215: String;
        var var2733: String;
        var onlyName216: String;
        var var2742: String;
        var langT17: GetText;
        var kind28: tool.InventItemKind;
        var onlyName217: String;
        var var2761: String;
        var onlyName218: String;
        var var2770: String;
        var onlyName219: String;
        var var2779: String;
        var onlyName220: String;
        var var2788: String;
        var onlyName221: String;
        var var2798: String;
        var onlyName222: String;
        var var2807: String;
        var onlyName223: String;
        var var2816: String;
        var onlyName224: String;
        var var2825: String;
        var onlyName225: String;
        var var2834: String;
        var onlyName226: String;
        var var2843: String;
        var onlyName227: String;
        var var2852: String;
        var onlyName228: String;
        var var2861: String;
        var kind29: tool.InventItemKind;
        var onlyName229: String;
        var var2877: String;
        var onlyName230: String;
        var var2886: String;
        var onlyName231: String;
        var var2895: String;
        var onlyName232: String;
        var var2904: String;
        var onlyName233: String;
        var var2914: String;
        var onlyName234: String;
        var var2923: String;
        var onlyName235: String;
        var var2932: String;
        var onlyName236: String;
        var var2941: String;
        var onlyName237: String;
        var var2950: String;
        var onlyName238: String;
        var var2959: String;
        var onlyName239: String;
        var var2968: String;
        var onlyName240: String;
        var var2977: String;
        var langT18: GetText;
        var kind30: tool.InventItemKind;
        var onlyName241: String;
        var var2991: String;
        var onlyName242: String;
        var var3000: String;
        var onlyName243: String;
        var var3009: String;
        var onlyName244: String;
        var var3018: String;
        var onlyName245: String;
        var var3028: String;
        var onlyName246: String;
        var var3037: String;
        var onlyName247: String;
        var var3046: String;
        var onlyName248: String;
        var var3055: String;
        var onlyName249: String;
        var var3064: String;
        var onlyName250: String;
        var var3073: String;
        var onlyName251: String;
        var var3082: String;
        var onlyName252: String;
        var var3091: String;
        var langT19: GetText;
        var kind31: tool.InventItemKind;
        var onlyName253: String;
        var var3110: String;
        var onlyName254: String;
        var var3119: String;
        var onlyName255: String;
        var var3128: String;
        var onlyName256: String;
        var var3137: String;
        var onlyName257: String;
        var var3147: String;
        var onlyName258: String;
        var var3156: String;
        var onlyName259: String;
        var var3165: String;
        var onlyName260: String;
        var var3174: String;
        var onlyName261: String;
        var var3183: String;
        var onlyName262: String;
        var var3192: String;
        var onlyName263: String;
        var var3201: String;
        var onlyName264: String;
        var var3210: String;
        var langT20: GetText;
        var kind32: tool.InventItemKind;
        var onlyName265: String;
        var var3229: String;
        var onlyName266: String;
        var var3238: String;
        var onlyName267: String;
        var var3247: String;
        var onlyName268: String;
        var var3256: String;
        var onlyName269: String;
        var var3266: String;
        var onlyName270: String;
        var var3275: String;
        var onlyName271: String;
        var var3284: String;
        var onlyName272: String;
        var var3293: String;
        var onlyName273: String;
        var var3302: String;
        var onlyName274: String;
        var var3311: String;
        var onlyName275: String;
        var var3320: String;
        var onlyName276: String;
        var var3329: String;
        var kind33: tool.InventItemKind;
        var onlyName277: String;
        var var3345: String;
        var onlyName278: String;
        var var3354: String;
        var onlyName279: String;
        var var3363: String;
        var onlyName280: String;
        var var3372: String;
        var onlyName281: String;
        var var3382: String;
        var onlyName282: String;
        var var3391: String;
        var onlyName283: String;
        var var3400: String;
        var onlyName284: String;
        var var3409: String;
        var onlyName285: String;
        var var3418: String;
        var onlyName286: String;
        var var3427: String;
        var onlyName287: String;
        var var3436: String;
        var onlyName288: String;
        var var3445: String;
        var descText2: Text;
        var var3453: { var head: tool.HeroHead; var id: String; };
        var hintText3: Text;
        var var3470: { var head: tool.HeroHead; var id: String; };
        var var3488: { var head: tool.HeroHead; var id: String; };
        if (this.isEntryLocked(super.getEntryAt(this.curX, this.curY).i)) {
            this.nameText.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ", null));
            this.descText.set_text("???");
            var hintText2: Text = this.hintText;
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var13 = null;
            } else {
                var13 = this.heads[super.getEntryAt(this.curX, this.curY).i];
            }
            hintText2.set_text(tool.InventItem.fromItem(var13.id, null).getGameplayDesc(null));
            if (super.getEntryAt(this.curX, this.curY) == null) {
                var353 = null;
            } else {
                var353 = this.heads[super.getEntryAt(this.curX, this.curY).i];
            }
            this.setHeadVisibility(var353, false);
            this.lockedSprite.get_anim().stopWithoutStateAnims(null, 0);
            this.lockedSprite.set_visible(!this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i));
        } else {
            if (this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
                nameText2 = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var383 = null;
                } else {
                    var383 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                fromItem2 = tool.InventItem.fromItem(var383.id, null);
                var397 = "Legendary";
                if (fromItem2.hasAffix("Legendary")) {
                    langT = Lang.t;
                    kind2 = fromItem2.kind;
                    switch (kind2) {
                        case Weapon(_):
                            onlyName = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var404 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var404 = "";
                            }
                            var25 = (onlyName : LocaleString).add(var404);
                        case Active(_):
                            onlyName2 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var412 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var412 = "";
                            }
                            var25 = (onlyName2 : LocaleString).add(var412);
                        case Talisman(_):
                            onlyName3 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var421 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var421 = "";
                            }
                            var25 = (onlyName3 : LocaleString).add(var421);
                        case BagItem(_):
                            onlyName4 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var430 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var430 = "";
                            }
                            var25 = (onlyName4 : LocaleString).add(var430);
                        case __D_Passive:
                            var25 = "";
                        case Consumable(_):
                            onlyName5 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var440 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var440 = "";
                            }
                            var25 = (onlyName5 : LocaleString).add(var440);
                        case PreciousLoot(_):
                            onlyName6 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var449 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var449 = "";
                            }
                            var25 = (onlyName6 : LocaleString).add(var449);
                        case Meta(_):
                            onlyName7 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var458 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var458 = "";
                            }
                            var25 = (onlyName7 : LocaleString).add(var458);
                        case Perk(_):
                            onlyName8 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var467 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var467 = "";
                            }
                            var25 = (onlyName8 : LocaleString).add(var467);
                        case Skin(_):
                            onlyName9 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var476 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var476 = "";
                            }
                            var25 = (onlyName9 : LocaleString).add(var476);
                        case Head(_):
                            onlyName10 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var485 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var485 = "";
                            }
                            var25 = (onlyName10 : LocaleString).add(var485);
                        case Aspect(_):
                            onlyName11 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var494 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var494 = "";
                            }
                            var25 = (onlyName11 : LocaleString).add(var494);
                        case BossRushStatueUnlock(_):
                            onlyName12 = fromItem2.getOnlyName(false);
                            if (fromItem2.hasLevels()) {
                                var503 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                            } else {
                                var503 = "";
                            }
                            var25 = (onlyName12 : LocaleString).add(var503);
                    }
                    var397 = langT.untranslated("{" + var25 + "@LE}");
                } else {
                    if (fromItem2.hasAffix("Colorless")) {
                        langT2 = Lang.t;
                        kind3 = fromItem2.kind;
                        switch (kind3) {
                            case Weapon(_):
                                onlyName13 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var522 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var522 = "";
                                }
                                var26 = (onlyName13 : LocaleString).add(var522);
                            case Active(_):
                                onlyName14 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var530 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var530 = "";
                                }
                                var26 = (onlyName14 : LocaleString).add(var530);
                            case Talisman(_):
                                onlyName15 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var539 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var539 = "";
                                }
                                var26 = (onlyName15 : LocaleString).add(var539);
                            case BagItem(_):
                                onlyName16 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var548 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var548 = "";
                                }
                                var26 = (onlyName16 : LocaleString).add(var548);
                            case __D_Passive:
                                var26 = "";
                            case Consumable(_):
                                onlyName17 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var558 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var558 = "";
                                }
                                var26 = (onlyName17 : LocaleString).add(var558);
                            case PreciousLoot(_):
                                onlyName18 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var567 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var567 = "";
                                }
                                var26 = (onlyName18 : LocaleString).add(var567);
                            case Meta(_):
                                onlyName19 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var576 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var576 = "";
                                }
                                var26 = (onlyName19 : LocaleString).add(var576);
                            case Perk(_):
                                onlyName20 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var585 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var585 = "";
                                }
                                var26 = (onlyName20 : LocaleString).add(var585);
                            case Skin(_):
                                onlyName21 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var594 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var594 = "";
                                }
                                var26 = (onlyName21 : LocaleString).add(var594);
                            case Head(_):
                                onlyName22 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var603 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var603 = "";
                                }
                                var26 = (onlyName22 : LocaleString).add(var603);
                            case Aspect(_):
                                onlyName23 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var612 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var612 = "";
                                }
                                var26 = (onlyName23 : LocaleString).add(var612);
                            case BossRushStatueUnlock(_):
                                onlyName24 = fromItem2.getOnlyName(false);
                                if (fromItem2.hasLevels()) {
                                    var621 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                } else {
                                    var621 = "";
                                }
                                var26 = (onlyName24 : LocaleString).add(var621);
                        }
                        var397 = langT2.untranslated("{" + var26 + "@CL}");
                    } else {
                        if (null == null) {
                            if (fromItem2._itemData == null) {
                                dataItem = Data.item;
                                kind4 = fromItem2.kind;
                                switch (kind4) {
                                    case Weapon(var631):
                                        var26 = var631;
                                        var25 = var631;
                                    case Active(var632):
                                        var26 = var632;
                                        var25 = var632;
                                    case Talisman(var633):
                                        var26 = var633;
                                        var25 = var633;
                                    case BagItem(var634):
                                        var26 = var634;
                                        var25 = var634;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var636):
                                        var26 = var636;
                                        var25 = var636;
                                    case PreciousLoot(var637):
                                        var26 = var637;
                                        var25 = var637;
                                    case Meta(var638):
                                        var26 = var638;
                                        var25 = var638;
                                    case Perk(var639):
                                        var26 = var639;
                                        var25 = var639;
                                    case Skin(var640):
                                        var26 = var640;
                                        var25 = var640;
                                    case Head(var641):
                                        var26 = var641;
                                        var25 = var641;
                                    case Aspect(var642):
                                        var26 = var642;
                                        var25 = var642;
                                    case BossRushStatueUnlock(var643):
                                        var26 = var643;
                                        var25 = var643;
                                }
                                fromItem2._itemData = dataItem.byId.get(var25);
                            }
                            var58 = fromItem2._itemData.tier1 != null;
                        } else {
                            var58 = false;
                        }
                        if (var58) {
                            if (fromItem2._itemData == null) {
                                dataItem2 = Data.item;
                                kind5 = fromItem2.kind;
                                switch (kind5) {
                                    case Weapon(var653):
                                        var26 = var653;
                                        var25 = var653;
                                    case Active(var654):
                                        var26 = var654;
                                        var25 = var654;
                                    case Talisman(var655):
                                        var26 = var655;
                                        var25 = var655;
                                    case BagItem(var656):
                                        var26 = var656;
                                        var25 = var656;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var658):
                                        var26 = var658;
                                        var25 = var658;
                                    case PreciousLoot(var659):
                                        var26 = var659;
                                        var25 = var659;
                                    case Meta(var660):
                                        var26 = var660;
                                        var25 = var660;
                                    case Perk(var661):
                                        var26 = var661;
                                        var25 = var661;
                                    case Skin(var662):
                                        var26 = var662;
                                        var25 = var662;
                                    case Head(var663):
                                        var26 = var663;
                                        var25 = var663;
                                    case Aspect(var664):
                                        var26 = var664;
                                        var25 = var664;
                                    case BossRushStatueUnlock(var665):
                                        var26 = var665;
                                        var25 = var665;
                                }
                                fromItem2._itemData = dataItem2.byId.get(var25);
                            }
                            tier12 = fromItem2._itemData.tier1;
                            if (fromItem2.hasAffix("Legendary")) {
                                langT3 = Lang.t;
                                kind6 = fromItem2.kind;
                                switch (kind6) {
                                    case Weapon(_):
                                        onlyName25 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var682 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var682 = "";
                                        }
                                        var27 = (onlyName25 : LocaleString).add(var682);
                                    case Active(_):
                                        onlyName26 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var690 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var690 = "";
                                        }
                                        var27 = (onlyName26 : LocaleString).add(var690);
                                    case Talisman(_):
                                        onlyName27 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var699 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var699 = "";
                                        }
                                        var27 = (onlyName27 : LocaleString).add(var699);
                                    case BagItem(_):
                                        onlyName28 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var708 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var708 = "";
                                        }
                                        var27 = (onlyName28 : LocaleString).add(var708);
                                    case __D_Passive:
                                        var27 = "";
                                    case Consumable(_):
                                        onlyName29 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var718 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var718 = "";
                                        }
                                        var27 = (onlyName29 : LocaleString).add(var718);
                                    case PreciousLoot(_):
                                        onlyName30 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var727 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var727 = "";
                                        }
                                        var27 = (onlyName30 : LocaleString).add(var727);
                                    case Meta(_):
                                        onlyName31 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var736 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var736 = "";
                                        }
                                        var27 = (onlyName31 : LocaleString).add(var736);
                                    case Perk(_):
                                        onlyName32 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var745 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var745 = "";
                                        }
                                        var27 = (onlyName32 : LocaleString).add(var745);
                                    case Skin(_):
                                        onlyName33 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var754 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var754 = "";
                                        }
                                        var27 = (onlyName33 : LocaleString).add(var754);
                                    case Head(_):
                                        onlyName34 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var763 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var763 = "";
                                        }
                                        var27 = (onlyName34 : LocaleString).add(var763);
                                    case Aspect(_):
                                        onlyName35 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var772 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var772 = "";
                                        }
                                        var27 = (onlyName35 : LocaleString).add(var772);
                                    case BossRushStatueUnlock(_):
                                        onlyName36 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var781 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var781 = "";
                                        }
                                        var27 = (onlyName36 : LocaleString).add(var781);
                                }
                                var397 = langT3.untranslated("{" + var27 + "@LE}");
                            } else {
                                if (fromItem2.hasAffix("Colorless")) {
                                    langT4 = Lang.t;
                                    kind7 = fromItem2.kind;
                                    switch (kind7) {
                                        case Weapon(_):
                                            onlyName37 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var800 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var800 = "";
                                            }
                                            var27 = (onlyName37 : LocaleString).add(var800);
                                        case Active(_):
                                            onlyName38 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var809 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var809 = "";
                                            }
                                            var27 = (onlyName38 : LocaleString).add(var809);
                                        case Talisman(_):
                                            onlyName39 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var818 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var818 = "";
                                            }
                                            var27 = (onlyName39 : LocaleString).add(var818);
                                        case BagItem(_):
                                            onlyName40 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var827 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var827 = "";
                                            }
                                            var27 = (onlyName40 : LocaleString).add(var827);
                                        case __D_Passive:
                                            var27 = "";
                                        case Consumable(_):
                                            onlyName41 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var837 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var837 = "";
                                            }
                                            var27 = (onlyName41 : LocaleString).add(var837);
                                        case PreciousLoot(_):
                                            onlyName42 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var846 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var846 = "";
                                            }
                                            var27 = (onlyName42 : LocaleString).add(var846);
                                        case Meta(_):
                                            onlyName43 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var855 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var855 = "";
                                            }
                                            var27 = (onlyName43 : LocaleString).add(var855);
                                        case Perk(_):
                                            onlyName44 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var864 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var864 = "";
                                            }
                                            var27 = (onlyName44 : LocaleString).add(var864);
                                        case Skin(_):
                                            onlyName45 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var873 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var873 = "";
                                            }
                                            var27 = (onlyName45 : LocaleString).add(var873);
                                        case Head(_):
                                            onlyName46 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var882 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var882 = "";
                                            }
                                            var27 = (onlyName46 : LocaleString).add(var882);
                                        case Aspect(_):
                                            onlyName47 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var891 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var891 = "";
                                            }
                                            var27 = (onlyName47 : LocaleString).add(var891);
                                        case BossRushStatueUnlock(_):
                                            onlyName48 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var900 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var900 = "";
                                            }
                                            var27 = (onlyName48 : LocaleString).add(var900);
                                    }
                                    var397 = langT4.untranslated("{" + var27 + "@CL}");
                                } else {
                                    if (tier12 == null) {
                                        if (fromItem2._itemData == null) {
                                            dataItem3 = Data.item;
                                            kind8 = fromItem2.kind;
                                            switch (kind8) {
                                                case Weapon(var913):
                                                    var27 = var913;
                                                    var26 = var913;
                                                case Active(var914):
                                                    var27 = var914;
                                                    var26 = var914;
                                                case Talisman(var915):
                                                    var27 = var915;
                                                    var26 = var915;
                                                case BagItem(var916):
                                                    var27 = var916;
                                                    var26 = var916;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(var918):
                                                    var27 = var918;
                                                    var26 = var918;
                                                case PreciousLoot(var919):
                                                    var27 = var919;
                                                    var26 = var919;
                                                case Meta(var920):
                                                    var27 = var920;
                                                    var26 = var920;
                                                case Perk(var921):
                                                    var27 = var921;
                                                    var26 = var921;
                                                case Skin(var922):
                                                    var27 = var922;
                                                    var26 = var922;
                                                case Head(var923):
                                                    var27 = var923;
                                                    var26 = var923;
                                                case Aspect(var924):
                                                    var27 = var924;
                                                    var26 = var924;
                                                case BossRushStatueUnlock(var925):
                                                    var27 = var925;
                                                    var26 = var925;
                                            }
                                            fromItem2._itemData = dataItem3.byId.get(var26);
                                        }
                                        var85 = fromItem2._itemData.tier1 != null;
                                    } else {
                                        var85 = false;
                                    }
                                    if (var85) {
                                        if (fromItem2._itemData == null) {
                                            dataItem4 = Data.item;
                                            kind9 = fromItem2.kind;
                                            switch (kind9) {
                                                case Weapon(enumParam3503):
                                                    var26 = enumParam3503;
                                                case Active(enumParam3504):
                                                    var26 = enumParam3504;
                                                case Talisman(enumParam3505):
                                                    var26 = enumParam3505;
                                                case BagItem(enumParam3506):
                                                    var26 = enumParam3506;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(enumParam3507):
                                                    var26 = enumParam3507;
                                                case PreciousLoot(enumParam3508):
                                                    var26 = enumParam3508;
                                                case Meta(enumParam3509):
                                                    var26 = enumParam3509;
                                                case Perk(enumParam3510):
                                                    var26 = enumParam3510;
                                                case Skin(enumParam3511):
                                                    var26 = enumParam3511;
                                                case Head(enumParam3512):
                                                    var26 = enumParam3512;
                                                case Aspect(enumParam3513):
                                                    var26 = enumParam3513;
                                                case BossRushStatueUnlock(enumParam3514):
                                                    var26 = enumParam3514;
                                            }
                                            fromItem2._itemData = dataItem4.byId.get(var26);
                                        }
                                        var397 = fromItem2.getHtmlName(fromItem2._itemData.tier1);
                                    } else {
                                        if (tier12 == "Brutality") {
                                            langT5 = Lang.t;
                                            kind10 = fromItem2.kind;
                                            switch (kind10) {
                                                case Weapon(_):
                                                    onlyName49 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var967 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var967 = "";
                                                    }
                                                    var27 = (onlyName49 : LocaleString).add(var967);
                                                case Active(_):
                                                    onlyName50 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var976 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var976 = "";
                                                    }
                                                    var27 = (onlyName50 : LocaleString).add(var976);
                                                case Talisman(_):
                                                    onlyName51 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var985 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var985 = "";
                                                    }
                                                    var27 = (onlyName51 : LocaleString).add(var985);
                                                case BagItem(_):
                                                    onlyName52 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var994 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var994 = "";
                                                    }
                                                    var27 = (onlyName52 : LocaleString).add(var994);
                                                case __D_Passive:
                                                    var27 = "";
                                                case Consumable(_):
                                                    onlyName53 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1004 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1004 = "";
                                                    }
                                                    var27 = (onlyName53 : LocaleString).add(var1004);
                                                case PreciousLoot(_):
                                                    onlyName54 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1013 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1013 = "";
                                                    }
                                                    var27 = (onlyName54 : LocaleString).add(var1013);
                                                case Meta(_):
                                                    onlyName55 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1022 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1022 = "";
                                                    }
                                                    var27 = (onlyName55 : LocaleString).add(var1022);
                                                case Perk(_):
                                                    onlyName56 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1031 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1031 = "";
                                                    }
                                                    var27 = (onlyName56 : LocaleString).add(var1031);
                                                case Skin(_):
                                                    onlyName57 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1040 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1040 = "";
                                                    }
                                                    var27 = (onlyName57 : LocaleString).add(var1040);
                                                case Head(_):
                                                    onlyName58 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1049 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1049 = "";
                                                    }
                                                    var27 = (onlyName58 : LocaleString).add(var1049);
                                                case Aspect(_):
                                                    onlyName59 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1058 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1058 = "";
                                                    }
                                                    var27 = (onlyName59 : LocaleString).add(var1058);
                                                case BossRushStatueUnlock(_):
                                                    onlyName60 = fromItem2.getOnlyName(false);
                                                    if (fromItem2.hasLevels()) {
                                                        var1067 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                    } else {
                                                        var1067 = "";
                                                    }
                                                    var27 = (onlyName60 : LocaleString).add(var1067);
                                            }
                                            var397 = langT5.untranslated("{" + var27 + "@BR}");
                                        } else {
                                            if (tier12 == "Tactic") {
                                                langT6 = Lang.t;
                                                kind11 = fromItem2.kind;
                                                switch (kind11) {
                                                    case Weapon(_):
                                                        onlyName61 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1086 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1086 = "";
                                                        }
                                                        var27 = (onlyName61 : LocaleString).add(var1086);
                                                    case Active(_):
                                                        onlyName62 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1095 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1095 = "";
                                                        }
                                                        var27 = (onlyName62 : LocaleString).add(var1095);
                                                    case Talisman(_):
                                                        onlyName63 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1104 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1104 = "";
                                                        }
                                                        var27 = (onlyName63 : LocaleString).add(var1104);
                                                    case BagItem(_):
                                                        onlyName64 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1113 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1113 = "";
                                                        }
                                                        var27 = (onlyName64 : LocaleString).add(var1113);
                                                    case __D_Passive:
                                                        var27 = "";
                                                    case Consumable(_):
                                                        onlyName65 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1123 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1123 = "";
                                                        }
                                                        var27 = (onlyName65 : LocaleString).add(var1123);
                                                    case PreciousLoot(_):
                                                        onlyName66 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1132 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1132 = "";
                                                        }
                                                        var27 = (onlyName66 : LocaleString).add(var1132);
                                                    case Meta(_):
                                                        onlyName67 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1141 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1141 = "";
                                                        }
                                                        var27 = (onlyName67 : LocaleString).add(var1141);
                                                    case Perk(_):
                                                        onlyName68 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1150 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1150 = "";
                                                        }
                                                        var27 = (onlyName68 : LocaleString).add(var1150);
                                                    case Skin(_):
                                                        onlyName69 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1159 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1159 = "";
                                                        }
                                                        var27 = (onlyName69 : LocaleString).add(var1159);
                                                    case Head(_):
                                                        onlyName70 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1168 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1168 = "";
                                                        }
                                                        var27 = (onlyName70 : LocaleString).add(var1168);
                                                    case Aspect(_):
                                                        onlyName71 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1177 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1177 = "";
                                                        }
                                                        var27 = (onlyName71 : LocaleString).add(var1177);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName72 = fromItem2.getOnlyName(false);
                                                        if (fromItem2.hasLevels()) {
                                                            var1186 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                        } else {
                                                            var1186 = "";
                                                        }
                                                        var27 = (onlyName72 : LocaleString).add(var1186);
                                                }
                                                var397 = langT6.untranslated("{" + var27 + "@TA}");
                                            } else {
                                                if (tier12 == "Survival") {
                                                    langT7 = Lang.t;
                                                    kind12 = fromItem2.kind;
                                                    switch (kind12) {
                                                        case Weapon(_):
                                                            onlyName73 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1205 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1205 = "";
                                                            }
                                                            var27 = (onlyName73 : LocaleString).add(var1205);
                                                        case Active(_):
                                                            onlyName74 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1214 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1214 = "";
                                                            }
                                                            var27 = (onlyName74 : LocaleString).add(var1214);
                                                        case Talisman(_):
                                                            onlyName75 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1223 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1223 = "";
                                                            }
                                                            var27 = (onlyName75 : LocaleString).add(var1223);
                                                        case BagItem(_):
                                                            onlyName76 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1232 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1232 = "";
                                                            }
                                                            var27 = (onlyName76 : LocaleString).add(var1232);
                                                        case __D_Passive:
                                                            var27 = "";
                                                        case Consumable(_):
                                                            onlyName77 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1242 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1242 = "";
                                                            }
                                                            var27 = (onlyName77 : LocaleString).add(var1242);
                                                        case PreciousLoot(_):
                                                            onlyName78 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1251 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1251 = "";
                                                            }
                                                            var27 = (onlyName78 : LocaleString).add(var1251);
                                                        case Meta(_):
                                                            onlyName79 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1260 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1260 = "";
                                                            }
                                                            var27 = (onlyName79 : LocaleString).add(var1260);
                                                        case Perk(_):
                                                            onlyName80 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1269 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1269 = "";
                                                            }
                                                            var27 = (onlyName80 : LocaleString).add(var1269);
                                                        case Skin(_):
                                                            onlyName81 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1278 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1278 = "";
                                                            }
                                                            var27 = (onlyName81 : LocaleString).add(var1278);
                                                        case Head(_):
                                                            onlyName82 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1287 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1287 = "";
                                                            }
                                                            var27 = (onlyName82 : LocaleString).add(var1287);
                                                        case Aspect(_):
                                                            onlyName83 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1296 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1296 = "";
                                                            }
                                                            var27 = (onlyName83 : LocaleString).add(var1296);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName84 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1305 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1305 = "";
                                                            }
                                                            var27 = (onlyName84 : LocaleString).add(var1305);
                                                    }
                                                    var397 = langT7.untranslated("{" + var27 + "@SU}");
                                                } else {
                                                    kind13 = fromItem2.kind;
                                                    switch (kind13) {
                                                        case Weapon(_):
                                                            onlyName85 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1321 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1321 = "";
                                                            }
                                                            var397 = (onlyName85 : LocaleString).add(var1321);
                                                        case Active(_):
                                                            onlyName86 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1330 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1330 = "";
                                                            }
                                                            var397 = (onlyName86 : LocaleString).add(var1330);
                                                        case Talisman(_):
                                                            onlyName87 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1339 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1339 = "";
                                                            }
                                                            var397 = (onlyName87 : LocaleString).add(var1339);
                                                        case BagItem(_):
                                                            onlyName88 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1348 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1348 = "";
                                                            }
                                                            var397 = (onlyName88 : LocaleString).add(var1348);
                                                        case __D_Passive:
                                                            var397 = "";
                                                        case Consumable(_):
                                                            onlyName89 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1358 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1358 = "";
                                                            }
                                                            var397 = (onlyName89 : LocaleString).add(var1358);
                                                        case PreciousLoot(_):
                                                            onlyName90 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1367 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1367 = "";
                                                            }
                                                            var397 = (onlyName90 : LocaleString).add(var1367);
                                                        case Meta(_):
                                                            onlyName91 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1376 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1376 = "";
                                                            }
                                                            var397 = (onlyName91 : LocaleString).add(var1376);
                                                        case Perk(_):
                                                            onlyName92 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1385 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1385 = "";
                                                            }
                                                            var397 = (onlyName92 : LocaleString).add(var1385);
                                                        case Skin(_):
                                                            onlyName93 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1394 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1394 = "";
                                                            }
                                                            var397 = (onlyName93 : LocaleString).add(var1394);
                                                        case Head(_):
                                                            onlyName94 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1403 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1403 = "";
                                                            }
                                                            var397 = (onlyName94 : LocaleString).add(var1403);
                                                        case Aspect(_):
                                                            onlyName95 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1412 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1412 = "";
                                                            }
                                                            var397 = (onlyName95 : LocaleString).add(var1412);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName96 = fromItem2.getOnlyName(false);
                                                            if (fromItem2.hasLevels()) {
                                                                var1421 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                            } else {
                                                                var1421 = "";
                                                            }
                                                            var397 = (onlyName96 : LocaleString).add(var1421);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (null == "Brutality") {
                                langT8 = Lang.t;
                                kind14 = fromItem2.kind;
                                switch (kind14) {
                                    case Weapon(_):
                                        onlyName97 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1435 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1435 = "";
                                        }
                                        var26 = (onlyName97 : LocaleString).add(var1435);
                                    case Active(_):
                                        onlyName98 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1444 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1444 = "";
                                        }
                                        var26 = (onlyName98 : LocaleString).add(var1444);
                                    case Talisman(_):
                                        onlyName99 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1453 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1453 = "";
                                        }
                                        var26 = (onlyName99 : LocaleString).add(var1453);
                                    case BagItem(_):
                                        onlyName100 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1462 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1462 = "";
                                        }
                                        var26 = (onlyName100 : LocaleString).add(var1462);
                                    case __D_Passive:
                                        var26 = "";
                                    case Consumable(_):
                                        onlyName101 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1472 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1472 = "";
                                        }
                                        var26 = (onlyName101 : LocaleString).add(var1472);
                                    case PreciousLoot(_):
                                        onlyName102 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1481 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1481 = "";
                                        }
                                        var26 = (onlyName102 : LocaleString).add(var1481);
                                    case Meta(_):
                                        onlyName103 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1490 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1490 = "";
                                        }
                                        var26 = (onlyName103 : LocaleString).add(var1490);
                                    case Perk(_):
                                        onlyName104 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1499 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1499 = "";
                                        }
                                        var26 = (onlyName104 : LocaleString).add(var1499);
                                    case Skin(_):
                                        onlyName105 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1508 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1508 = "";
                                        }
                                        var26 = (onlyName105 : LocaleString).add(var1508);
                                    case Head(_):
                                        onlyName106 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1517 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1517 = "";
                                        }
                                        var26 = (onlyName106 : LocaleString).add(var1517);
                                    case Aspect(_):
                                        onlyName107 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1526 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1526 = "";
                                        }
                                        var26 = (onlyName107 : LocaleString).add(var1526);
                                    case BossRushStatueUnlock(_):
                                        onlyName108 = fromItem2.getOnlyName(false);
                                        if (fromItem2.hasLevels()) {
                                            var1535 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                        } else {
                                            var1535 = "";
                                        }
                                        var26 = (onlyName108 : LocaleString).add(var1535);
                                }
                                var397 = langT8.untranslated("{" + var26 + "@BR}");
                            } else {
                                if (null == "Tactic") {
                                    langT9 = Lang.t;
                                    kind15 = fromItem2.kind;
                                    switch (kind15) {
                                        case Weapon(_):
                                            onlyName109 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1554 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1554 = "";
                                            }
                                            var26 = (onlyName109 : LocaleString).add(var1554);
                                        case Active(_):
                                            onlyName110 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1563 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1563 = "";
                                            }
                                            var26 = (onlyName110 : LocaleString).add(var1563);
                                        case Talisman(_):
                                            onlyName111 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1572 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1572 = "";
                                            }
                                            var26 = (onlyName111 : LocaleString).add(var1572);
                                        case BagItem(_):
                                            onlyName112 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1581 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1581 = "";
                                            }
                                            var26 = (onlyName112 : LocaleString).add(var1581);
                                        case __D_Passive:
                                            var26 = "";
                                        case Consumable(_):
                                            onlyName113 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1591 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1591 = "";
                                            }
                                            var26 = (onlyName113 : LocaleString).add(var1591);
                                        case PreciousLoot(_):
                                            onlyName114 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1600 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1600 = "";
                                            }
                                            var26 = (onlyName114 : LocaleString).add(var1600);
                                        case Meta(_):
                                            onlyName115 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1609 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1609 = "";
                                            }
                                            var26 = (onlyName115 : LocaleString).add(var1609);
                                        case Perk(_):
                                            onlyName116 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1618 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1618 = "";
                                            }
                                            var26 = (onlyName116 : LocaleString).add(var1618);
                                        case Skin(_):
                                            onlyName117 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1627 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1627 = "";
                                            }
                                            var26 = (onlyName117 : LocaleString).add(var1627);
                                        case Head(_):
                                            onlyName118 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1636 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1636 = "";
                                            }
                                            var26 = (onlyName118 : LocaleString).add(var1636);
                                        case Aspect(_):
                                            onlyName119 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1645 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1645 = "";
                                            }
                                            var26 = (onlyName119 : LocaleString).add(var1645);
                                        case BossRushStatueUnlock(_):
                                            onlyName120 = fromItem2.getOnlyName(false);
                                            if (fromItem2.hasLevels()) {
                                                var1654 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                            } else {
                                                var1654 = "";
                                            }
                                            var26 = (onlyName120 : LocaleString).add(var1654);
                                    }
                                    var397 = langT9.untranslated("{" + var26 + "@TA}");
                                } else {
                                    if (null == "Survival") {
                                        langT10 = Lang.t;
                                        kind16 = fromItem2.kind;
                                        switch (kind16) {
                                            case Weapon(_):
                                                onlyName121 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1673 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1673 = "";
                                                }
                                                var26 = (onlyName121 : LocaleString).add(var1673);
                                            case Active(_):
                                                onlyName122 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1682 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1682 = "";
                                                }
                                                var26 = (onlyName122 : LocaleString).add(var1682);
                                            case Talisman(_):
                                                onlyName123 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1691 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1691 = "";
                                                }
                                                var26 = (onlyName123 : LocaleString).add(var1691);
                                            case BagItem(_):
                                                onlyName124 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1700 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1700 = "";
                                                }
                                                var26 = (onlyName124 : LocaleString).add(var1700);
                                            case __D_Passive:
                                                var26 = "";
                                            case Consumable(_):
                                                onlyName125 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1710 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1710 = "";
                                                }
                                                var26 = (onlyName125 : LocaleString).add(var1710);
                                            case PreciousLoot(_):
                                                onlyName126 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1719 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1719 = "";
                                                }
                                                var26 = (onlyName126 : LocaleString).add(var1719);
                                            case Meta(_):
                                                onlyName127 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1728 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1728 = "";
                                                }
                                                var26 = (onlyName127 : LocaleString).add(var1728);
                                            case Perk(_):
                                                onlyName128 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1737 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1737 = "";
                                                }
                                                var26 = (onlyName128 : LocaleString).add(var1737);
                                            case Skin(_):
                                                onlyName129 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1746 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1746 = "";
                                                }
                                                var26 = (onlyName129 : LocaleString).add(var1746);
                                            case Head(_):
                                                onlyName130 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1755 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1755 = "";
                                                }
                                                var26 = (onlyName130 : LocaleString).add(var1755);
                                            case Aspect(_):
                                                onlyName131 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1764 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1764 = "";
                                                }
                                                var26 = (onlyName131 : LocaleString).add(var1764);
                                            case BossRushStatueUnlock(_):
                                                onlyName132 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1773 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1773 = "";
                                                }
                                                var26 = (onlyName132 : LocaleString).add(var1773);
                                        }
                                        var397 = langT10.untranslated("{" + var26 + "@SU}");
                                    } else {
                                        kind17 = fromItem2.kind;
                                        switch (kind17) {
                                            case Weapon(_):
                                                onlyName133 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1789 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1789 = "";
                                                }
                                                var397 = (onlyName133 : LocaleString).add(var1789);
                                            case Active(_):
                                                onlyName134 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1798 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1798 = "";
                                                }
                                                var397 = (onlyName134 : LocaleString).add(var1798);
                                            case Talisman(_):
                                                onlyName135 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1807 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1807 = "";
                                                }
                                                var397 = (onlyName135 : LocaleString).add(var1807);
                                            case BagItem(_):
                                                onlyName136 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1816 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1816 = "";
                                                }
                                                var397 = (onlyName136 : LocaleString).add(var1816);
                                            case __D_Passive:
                                                var397 = "";
                                            case Consumable(_):
                                                onlyName137 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1826 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1826 = "";
                                                }
                                                var397 = (onlyName137 : LocaleString).add(var1826);
                                            case PreciousLoot(_):
                                                onlyName138 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1835 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1835 = "";
                                                }
                                                var397 = (onlyName138 : LocaleString).add(var1835);
                                            case Meta(_):
                                                onlyName139 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1844 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1844 = "";
                                                }
                                                var397 = (onlyName139 : LocaleString).add(var1844);
                                            case Perk(_):
                                                onlyName140 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1853 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1853 = "";
                                                }
                                                var397 = (onlyName140 : LocaleString).add(var1853);
                                            case Skin(_):
                                                onlyName141 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1862 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1862 = "";
                                                }
                                                var397 = (onlyName141 : LocaleString).add(var1862);
                                            case Head(_):
                                                onlyName142 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1871 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1871 = "";
                                                }
                                                var397 = (onlyName142 : LocaleString).add(var1871);
                                            case Aspect(_):
                                                onlyName143 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1880 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1880 = "";
                                                }
                                                var397 = (onlyName143 : LocaleString).add(var1880);
                                            case BossRushStatueUnlock(_):
                                                onlyName144 = fromItem2.getOnlyName(false);
                                                if (fromItem2.hasLevels()) {
                                                    var1889 = (" " : LocaleString).add(fromItem2.getNameSuffix());
                                                } else {
                                                    var1889 = "";
                                                }
                                                var397 = (onlyName144 : LocaleString).add(var1889);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText2.set_text(var397);
                this.descText.set_text(GetText.inlineL113(Lang.t, "U35_INCOMPATIBLE_HEAD", null));
                this.hintText.set_text("");
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var1905 = null;
                } else {
                    var1905 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                this.setHeadVisibility(var1905, false);
                this.lockedSprite.get_anim().play("noHead", null, null).loop(null);
                this.lockedSprite.get_anim().genSpeed = 0.5;
                heroSkin = (cast Main.ME.user.getHeroSkinInfos());
                this.lockedSprite.set_visible(heroSkin == null || heroSkin.head);
            } else {
                nameText3 = this.nameText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var1928 = null;
                } else {
                    var1928 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                fromItem3 = tool.InventItem.fromItem(var1928.id, null);
                var1942 = "Legendary";
                if (fromItem3.hasAffix("Legendary")) {
                    langT11 = Lang.t;
                    kind18 = fromItem3.kind;
                    switch (kind18) {
                        case Weapon(_):
                            onlyName145 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1953 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1953 = "";
                            }
                            var25 = (onlyName145 : LocaleString).add(var1953);
                        case Active(_):
                            onlyName146 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1962 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1962 = "";
                            }
                            var25 = (onlyName146 : LocaleString).add(var1962);
                        case Talisman(_):
                            onlyName147 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1971 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1971 = "";
                            }
                            var25 = (onlyName147 : LocaleString).add(var1971);
                        case BagItem(_):
                            onlyName148 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1980 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1980 = "";
                            }
                            var25 = (onlyName148 : LocaleString).add(var1980);
                        case __D_Passive:
                            var25 = "";
                        case Consumable(_):
                            onlyName149 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1990 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1990 = "";
                            }
                            var25 = (onlyName149 : LocaleString).add(var1990);
                        case PreciousLoot(_):
                            onlyName150 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var1999 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var1999 = "";
                            }
                            var25 = (onlyName150 : LocaleString).add(var1999);
                        case Meta(_):
                            onlyName151 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2008 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2008 = "";
                            }
                            var25 = (onlyName151 : LocaleString).add(var2008);
                        case Perk(_):
                            onlyName152 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2017 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2017 = "";
                            }
                            var25 = (onlyName152 : LocaleString).add(var2017);
                        case Skin(_):
                            onlyName153 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2026 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2026 = "";
                            }
                            var25 = (onlyName153 : LocaleString).add(var2026);
                        case Head(_):
                            onlyName154 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2035 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2035 = "";
                            }
                            var25 = (onlyName154 : LocaleString).add(var2035);
                        case Aspect(_):
                            onlyName155 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2044 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2044 = "";
                            }
                            var25 = (onlyName155 : LocaleString).add(var2044);
                        case BossRushStatueUnlock(_):
                            onlyName156 = fromItem3.getOnlyName(false);
                            if (fromItem3.hasLevels()) {
                                var2053 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                            } else {
                                var2053 = "";
                            }
                            var25 = (onlyName156 : LocaleString).add(var2053);
                    }
                    var1942 = langT11.untranslated("{" + var25 + "@LE}");
                } else {
                    if (fromItem3.hasAffix("Colorless")) {
                        langT12 = Lang.t;
                        kind19 = fromItem3.kind;
                        switch (kind19) {
                            case Weapon(_):
                                onlyName157 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2072 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2072 = "";
                                }
                                var26 = (onlyName157 : LocaleString).add(var2072);
                            case Active(_):
                                onlyName158 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2081 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2081 = "";
                                }
                                var26 = (onlyName158 : LocaleString).add(var2081);
                            case Talisman(_):
                                onlyName159 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2090 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2090 = "";
                                }
                                var26 = (onlyName159 : LocaleString).add(var2090);
                            case BagItem(_):
                                onlyName160 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2099 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2099 = "";
                                }
                                var26 = (onlyName160 : LocaleString).add(var2099);
                            case __D_Passive:
                                var26 = "";
                            case Consumable(_):
                                onlyName161 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2109 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2109 = "";
                                }
                                var26 = (onlyName161 : LocaleString).add(var2109);
                            case PreciousLoot(_):
                                onlyName162 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2118 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2118 = "";
                                }
                                var26 = (onlyName162 : LocaleString).add(var2118);
                            case Meta(_):
                                onlyName163 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2127 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2127 = "";
                                }
                                var26 = (onlyName163 : LocaleString).add(var2127);
                            case Perk(_):
                                onlyName164 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2136 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2136 = "";
                                }
                                var26 = (onlyName164 : LocaleString).add(var2136);
                            case Skin(_):
                                onlyName165 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2145 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2145 = "";
                                }
                                var26 = (onlyName165 : LocaleString).add(var2145);
                            case Head(_):
                                onlyName166 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2154 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2154 = "";
                                }
                                var26 = (onlyName166 : LocaleString).add(var2154);
                            case Aspect(_):
                                onlyName167 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2163 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2163 = "";
                                }
                                var26 = (onlyName167 : LocaleString).add(var2163);
                            case BossRushStatueUnlock(_):
                                onlyName168 = fromItem3.getOnlyName(false);
                                if (fromItem3.hasLevels()) {
                                    var2172 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                } else {
                                    var2172 = "";
                                }
                                var26 = (onlyName168 : LocaleString).add(var2172);
                        }
                        var1942 = langT12.untranslated("{" + var26 + "@CL}");
                    } else {
                        if (null == null) {
                            if (fromItem3._itemData == null) {
                                dataItem5 = Data.item;
                                kind20 = fromItem3.kind;
                                switch (kind20) {
                                    case Weapon(var2185):
                                        var26 = var2185;
                                        var25 = var2185;
                                    case Active(var2186):
                                        var26 = var2186;
                                        var25 = var2186;
                                    case Talisman(var2187):
                                        var26 = var2187;
                                        var25 = var2187;
                                    case BagItem(var2188):
                                        var26 = var2188;
                                        var25 = var2188;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var2190):
                                        var26 = var2190;
                                        var25 = var2190;
                                    case PreciousLoot(var2191):
                                        var26 = var2191;
                                        var25 = var2191;
                                    case Meta(var2192):
                                        var26 = var2192;
                                        var25 = var2192;
                                    case Perk(var2193):
                                        var26 = var2193;
                                        var25 = var2193;
                                    case Skin(var2194):
                                        var26 = var2194;
                                        var25 = var2194;
                                    case Head(var2195):
                                        var26 = var2195;
                                        var25 = var2195;
                                    case Aspect(var2196):
                                        var26 = var2196;
                                        var25 = var2196;
                                    case BossRushStatueUnlock(var2197):
                                        var26 = var2197;
                                        var25 = var2197;
                                }
                                fromItem3._itemData = dataItem5.byId.get(var25);
                            }
                            var210 = fromItem3._itemData.tier1 != null;
                        } else {
                            var210 = false;
                        }
                        if (var210) {
                            if (fromItem3._itemData == null) {
                                dataItem6 = Data.item;
                                kind21 = fromItem3.kind;
                                switch (kind21) {
                                    case Weapon(var2208):
                                        var26 = var2208;
                                        var25 = var2208;
                                    case Active(var2209):
                                        var26 = var2209;
                                        var25 = var2209;
                                    case Talisman(var2210):
                                        var26 = var2210;
                                        var25 = var2210;
                                    case BagItem(var2211):
                                        var26 = var2211;
                                        var25 = var2211;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(var2213):
                                        var26 = var2213;
                                        var25 = var2213;
                                    case PreciousLoot(var2214):
                                        var26 = var2214;
                                        var25 = var2214;
                                    case Meta(var2215):
                                        var26 = var2215;
                                        var25 = var2215;
                                    case Perk(var2216):
                                        var26 = var2216;
                                        var25 = var2216;
                                    case Skin(var2217):
                                        var26 = var2217;
                                        var25 = var2217;
                                    case Head(var2218):
                                        var26 = var2218;
                                        var25 = var2218;
                                    case Aspect(var2219):
                                        var26 = var2219;
                                        var25 = var2219;
                                    case BossRushStatueUnlock(var2220):
                                        var26 = var2220;
                                        var25 = var2220;
                                }
                                fromItem3._itemData = dataItem6.byId.get(var25);
                            }
                            tier13 = fromItem3._itemData.tier1;
                            if (fromItem3.hasAffix("Legendary")) {
                                langT13 = Lang.t;
                                kind22 = fromItem3.kind;
                                switch (kind22) {
                                    case Weapon(_):
                                        onlyName169 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2237 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2237 = "";
                                        }
                                        var27 = (onlyName169 : LocaleString).add(var2237);
                                    case Active(_):
                                        onlyName170 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2246 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2246 = "";
                                        }
                                        var27 = (onlyName170 : LocaleString).add(var2246);
                                    case Talisman(_):
                                        onlyName171 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2255 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2255 = "";
                                        }
                                        var27 = (onlyName171 : LocaleString).add(var2255);
                                    case BagItem(_):
                                        onlyName172 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2264 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2264 = "";
                                        }
                                        var27 = (onlyName172 : LocaleString).add(var2264);
                                    case __D_Passive:
                                        var27 = "";
                                    case Consumable(_):
                                        onlyName173 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2274 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2274 = "";
                                        }
                                        var27 = (onlyName173 : LocaleString).add(var2274);
                                    case PreciousLoot(_):
                                        onlyName174 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2283 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2283 = "";
                                        }
                                        var27 = (onlyName174 : LocaleString).add(var2283);
                                    case Meta(_):
                                        onlyName175 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2292 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2292 = "";
                                        }
                                        var27 = (onlyName175 : LocaleString).add(var2292);
                                    case Perk(_):
                                        onlyName176 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2301 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2301 = "";
                                        }
                                        var27 = (onlyName176 : LocaleString).add(var2301);
                                    case Skin(_):
                                        onlyName177 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2310 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2310 = "";
                                        }
                                        var27 = (onlyName177 : LocaleString).add(var2310);
                                    case Head(_):
                                        onlyName178 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2319 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2319 = "";
                                        }
                                        var27 = (onlyName178 : LocaleString).add(var2319);
                                    case Aspect(_):
                                        onlyName179 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2328 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2328 = "";
                                        }
                                        var27 = (onlyName179 : LocaleString).add(var2328);
                                    case BossRushStatueUnlock(_):
                                        onlyName180 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2337 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2337 = "";
                                        }
                                        var27 = (onlyName180 : LocaleString).add(var2337);
                                }
                                var1942 = langT13.untranslated("{" + var27 + "@LE}");
                            } else {
                                if (fromItem3.hasAffix("Colorless")) {
                                    langT14 = Lang.t;
                                    kind23 = fromItem3.kind;
                                    switch (kind23) {
                                        case Weapon(_):
                                            onlyName181 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2356 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2356 = "";
                                            }
                                            var27 = (onlyName181 : LocaleString).add(var2356);
                                        case Active(_):
                                            onlyName182 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2365 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2365 = "";
                                            }
                                            var27 = (onlyName182 : LocaleString).add(var2365);
                                        case Talisman(_):
                                            onlyName183 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2374 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2374 = "";
                                            }
                                            var27 = (onlyName183 : LocaleString).add(var2374);
                                        case BagItem(_):
                                            onlyName184 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2383 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2383 = "";
                                            }
                                            var27 = (onlyName184 : LocaleString).add(var2383);
                                        case __D_Passive:
                                            var27 = "";
                                        case Consumable(_):
                                            onlyName185 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2393 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2393 = "";
                                            }
                                            var27 = (onlyName185 : LocaleString).add(var2393);
                                        case PreciousLoot(_):
                                            onlyName186 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2402 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2402 = "";
                                            }
                                            var27 = (onlyName186 : LocaleString).add(var2402);
                                        case Meta(_):
                                            onlyName187 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2411 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2411 = "";
                                            }
                                            var27 = (onlyName187 : LocaleString).add(var2411);
                                        case Perk(_):
                                            onlyName188 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2420 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2420 = "";
                                            }
                                            var27 = (onlyName188 : LocaleString).add(var2420);
                                        case Skin(_):
                                            onlyName189 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2429 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2429 = "";
                                            }
                                            var27 = (onlyName189 : LocaleString).add(var2429);
                                        case Head(_):
                                            onlyName190 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2438 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2438 = "";
                                            }
                                            var27 = (onlyName190 : LocaleString).add(var2438);
                                        case Aspect(_):
                                            onlyName191 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2447 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2447 = "";
                                            }
                                            var27 = (onlyName191 : LocaleString).add(var2447);
                                        case BossRushStatueUnlock(_):
                                            onlyName192 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var2456 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var2456 = "";
                                            }
                                            var27 = (onlyName192 : LocaleString).add(var2456);
                                    }
                                    var1942 = langT14.untranslated("{" + var27 + "@CL}");
                                } else {
                                    if (tier13 == null) {
                                        if (fromItem3._itemData == null) {
                                            dataItem7 = Data.item;
                                            kind24 = fromItem3.kind;
                                            switch (kind24) {
                                                case Weapon(var2469):
                                                    var27 = var2469;
                                                    var26 = var2469;
                                                case Active(var2470):
                                                    var27 = var2470;
                                                    var26 = var2470;
                                                case Talisman(var2471):
                                                    var27 = var2471;
                                                    var26 = var2471;
                                                case BagItem(var2472):
                                                    var27 = var2472;
                                                    var26 = var2472;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(var2474):
                                                    var27 = var2474;
                                                    var26 = var2474;
                                                case PreciousLoot(var2475):
                                                    var27 = var2475;
                                                    var26 = var2475;
                                                case Meta(var2476):
                                                    var27 = var2476;
                                                    var26 = var2476;
                                                case Perk(var2477):
                                                    var27 = var2477;
                                                    var26 = var2477;
                                                case Skin(var2478):
                                                    var27 = var2478;
                                                    var26 = var2478;
                                                case Head(var2479):
                                                    var27 = var2479;
                                                    var26 = var2479;
                                                case Aspect(var2480):
                                                    var27 = var2480;
                                                    var26 = var2480;
                                                case BossRushStatueUnlock(var2481):
                                                    var27 = var2481;
                                                    var26 = var2481;
                                            }
                                            fromItem3._itemData = dataItem7.byId.get(var26);
                                        }
                                        var236 = fromItem3._itemData.tier1 != null;
                                    } else {
                                        var236 = false;
                                    }
                                    if (var236) {
                                        if (fromItem3._itemData == null) {
                                            dataItem8 = Data.item;
                                            kind25 = fromItem3.kind;
                                            switch (kind25) {
                                                case Weapon(enumParam3515):
                                                    var26 = enumParam3515;
                                                case Active(enumParam3516):
                                                    var26 = enumParam3516;
                                                case Talisman(enumParam3517):
                                                    var26 = enumParam3517;
                                                case BagItem(enumParam3518):
                                                    var26 = enumParam3518;
                                                case __D_Passive:
                                                    var26 = null;
                                                case Consumable(enumParam3519):
                                                    var26 = enumParam3519;
                                                case PreciousLoot(enumParam3520):
                                                    var26 = enumParam3520;
                                                case Meta(enumParam3521):
                                                    var26 = enumParam3521;
                                                case Perk(enumParam3522):
                                                    var26 = enumParam3522;
                                                case Skin(enumParam3523):
                                                    var26 = enumParam3523;
                                                case Head(enumParam3524):
                                                    var26 = enumParam3524;
                                                case Aspect(enumParam3525):
                                                    var26 = enumParam3525;
                                                case BossRushStatueUnlock(enumParam3526):
                                                    var26 = enumParam3526;
                                            }
                                            fromItem3._itemData = dataItem8.byId.get(var26);
                                        }
                                        var1942 = fromItem3.getHtmlName(fromItem3._itemData.tier1);
                                    } else {
                                        if (tier13 == "Brutality") {
                                            langT15 = Lang.t;
                                            kind26 = fromItem3.kind;
                                            switch (kind26) {
                                                case Weapon(_):
                                                    onlyName193 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2523 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2523 = "";
                                                    }
                                                    var27 = (onlyName193 : LocaleString).add(var2523);
                                                case Active(_):
                                                    onlyName194 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2532 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2532 = "";
                                                    }
                                                    var27 = (onlyName194 : LocaleString).add(var2532);
                                                case Talisman(_):
                                                    onlyName195 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2541 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2541 = "";
                                                    }
                                                    var27 = (onlyName195 : LocaleString).add(var2541);
                                                case BagItem(_):
                                                    onlyName196 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2550 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2550 = "";
                                                    }
                                                    var27 = (onlyName196 : LocaleString).add(var2550);
                                                case __D_Passive:
                                                    var27 = "";
                                                case Consumable(_):
                                                    onlyName197 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2560 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2560 = "";
                                                    }
                                                    var27 = (onlyName197 : LocaleString).add(var2560);
                                                case PreciousLoot(_):
                                                    onlyName198 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2569 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2569 = "";
                                                    }
                                                    var27 = (onlyName198 : LocaleString).add(var2569);
                                                case Meta(_):
                                                    onlyName199 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2578 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2578 = "";
                                                    }
                                                    var27 = (onlyName199 : LocaleString).add(var2578);
                                                case Perk(_):
                                                    onlyName200 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2587 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2587 = "";
                                                    }
                                                    var27 = (onlyName200 : LocaleString).add(var2587);
                                                case Skin(_):
                                                    onlyName201 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2596 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2596 = "";
                                                    }
                                                    var27 = (onlyName201 : LocaleString).add(var2596);
                                                case Head(_):
                                                    onlyName202 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2605 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2605 = "";
                                                    }
                                                    var27 = (onlyName202 : LocaleString).add(var2605);
                                                case Aspect(_):
                                                    onlyName203 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2614 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2614 = "";
                                                    }
                                                    var27 = (onlyName203 : LocaleString).add(var2614);
                                                case BossRushStatueUnlock(_):
                                                    onlyName204 = fromItem3.getOnlyName(false);
                                                    if (fromItem3.hasLevels()) {
                                                        var2623 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                    } else {
                                                        var2623 = "";
                                                    }
                                                    var27 = (onlyName204 : LocaleString).add(var2623);
                                            }
                                            var1942 = langT15.untranslated("{" + var27 + "@BR}");
                                        } else {
                                            if (tier13 == "Tactic") {
                                                langT16 = Lang.t;
                                                kind27 = fromItem3.kind;
                                                switch (kind27) {
                                                    case Weapon(_):
                                                        onlyName205 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2642 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2642 = "";
                                                        }
                                                        var27 = (onlyName205 : LocaleString).add(var2642);
                                                    case Active(_):
                                                        onlyName206 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2651 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2651 = "";
                                                        }
                                                        var27 = (onlyName206 : LocaleString).add(var2651);
                                                    case Talisman(_):
                                                        onlyName207 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2660 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2660 = "";
                                                        }
                                                        var27 = (onlyName207 : LocaleString).add(var2660);
                                                    case BagItem(_):
                                                        onlyName208 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2669 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2669 = "";
                                                        }
                                                        var27 = (onlyName208 : LocaleString).add(var2669);
                                                    case __D_Passive:
                                                        var27 = "";
                                                    case Consumable(_):
                                                        onlyName209 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2679 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2679 = "";
                                                        }
                                                        var27 = (onlyName209 : LocaleString).add(var2679);
                                                    case PreciousLoot(_):
                                                        onlyName210 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2688 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2688 = "";
                                                        }
                                                        var27 = (onlyName210 : LocaleString).add(var2688);
                                                    case Meta(_):
                                                        onlyName211 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2697 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2697 = "";
                                                        }
                                                        var27 = (onlyName211 : LocaleString).add(var2697);
                                                    case Perk(_):
                                                        onlyName212 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2706 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2706 = "";
                                                        }
                                                        var27 = (onlyName212 : LocaleString).add(var2706);
                                                    case Skin(_):
                                                        onlyName213 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2715 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2715 = "";
                                                        }
                                                        var27 = (onlyName213 : LocaleString).add(var2715);
                                                    case Head(_):
                                                        onlyName214 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2724 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2724 = "";
                                                        }
                                                        var27 = (onlyName214 : LocaleString).add(var2724);
                                                    case Aspect(_):
                                                        onlyName215 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2733 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2733 = "";
                                                        }
                                                        var27 = (onlyName215 : LocaleString).add(var2733);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName216 = fromItem3.getOnlyName(false);
                                                        if (fromItem3.hasLevels()) {
                                                            var2742 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                        } else {
                                                            var2742 = "";
                                                        }
                                                        var27 = (onlyName216 : LocaleString).add(var2742);
                                                }
                                                var1942 = langT16.untranslated("{" + var27 + "@TA}");
                                            } else {
                                                if (tier13 == "Survival") {
                                                    langT17 = Lang.t;
                                                    kind28 = fromItem3.kind;
                                                    switch (kind28) {
                                                        case Weapon(_):
                                                            onlyName217 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2761 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2761 = "";
                                                            }
                                                            var27 = (onlyName217 : LocaleString).add(var2761);
                                                        case Active(_):
                                                            onlyName218 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2770 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2770 = "";
                                                            }
                                                            var27 = (onlyName218 : LocaleString).add(var2770);
                                                        case Talisman(_):
                                                            onlyName219 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2779 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2779 = "";
                                                            }
                                                            var27 = (onlyName219 : LocaleString).add(var2779);
                                                        case BagItem(_):
                                                            onlyName220 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2788 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2788 = "";
                                                            }
                                                            var27 = (onlyName220 : LocaleString).add(var2788);
                                                        case __D_Passive:
                                                            var27 = "";
                                                        case Consumable(_):
                                                            onlyName221 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2798 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2798 = "";
                                                            }
                                                            var27 = (onlyName221 : LocaleString).add(var2798);
                                                        case PreciousLoot(_):
                                                            onlyName222 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2807 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2807 = "";
                                                            }
                                                            var27 = (onlyName222 : LocaleString).add(var2807);
                                                        case Meta(_):
                                                            onlyName223 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2816 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2816 = "";
                                                            }
                                                            var27 = (onlyName223 : LocaleString).add(var2816);
                                                        case Perk(_):
                                                            onlyName224 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2825 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2825 = "";
                                                            }
                                                            var27 = (onlyName224 : LocaleString).add(var2825);
                                                        case Skin(_):
                                                            onlyName225 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2834 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2834 = "";
                                                            }
                                                            var27 = (onlyName225 : LocaleString).add(var2834);
                                                        case Head(_):
                                                            onlyName226 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2843 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2843 = "";
                                                            }
                                                            var27 = (onlyName226 : LocaleString).add(var2843);
                                                        case Aspect(_):
                                                            onlyName227 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2852 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2852 = "";
                                                            }
                                                            var27 = (onlyName227 : LocaleString).add(var2852);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName228 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2861 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2861 = "";
                                                            }
                                                            var27 = (onlyName228 : LocaleString).add(var2861);
                                                    }
                                                    var1942 = langT17.untranslated("{" + var27 + "@SU}");
                                                } else {
                                                    kind29 = fromItem3.kind;
                                                    switch (kind29) {
                                                        case Weapon(_):
                                                            onlyName229 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2877 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2877 = "";
                                                            }
                                                            var1942 = (onlyName229 : LocaleString).add(var2877);
                                                        case Active(_):
                                                            onlyName230 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2886 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2886 = "";
                                                            }
                                                            var1942 = (onlyName230 : LocaleString).add(var2886);
                                                        case Talisman(_):
                                                            onlyName231 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2895 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2895 = "";
                                                            }
                                                            var1942 = (onlyName231 : LocaleString).add(var2895);
                                                        case BagItem(_):
                                                            onlyName232 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2904 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2904 = "";
                                                            }
                                                            var1942 = (onlyName232 : LocaleString).add(var2904);
                                                        case __D_Passive:
                                                            var1942 = "";
                                                        case Consumable(_):
                                                            onlyName233 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2914 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2914 = "";
                                                            }
                                                            var1942 = (onlyName233 : LocaleString).add(var2914);
                                                        case PreciousLoot(_):
                                                            onlyName234 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2923 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2923 = "";
                                                            }
                                                            var1942 = (onlyName234 : LocaleString).add(var2923);
                                                        case Meta(_):
                                                            onlyName235 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2932 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2932 = "";
                                                            }
                                                            var1942 = (onlyName235 : LocaleString).add(var2932);
                                                        case Perk(_):
                                                            onlyName236 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2941 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2941 = "";
                                                            }
                                                            var1942 = (onlyName236 : LocaleString).add(var2941);
                                                        case Skin(_):
                                                            onlyName237 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2950 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2950 = "";
                                                            }
                                                            var1942 = (onlyName237 : LocaleString).add(var2950);
                                                        case Head(_):
                                                            onlyName238 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2959 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2959 = "";
                                                            }
                                                            var1942 = (onlyName238 : LocaleString).add(var2959);
                                                        case Aspect(_):
                                                            onlyName239 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2968 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2968 = "";
                                                            }
                                                            var1942 = (onlyName239 : LocaleString).add(var2968);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName240 = fromItem3.getOnlyName(false);
                                                            if (fromItem3.hasLevels()) {
                                                                var2977 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                            } else {
                                                                var2977 = "";
                                                            }
                                                            var1942 = (onlyName240 : LocaleString).add(var2977);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (null == "Brutality") {
                                langT18 = Lang.t;
                                kind30 = fromItem3.kind;
                                switch (kind30) {
                                    case Weapon(_):
                                        onlyName241 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var2991 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var2991 = "";
                                        }
                                        var26 = (onlyName241 : LocaleString).add(var2991);
                                    case Active(_):
                                        onlyName242 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3000 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3000 = "";
                                        }
                                        var26 = (onlyName242 : LocaleString).add(var3000);
                                    case Talisman(_):
                                        onlyName243 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3009 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3009 = "";
                                        }
                                        var26 = (onlyName243 : LocaleString).add(var3009);
                                    case BagItem(_):
                                        onlyName244 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3018 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3018 = "";
                                        }
                                        var26 = (onlyName244 : LocaleString).add(var3018);
                                    case __D_Passive:
                                        var26 = "";
                                    case Consumable(_):
                                        onlyName245 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3028 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3028 = "";
                                        }
                                        var26 = (onlyName245 : LocaleString).add(var3028);
                                    case PreciousLoot(_):
                                        onlyName246 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3037 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3037 = "";
                                        }
                                        var26 = (onlyName246 : LocaleString).add(var3037);
                                    case Meta(_):
                                        onlyName247 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3046 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3046 = "";
                                        }
                                        var26 = (onlyName247 : LocaleString).add(var3046);
                                    case Perk(_):
                                        onlyName248 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3055 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3055 = "";
                                        }
                                        var26 = (onlyName248 : LocaleString).add(var3055);
                                    case Skin(_):
                                        onlyName249 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3064 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3064 = "";
                                        }
                                        var26 = (onlyName249 : LocaleString).add(var3064);
                                    case Head(_):
                                        onlyName250 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3073 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3073 = "";
                                        }
                                        var26 = (onlyName250 : LocaleString).add(var3073);
                                    case Aspect(_):
                                        onlyName251 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3082 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3082 = "";
                                        }
                                        var26 = (onlyName251 : LocaleString).add(var3082);
                                    case BossRushStatueUnlock(_):
                                        onlyName252 = fromItem3.getOnlyName(false);
                                        if (fromItem3.hasLevels()) {
                                            var3091 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                        } else {
                                            var3091 = "";
                                        }
                                        var26 = (onlyName252 : LocaleString).add(var3091);
                                }
                                var1942 = langT18.untranslated("{" + var26 + "@BR}");
                            } else {
                                if (null == "Tactic") {
                                    langT19 = Lang.t;
                                    kind31 = fromItem3.kind;
                                    switch (kind31) {
                                        case Weapon(_):
                                            onlyName253 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3110 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3110 = "";
                                            }
                                            var26 = (onlyName253 : LocaleString).add(var3110);
                                        case Active(_):
                                            onlyName254 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3119 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3119 = "";
                                            }
                                            var26 = (onlyName254 : LocaleString).add(var3119);
                                        case Talisman(_):
                                            onlyName255 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3128 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3128 = "";
                                            }
                                            var26 = (onlyName255 : LocaleString).add(var3128);
                                        case BagItem(_):
                                            onlyName256 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3137 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3137 = "";
                                            }
                                            var26 = (onlyName256 : LocaleString).add(var3137);
                                        case __D_Passive:
                                            var26 = "";
                                        case Consumable(_):
                                            onlyName257 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3147 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3147 = "";
                                            }
                                            var26 = (onlyName257 : LocaleString).add(var3147);
                                        case PreciousLoot(_):
                                            onlyName258 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3156 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3156 = "";
                                            }
                                            var26 = (onlyName258 : LocaleString).add(var3156);
                                        case Meta(_):
                                            onlyName259 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3165 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3165 = "";
                                            }
                                            var26 = (onlyName259 : LocaleString).add(var3165);
                                        case Perk(_):
                                            onlyName260 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3174 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3174 = "";
                                            }
                                            var26 = (onlyName260 : LocaleString).add(var3174);
                                        case Skin(_):
                                            onlyName261 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3183 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3183 = "";
                                            }
                                            var26 = (onlyName261 : LocaleString).add(var3183);
                                        case Head(_):
                                            onlyName262 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3192 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3192 = "";
                                            }
                                            var26 = (onlyName262 : LocaleString).add(var3192);
                                        case Aspect(_):
                                            onlyName263 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3201 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3201 = "";
                                            }
                                            var26 = (onlyName263 : LocaleString).add(var3201);
                                        case BossRushStatueUnlock(_):
                                            onlyName264 = fromItem3.getOnlyName(false);
                                            if (fromItem3.hasLevels()) {
                                                var3210 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                            } else {
                                                var3210 = "";
                                            }
                                            var26 = (onlyName264 : LocaleString).add(var3210);
                                    }
                                    var1942 = langT19.untranslated("{" + var26 + "@TA}");
                                } else {
                                    if (null == "Survival") {
                                        langT20 = Lang.t;
                                        kind32 = fromItem3.kind;
                                        switch (kind32) {
                                            case Weapon(_):
                                                onlyName265 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3229 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3229 = "";
                                                }
                                                var26 = (onlyName265 : LocaleString).add(var3229);
                                            case Active(_):
                                                onlyName266 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3238 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3238 = "";
                                                }
                                                var26 = (onlyName266 : LocaleString).add(var3238);
                                            case Talisman(_):
                                                onlyName267 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3247 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3247 = "";
                                                }
                                                var26 = (onlyName267 : LocaleString).add(var3247);
                                            case BagItem(_):
                                                onlyName268 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3256 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3256 = "";
                                                }
                                                var26 = (onlyName268 : LocaleString).add(var3256);
                                            case __D_Passive:
                                                var26 = "";
                                            case Consumable(_):
                                                onlyName269 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3266 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3266 = "";
                                                }
                                                var26 = (onlyName269 : LocaleString).add(var3266);
                                            case PreciousLoot(_):
                                                onlyName270 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3275 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3275 = "";
                                                }
                                                var26 = (onlyName270 : LocaleString).add(var3275);
                                            case Meta(_):
                                                onlyName271 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3284 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3284 = "";
                                                }
                                                var26 = (onlyName271 : LocaleString).add(var3284);
                                            case Perk(_):
                                                onlyName272 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3293 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3293 = "";
                                                }
                                                var26 = (onlyName272 : LocaleString).add(var3293);
                                            case Skin(_):
                                                onlyName273 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3302 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3302 = "";
                                                }
                                                var26 = (onlyName273 : LocaleString).add(var3302);
                                            case Head(_):
                                                onlyName274 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3311 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3311 = "";
                                                }
                                                var26 = (onlyName274 : LocaleString).add(var3311);
                                            case Aspect(_):
                                                onlyName275 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3320 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3320 = "";
                                                }
                                                var26 = (onlyName275 : LocaleString).add(var3320);
                                            case BossRushStatueUnlock(_):
                                                onlyName276 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3329 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3329 = "";
                                                }
                                                var26 = (onlyName276 : LocaleString).add(var3329);
                                        }
                                        var1942 = langT20.untranslated("{" + var26 + "@SU}");
                                    } else {
                                        kind33 = fromItem3.kind;
                                        switch (kind33) {
                                            case Weapon(_):
                                                onlyName277 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3345 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3345 = "";
                                                }
                                                var1942 = (onlyName277 : LocaleString).add(var3345);
                                            case Active(_):
                                                onlyName278 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3354 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3354 = "";
                                                }
                                                var1942 = (onlyName278 : LocaleString).add(var3354);
                                            case Talisman(_):
                                                onlyName279 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3363 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3363 = "";
                                                }
                                                var1942 = (onlyName279 : LocaleString).add(var3363);
                                            case BagItem(_):
                                                onlyName280 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3372 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3372 = "";
                                                }
                                                var1942 = (onlyName280 : LocaleString).add(var3372);
                                            case __D_Passive:
                                                var1942 = "";
                                            case Consumable(_):
                                                onlyName281 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3382 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3382 = "";
                                                }
                                                var1942 = (onlyName281 : LocaleString).add(var3382);
                                            case PreciousLoot(_):
                                                onlyName282 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3391 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3391 = "";
                                                }
                                                var1942 = (onlyName282 : LocaleString).add(var3391);
                                            case Meta(_):
                                                onlyName283 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3400 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3400 = "";
                                                }
                                                var1942 = (onlyName283 : LocaleString).add(var3400);
                                            case Perk(_):
                                                onlyName284 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3409 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3409 = "";
                                                }
                                                var1942 = (onlyName284 : LocaleString).add(var3409);
                                            case Skin(_):
                                                onlyName285 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3418 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3418 = "";
                                                }
                                                var1942 = (onlyName285 : LocaleString).add(var3418);
                                            case Head(_):
                                                onlyName286 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3427 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3427 = "";
                                                }
                                                var1942 = (onlyName286 : LocaleString).add(var3427);
                                            case Aspect(_):
                                                onlyName287 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3436 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3436 = "";
                                                }
                                                var1942 = (onlyName287 : LocaleString).add(var3436);
                                            case BossRushStatueUnlock(_):
                                                onlyName288 = fromItem3.getOnlyName(false);
                                                if (fromItem3.hasLevels()) {
                                                    var3445 = (" " : LocaleString).add(fromItem3.getNameSuffix());
                                                } else {
                                                    var3445 = "";
                                                }
                                                var1942 = (onlyName288 : LocaleString).add(var3445);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                nameText3.set_text(var1942);
                descText2 = this.descText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var3453 = null;
                } else {
                    var3453 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                descText2.set_text(tool.InventItem.fromItem(var3453.id, null).getAmbiantDesc());
                hintText3 = this.hintText;
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var3470 = null;
                } else {
                    var3470 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                hintText3.set_text(tool.InventItem.fromItem(var3470.id, null).getGameplayDesc(null));
                if (super.getEntryAt(this.curX, this.curY) == null) {
                    var3488 = null;
                } else {
                    var3488 = this.heads[super.getEntryAt(this.curX, this.curY).i];
                }
                this.setHeadVisibility(var3488, true);
                this.lockedSprite.set_visible(false);
            }
        }
        this.updateTextsPosition();
    }

    public override function getTitleText(): String {
        return GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_UI_TITLE", null);
    }

    public override function onResize(): Void {
        super.onResize();
        var rightFlowWid2: Float = this.rightFlowWid;
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(Std.int(this.get_pixelScale() * rightFlowWid2)));
        var rightFlowHei2: Float = this.rightFlowHei;
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(Std.int(this.get_pixelScale() * rightFlowHei2)));
        this.rightFlow.reflow();
        this.mainFlow.reflow();
        var mainFlow2: h2d.Flow = this.mainFlow;
        var var46: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var51: Float = var46 / 2.0 - this.mainFlow.get_outerWidth() / 2.0;
        var var56: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var65: Float = var56 / 2.0 - this.mainFlow.get_outerHeight() / 2.0;
        mainFlow2.posChanged = true;
        mainFlow2.x = var51;
        mainFlow2.posChanged = true;
        mainFlow2.y = var65;
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        var headContainer2: h2d.Object<Dynamic> = this.headContainer;
        var pixelScale: Float = this.get_pixelScale();
        headContainer2.posChanged = true;
        headContainer2.scaleX = pixelScale;
        headContainer2.posChanged = true;
        headContainer2.scaleY = pixelScale;
        var headContainer3: h2d.Object<Dynamic> = this.headContainer;
        headContainer3.posChanged = true;
        headContainer3.x = globalRightFlowCenterX;
        var headContainer4: h2d.Object<Dynamic> = this.headContainer;
        var var92: Float = globalRightFlowCenterY + Std.int(this.get_pixelScale() * 26.0);
        headContainer4.posChanged = true;
        headContainer4.y = var92;
        this.updateTextsPosition(true);
    }

    public function updateTextsPosition(resize: Bool = false): Void {
        var globalRightFlow: h2d.col.Point = Main.ME.localToGlobal(this.rightFlow);
        var globalRightFlowCenterX: Float = globalRightFlow.x + this.rightFlow.get_outerWidth() / 2.0;
        var globalRightFlowCenterY: Float = globalRightFlow.y + this.rightFlow.get_outerHeight() / 2.0;
        if (resize) {
            var nameText2: Text = this.nameText;
            var hintText2: Text = this.hintText;
            var descText2: Text = this.descText;
            var var43: Float = this.rightFlow.get_innerWidth() - Std.int(this.get_pixelScale() * 10.0);
            descText2.maxWidthWanted = var43;
            descText2.onResize();
            hintText2.maxWidthWanted = var43;
            hintText2.onResize();
            nameText2.maxWidthWanted = var43;
            nameText2.onResize();
            this.nameText.onResize();
            this.descText.onResize();
            this.hintText.onResize();
        }
        var nameText3: Text = this.nameText;
        var nameText4: Text = this.nameText;
        var var55: Float = globalRightFlowCenterX - Std.int(nameText4.get_textWidth() * nameText4.scaleX) / 2.0;
        var var61: Float = globalRightFlow.y + Std.int(this.get_pixelScale() * 10.0);
        nameText3.posChanged = true;
        nameText3.x = var55;
        nameText3.posChanged = true;
        nameText3.y = var61;
        var descText3: Text = this.descText;
        var descText4: Text = this.descText;
        var var73: Float = globalRightFlowCenterX - Std.int(descText4.get_textWidth() * descText4.scaleX) / 2.0;
        var var78: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var descText5: Text = this.descText;
        var var86: Float = var78 - Std.int(descText5.get_textHeight() * descText5.scaleY);
        var hintText3: Text = this.hintText;
        var var98: Float = var86 - Std.int(hintText3.get_textHeight() * hintText3.scaleY) - 2 * Std.int(this.get_pixelScale() * 10.0);
        descText3.posChanged = true;
        descText3.x = var73;
        descText3.posChanged = true;
        descText3.y = var98;
        var hintText4: Text = this.hintText;
        var hintText5: Text = this.hintText;
        var var111: Float = globalRightFlowCenterX - Std.int(hintText5.get_textWidth() * hintText5.scaleX) / 2.0;
        var var116: Float = globalRightFlow.y + this.rightFlow.get_innerHeight();
        var hintText6: Text = this.hintText;
        var var131: Float = var116 - Std.int(hintText6.get_textHeight() * hintText6.scaleY) - Std.int(this.get_pixelScale() * 10.0);
        hintText4.posChanged = true;
        hintText4.x = var111;
        hintText4.posChanged = true;
        hintText4.y = var131;
    }

    public override function onValidate(): Void {
        var curHead: { var head: tool.HeroHead; var id: String; } = (super.getEntryAt(this.curX, this.curY) == null ? null : this.heads[super.getEntryAt(this.curX, this.curY).i]);
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem(curHead.id) && !this.isEntryIncompatible(super.getEntryAt(this.curX, this.curY).i)) {
            this.userHead = curHead.id;
            super.onValidate();
            return;
        }
    }

    public override function close(): Void {
        if (this.userHead != pr.Game.ME.user.heroHeadSkin) {
            pr.Game.ME.hero.heroHead.dispose();
            var user2: User = Main.ME.user;
            var var45: String = this.userHead;
            if (var45 == null) {
                var45 = "BaseFlame";
            }
            try {
                if ((cast Data.item.byId.get(var45) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) == null) {
                    var45 = "BaseFlame";
                }
            } catch (get2:Dynamic) {
                var45 = "BaseFlame";
            }
            var group2: Int = (cast Data.item.byId.get(var45) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group;
            if (group2 != 14) {
                throw var45 + " is not a Skin ID !";
            }
            user2.heroHeadSkin = var45;
            pr.Game.ME.hero.heroHead = pr.Game.ME.hero.createHead();
            pr.Game.ME.hero.heroHead.init(pr.Game.ME.curLevel, null);
            var heroSkin: { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } = (cast Main.ME.user.getHeroSkinInfos());
            pr.Game.ME.hero.heroHead.heroHasHead = heroSkin == null || heroSkin.head;
        }
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.curLevel.viewport.closeFocus();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        pr.Game.ME.hud.show(null);
        super.close();
    }

    public function getHeadX(): Float {
        var v: Float = this.heroSpr.x - this.heroSpr.frameData.realWid * this.heroSpr.pivot.centerFactorX;
        var b: Array<Int> = (this.animationTracks.get(this.heroSpr.groupName) : haxe.ds.StringMap<Dynamic>).get("headBone");
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).x(this.heroSpr.frame);
        return v;
    }

    public function getHeadY(): Float {
        var v: Float = this.heroSpr.y - this.heroSpr.frameData.realHei * this.heroSpr.pivot.centerFactorY;
        var b: Array<Int> = (this.animationTracks.get(this.heroSpr.groupName) : haxe.ds.StringMap<Dynamic>).get("headBone");
        if (b == null) {
            return 0.0;
        }
        v += (b : tool.AnimationTrack.AnimationTrack).y(this.heroSpr.frame);
        return v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (h in this.heads) {
            var heroHead: tool.HeroHead;
            heroHead = h.head;
            if (heroHead != null) {
                heroHead.setForcedPos(this.getHeadX(), this.getHeadY() - 3.0);
                heroHead.updateHeadFx(this.ftime);
                heroHead.postUpdate();
            }
        }
        var lockedSprite2: HSprite = this.lockedSprite;
        var var19: Float = this.getHeadX() + 3.0;
        var headY: Float = this.getHeadY();
        lockedSprite2.posChanged = true;
        lockedSprite2.x = var19;
        lockedSprite2.posChanged = true;
        lockedSprite2.y = headY;
    }
}
