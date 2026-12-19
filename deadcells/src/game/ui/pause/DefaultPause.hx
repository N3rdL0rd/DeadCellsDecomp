// This file has been completely decompiled.
package ui.pause;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.AssistMode;
import ui.BG;
import ui.ControlIcon;
import ui.ControlLabel;
import ui.GameInfos;
import ui.NewItemDesc;
import ui.Pause;
import ui.Process;
import ui.SynergyUIHandler;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;
import ui.hud.TierBar;
import ui.icon.Icon;
import ui.icon.TierIcon;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
import ui.Options;
import ui.Confirmation;
class DefaultPause extends Pause {
    public var bg: BG;
    public var title: Text;
    public var botMenu: h2d.Flow;
    public var tierBar: TierBar;
    public var selection: HSprite;
    public var options: Array<{ var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; }>;
    public var curOptionId: Int;
    public var flowMiddleWea: h2d.Flow;
    public var arrowTopWea: HSprite;
    public var arrowBotWea: HSprite;
    public var ciSwapWea: ControlIcon;
    public var flowMiddleSki: h2d.Flow;
    public var arrowTopSki: HSprite;
    public var arrowBotSki: HSprite;
    public var ciSwapSki: ControlIcon;
    public var iiWLeft: tool.InventItem;
    public var iiWRight: tool.InventItem;
    public var iiSLeft: tool.InventItem;
    public var iiSRight: tool.InventItem;
    public var weaLeft: NewItemDesc;
    public var weaRight: NewItemDesc;
    public var skillLeft: NewItemDesc;
    public var skillRight: NewItemDesc;
    public var flowPerks: h2d.Flow;
    public var fbPerks: UIBox;
    public var perkPage: Int;
    public var lastDy: Float;
    public var movedLastFrame: Bool;
    public var perks: Array<{ var bmp: h2d.Bitmap; var f: h2d.Flow; var l: HSprite; var t: Text; }>;
    public var btnBack: Text;
    public var btnInfos: Text;
    public var btnOptions: Text;
    public var btnRetry: Text;
    public var btnAssist: Text;
    public var btnQuit: Text;
    public var amulet: NewItemDesc;
    public var backpackFlow: h2d.Flow;
    public var backpackTextFlow: h2d.Flow;
    public var backpackBox: UIBox;
    public var skillBackpack: Skill;
    public var backpackName: Text;
    public var hasBackpack: Bool;
    public var labelBackpackSwap: ControlLabel;
    public var tw1: Tween;
    public var tw2: Tween;
    public var controller: tool.Controller.ControllerAccess;
    public var locked: Bool;
    public dynamic function uponClosing(): Void {
    }
    public var showHUDonClose: Bool;
    public var shouldClose: Bool;

    public function new() {
        var var124: String = "";
        var var123: String = "";
        var isAffectedByTier2: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind3: tool.InventItemKind;
        var langT: GetText;
        var itemKind4: tool.InventItemKind;
        var onlyName: String;
        var var854: String;
        var onlyName2: String;
        var var862: String;
        var onlyName3: String;
        var var871: String;
        var onlyName4: String;
        var var880: String;
        var onlyName5: String;
        var var890: String;
        var onlyName6: String;
        var var899: String;
        var onlyName7: String;
        var var908: String;
        var onlyName8: String;
        var var917: String;
        var onlyName9: String;
        var var926: String;
        var onlyName10: String;
        var var935: String;
        var onlyName11: String;
        var var944: String;
        var onlyName12: String;
        var var953: String;
        var var844: String = "";
        var langT2: GetText;
        var itemKind5: tool.InventItemKind;
        var onlyName13: String;
        var var972: String;
        var var127: String = "";
        var onlyName14: String;
        var var980: String;
        var onlyName15: String;
        var var989: String;
        var onlyName16: String;
        var var998: String;
        var onlyName17: String;
        var var1008: String;
        var onlyName18: String;
        var var1017: String;
        var onlyName19: String;
        var var1026: String;
        var onlyName20: String;
        var var1035: String;
        var onlyName21: String;
        var var1044: String;
        var onlyName22: String;
        var var1053: String;
        var onlyName23: String;
        var var1062: String;
        var onlyName24: String;
        var var1071: String;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind6: tool.InventItemKind;
        var var155: Bool;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind7: tool.InventItemKind;
        var tier12: String;
        var langT3: GetText;
        var itemKind8: tool.InventItemKind;
        var onlyName25: String;
        var var1136: String;
        var var128: String = "";
        var onlyName26: String;
        var var1144: String;
        var onlyName27: String;
        var var1153: String;
        var onlyName28: String;
        var var1162: String;
        var onlyName29: String;
        var var1172: String;
        var onlyName30: String;
        var var1181: String;
        var onlyName31: String;
        var var1190: String;
        var onlyName32: String;
        var var1199: String;
        var onlyName33: String;
        var var1208: String;
        var onlyName34: String;
        var var1217: String;
        var onlyName35: String;
        var var1226: String;
        var onlyName36: String;
        var var1235: String;
        var langT4: GetText;
        var itemKind9: tool.InventItemKind;
        var onlyName37: String;
        var var1254: String;
        var onlyName38: String;
        var var1263: String;
        var onlyName39: String;
        var var1272: String;
        var onlyName40: String;
        var var1281: String;
        var onlyName41: String;
        var var1291: String;
        var onlyName42: String;
        var var1300: String;
        var onlyName43: String;
        var var1309: String;
        var onlyName44: String;
        var var1318: String;
        var onlyName45: String;
        var var1327: String;
        var onlyName46: String;
        var var1336: String;
        var onlyName47: String;
        var var1345: String;
        var onlyName48: String;
        var var1354: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind10: tool.InventItemKind;
        var var182: Bool;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind11: tool.InventItemKind;
        var langT5: GetText;
        var itemKind12: tool.InventItemKind;
        var onlyName49: String;
        var var1421: String;
        var onlyName50: String;
        var var1430: String;
        var onlyName51: String;
        var var1439: String;
        var onlyName52: String;
        var var1448: String;
        var onlyName53: String;
        var var1458: String;
        var onlyName54: String;
        var var1467: String;
        var onlyName55: String;
        var var1476: String;
        var onlyName56: String;
        var var1485: String;
        var onlyName57: String;
        var var1494: String;
        var onlyName58: String;
        var var1503: String;
        var onlyName59: String;
        var var1512: String;
        var onlyName60: String;
        var var1521: String;
        var langT6: GetText;
        var itemKind13: tool.InventItemKind;
        var onlyName61: String;
        var var1540: String;
        var onlyName62: String;
        var var1549: String;
        var onlyName63: String;
        var var1558: String;
        var onlyName64: String;
        var var1567: String;
        var onlyName65: String;
        var var1577: String;
        var onlyName66: String;
        var var1586: String;
        var onlyName67: String;
        var var1595: String;
        var onlyName68: String;
        var var1604: String;
        var onlyName69: String;
        var var1613: String;
        var onlyName70: String;
        var var1622: String;
        var onlyName71: String;
        var var1631: String;
        var onlyName72: String;
        var var1640: String;
        var langT7: GetText;
        var itemKind14: tool.InventItemKind;
        var onlyName73: String;
        var var1659: String;
        var onlyName74: String;
        var var1668: String;
        var onlyName75: String;
        var var1677: String;
        var onlyName76: String;
        var var1686: String;
        var onlyName77: String;
        var var1696: String;
        var onlyName78: String;
        var var1705: String;
        var onlyName79: String;
        var var1714: String;
        var onlyName80: String;
        var var1723: String;
        var onlyName81: String;
        var var1732: String;
        var onlyName82: String;
        var var1741: String;
        var onlyName83: String;
        var var1750: String;
        var onlyName84: String;
        var var1759: String;
        var itemKind15: tool.InventItemKind;
        var onlyName85: String;
        var var1775: String;
        var onlyName86: String;
        var var1784: String;
        var onlyName87: String;
        var var1793: String;
        var onlyName88: String;
        var var1802: String;
        var onlyName89: String;
        var var1812: String;
        var onlyName90: String;
        var var1821: String;
        var onlyName91: String;
        var var1830: String;
        var onlyName92: String;
        var var1839: String;
        var onlyName93: String;
        var var1848: String;
        var onlyName94: String;
        var var1857: String;
        var onlyName95: String;
        var var1866: String;
        var onlyName96: String;
        var var1875: String;
        var langT8: GetText;
        var itemKind16: tool.InventItemKind;
        var onlyName97: String;
        var var1889: String;
        var onlyName98: String;
        var var1898: String;
        var onlyName99: String;
        var var1907: String;
        var onlyName100: String;
        var var1916: String;
        var onlyName101: String;
        var var1926: String;
        var onlyName102: String;
        var var1935: String;
        var onlyName103: String;
        var var1944: String;
        var onlyName104: String;
        var var1953: String;
        var onlyName105: String;
        var var1962: String;
        var onlyName106: String;
        var var1971: String;
        var onlyName107: String;
        var var1980: String;
        var onlyName108: String;
        var var1989: String;
        var langT9: GetText;
        var itemKind17: tool.InventItemKind;
        var onlyName109: String;
        var var2008: String;
        var onlyName110: String;
        var var2017: String;
        var onlyName111: String;
        var var2026: String;
        var onlyName112: String;
        var var2035: String;
        var onlyName113: String;
        var var2045: String;
        var onlyName114: String;
        var var2054: String;
        var onlyName115: String;
        var var2063: String;
        var onlyName116: String;
        var var2072: String;
        var onlyName117: String;
        var var2081: String;
        var onlyName118: String;
        var var2090: String;
        var onlyName119: String;
        var var2099: String;
        var onlyName120: String;
        var var2108: String;
        var langT10: GetText;
        var itemKind18: tool.InventItemKind;
        var onlyName121: String;
        var var2127: String;
        var onlyName122: String;
        var var2136: String;
        var onlyName123: String;
        var var2145: String;
        var onlyName124: String;
        var var2154: String;
        var onlyName125: String;
        var var2164: String;
        var onlyName126: String;
        var var2173: String;
        var onlyName127: String;
        var var2182: String;
        var onlyName128: String;
        var var2191: String;
        var onlyName129: String;
        var var2200: String;
        var onlyName130: String;
        var var2209: String;
        var onlyName131: String;
        var var2218: String;
        var onlyName132: String;
        var var2227: String;
        var itemKind19: tool.InventItemKind;
        var onlyName133: String;
        var var2243: String;
        var onlyName134: String;
        var var2252: String;
        var onlyName135: String;
        var var2261: String;
        var onlyName136: String;
        var var2270: String;
        var onlyName137: String;
        var var2280: String;
        var onlyName138: String;
        var var2289: String;
        var onlyName139: String;
        var var2298: String;
        var onlyName140: String;
        var var2307: String;
        var onlyName141: String;
        var var2316: String;
        var onlyName142: String;
        var var2325: String;
        var onlyName143: String;
        var var2334: String;
        var onlyName144: String;
        var var2343: String;
        var var2412: (Void -> Float);
        var var293: ((Float) -> Void);
        this.shouldClose = false;
        this.showHUDonClose = true;
        this.perks = ([] : Array<{ var bmp: h2d.Bitmap; var f: h2d.Flow; var l: HSprite; var t: Text; }>);
        this.lastDy = 0.0;
        this.perkPage = 0;
        super();
        tool.DLC.installMaskCacheDirty = true;
        SynergyUIHandler.resetIncludedAndExcluded();
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        var controller2: tool.Controller = Boot.ME.controller;
        this.controller = controller2.createAccess("pause", true);
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.1 * this.cd.baseFps, null);
        pr.Game.ME.hud.hide(true);
        pr.Game.ME.modalPause();
        this.bg = new BG(this, false);
        var bg2: BG = this.bg;
        bg2.topBotSame = true;
        bg2.onResize();
        this.root.addChildAt(this.bg, 0);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "ÉQUIPEMENT", null), null, null, null);
        this.root.addChildAt(this.title, 0);
        this.botMenu = new h2d.Flow(null);
        this.botMenu.set_verticalAlign(h2d.FlowAlign.Middle);
        this.botMenu.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.root.addChildAt(this.botMenu, 2);
        this.tierBar = new TierBar(null, 18, 14, true);
        this.tierBar.brutalityTier.setValue(pr.Game.ME.hero.brutalityTier, false);
        this.tierBar.tacticTier.setValue(pr.Game.ME.hero.tacticTier, false);
        this.tierBar.survivalTier.setValue(pr.Game.ME.hero.survivalTier, false);
        this.botMenu.addChild(this.tierBar);
        this.options = ([] : Array<{ var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; }>);
        this.curOptionId = 0;
        var makeText5: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Retour", null), null, true, this.botMenu);
        makeText5.set_textAlign(h2d.Align.Center);
        var interactive: h2d.Interactive = new h2d.Interactive(makeText5.get_textWidth(), makeText5.get_textHeight(), makeText5, null);
        var var54: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText5, inter: interactive, cb: function() {
        var controller2: (Void -> Float);
        var var16: ((Float) -> Void);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var arg0Tw: Tweenie = this.tw;
        var var13: (Void -> Dynamic) = () -> this.root.alpha;
        if (var13 == null) {
            controller2 = null;
        } else {
            controller2 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (var1) -> this.root.alpha = cast(var1, Float);
        var16 = var15;
        arg0Tw.create_(controller2, var16, cast 1, 0.0, null, 100.0).onEnd = () -> this.destroyed = true;
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (Options.ME == null && pr.Game.ME != null && !Main.ME.isLoading) {
            pr.Game.ME.resume();
            pr.Game.ME.hud.refresh();
        }
    } };
        this.options.push(var54);
        interactive.onClick = function(var1: hxd.Event) {
        if (this.locked) {
            return;
        }
        if (!this.locked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        }
    };
        interactive.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var119: Null<Float>;
        var var127: Int;
        var var175: h3d.Vector;
        var var177: Null<Float>;
        var var187: Int;
        if (this.locked) {
            return;
        }
        var var6: Int = this.options.indexOf(var54, null);
        var options2: Array<Dynamic> = this.options;
        if (var6 == options2.length) {
            var6 = 0;
        }
        if (var6 < 0) {
            var6 = this.options.length - 1;
        }
        if (this.curOptionId != var6) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var6;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var119 = 1.0;
                if (var119 == null) {
                    var119 = 1.0;
                }
                var127 = Std.int(cast(var119, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var127 >> 16 & 255) / 255.0;
                selectionColor.y = (var127 >> 8 & 255) / 255.0;
                selectionColor.z = (var127 & 255) / 255.0;
                selectionColor.w = (var127 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var175 = this.selection.color;
                var177 = 1.0;
                if (var177 == null) {
                    var177 = 1.0;
                }
                var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
                var175.x = (var187 >> 16 & 255) / 255.0;
                var175.y = (var187 >> 8 & 255) / 255.0;
                var175.z = (var187 & 255) / 255.0;
                var175.w = (var187 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var175 = this.selection.color;
            var177 = 1.0;
            if (var177 == null) {
                var177 = 1.0;
            }
            var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
            var175.x = (var187 >> 16 & 255) / 255.0;
            var175.y = (var187 >> 8 & 255) / 255.0;
            var175.z = (var187 & 255) / 255.0;
            var175.w = (var187 >>> 24) / 255.0;
        }
        var selection2: HSprite = this.selection;
        selection2.posChanged = true;
        selection2.x = var79;
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.y = var102;
        return;
    };
        this.btnBack = makeText5;
        var makeText2: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Infos", null), null, true, this.botMenu);
        makeText2.set_textAlign(h2d.Align.Center);
        var interactive2: h2d.Interactive = new h2d.Interactive(makeText2.get_textWidth(), makeText2.get_textHeight(), makeText2, null);
        var var56: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText2, inter: interactive2, cb: function() {
        this.root.set_visible(false);
        new GameInfos(this);
    } };
        this.options.push(var56);
        interactive2.onClick = function(var1: hxd.Event) {
        if (this.locked) {
            return;
        }
        if (!this.locked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        }
    };
        interactive2.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var119: Null<Float>;
        var var127: Int;
        var var175: h3d.Vector;
        var var177: Null<Float>;
        var var187: Int;
        if (this.locked) {
            return;
        }
        var var6: Int = this.options.indexOf(var56, null);
        var options2: Array<Dynamic> = this.options;
        if (var6 == options2.length) {
            var6 = 0;
        }
        if (var6 < 0) {
            var6 = this.options.length - 1;
        }
        if (this.curOptionId != var6) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var6;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var119 = 1.0;
                if (var119 == null) {
                    var119 = 1.0;
                }
                var127 = Std.int(cast(var119, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var127 >> 16 & 255) / 255.0;
                selectionColor.y = (var127 >> 8 & 255) / 255.0;
                selectionColor.z = (var127 & 255) / 255.0;
                selectionColor.w = (var127 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var175 = this.selection.color;
                var177 = 1.0;
                if (var177 == null) {
                    var177 = 1.0;
                }
                var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
                var175.x = (var187 >> 16 & 255) / 255.0;
                var175.y = (var187 >> 8 & 255) / 255.0;
                var175.z = (var187 & 255) / 255.0;
                var175.w = (var187 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var175 = this.selection.color;
            var177 = 1.0;
            if (var177 == null) {
                var177 = 1.0;
            }
            var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
            var175.x = (var187 >> 16 & 255) / 255.0;
            var175.y = (var187 >> 8 & 255) / 255.0;
            var175.z = (var187 & 255) / 255.0;
            var175.w = (var187 >>> 24) / 255.0;
        }
        var selection2: HSprite = this.selection;
        selection2.posChanged = true;
        selection2.x = var79;
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.y = var102;
        return;
    };
        this.btnInfos = makeText2;
        var makeText3: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Options", null), null, true, this.botMenu);
        makeText3.set_textAlign(h2d.Align.Center);
        var interactive3: h2d.Interactive = new h2d.Interactive(makeText3.get_textWidth(), makeText3.get_textHeight(), makeText3, null);
        var var61: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText3, inter: interactive3, cb: function() {
        this.root.set_visible(false);
        new Options(this, null, null);
    } };
        this.options.push(var61);
        interactive3.onClick = function(var1: hxd.Event) {
        if (this.locked) {
            return;
        }
        if (!this.locked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        }
    };
        interactive3.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var119: Null<Float>;
        var var127: Int;
        var var175: h3d.Vector;
        var var177: Null<Float>;
        var var187: Int;
        if (this.locked) {
            return;
        }
        var var6: Int = this.options.indexOf(var61, null);
        var options2: Array<Dynamic> = this.options;
        if (var6 == options2.length) {
            var6 = 0;
        }
        if (var6 < 0) {
            var6 = this.options.length - 1;
        }
        if (this.curOptionId != var6) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var6;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var119 = 1.0;
                if (var119 == null) {
                    var119 = 1.0;
                }
                var127 = Std.int(cast(var119, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var127 >> 16 & 255) / 255.0;
                selectionColor.y = (var127 >> 8 & 255) / 255.0;
                selectionColor.z = (var127 & 255) / 255.0;
                selectionColor.w = (var127 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var175 = this.selection.color;
                var177 = 1.0;
                if (var177 == null) {
                    var177 = 1.0;
                }
                var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
                var175.x = (var187 >> 16 & 255) / 255.0;
                var175.y = (var187 >> 8 & 255) / 255.0;
                var175.z = (var187 & 255) / 255.0;
                var175.w = (var187 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var175 = this.selection.color;
            var177 = 1.0;
            if (var177 == null) {
                var177 = 1.0;
            }
            var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
            var175.x = (var187 >> 16 & 255) / 255.0;
            var175.y = (var187 >> 8 & 255) / 255.0;
            var175.z = (var187 & 255) / 255.0;
            var175.w = (var187 >>> 24) / 255.0;
        }
        var selection2: HSprite = this.selection;
        selection2.posChanged = true;
        selection2.x = var79;
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.y = var102;
        return;
    };
        this.btnOptions = makeText3;
        if (!pr.Game.ME.isScoring() || pr.Game.ME.scoring == null || pr.Game.ME.scoring.startedWithAssistMode != false) {
            var makeText4: Text = Assets.makeText(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null), null, true, this.botMenu);
            makeText4.set_textAlign(h2d.Align.Center);
            var interactive4: h2d.Interactive = new h2d.Interactive(makeText4.get_textWidth(), makeText4.get_textHeight(), makeText4, null);
            var var64: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText4, inter: interactive4, cb: function() {
        this.root.set_visible(false);
        new AssistMode(this);
    } };
            this.options.push(var64);
            interactive4.onClick = function(var1: hxd.Event) {
        if (this.locked) {
            return;
        }
        if (!this.locked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        }
    };
            interactive4.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var119: Null<Float>;
        var var127: Int;
        var var175: h3d.Vector;
        var var177: Null<Float>;
        var var187: Int;
        if (this.locked) {
            return;
        }
        var var6: Int = this.options.indexOf(var64, null);
        var options2: Array<Dynamic> = this.options;
        if (var6 == options2.length) {
            var6 = 0;
        }
        if (var6 < 0) {
            var6 = this.options.length - 1;
        }
        if (this.curOptionId != var6) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var6;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var119 = 1.0;
                if (var119 == null) {
                    var119 = 1.0;
                }
                var127 = Std.int(cast(var119, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var127 >> 16 & 255) / 255.0;
                selectionColor.y = (var127 >> 8 & 255) / 255.0;
                selectionColor.z = (var127 & 255) / 255.0;
                selectionColor.w = (var127 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var175 = this.selection.color;
                var177 = 1.0;
                if (var177 == null) {
                    var177 = 1.0;
                }
                var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
                var175.x = (var187 >> 16 & 255) / 255.0;
                var175.y = (var187 >> 8 & 255) / 255.0;
                var175.z = (var187 & 255) / 255.0;
                var175.w = (var187 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var175 = this.selection.color;
            var177 = 1.0;
            if (var177 == null) {
                var177 = 1.0;
            }
            var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
            var175.x = (var187 >> 16 & 255) / 255.0;
            var175.y = (var187 >> 8 & 255) / 255.0;
            var175.z = (var187 & 255) / 255.0;
            var175.w = (var187 >>> 24) / 255.0;
        }
        var selection2: HSprite = this.selection;
        selection2.posChanged = true;
        selection2.x = var79;
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.y = var102;
        return;
    };
            this.btnAssist = makeText4;
            if (Main.ME.options.assistMode.enabled) {
                this.btnAssist.set_textColor(10060031);
            }
        }
        var makeText6: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Recommencer", null), null, true, this.botMenu);
        makeText6.set_textAlign(h2d.Align.Center);
        var interactive6: h2d.Interactive = new h2d.Interactive(makeText6.get_textWidth(), makeText6.get_textHeight(), makeText6, null);
        var var467: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText6, inter: interactive6, cb: function() {
        var isScoring: Bool = pr.Game.ME != null && pr.Game.ME.isScoring();
        var confirmText: String = GetText.inlineL113(Lang.t, "Abandonner la partie en cours ?", null);
        if (!isScoring) {
            confirmText = (confirmText : LocaleString).add((Lang.t.untranslated("\n\n") : LocaleString).add(GetText.inlineL113(Lang.t, "(La progression auprès du Collecteur et les Runes seront conservés)", null)));
        }
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/ui/menu_start.wav", hxd.res.Sound) : hxd.res.Sound);
        new Confirmation(this, confirmText, () -> {
        var cd2: LaunchMode;
        if (isScoring) {
            var ef: Int = 0 | 2;
            tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37781);
        }
        this.destroyed = true;
        Audio.ME.stopMusic(0.3);
        Main.ME.writeSave();
        var var33: Main = Main.ME;
        if (isScoring) {
            cd2 = LaunchMode.NewScoringGame;
        } else {
            cd2 = LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode);
        }
        var33.launchGame(cd2, null, null);
        return;
        }, () -> this.locked = false, null, null, loadCache2);
        this.locked = true;
    } };
        this.options.push(var467);
        interactive6.onClick = function(var1: hxd.Event) {
        if (this.locked) {
            return;
        }
        if (!this.locked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        }
    };
        interactive6.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var119: Null<Float>;
        var var127: Int;
        var var175: h3d.Vector;
        var var177: Null<Float>;
        var var187: Int;
        if (this.locked) {
            return;
        }
        var var6: Int = this.options.indexOf(var467, null);
        var options2: Array<Dynamic> = this.options;
        if (var6 == options2.length) {
            var6 = 0;
        }
        if (var6 < 0) {
            var6 = this.options.length - 1;
        }
        if (this.curOptionId != var6) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var6;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var119 = 1.0;
                if (var119 == null) {
                    var119 = 1.0;
                }
                var127 = Std.int(cast(var119, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var127 >> 16 & 255) / 255.0;
                selectionColor.y = (var127 >> 8 & 255) / 255.0;
                selectionColor.z = (var127 & 255) / 255.0;
                selectionColor.w = (var127 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var175 = this.selection.color;
                var177 = 1.0;
                if (var177 == null) {
                    var177 = 1.0;
                }
                var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
                var175.x = (var187 >> 16 & 255) / 255.0;
                var175.y = (var187 >> 8 & 255) / 255.0;
                var175.z = (var187 & 255) / 255.0;
                var175.w = (var187 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var175 = this.selection.color;
            var177 = 1.0;
            if (var177 == null) {
                var177 = 1.0;
            }
            var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
            var175.x = (var187 >> 16 & 255) / 255.0;
            var175.y = (var187 >> 8 & 255) / 255.0;
            var175.z = (var187 & 255) / 255.0;
            var175.w = (var187 >>> 24) / 255.0;
        }
        var selection2: HSprite = this.selection;
        selection2.posChanged = true;
        selection2.x = var79;
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.y = var102;
        return;
    };
        this.btnRetry = makeText6;
        var makeText7: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Quitter", null), null, true, this.botMenu);
        makeText7.set_textAlign(h2d.Align.Center);
        var interactive5: h2d.Interactive = new h2d.Interactive(makeText7.get_textWidth(), makeText7.get_textHeight(), makeText7, null);
        var var69: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText7, inter: interactive5, cb: function() {
        new Confirmation(this, GetText.inlineL113(Lang.t, "Voulez vous retourner à l'écran titre ?", null), function() {
        Main.ME.writeSave();
        if (pr.Game.ME.isScoring()) {
            var ef: Int = 0 | 2;
            tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37787);
        }
        this.destroyed = true;
        Main.ME.transition(null, () -> new TitleScreen(null), true, null, null);
        }, () -> this.locked = false, null, null, null);
        this.locked = true;
    } };
        this.options.push(var69);
        interactive5.onClick = function(var1: hxd.Event) {
        if (this.locked) {
            return;
        }
        if (!this.locked) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        }
    };
        interactive5.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var119: Null<Float>;
        var var127: Int;
        var var175: h3d.Vector;
        var var177: Null<Float>;
        var var187: Int;
        if (this.locked) {
            return;
        }
        var var6: Int = this.options.indexOf(var69, null);
        var options2: Array<Dynamic> = this.options;
        if (var6 == options2.length) {
            var6 = 0;
        }
        if (var6 < 0) {
            var6 = this.options.length - 1;
        }
        if (this.curOptionId != var6) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var6;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var119 = 1.0;
                if (var119 == null) {
                    var119 = 1.0;
                }
                var127 = Std.int(cast(var119, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var127 >> 16 & 255) / 255.0;
                selectionColor.y = (var127 >> 8 & 255) / 255.0;
                selectionColor.z = (var127 & 255) / 255.0;
                selectionColor.w = (var127 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var175 = this.selection.color;
                var177 = 1.0;
                if (var177 == null) {
                    var177 = 1.0;
                }
                var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
                var175.x = (var187 >> 16 & 255) / 255.0;
                var175.y = (var187 >> 8 & 255) / 255.0;
                var175.z = (var187 & 255) / 255.0;
                var175.w = (var187 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var175 = this.selection.color;
            var177 = 1.0;
            if (var177 == null) {
                var177 = 1.0;
            }
            var187 = Std.int(cast(var177, Float) * 255.0) << 24 | 16777215;
            var175.x = (var187 >> 16 & 255) / 255.0;
            var175.y = (var187 >> 8 & 255) / 255.0;
            var175.z = (var187 & 255) / 255.0;
            var175.w = (var187 >>> 24) / 255.0;
        }
        var selection2: HSprite = this.selection;
        selection2.posChanged = true;
        selection2.x = var79;
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.y = var102;
        return;
    };
        this.btnQuit = makeText7;
        var var493: Null<Int> = 0;
        var var74: Null<Float> = 0.5;
        var var75: Null<Float> = 0.5;
        if (var75 == null) {
            var75 = 0.0;
        }
        if (var74 == null) {
            var74 = 0.0;
        }
        if (var493 == null) {
            var493 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "selectMid", var493, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var74, Float);
        pivot2.centerFactorY = cast(var75, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.selection = hSprite;
        this.root.addChildAt(this.selection, 1);
        this.flowMiddleWea = new h2d.Flow(null);
        this.flowMiddleWea.set_isVertical(true);
        this.flowMiddleWea.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.root.addChildAt(this.flowMiddleWea, 2);
        var var518: Null<Int> = 0;
        var var520: Null<Float> = cast 0;
        var var522: Null<Float> = cast 0;
        var flowMiddleWea2: h2d.Flow = this.flowMiddleWea;
        if (var522 == null) {
            var522 = 0.0;
        }
        if (var520 == null) {
            var520 = 0.0;
        }
        if (var518 == null) {
            var518 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrow", var518, null);
        if (flowMiddleWea2 != null) {
            flowMiddleWea2.addChild(hSprite4);
        }
        var pivot3: SpritePivot = hSprite4.pivot;
        pivot3.centerFactorX = cast(var520, Float);
        pivot3.centerFactorY = cast(var522, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite4.smooth = zzSmooth1;
        }
        this.arrowTopWea = hSprite4;
        this.ciSwapWea = ControlIcon.action(20, cast 0, cast 0, this.flowMiddleWea);
        this.ciSwapWea.onSync = this.onResize;
        var var547: Null<Int> = 0;
        var var549: Null<Float> = cast 0;
        var var551: Null<Float> = cast 0;
        var flowMiddleWea3: h2d.Flow = this.flowMiddleWea;
        if (var551 == null) {
            var551 = 0.0;
        }
        if (var549 == null) {
            var549 = 0.0;
        }
        if (var547 == null) {
            var547 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "arrowReverse", var547, null);
        if (flowMiddleWea3 != null) {
            flowMiddleWea3.addChild(hSprite5);
        }
        var pivot4: SpritePivot = hSprite5.pivot;
        pivot4.centerFactorX = cast(var549, Float);
        pivot4.centerFactorY = cast(var551, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite5.smooth = zzSmooth2;
        }
        this.arrowBotWea = hSprite5;
        this.flowMiddleSki = new h2d.Flow(null);
        this.flowMiddleSki.set_isVertical(true);
        this.flowMiddleSki.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.root.addChildAt(this.flowMiddleSki, 2);
        var var576: Null<Int> = 0;
        var var578: Null<Float> = cast 0;
        var var94: Null<Float> = cast 0;
        var flowMiddleSki2: h2d.Flow = this.flowMiddleSki;
        if (var94 == null) {
            var94 = 0.0;
        }
        if (var578 == null) {
            var578 = 0.0;
        }
        if (var576 == null) {
            var576 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrow", var576, null);
        if (flowMiddleSki2 != null) {
            flowMiddleSki2.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(var578, Float);
        pivot5.centerFactorY = cast(var94, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.arrowTopSki = hSprite2;
        this.ciSwapSki = ControlIcon.action(21, cast 0, cast 0, this.flowMiddleSki);
        this.ciSwapSki.onSync = this.onResize;
        var var601: Null<Int> = 0;
        var var603: Null<Float> = cast 0;
        var var605: Null<Float> = cast 0;
        var flowMiddleSki3: h2d.Flow = this.flowMiddleSki;
        if (var605 == null) {
            var605 = 0.0;
        }
        if (var603 == null) {
            var603 = 0.0;
        }
        if (var601 == null) {
            var601 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowReverse", var601, null);
        if (flowMiddleSki3 != null) {
            flowMiddleSki3.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(var603, Float);
        pivot6.centerFactorY = cast(var605, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite3.smooth = zzSmooth4;
        }
        this.arrowBotSki = hSprite3;
        this.iiWLeft = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        this.iiWRight = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        this.iiSLeft = pr.Game.ME.hero.inventory.getActiveOn(1);
        this.iiSRight = pr.Game.ME.hero.inventory.getActiveOn(0);
        this.weaLeft = new NewItemDesc(this, this.iiWLeft, -1.0, null);
        this.root.addChildAt(this.weaLeft, 2);
        this.weaRight = new NewItemDesc(this, this.iiWRight, -1.0, null);
        this.root.addChildAt(this.weaRight, 2);
        this.skillLeft = new NewItemDesc(this, this.iiSLeft, -1.0, null);
        this.root.addChildAt(this.skillLeft, 2);
        this.skillRight = new NewItemDesc(this, this.iiSRight, -1.0, null);
        this.root.addChildAt(this.skillRight, 2);
        this.amulet = new NewItemDesc(this, pr.Game.ME.hero.inventory.getTalisman(), -1.0, null);
        this.root.addChildAt(this.amulet, 2);
        this.hasBackpack = pr.Game.ME.hero.inventory.hasBackpackSlot();
        if (this.hasBackpack) {
            this.backpackBox = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
            this.backpackBox.alpha = 0.2;
            this.root.addChildAt(this.backpackBox, 1);
            this.backpackFlow = new h2d.Flow(null);
            this.backpackFlow.set_verticalAlign(h2d.FlowAlign.Top);
            this.root.addChildAt(this.backpackFlow, 2);
            this.skillBackpack = new Skill(null, this.backpackFlow);
            var item: tool.InventItem = pr.Game.ME.hero.inventory.getBackpackWeapon();
            if (pr.Game.ME.hero.inventory.hasWeaponInBackpack()) {
                this.skillBackpack.useItem(item);
            }
            var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack", 0, (null : libs.heaps.slib.TileFlipMode));
            backpackTile.dx = -Std.int(0.5 * backpackTile.width);
            backpackTile.dy = -Std.int(0.5 * backpackTile.height);
            this.skillBackpack.setCustomIcon(backpackTile);
            this.backpackTextFlow = new h2d.Flow(this.backpackFlow);
            this.backpackTextFlow.set_isVertical(true);
            this.backpackTextFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
            this.backpackTextFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
            this.backpackTextFlow.set_borderHeight(Std.int(this.get_pixelScale() * 5.0));
            this.backpackName = new Text(this.backpackTextFlow, true, null);
            var mainTier: String = null;
            if (item != null) {
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var itemKind: tool.InventItemKind;
                    itemKind = item.kind;
                    switch (itemKind) {
                        case Weapon(var778):
                            var124 = var778;
                            var123 = var778;
                        case Active(var779):
                            var124 = var779;
                            var123 = var779;
                        case Talisman(var780):
                            var124 = var780;
                            var123 = var780;
                        case BagItem(var781):
                            var124 = var781;
                            var123 = var781;
                        case __D_Passive:
                            var123 = null;
                        case Consumable(var783):
                            var124 = var783;
                            var123 = var783;
                        case PreciousLoot(var784):
                            var124 = var784;
                            var123 = var784;
                        case Meta(var785):
                            var124 = var785;
                            var123 = var785;
                        case Perk(var786):
                            var124 = var786;
                            var123 = var786;
                        case Skin(var787):
                            var124 = var787;
                            var123 = var787;
                        case Head(var788):
                            var124 = var788;
                            var123 = var788;
                        case Aspect(var789):
                            var124 = var789;
                            var123 = var789;
                        case BossRushStatueUnlock(var790):
                            var124 = var790;
                            var123 = var790;
                    }
                    item._itemData = dataItem.byId.get(var123);
                }
                isAffectedByTier2 = item.isAffectedByTier(hero2, item._itemData.tier1);
                if (isAffectedByTier2) {
                    if (item._itemData == null) {
                        dataItem2 = Data.item;
                        itemKind2 = item.kind;
                        switch (itemKind2) {
                            case Weapon(var801):
                                var124 = var801;
                                var123 = var801;
                            case Active(var802):
                                var124 = var802;
                                var123 = var802;
                            case Talisman(var803):
                                var124 = var803;
                                var123 = var803;
                            case BagItem(var804):
                                var124 = var804;
                                var123 = var804;
                            case __D_Passive:
                                var123 = null;
                            case Consumable(var806):
                                var124 = var806;
                                var123 = var806;
                            case PreciousLoot(var807):
                                var124 = var807;
                                var123 = var807;
                            case Meta(var808):
                                var124 = var808;
                                var123 = var808;
                            case Perk(var809):
                                var124 = var809;
                                var123 = var809;
                            case Skin(var810):
                                var124 = var810;
                                var123 = var810;
                            case Head(var811):
                                var124 = var811;
                                var123 = var811;
                            case Aspect(var812):
                                var124 = var812;
                                var123 = var812;
                            case BossRushStatueUnlock(var813):
                                var124 = var813;
                                var123 = var813;
                        }
                        item._itemData = dataItem2.byId.get(var123);
                    }
                    mainTier = item._itemData.tier1;
                } else {
                    if (item._itemData == null) {
                        dataItem3 = Data.item;
                        itemKind3 = item.kind;
                        switch (itemKind3) {
                            case Weapon(var824):
                                var124 = var824;
                                var123 = var824;
                            case Active(var825):
                                var124 = var825;
                                var123 = var825;
                            case Talisman(var826):
                                var124 = var826;
                                var123 = var826;
                            case BagItem(var827):
                                var124 = var827;
                                var123 = var827;
                            case __D_Passive:
                                var123 = null;
                            case Consumable(var829):
                                var124 = var829;
                                var123 = var829;
                            case PreciousLoot(var830):
                                var124 = var830;
                                var123 = var830;
                            case Meta(var831):
                                var124 = var831;
                                var123 = var831;
                            case Perk(var832):
                                var124 = var832;
                                var123 = var832;
                            case Skin(var833):
                                var124 = var833;
                                var123 = var833;
                            case Head(var834):
                                var124 = var834;
                                var123 = var834;
                            case Aspect(var835):
                                var124 = var835;
                                var123 = var835;
                            case BossRushStatueUnlock(var836):
                                var124 = var836;
                                var123 = var836;
                        }
                        item._itemData = dataItem3.byId.get(var123);
                    }
                    mainTier = item._itemData.tier2;
                }
            }
            var backpackName2: Text = this.backpackName;
            if (item != null) {
                if (item.hasAffix("Legendary")) {
                    langT = Lang.t;
                    itemKind4 = item.kind;
                    switch (itemKind4) {
                        case Weapon(_):
                            onlyName = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var854 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var854 = "";
                            }
                            var124 = (onlyName : LocaleString).add(var854);
                        case Active(_):
                            onlyName2 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var862 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var862 = "";
                            }
                            var124 = (onlyName2 : LocaleString).add(var862);
                        case Talisman(_):
                            onlyName3 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var871 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var871 = "";
                            }
                            var124 = (onlyName3 : LocaleString).add(var871);
                        case BagItem(_):
                            onlyName4 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var880 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var880 = "";
                            }
                            var124 = (onlyName4 : LocaleString).add(var880);
                        case __D_Passive:
                            var124 = "";
                        case Consumable(_):
                            onlyName5 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var890 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var890 = "";
                            }
                            var124 = (onlyName5 : LocaleString).add(var890);
                        case PreciousLoot(_):
                            onlyName6 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var899 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var899 = "";
                            }
                            var124 = (onlyName6 : LocaleString).add(var899);
                        case Meta(_):
                            onlyName7 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var908 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var908 = "";
                            }
                            var124 = (onlyName7 : LocaleString).add(var908);
                        case Perk(_):
                            onlyName8 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var917 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var917 = "";
                            }
                            var124 = (onlyName8 : LocaleString).add(var917);
                        case Skin(_):
                            onlyName9 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var926 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var926 = "";
                            }
                            var124 = (onlyName9 : LocaleString).add(var926);
                        case Head(_):
                            onlyName10 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var935 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var935 = "";
                            }
                            var124 = (onlyName10 : LocaleString).add(var935);
                        case Aspect(_):
                            onlyName11 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var944 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var944 = "";
                            }
                            var124 = (onlyName11 : LocaleString).add(var944);
                        case BossRushStatueUnlock(_):
                            onlyName12 = item.getOnlyName(false);
                            if (item.hasLevels()) {
                                var953 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var953 = "";
                            }
                            var124 = (onlyName12 : LocaleString).add(var953);
                    }
                    var844 = langT.untranslated("{" + var124 + "@LE}");
                } else {
                    if (item.hasAffix("Colorless")) {
                        langT2 = Lang.t;
                        itemKind5 = item.kind;
                        switch (itemKind5) {
                            case Weapon(_):
                                onlyName13 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var972 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var972 = "";
                                }
                                var127 = (onlyName13 : LocaleString).add(var972);
                            case Active(_):
                                onlyName14 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var980 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var980 = "";
                                }
                                var127 = (onlyName14 : LocaleString).add(var980);
                            case Talisman(_):
                                onlyName15 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var989 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var989 = "";
                                }
                                var127 = (onlyName15 : LocaleString).add(var989);
                            case BagItem(_):
                                onlyName16 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var998 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var998 = "";
                                }
                                var127 = (onlyName16 : LocaleString).add(var998);
                            case __D_Passive:
                                var127 = "";
                            case Consumable(_):
                                onlyName17 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1008 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1008 = "";
                                }
                                var127 = (onlyName17 : LocaleString).add(var1008);
                            case PreciousLoot(_):
                                onlyName18 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1017 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1017 = "";
                                }
                                var127 = (onlyName18 : LocaleString).add(var1017);
                            case Meta(_):
                                onlyName19 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1026 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1026 = "";
                                }
                                var127 = (onlyName19 : LocaleString).add(var1026);
                            case Perk(_):
                                onlyName20 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1035 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1035 = "";
                                }
                                var127 = (onlyName20 : LocaleString).add(var1035);
                            case Skin(_):
                                onlyName21 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1044 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1044 = "";
                                }
                                var127 = (onlyName21 : LocaleString).add(var1044);
                            case Head(_):
                                onlyName22 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1053 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1053 = "";
                                }
                                var127 = (onlyName22 : LocaleString).add(var1053);
                            case Aspect(_):
                                onlyName23 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1062 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1062 = "";
                                }
                                var127 = (onlyName23 : LocaleString).add(var1062);
                            case BossRushStatueUnlock(_):
                                onlyName24 = item.getOnlyName(false);
                                if (item.hasLevels()) {
                                    var1071 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1071 = "";
                                }
                                var127 = (onlyName24 : LocaleString).add(var1071);
                        }
                        var844 = langT2.untranslated("{" + var127 + "@CL}");
                    } else {
                        if (mainTier == null) {
                            if (item._itemData == null) {
                                dataItem4 = Data.item;
                                itemKind6 = item.kind;
                                switch (itemKind6) {
                                    case Weapon(var1084):
                                        var127 = var1084;
                                        var124 = var1084;
                                    case Active(var1085):
                                        var127 = var1085;
                                        var124 = var1085;
                                    case Talisman(var1086):
                                        var127 = var1086;
                                        var124 = var1086;
                                    case BagItem(var1087):
                                        var127 = var1087;
                                        var124 = var1087;
                                    case __D_Passive:
                                        var124 = null;
                                    case Consumable(var1089):
                                        var127 = var1089;
                                        var124 = var1089;
                                    case PreciousLoot(var1090):
                                        var127 = var1090;
                                        var124 = var1090;
                                    case Meta(var1091):
                                        var127 = var1091;
                                        var124 = var1091;
                                    case Perk(var1092):
                                        var127 = var1092;
                                        var124 = var1092;
                                    case Skin(var1093):
                                        var127 = var1093;
                                        var124 = var1093;
                                    case Head(var1094):
                                        var127 = var1094;
                                        var124 = var1094;
                                    case Aspect(var1095):
                                        var127 = var1095;
                                        var124 = var1095;
                                    case BossRushStatueUnlock(var1096):
                                        var127 = var1096;
                                        var124 = var1096;
                                }
                                item._itemData = dataItem4.byId.get(var124);
                            }
                            var155 = item._itemData.tier1 != null;
                        } else {
                            var155 = false;
                        }
                        if (var155) {
                            if (item._itemData == null) {
                                dataItem5 = Data.item;
                                itemKind7 = item.kind;
                                switch (itemKind7) {
                                    case Weapon(var1107):
                                        var127 = var1107;
                                        var124 = var1107;
                                    case Active(var1108):
                                        var127 = var1108;
                                        var124 = var1108;
                                    case Talisman(var1109):
                                        var127 = var1109;
                                        var124 = var1109;
                                    case BagItem(var1110):
                                        var127 = var1110;
                                        var124 = var1110;
                                    case __D_Passive:
                                        var124 = null;
                                    case Consumable(var1112):
                                        var127 = var1112;
                                        var124 = var1112;
                                    case PreciousLoot(var1113):
                                        var127 = var1113;
                                        var124 = var1113;
                                    case Meta(var1114):
                                        var127 = var1114;
                                        var124 = var1114;
                                    case Perk(var1115):
                                        var127 = var1115;
                                        var124 = var1115;
                                    case Skin(var1116):
                                        var127 = var1116;
                                        var124 = var1116;
                                    case Head(var1117):
                                        var127 = var1117;
                                        var124 = var1117;
                                    case Aspect(var1118):
                                        var127 = var1118;
                                        var124 = var1118;
                                    case BossRushStatueUnlock(var1119):
                                        var127 = var1119;
                                        var124 = var1119;
                                }
                                item._itemData = dataItem5.byId.get(var124);
                            }
                            tier12 = item._itemData.tier1;
                            if (item.hasAffix("Legendary")) {
                                langT3 = Lang.t;
                                itemKind8 = item.kind;
                                switch (itemKind8) {
                                    case Weapon(_):
                                        onlyName25 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1136 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1136 = "";
                                        }
                                        var128 = (onlyName25 : LocaleString).add(var1136);
                                    case Active(_):
                                        onlyName26 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1144 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1144 = "";
                                        }
                                        var128 = (onlyName26 : LocaleString).add(var1144);
                                    case Talisman(_):
                                        onlyName27 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1153 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1153 = "";
                                        }
                                        var128 = (onlyName27 : LocaleString).add(var1153);
                                    case BagItem(_):
                                        onlyName28 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1162 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1162 = "";
                                        }
                                        var128 = (onlyName28 : LocaleString).add(var1162);
                                    case __D_Passive:
                                        var128 = "";
                                    case Consumable(_):
                                        onlyName29 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1172 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1172 = "";
                                        }
                                        var128 = (onlyName29 : LocaleString).add(var1172);
                                    case PreciousLoot(_):
                                        onlyName30 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1181 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1181 = "";
                                        }
                                        var128 = (onlyName30 : LocaleString).add(var1181);
                                    case Meta(_):
                                        onlyName31 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1190 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1190 = "";
                                        }
                                        var128 = (onlyName31 : LocaleString).add(var1190);
                                    case Perk(_):
                                        onlyName32 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1199 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1199 = "";
                                        }
                                        var128 = (onlyName32 : LocaleString).add(var1199);
                                    case Skin(_):
                                        onlyName33 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1208 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1208 = "";
                                        }
                                        var128 = (onlyName33 : LocaleString).add(var1208);
                                    case Head(_):
                                        onlyName34 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1217 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1217 = "";
                                        }
                                        var128 = (onlyName34 : LocaleString).add(var1217);
                                    case Aspect(_):
                                        onlyName35 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1226 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1226 = "";
                                        }
                                        var128 = (onlyName35 : LocaleString).add(var1226);
                                    case BossRushStatueUnlock(_):
                                        onlyName36 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1235 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1235 = "";
                                        }
                                        var128 = (onlyName36 : LocaleString).add(var1235);
                                }
                                var844 = langT3.untranslated("{" + var128 + "@LE}");
                            } else {
                                if (item.hasAffix("Colorless")) {
                                    langT4 = Lang.t;
                                    itemKind9 = item.kind;
                                    switch (itemKind9) {
                                        case Weapon(_):
                                            onlyName37 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1254 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1254 = "";
                                            }
                                            var128 = (onlyName37 : LocaleString).add(var1254);
                                        case Active(_):
                                            onlyName38 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1263 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1263 = "";
                                            }
                                            var128 = (onlyName38 : LocaleString).add(var1263);
                                        case Talisman(_):
                                            onlyName39 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1272 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1272 = "";
                                            }
                                            var128 = (onlyName39 : LocaleString).add(var1272);
                                        case BagItem(_):
                                            onlyName40 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1281 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1281 = "";
                                            }
                                            var128 = (onlyName40 : LocaleString).add(var1281);
                                        case __D_Passive:
                                            var128 = "";
                                        case Consumable(_):
                                            onlyName41 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1291 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1291 = "";
                                            }
                                            var128 = (onlyName41 : LocaleString).add(var1291);
                                        case PreciousLoot(_):
                                            onlyName42 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1300 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1300 = "";
                                            }
                                            var128 = (onlyName42 : LocaleString).add(var1300);
                                        case Meta(_):
                                            onlyName43 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1309 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1309 = "";
                                            }
                                            var128 = (onlyName43 : LocaleString).add(var1309);
                                        case Perk(_):
                                            onlyName44 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1318 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1318 = "";
                                            }
                                            var128 = (onlyName44 : LocaleString).add(var1318);
                                        case Skin(_):
                                            onlyName45 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1327 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1327 = "";
                                            }
                                            var128 = (onlyName45 : LocaleString).add(var1327);
                                        case Head(_):
                                            onlyName46 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1336 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1336 = "";
                                            }
                                            var128 = (onlyName46 : LocaleString).add(var1336);
                                        case Aspect(_):
                                            onlyName47 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1345 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1345 = "";
                                            }
                                            var128 = (onlyName47 : LocaleString).add(var1345);
                                        case BossRushStatueUnlock(_):
                                            onlyName48 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var1354 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1354 = "";
                                            }
                                            var128 = (onlyName48 : LocaleString).add(var1354);
                                    }
                                    var844 = langT4.untranslated("{" + var128 + "@CL}");
                                } else {
                                    if (tier12 == null) {
                                        if (item._itemData == null) {
                                            dataItem6 = Data.item;
                                            itemKind10 = item.kind;
                                            switch (itemKind10) {
                                                case Weapon(var1367):
                                                    var128 = var1367;
                                                    var127 = var1367;
                                                case Active(var1368):
                                                    var128 = var1368;
                                                    var127 = var1368;
                                                case Talisman(var1369):
                                                    var128 = var1369;
                                                    var127 = var1369;
                                                case BagItem(var1370):
                                                    var128 = var1370;
                                                    var127 = var1370;
                                                case __D_Passive:
                                                    var127 = null;
                                                case Consumable(var1372):
                                                    var128 = var1372;
                                                    var127 = var1372;
                                                case PreciousLoot(var1373):
                                                    var128 = var1373;
                                                    var127 = var1373;
                                                case Meta(var1374):
                                                    var128 = var1374;
                                                    var127 = var1374;
                                                case Perk(var1375):
                                                    var128 = var1375;
                                                    var127 = var1375;
                                                case Skin(var1376):
                                                    var128 = var1376;
                                                    var127 = var1376;
                                                case Head(var1377):
                                                    var128 = var1377;
                                                    var127 = var1377;
                                                case Aspect(var1378):
                                                    var128 = var1378;
                                                    var127 = var1378;
                                                case BossRushStatueUnlock(var1379):
                                                    var128 = var1379;
                                                    var127 = var1379;
                                            }
                                            item._itemData = dataItem6.byId.get(var127);
                                        }
                                        var182 = item._itemData.tier1 != null;
                                    } else {
                                        var182 = false;
                                    }
                                    if (var182) {
                                        if (item._itemData == null) {
                                            dataItem7 = Data.item;
                                            itemKind11 = item.kind;
                                            switch (itemKind11) {
                                                case Weapon(enumParam2423):
                                                    var127 = enumParam2423;
                                                case Active(enumParam2424):
                                                    var127 = enumParam2424;
                                                case Talisman(enumParam2425):
                                                    var127 = enumParam2425;
                                                case BagItem(enumParam2426):
                                                    var127 = enumParam2426;
                                                case __D_Passive:
                                                    var127 = null;
                                                case Consumable(enumParam2427):
                                                    var127 = enumParam2427;
                                                case PreciousLoot(enumParam2428):
                                                    var127 = enumParam2428;
                                                case Meta(enumParam2429):
                                                    var127 = enumParam2429;
                                                case Perk(enumParam2430):
                                                    var127 = enumParam2430;
                                                case Skin(enumParam2431):
                                                    var127 = enumParam2431;
                                                case Head(enumParam2432):
                                                    var127 = enumParam2432;
                                                case Aspect(enumParam2433):
                                                    var127 = enumParam2433;
                                                case BossRushStatueUnlock(enumParam2434):
                                                    var127 = enumParam2434;
                                            }
                                            item._itemData = dataItem7.byId.get(var127);
                                        }
                                        var844 = item.getHtmlName(item._itemData.tier1);
                                    } else {
                                        if (tier12 == "Brutality") {
                                            langT5 = Lang.t;
                                            itemKind12 = item.kind;
                                            switch (itemKind12) {
                                                case Weapon(_):
                                                    onlyName49 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1421 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1421 = "";
                                                    }
                                                    var128 = (onlyName49 : LocaleString).add(var1421);
                                                case Active(_):
                                                    onlyName50 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1430 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1430 = "";
                                                    }
                                                    var128 = (onlyName50 : LocaleString).add(var1430);
                                                case Talisman(_):
                                                    onlyName51 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1439 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1439 = "";
                                                    }
                                                    var128 = (onlyName51 : LocaleString).add(var1439);
                                                case BagItem(_):
                                                    onlyName52 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1448 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1448 = "";
                                                    }
                                                    var128 = (onlyName52 : LocaleString).add(var1448);
                                                case __D_Passive:
                                                    var128 = "";
                                                case Consumable(_):
                                                    onlyName53 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1458 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1458 = "";
                                                    }
                                                    var128 = (onlyName53 : LocaleString).add(var1458);
                                                case PreciousLoot(_):
                                                    onlyName54 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1467 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1467 = "";
                                                    }
                                                    var128 = (onlyName54 : LocaleString).add(var1467);
                                                case Meta(_):
                                                    onlyName55 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1476 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1476 = "";
                                                    }
                                                    var128 = (onlyName55 : LocaleString).add(var1476);
                                                case Perk(_):
                                                    onlyName56 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1485 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1485 = "";
                                                    }
                                                    var128 = (onlyName56 : LocaleString).add(var1485);
                                                case Skin(_):
                                                    onlyName57 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1494 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1494 = "";
                                                    }
                                                    var128 = (onlyName57 : LocaleString).add(var1494);
                                                case Head(_):
                                                    onlyName58 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1503 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1503 = "";
                                                    }
                                                    var128 = (onlyName58 : LocaleString).add(var1503);
                                                case Aspect(_):
                                                    onlyName59 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1512 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1512 = "";
                                                    }
                                                    var128 = (onlyName59 : LocaleString).add(var1512);
                                                case BossRushStatueUnlock(_):
                                                    onlyName60 = item.getOnlyName(false);
                                                    if (item.hasLevels()) {
                                                        var1521 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1521 = "";
                                                    }
                                                    var128 = (onlyName60 : LocaleString).add(var1521);
                                            }
                                            var844 = langT5.untranslated("{" + var128 + "@BR}");
                                        } else {
                                            if (tier12 == "Tactic") {
                                                langT6 = Lang.t;
                                                itemKind13 = item.kind;
                                                switch (itemKind13) {
                                                    case Weapon(_):
                                                        onlyName61 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1540 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1540 = "";
                                                        }
                                                        var128 = (onlyName61 : LocaleString).add(var1540);
                                                    case Active(_):
                                                        onlyName62 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1549 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1549 = "";
                                                        }
                                                        var128 = (onlyName62 : LocaleString).add(var1549);
                                                    case Talisman(_):
                                                        onlyName63 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1558 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1558 = "";
                                                        }
                                                        var128 = (onlyName63 : LocaleString).add(var1558);
                                                    case BagItem(_):
                                                        onlyName64 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1567 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1567 = "";
                                                        }
                                                        var128 = (onlyName64 : LocaleString).add(var1567);
                                                    case __D_Passive:
                                                        var128 = "";
                                                    case Consumable(_):
                                                        onlyName65 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1577 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1577 = "";
                                                        }
                                                        var128 = (onlyName65 : LocaleString).add(var1577);
                                                    case PreciousLoot(_):
                                                        onlyName66 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1586 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1586 = "";
                                                        }
                                                        var128 = (onlyName66 : LocaleString).add(var1586);
                                                    case Meta(_):
                                                        onlyName67 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1595 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1595 = "";
                                                        }
                                                        var128 = (onlyName67 : LocaleString).add(var1595);
                                                    case Perk(_):
                                                        onlyName68 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1604 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1604 = "";
                                                        }
                                                        var128 = (onlyName68 : LocaleString).add(var1604);
                                                    case Skin(_):
                                                        onlyName69 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1613 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1613 = "";
                                                        }
                                                        var128 = (onlyName69 : LocaleString).add(var1613);
                                                    case Head(_):
                                                        onlyName70 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1622 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1622 = "";
                                                        }
                                                        var128 = (onlyName70 : LocaleString).add(var1622);
                                                    case Aspect(_):
                                                        onlyName71 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1631 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1631 = "";
                                                        }
                                                        var128 = (onlyName71 : LocaleString).add(var1631);
                                                    case BossRushStatueUnlock(_):
                                                        onlyName72 = item.getOnlyName(false);
                                                        if (item.hasLevels()) {
                                                            var1640 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1640 = "";
                                                        }
                                                        var128 = (onlyName72 : LocaleString).add(var1640);
                                                }
                                                var844 = langT6.untranslated("{" + var128 + "@TA}");
                                            } else {
                                                if (tier12 == "Survival") {
                                                    langT7 = Lang.t;
                                                    itemKind14 = item.kind;
                                                    switch (itemKind14) {
                                                        case Weapon(_):
                                                            onlyName73 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1659 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1659 = "";
                                                            }
                                                            var128 = (onlyName73 : LocaleString).add(var1659);
                                                        case Active(_):
                                                            onlyName74 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1668 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1668 = "";
                                                            }
                                                            var128 = (onlyName74 : LocaleString).add(var1668);
                                                        case Talisman(_):
                                                            onlyName75 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1677 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1677 = "";
                                                            }
                                                            var128 = (onlyName75 : LocaleString).add(var1677);
                                                        case BagItem(_):
                                                            onlyName76 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1686 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1686 = "";
                                                            }
                                                            var128 = (onlyName76 : LocaleString).add(var1686);
                                                        case __D_Passive:
                                                            var128 = "";
                                                        case Consumable(_):
                                                            onlyName77 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1696 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1696 = "";
                                                            }
                                                            var128 = (onlyName77 : LocaleString).add(var1696);
                                                        case PreciousLoot(_):
                                                            onlyName78 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1705 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1705 = "";
                                                            }
                                                            var128 = (onlyName78 : LocaleString).add(var1705);
                                                        case Meta(_):
                                                            onlyName79 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1714 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1714 = "";
                                                            }
                                                            var128 = (onlyName79 : LocaleString).add(var1714);
                                                        case Perk(_):
                                                            onlyName80 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1723 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1723 = "";
                                                            }
                                                            var128 = (onlyName80 : LocaleString).add(var1723);
                                                        case Skin(_):
                                                            onlyName81 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1732 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1732 = "";
                                                            }
                                                            var128 = (onlyName81 : LocaleString).add(var1732);
                                                        case Head(_):
                                                            onlyName82 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1741 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1741 = "";
                                                            }
                                                            var128 = (onlyName82 : LocaleString).add(var1741);
                                                        case Aspect(_):
                                                            onlyName83 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1750 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1750 = "";
                                                            }
                                                            var128 = (onlyName83 : LocaleString).add(var1750);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName84 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1759 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1759 = "";
                                                            }
                                                            var128 = (onlyName84 : LocaleString).add(var1759);
                                                    }
                                                    var844 = langT7.untranslated("{" + var128 + "@SU}");
                                                } else {
                                                    itemKind15 = item.kind;
                                                    switch (itemKind15) {
                                                        case Weapon(_):
                                                            onlyName85 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1775 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1775 = "";
                                                            }
                                                            var844 = (onlyName85 : LocaleString).add(var1775);
                                                        case Active(_):
                                                            onlyName86 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1784 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1784 = "";
                                                            }
                                                            var844 = (onlyName86 : LocaleString).add(var1784);
                                                        case Talisman(_):
                                                            onlyName87 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1793 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1793 = "";
                                                            }
                                                            var844 = (onlyName87 : LocaleString).add(var1793);
                                                        case BagItem(_):
                                                            onlyName88 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1802 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1802 = "";
                                                            }
                                                            var844 = (onlyName88 : LocaleString).add(var1802);
                                                        case __D_Passive:
                                                            var844 = "";
                                                        case Consumable(_):
                                                            onlyName89 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1812 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1812 = "";
                                                            }
                                                            var844 = (onlyName89 : LocaleString).add(var1812);
                                                        case PreciousLoot(_):
                                                            onlyName90 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1821 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1821 = "";
                                                            }
                                                            var844 = (onlyName90 : LocaleString).add(var1821);
                                                        case Meta(_):
                                                            onlyName91 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1830 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1830 = "";
                                                            }
                                                            var844 = (onlyName91 : LocaleString).add(var1830);
                                                        case Perk(_):
                                                            onlyName92 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1839 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1839 = "";
                                                            }
                                                            var844 = (onlyName92 : LocaleString).add(var1839);
                                                        case Skin(_):
                                                            onlyName93 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1848 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1848 = "";
                                                            }
                                                            var844 = (onlyName93 : LocaleString).add(var1848);
                                                        case Head(_):
                                                            onlyName94 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1857 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1857 = "";
                                                            }
                                                            var844 = (onlyName94 : LocaleString).add(var1857);
                                                        case Aspect(_):
                                                            onlyName95 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1866 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1866 = "";
                                                            }
                                                            var844 = (onlyName95 : LocaleString).add(var1866);
                                                        case BossRushStatueUnlock(_):
                                                            onlyName96 = item.getOnlyName(false);
                                                            if (item.hasLevels()) {
                                                                var1875 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1875 = "";
                                                            }
                                                            var844 = (onlyName96 : LocaleString).add(var1875);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (mainTier == "Brutality") {
                                langT8 = Lang.t;
                                itemKind16 = item.kind;
                                switch (itemKind16) {
                                    case Weapon(_):
                                        onlyName97 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1889 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1889 = "";
                                        }
                                        var127 = (onlyName97 : LocaleString).add(var1889);
                                    case Active(_):
                                        onlyName98 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1898 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1898 = "";
                                        }
                                        var127 = (onlyName98 : LocaleString).add(var1898);
                                    case Talisman(_):
                                        onlyName99 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1907 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1907 = "";
                                        }
                                        var127 = (onlyName99 : LocaleString).add(var1907);
                                    case BagItem(_):
                                        onlyName100 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1916 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1916 = "";
                                        }
                                        var127 = (onlyName100 : LocaleString).add(var1916);
                                    case __D_Passive:
                                        var127 = "";
                                    case Consumable(_):
                                        onlyName101 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1926 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1926 = "";
                                        }
                                        var127 = (onlyName101 : LocaleString).add(var1926);
                                    case PreciousLoot(_):
                                        onlyName102 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1935 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1935 = "";
                                        }
                                        var127 = (onlyName102 : LocaleString).add(var1935);
                                    case Meta(_):
                                        onlyName103 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1944 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1944 = "";
                                        }
                                        var127 = (onlyName103 : LocaleString).add(var1944);
                                    case Perk(_):
                                        onlyName104 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1953 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1953 = "";
                                        }
                                        var127 = (onlyName104 : LocaleString).add(var1953);
                                    case Skin(_):
                                        onlyName105 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1962 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1962 = "";
                                        }
                                        var127 = (onlyName105 : LocaleString).add(var1962);
                                    case Head(_):
                                        onlyName106 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1971 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1971 = "";
                                        }
                                        var127 = (onlyName106 : LocaleString).add(var1971);
                                    case Aspect(_):
                                        onlyName107 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1980 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1980 = "";
                                        }
                                        var127 = (onlyName107 : LocaleString).add(var1980);
                                    case BossRushStatueUnlock(_):
                                        onlyName108 = item.getOnlyName(false);
                                        if (item.hasLevels()) {
                                            var1989 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1989 = "";
                                        }
                                        var127 = (onlyName108 : LocaleString).add(var1989);
                                }
                                var844 = langT8.untranslated("{" + var127 + "@BR}");
                            } else {
                                if (mainTier == "Tactic") {
                                    langT9 = Lang.t;
                                    itemKind17 = item.kind;
                                    switch (itemKind17) {
                                        case Weapon(_):
                                            onlyName109 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2008 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2008 = "";
                                            }
                                            var127 = (onlyName109 : LocaleString).add(var2008);
                                        case Active(_):
                                            onlyName110 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2017 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2017 = "";
                                            }
                                            var127 = (onlyName110 : LocaleString).add(var2017);
                                        case Talisman(_):
                                            onlyName111 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2026 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2026 = "";
                                            }
                                            var127 = (onlyName111 : LocaleString).add(var2026);
                                        case BagItem(_):
                                            onlyName112 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2035 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2035 = "";
                                            }
                                            var127 = (onlyName112 : LocaleString).add(var2035);
                                        case __D_Passive:
                                            var127 = "";
                                        case Consumable(_):
                                            onlyName113 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2045 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2045 = "";
                                            }
                                            var127 = (onlyName113 : LocaleString).add(var2045);
                                        case PreciousLoot(_):
                                            onlyName114 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2054 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2054 = "";
                                            }
                                            var127 = (onlyName114 : LocaleString).add(var2054);
                                        case Meta(_):
                                            onlyName115 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2063 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2063 = "";
                                            }
                                            var127 = (onlyName115 : LocaleString).add(var2063);
                                        case Perk(_):
                                            onlyName116 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2072 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2072 = "";
                                            }
                                            var127 = (onlyName116 : LocaleString).add(var2072);
                                        case Skin(_):
                                            onlyName117 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2081 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2081 = "";
                                            }
                                            var127 = (onlyName117 : LocaleString).add(var2081);
                                        case Head(_):
                                            onlyName118 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2090 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2090 = "";
                                            }
                                            var127 = (onlyName118 : LocaleString).add(var2090);
                                        case Aspect(_):
                                            onlyName119 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2099 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2099 = "";
                                            }
                                            var127 = (onlyName119 : LocaleString).add(var2099);
                                        case BossRushStatueUnlock(_):
                                            onlyName120 = item.getOnlyName(false);
                                            if (item.hasLevels()) {
                                                var2108 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2108 = "";
                                            }
                                            var127 = (onlyName120 : LocaleString).add(var2108);
                                    }
                                    var844 = langT9.untranslated("{" + var127 + "@TA}");
                                } else {
                                    if (mainTier == "Survival") {
                                        langT10 = Lang.t;
                                        itemKind18 = item.kind;
                                        switch (itemKind18) {
                                            case Weapon(_):
                                                onlyName121 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2127 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2127 = "";
                                                }
                                                var127 = (onlyName121 : LocaleString).add(var2127);
                                            case Active(_):
                                                onlyName122 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2136 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2136 = "";
                                                }
                                                var127 = (onlyName122 : LocaleString).add(var2136);
                                            case Talisman(_):
                                                onlyName123 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2145 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2145 = "";
                                                }
                                                var127 = (onlyName123 : LocaleString).add(var2145);
                                            case BagItem(_):
                                                onlyName124 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2154 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2154 = "";
                                                }
                                                var127 = (onlyName124 : LocaleString).add(var2154);
                                            case __D_Passive:
                                                var127 = "";
                                            case Consumable(_):
                                                onlyName125 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2164 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2164 = "";
                                                }
                                                var127 = (onlyName125 : LocaleString).add(var2164);
                                            case PreciousLoot(_):
                                                onlyName126 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2173 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2173 = "";
                                                }
                                                var127 = (onlyName126 : LocaleString).add(var2173);
                                            case Meta(_):
                                                onlyName127 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2182 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2182 = "";
                                                }
                                                var127 = (onlyName127 : LocaleString).add(var2182);
                                            case Perk(_):
                                                onlyName128 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2191 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2191 = "";
                                                }
                                                var127 = (onlyName128 : LocaleString).add(var2191);
                                            case Skin(_):
                                                onlyName129 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2200 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2200 = "";
                                                }
                                                var127 = (onlyName129 : LocaleString).add(var2200);
                                            case Head(_):
                                                onlyName130 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2209 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2209 = "";
                                                }
                                                var127 = (onlyName130 : LocaleString).add(var2209);
                                            case Aspect(_):
                                                onlyName131 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2218 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2218 = "";
                                                }
                                                var127 = (onlyName131 : LocaleString).add(var2218);
                                            case BossRushStatueUnlock(_):
                                                onlyName132 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2227 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2227 = "";
                                                }
                                                var127 = (onlyName132 : LocaleString).add(var2227);
                                        }
                                        var844 = langT10.untranslated("{" + var127 + "@SU}");
                                    } else {
                                        itemKind19 = item.kind;
                                        switch (itemKind19) {
                                            case Weapon(_):
                                                onlyName133 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2243 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2243 = "";
                                                }
                                                var844 = (onlyName133 : LocaleString).add(var2243);
                                            case Active(_):
                                                onlyName134 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2252 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2252 = "";
                                                }
                                                var844 = (onlyName134 : LocaleString).add(var2252);
                                            case Talisman(_):
                                                onlyName135 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2261 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2261 = "";
                                                }
                                                var844 = (onlyName135 : LocaleString).add(var2261);
                                            case BagItem(_):
                                                onlyName136 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2270 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2270 = "";
                                                }
                                                var844 = (onlyName136 : LocaleString).add(var2270);
                                            case __D_Passive:
                                                var844 = "";
                                            case Consumable(_):
                                                onlyName137 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2280 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2280 = "";
                                                }
                                                var844 = (onlyName137 : LocaleString).add(var2280);
                                            case PreciousLoot(_):
                                                onlyName138 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2289 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2289 = "";
                                                }
                                                var844 = (onlyName138 : LocaleString).add(var2289);
                                            case Meta(_):
                                                onlyName139 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2298 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2298 = "";
                                                }
                                                var844 = (onlyName139 : LocaleString).add(var2298);
                                            case Perk(_):
                                                onlyName140 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2307 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2307 = "";
                                                }
                                                var844 = (onlyName140 : LocaleString).add(var2307);
                                            case Skin(_):
                                                onlyName141 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2316 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2316 = "";
                                                }
                                                var844 = (onlyName141 : LocaleString).add(var2316);
                                            case Head(_):
                                                onlyName142 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2325 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2325 = "";
                                                }
                                                var844 = (onlyName142 : LocaleString).add(var2325);
                                            case Aspect(_):
                                                onlyName143 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2334 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2334 = "";
                                                }
                                                var844 = (onlyName143 : LocaleString).add(var2334);
                                            case BossRushStatueUnlock(_):
                                                onlyName144 = item.getOnlyName(false);
                                                if (item.hasLevels()) {
                                                    var2343 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2343 = "";
                                                }
                                                var844 = (onlyName144 : LocaleString).add(var2343);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                var844 = GetText.inlineL113(Lang.t, "No item in backpack", null);
            }
            backpackName2.set_text(var844);
            if (pr.Game.ME.hero.inventory.hasWeaponInBackpack()) {
                this.labelBackpackSwap = new ControlLabel([34], GetText.inlineL113(Lang.t, "BACKPACK_SWAP_TEXT", null), null, null, null, null);
                this.backpackTextFlow.addChild(this.labelBackpackSwap);
            }
            this.backpackFlow.onBeforeReflow = function() {
        this.skillBackpack.onResize();
        this.backpackTextFlow.set_needReflow(true);
    };
            this.backpackTextFlow.onBeforeReflow = () -> this.backpackName.onResize();
        }
        this.flowPerks = new h2d.Flow(null);
        this.flowPerks.set_isVertical(true);
        this.flowPerks.set_verticalAlign(h2d.FlowAlign.Middle);
        this.root.addChildAt(this.flowPerks, 2);
        this.reflowPerks();
        this.flowPerks.onBeforeReflow = function() {
        var pL2: HSprite;
        var var40: Float;
        var pL: HSprite;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var24: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var pL3: HSprite;
        var pixelScale: Float;
        var pF: h2d.Flow;
        var var125: Int;
        var pBmp: h2d.Bitmap;
        var arg0PixelScale: Float;
        var pT: Text;
        var flowPerksMaxWidth: Float;
        var bmpTile: h2d.Tile;
        var width2: Int;
        this.reflowPerks();
        for (p in this.perks) {
            if (p.l != null) {
                pL2 = p.l;
                var40 = cast(this.flowPerks.maxWidth, Int) - 6.0 * this.get_pixelScale();
                pL = p.l;
                if (!pL.destroyed && pL.lib != null && pL.groupName != null && pL.frameData != null) {
                    frameData2 = pL.frameData;
                    pL.rawTile.setPosition(frameData2.x, frameData2.y);
                    pL.rawTile.setSize(frameData2.wid, frameData2.hei);
                    realX2 = frameData2.realX;
                    realY2 = frameData2.realY;
                    realWid2 = frameData2.realWid;
                    realHei2 = frameData2.realHei;
                    var24 = new h2d.col.IPoint();
                    if (!pL.pivot.isUndefined && !pL.pivot.usingFactor) {
                        var24.x = -Std.int(pL.pivot.coordX + realX2);
                        var24.y = -Std.int(pL.pivot.coordY + realY2);
                    } else {
                        if (!pL.pivot.isUndefined && pL.pivot.usingFactor) {
                            var24.x = -Std.int(realWid2 * pL.pivot.centerFactorX + realX2);
                            var24.y = -Std.int(realHei2 * pL.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    rawTileWidth = pL.rawTile.width;
                    rawTileHeight = pL.rawTile.height;
                    var24 = new h2d.col.IPoint();
                    if (!pL.pivot.isUndefined && !pL.pivot.usingFactor) {
                        var24.x = -Std.int(pL.pivot.coordX);
                        var24.y = -Std.int(pL.pivot.coordY);
                    } else {
                        if (!pL.pivot.isUndefined && pL.pivot.usingFactor) {
                            var24.x = -Std.int(rawTileWidth * pL.pivot.centerFactorX);
                            var24.y = -Std.int(rawTileHeight * pL.pivot.centerFactorY);
                        }
                    }
                }
                pL.rawTile.dx = var24.x;
                pL.rawTile.dy = var24.y;
                pL2.posChanged = true;
                pL2.scaleX = var40 / pL.rawTile.width;
                pL3 = p.l;
                pixelScale = this.get_pixelScale();
                pL3.posChanged = true;
                pL3.scaleY = pixelScale;
            }
            pF = p.f;
            var125 = Std.int(2.0 * this.get_pixelScale());
            pF.set_paddingLeft(var125);
            pF.set_paddingRight(var125);
            p.f.set_horizontalSpacing(Std.int(2.0 * this.get_pixelScale()));
            pBmp = p.bmp;
            arg0PixelScale = this.get_pixelScale();
            pBmp.posChanged = true;
            pBmp.scaleX = arg0PixelScale;
            pBmp.posChanged = true;
            pBmp.scaleY = arg0PixelScale;
            pT = p.t;
            flowPerksMaxWidth = cast(this.flowPerks.maxWidth, Int);
            bmpTile = p.bmp.tile;
            width2 = bmpTile.width;
            pT.maxWidthWanted = flowPerksMaxWidth - bmpTile.width * p.bmp.scaleX - p.f.horizontalSpacing - (p.f.paddingLeft : Int) * 2;
            pT.onResize();
            p.t.onResize();
            p.f.set_minHeight(Std.int(cast(this.flowPerks.maxHeight, Int) / this.getMaxPerksPerPage()));
            p.f.reflow();
        }
    };
        this.fbPerks = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        this.fbPerks.alpha = 0.2;
        this.root.addChildAt(this.fbPerks, 1);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_character_sheet.wav", hxd.res.Sound) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        this.locked = false;
        this.onResize();
        var tw2: Tweenie = this.tw;
        var var291: (Void -> Dynamic) = () -> this.root.alpha;
        if (var291 == null) {
            var2412 = null;
        } else {
            var2412 = () -> cast(var291(), Float);
        }
        var var292: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
        var293 = var292;
        var _tween: Tween = tw2.create_(var2412, var293, cast 0, 1.0, TType.TBurnIn, 100.0);
    }

    public function reflowPerks(): Void {
        var var48: String = "";
        var mainTier: String;
        var tierIcon: TierIcon;
        var var111: Float;
        var itemKind3: tool.InventItemKind;
        var bmp: Icon;
        var t: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var var55: String = "";
        var t1: String;
        var tt: Text;
        var var171: Main;
        var options2: std.Options;
        this.flowPerks.removeChildren();
        this.perks = ([] : Array<{ var bmp: h2d.Bitmap; var f: h2d.Flow; var l: HSprite; var t: Text; }>);
        var first: Bool = true;
        var perksList: Array<tool.InventItem> = pr.Game.ME.hero.inventory.getItemGroup(12);
        var aspectsList: Array<tool.InventItem> = pr.Game.ME.hero.inventory.getItemGroup(15);
        var allList: Array<tool.InventItem> = cast perksList.concat(aspectsList);
        var var76: Int = this.getMaxPerksPerPage() * (this.perkPage + 1);
        var allListLength: Int = allList.length;
        var maxI: Int;
        if (var76 < allListLength) {
            maxI = var76;
        } else {
            maxI = allListLength;
        }
        var var17: Int = this.getMaxPerksPerPage();
        var17 *= this.perkPage;
        for (i in var17...maxI) {
            var item: tool.InventItem;
            item = allList[i];
            var line: HSprite;
            line = null;
            if (!first) {
                var flowPerks2: h2d.Flow;
                flowPerks2 = this.flowPerks;
                var hSprite: HSprite;
                hSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
                if (flowPerks2 != null) {
                    flowPerks2.addChild(hSprite);
                }
                var pivot2: SpritePivot;
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = 0.0;
                pivot2.centerFactorY = 0.0;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                var zzSmooth5: Null<Bool> = null;
                if (zzSmooth5 != null) {
                    hSprite.smooth = zzSmooth5;
                }
                line = hSprite;
                line.alpha = 0.2;
                this.flowPerks.getProperties(line).horizontalAlign = h2d.FlowAlign.Middle;
            }
            first = false;
            var flow: h2d.Flow;
            flow = new h2d.Flow(this.flowPerks);
            flow.set_verticalAlign(h2d.FlowAlign.Middle);
            var flowIcon: h2d.Flow;
            flowIcon = new h2d.Flow(flow);
            flowIcon.set_isVertical(true);
            flowIcon.set_horizontalAlign(h2d.FlowAlign.Middle);
            if (Main.ME.options.tierIcons) {
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var itemKind: tool.InventItemKind;
                    itemKind = item.kind;
                    switch (itemKind) {
                        case Weapon(enumParam222):
                            var48 = enumParam222;
                        case Active(enumParam223):
                            var48 = enumParam223;
                        case Talisman(enumParam224):
                            var48 = enumParam224;
                        case BagItem(enumParam225):
                            var48 = enumParam225;
                        case __D_Passive:
                            var48 = null;
                        case Consumable(enumParam226):
                            var48 = enumParam226;
                        case PreciousLoot(enumParam227):
                            var48 = enumParam227;
                        case Meta(enumParam228):
                            var48 = enumParam228;
                        case Perk(enumParam229):
                            var48 = enumParam229;
                        case Skin(enumParam230):
                            var48 = enumParam230;
                        case Head(enumParam231):
                            var48 = enumParam231;
                        case Aspect(enumParam232):
                            var48 = enumParam232;
                        case BossRushStatueUnlock(enumParam233):
                            var48 = enumParam233;
                    }
                    item._itemData = dataItem.byId.get(var48);
                }
                mainTier = item._itemData.tier1;
                var48 = mainTier;
                tierIcon = new TierIcon(mainTier, flowIcon);
                var111 = this.get_pixelScale() * 0.6;
                tierIcon.posChanged = true;
                tierIcon.scaleX = var111;
                tierIcon.posChanged = true;
                tierIcon.scaleY = var111;
                flowIcon.set_paddingBottom(Std.int(10.0 * this.get_pixelScale()));
            }
            itemKind3 = item.kind;
            switch (itemKind3) {
                case Weapon(enumParam210):
                    var48 = enumParam210;
                case Active(enumParam211):
                    var48 = enumParam211;
                case Talisman(enumParam212):
                    var48 = enumParam212;
                case BagItem(enumParam213):
                    var48 = enumParam213;
                case __D_Passive:
                    var48 = null;
                case Consumable(enumParam214):
                    var48 = enumParam214;
                case PreciousLoot(enumParam215):
                    var48 = enumParam215;
                case Meta(enumParam216):
                    var48 = enumParam216;
                case Perk(enumParam217):
                    var48 = enumParam217;
                case Skin(enumParam218):
                    var48 = enumParam218;
                case Head(enumParam219):
                    var48 = enumParam219;
                case Aspect(enumParam220):
                    var48 = enumParam220;
                case BossRushStatueUnlock(enumParam221):
                    var48 = enumParam221;
            }
            bmp = Icon.createItemIcon(var48, flowIcon);
            t = "";
            if (Main.ME.options.synergyFeedback) {
                if (item._itemData == null) {
                    dataItem2 = Data.item;
                    itemKind2 = item.kind;
                    switch (itemKind2) {
                        case Weapon(enumParam234):
                            var55 = enumParam234;
                        case Active(enumParam235):
                            var55 = enumParam235;
                        case Talisman(enumParam236):
                            var55 = enumParam236;
                        case BagItem(enumParam237):
                            var55 = enumParam237;
                        case __D_Passive:
                            var55 = null;
                        case Consumable(enumParam238):
                            var55 = enumParam238;
                        case PreciousLoot(enumParam239):
                            var55 = enumParam239;
                        case Meta(enumParam240):
                            var55 = enumParam240;
                        case Perk(enumParam241):
                            var55 = enumParam241;
                        case Skin(enumParam242):
                            var55 = enumParam242;
                        case Head(enumParam243):
                            var55 = enumParam243;
                        case Aspect(enumParam244):
                            var55 = enumParam244;
                        case BossRushStatueUnlock(enumParam245):
                            var55 = enumParam245;
                    }
                    item._itemData = dataItem2.byId.get(var55);
                }
                for (synergy in item._itemData.synergy) {
                    t = t + SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                }
            }
            var55 = item.getGameplayDesc(null);
            t1 = t + var55;
            tt = Assets.makeText(Lang.t.untranslated(t1), null, false, flow);
            var171 = Main.ME;
            options2 = var171.options;
            tt.customScale = var171.options.itemDescTextScale;
            this.perks.push(cast { f: flow, bmp: bmp, t: tt, l: line });
        }
        if (this.getPerkPagesCount() > 1) {
            var clScroll: ControlLabel = new ControlLabel([26, 27], Lang.t.untranslated((this.perkPage + 1) + "/" + this.getPerkPagesCount()), null, null, null, null);
            this.flowPerks.addChild(clScroll);
            this.flowPerks.getProperties(clScroll).horizontalAlign = h2d.FlowAlign.Middle;
        }
    }

    public function getPerkPagesCount(): Int {
        var var22: Float = (pr.Game.ME.hero.inventory.getItemGroup(12).length + pr.Game.ME.hero.inventory.getItemGroup(15).length) / this.getMaxPerksPerPage();
        var var27: Int;
        if (var22 > 0.0) {
            var var25: Int = Std.int(var22 + 0.5);
            var27 = (var25 < var22 ? var25 + 1 : var25);
        } else {
            if (var22 < 0.0) {
                var var31: Int = Std.int(var22 - 0.5);
                var27 = (var31 < var22 ? var31 + 1 : var31);
            } else {
                var27 = 0;
            }
        }
        return var27 < 1 ? 1 : var27;
    }

    public function getMaxPerksPerPage(): Int {
        return Math.floor(3.0 / Main.ME.options.itemDescTextScale);
    }

    public override function onLeavingOptionsMenu(): Void {
        if (this.title != null) {
            this.title.set_text(GetText.inlineL113(Lang.t, "ÉQUIPEMENT", null));
        }
        if (this.btnBack != null) {
            this.btnBack.set_text(GetText.inlineL113(Lang.t, "Retour", null));
        }
        if (this.btnInfos != null) {
            this.btnInfos.set_text(GetText.inlineL113(Lang.t, "Infos", null));
        }
        if (this.btnOptions != null) {
            this.btnOptions.set_text(GetText.inlineL113(Lang.t, "Options", null));
        }
        if (this.btnAssist != null) {
            this.btnAssist.set_text(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null));
        }
        if (this.btnRetry != null) {
            this.btnRetry.set_text(GetText.inlineL113(Lang.t, "Recommencer", null));
        }
        if (this.btnQuit != null) {
            this.btnQuit.set_text(GetText.inlineL113(Lang.t, "Quitter", null));
        }
        this.onResize();
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.5): Void {
        super.blur(sigma, gain);
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.tw1 != null && !this.tw1.done) {
            this.tw1.endWithoutCallbacks();
        }
        if (this.tw2 != null && !this.tw2.done) {
            this.tw2.endWithoutCallbacks();
        }
        this.bg.onResize();
        this.title.onResize();
        var title3: Text = this.title;
        var var113: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var113 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var113 = hxd.Window.getInstance().get_width();
        }
        var title2: Text = this.title;
        var var120: Int = Std.int(var113 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.posChanged = true;
        title3.x = var120;
        var title4: Text = this.title;
        var bg4: BG = this.bg;
        var var16: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(var16) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var16;
        }
        var process2: Process = bg4.process;
        var var130: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var130 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var130 = hxd.Window.getInstance().get_height();
        }
        var title5: Text = this.title;
        var var136: Float = title5.get_textHeight() * title5.scaleY;
        var var144: Float = cast(v02, Float) * 0.01 * var130 - Std.int(var136);
        title4.posChanged = true;
        title4.y = var144 * 0.5;
        this.weaLeft.onResize();
        var var152: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var152 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var152 = hxd.Window.getInstance().get_height();
        }
        var bg5: BG = this.bg;
        var var156: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v07: Null<Float> = (cast Data.gui.byId.get(var156) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + var156;
        }
        var process6: Process = bg5.process;
        var var170: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var170 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var170 = hxd.Window.getInstance().get_height();
        }
        var var173: String = (bg5.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v03: Null<Float> = (cast Data.gui.byId.get(var173) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + var173;
        }
        var process3: Process = bg5.process;
        var var180: Float = var152;
        var var185: Float = cast(v07, Float) * 0.01 * var170;
        var var187: Float = cast(v03, Float) * 0.01;
        var var191: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var191 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var191 = hxd.Window.getInstance().get_height();
        }
        var var196: Float = var180 - (var185 + var187 * var191);
        var padV: Int = Std.int((var196 - this.weaLeft.hei * 2) / 3.0);
        var weaLeft2: NewItemDesc = this.weaLeft;
        var v04: Null<Float> = (cast Data.gui.byId.get("pa_paddingLeftRight") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "pa_paddingLeftRight";
        }
        var var215: Float = cast(v04, Float) * this.get_pixelScale();
        weaLeft2.posChanged = true;
        weaLeft2.x = var215;
        var weaLeft3: NewItemDesc = this.weaLeft;
        var bg2: BG = this.bg;
        var var219: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v08: Null<Float> = (cast Data.gui.byId.get(var219) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v08 == null) {
            throw "Castle - GUI : there is no float value for " + var219;
        }
        var process4: Process = bg2.process;
        var var231: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var231 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var231 = hxd.Window.getInstance().get_height();
        }
        weaLeft3.posChanged = true;
        weaLeft3.y = cast(v08, Float) * 0.01 * var231 + padV;
        var arrowTopWea2: HSprite = this.arrowTopWea;
        var pixelScale: Float = this.get_pixelScale();
        arrowTopWea2.posChanged = true;
        arrowTopWea2.scaleX = pixelScale;
        arrowTopWea2.posChanged = true;
        arrowTopWea2.scaleY = pixelScale;
        this.ciSwapWea.onResize();
        var arrowBotWea2: HSprite = this.arrowBotWea;
        var pixelScale2: Float = this.get_pixelScale();
        arrowBotWea2.posChanged = true;
        arrowBotWea2.scaleX = pixelScale2;
        arrowBotWea2.posChanged = true;
        arrowBotWea2.scaleY = pixelScale2;
        this.flowMiddleWea.set_verticalSpacing(Std.int(2.0 * this.get_pixelScale()));
        this.flowMiddleWea.reflow();
        var flowMiddleWea2: h2d.Flow = this.flowMiddleWea;
        flowMiddleWea2.posChanged = true;
        flowMiddleWea2.x = this.weaLeft.x + this.weaLeft.wid;
        var flowMiddleWea3: h2d.Flow = this.flowMiddleWea;
        var var273: Float = this.weaLeft.y + (this.weaLeft.hei - this.flowMiddleWea.get_outerHeight()) * 0.5;
        flowMiddleWea3.posChanged = true;
        flowMiddleWea3.y = var273;
        this.weaRight.onResize();
        var weaRight2: NewItemDesc = this.weaRight;
        var var284: Float = this.flowMiddleWea.x + this.flowMiddleWea.get_outerWidth();
        weaRight2.posChanged = true;
        weaRight2.x = var284;
        var weaRight3: NewItemDesc = this.weaRight;
        weaRight3.posChanged = true;
        weaRight3.y = this.weaLeft.y;
        this.skillLeft.onResize();
        var skillLeft2: NewItemDesc = this.skillLeft;
        skillLeft2.posChanged = true;
        skillLeft2.x = this.weaLeft.x;
        var skillLeft3: NewItemDesc = this.skillLeft;
        skillLeft3.posChanged = true;
        skillLeft3.y = this.weaLeft.y + this.weaLeft.hei + padV;
        var arrowTopSki2: HSprite = this.arrowTopSki;
        var pixelScale3: Float = this.get_pixelScale();
        arrowTopSki2.posChanged = true;
        arrowTopSki2.scaleX = pixelScale3;
        arrowTopSki2.posChanged = true;
        arrowTopSki2.scaleY = pixelScale3;
        this.ciSwapSki.onResize();
        var arrowBotSki2: HSprite = this.arrowBotSki;
        var pixelScale4: Float = this.get_pixelScale();
        arrowBotSki2.posChanged = true;
        arrowBotSki2.scaleX = pixelScale4;
        arrowBotSki2.posChanged = true;
        arrowBotSki2.scaleY = pixelScale4;
        this.flowMiddleSki.set_verticalSpacing(Std.int(2.0 * this.get_pixelScale()));
        this.flowMiddleSki.reflow();
        var flowMiddleSki2: h2d.Flow = this.flowMiddleSki;
        flowMiddleSki2.posChanged = true;
        flowMiddleSki2.x = this.skillLeft.x + this.skillLeft.wid;
        var flowMiddleSki3: h2d.Flow = this.flowMiddleSki;
        var var342: Float = this.skillLeft.y + (this.skillLeft.hei - this.flowMiddleSki.get_outerHeight()) * 0.5;
        flowMiddleSki3.posChanged = true;
        flowMiddleSki3.y = var342;
        this.skillRight.onResize();
        var skillRight2: NewItemDesc = this.skillRight;
        var var353: Float = this.flowMiddleSki.x + this.flowMiddleSki.get_outerWidth();
        skillRight2.posChanged = true;
        skillRight2.x = var353;
        var skillRight3: NewItemDesc = this.skillRight;
        skillRight3.posChanged = true;
        skillRight3.y = this.skillLeft.y;
        var backpackFlowHeight: Int = Std.int(this.get_pixelScale() * 42.0);
        var amulet2: NewItemDesc = this.amulet;
        var var51: Float = this.weaRight.x + this.weaRight.wid + Std.int(8.0 * this.get_pixelScale());
        amulet2.posChanged = true;
        amulet2.x = var51;
        var amulet3: NewItemDesc = this.amulet;
        amulet3.posChanged = true;
        amulet3.y = this.weaLeft.y;
        var amulet4: NewItemDesc = this.amulet;
        var var379: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var379 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var379 = hxd.Window.getInstance().get_width();
        }
        var var383: Float = var379 - this.amulet.x;
        var v09: Null<Float> = (cast Data.gui.byId.get("pa_paddingLeftRight") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v09 == null) {
            throw "Castle - GUI : there is no float value for " + "pa_paddingLeftRight";
        }
        var51 = cast(v09, Float) * this.get_pixelScale();
        var var50: Float = var383 - var51;
        if (this.hasBackpack) {
            var51 = this.weaRight.hei - backpackFlowHeight - padV;
        } else {
            var51 = -1.0;
        }
        amulet4.onResize(var50, var51);
        if (this.hasBackpack) {
            var backpackFlow2: h2d.Flow = this.backpackFlow;
            var backpackBox2: UIBox = this.backpackBox;
            backpackBox2.posChanged = true;
            backpackFlow2.posChanged = true;
            backpackFlow2.x = backpackBox2.x = this.amulet.x;
            var backpackFlow3: h2d.Flow = this.backpackFlow;
            var backpackBox3: UIBox = this.backpackBox;
            backpackBox3.posChanged = true;
            backpackFlow3.posChanged = true;
            var var414: Float = this.skillLeft.y - backpackFlowHeight;
            backpackFlow3.y = backpackBox3.y = var414 - padV;
            this.backpackFlow.set_minWidth(this.backpackFlow.set_maxWidth(this.amulet.wid));
            this.backpackFlow.set_minHeight(this.backpackFlow.set_maxHeight(backpackFlowHeight));
            this.backpackBox.onResize(cast(this.backpackFlow.minWidth, Int), cast(this.backpackFlow.minHeight, Int));
            var skillBackpack2: Skill = this.skillBackpack;
            skillBackpack2.posChanged = true;
            skillBackpack2.x = 0.0;
            var skillBackpack3: Skill = this.skillBackpack;
            skillBackpack3.posChanged = true;
            skillBackpack3.y = 0.0;
            var amuletWid: Int = this.amulet.wid;
            var skillBackpack4: Skill = this.skillBackpack;
            var var447: Int = Skill.ICONBG_SIZE;
            var var59: Int = (skillBackpack4.mainBg == null ? 0 : 2);
            this.backpackTextFlow.set_minWidth(this.backpackTextFlow.set_maxWidth(amuletWid - Std.int(skillBackpack4.get_pixelScale() * (var447 + var59))));
            this.backpackTextFlow.set_minHeight(this.backpackTextFlow.set_maxHeight(backpackFlowHeight));
            this.backpackFlow.reflow();
        }
        this.flowPerks.set_minWidth(this.flowPerks.set_maxWidth(this.amulet.wid));
        this.flowPerks.set_minHeight(this.flowPerks.set_maxHeight(this.skillRight.hei));
        this.flowPerks.set_lineHeight(Std.int(this.skillRight.hei / 3.0));
        if (this.getPerkPagesCount() > 1) {
            var flowPerks2: h2d.Flow = this.flowPerks;
            flowPerks2.set_maxHeight((cast(flowPerks2.maxHeight, Int) : Int) - (new ControlLabel([26, 27], Lang.t.untranslated((this.perkPage + 1) + "/" + this.getPerkPagesCount()), null, null, null, null)).get_outerHeight());
        }
        this.flowPerks.reflow();
        var flowPerks3: h2d.Flow = this.flowPerks;
        flowPerks3.posChanged = true;
        flowPerks3.x = this.amulet.x;
        var flowPerks4: h2d.Flow = this.flowPerks;
        flowPerks4.posChanged = true;
        flowPerks4.y = this.skillLeft.y;
        this.fbPerks.onResize(cast(this.flowPerks.maxWidth, Int), this.skillRight.hei);
        var fbPerks2: UIBox = this.fbPerks;
        fbPerks2.posChanged = true;
        fbPerks2.x = this.flowPerks.x;
        fbPerks2.posChanged = true;
        fbPerks2.y = this.flowPerks.y;
        if (this.tierBar != null) {
            this.tierBar.onResize();
        }
        var botMenu2: h2d.Flow = this.botMenu;
        var var547: Int = Std.int(this.get_pixelScale() * 10.0);
        botMenu2.set_paddingLeft(var547);
        botMenu2.set_paddingRight(var547);
        for (var76 in this.options) {
            var76.t.onResize();
            var var555: Int;
            var555 = 0;
            if (this.tierBar != null) {
                var tierBar2: TierBar;
                tierBar2 = this.tierBar;
                var555 += Std.int(Math.round(tierBar2.widAsk * tierBar2.get_pixelScale()) * 3 + Std.int(2.0 * tierBar2.get_pixelScale()) * 2);
            }
            var t2: Text;
            t2 = var76.t;
            var var580: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var580 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var580 = hxd.Window.getInstance().get_width();
            }
            var var591: Float;
            var591 = (var580 - var555 - this.botMenu.paddingLeft * 2) / this.options.length;
            var var592: Int;
            var592 = Std.int(var591);
            var properties: h2d.Flow.FlowProperties;
            properties = this.botMenu.getProperties(var76.t);
            var var595: Null<Int>;
            var595 = var592;
            properties.minWidth = var595;
            t2.maxWidthWanted = cast(var595, Int);
            t2.onResize();
            var inter2: h2d.Interactive;
            inter2 = var76.inter;
            var properties2: h2d.Flow.FlowProperties;
            properties2 = this.botMenu.getProperties(var76.t);
            var minWidth2: Null<Int>;
            minWidth2 = properties2.minWidth;
            inter2.width = cast(properties2.minWidth, Int) / var76.t.scaleX;
            var76.inter.height = var76.t.get_textHeight();
            var var615: Int;
            var615 = Std.int(this.get_pixelScale() * 2.0);
            this.botMenu.getProperties(var76.t).paddingTop = -var615;
        }
        var botMenu3: h2d.Flow = this.botMenu;
        var botMenu4: h2d.Flow = this.botMenu;
        var bg6: BG = this.bg;
        var var624: String = (bg6.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v05: Null<Float> = (cast Data.gui.byId.get(var624) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + var624;
        }
        var process7: Process = bg6.process;
        var var635: Float = cast(v05, Float) * 0.01;
        var var640: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var640 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var640 = hxd.Window.getInstance().get_height();
        }
        botMenu3.set_minHeight(botMenu4.set_maxHeight(Std.int(var635 * var640)));
        this.botMenu.reflow();
        var botMenu5: h2d.Flow = this.botMenu;
        var var654: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var654 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var654 = hxd.Window.getInstance().get_height();
        }
        var bg3: BG = this.bg;
        var var657: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(var657) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + var657;
        }
        var process5: Process = bg3.process;
        var var668: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var668 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var668 = hxd.Window.getInstance().get_height();
        }
        botMenu5.posChanged = true;
        botMenu5.y = var654 - cast(v06, Float) * 0.01 * var668;
        var selection2: HSprite = this.selection;
        var pixelScale5: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale5;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale5;
        var var681: Int = this.curOptionId;
        if (var681 == this.options.length) {
            var681 = 0;
        }
        if (var681 < 0) {
            var681 = this.options.length - 1;
        }
        if (this.curOptionId != var681) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var681;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var718: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var738: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        var var807: h3d.Vector;
        var var809: Null<Float>;
        var var819: Int;
        if (Main.ME.options.assistMode.enabled) {
            if (this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector;
                selectionColor = this.selection.color;
                var var755: Null<Float>;
                var755 = 1.0;
                if (var755 == null) {
                    var755 = 1.0;
                }
                var var763: Int;
                var763 = Std.int(cast(var755, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var763 >> 16 & 255) / 255.0;
                selectionColor.y = (var763 >> 8 & 255) / 255.0;
                selectionColor.z = (var763 & 255) / 255.0;
                selectionColor.w = (var763 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var807 = this.selection.color;
                var809 = 1.0;
                if (var809 == null) {
                    var809 = 1.0;
                }
                var819 = Std.int(cast(var809, Float) * 255.0) << 24 | 16777215;
                var807.x = (var819 >> 16 & 255) / 255.0;
                var807.y = (var819 >> 8 & 255) / 255.0;
                var807.z = (var819 & 255) / 255.0;
                var807.w = (var819 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var807 = this.selection.color;
            var809 = 1.0;
            if (var809 == null) {
                var809 = 1.0;
            }
            var819 = Std.int(cast(var809, Float) * 255.0) << 24 | 16777215;
            var807.x = (var819 >> 16 & 255) / 255.0;
            var807.y = (var819 >> 8 & 255) / 255.0;
            var807.z = (var819 & 255) / 255.0;
            var807.w = (var819 >>> 24) / 255.0;
        }
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.x = var718;
        var selection4: HSprite = this.selection;
        selection4.posChanged = true;
        selection4.y = var738;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (Options.ME == null && pr.Game.ME != null && !Main.ME.isLoading && this.showHUDonClose) {
            pr.Game.ME.hud.show(null);
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        this.uponClosing();
    }

    public function startSwapBackpack(): Void {
        if (!pr.Game.ME.hero.inventory.hasWeaponInBackpack()) {
            return;
        }
        this.shouldClose = true;
        this.showHUDonClose = false;
        this.locked = true;
        var i: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(pr.Game.ME.hero.inventory.getBackpackWeapon());
        var drop: en.inter.ItemDrop = new en.inter.ItemDrop(pr.Game.ME.hero._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, false, false);
        drop.init();
        this.uponClosing = () -> drop.onActivate(pr.Game.ME.hero, false);
    }

    public override function update(): Void {
        super.update();
        if (this.locked) {
            return;
        }
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var var231: Bool;
            if (this.curOptionId < this.options.length - 1) {
                var controller12: tool.Controller.ControllerAccess;
                controller12 = this.controller;
                var var224: Bool;
                if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller12.parent;
                    var var204: Bool;
                    if (!parent3.padIsDown(parent3.get_bindings().padA[13]) && !parent3.padIsDown(parent3.get_bindings().padB[13]) && !parent3.padIsDown(parent3.get_bindings().padC[13])) {
                        var var170: Int;
                        var170 = parent3.get_bindings().primary[13];
                        var var178: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var170 >= 0) {
                            var178 = hxd.Key.isDown(var170);
                        } else {
                            var178 = false;
                        }
                        var var24: Bool;
                        if (!var178) {
                            var var182: Int;
                            var182 = parent3.get_bindings().secondary[13];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var182 >= 0) {
                                var24 = hxd.Key.isDown(var182);
                            } else {
                                var24 = false;
                            }
                        } else {
                            var24 = true;
                        }
                        if (!var24) {
                            var var194: Int;
                            var194 = parent3.get_bindings().third[13];
                            var var26: Bool;
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var194 >= 0) {
                                var26 = hxd.Key.isDown(var194);
                            } else {
                                var26 = false;
                            }
                            var204 = var26;
                        } else {
                            var204 = true;
                        }
                    } else {
                        var204 = true;
                    }
                    var224 = var204 || parent3.padIsDown(parent3.defaultInputsForDir(13)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(13)[1]);
                } else {
                    var224 = false;
                }
                var231 = var224 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller13: tool.Controller.ControllerAccess;
                controller13 = this.controller;
                if (!controller13.manualLock && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                    var parent4: tool.Controller;
                    parent4 = controller13.parent;
                    var var311: Bool;
                    if (!parent4.padIsPressed(parent4.get_bindings().padA[13]) && !parent4.padIsPressed(parent4.get_bindings().padB[13]) && !parent4.padIsPressed(parent4.get_bindings().padC[13])) {
                        var var273: Int;
                        var273 = parent4.get_bindings().primary[13];
                        var var283: Bool;
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var273 >= 0) {
                            var283 = hxd.Key.isPressed(var273);
                        } else {
                            var283 = false;
                        }
                        var var297: Bool;
                        if (!var283) {
                            var var287: Int;
                            var287 = parent4.get_bindings().secondary[13];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var287 >= 0) {
                                var297 = hxd.Key.isPressed(var287);
                            } else {
                                var297 = false;
                            }
                        } else {
                            var297 = true;
                        }
                        if (!var297) {
                            var var301: Int;
                            var301 = parent4.get_bindings().third[13];
                            var var27: Bool;
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var301 >= 0) {
                                var27 = hxd.Key.isPressed(var301);
                            } else {
                                var27 = false;
                            }
                            var311 = var27;
                        } else {
                            var311 = true;
                        }
                    } else {
                        var311 = true;
                    }
                    var231 = var311 || parent4.padIsPressed(parent4.defaultInputsForDir(13)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(13)[1]);
                } else {
                    var231 = false;
                }
            }
            if (var231) {
                var var334: Int;
                var334 = this.curOptionId + 1;
                if (var334 == this.options.length) {
                    var334 = 0;
                }
                if (var334 < 0) {
                    var334 = this.options.length - 1;
                }
                if (this.curOptionId != var334) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                }
                this.curOptionId = var334;
                var globalToLocal2: h2d.col.Point;
                globalToLocal2 = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var362: Float;
                var362 = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var381: Float;
                var381 = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                var var448: h3d.Vector;
                var var450: Null<Float>;
                var var460: Int;
                if (Main.ME.options.assistMode.enabled) {
                    if (this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                        var selectionColor: h3d.Vector;
                        selectionColor = this.selection.color;
                        var var396: Null<Float>;
                        var396 = 1.0;
                        if (var396 == null) {
                            var396 = 1.0;
                        }
                        var var404: Int;
                        var404 = Std.int(cast(var396, Float) * 255.0) << 24 | 10060031;
                        selectionColor.x = (var404 >> 16 & 255) / 255.0;
                        selectionColor.y = (var404 >> 8 & 255) / 255.0;
                        selectionColor.z = (var404 & 255) / 255.0;
                        selectionColor.w = (var404 >>> 24) / 255.0;
                        this.options[this.curOptionId].t.set_textColor(10060031);
                    } else {
                        this.options[this.curOptionId].t.set_textColor(16777215);
                        var448 = this.selection.color;
                        var450 = 1.0;
                        if (var450 == null) {
                            var450 = 1.0;
                        }
                        var460 = Std.int(cast(var450, Float) * 255.0) << 24 | 16777215;
                        var448.x = (var460 >> 16 & 255) / 255.0;
                        var448.y = (var460 >> 8 & 255) / 255.0;
                        var448.z = (var460 & 255) / 255.0;
                        var448.w = (var460 >>> 24) / 255.0;
                    }
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var448 = this.selection.color;
                    var450 = 1.0;
                    if (var450 == null) {
                        var450 = 1.0;
                    }
                    var460 = Std.int(cast(var450, Float) * 255.0) << 24 | 16777215;
                    var448.x = (var460 >> 16 & 255) / 255.0;
                    var448.y = (var460 >> 8 & 255) / 255.0;
                    var448.z = (var460 & 255) / 255.0;
                    var448.w = (var460 >>> 24) / 255.0;
                }
                var selection2: HSprite;
                selection2 = this.selection;
                selection2.posChanged = true;
                selection2.x = var362;
                var selection3: HSprite;
                selection3 = this.selection;
                selection3.posChanged = true;
                selection3.y = var381;
                var cd2: Cooldown;
                cd2 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd3: Cooldown;
                cd3 = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var var695: Bool;
            if (this.curOptionId > 0) {
                var controller14: tool.Controller.ControllerAccess;
                controller14 = this.controller;
                var var688: Bool;
                if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller14.parent;
                    var var668: Bool;
                    if (!parent5.padIsDown(parent5.get_bindings().padA[11]) && !parent5.padIsDown(parent5.get_bindings().padB[11]) && !parent5.padIsDown(parent5.get_bindings().padC[11])) {
                        var var629: Int;
                        var629 = parent5.get_bindings().primary[11];
                        var var639: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var629 >= 0) {
                            var639 = hxd.Key.isDown(var629);
                        } else {
                            var639 = false;
                        }
                        var var653: Bool;
                        if (!var639) {
                            var var643: Int;
                            var643 = parent5.get_bindings().secondary[11];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var643 >= 0) {
                                var653 = hxd.Key.isDown(var643);
                            } else {
                                var653 = false;
                            }
                        } else {
                            var653 = true;
                        }
                        if (!var653) {
                            var var657: Int;
                            var657 = parent5.get_bindings().third[11];
                            var var667: Bool;
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var657 >= 0) {
                                var667 = hxd.Key.isDown(var657);
                            } else {
                                var667 = false;
                            }
                            var668 = var667;
                        } else {
                            var668 = true;
                        }
                    } else {
                        var668 = true;
                    }
                    var688 = var668 || parent5.padIsDown(parent5.defaultInputsForDir(11)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(11)[1]);
                } else {
                    var688 = false;
                }
                var695 = var688 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller15: tool.Controller.ControllerAccess;
                controller15 = this.controller;
                if (!controller15.manualLock && !controller15.parent.isLocked && (controller15.parent.exclusiveId == null || controller15.parent.exclusiveId == controller15.id) && !(Sys.time() < controller15.parent.suspendTimer)) {
                    var parent6: tool.Controller;
                    parent6 = controller15.parent;
                    var var775: Bool;
                    if (!parent6.padIsPressed(parent6.get_bindings().padA[11]) && !parent6.padIsPressed(parent6.get_bindings().padB[11]) && !parent6.padIsPressed(parent6.get_bindings().padC[11])) {
                        var var737: Int;
                        var737 = parent6.get_bindings().primary[11];
                        var var747: Bool;
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var737 >= 0) {
                            var747 = hxd.Key.isPressed(var737);
                        } else {
                            var747 = false;
                        }
                        var var761: Bool;
                        if (!var747) {
                            var var751: Int;
                            var751 = parent6.get_bindings().secondary[11];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var751 >= 0) {
                                var761 = hxd.Key.isPressed(var751);
                            } else {
                                var761 = false;
                            }
                        } else {
                            var761 = true;
                        }
                        if (!var761) {
                            var var765: Int;
                            var765 = parent6.get_bindings().third[11];
                            var var64: Bool;
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var765 >= 0) {
                                var64 = hxd.Key.isPressed(var765);
                            } else {
                                var64 = false;
                            }
                            var775 = var64;
                        } else {
                            var775 = true;
                        }
                    } else {
                        var775 = true;
                    }
                    var695 = var775 || parent6.padIsPressed(parent6.defaultInputsForDir(11)[0]) || parent6.padIsPressed(parent6.defaultInputsForDir(11)[1]);
                } else {
                    var695 = false;
                }
            }
            if (var695) {
                var var798: Int;
                var798 = this.curOptionId - 1;
                if (var798 == this.options.length) {
                    var798 = 0;
                }
                if (var798 < 0) {
                    var798 = this.options.length - 1;
                }
                if (this.curOptionId != var798) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                }
                this.curOptionId = var798;
                var globalToLocal3: h2d.col.Point;
                globalToLocal3 = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var844: Float;
                var844 = globalToLocal3.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var866: Float;
                var866 = globalToLocal3.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                var var942: h3d.Vector;
                var var944: Null<Float>;
                var var954: Int;
                if (Main.ME.options.assistMode.enabled) {
                    if (this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                        var selectionColor2: h3d.Vector;
                        selectionColor2 = this.selection.color;
                        var var888: Null<Float>;
                        var888 = 1.0;
                        if (var888 == null) {
                            var888 = 1.0;
                        }
                        var var898: Int;
                        var898 = Std.int(cast(var888, Float) * 255.0) << 24 | 10060031;
                        selectionColor2.x = (var898 >> 16 & 255) / 255.0;
                        selectionColor2.y = (var898 >> 8 & 255) / 255.0;
                        selectionColor2.z = (var898 & 255) / 255.0;
                        selectionColor2.w = (var898 >>> 24) / 255.0;
                        this.options[this.curOptionId].t.set_textColor(10060031);
                    } else {
                        this.options[this.curOptionId].t.set_textColor(16777215);
                        var942 = this.selection.color;
                        var944 = 1.0;
                        if (var944 == null) {
                            var944 = 1.0;
                        }
                        var954 = Std.int(cast(var944, Float) * 255.0) << 24 | 16777215;
                        var942.x = (var954 >> 16 & 255) / 255.0;
                        var942.y = (var954 >> 8 & 255) / 255.0;
                        var942.z = (var954 & 255) / 255.0;
                        var942.w = (var954 >>> 24) / 255.0;
                    }
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var942 = this.selection.color;
                    var944 = 1.0;
                    if (var944 == null) {
                        var944 = 1.0;
                    }
                    var954 = Std.int(cast(var944, Float) * 255.0) << 24 | 16777215;
                    var942.x = (var954 >> 16 & 255) / 255.0;
                    var942.y = (var954 >> 8 & 255) / 255.0;
                    var942.z = (var954 & 255) / 255.0;
                    var942.w = (var954 >>> 24) / 255.0;
                }
                var selection4: HSprite;
                selection4 = this.selection;
                selection4.posChanged = true;
                selection4.x = var844;
                var selection5: HSprite;
                selection5 = this.selection;
                selection5.posChanged = true;
                selection5.y = var866;
                var cd4: Cooldown;
                cd4 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd5: Cooldown;
                cd5 = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller16: tool.Controller.ControllerAccess = this.controller;
            var var1187: Bool;
            if (!controller16.manualLock && !controller16.parent.isLocked && (controller16.parent.exclusiveId == null || controller16.parent.exclusiveId == controller16.id) && !(Sys.time() < controller16.parent.suspendTimer)) {
                var parent7: tool.Controller;
                parent7 = controller16.parent;
                var var1167: Bool;
                if (!parent7.padIsDown(parent7.get_bindings().padA[12]) && !parent7.padIsDown(parent7.get_bindings().padB[12]) && !parent7.padIsDown(parent7.get_bindings().padC[12])) {
                    var var1128: Int;
                    var1128 = parent7.get_bindings().primary[12];
                    var var1138: Bool;
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1128 >= 0) {
                        var1138 = hxd.Key.isDown(var1128);
                    } else {
                        var1138 = false;
                    }
                    var var1152: Bool;
                    if (!var1138) {
                        var var1142: Int;
                        var1142 = parent7.get_bindings().secondary[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1142 >= 0) {
                            var1152 = hxd.Key.isDown(var1142);
                        } else {
                            var1152 = false;
                        }
                    } else {
                        var1152 = true;
                    }
                    if (!var1152) {
                        var var1156: Int;
                        var1156 = parent7.get_bindings().third[12];
                        var var1166: Bool;
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1156 >= 0) {
                            var1166 = hxd.Key.isDown(var1156);
                        } else {
                            var1166 = false;
                        }
                        var1167 = var1166;
                    } else {
                        var1167 = true;
                    }
                } else {
                    var1167 = true;
                }
                var1187 = var1167 || parent7.padIsDown(parent7.defaultInputsForDir(12)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(12)[1]);
            } else {
                var1187 = false;
            }
            var var1289: Bool;
            if (!var1187) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var var1286: Bool;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent8: tool.Controller;
                    parent8 = controller2.parent;
                    var var1266: Bool;
                    if (!parent8.padIsDown(parent8.get_bindings().padA[10]) && !parent8.padIsDown(parent8.get_bindings().padB[10]) && !parent8.padIsDown(parent8.get_bindings().padC[10])) {
                        var var1229: Int;
                        var1229 = parent8.get_bindings().primary[10];
                        var var1239: Bool;
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1229 >= 0) {
                            var1239 = hxd.Key.isDown(var1229);
                        } else {
                            var1239 = false;
                        }
                        var var1252: Bool;
                        if (!var1239) {
                            var var1243: Int;
                            var1243 = parent8.get_bindings().secondary[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1243 >= 0) {
                                var1252 = hxd.Key.isDown(var1243);
                            } else {
                                var1252 = false;
                            }
                        } else {
                            var1252 = true;
                        }
                        if (!var1252) {
                            var var1256: Int;
                            var1256 = parent8.get_bindings().third[10];
                            var var67: Bool;
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1256 >= 0) {
                                var67 = hxd.Key.isDown(var1256);
                            } else {
                                var67 = false;
                            }
                            var1266 = var67;
                        } else {
                            var1266 = true;
                        }
                    } else {
                        var1266 = true;
                    }
                    var1286 = var1266 || parent8.padIsDown(parent8.defaultInputsForDir(10)[0]) || parent8.padIsDown(parent8.defaultInputsForDir(10)[1]);
                } else {
                    var1286 = false;
                }
                var1289 = !var1286;
            } else {
                var1289 = false;
            }
            if (var1289) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (var1296 in cd6.cdList) {
                    if (var1296.k == 218103808) {
                        var cdList2: Array<CdInst>;
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var1296);
                        var1296.frames = 0.0;
                        var1296.cb = null;
                        var k2: Int;
                        k2 = var1296.k;
                        cd6.fastCheck.remove(var1296.k);
                        break;
                    }
                }
            }
            var controller17: tool.Controller.ControllerAccess = this.controller;
            var var1386: Bool;
            if (!controller17.manualLock && !controller17.parent.isLocked && (controller17.parent.exclusiveId == null || controller17.parent.exclusiveId == controller17.id) && !(Sys.time() < controller17.parent.suspendTimer)) {
                var parent9: tool.Controller;
                parent9 = controller17.parent;
                if (!parent9.padIsDown(parent9.get_bindings().padA[27]) && !parent9.padIsDown(parent9.get_bindings().padB[27]) && !parent9.padIsDown(parent9.get_bindings().padC[27])) {
                    var var1348: Int;
                    var1348 = parent9.get_bindings().primary[27];
                    var var1358: Bool;
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1348 >= 0) {
                        var1358 = hxd.Key.isDown(var1348);
                    } else {
                        var1358 = false;
                    }
                    var var1372: Bool;
                    if (!var1358) {
                        var var1362: Int;
                        var1362 = parent9.get_bindings().secondary[27];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1362 >= 0) {
                            var1372 = hxd.Key.isDown(var1362);
                        } else {
                            var1372 = false;
                        }
                    } else {
                        var1372 = true;
                    }
                    if (!var1372) {
                        var var1376: Int;
                        var1376 = parent9.get_bindings().third[27];
                        var var69: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1376 >= 0) {
                            var69 = hxd.Key.isDown(var1376);
                        } else {
                            var69 = false;
                        }
                        var1386 = var69;
                    } else {
                        var1386 = true;
                    }
                } else {
                    var1386 = true;
                }
            } else {
                var1386 = false;
            }
            var var1467: Bool;
            if (!var1386) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent10: tool.Controller;
                    parent10 = controller3.parent;
                    if (!parent10.padIsDown(parent10.get_bindings().padA[12]) && !parent10.padIsDown(parent10.get_bindings().padB[12]) && !parent10.padIsDown(parent10.get_bindings().padC[12])) {
                        var var1430: Int;
                        var1430 = parent10.get_bindings().primary[12];
                        var var1440: Bool;
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1430 >= 0) {
                            var1440 = hxd.Key.isDown(var1430);
                        } else {
                            var1440 = false;
                        }
                        var var1453: Bool;
                        if (!var1440) {
                            var var1444: Int;
                            var1444 = parent10.get_bindings().secondary[12];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1444 >= 0) {
                                var1453 = hxd.Key.isDown(var1444);
                            } else {
                                var1453 = false;
                            }
                        } else {
                            var1453 = true;
                        }
                        if (!var1453) {
                            var var1457: Int;
                            var1457 = parent10.get_bindings().third[12];
                            var var72: Bool;
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1457 >= 0) {
                                var72 = hxd.Key.isDown(var1457);
                            } else {
                                var72 = false;
                            }
                            var1467 = var72;
                        } else {
                            var1467 = true;
                        }
                    } else {
                        var1467 = true;
                    }
                } else {
                    var1467 = false;
                }
            } else {
                var1467 = true;
            }
            var var1667: Bool;
            if (!var1467) {
                var controller18: tool.Controller.ControllerAccess;
                controller18 = this.controller;
                var var1477: Int;
                var1477 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int>;
                cameraSticks = controller18.getCameraSticks(true);
                var rightDeadZone2: Null<Float>;
                rightDeadZone2 = controller18.rightDeadZone;
                var var1495: Float;
                if (!controller18.manualLock && !controller18.parent.isLocked && (controller18.parent.exclusiveId == null || controller18.parent.exclusiveId == controller18.id) && !(Sys.time() < controller18.parent.suspendTimer)) {
                    var parent11: tool.Controller;
                    parent11 = controller18.parent;
                    var var1499: Int;
                    var1499 = parent11.get_bindings().primary[31];
                    var var1508: Bool;
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1499 >= 0) {
                        var1508 = hxd.Key.isDown(var1499);
                    } else {
                        var1508 = false;
                    }
                    var var1521: Bool;
                    if (!var1508) {
                        var var1512: Int;
                        var1512 = parent11.get_bindings().secondary[31];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1512 >= 0) {
                            var1521 = hxd.Key.isDown(var1512);
                        } else {
                            var1521 = false;
                        }
                    } else {
                        var1521 = true;
                    }
                    var var77: Bool;
                    if (!var1521) {
                        var var1525: Int;
                        var1525 = parent11.get_bindings().third[31];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1525 >= 0) {
                            var77 = hxd.Key.isDown(var1525);
                        } else {
                            var77 = false;
                        }
                    } else {
                        var77 = true;
                    }
                    if (!(!var77 && !parent11.padIsDown(parent11.get_bindings().padA[31]) && !parent11.padIsDown(parent11.get_bindings().padB[31])) || parent11.padIsDown(parent11.get_bindings().padC[31])) {
                        var1495 = -1.0 * var1477;
                    } else {
                        var parent2: tool.Controller;
                        parent2 = controller18.parent;
                        var var1565: Int;
                        var1565 = parent2.get_bindings().primary[29];
                        var var1575: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1565 >= 0) {
                            var1575 = hxd.Key.isDown(var1565);
                        } else {
                            var1575 = false;
                        }
                        var var78: Bool;
                        if (!var1575) {
                            var var1579: Int;
                            var1579 = parent2.get_bindings().secondary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1579 >= 0) {
                                var78 = hxd.Key.isDown(var1579);
                            } else {
                                var78 = false;
                            }
                        } else {
                            var78 = true;
                        }
                        var var80: Bool;
                        if (!var78) {
                            var var1591: Int;
                            var1591 = parent2.get_bindings().third[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1591 >= 0) {
                                var80 = hxd.Key.isDown(var1591);
                            } else {
                                var80 = false;
                            }
                        } else {
                            var80 = true;
                        }
                        if (!(!var80 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                            var1495 = 1.0 * var1477;
                        } else {
                            if (controller18.parent.gc == null) {
                                var1495 = 0.0;
                            } else {
                                var var1629: Float;
                                var1629 = 0.0;
                                for (var1633 in cameraSticks) {
                                    var parent12: tool.Controller;
                                    parent12 = controller18.parent;
                                    var parentGc: GamePad;
                                    parentGc = controller18.parent.gc;
                                    var var1640: Float;
                                    if (rightDeadZone2 == null) {
                                        var1640 = -1.0;
                                    } else {
                                        var var1641: Float;
                                        var1641 = cast(rightDeadZone2, Float);
                                        var1640 = (var1641 < 0.0 ? 0.0 : (var1641 > 1.0 ? 1.0 : var1641));
                                    }
                                    var var1661: Float;
                                    if (parentGc.device != null) {
                                        var var1646: Int;
                                        var1646 = GamePad.MAPPING[var1633];
                                        var var1655: Float;
                                        if (var1646 > -1 && var1646 < parentGc.device.values.length) {
                                            var device2: hxd.Pad;
                                            device2 = parentGc.device;
                                            var1655 = parentGc.device.values[var1646];
                                        } else {
                                            var1655 = 0.0;
                                        }
                                        var var1660: Float;
                                        if (var1640 < 0.0) {
                                            var1660 = parentGc.deadZone;
                                        } else {
                                            var1660 = var1640;
                                        }
                                        var1661 = (-var1660 < var1655 && var1655 < var1660 ? 0.0 : var1655);
                                    } else {
                                        var1661 = 0.0;
                                    }
                                    var1629 += var1661;
                                }
                                var1495 = var1629 * var1477;
                            }
                        }
                    }
                } else {
                    var1495 = 0.0;
                }
                var1667 = var1495 < 0.0;
            } else {
                var1667 = true;
            }
            if (var1667) {
                var weaLeft2: NewItemDesc;
                weaLeft2 = this.weaLeft;
                var var1668: Bool;
                if (weaLeft2.scrollableMask == null) {
                    var1668 = false;
                } else {
                    var1668 = weaLeft2.scrollableContentHeight > weaLeft2.scrollableMask.height;
                }
                if (var1668) {
                    var scrollableContent2: h2d.Layers;
                    scrollableContent2 = weaLeft2.scrollableContent;
                    var var1679: Float;
                    var1679 = scrollableContent2.y - Std.int(weaLeft2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var1679;
                    var scrollableContentY: Float;
                    scrollableContentY = weaLeft2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        var scrollableContent3: h2d.Layers;
                        scrollableContent3 = weaLeft2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    var var1690: Float;
                    var1690 = weaLeft2.scrollableContent.y + weaLeft2.scrollableContentHeight;
                    if (var1690 < weaLeft2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers;
                        scrollableContent4 = weaLeft2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = weaLeft2.scrollableMask.height - weaLeft2.scrollableContentHeight;
                    }
                }
                var weaRight2: NewItemDesc;
                weaRight2 = this.weaRight;
                var var1703: Bool;
                if (weaRight2.scrollableMask == null) {
                    var1703 = false;
                } else {
                    var1703 = weaRight2.scrollableContentHeight > weaRight2.scrollableMask.height;
                }
                if (var1703) {
                    var scrollableContent5: h2d.Layers;
                    scrollableContent5 = weaRight2.scrollableContent;
                    var var1715: Float;
                    var1715 = scrollableContent5.y - Std.int(weaRight2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var1715;
                    var scrollableContentY2: Float;
                    scrollableContentY2 = weaRight2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers;
                        scrollableContent6 = weaRight2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    var var1726: Float;
                    var1726 = weaRight2.scrollableContent.y + weaRight2.scrollableContentHeight;
                    if (var1726 < weaRight2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers;
                        scrollableContent7 = weaRight2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = weaRight2.scrollableMask.height - weaRight2.scrollableContentHeight;
                    }
                }
                var skillLeft2: NewItemDesc;
                skillLeft2 = this.skillLeft;
                var var1739: Bool;
                if (skillLeft2.scrollableMask == null) {
                    var1739 = false;
                } else {
                    var1739 = skillLeft2.scrollableContentHeight > skillLeft2.scrollableMask.height;
                }
                if (var1739) {
                    var scrollableContent8: h2d.Layers;
                    scrollableContent8 = skillLeft2.scrollableContent;
                    var var1751: Float;
                    var1751 = scrollableContent8.y - Std.int(skillLeft2.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var1751;
                    var scrollableContentY3: Float;
                    scrollableContentY3 = skillLeft2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers;
                        scrollableContent9 = skillLeft2.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    var var1762: Float;
                    var1762 = skillLeft2.scrollableContent.y + skillLeft2.scrollableContentHeight;
                    if (var1762 < skillLeft2.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers;
                        scrollableContent10 = skillLeft2.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = skillLeft2.scrollableMask.height - skillLeft2.scrollableContentHeight;
                    }
                }
                var skillRight2: NewItemDesc;
                skillRight2 = this.skillRight;
                var var1775: Bool;
                if (skillRight2.scrollableMask == null) {
                    var1775 = false;
                } else {
                    var1775 = skillRight2.scrollableContentHeight > skillRight2.scrollableMask.height;
                }
                if (var1775) {
                    var scrollableContent11: h2d.Layers;
                    scrollableContent11 = skillRight2.scrollableContent;
                    var var1787: Float;
                    var1787 = scrollableContent11.y - Std.int(skillRight2.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var1787;
                    var scrollableContentY4: Float;
                    scrollableContentY4 = skillRight2.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers;
                        scrollableContent12 = skillRight2.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    var var1798: Float;
                    var1798 = skillRight2.scrollableContent.y + skillRight2.scrollableContentHeight;
                    if (var1798 < skillRight2.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers;
                        scrollableContent13 = skillRight2.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = skillRight2.scrollableMask.height - skillRight2.scrollableContentHeight;
                    }
                }
                var amulet2: NewItemDesc;
                amulet2 = this.amulet;
                var var1811: Bool;
                if (amulet2.scrollableMask == null) {
                    var1811 = false;
                } else {
                    var1811 = amulet2.scrollableContentHeight > amulet2.scrollableMask.height;
                }
                if (var1811) {
                    var scrollableContent14: h2d.Layers;
                    scrollableContent14 = amulet2.scrollableContent;
                    var var1823: Float;
                    var1823 = scrollableContent14.y - Std.int(amulet2.get_pixelScale() * 5.0);
                    scrollableContent14.posChanged = true;
                    scrollableContent14.y = var1823;
                    var scrollableContentY5: Float;
                    scrollableContentY5 = amulet2.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        var scrollableContent15: h2d.Layers;
                        scrollableContent15 = amulet2.scrollableContent;
                        scrollableContent15.posChanged = true;
                        scrollableContent15.y = 0.0;
                    }
                    var var1834: Float;
                    var1834 = amulet2.scrollableContent.y + amulet2.scrollableContentHeight;
                    if (var1834 < amulet2.scrollableMask.height) {
                        var scrollableContent16: h2d.Layers;
                        scrollableContent16 = amulet2.scrollableContent;
                        scrollableContent16.posChanged = true;
                        scrollableContent16.y = amulet2.scrollableMask.height - amulet2.scrollableContentHeight;
                    }
                }
            }
            var controller19: tool.Controller.ControllerAccess = this.controller;
            var var1925: Bool;
            if (!controller19.manualLock && !controller19.parent.isLocked && (controller19.parent.exclusiveId == null || controller19.parent.exclusiveId == controller19.id) && !(Sys.time() < controller19.parent.suspendTimer)) {
                var parent13: tool.Controller;
                parent13 = controller19.parent;
                if (!parent13.padIsDown(parent13.get_bindings().padA[26]) && !parent13.padIsDown(parent13.get_bindings().padB[26]) && !parent13.padIsDown(parent13.get_bindings().padC[26])) {
                    var var1886: Int;
                    var1886 = parent13.get_bindings().primary[26];
                    var var1896: Bool;
                    if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1886 >= 0) {
                        var1896 = hxd.Key.isDown(var1886);
                    } else {
                        var1896 = false;
                    }
                    var var1910: Bool;
                    if (!var1896) {
                        var var1900: Int;
                        var1900 = parent13.get_bindings().secondary[26];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1900 >= 0) {
                            var1910 = hxd.Key.isDown(var1900);
                        } else {
                            var1910 = false;
                        }
                    } else {
                        var1910 = true;
                    }
                    if (!var1910) {
                        var var1914: Int;
                        var1914 = parent13.get_bindings().third[26];
                        var var1924: Bool;
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1914 >= 0) {
                            var1924 = hxd.Key.isDown(var1914);
                        } else {
                            var1924 = false;
                        }
                        var1925 = var1924;
                    } else {
                        var1925 = true;
                    }
                } else {
                    var1925 = true;
                }
            } else {
                var1925 = false;
            }
            var var2008: Bool;
            if (!var1925) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    var parent14: tool.Controller;
                    parent14 = controller4.parent;
                    if (!parent14.padIsDown(parent14.get_bindings().padA[10]) && !parent14.padIsDown(parent14.get_bindings().padB[10]) && !parent14.padIsDown(parent14.get_bindings().padC[10])) {
                        var var1969: Int;
                        var1969 = parent14.get_bindings().primary[10];
                        var var1979: Bool;
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1969 >= 0) {
                            var1979 = hxd.Key.isDown(var1969);
                        } else {
                            var1979 = false;
                        }
                        var var1993: Bool;
                        if (!var1979) {
                            var var1983: Int;
                            var1983 = parent14.get_bindings().secondary[10];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1983 >= 0) {
                                var1993 = hxd.Key.isDown(var1983);
                            } else {
                                var1993 = false;
                            }
                        } else {
                            var1993 = true;
                        }
                        if (!var1993) {
                            var var1997: Int;
                            var1997 = parent14.get_bindings().third[10];
                            var var2007: Bool;
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1997 >= 0) {
                                var2007 = hxd.Key.isDown(var1997);
                            } else {
                                var2007 = false;
                            }
                            var2008 = var2007;
                        } else {
                            var2008 = true;
                        }
                    } else {
                        var2008 = true;
                    }
                } else {
                    var2008 = false;
                }
            } else {
                var2008 = true;
            }
            var var96: Bool;
            var var2219: Bool;
            if (!var2008) {
                var controller20: tool.Controller.ControllerAccess;
                controller20 = this.controller;
                var var2018: Int;
                var2018 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller20.getCameraSticks(true);
                var rightDeadZone3: Null<Float>;
                rightDeadZone3 = controller20.rightDeadZone;
                var var2037: Float;
                if (!controller20.manualLock && !controller20.parent.isLocked && (controller20.parent.exclusiveId == null || controller20.parent.exclusiveId == controller20.id) && !(Sys.time() < controller20.parent.suspendTimer)) {
                    var parent15: tool.Controller;
                    parent15 = controller20.parent;
                    var var2042: Int;
                    var2042 = parent15.get_bindings().primary[31];
                    var var2052: Bool;
                    if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var2042 >= 0) {
                        var2052 = hxd.Key.isDown(var2042);
                    } else {
                        var2052 = false;
                    }
                    var var2066: Bool;
                    if (!var2052) {
                        var var2056: Int;
                        var2056 = parent15.get_bindings().secondary[31];
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var2056 >= 0) {
                            var2066 = hxd.Key.isDown(var2056);
                        } else {
                            var2066 = false;
                        }
                    } else {
                        var2066 = true;
                    }
                    var var94: Bool;
                    if (!var2066) {
                        var var2070: Int;
                        var2070 = parent15.get_bindings().third[31];
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var2070 >= 0) {
                            var94 = hxd.Key.isDown(var2070);
                        } else {
                            var94 = false;
                        }
                    } else {
                        var94 = true;
                    }
                    if (!(!var94 && !parent15.padIsDown(parent15.get_bindings().padA[31]) && !parent15.padIsDown(parent15.get_bindings().padB[31])) || parent15.padIsDown(parent15.get_bindings().padC[31])) {
                        var2037 = -1.0 * var2018;
                    } else {
                        var parent16: tool.Controller;
                        parent16 = controller20.parent;
                        var var2111: Int;
                        var2111 = parent16.get_bindings().primary[29];
                        var var2121: Bool;
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var2111 >= 0) {
                            var2121 = hxd.Key.isDown(var2111);
                        } else {
                            var2121 = false;
                        }
                        var var95: Bool;
                        if (!var2121) {
                            var var2125: Int;
                            var2125 = parent16.get_bindings().secondary[29];
                            if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var2125 >= 0) {
                                var95 = hxd.Key.isDown(var2125);
                            } else {
                                var95 = false;
                            }
                        } else {
                            var95 = true;
                        }
                        if (!var95) {
                            var var2138: Int;
                            var2138 = parent16.get_bindings().third[29];
                            if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var2138 >= 0) {
                                var96 = hxd.Key.isDown(var2138);
                            } else {
                                var96 = false;
                            }
                        } else {
                            var96 = true;
                        }
                        if (!var96) {
                            var96 = parent16.padIsDown(parent16.get_bindings().padA[29]);
                            if (!var96) {
                                var96 = parent16.padIsDown(parent16.get_bindings().padB[29]);
                                if (var96 || parent16.padIsDown(parent16.get_bindings().padC[29])) {
                                    var2037 = 1.0 * var2018;
                                } else {
                                    if (controller20.parent.gc == null) {
                                        var2037 = 0.0;
                                    } else {
                                        var var2175: Float;
                                        var2175 = 0.0;
                                        for (var2179 in cameraSticks2) {
                                            var parent17: tool.Controller;
                                            parent17 = controller20.parent;
                                            var parentGc2: GamePad;
                                            parentGc2 = controller20.parent.gc;
                                            var var2186: Float;
                                            if (rightDeadZone3 == null) {
                                                var2186 = -1.0;
                                            } else {
                                                var var2187: Float;
                                                var2187 = cast(rightDeadZone3, Float);
                                                var2186 = (var2187 < 0.0 ? 0.0 : (var2187 > 1.0 ? 1.0 : var2187));
                                            }
                                            var var2213: Float;
                                            if (parentGc2.device != null) {
                                                var var2195: Int;
                                                var2195 = GamePad.MAPPING[var2179];
                                                var var2205: Float;
                                                if (var2195 > -1 && var2195 < parentGc2.device.values.length) {
                                                    var device3: hxd.Pad;
                                                    device3 = parentGc2.device;
                                                    var2205 = parentGc2.device.values[var2195];
                                                } else {
                                                    var2205 = 0.0;
                                                }
                                                var var2210: Float;
                                                if (var2186 < 0.0) {
                                                    var2210 = parentGc2.deadZone;
                                                } else {
                                                    var2210 = var2186;
                                                }
                                                var2213 = (-var2210 < var2205 && var2205 < var2210 ? 0.0 : var2205);
                                            } else {
                                                var2213 = 0.0;
                                            }
                                            var2175 += var2213;
                                        }
                                        var2037 = var2175 * var2018;
                                    }
                                }
                            } else {
                                var2037 = 1.0 * var2018;
                            }
                        } else {
                            var2037 = 1.0 * var2018;
                        }
                    }
                } else {
                    var2037 = 0.0;
                }
                var2219 = var2037 > 0.0;
            } else {
                var2219 = true;
            }
            if (var2219) {
                var weaLeft3: NewItemDesc;
                weaLeft3 = this.weaLeft;
                var var2222: Bool;
                if (weaLeft3.scrollableMask == null) {
                    var2222 = false;
                } else {
                    var2222 = weaLeft3.scrollableContentHeight > weaLeft3.scrollableMask.height;
                }
                if (var2222) {
                    var scrollableContent17: h2d.Layers;
                    scrollableContent17 = weaLeft3.scrollableContent;
                    var var2234: Float;
                    var2234 = scrollableContent17.y + Std.int(weaLeft3.get_pixelScale() * 5.0);
                    scrollableContent17.posChanged = true;
                    scrollableContent17.y = var2234;
                    var scrollableContentY6: Float;
                    scrollableContentY6 = weaLeft3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        var scrollableContent18: h2d.Layers;
                        scrollableContent18 = weaLeft3.scrollableContent;
                        scrollableContent18.posChanged = true;
                        scrollableContent18.y = 0.0;
                    }
                    var var2245: Float;
                    var2245 = weaLeft3.scrollableContent.y + weaLeft3.scrollableContentHeight;
                    if (var2245 < weaLeft3.scrollableMask.height) {
                        var scrollableContent19: h2d.Layers;
                        scrollableContent19 = weaLeft3.scrollableContent;
                        scrollableContent19.posChanged = true;
                        scrollableContent19.y = weaLeft3.scrollableMask.height - weaLeft3.scrollableContentHeight;
                    }
                }
                var weaRight3: NewItemDesc;
                weaRight3 = this.weaRight;
                var var2258: Bool;
                if (weaRight3.scrollableMask == null) {
                    var2258 = false;
                } else {
                    var2258 = weaRight3.scrollableContentHeight > weaRight3.scrollableMask.height;
                }
                if (var2258) {
                    var scrollableContent20: h2d.Layers;
                    scrollableContent20 = weaRight3.scrollableContent;
                    var var2270: Float;
                    var2270 = scrollableContent20.y + Std.int(weaRight3.get_pixelScale() * 5.0);
                    scrollableContent20.posChanged = true;
                    scrollableContent20.y = var2270;
                    var scrollableContentY7: Float;
                    scrollableContentY7 = weaRight3.scrollableContent.y;
                    if (scrollableContentY7 > 0.0) {
                        var scrollableContent21: h2d.Layers;
                        scrollableContent21 = weaRight3.scrollableContent;
                        scrollableContent21.posChanged = true;
                        scrollableContent21.y = 0.0;
                    }
                    var var2281: Float;
                    var2281 = weaRight3.scrollableContent.y + weaRight3.scrollableContentHeight;
                    if (var2281 < weaRight3.scrollableMask.height) {
                        var scrollableContent22: h2d.Layers;
                        scrollableContent22 = weaRight3.scrollableContent;
                        scrollableContent22.posChanged = true;
                        scrollableContent22.y = weaRight3.scrollableMask.height - weaRight3.scrollableContentHeight;
                    }
                }
                var skillLeft3: NewItemDesc;
                skillLeft3 = this.skillLeft;
                var var2294: Bool;
                if (skillLeft3.scrollableMask == null) {
                    var2294 = false;
                } else {
                    var2294 = skillLeft3.scrollableContentHeight > skillLeft3.scrollableMask.height;
                }
                if (var2294) {
                    var scrollableContent23: h2d.Layers;
                    scrollableContent23 = skillLeft3.scrollableContent;
                    var var2306: Float;
                    var2306 = scrollableContent23.y + Std.int(skillLeft3.get_pixelScale() * 5.0);
                    scrollableContent23.posChanged = true;
                    scrollableContent23.y = var2306;
                    var scrollableContentY8: Float;
                    scrollableContentY8 = skillLeft3.scrollableContent.y;
                    if (scrollableContentY8 > 0.0) {
                        var scrollableContent24: h2d.Layers;
                        scrollableContent24 = skillLeft3.scrollableContent;
                        scrollableContent24.posChanged = true;
                        scrollableContent24.y = 0.0;
                    }
                    var var2317: Float;
                    var2317 = skillLeft3.scrollableContent.y + skillLeft3.scrollableContentHeight;
                    if (var2317 < skillLeft3.scrollableMask.height) {
                        var scrollableContent25: h2d.Layers;
                        scrollableContent25 = skillLeft3.scrollableContent;
                        scrollableContent25.posChanged = true;
                        scrollableContent25.y = skillLeft3.scrollableMask.height - skillLeft3.scrollableContentHeight;
                    }
                }
                var skillRight3: NewItemDesc;
                skillRight3 = this.skillRight;
                var var2330: Bool;
                if (skillRight3.scrollableMask == null) {
                    var2330 = false;
                } else {
                    var2330 = skillRight3.scrollableContentHeight > skillRight3.scrollableMask.height;
                }
                if (var2330) {
                    var scrollableContent26: h2d.Layers;
                    scrollableContent26 = skillRight3.scrollableContent;
                    var var2342: Float;
                    var2342 = scrollableContent26.y + Std.int(skillRight3.get_pixelScale() * 5.0);
                    scrollableContent26.posChanged = true;
                    scrollableContent26.y = var2342;
                    var scrollableContentY9: Float;
                    scrollableContentY9 = skillRight3.scrollableContent.y;
                    if (scrollableContentY9 > 0.0) {
                        var scrollableContent27: h2d.Layers;
                        scrollableContent27 = skillRight3.scrollableContent;
                        scrollableContent27.posChanged = true;
                        scrollableContent27.y = 0.0;
                    }
                    var var2353: Float;
                    var2353 = skillRight3.scrollableContent.y + skillRight3.scrollableContentHeight;
                    if (var2353 < skillRight3.scrollableMask.height) {
                        var scrollableContent28: h2d.Layers;
                        scrollableContent28 = skillRight3.scrollableContent;
                        scrollableContent28.posChanged = true;
                        scrollableContent28.y = skillRight3.scrollableMask.height - skillRight3.scrollableContentHeight;
                    }
                }
                var amulet3: NewItemDesc;
                amulet3 = this.amulet;
                var var2366: Bool;
                if (amulet3.scrollableMask == null) {
                    var2366 = false;
                } else {
                    var2366 = amulet3.scrollableContentHeight > amulet3.scrollableMask.height;
                }
                if (var2366) {
                    var scrollableContent29: h2d.Layers;
                    scrollableContent29 = amulet3.scrollableContent;
                    var var2378: Float;
                    var2378 = scrollableContent29.y + Std.int(amulet3.get_pixelScale() * 5.0);
                    scrollableContent29.posChanged = true;
                    scrollableContent29.y = var2378;
                    var scrollableContentY10: Float;
                    scrollableContentY10 = amulet3.scrollableContent.y;
                    if (scrollableContentY10 > 0.0) {
                        var scrollableContent30: h2d.Layers;
                        scrollableContent30 = amulet3.scrollableContent;
                        scrollableContent30.posChanged = true;
                        scrollableContent30.y = 0.0;
                    }
                    var var2389: Float;
                    var2389 = amulet3.scrollableContent.y + amulet3.scrollableContentHeight;
                    if (var2389 < amulet3.scrollableMask.height) {
                        var scrollableContent31: h2d.Layers;
                        scrollableContent31 = amulet3.scrollableContent;
                        scrollableContent31.posChanged = true;
                        scrollableContent31.y = amulet3.scrollableMask.height - amulet3.scrollableContentHeight;
                    }
                }
            }
            var controller21: tool.Controller.ControllerAccess = this.controller;
            var var2480: Bool;
            if (!controller21.manualLock && !controller21.parent.isLocked && (controller21.parent.exclusiveId == null || controller21.parent.exclusiveId == controller21.id) && !(Sys.time() < controller21.parent.suspendTimer)) {
                var parent18: tool.Controller;
                parent18 = controller21.parent;
                if (!parent18.padIsDown(parent18.get_bindings().padA[34]) && !parent18.padIsDown(parent18.get_bindings().padB[34]) && !parent18.padIsDown(parent18.get_bindings().padC[34])) {
                    var var2441: Int;
                    var2441 = parent18.get_bindings().primary[34];
                    var var2451: Bool;
                    if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var2441 >= 0) {
                        var2451 = hxd.Key.isDown(var2441);
                    } else {
                        var2451 = false;
                    }
                    var var2465: Bool;
                    if (!var2451) {
                        var var2455: Int;
                        var2455 = parent18.get_bindings().secondary[34];
                        if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var2455 >= 0) {
                            var2465 = hxd.Key.isDown(var2455);
                        } else {
                            var2465 = false;
                        }
                    } else {
                        var2465 = true;
                    }
                    if (!var2465) {
                        var var2469: Int;
                        var2469 = parent18.get_bindings().third[34];
                        var var2479: Bool;
                        if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var2469 >= 0) {
                            var2479 = hxd.Key.isDown(var2469);
                        } else {
                            var2479 = false;
                        }
                        var2480 = var2479;
                    } else {
                        var2480 = true;
                    }
                } else {
                    var2480 = true;
                }
            } else {
                var2480 = false;
            }
            if (var2480) {
                this.startSwapBackpack();
            }
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var2562: Bool;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                var parent19: tool.Controller;
                parent19 = controller5.parent;
                if (!parent19.padIsPressed(parent19.get_bindings().padA[26]) && !parent19.padIsPressed(parent19.get_bindings().padB[26]) && !parent19.padIsPressed(parent19.get_bindings().padC[26])) {
                    var var2524: Int;
                    var2524 = parent19.get_bindings().primary[26];
                    var var2534: Bool;
                    if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var2524 >= 0) {
                        var2534 = hxd.Key.isPressed(var2524);
                    } else {
                        var2534 = false;
                    }
                    var var2548: Bool;
                    if (!var2534) {
                        var var2538: Int;
                        var2538 = parent19.get_bindings().secondary[26];
                        if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var2538 >= 0) {
                            var2548 = hxd.Key.isPressed(var2538);
                        } else {
                            var2548 = false;
                        }
                    } else {
                        var2548 = true;
                    }
                    if (!var2548) {
                        var var2552: Int;
                        var2552 = parent19.get_bindings().third[26];
                        if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var2552 >= 0) {
                            var96 = hxd.Key.isPressed(var2552);
                        } else {
                            var96 = false;
                        }
                        var2562 = var96;
                    } else {
                        var2562 = true;
                    }
                } else {
                    var2562 = true;
                }
            } else {
                var2562 = false;
            }
            var var102: Bool;
            if (!var2562) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var var2569: Int;
                var2569 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks3: Array<Int>;
                cameraSticks3 = controller6.getCameraSticks(true);
                var rightDeadZone4: Null<Float>;
                rightDeadZone4 = controller6.rightDeadZone;
                var var2588: Float;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    var parent20: tool.Controller;
                    parent20 = controller6.parent;
                    var var2593: Int;
                    var2593 = parent20.get_bindings().primary[31];
                    var var2603: Bool;
                    if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var2593 >= 0) {
                        var2603 = hxd.Key.isDown(var2593);
                    } else {
                        var2603 = false;
                    }
                    if (!var2603) {
                        var var2607: Int;
                        var2607 = parent20.get_bindings().secondary[31];
                        if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var2607 >= 0) {
                            var96 = hxd.Key.isDown(var2607);
                        } else {
                            var96 = false;
                        }
                    } else {
                        var96 = true;
                    }
                    var var100: Bool;
                    if (!var96) {
                        var var2620: Int;
                        var2620 = parent20.get_bindings().third[31];
                        if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var2620 >= 0) {
                            var100 = hxd.Key.isDown(var2620);
                        } else {
                            var100 = false;
                        }
                    } else {
                        var100 = true;
                    }
                    if (!(!var100 && !parent20.padIsDown(parent20.get_bindings().padA[31]) && !parent20.padIsDown(parent20.get_bindings().padB[31])) || parent20.padIsDown(parent20.get_bindings().padC[31])) {
                        var2588 = -1.0 * var2569;
                    } else {
                        var parent21: tool.Controller;
                        parent21 = controller6.parent;
                        var var2661: Int;
                        var2661 = parent21.get_bindings().primary[29];
                        var var2671: Bool;
                        if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2661 >= 0) {
                            var2671 = hxd.Key.isDown(var2661);
                        } else {
                            var2671 = false;
                        }
                        var var101: Bool;
                        if (!var2671) {
                            var var2675: Int;
                            var2675 = parent21.get_bindings().secondary[29];
                            if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2675 >= 0) {
                                var101 = hxd.Key.isDown(var2675);
                            } else {
                                var101 = false;
                            }
                        } else {
                            var101 = true;
                        }
                        if (!var101) {
                            var var2688: Int;
                            var2688 = parent21.get_bindings().third[29];
                            if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2688 >= 0) {
                                var102 = hxd.Key.isDown(var2688);
                            } else {
                                var102 = false;
                            }
                        } else {
                            var102 = true;
                        }
                        if (!var102) {
                            var102 = parent21.padIsDown(parent21.get_bindings().padA[29]);
                            if (!var102) {
                                var102 = parent21.padIsDown(parent21.get_bindings().padB[29]);
                                if (var102 || parent21.padIsDown(parent21.get_bindings().padC[29])) {
                                    var2588 = 1.0 * var2569;
                                } else {
                                    if (controller6.parent.gc == null) {
                                        var2588 = 0.0;
                                    } else {
                                        var var2725: Float;
                                        var2725 = 0.0;
                                        for (var2729 in cameraSticks3) {
                                            var parent22: tool.Controller;
                                            parent22 = controller6.parent;
                                            var parentGc3: GamePad;
                                            parentGc3 = controller6.parent.gc;
                                            var var2736: Float;
                                            if (rightDeadZone4 == null) {
                                                var2736 = -1.0;
                                            } else {
                                                var var2737: Float;
                                                var2737 = cast(rightDeadZone4, Float);
                                                var2736 = (var2737 < 0.0 ? 0.0 : (var2737 > 1.0 ? 1.0 : var2737));
                                            }
                                            var var2762: Float;
                                            if (parentGc3.device != null) {
                                                var var2744: Int;
                                                var2744 = GamePad.MAPPING[var2729];
                                                var var2754: Float;
                                                if (var2744 > -1 && var2744 < parentGc3.device.values.length) {
                                                    var device4: hxd.Pad;
                                                    device4 = parentGc3.device;
                                                    var2754 = parentGc3.device.values[var2744];
                                                } else {
                                                    var2754 = 0.0;
                                                }
                                                var var2759: Float;
                                                if (var2736 < 0.0) {
                                                    var2759 = parentGc3.deadZone;
                                                } else {
                                                    var2759 = var2736;
                                                }
                                                var2762 = (-var2759 < var2754 && var2754 < var2759 ? 0.0 : var2754);
                                            } else {
                                                var2762 = 0.0;
                                            }
                                            var2725 += var2762;
                                        }
                                        var2588 = var2725 * var2569;
                                    }
                                }
                            } else {
                                var2588 = 1.0 * var2569;
                            }
                        } else {
                            var2588 = 1.0 * var2569;
                        }
                    }
                } else {
                    var2588 = 0.0;
                }
                if (var2588 >= 0.5) {
                    var lastDy2: Float;
                    lastDy2 = this.lastDy;
                    var96 = (lastDy2 < 0.0 ? -lastDy2 : lastDy2) <= 0.3;
                } else {
                    var96 = false;
                }
            } else {
                var96 = true;
            }
            if (var96) {
                if (!this.movedLastFrame) {
                    this.perkPage--;
                    if (this.perkPage < 0) {
                        this.perkPage = this.getPerkPagesCount() - 1;
                    }
                    this.reflowPerks();
                    this.movedLastFrame = true;
                }
            } else {
                var controller22: tool.Controller.ControllerAccess;
                controller22 = this.controller;
                var96 = controller22.manualLock;
                var var2853: Bool;
                if (!var96 && !controller22.parent.isLocked && (controller22.parent.exclusiveId == null || controller22.parent.exclusiveId == controller22.id) && !(Sys.time() < controller22.parent.suspendTimer)) {
                    var parent23: tool.Controller;
                    parent23 = controller22.parent;
                    var96 = parent23.padIsPressed(parent23.get_bindings().padA[27]);
                    if (!var96) {
                        var96 = parent23.padIsPressed(parent23.get_bindings().padB[27]);
                        if (!var96) {
                            var96 = parent23.padIsPressed(parent23.get_bindings().padC[27]);
                            if (!var96) {
                                var var2815: Int;
                                var2815 = parent23.get_bindings().primary[27];
                                if (parent23.mode & tool.Controller.ENABLE_KEY != 0 && var2815 >= 0) {
                                    var96 = hxd.Key.isPressed(var2815);
                                } else {
                                    var96 = false;
                                }
                                var var2838: Bool;
                                if (!var96) {
                                    var var2828: Int;
                                    var2828 = parent23.get_bindings().secondary[27];
                                    if (parent23.mode & tool.Controller.ENABLE_KEY != 0 && var2828 >= 0) {
                                        var2838 = hxd.Key.isPressed(var2828);
                                    } else {
                                        var2838 = false;
                                    }
                                } else {
                                    var2838 = true;
                                }
                                if (!var2838) {
                                    var var2842: Int;
                                    var2842 = parent23.get_bindings().third[27];
                                    var var2852: Bool;
                                    if (parent23.mode & tool.Controller.ENABLE_KEY != 0 && var2842 >= 0) {
                                        var2852 = hxd.Key.isPressed(var2842);
                                    } else {
                                        var2852 = false;
                                    }
                                    var2853 = var2852;
                                } else {
                                    var2853 = true;
                                }
                            } else {
                                var2853 = true;
                            }
                        } else {
                            var2853 = true;
                        }
                    } else {
                        var2853 = true;
                    }
                } else {
                    var2853 = false;
                }
                var var3058: Bool;
                if (!var2853) {
                    var controller7: tool.Controller.ControllerAccess;
                    controller7 = this.controller;
                    var var2858: Int;
                    var2858 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks4: Array<Int>;
                    cameraSticks4 = controller7.getCameraSticks(true);
                    var rightDeadZone5: Null<Float>;
                    rightDeadZone5 = controller7.rightDeadZone;
                    var96 = controller7.manualLock;
                    var var2874: Float;
                    if (!var96 && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                        var parent24: tool.Controller;
                        parent24 = controller7.parent;
                        var var2879: Int;
                        var2879 = parent24.get_bindings().primary[31];
                        if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var2879 >= 0) {
                            var96 = hxd.Key.isDown(var2879);
                        } else {
                            var96 = false;
                        }
                        var var2902: Bool;
                        if (!var96) {
                            var var2892: Int;
                            var2892 = parent24.get_bindings().secondary[31];
                            if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var2892 >= 0) {
                                var2902 = hxd.Key.isDown(var2892);
                            } else {
                                var2902 = false;
                            }
                        } else {
                            var2902 = true;
                        }
                        if (!var2902) {
                            var var2906: Int;
                            var2906 = parent24.get_bindings().third[31];
                            if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var2906 >= 0) {
                                var102 = hxd.Key.isDown(var2906);
                            } else {
                                var102 = false;
                            }
                        } else {
                            var102 = true;
                        }
                        if (!var102) {
                            var102 = parent24.padIsDown(parent24.get_bindings().padA[31]);
                            if (!var102) {
                                var102 = parent24.padIsDown(parent24.get_bindings().padB[31]);
                                if (var102 || parent24.padIsDown(parent24.get_bindings().padC[31])) {
                                    var2874 = -1.0 * var2858;
                                } else {
                                    var parent25: tool.Controller;
                                    parent25 = controller7.parent;
                                    var var2944: Int;
                                    var2944 = parent25.get_bindings().primary[29];
                                    if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var2944 >= 0) {
                                        var102 = hxd.Key.isDown(var2944);
                                    } else {
                                        var102 = false;
                                    }
                                    var var106: Bool;
                                    if (!var102) {
                                        var var2957: Int;
                                        var2957 = parent25.get_bindings().secondary[29];
                                        if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var2957 >= 0) {
                                            var106 = hxd.Key.isDown(var2957);
                                        } else {
                                            var106 = false;
                                        }
                                    } else {
                                        var106 = true;
                                    }
                                    var var107: Bool;
                                    if (!var106) {
                                        var var2970: Int;
                                        var2970 = parent25.get_bindings().third[29];
                                        if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var2970 >= 0) {
                                            var107 = hxd.Key.isDown(var2970);
                                        } else {
                                            var107 = false;
                                        }
                                    } else {
                                        var107 = true;
                                    }
                                    if (!(!var107 && !parent25.padIsDown(parent25.get_bindings().padA[29]) && !parent25.padIsDown(parent25.get_bindings().padB[29])) || parent25.padIsDown(parent25.get_bindings().padC[29])) {
                                        var2874 = 1.0 * var2858;
                                    } else {
                                        if (controller7.parent.gc == null) {
                                            var2874 = 0.0;
                                        } else {
                                            var var3010: Float;
                                            var3010 = 0.0;
                                            for (var3014 in cameraSticks4) {
                                                var parent26: tool.Controller;
                                                parent26 = controller7.parent;
                                                var parentGc4: GamePad;
                                                parentGc4 = controller7.parent.gc;
                                                var var3021: Float;
                                                if (rightDeadZone5 == null) {
                                                    var3021 = -1.0;
                                                } else {
                                                    var var3022: Float;
                                                    var3022 = cast(rightDeadZone5, Float);
                                                    var3021 = (var3022 < 0.0 ? 0.0 : (var3022 > 1.0 ? 1.0 : var3022));
                                                }
                                                var var3048: Float;
                                                if (parentGc4.device != null) {
                                                    var var3030: Int;
                                                    var3030 = GamePad.MAPPING[var3014];
                                                    var var3040: Float;
                                                    if (var3030 > -1 && var3030 < parentGc4.device.values.length) {
                                                        var device5: hxd.Pad;
                                                        device5 = parentGc4.device;
                                                        var3040 = parentGc4.device.values[var3030];
                                                    } else {
                                                        var3040 = 0.0;
                                                    }
                                                    var var3045: Float;
                                                    if (var3021 < 0.0) {
                                                        var3045 = parentGc4.deadZone;
                                                    } else {
                                                        var3045 = var3021;
                                                    }
                                                    var3048 = (-var3045 < var3040 && var3040 < var3045 ? 0.0 : var3040);
                                                } else {
                                                    var3048 = 0.0;
                                                }
                                                var3010 += var3048;
                                            }
                                            var2874 = var3010 * var2858;
                                        }
                                    }
                                }
                            } else {
                                var2874 = -1.0 * var2858;
                            }
                        } else {
                            var2874 = -1.0 * var2858;
                        }
                    } else {
                        var2874 = 0.0;
                    }
                    if (var2874 <= -0.5) {
                        var lastDy3: Float;
                        lastDy3 = this.lastDy;
                        var3058 = (lastDy3 < 0.0 ? -lastDy3 : lastDy3) <= 0.3;
                    } else {
                        var3058 = false;
                    }
                } else {
                    var3058 = true;
                }
                if (var3058) {
                    if (!this.movedLastFrame) {
                        this.perkPage++;
                        if (this.perkPage >= this.getPerkPagesCount()) {
                            this.perkPage = 0;
                        }
                        this.reflowPerks();
                        this.movedLastFrame = true;
                    }
                } else {
                    this.movedLastFrame = false;
                }
            }
            var controller23: tool.Controller.ControllerAccess = this.controller;
            var var3071: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks5: Array<Int> = controller23.getCameraSticks(true);
            var rightDeadZone6: Null<Float> = controller23.rightDeadZone;
            var96 = controller23.manualLock;
            var var3087: Float;
            if (!var96 && !controller23.parent.isLocked && (controller23.parent.exclusiveId == null || controller23.parent.exclusiveId == controller23.id) && !(Sys.time() < controller23.parent.suspendTimer)) {
                var parent27: tool.Controller;
                parent27 = controller23.parent;
                var var3092: Int;
                var3092 = parent27.get_bindings().primary[31];
                if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var3092 >= 0) {
                    var96 = hxd.Key.isDown(var3092);
                } else {
                    var96 = false;
                }
                var var3115: Bool;
                if (!var96) {
                    var var3105: Int;
                    var3105 = parent27.get_bindings().secondary[31];
                    if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var3105 >= 0) {
                        var3115 = hxd.Key.isDown(var3105);
                    } else {
                        var3115 = false;
                    }
                } else {
                    var3115 = true;
                }
                var var3129: Bool;
                if (!var3115) {
                    var var3119: Int;
                    var3119 = parent27.get_bindings().third[31];
                    if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var3119 >= 0) {
                        var3129 = hxd.Key.isDown(var3119);
                    } else {
                        var3129 = false;
                    }
                } else {
                    var3129 = true;
                }
                if (!(!var3129 && !parent27.padIsDown(parent27.get_bindings().padA[31]) && !parent27.padIsDown(parent27.get_bindings().padB[31])) || parent27.padIsDown(parent27.get_bindings().padC[31])) {
                    var3087 = -1.0 * var3071;
                } else {
                    var parent28: tool.Controller;
                    parent28 = controller23.parent;
                    var var3161: Int;
                    var3161 = parent28.get_bindings().primary[29];
                    var var3171: Bool;
                    if (parent28.mode & tool.Controller.ENABLE_KEY != 0 && var3161 >= 0) {
                        var3171 = hxd.Key.isDown(var3161);
                    } else {
                        var3171 = false;
                    }
                    if (!var3171) {
                        var var3175: Int;
                        var3175 = parent28.get_bindings().secondary[29];
                        if (parent28.mode & tool.Controller.ENABLE_KEY != 0 && var3175 >= 0) {
                            var102 = hxd.Key.isDown(var3175);
                        } else {
                            var102 = false;
                        }
                    } else {
                        var102 = true;
                    }
                    var var3198: Bool;
                    if (!var102) {
                        var var3188: Int;
                        var3188 = parent28.get_bindings().third[29];
                        if (parent28.mode & tool.Controller.ENABLE_KEY != 0 && var3188 >= 0) {
                            var3198 = hxd.Key.isDown(var3188);
                        } else {
                            var3198 = false;
                        }
                    } else {
                        var3198 = true;
                    }
                    if (!(!var3198 && !parent28.padIsDown(parent28.get_bindings().padA[29]) && !parent28.padIsDown(parent28.get_bindings().padB[29])) || parent28.padIsDown(parent28.get_bindings().padC[29])) {
                        var3087 = 1.0 * var3071;
                    } else {
                        if (controller23.parent.gc == null) {
                            var3087 = 0.0;
                        } else {
                            var var3229: Float;
                            var3229 = 0.0;
                            for (var3233 in cameraSticks5) {
                                var parent29: tool.Controller;
                                parent29 = controller23.parent;
                                var parentGc5: GamePad;
                                parentGc5 = controller23.parent.gc;
                                var var3240: Float;
                                if (rightDeadZone6 == null) {
                                    var3240 = -1.0;
                                } else {
                                    var var3241: Float;
                                    var3241 = cast(rightDeadZone6, Float);
                                    var3240 = (var3241 < 0.0 ? 0.0 : (var3241 > 1.0 ? 1.0 : var3241));
                                }
                                var var3268: Float;
                                if (parentGc5.device != null) {
                                    var var3249: Int;
                                    var3249 = GamePad.MAPPING[var3233];
                                    var var3260: Float;
                                    if (var3249 > -1 && var3249 < parentGc5.device.values.length) {
                                        var device6: hxd.Pad;
                                        device6 = parentGc5.device;
                                        var3260 = parentGc5.device.values[var3249];
                                    } else {
                                        var3260 = 0.0;
                                    }
                                    var var3265: Float;
                                    if (var3240 < 0.0) {
                                        var3265 = parentGc5.deadZone;
                                    } else {
                                        var3265 = var3240;
                                    }
                                    var3268 = (-var3265 < var3260 && var3260 < var3265 ? 0.0 : var3260);
                                } else {
                                    var3268 = 0.0;
                                }
                                var3229 += var3268;
                            }
                            var3087 = var3229 * var3071;
                        }
                    }
                }
            } else {
                var3087 = 0.0;
            }
            this.lastDy = var3087;
            var controller24: tool.Controller.ControllerAccess = this.controller;
            var96 = controller24.manualLock;
            var var3347: Bool;
            if (!var96 && !controller24.parent.isLocked && (controller24.parent.exclusiveId == null || controller24.parent.exclusiveId == controller24.id) && !(Sys.time() < controller24.parent.suspendTimer)) {
                var parent30: tool.Controller;
                parent30 = controller24.parent;
                var96 = parent30.padIsPressed(parent30.get_bindings().padA[14]);
                if (!var96) {
                    var96 = parent30.padIsPressed(parent30.get_bindings().padB[14]);
                    if (!var96) {
                        var96 = parent30.padIsPressed(parent30.get_bindings().padC[14]);
                        if (!var96) {
                            var var3309: Int;
                            var3309 = parent30.get_bindings().primary[14];
                            if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var3309 >= 0) {
                                var96 = hxd.Key.isPressed(var3309);
                            } else {
                                var96 = false;
                            }
                            var var3332: Bool;
                            if (!var96) {
                                var var3322: Int;
                                var3322 = parent30.get_bindings().secondary[14];
                                if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var3322 >= 0) {
                                    var3332 = hxd.Key.isPressed(var3322);
                                } else {
                                    var3332 = false;
                                }
                            } else {
                                var3332 = true;
                            }
                            if (!var3332) {
                                var var3336: Int;
                                var3336 = parent30.get_bindings().third[14];
                                var var3346: Bool;
                                if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var3336 >= 0) {
                                    var3346 = hxd.Key.isPressed(var3336);
                                } else {
                                    var3346 = false;
                                }
                                var3347 = var3346;
                            } else {
                                var3347 = true;
                            }
                        } else {
                            var3347 = true;
                        }
                    } else {
                        var3347 = true;
                    }
                } else {
                    var3347 = true;
                }
            } else {
                var3347 = false;
            }
            if (var3347) {
                if (!this.locked) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    this.options[this.curOptionId].cb();
                }
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var96 = controller8.manualLock;
                var var3437: Bool;
                if (!var96 && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    var parent31: tool.Controller;
                    parent31 = controller8.parent;
                    var96 = parent31.padIsPressed(parent31.get_bindings().padA[20]);
                    if (!var96) {
                        var96 = parent31.padIsPressed(parent31.get_bindings().padB[20]);
                        if (!var96) {
                            var96 = parent31.padIsPressed(parent31.get_bindings().padC[20]);
                            if (!var96) {
                                var var3400: Int;
                                var3400 = parent31.get_bindings().primary[20];
                                if (parent31.mode & tool.Controller.ENABLE_KEY != 0 && var3400 >= 0) {
                                    var96 = hxd.Key.isPressed(var3400);
                                } else {
                                    var96 = false;
                                }
                                var var3423: Bool;
                                if (!var96) {
                                    var var3413: Int;
                                    var3413 = parent31.get_bindings().secondary[20];
                                    if (parent31.mode & tool.Controller.ENABLE_KEY != 0 && var3413 >= 0) {
                                        var3423 = hxd.Key.isPressed(var3413);
                                    } else {
                                        var3423 = false;
                                    }
                                } else {
                                    var3423 = true;
                                }
                                if (!var3423) {
                                    var var3427: Int;
                                    var3427 = parent31.get_bindings().third[20];
                                    if (parent31.mode & tool.Controller.ENABLE_KEY != 0 && var3427 >= 0) {
                                        var102 = hxd.Key.isPressed(var3427);
                                    } else {
                                        var102 = false;
                                    }
                                    var3437 = var102;
                                } else {
                                    var3437 = true;
                                }
                            } else {
                                var3437 = true;
                            }
                        } else {
                            var3437 = true;
                        }
                    } else {
                        var3437 = true;
                    }
                } else {
                    var3437 = false;
                }
                if (var3437) {
                    if (pr.Game.ME.hero.inventory.nbWeapons >= 2) {
                        var cd7: Cooldown;
                        cd7 = this.cd;
                        cd7._setCd(33554432, 0.3 * this.cd.baseFps, null);
                        var weaLeftX: Float;
                        weaLeftX = this.weaLeft.x;
                        var weaRightX: Float;
                        weaRightX = this.weaRight.x;
                        var weaLeft4: NewItemDesc;
                        weaLeft4 = this.weaLeft;
                        this.weaLeft = this.weaRight;
                        this.weaRight = weaLeft4;
                        var tw3: Tweenie;
                        tw3 = this.tw;
                        var var116: (Void -> Dynamic);
                        var116 = () -> this.weaLeft.x;
                        var var3491: (Void -> Float);
                        if (var116 == null) {
                            var3491 = null;
                        } else {
                            var3491 = () -> cast(var116(), Float);
                        }
                        var var117: ((Dynamic) -> Void);
                        var117 = function(var1: Dynamic) {
        var arg0WeaLeft: NewItemDesc = this.weaLeft;
        arg0WeaLeft.posChanged = true;
        arg0WeaLeft.x = cast(var1, Float);
    };
                        var var118: ((Float) -> Void);
                        var118 = var117;
                        this.tw1 = tw3.create_(var3491, var118, null, weaLeftX, null, 200.0);
                        var tw4: Tweenie;
                        tw4 = this.tw;
                        var var3495: (Void -> Dynamic);
                        var3495 = () -> this.weaRight.x;
                        var var3496: (Void -> Float);
                        if (var3495 == null) {
                            var3496 = null;
                        } else {
                            var3496 = () -> cast(var3495(), Float);
                        }
                        var var3497: ((Dynamic) -> Void);
                        var3497 = function(var1: Dynamic) {
        var arg0WeaRight: NewItemDesc = this.weaRight;
        arg0WeaRight.posChanged = true;
        arg0WeaRight.x = cast(var1, Float);
    };
                        var var3498: ((Float) -> Void);
                        var3498 = var3497;
                        this.tw2 = tw4.create_(var3496, var3498, null, weaRightX, null, 200.0);
                        pr.Game.ME.hero.inventory.swapWeapons();
                        pr.Game.ME.hero.onEquipedItemsChange(true);
                        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_switch_weapon.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    }
                } else {
                    var controller9: tool.Controller.ControllerAccess;
                    controller9 = this.controller;
                    var102 = controller9.manualLock;
                    var var3594: Bool;
                    if (!var102 && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                        var parent32: tool.Controller;
                        parent32 = controller9.parent;
                        var102 = parent32.padIsPressed(parent32.get_bindings().padA[21]);
                        if (!var102) {
                            var102 = parent32.padIsPressed(parent32.get_bindings().padB[21]);
                            if (!var102) {
                                var102 = parent32.padIsPressed(parent32.get_bindings().padC[21]);
                                if (!var102) {
                                    var var3556: Int;
                                    var3556 = parent32.get_bindings().primary[21];
                                    if (parent32.mode & tool.Controller.ENABLE_KEY != 0 && var3556 >= 0) {
                                        var102 = hxd.Key.isPressed(var3556);
                                    } else {
                                        var102 = false;
                                    }
                                    var var3579: Bool;
                                    if (!var102) {
                                        var var3569: Int;
                                        var3569 = parent32.get_bindings().secondary[21];
                                        if (parent32.mode & tool.Controller.ENABLE_KEY != 0 && var3569 >= 0) {
                                            var3579 = hxd.Key.isPressed(var3569);
                                        } else {
                                            var3579 = false;
                                        }
                                    } else {
                                        var3579 = true;
                                    }
                                    if (!var3579) {
                                        var var3583: Int;
                                        var3583 = parent32.get_bindings().third[21];
                                        var var3593: Bool;
                                        if (parent32.mode & tool.Controller.ENABLE_KEY != 0 && var3583 >= 0) {
                                            var3593 = hxd.Key.isPressed(var3583);
                                        } else {
                                            var3593 = false;
                                        }
                                        var3594 = var3593;
                                    } else {
                                        var3594 = true;
                                    }
                                } else {
                                    var3594 = true;
                                }
                            } else {
                                var3594 = true;
                            }
                        } else {
                            var3594 = true;
                        }
                    } else {
                        var3594 = false;
                    }
                    if (var3594) {
                        var cd8: Cooldown;
                        cd8 = this.cd;
                        cd8._setCd(33554432, 0.3 * this.cd.baseFps, null);
                        var skillLeftX: Float;
                        skillLeftX = this.skillLeft.x;
                        var skillRightX: Float;
                        skillRightX = this.skillRight.x;
                        var skillLeft4: NewItemDesc;
                        skillLeft4 = this.skillLeft;
                        this.skillLeft = this.skillRight;
                        this.skillRight = skillLeft4;
                        var tw5: Tweenie;
                        tw5 = this.tw;
                        var var3649: (Void -> Dynamic);
                        var3649 = () -> this.skillLeft.x;
                        var var3650: (Void -> Float);
                        if (var3649 == null) {
                            var3650 = null;
                        } else {
                            var3650 = () -> cast(var3649(), Float);
                        }
                        var var3651: ((Dynamic) -> Void);
                        var3651 = function(var1: Dynamic) {
        var arg0SkillLeft: NewItemDesc = this.skillLeft;
        arg0SkillLeft.posChanged = true;
        arg0SkillLeft.x = cast(var1, Float);
    };
                        var var3652: ((Float) -> Void);
                        var3652 = var3651;
                        this.tw1 = tw5.create_(var3650, var3652, null, skillLeftX, null, 200.0);
                        var tw6: Tweenie;
                        tw6 = this.tw;
                        var var3660: (Void -> Dynamic);
                        var3660 = () -> this.skillRight.x;
                        var var3661: (Void -> Float);
                        if (var3660 == null) {
                            var3661 = null;
                        } else {
                            var3661 = () -> cast(var3660(), Float);
                        }
                        var var3662: ((Dynamic) -> Void);
                        var3662 = function(var1: Dynamic) {
        var arg0SkillRight: NewItemDesc = this.skillRight;
        arg0SkillRight.posChanged = true;
        arg0SkillRight.x = cast(var1, Float);
    };
                        var var3663: ((Float) -> Void);
                        var3663 = var3662;
                        this.tw2 = tw6.create_(var3661, var3663, null, skillRightX, null, 200.0);
                        pr.Game.ME.hero.inventory.swapSkills();
                        pr.Game.ME.hero.onEquipedItemsChange(true);
                        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_switch_active.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    } else {
                        var controller10: tool.Controller.ControllerAccess;
                        controller10 = this.controller;
                        var var3766: Bool;
                        if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                            var parent33: tool.Controller;
                            parent33 = controller10.parent;
                            if (!parent33.padIsPressed(parent33.get_bindings().padA[16]) && !parent33.padIsPressed(parent33.get_bindings().padB[16]) && !parent33.padIsPressed(parent33.get_bindings().padC[16])) {
                                var var3729: Int;
                                var3729 = parent33.get_bindings().primary[16];
                                var var3739: Bool;
                                if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var3729 >= 0) {
                                    var3739 = hxd.Key.isPressed(var3729);
                                } else {
                                    var3739 = false;
                                }
                                var var127: Bool;
                                if (!var3739) {
                                    var var3743: Int;
                                    var3743 = parent33.get_bindings().secondary[16];
                                    if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var3743 >= 0) {
                                        var127 = hxd.Key.isPressed(var3743);
                                    } else {
                                        var127 = false;
                                    }
                                } else {
                                    var127 = true;
                                }
                                if (!var127) {
                                    var var3756: Int;
                                    var3756 = parent33.get_bindings().third[16];
                                    var var128: Bool;
                                    if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var3756 >= 0) {
                                        var128 = hxd.Key.isPressed(var3756);
                                    } else {
                                        var128 = false;
                                    }
                                    var3766 = var128;
                                } else {
                                    var3766 = true;
                                }
                            } else {
                                var3766 = true;
                            }
                        } else {
                            var3766 = false;
                        }
                        var var3847: Bool;
                        if (!var3766) {
                            var controller11: tool.Controller.ControllerAccess;
                            controller11 = this.controller;
                            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                                var parent34: tool.Controller;
                                parent34 = controller11.parent;
                                if (!parent34.padIsPressed(parent34.get_bindings().padA[8]) && !parent34.padIsPressed(parent34.get_bindings().padB[8]) && !parent34.padIsPressed(parent34.get_bindings().padC[8])) {
                                    var var3810: Int;
                                    var3810 = parent34.get_bindings().primary[8];
                                    var var3820: Bool;
                                    if (parent34.mode & tool.Controller.ENABLE_KEY != 0 && var3810 >= 0) {
                                        var3820 = hxd.Key.isPressed(var3810);
                                    } else {
                                        var3820 = false;
                                    }
                                    var var3833: Bool;
                                    if (!var3820) {
                                        var var3824: Int;
                                        var3824 = parent34.get_bindings().secondary[8];
                                        if (parent34.mode & tool.Controller.ENABLE_KEY != 0 && var3824 >= 0) {
                                            var3833 = hxd.Key.isPressed(var3824);
                                        } else {
                                            var3833 = false;
                                        }
                                    } else {
                                        var3833 = true;
                                    }
                                    if (!var3833) {
                                        var var3837: Int;
                                        var3837 = parent34.get_bindings().third[8];
                                        var var130: Bool;
                                        if (parent34.mode & tool.Controller.ENABLE_KEY != 0 && var3837 >= 0) {
                                            var130 = hxd.Key.isPressed(var3837);
                                        } else {
                                            var130 = false;
                                        }
                                        var3847 = var130;
                                    } else {
                                        var3847 = true;
                                    }
                                } else {
                                    var3847 = true;
                                }
                            } else {
                                var3847 = false;
                            }
                        } else {
                            var3847 = true;
                        }
                        if (var3847) {
                            this.shouldClose = true;
                        }
                    }
                }
            }
            if (this.shouldClose) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                var tw7: Tweenie;
                tw7 = this.tw;
                var var3864: (Void -> Dynamic);
                var3864 = () -> this.root.alpha;
                var var3865: (Void -> Float);
                if (var3864 == null) {
                    var3865 = null;
                } else {
                    var3865 = () -> cast(var3864(), Float);
                }
                var var3866: ((Dynamic) -> Void);
                var3866 = (var1) -> this.root.alpha = cast(var1, Float);
                var var3867: ((Float) -> Void);
                var3867 = var3866;
                tw7.create_(var3865, var3867, cast 1, 0.0, null, 100.0).onEnd = () -> this.destroyed = true;
                if (this.controller != null) {
                    this.controller.dispose();
                }
                this.controller = null;
                if (Options.ME == null && pr.Game.ME != null && !Main.ME.isLoading) {
                    pr.Game.ME.resume();
                    pr.Game.ME.hud.refresh();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var15: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var19: Float = 0.2 * Math.cos(var15 * cast(v02, Float));
        this.selection.alpha = 0.8 + var19;
    }

    public static function __anon_37781(_arg: tool.Result): Void {
    }

    public static function __anon_37787(_arg: tool.Result): Void {
    }
}
