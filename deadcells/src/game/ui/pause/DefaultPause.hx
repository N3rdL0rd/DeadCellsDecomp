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
        var fn: ((Float) -> Void);
        this.shouldClose = false;
        this.showHUDonClose = true;
        this.perks = ([] : Array<{ var bmp: h2d.Bitmap; var f: h2d.Flow; var l: HSprite; var t: Text; }>);
        this.lastDy = 0.0;
        this.perkPage = 0;
        super();
        tool.DLC.installMaskCacheDirty = true;
        SynergyUIHandler.resetIncludedAndExcluded();
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        var controller: tool.Controller = Boot.ME.controller;
        this.controller = controller.createAccess("pause", true);
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.1 * this.cd.baseFps, false, null);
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
        this.botMenu.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.botMenu.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.root.addChildAt(this.botMenu, 2);
        this.tierBar = new TierBar(null, 18, 14, true);
        this.tierBar.brutalityTier.setValue(pr.Game.ME.hero.brutalityTier, false);
        this.tierBar.tacticTier.setValue(pr.Game.ME.hero.tacticTier, false);
        this.tierBar.survivalTier.setValue(pr.Game.ME.hero.survivalTier, false);
        this.botMenu.addChild(this.tierBar);
        this.options = ([] : Array<{ var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; }>);
        this.curOptionId = 0;
        var makeText5: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Retour", null), null, true, this.botMenu);
        makeText5.set_textAlign(h2d.Text.Align.Center);
        var interactive: h2d.Interactive = new h2d.Interactive(makeText5.get_textWidth(), makeText5.get_textHeight(), makeText5, null);
        var menuBack: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText5, inter: interactive, cb: function() {
                var controller: (Void -> Float);
                var fn2: ((Float) -> Void);
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                var arg0Tw: Tweenie = this.tw;
                arg0Tw.create_(function(): Dynamic { return this.root.alpha; }, function(alpha: Dynamic): Void { this.root.alpha = cast(alpha, Float); }, cast 1, 0.0, null, 100.0).onEnd = function(): Void { this.destroyed = true; };
                if (this.controller != null) {
                    this.controller.dispose();
                }
                this.controller = null;
                if (Options.ME == null && pr.Game.ME != null && !Main.ME.isLoading) {
                    pr.Game.ME.resume();
                    pr.Game.ME.hud.refresh();
                }
            } };
        this.options.push(menuBack);
        interactive.onClick = function(alpha: hxd.Event) {
            if (this.locked) {
                return;
            }
            if (!this.locked) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        var enumParam: String;
        interactive.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var index: Int = this.options.indexOf(menuBack, null);
            var options = this.options;
            if (index == options.length) {
                index = 0;
            }
            if (index < 0) {
                index = this.options.length - 1;
            }
            if (this.curOptionId != index) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = index;
            var globalToLocal: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var x: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var y: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var value: Null<Float> = 1.0;
                if (value == null) {
                    value = 1.0;
                }
                var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (n >> 16 & 255) / 255.0;
                selectionColor.y = (n >> 8 & 255) / 255.0;
                selectionColor.z = (n & 255) / 255.0;
                selectionColor.w = (n >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var color: h3d.Vector = this.selection.color;
                var value2: Null<Float> = 1.0;
                if (value2 == null) {
                    value2 = 1.0;
                }
                var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 16777215;
                color.x = (n2 >> 16 & 255) / 255.0;
                color.y = (n2 >> 8 & 255) / 255.0;
                color.z = (n2 & 255) / 255.0;
                color.w = (n2 >>> 24) / 255.0;
            }
            var selection2: HSprite = this.selection;
            selection2.x = x;
            var selection3: HSprite = this.selection;
            selection3.y = y;
            return;
        };
        this.btnBack = makeText5;
        var makeText2: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Infos", null), null, true, this.botMenu);
        makeText2.set_textAlign(h2d.Text.Align.Center);
        var interactive2: h2d.Interactive = new h2d.Interactive(makeText2.get_textWidth(), makeText2.get_textHeight(), makeText2, null);
        var info: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText2, inter: interactive2, cb: function() {
                this.root.set_visible(false);
                new GameInfos(this);
            } };
        this.options.push(info);
        interactive2.onClick = function(alpha: hxd.Event) {
            if (this.locked) {
                return;
            }
            if (!this.locked) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        interactive2.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var index: Int = this.options.indexOf(info, null);
            var options = this.options;
            if (index == options.length) {
                index = 0;
            }
            if (index < 0) {
                index = this.options.length - 1;
            }
            if (this.curOptionId != index) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = index;
            var globalToLocal: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var x: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var y: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var value: Null<Float> = 1.0;
                if (value == null) {
                    value = 1.0;
                }
                var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (n >> 16 & 255) / 255.0;
                selectionColor.y = (n >> 8 & 255) / 255.0;
                selectionColor.z = (n & 255) / 255.0;
                selectionColor.w = (n >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var color: h3d.Vector = this.selection.color;
                var value2: Null<Float> = 1.0;
                if (value2 == null) {
                    value2 = 1.0;
                }
                var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 16777215;
                color.x = (n2 >> 16 & 255) / 255.0;
                color.y = (n2 >> 8 & 255) / 255.0;
                color.z = (n2 & 255) / 255.0;
                color.w = (n2 >>> 24) / 255.0;
            }
            var selection2: HSprite = this.selection;
            selection2.x = x;
            var selection3: HSprite = this.selection;
            selection3.y = y;
            return;
        };
        this.btnInfos = makeText2;
        var makeText3: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Options", null), null, true, this.botMenu);
        makeText3.set_textAlign(h2d.Text.Align.Center);
        var interactive3: h2d.Interactive = new h2d.Interactive(makeText3.get_textWidth(), makeText3.get_textHeight(), makeText3, null);
        var info2: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText3, inter: interactive3, cb: function() {
                this.root.set_visible(false);
                new Options(this, null, null);
            } };
        this.options.push(info2);
        interactive3.onClick = function(alpha: hxd.Event) {
            if (this.locked) {
                return;
            }
            if (!this.locked) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        interactive3.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var index: Int = this.options.indexOf(info2, null);
            var options = this.options;
            if (index == options.length) {
                index = 0;
            }
            if (index < 0) {
                index = this.options.length - 1;
            }
            if (this.curOptionId != index) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = index;
            var globalToLocal: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var x: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var y: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var value: Null<Float> = 1.0;
                if (value == null) {
                    value = 1.0;
                }
                var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (n >> 16 & 255) / 255.0;
                selectionColor.y = (n >> 8 & 255) / 255.0;
                selectionColor.z = (n & 255) / 255.0;
                selectionColor.w = (n >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var color: h3d.Vector = this.selection.color;
                var value2: Null<Float> = 1.0;
                if (value2 == null) {
                    value2 = 1.0;
                }
                var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 16777215;
                color.x = (n2 >> 16 & 255) / 255.0;
                color.y = (n2 >> 8 & 255) / 255.0;
                color.z = (n2 & 255) / 255.0;
                color.w = (n2 >>> 24) / 255.0;
            }
            var selection2: HSprite = this.selection;
            selection2.x = x;
            var selection3: HSprite = this.selection;
            selection3.y = y;
            return;
        };
        this.btnOptions = makeText3;
        if (!pr.Game.ME.isScoring() || pr.Game.ME.scoring == null || pr.Game.ME.scoring.startedWithAssistMode != false) {
            var makeText4: Text = Assets.makeText(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null), null, true, this.botMenu);
            makeText4.set_textAlign(h2d.Text.Align.Center);
            var interactive4: h2d.Interactive = new h2d.Interactive(makeText4.get_textWidth(), makeText4.get_textHeight(), makeText4, null);
            var info3: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText4, inter: interactive4, cb: function() {
                    this.root.set_visible(false);
                    new AssistMode(this);
                } };
            this.options.push(info3);
            interactive4.onClick = function(alpha: hxd.Event) {
                if (this.locked) {
                    return;
                }
                if (!this.locked) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    this.options[this.curOptionId].cb();
                }
            };
            interactive4.onOver = (op) -> {
                if (this.locked) {
                    return;
                }
                var index: Int = this.options.indexOf(info3, null);
                var options = this.options;
                if (index == options.length) {
                    index = 0;
                }
                if (index < 0) {
                    index = this.options.length - 1;
                }
                if (this.curOptionId != index) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                }
                this.curOptionId = index;
                var globalToLocal: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var x: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var y: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                    var selectionColor: h3d.Vector = this.selection.color;
                    var value: Null<Float> = 1.0;
                    if (value == null) {
                        value = 1.0;
                    }
                    var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 10060031;
                    selectionColor.x = (n >> 16 & 255) / 255.0;
                    selectionColor.y = (n >> 8 & 255) / 255.0;
                    selectionColor.z = (n & 255) / 255.0;
                    selectionColor.w = (n >>> 24) / 255.0;
                    this.options[this.curOptionId].t.set_textColor(10060031);
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var color: h3d.Vector = this.selection.color;
                    var value2: Null<Float> = 1.0;
                    if (value2 == null) {
                        value2 = 1.0;
                    }
                    var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 16777215;
                    color.x = (n2 >> 16 & 255) / 255.0;
                    color.y = (n2 >> 8 & 255) / 255.0;
                    color.z = (n2 & 255) / 255.0;
                    color.w = (n2 >>> 24) / 255.0;
                }
                var selection2: HSprite = this.selection;
                selection2.x = x;
                var selection3: HSprite = this.selection;
                selection3.y = y;
                return;
            };
            this.btnAssist = makeText4;
            if (Main.ME.options.assistMode.enabled) {
                this.btnAssist.set_textColor(10060031);
            }
        }
        var makeText6: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Recommencer", null), null, true, this.botMenu);
        makeText6.set_textAlign(h2d.Text.Align.Center);
        var interactive6: h2d.Interactive = new h2d.Interactive(makeText6.get_textWidth(), makeText6.get_textHeight(), makeText6, null);
        var menuStart: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText6, inter: interactive6, cb: function() {
                var isScoring: Bool = pr.Game.ME != null && pr.Game.ME.isScoring();
                var confirmText: String = GetText.inlineL113(Lang.t, "Abandonner la partie en cours ?", null);
                if (!isScoring) {
                    confirmText = (confirmText : LocaleString).add((Lang.t.untranslated("\n\n") : LocaleString).add(GetText.inlineL113(Lang.t, "(La progression auprès du Collecteur et les Runes seront conservés)", null)));
                }
                var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_start.wav", hxd.res.Sound); }) : hxd.res.Sound);
                new Confirmation(this, confirmText, () -> {
                    var cd2: LaunchMode;
                    if (isScoring) {
                        var baseFlags = 0; var ef = baseFlags | 2;
                        tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, function(_arg: tool.Result): Void {
                        });
                    }
                    this.destroyed = true;
                    Audio.ME.stopMusic(0.3);
                    Main.ME.writeSave();
                    Main.ME.launchGame(isScoring ? LaunchMode.NewScoringGame : LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode),null,null);
                    return;
                }, function():Void { this.locked = false; }, null, null, loadCache);
                this.locked = true;
            } };
        this.options.push(menuStart);
        interactive6.onClick = function(alpha: hxd.Event) {
            if (this.locked) {
                return;
            }
            if (!this.locked) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        interactive6.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var index: Int = this.options.indexOf(menuStart, null);
            var options = this.options;
            if (index == options.length) {
                index = 0;
            }
            if (index < 0) {
                index = this.options.length - 1;
            }
            if (this.curOptionId != index) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = index;
            var globalToLocal: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var x: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var y: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var value: Null<Float> = 1.0;
                if (value == null) {
                    value = 1.0;
                }
                var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (n >> 16 & 255) / 255.0;
                selectionColor.y = (n >> 8 & 255) / 255.0;
                selectionColor.z = (n & 255) / 255.0;
                selectionColor.w = (n >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var color: h3d.Vector = this.selection.color;
                var value2: Null<Float> = 1.0;
                if (value2 == null) {
                    value2 = 1.0;
                }
                var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 16777215;
                color.x = (n2 >> 16 & 255) / 255.0;
                color.y = (n2 >> 8 & 255) / 255.0;
                color.z = (n2 & 255) / 255.0;
                color.w = (n2 >>> 24) / 255.0;
            }
            var selection2: HSprite = this.selection;
            selection2.x = x;
            var selection3: HSprite = this.selection;
            selection3.y = y;
            return;
        };
        this.btnRetry = makeText6;
        var makeText7: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Quitter", null), null, true, this.botMenu);
        makeText7.set_textAlign(h2d.Text.Align.Center);
        var interactive5: h2d.Interactive = new h2d.Interactive(makeText7.get_textWidth(), makeText7.get_textHeight(), makeText7, null);
        var info4: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText7, inter: interactive5, cb: function() {
                new Confirmation(this, GetText.inlineL113(Lang.t, "Voulez vous retourner à l'écran titre ?", null), function() {
                    Main.ME.writeSave();
                    if (pr.Game.ME.isScoring()) {
                        var baseFlags = 0; var ef = baseFlags | 2;
                        tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, function(_arg: tool.Result): Void {
                        });
                    }
                    this.destroyed = true;
                    Main.ME.transition(null, () -> new TitleScreen(null), (null:Null<Float>), null);
                }, function():Void { this.locked = false; }, null, null, null);
                this.locked = true;
            } };
        this.options.push(info4);
        interactive5.onClick = function(alpha: hxd.Event) {
            if (this.locked) {
                return;
            }
            if (!this.locked) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        interactive5.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var index: Int = this.options.indexOf(info4, null);
            var options = this.options;
            if (index == options.length) {
                index = 0;
            }
            if (index < 0) {
                index = this.options.length - 1;
            }
            if (this.curOptionId != index) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = index;
            var globalToLocal: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var x: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var y: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var value: Null<Float> = 1.0;
                if (value == null) {
                    value = 1.0;
                }
                var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (n >> 16 & 255) / 255.0;
                selectionColor.y = (n >> 8 & 255) / 255.0;
                selectionColor.z = (n & 255) / 255.0;
                selectionColor.w = (n >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var color: h3d.Vector = this.selection.color;
                var value2: Null<Float> = 1.0;
                if (value2 == null) {
                    value2 = 1.0;
                }
                var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 16777215;
                color.x = (n2 >> 16 & 255) / 255.0;
                color.y = (n2 >> 8 & 255) / 255.0;
                color.z = (n2 & 255) / 255.0;
                color.w = (n2 >>> 24) / 255.0;
            }
            var selection2: HSprite = this.selection;
            selection2.x = x;
            var selection3: HSprite = this.selection;
            selection3.y = y;
            return;
        };
        this.btnQuit = makeText7;
        var n3: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "selectMid", n3);
        if (zzParent != null) {
            zzParent.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.selection = hSprite;
        this.root.addChildAt(this.selection, 1);
        this.flowMiddleWea = new h2d.Flow(null);
        this.flowMiddleWea.set_isVertical(true);
        this.flowMiddleWea.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.root.addChildAt(this.flowMiddleWea, 2);
        var n4: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 0;
        var centerFactorY2: Null<Float> = cast 0;
        var zzSmooth1: Null<Bool> = null;
        var flowMiddleWea2: h2d.Object = this.flowMiddleWea;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrow", n4);
        if (flowMiddleWea2 != null) {
            flowMiddleWea2.addChild(hSprite4);
        }
        var pivot3: SpritePivot = hSprite4.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite4.smooth = zzSmooth1;
        }
        this.arrowTopWea = hSprite4;
        this.ciSwapWea = ControlIcon.action(20, cast 0, cast 0, this.flowMiddleWea);
        this.ciSwapWea.onSync = this.onResize;
        var n5: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 0;
        var centerFactorY3: Null<Float> = cast 0;
        var zzSmooth2: Null<Bool> = null;
        var flowMiddleWea3: h2d.Object = this.flowMiddleWea;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "arrowReverse", n5);
        if (flowMiddleWea3 != null) {
            flowMiddleWea3.addChild(hSprite5);
        }
        var pivot4: SpritePivot = hSprite5.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite5.smooth = zzSmooth2;
        }
        this.arrowBotWea = hSprite5;
        this.flowMiddleSki = new h2d.Flow(null);
        this.flowMiddleSki.set_isVertical(true);
        this.flowMiddleSki.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.root.addChildAt(this.flowMiddleSki, 2);
        var n6: Null<Int> = 0;
        var centerFactorX4: Null<Float> = cast 0;
        var centerFactorY4: Null<Float> = cast 0;
        var zzSmooth3: Null<Bool> = null;
        var flowMiddleSki2: h2d.Object = this.flowMiddleSki;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrow", n6);
        if (flowMiddleSki2 != null) {
            flowMiddleSki2.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.arrowTopSki = hSprite2;
        this.ciSwapSki = ControlIcon.action(21, cast 0, cast 0, this.flowMiddleSki);
        this.ciSwapSki.onSync = this.onResize;
        var n7: Null<Int> = 0;
        var centerFactorX5: Null<Float> = cast 0;
        var centerFactorY5: Null<Float> = cast 0;
        var zzSmooth4: Null<Bool> = null;
        var flowMiddleSki3: h2d.Object = this.flowMiddleSki;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n7 == null) {
            n7 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowReverse", n7);
        if (flowMiddleSki3 != null) {
            flowMiddleSki3.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite3.smooth = zzSmooth4;
        }
        this.arrowBotSki = hSprite3;
        this.iiWLeft = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        this.iiWRight = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        this.iiSLeft = pr.Game.ME.hero.inventory.getActiveOn(1);
        this.iiSRight = pr.Game.ME.hero.inventory.getActiveOn(0);
        this.weaLeft = new NewItemDesc(this, this.iiWLeft, (null:h2d.Object));
        this.root.addChildAt(this.weaLeft, 2);
        this.weaRight = new NewItemDesc(this, this.iiWRight, (null:h2d.Object));
        this.root.addChildAt(this.weaRight, 2);
        this.skillLeft = new NewItemDesc(this, this.iiSLeft, (null:h2d.Object));
        this.root.addChildAt(this.skillLeft, 2);
        this.skillRight = new NewItemDesc(this, this.iiSRight, (null:h2d.Object));
        this.root.addChildAt(this.skillRight, 2);
        this.amulet = new NewItemDesc(this, pr.Game.ME.hero.inventory.getTalisman(), (null:h2d.Object));
        this.root.addChildAt(this.amulet, 2);
        this.hasBackpack = pr.Game.ME.hero.inventory.hasBackpackSlot();
        if (this.hasBackpack) {
            this.backpackBox = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
            this.backpackBox.alpha = 0.2;
            this.root.addChildAt(this.backpackBox, 1);
            this.backpackFlow = new h2d.Flow(null);
            this.backpackFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            this.root.addChildAt(this.backpackFlow, 2);
            this.skillBackpack = new Skill(null, this.backpackFlow);
            var item: tool.InventItem = pr.Game.ME.hero.inventory.getBackpackWeapon();
            if (pr.Game.ME.hero.inventory.hasWeaponInBackpack()) {
                this.skillBackpack.useItem(item);
            }
            var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack");
            backpackTile.dx = -Std.int(0.5 * backpackTile.width);
            backpackTile.dy = -Std.int(0.5 * backpackTile.height);
            this.skillBackpack.setCustomIcon(backpackTile);
            this.backpackTextFlow = new h2d.Flow(this.backpackFlow);
            this.backpackTextFlow.set_isVertical(true);
            this.backpackTextFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            this.backpackTextFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
            this.backpackTextFlow.set_borderHeight(Std.int(this.get_pixelScale() * 5.0));
            this.backpackName = new Text(this.backpackTextFlow, true, null);
            var mainTier: String = null;
            var str: String;
            if (item != null) {
                var hero: en.Hero = pr.Game.ME.hero;
                var str2: String;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemKind: tool.InventItemKind = item.kind;
                    switch (itemKind) {
                        case Weapon(var778):
                            str = var778;
                            str2 = var778;
                        case Active(var779):
                            str = var779;
                            str2 = var779;
                        case Talisman(var780):
                            str = var780;
                            str2 = var780;
                        case BagItem(var781):
                            str = var781;
                            str2 = var781;
                        case __D_Passive:
                            str2 = null;
                        case Consumable(var783):
                            str = var783;
                            str2 = var783;
                        case PreciousLoot(var784):
                            str = var784;
                            str2 = var784;
                        case Meta(var785):
                            str = var785;
                            str2 = var785;
                        case Perk(var786):
                            str = var786;
                            str2 = var786;
                        case Skin(var787):
                            str = var787;
                            str2 = var787;
                        case Head(var788):
                            str = var788;
                            str2 = var788;
                        case Aspect(var789):
                            str = var789;
                            str2 = var789;
                        case BossRushStatueUnlock(var790):
                            str = var790;
                            str2 = var790;
                    }
                    item._itemData = dataItem.byId.get(str2);
                }
                var isAffectedByTier: Bool = item.isAffectedByTier(hero, item._itemData.tier1);
                if (isAffectedByTier) {
                    if (item._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var itemKind2: tool.InventItemKind = item.kind;
                        switch (itemKind2) {
                            case Weapon(var801):
                                str = var801;
                                str2 = var801;
                            case Active(var802):
                                str = var802;
                                str2 = var802;
                            case Talisman(var803):
                                str = var803;
                                str2 = var803;
                            case BagItem(var804):
                                str = var804;
                                str2 = var804;
                            case __D_Passive:
                                str2 = null;
                            case Consumable(var806):
                                str = var806;
                                str2 = var806;
                            case PreciousLoot(var807):
                                str = var807;
                                str2 = var807;
                            case Meta(var808):
                                str = var808;
                                str2 = var808;
                            case Perk(var809):
                                str = var809;
                                str2 = var809;
                            case Skin(var810):
                                str = var810;
                                str2 = var810;
                            case Head(var811):
                                str = var811;
                                str2 = var811;
                            case Aspect(var812):
                                str = var812;
                                str2 = var812;
                            case BossRushStatueUnlock(var813):
                                str = var813;
                                str2 = var813;
                        }
                        item._itemData = dataItem2.byId.get(str2);
                    }
                    mainTier = item._itemData.tier1;
                } else {
                    if (item._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var itemKind3: tool.InventItemKind = item.kind;
                        switch (itemKind3) {
                            case Weapon(var824):
                                str = var824;
                                str2 = var824;
                            case Active(var825):
                                str = var825;
                                str2 = var825;
                            case Talisman(var826):
                                str = var826;
                                str2 = var826;
                            case BagItem(var827):
                                str = var827;
                                str2 = var827;
                            case __D_Passive:
                                str2 = null;
                            case Consumable(var829):
                                str = var829;
                                str2 = var829;
                            case PreciousLoot(var830):
                                str = var830;
                                str2 = var830;
                            case Meta(var831):
                                str = var831;
                                str2 = var831;
                            case Perk(var832):
                                str = var832;
                                str2 = var832;
                            case Skin(var833):
                                str = var833;
                                str2 = var833;
                            case Head(var834):
                                str = var834;
                                str2 = var834;
                            case Aspect(var835):
                                str = var835;
                                str2 = var835;
                            case BossRushStatueUnlock(var836):
                                str = var836;
                                str2 = var836;
                        }
                        item._itemData = dataItem3.byId.get(str2);
                    }
                    mainTier = item._itemData.tier2;
                }
            }
            var backpackName: Text = this.backpackName;
            var untranslated: String;
            if (item != null) {
                var rpShortName:Bool = false;
                if (item.hasAffix("Legendary")) {
                    var langT: GetText = Lang.t;
                    var itemKind4: tool.InventItemKind = item.kind;
                    switch (itemKind4) {
                        case Weapon(_):
                            var onlyName: String = item.getOnlyName(rpShortName);
                            if (item.hasLevels()) {
                                str = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str = "";
                            }
                            str = (onlyName : LocaleString).add(str);
                        case Active(_):
                            var onlyName2: String = item.getOnlyName(rpShortName);
                            var str3: String;
                            if (item.hasLevels()) {
                                str3 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str3 = "";
                            }
                            str = (onlyName2 : LocaleString).add(str3);
                        case Talisman(_):
                            var onlyName3: String = item.getOnlyName(rpShortName);
                            var str4: String;
                            if (item.hasLevels()) {
                                str4 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str4 = "";
                            }
                            str = (onlyName3 : LocaleString).add(str4);
                        case BagItem(_):
                            var onlyName4: String = item.getOnlyName(rpShortName);
                            var str5: String;
                            if (item.hasLevels()) {
                                str5 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str5 = "";
                            }
                            str = (onlyName4 : LocaleString).add(str5);
                        case __D_Passive:
                            str = "";
                        case Consumable(_):
                            var onlyName5: String = item.getOnlyName(rpShortName);
                            var str6: String;
                            if (item.hasLevels()) {
                                str6 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str6 = "";
                            }
                            str = (onlyName5 : LocaleString).add(str6);
                        case PreciousLoot(_):
                            var onlyName6: String = item.getOnlyName(rpShortName);
                            var str7: String;
                            if (item.hasLevels()) {
                                str7 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str7 = "";
                            }
                            str = (onlyName6 : LocaleString).add(str7);
                        case Meta(_):
                            var onlyName7: String = item.getOnlyName(rpShortName);
                            var str8: String;
                            if (item.hasLevels()) {
                                str8 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str8 = "";
                            }
                            str = (onlyName7 : LocaleString).add(str8);
                        case Perk(_):
                            var onlyName8: String = item.getOnlyName(rpShortName);
                            var str9: String;
                            if (item.hasLevels()) {
                                str9 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str9 = "";
                            }
                            str = (onlyName8 : LocaleString).add(str9);
                        case Skin(_):
                            var onlyName9: String = item.getOnlyName(rpShortName);
                            var str10: String;
                            if (item.hasLevels()) {
                                str10 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str10 = "";
                            }
                            str = (onlyName9 : LocaleString).add(str10);
                        case Head(_):
                            var onlyName10: String = item.getOnlyName(rpShortName);
                            var str11: String;
                            if (item.hasLevels()) {
                                str11 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str11 = "";
                            }
                            str = (onlyName10 : LocaleString).add(str11);
                        case Aspect(_):
                            var onlyName11: String = item.getOnlyName(rpShortName);
                            var str12: String;
                            if (item.hasLevels()) {
                                str12 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str12 = "";
                            }
                            str = (onlyName11 : LocaleString).add(str12);
                        case BossRushStatueUnlock(_):
                            var onlyName12: String = item.getOnlyName(rpShortName);
                            var str13: String;
                            if (item.hasLevels()) {
                                str13 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                str13 = "";
                            }
                            str = (onlyName12 : LocaleString).add(str13);
                    }
                    untranslated = langT.untranslated("{" + str + "@LE}");
                } else {
                    if (item.hasAffix("Colorless")) {
                        var langT2: GetText = Lang.t;
                        var itemKind5: tool.InventItemKind = item.kind;
                        switch (itemKind5) {
                            case Weapon(_):
                                var onlyName13: String = item.getOnlyName(rpShortName);
                                if (item.hasLevels()) {
                                    enumParam = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    enumParam = "";
                                }
                                enumParam = (onlyName13 : LocaleString).add(enumParam);
                            case Active(_):
                                var onlyName14: String = item.getOnlyName(rpShortName);
                                var str14: String;
                                if (item.hasLevels()) {
                                    str14 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str14 = "";
                                }
                                enumParam = (onlyName14 : LocaleString).add(str14);
                            case Talisman(_):
                                var onlyName15: String = item.getOnlyName(rpShortName);
                                var str15: String;
                                if (item.hasLevels()) {
                                    str15 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str15 = "";
                                }
                                enumParam = (onlyName15 : LocaleString).add(str15);
                            case BagItem(_):
                                var onlyName16: String = item.getOnlyName(rpShortName);
                                var str16: String;
                                if (item.hasLevels()) {
                                    str16 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str16 = "";
                                }
                                enumParam = (onlyName16 : LocaleString).add(str16);
                            case __D_Passive:
                                enumParam = "";
                            case Consumable(_):
                                var onlyName17: String = item.getOnlyName(rpShortName);
                                var str17: String;
                                if (item.hasLevels()) {
                                    str17 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str17 = "";
                                }
                                enumParam = (onlyName17 : LocaleString).add(str17);
                            case PreciousLoot(_):
                                var onlyName18: String = item.getOnlyName(rpShortName);
                                var str18: String;
                                if (item.hasLevels()) {
                                    str18 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str18 = "";
                                }
                                enumParam = (onlyName18 : LocaleString).add(str18);
                            case Meta(_):
                                var onlyName19: String = item.getOnlyName(rpShortName);
                                var str19: String;
                                if (item.hasLevels()) {
                                    str19 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str19 = "";
                                }
                                enumParam = (onlyName19 : LocaleString).add(str19);
                            case Perk(_):
                                var onlyName20: String = item.getOnlyName(rpShortName);
                                var str20: String;
                                if (item.hasLevels()) {
                                    str20 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str20 = "";
                                }
                                enumParam = (onlyName20 : LocaleString).add(str20);
                            case Skin(_):
                                var onlyName21: String = item.getOnlyName(rpShortName);
                                var str21: String;
                                if (item.hasLevels()) {
                                    str21 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str21 = "";
                                }
                                enumParam = (onlyName21 : LocaleString).add(str21);
                            case Head(_):
                                var onlyName22: String = item.getOnlyName(rpShortName);
                                var str22: String;
                                if (item.hasLevels()) {
                                    str22 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str22 = "";
                                }
                                enumParam = (onlyName22 : LocaleString).add(str22);
                            case Aspect(_):
                                var onlyName23: String = item.getOnlyName(rpShortName);
                                var str23: String;
                                if (item.hasLevels()) {
                                    str23 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str23 = "";
                                }
                                enumParam = (onlyName23 : LocaleString).add(str23);
                            case BossRushStatueUnlock(_):
                                var onlyName24: String = item.getOnlyName(rpShortName);
                                var str24: String;
                                if (item.hasLevels()) {
                                    str24 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    str24 = "";
                                }
                                enumParam = (onlyName24 : LocaleString).add(str24);
                        }
                        untranslated = langT2.untranslated("{" + enumParam + "@CL}");
                    } else {
                        var flag: Bool;
                        if (mainTier == null) {
                            if (item._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var itemKind6: tool.InventItemKind = item.kind;
                                switch (itemKind6) {
                                    case Weapon(var1084):
                                        enumParam = var1084;
                                        str = var1084;
                                    case Active(var1085):
                                        enumParam = var1085;
                                        str = var1085;
                                    case Talisman(var1086):
                                        enumParam = var1086;
                                        str = var1086;
                                    case BagItem(var1087):
                                        enumParam = var1087;
                                        str = var1087;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var1089):
                                        enumParam = var1089;
                                        str = var1089;
                                    case PreciousLoot(var1090):
                                        enumParam = var1090;
                                        str = var1090;
                                    case Meta(var1091):
                                        enumParam = var1091;
                                        str = var1091;
                                    case Perk(var1092):
                                        enumParam = var1092;
                                        str = var1092;
                                    case Skin(var1093):
                                        enumParam = var1093;
                                        str = var1093;
                                    case Head(var1094):
                                        enumParam = var1094;
                                        str = var1094;
                                    case Aspect(var1095):
                                        enumParam = var1095;
                                        str = var1095;
                                    case BossRushStatueUnlock(var1096):
                                        enumParam = var1096;
                                        str = var1096;
                                }
                                item._itemData = dataItem4.byId.get(str);
                            }
                            flag = item._itemData.tier1 != (str = null);
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            if (item._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var itemKind7: tool.InventItemKind = item.kind;
                                switch (itemKind7) {
                                    case Weapon(var1107):
                                        enumParam = var1107;
                                        str = var1107;
                                    case Active(var1108):
                                        enumParam = var1108;
                                        str = var1108;
                                    case Talisman(var1109):
                                        enumParam = var1109;
                                        str = var1109;
                                    case BagItem(var1110):
                                        enumParam = var1110;
                                        str = var1110;
                                    case __D_Passive:
                                        str = null;
                                    case Consumable(var1112):
                                        enumParam = var1112;
                                        str = var1112;
                                    case PreciousLoot(var1113):
                                        enumParam = var1113;
                                        str = var1113;
                                    case Meta(var1114):
                                        enumParam = var1114;
                                        str = var1114;
                                    case Perk(var1115):
                                        enumParam = var1115;
                                        str = var1115;
                                    case Skin(var1116):
                                        enumParam = var1116;
                                        str = var1116;
                                    case Head(var1117):
                                        enumParam = var1117;
                                        str = var1117;
                                    case Aspect(var1118):
                                        enumParam = var1118;
                                        str = var1118;
                                    case BossRushStatueUnlock(var1119):
                                        enumParam = var1119;
                                        str = var1119;
                                }
                                item._itemData = dataItem5.byId.get(str);
                            }
                            var tier: String = item._itemData.tier1;
                            var nestedShort = false;
                            var str25: String;
                            if (item.hasAffix("Legendary")) {
                                var langT3: GetText = Lang.t;
                                var itemKind8: tool.InventItemKind = item.kind;
                                switch (itemKind8) {
                                    case Weapon(_):
                                        var onlyName25: String = item.getOnlyName(nestedShort);
                                        if (item.hasLevels()) {
                                            str25 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str25 = "";
                                        }
                                        str25 = (onlyName25 : LocaleString).add(str25);
                                    case Active(_):
                                        var onlyName26: String = item.getOnlyName(nestedShort);
                                        var str26: String;
                                        if (item.hasLevels()) {
                                            str26 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str26 = "";
                                        }
                                        str25 = (onlyName26 : LocaleString).add(str26);
                                    case Talisman(_):
                                        var onlyName27: String = item.getOnlyName(nestedShort);
                                        var str27: String;
                                        if (item.hasLevels()) {
                                            str27 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str27 = "";
                                        }
                                        str25 = (onlyName27 : LocaleString).add(str27);
                                    case BagItem(_):
                                        var onlyName28: String = item.getOnlyName(nestedShort);
                                        var str28: String;
                                        if (item.hasLevels()) {
                                            str28 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str28 = "";
                                        }
                                        str25 = (onlyName28 : LocaleString).add(str28);
                                    case __D_Passive:
                                        str25 = "";
                                    case Consumable(_):
                                        var onlyName29: String = item.getOnlyName(nestedShort);
                                        var str29: String;
                                        if (item.hasLevels()) {
                                            str29 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str29 = "";
                                        }
                                        str25 = (onlyName29 : LocaleString).add(str29);
                                    case PreciousLoot(_):
                                        var onlyName30: String = item.getOnlyName(nestedShort);
                                        var str30: String;
                                        if (item.hasLevels()) {
                                            str30 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str30 = "";
                                        }
                                        str25 = (onlyName30 : LocaleString).add(str30);
                                    case Meta(_):
                                        var onlyName31: String = item.getOnlyName(nestedShort);
                                        var str31: String;
                                        if (item.hasLevels()) {
                                            str31 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str31 = "";
                                        }
                                        str25 = (onlyName31 : LocaleString).add(str31);
                                    case Perk(_):
                                        var onlyName32: String = item.getOnlyName(nestedShort);
                                        var str32: String;
                                        if (item.hasLevels()) {
                                            str32 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str32 = "";
                                        }
                                        str25 = (onlyName32 : LocaleString).add(str32);
                                    case Skin(_):
                                        var onlyName33: String = item.getOnlyName(nestedShort);
                                        var str33: String;
                                        if (item.hasLevels()) {
                                            str33 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str33 = "";
                                        }
                                        str25 = (onlyName33 : LocaleString).add(str33);
                                    case Head(_):
                                        var onlyName34: String = item.getOnlyName(nestedShort);
                                        var str34: String;
                                        if (item.hasLevels()) {
                                            str34 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str34 = "";
                                        }
                                        str25 = (onlyName34 : LocaleString).add(str34);
                                    case Aspect(_):
                                        var onlyName35: String = item.getOnlyName(nestedShort);
                                        var str35: String;
                                        if (item.hasLevels()) {
                                            str35 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str35 = "";
                                        }
                                        str25 = (onlyName35 : LocaleString).add(str35);
                                    case BossRushStatueUnlock(_):
                                        var onlyName36: String = item.getOnlyName(nestedShort);
                                        var str36: String;
                                        if (item.hasLevels()) {
                                            str36 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str36 = "";
                                        }
                                        str25 = (onlyName36 : LocaleString).add(str36);
                                }
                                untranslated = langT3.untranslated("{" + str25 + "@LE}");
                            } else {
                                if (item.hasAffix("Colorless")) {
                                    var langT4: GetText = Lang.t;
                                    var itemKind9: tool.InventItemKind = item.kind;
                                    switch (itemKind9) {
                                        case Weapon(_):
                                            var onlyName37: String = item.getOnlyName(nestedShort);
                                            if (item.hasLevels()) {
                                                str25 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str25 = "";
                                            }
                                            str25 = (onlyName37 : LocaleString).add(str25);
                                        case Active(_):
                                            var onlyName38: String = item.getOnlyName(nestedShort);
                                            var str37: String;
                                            if (item.hasLevels()) {
                                                str37 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str37 = "";
                                            }
                                            str25 = (onlyName38 : LocaleString).add(str37);
                                        case Talisman(_):
                                            var onlyName39: String = item.getOnlyName(nestedShort);
                                            var str38: String;
                                            if (item.hasLevels()) {
                                                str38 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str38 = "";
                                            }
                                            str25 = (onlyName39 : LocaleString).add(str38);
                                        case BagItem(_):
                                            var onlyName40: String = item.getOnlyName(nestedShort);
                                            var str39: String;
                                            if (item.hasLevels()) {
                                                str39 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str39 = "";
                                            }
                                            str25 = (onlyName40 : LocaleString).add(str39);
                                        case __D_Passive:
                                            str25 = "";
                                        case Consumable(_):
                                            var onlyName41: String = item.getOnlyName(nestedShort);
                                            var str40: String;
                                            if (item.hasLevels()) {
                                                str40 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str40 = "";
                                            }
                                            str25 = (onlyName41 : LocaleString).add(str40);
                                        case PreciousLoot(_):
                                            var onlyName42: String = item.getOnlyName(nestedShort);
                                            var str41: String;
                                            if (item.hasLevels()) {
                                                str41 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str41 = "";
                                            }
                                            str25 = (onlyName42 : LocaleString).add(str41);
                                        case Meta(_):
                                            var onlyName43: String = item.getOnlyName(nestedShort);
                                            var str42: String;
                                            if (item.hasLevels()) {
                                                str42 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str42 = "";
                                            }
                                            str25 = (onlyName43 : LocaleString).add(str42);
                                        case Perk(_):
                                            var onlyName44: String = item.getOnlyName(nestedShort);
                                            var str43: String;
                                            if (item.hasLevels()) {
                                                str43 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str43 = "";
                                            }
                                            str25 = (onlyName44 : LocaleString).add(str43);
                                        case Skin(_):
                                            var onlyName45: String = item.getOnlyName(nestedShort);
                                            var str44: String;
                                            if (item.hasLevels()) {
                                                str44 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str44 = "";
                                            }
                                            str25 = (onlyName45 : LocaleString).add(str44);
                                        case Head(_):
                                            var onlyName46: String = item.getOnlyName(nestedShort);
                                            var str45: String;
                                            if (item.hasLevels()) {
                                                str45 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str45 = "";
                                            }
                                            str25 = (onlyName46 : LocaleString).add(str45);
                                        case Aspect(_):
                                            var onlyName47: String = item.getOnlyName(nestedShort);
                                            var str46: String;
                                            if (item.hasLevels()) {
                                                str46 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str46 = "";
                                            }
                                            str25 = (onlyName47 : LocaleString).add(str46);
                                        case BossRushStatueUnlock(_):
                                            var onlyName48: String = item.getOnlyName(nestedShort);
                                            var str47: String;
                                            if (item.hasLevels()) {
                                                str47 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str47 = "";
                                            }
                                            str25 = (onlyName48 : LocaleString).add(str47);
                                    }
                                    untranslated = langT4.untranslated("{" + str25 + "@CL}");
                                } else {
                                    var flag2: Bool;
                                    if (tier == null) {
                                        if (item._itemData == null) {
                                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var itemKind10: tool.InventItemKind = item.kind;
                                            switch (itemKind10) {
                                                case Weapon(var1367):
                                                    str25 = var1367;
                                                    enumParam = var1367;
                                                case Active(var1368):
                                                    str25 = var1368;
                                                    enumParam = var1368;
                                                case Talisman(var1369):
                                                    str25 = var1369;
                                                    enumParam = var1369;
                                                case BagItem(var1370):
                                                    str25 = var1370;
                                                    enumParam = var1370;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(var1372):
                                                    str25 = var1372;
                                                    enumParam = var1372;
                                                case PreciousLoot(var1373):
                                                    str25 = var1373;
                                                    enumParam = var1373;
                                                case Meta(var1374):
                                                    str25 = var1374;
                                                    enumParam = var1374;
                                                case Perk(var1375):
                                                    str25 = var1375;
                                                    enumParam = var1375;
                                                case Skin(var1376):
                                                    str25 = var1376;
                                                    enumParam = var1376;
                                                case Head(var1377):
                                                    str25 = var1377;
                                                    enumParam = var1377;
                                                case Aspect(var1378):
                                                    str25 = var1378;
                                                    enumParam = var1378;
                                                case BossRushStatueUnlock(var1379):
                                                    str25 = var1379;
                                                    enumParam = var1379;
                                            }
                                            item._itemData = dataItem6.byId.get(enumParam);
                                        }
                                        flag2 = item._itemData.tier1 != (enumParam = null);
                                    } else {
                                        flag2 = false;
                                    }
                                    if (flag2) {
                                        if (item._itemData == null) {
                                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var itemKind11: tool.InventItemKind = item.kind;
                                            switch (itemKind11) {
                                                case Weapon(enumParam2423):
                                                    enumParam = enumParam2423;
                                                case Active(enumParam2424):
                                                    enumParam = enumParam2424;
                                                case Talisman(enumParam2425):
                                                    enumParam = enumParam2425;
                                                case BagItem(enumParam2426):
                                                    enumParam = enumParam2426;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam2427):
                                                    enumParam = enumParam2427;
                                                case PreciousLoot(enumParam2428):
                                                    enumParam = enumParam2428;
                                                case Meta(enumParam2429):
                                                    enumParam = enumParam2429;
                                                case Perk(enumParam2430):
                                                    enumParam = enumParam2430;
                                                case Skin(enumParam2431):
                                                    enumParam = enumParam2431;
                                                case Head(enumParam2432):
                                                    enumParam = enumParam2432;
                                                case Aspect(enumParam2433):
                                                    enumParam = enumParam2433;
                                                case BossRushStatueUnlock(enumParam2434):
                                                    enumParam = enumParam2434;
                                            }
                                            item._itemData = dataItem7.byId.get(enumParam);
                                        }
                                        untranslated = item.getHtmlName(item._itemData.tier1);
                                    } else {
                                        if (tier == "Brutality") {
                                            var langT5: GetText = Lang.t;
                                            var itemKind12: tool.InventItemKind = item.kind;
                                            switch (itemKind12) {
                                                case Weapon(_):
                                                    var onlyName49: String = item.getOnlyName(nestedShort);
                                                    if (item.hasLevels()) {
                                                        str25 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str25 = "";
                                                    }
                                                    str25 = (onlyName49 : LocaleString).add(str25);
                                                case Active(_):
                                                    var onlyName50: String = item.getOnlyName(nestedShort);
                                                    var str48: String;
                                                    if (item.hasLevels()) {
                                                        str48 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str48 = "";
                                                    }
                                                    str25 = (onlyName50 : LocaleString).add(str48);
                                                case Talisman(_):
                                                    var onlyName51: String = item.getOnlyName(nestedShort);
                                                    var str49: String;
                                                    if (item.hasLevels()) {
                                                        str49 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str49 = "";
                                                    }
                                                    str25 = (onlyName51 : LocaleString).add(str49);
                                                case BagItem(_):
                                                    var onlyName52: String = item.getOnlyName(nestedShort);
                                                    var str50: String;
                                                    if (item.hasLevels()) {
                                                        str50 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str50 = "";
                                                    }
                                                    str25 = (onlyName52 : LocaleString).add(str50);
                                                case __D_Passive:
                                                    str25 = "";
                                                case Consumable(_):
                                                    var onlyName53: String = item.getOnlyName(nestedShort);
                                                    var str51: String;
                                                    if (item.hasLevels()) {
                                                        str51 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str51 = "";
                                                    }
                                                    str25 = (onlyName53 : LocaleString).add(str51);
                                                case PreciousLoot(_):
                                                    var onlyName54: String = item.getOnlyName(nestedShort);
                                                    var str52: String;
                                                    if (item.hasLevels()) {
                                                        str52 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str52 = "";
                                                    }
                                                    str25 = (onlyName54 : LocaleString).add(str52);
                                                case Meta(_):
                                                    var onlyName55: String = item.getOnlyName(nestedShort);
                                                    var str53: String;
                                                    if (item.hasLevels()) {
                                                        str53 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str53 = "";
                                                    }
                                                    str25 = (onlyName55 : LocaleString).add(str53);
                                                case Perk(_):
                                                    var onlyName56: String = item.getOnlyName(nestedShort);
                                                    var str54: String;
                                                    if (item.hasLevels()) {
                                                        str54 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str54 = "";
                                                    }
                                                    str25 = (onlyName56 : LocaleString).add(str54);
                                                case Skin(_):
                                                    var onlyName57: String = item.getOnlyName(nestedShort);
                                                    var str55: String;
                                                    if (item.hasLevels()) {
                                                        str55 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str55 = "";
                                                    }
                                                    str25 = (onlyName57 : LocaleString).add(str55);
                                                case Head(_):
                                                    var onlyName58: String = item.getOnlyName(nestedShort);
                                                    var str56: String;
                                                    if (item.hasLevels()) {
                                                        str56 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str56 = "";
                                                    }
                                                    str25 = (onlyName58 : LocaleString).add(str56);
                                                case Aspect(_):
                                                    var onlyName59: String = item.getOnlyName(nestedShort);
                                                    var str57: String;
                                                    if (item.hasLevels()) {
                                                        str57 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str57 = "";
                                                    }
                                                    str25 = (onlyName59 : LocaleString).add(str57);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName60: String = item.getOnlyName(nestedShort);
                                                    var str58: String;
                                                    if (item.hasLevels()) {
                                                        str58 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        str58 = "";
                                                    }
                                                    str25 = (onlyName60 : LocaleString).add(str58);
                                            }
                                            untranslated = langT5.untranslated("{" + str25 + "@BR}");
                                        } else {
                                            if (tier == "Tactic") {
                                                var langT6: GetText = Lang.t;
                                                var itemKind13: tool.InventItemKind = item.kind;
                                                switch (itemKind13) {
                                                    case Weapon(_):
                                                        var onlyName61: String = item.getOnlyName(nestedShort);
                                                        if (item.hasLevels()) {
                                                            str25 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str25 = "";
                                                        }
                                                        str25 = (onlyName61 : LocaleString).add(str25);
                                                    case Active(_):
                                                        var onlyName62: String = item.getOnlyName(nestedShort);
                                                        var str59: String;
                                                        if (item.hasLevels()) {
                                                            str59 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str59 = "";
                                                        }
                                                        str25 = (onlyName62 : LocaleString).add(str59);
                                                    case Talisman(_):
                                                        var onlyName63: String = item.getOnlyName(nestedShort);
                                                        var str60: String;
                                                        if (item.hasLevels()) {
                                                            str60 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str60 = "";
                                                        }
                                                        str25 = (onlyName63 : LocaleString).add(str60);
                                                    case BagItem(_):
                                                        var onlyName64: String = item.getOnlyName(nestedShort);
                                                        var str61: String;
                                                        if (item.hasLevels()) {
                                                            str61 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str61 = "";
                                                        }
                                                        str25 = (onlyName64 : LocaleString).add(str61);
                                                    case __D_Passive:
                                                        str25 = "";
                                                    case Consumable(_):
                                                        var onlyName65: String = item.getOnlyName(nestedShort);
                                                        var str62: String;
                                                        if (item.hasLevels()) {
                                                            str62 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str62 = "";
                                                        }
                                                        str25 = (onlyName65 : LocaleString).add(str62);
                                                    case PreciousLoot(_):
                                                        var onlyName66: String = item.getOnlyName(nestedShort);
                                                        var str63: String;
                                                        if (item.hasLevels()) {
                                                            str63 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str63 = "";
                                                        }
                                                        str25 = (onlyName66 : LocaleString).add(str63);
                                                    case Meta(_):
                                                        var onlyName67: String = item.getOnlyName(nestedShort);
                                                        var str64: String;
                                                        if (item.hasLevels()) {
                                                            str64 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str64 = "";
                                                        }
                                                        str25 = (onlyName67 : LocaleString).add(str64);
                                                    case Perk(_):
                                                        var onlyName68: String = item.getOnlyName(nestedShort);
                                                        var str65: String;
                                                        if (item.hasLevels()) {
                                                            str65 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str65 = "";
                                                        }
                                                        str25 = (onlyName68 : LocaleString).add(str65);
                                                    case Skin(_):
                                                        var onlyName69: String = item.getOnlyName(nestedShort);
                                                        var str66: String;
                                                        if (item.hasLevels()) {
                                                            str66 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str66 = "";
                                                        }
                                                        str25 = (onlyName69 : LocaleString).add(str66);
                                                    case Head(_):
                                                        var onlyName70: String = item.getOnlyName(nestedShort);
                                                        var str67: String;
                                                        if (item.hasLevels()) {
                                                            str67 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str67 = "";
                                                        }
                                                        str25 = (onlyName70 : LocaleString).add(str67);
                                                    case Aspect(_):
                                                        var onlyName71: String = item.getOnlyName(nestedShort);
                                                        var str68: String;
                                                        if (item.hasLevels()) {
                                                            str68 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str68 = "";
                                                        }
                                                        str25 = (onlyName71 : LocaleString).add(str68);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName72: String = item.getOnlyName(nestedShort);
                                                        var str69: String;
                                                        if (item.hasLevels()) {
                                                            str69 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            str69 = "";
                                                        }
                                                        str25 = (onlyName72 : LocaleString).add(str69);
                                                }
                                                untranslated = langT6.untranslated("{" + str25 + "@TA}");
                                            } else {
                                                if (tier == "Survival") {
                                                    var langT7: GetText = Lang.t;
                                                    var itemKind14: tool.InventItemKind = item.kind;
                                                    switch (itemKind14) {
                                                        case Weapon(_):
                                                            var onlyName73: String = item.getOnlyName(nestedShort);
                                                            if (item.hasLevels()) {
                                                                str25 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str25 = "";
                                                            }
                                                            str25 = (onlyName73 : LocaleString).add(str25);
                                                        case Active(_):
                                                            var onlyName74: String = item.getOnlyName(nestedShort);
                                                            var str70: String;
                                                            if (item.hasLevels()) {
                                                                str70 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str70 = "";
                                                            }
                                                            str25 = (onlyName74 : LocaleString).add(str70);
                                                        case Talisman(_):
                                                            var onlyName75: String = item.getOnlyName(nestedShort);
                                                            var str71: String;
                                                            if (item.hasLevels()) {
                                                                str71 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str71 = "";
                                                            }
                                                            str25 = (onlyName75 : LocaleString).add(str71);
                                                        case BagItem(_):
                                                            var onlyName76: String = item.getOnlyName(nestedShort);
                                                            var str72: String;
                                                            if (item.hasLevels()) {
                                                                str72 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str72 = "";
                                                            }
                                                            str25 = (onlyName76 : LocaleString).add(str72);
                                                        case __D_Passive:
                                                            str25 = "";
                                                        case Consumable(_):
                                                            var onlyName77: String = item.getOnlyName(nestedShort);
                                                            var str73: String;
                                                            if (item.hasLevels()) {
                                                                str73 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str73 = "";
                                                            }
                                                            str25 = (onlyName77 : LocaleString).add(str73);
                                                        case PreciousLoot(_):
                                                            var onlyName78: String = item.getOnlyName(nestedShort);
                                                            var str74: String;
                                                            if (item.hasLevels()) {
                                                                str74 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str74 = "";
                                                            }
                                                            str25 = (onlyName78 : LocaleString).add(str74);
                                                        case Meta(_):
                                                            var onlyName79: String = item.getOnlyName(nestedShort);
                                                            var str75: String;
                                                            if (item.hasLevels()) {
                                                                str75 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str75 = "";
                                                            }
                                                            str25 = (onlyName79 : LocaleString).add(str75);
                                                        case Perk(_):
                                                            var onlyName80: String = item.getOnlyName(nestedShort);
                                                            var str76: String;
                                                            if (item.hasLevels()) {
                                                                str76 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str76 = "";
                                                            }
                                                            str25 = (onlyName80 : LocaleString).add(str76);
                                                        case Skin(_):
                                                            var onlyName81: String = item.getOnlyName(nestedShort);
                                                            var str77: String;
                                                            if (item.hasLevels()) {
                                                                str77 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str77 = "";
                                                            }
                                                            str25 = (onlyName81 : LocaleString).add(str77);
                                                        case Head(_):
                                                            var onlyName82: String = item.getOnlyName(nestedShort);
                                                            var str78: String;
                                                            if (item.hasLevels()) {
                                                                str78 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str78 = "";
                                                            }
                                                            str25 = (onlyName82 : LocaleString).add(str78);
                                                        case Aspect(_):
                                                            var onlyName83: String = item.getOnlyName(nestedShort);
                                                            var str79: String;
                                                            if (item.hasLevels()) {
                                                                str79 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str79 = "";
                                                            }
                                                            str25 = (onlyName83 : LocaleString).add(str79);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName84: String = item.getOnlyName(nestedShort);
                                                            var str80: String;
                                                            if (item.hasLevels()) {
                                                                str80 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str80 = "";
                                                            }
                                                            str25 = (onlyName84 : LocaleString).add(str80);
                                                    }
                                                    untranslated = langT7.untranslated("{" + str25 + "@SU}");
                                                } else {
                                                    var itemKind15: tool.InventItemKind = item.kind;
                                                    switch (itemKind15) {
                                                        case Weapon(_):
                                                            var onlyName85: String = item.getOnlyName(nestedShort);
                                                            var str81: String;
                                                            if (item.hasLevels()) {
                                                                str81 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str81 = "";
                                                            }
                                                            untranslated = (onlyName85 : LocaleString).add(str81);
                                                        case Active(_):
                                                            var onlyName86: String = item.getOnlyName(nestedShort);
                                                            var str82: String;
                                                            if (item.hasLevels()) {
                                                                str82 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str82 = "";
                                                            }
                                                            untranslated = (onlyName86 : LocaleString).add(str82);
                                                        case Talisman(_):
                                                            var onlyName87: String = item.getOnlyName(nestedShort);
                                                            var str83: String;
                                                            if (item.hasLevels()) {
                                                                str83 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str83 = "";
                                                            }
                                                            untranslated = (onlyName87 : LocaleString).add(str83);
                                                        case BagItem(_):
                                                            var onlyName88: String = item.getOnlyName(nestedShort);
                                                            var str84: String;
                                                            if (item.hasLevels()) {
                                                                str84 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str84 = "";
                                                            }
                                                            untranslated = (onlyName88 : LocaleString).add(str84);
                                                        case __D_Passive:
                                                            untranslated = "";
                                                        case Consumable(_):
                                                            var onlyName89: String = item.getOnlyName(nestedShort);
                                                            var str85: String;
                                                            if (item.hasLevels()) {
                                                                str85 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str85 = "";
                                                            }
                                                            untranslated = (onlyName89 : LocaleString).add(str85);
                                                        case PreciousLoot(_):
                                                            var onlyName90: String = item.getOnlyName(nestedShort);
                                                            var str86: String;
                                                            if (item.hasLevels()) {
                                                                str86 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str86 = "";
                                                            }
                                                            untranslated = (onlyName90 : LocaleString).add(str86);
                                                        case Meta(_):
                                                            var onlyName91: String = item.getOnlyName(nestedShort);
                                                            var str87: String;
                                                            if (item.hasLevels()) {
                                                                str87 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str87 = "";
                                                            }
                                                            untranslated = (onlyName91 : LocaleString).add(str87);
                                                        case Perk(_):
                                                            var onlyName92: String = item.getOnlyName(nestedShort);
                                                            var str88: String;
                                                            if (item.hasLevels()) {
                                                                str88 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str88 = "";
                                                            }
                                                            untranslated = (onlyName92 : LocaleString).add(str88);
                                                        case Skin(_):
                                                            var onlyName93: String = item.getOnlyName(nestedShort);
                                                            var str89: String;
                                                            if (item.hasLevels()) {
                                                                str89 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str89 = "";
                                                            }
                                                            untranslated = (onlyName93 : LocaleString).add(str89);
                                                        case Head(_):
                                                            var onlyName94: String = item.getOnlyName(nestedShort);
                                                            var str90: String;
                                                            if (item.hasLevels()) {
                                                                str90 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str90 = "";
                                                            }
                                                            untranslated = (onlyName94 : LocaleString).add(str90);
                                                        case Aspect(_):
                                                            var onlyName95: String = item.getOnlyName(nestedShort);
                                                            var str91: String;
                                                            if (item.hasLevels()) {
                                                                str91 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str91 = "";
                                                            }
                                                            untranslated = (onlyName95 : LocaleString).add(str91);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName96: String = item.getOnlyName(nestedShort);
                                                            var str92: String;
                                                            if (item.hasLevels()) {
                                                                str92 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                str92 = "";
                                                            }
                                                            untranslated = (onlyName96 : LocaleString).add(str92);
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
                                var itemKind16: tool.InventItemKind = item.kind;
                                switch (itemKind16) {
                                    case Weapon(_):
                                        var onlyName97: String = item.getOnlyName(rpShortName);
                                        if (item.hasLevels()) {
                                            enumParam = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            enumParam = "";
                                        }
                                        enumParam = (onlyName97 : LocaleString).add(enumParam);
                                    case Active(_):
                                        var onlyName98: String = item.getOnlyName(rpShortName);
                                        var str93: String;
                                        if (item.hasLevels()) {
                                            str93 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str93 = "";
                                        }
                                        enumParam = (onlyName98 : LocaleString).add(str93);
                                    case Talisman(_):
                                        var onlyName99: String = item.getOnlyName(rpShortName);
                                        var str94: String;
                                        if (item.hasLevels()) {
                                            str94 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str94 = "";
                                        }
                                        enumParam = (onlyName99 : LocaleString).add(str94);
                                    case BagItem(_):
                                        var onlyName100: String = item.getOnlyName(rpShortName);
                                        var str95: String;
                                        if (item.hasLevels()) {
                                            str95 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str95 = "";
                                        }
                                        enumParam = (onlyName100 : LocaleString).add(str95);
                                    case __D_Passive:
                                        enumParam = "";
                                    case Consumable(_):
                                        var onlyName101: String = item.getOnlyName(rpShortName);
                                        var str96: String;
                                        if (item.hasLevels()) {
                                            str96 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str96 = "";
                                        }
                                        enumParam = (onlyName101 : LocaleString).add(str96);
                                    case PreciousLoot(_):
                                        var onlyName102: String = item.getOnlyName(rpShortName);
                                        var str97: String;
                                        if (item.hasLevels()) {
                                            str97 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str97 = "";
                                        }
                                        enumParam = (onlyName102 : LocaleString).add(str97);
                                    case Meta(_):
                                        var onlyName103: String = item.getOnlyName(rpShortName);
                                        var str98: String;
                                        if (item.hasLevels()) {
                                            str98 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str98 = "";
                                        }
                                        enumParam = (onlyName103 : LocaleString).add(str98);
                                    case Perk(_):
                                        var onlyName104: String = item.getOnlyName(rpShortName);
                                        var str99: String;
                                        if (item.hasLevels()) {
                                            str99 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str99 = "";
                                        }
                                        enumParam = (onlyName104 : LocaleString).add(str99);
                                    case Skin(_):
                                        var onlyName105: String = item.getOnlyName(rpShortName);
                                        var str100: String;
                                        if (item.hasLevels()) {
                                            str100 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str100 = "";
                                        }
                                        enumParam = (onlyName105 : LocaleString).add(str100);
                                    case Head(_):
                                        var onlyName106: String = item.getOnlyName(rpShortName);
                                        var str101: String;
                                        if (item.hasLevels()) {
                                            str101 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str101 = "";
                                        }
                                        enumParam = (onlyName106 : LocaleString).add(str101);
                                    case Aspect(_):
                                        var onlyName107: String = item.getOnlyName(rpShortName);
                                        var str102: String;
                                        if (item.hasLevels()) {
                                            str102 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str102 = "";
                                        }
                                        enumParam = (onlyName107 : LocaleString).add(str102);
                                    case BossRushStatueUnlock(_):
                                        var onlyName108: String = item.getOnlyName(rpShortName);
                                        var str103: String;
                                        if (item.hasLevels()) {
                                            str103 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            str103 = "";
                                        }
                                        enumParam = (onlyName108 : LocaleString).add(str103);
                                }
                                untranslated = langT8.untranslated("{" + enumParam + "@BR}");
                            } else {
                                if (mainTier == "Tactic") {
                                    var langT9: GetText = Lang.t;
                                    var itemKind17: tool.InventItemKind = item.kind;
                                    switch (itemKind17) {
                                        case Weapon(_):
                                            var onlyName109: String = item.getOnlyName(rpShortName);
                                            if (item.hasLevels()) {
                                                enumParam = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                enumParam = "";
                                            }
                                            enumParam = (onlyName109 : LocaleString).add(enumParam);
                                        case Active(_):
                                            var onlyName110: String = item.getOnlyName(rpShortName);
                                            var str104: String;
                                            if (item.hasLevels()) {
                                                str104 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str104 = "";
                                            }
                                            enumParam = (onlyName110 : LocaleString).add(str104);
                                        case Talisman(_):
                                            var onlyName111: String = item.getOnlyName(rpShortName);
                                            var str105: String;
                                            if (item.hasLevels()) {
                                                str105 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str105 = "";
                                            }
                                            enumParam = (onlyName111 : LocaleString).add(str105);
                                        case BagItem(_):
                                            var onlyName112: String = item.getOnlyName(rpShortName);
                                            var str106: String;
                                            if (item.hasLevels()) {
                                                str106 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str106 = "";
                                            }
                                            enumParam = (onlyName112 : LocaleString).add(str106);
                                        case __D_Passive:
                                            enumParam = "";
                                        case Consumable(_):
                                            var onlyName113: String = item.getOnlyName(rpShortName);
                                            var str107: String;
                                            if (item.hasLevels()) {
                                                str107 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str107 = "";
                                            }
                                            enumParam = (onlyName113 : LocaleString).add(str107);
                                        case PreciousLoot(_):
                                            var onlyName114: String = item.getOnlyName(rpShortName);
                                            var str108: String;
                                            if (item.hasLevels()) {
                                                str108 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str108 = "";
                                            }
                                            enumParam = (onlyName114 : LocaleString).add(str108);
                                        case Meta(_):
                                            var onlyName115: String = item.getOnlyName(rpShortName);
                                            var str109: String;
                                            if (item.hasLevels()) {
                                                str109 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str109 = "";
                                            }
                                            enumParam = (onlyName115 : LocaleString).add(str109);
                                        case Perk(_):
                                            var onlyName116: String = item.getOnlyName(rpShortName);
                                            var str110: String;
                                            if (item.hasLevels()) {
                                                str110 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str110 = "";
                                            }
                                            enumParam = (onlyName116 : LocaleString).add(str110);
                                        case Skin(_):
                                            var onlyName117: String = item.getOnlyName(rpShortName);
                                            var str111: String;
                                            if (item.hasLevels()) {
                                                str111 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str111 = "";
                                            }
                                            enumParam = (onlyName117 : LocaleString).add(str111);
                                        case Head(_):
                                            var onlyName118: String = item.getOnlyName(rpShortName);
                                            var str112: String;
                                            if (item.hasLevels()) {
                                                str112 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str112 = "";
                                            }
                                            enumParam = (onlyName118 : LocaleString).add(str112);
                                        case Aspect(_):
                                            var onlyName119: String = item.getOnlyName(rpShortName);
                                            var str113: String;
                                            if (item.hasLevels()) {
                                                str113 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str113 = "";
                                            }
                                            enumParam = (onlyName119 : LocaleString).add(str113);
                                        case BossRushStatueUnlock(_):
                                            var onlyName120: String = item.getOnlyName(rpShortName);
                                            var str114: String;
                                            if (item.hasLevels()) {
                                                str114 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                str114 = "";
                                            }
                                            enumParam = (onlyName120 : LocaleString).add(str114);
                                    }
                                    untranslated = langT9.untranslated("{" + enumParam + "@TA}");
                                } else {
                                    if (mainTier == "Survival") {
                                        var langT10: GetText = Lang.t;
                                        var itemKind18: tool.InventItemKind = item.kind;
                                        switch (itemKind18) {
                                            case Weapon(_):
                                                var onlyName121: String = item.getOnlyName(rpShortName);
                                                if (item.hasLevels()) {
                                                    enumParam = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    enumParam = "";
                                                }
                                                enumParam = (onlyName121 : LocaleString).add(enumParam);
                                            case Active(_):
                                                var onlyName122: String = item.getOnlyName(rpShortName);
                                                var str115: String;
                                                if (item.hasLevels()) {
                                                    str115 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str115 = "";
                                                }
                                                enumParam = (onlyName122 : LocaleString).add(str115);
                                            case Talisman(_):
                                                var onlyName123: String = item.getOnlyName(rpShortName);
                                                var str116: String;
                                                if (item.hasLevels()) {
                                                    str116 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str116 = "";
                                                }
                                                enumParam = (onlyName123 : LocaleString).add(str116);
                                            case BagItem(_):
                                                var onlyName124: String = item.getOnlyName(rpShortName);
                                                var str117: String;
                                                if (item.hasLevels()) {
                                                    str117 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str117 = "";
                                                }
                                                enumParam = (onlyName124 : LocaleString).add(str117);
                                            case __D_Passive:
                                                enumParam = "";
                                            case Consumable(_):
                                                var onlyName125: String = item.getOnlyName(rpShortName);
                                                var str118: String;
                                                if (item.hasLevels()) {
                                                    str118 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str118 = "";
                                                }
                                                enumParam = (onlyName125 : LocaleString).add(str118);
                                            case PreciousLoot(_):
                                                var onlyName126: String = item.getOnlyName(rpShortName);
                                                var str119: String;
                                                if (item.hasLevels()) {
                                                    str119 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str119 = "";
                                                }
                                                enumParam = (onlyName126 : LocaleString).add(str119);
                                            case Meta(_):
                                                var onlyName127: String = item.getOnlyName(rpShortName);
                                                var str120: String;
                                                if (item.hasLevels()) {
                                                    str120 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str120 = "";
                                                }
                                                enumParam = (onlyName127 : LocaleString).add(str120);
                                            case Perk(_):
                                                var onlyName128: String = item.getOnlyName(rpShortName);
                                                var str121: String;
                                                if (item.hasLevels()) {
                                                    str121 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str121 = "";
                                                }
                                                enumParam = (onlyName128 : LocaleString).add(str121);
                                            case Skin(_):
                                                var onlyName129: String = item.getOnlyName(rpShortName);
                                                var str122: String;
                                                if (item.hasLevels()) {
                                                    str122 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str122 = "";
                                                }
                                                enumParam = (onlyName129 : LocaleString).add(str122);
                                            case Head(_):
                                                var onlyName130: String = item.getOnlyName(rpShortName);
                                                var str123: String;
                                                if (item.hasLevels()) {
                                                    str123 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str123 = "";
                                                }
                                                enumParam = (onlyName130 : LocaleString).add(str123);
                                            case Aspect(_):
                                                var onlyName131: String = item.getOnlyName(rpShortName);
                                                var str124: String;
                                                if (item.hasLevels()) {
                                                    str124 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str124 = "";
                                                }
                                                enumParam = (onlyName131 : LocaleString).add(str124);
                                            case BossRushStatueUnlock(_):
                                                var onlyName132: String = item.getOnlyName(rpShortName);
                                                var str125: String;
                                                if (item.hasLevels()) {
                                                    str125 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str125 = "";
                                                }
                                                enumParam = (onlyName132 : LocaleString).add(str125);
                                        }
                                        untranslated = langT10.untranslated("{" + enumParam + "@SU}");
                                    } else {
                                        var itemKind19: tool.InventItemKind = item.kind;
                                        switch (itemKind19) {
                                            case Weapon(_):
                                                var onlyName133: String = item.getOnlyName(rpShortName);
                                                var str126: String;
                                                if (item.hasLevels()) {
                                                    str126 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str126 = "";
                                                }
                                                untranslated = (onlyName133 : LocaleString).add(str126);
                                            case Active(_):
                                                var onlyName134: String = item.getOnlyName(rpShortName);
                                                var str127: String;
                                                if (item.hasLevels()) {
                                                    str127 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str127 = "";
                                                }
                                                untranslated = (onlyName134 : LocaleString).add(str127);
                                            case Talisman(_):
                                                var onlyName135: String = item.getOnlyName(rpShortName);
                                                var str128: String;
                                                if (item.hasLevels()) {
                                                    str128 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str128 = "";
                                                }
                                                untranslated = (onlyName135 : LocaleString).add(str128);
                                            case BagItem(_):
                                                var onlyName136: String = item.getOnlyName(rpShortName);
                                                var str129: String;
                                                if (item.hasLevels()) {
                                                    str129 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str129 = "";
                                                }
                                                untranslated = (onlyName136 : LocaleString).add(str129);
                                            case __D_Passive:
                                                untranslated = "";
                                            case Consumable(_):
                                                var onlyName137: String = item.getOnlyName(rpShortName);
                                                var str130: String;
                                                if (item.hasLevels()) {
                                                    str130 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str130 = "";
                                                }
                                                untranslated = (onlyName137 : LocaleString).add(str130);
                                            case PreciousLoot(_):
                                                var onlyName138: String = item.getOnlyName(rpShortName);
                                                var str131: String;
                                                if (item.hasLevels()) {
                                                    str131 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str131 = "";
                                                }
                                                untranslated = (onlyName138 : LocaleString).add(str131);
                                            case Meta(_):
                                                var onlyName139: String = item.getOnlyName(rpShortName);
                                                var str132: String;
                                                if (item.hasLevels()) {
                                                    str132 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str132 = "";
                                                }
                                                untranslated = (onlyName139 : LocaleString).add(str132);
                                            case Perk(_):
                                                var onlyName140: String = item.getOnlyName(rpShortName);
                                                var str133: String;
                                                if (item.hasLevels()) {
                                                    str133 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str133 = "";
                                                }
                                                untranslated = (onlyName140 : LocaleString).add(str133);
                                            case Skin(_):
                                                var onlyName141: String = item.getOnlyName(rpShortName);
                                                var str134: String;
                                                if (item.hasLevels()) {
                                                    str134 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str134 = "";
                                                }
                                                untranslated = (onlyName141 : LocaleString).add(str134);
                                            case Head(_):
                                                var onlyName142: String = item.getOnlyName(rpShortName);
                                                var str135: String;
                                                if (item.hasLevels()) {
                                                    str135 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str135 = "";
                                                }
                                                untranslated = (onlyName142 : LocaleString).add(str135);
                                            case Aspect(_):
                                                var onlyName143: String = item.getOnlyName(rpShortName);
                                                var str136: String;
                                                if (item.hasLevels()) {
                                                    str136 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str136 = "";
                                                }
                                                untranslated = (onlyName143 : LocaleString).add(str136);
                                            case BossRushStatueUnlock(_):
                                                var onlyName144: String = item.getOnlyName(rpShortName);
                                                var str137: String;
                                                if (item.hasLevels()) {
                                                    str137 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    str137 = "";
                                                }
                                                untranslated = (onlyName144 : LocaleString).add(str137);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                untranslated = GetText.inlineL113(Lang.t, "No item in backpack", null);
            }
            backpackName.set_text(untranslated);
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
        this.flowPerks.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.root.addChildAt(this.flowPerks, 2);
        this.reflowPerks();
        this.flowPerks.onBeforeReflow = function() {
            this.reflowPerks();
            for (p in this.perks) {
                if (p.l != null) {
                    var pL2: HSprite = p.l;
                    var value3: Float = cast(this.flowPerks.maxWidth, Int) - 6.0 * this.get_pixelScale();
                    var pL: HSprite = p.l;
                    var iPoint: h2d.col.IPoint;
                    if (!pL.destroyed && pL.lib != null && pL.groupName != null && pL.frameData != null) {
                        var frameData: FrameData = pL.frameData;
                        pL.rawTile.setPosition(frameData.x, frameData.y);
                        pL.rawTile.setSize(frameData.wid, frameData.hei);
                        var realX2: Float = frameData.realX;
                        var realY2: Float = frameData.realY;
                        var realWid: Float = frameData.realWid;
                        var realHei: Float = frameData.realHei;
                        iPoint = new h2d.col.IPoint();
                        var rpPivot = pL.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            iPoint.x = -Std.int(pL.pivot.coordX + realX2);
                            iPoint.y = -Std.int(pL.pivot.coordY + realY2);
                        } else {
                            var rpPivot2 = pL.pivot;
                            if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                iPoint.x = -Std.int(realWid * pL.pivot.centerFactorX + realX2);
                                iPoint.y = -Std.int(realHei * pL.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var rawTileWidth: Float = pL.rawTile.width;
                        var rawTileHeight: Float = pL.rawTile.height;
                        iPoint = new h2d.col.IPoint();
                        var rpPivot3 = pL.pivot;
                        if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                            iPoint.x = -Std.int(pL.pivot.coordX);
                            iPoint.y = -Std.int(pL.pivot.coordY);
                        } else {
                            var rpPivot4 = pL.pivot;
                            if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                iPoint.x = -Std.int(rawTileWidth * pL.pivot.centerFactorX);
                                iPoint.y = -Std.int(rawTileHeight * pL.pivot.centerFactorY);
                            }
                        }
                    }
                    pL.rawTile.dx = iPoint.x;
                    pL.rawTile.dy = iPoint.y;
                    pL2.scaleX = value3 / pL.rawTile.width;
                    var pL3: HSprite = p.l;
                    var pixelScale: Float = this.get_pixelScale();
                    pL3.scaleY = pixelScale;
                }
                var pF: h2d.Flow = p.f;
                var n8: Int = Std.int(2.0 * this.get_pixelScale());
                pF.set_paddingLeft(n8);
                pF.set_paddingRight(n8);
                p.f.set_horizontalSpacing(Std.int(2.0 * this.get_pixelScale()));
                var pBmp: h2d.Bitmap = p.bmp;
                var arg0PixelScale: Float = this.get_pixelScale();
                pBmp.scaleX = arg0PixelScale;
                pBmp.scaleY = arg0PixelScale;
                var pT: Text = p.t;
                var flowPerksMaxWidth: Float = cast(this.flowPerks.maxWidth, Int);
                var bmpTile: h2d.Tile = p.bmp.tile;
                var width: Int = bmpTile.width;
                var lineWidth = flowPerksMaxWidth - width * p.bmp.scaleX - p.f.horizontalSpacing - (p.f.paddingLeft : Int) * 2;
                pT.maxWidthWanted = lineWidth;
                pT.onResize();
                p.t.onResize();
                p.f.set_minHeight(Std.int(cast(this.flowPerks.maxHeight, Int) / this.getMaxPerksPerPage()));
                p.f.reflow();
            }
        };
        this.fbPerks = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        this.fbPerks.alpha = 0.2;
        this.root.addChildAt(this.fbPerks, 1);
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_character_sheet.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        this.locked = false;
        this.onResize();
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.root.alpha; }, function(_setV: Dynamic): Void { this.root.alpha = cast(_setV, Float); }, cast 0, 1.0, TType.TBurnIn, 100.0);
    }

    public function reflowPerks(): Void {
        var enumParam: String;
        var mainTier: String;
        var tierIcon: TierIcon;
        var scaleX: Float;
        var itemKind3: tool.InventItemKind;
        var bmp: Icon;
        var t: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var enumParam2: String;
        var t1: String;
        var tt: Text;
        var me: Main;
        var options: std.Options;
        this.flowPerks.removeChildren();
        this.perks = ([] : Array<{ var bmp: h2d.Bitmap; var f: h2d.Flow; var l: HSprite; var t: Text; }>);
        var first: Bool = true;
        var perksList: Array<tool.InventItem> = pr.Game.ME.hero.inventory.getItemGroup(12);
        var aspectsList: Array<tool.InventItem> = pr.Game.ME.hero.inventory.getItemGroup(15);
        var allList: Array<tool.InventItem> = cast perksList.concat(aspectsList);
        var n: Int = this.getMaxPerksPerPage() * (this.perkPage + 1);
        var allListLength: Int = allList.length;
        var maxI: Int = (n < allListLength ? n : allListLength);
        var maxPerksPerPage: Int = this.getMaxPerksPerPage();
        maxPerksPerPage *= this.perkPage;
        for (i in maxPerksPerPage...maxI) {
            var item: tool.InventItem;
            item = allList[i];
            var line: HSprite;
            line = null;
            if (!first) {
                var zzSmooth: Null<Bool> = null;
                var flowPerks: h2d.Object;
                flowPerks = this.flowPerks;
                var hSprite: HSprite;
                hSprite = new HSprite(Assets.ui, "walterWhite", 0);
                if (flowPerks != null) {
                    flowPerks.addChild(hSprite);
                }
                var pivot: SpritePivot;
                pivot = hSprite.pivot;
                pivot.centerFactorX = 0.0;
                pivot.centerFactorY = 0.0;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                if (zzSmooth != null) {
                    hSprite.smooth = zzSmooth;
                }
                line = hSprite;
                line.alpha = 0.2;
                this.flowPerks.getProperties(line).horizontalAlign = h2d.Flow.FlowAlign.Middle;
            }
            first = false;
            var flow: h2d.Flow;
            flow = new h2d.Flow(this.flowPerks);
            flow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            var flowIcon: h2d.Flow;
            flowIcon = new h2d.Flow(flow);
            flowIcon.set_isVertical(true);
            flowIcon.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            if (Main.ME.options.tierIcons) {
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var itemKind: tool.InventItemKind;
                    itemKind = item.kind;
                    switch (itemKind) {
                        case Weapon(enumParam222):
                            enumParam = enumParam222;
                        case Active(enumParam223):
                            enumParam = enumParam223;
                        case Talisman(enumParam224):
                            enumParam = enumParam224;
                        case BagItem(enumParam225):
                            enumParam = enumParam225;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam226):
                            enumParam = enumParam226;
                        case PreciousLoot(enumParam227):
                            enumParam = enumParam227;
                        case Meta(enumParam228):
                            enumParam = enumParam228;
                        case Perk(enumParam229):
                            enumParam = enumParam229;
                        case Skin(enumParam230):
                            enumParam = enumParam230;
                        case Head(enumParam231):
                            enumParam = enumParam231;
                        case Aspect(enumParam232):
                            enumParam = enumParam232;
                        case BossRushStatueUnlock(enumParam233):
                            enumParam = enumParam233;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                mainTier = item._itemData.tier1;
                enumParam = mainTier;
                tierIcon = new TierIcon(mainTier, flowIcon);
                scaleX = this.get_pixelScale() * 0.6;
                tierIcon.scaleX = scaleX;
                tierIcon.scaleY = scaleX;
                flowIcon.set_paddingBottom(Std.int(10.0 * this.get_pixelScale()));
            }
            itemKind3 = item.kind;
            switch (itemKind3) {
                case Weapon(enumParam210):
                    enumParam = enumParam210;
                case Active(enumParam211):
                    enumParam = enumParam211;
                case Talisman(enumParam212):
                    enumParam = enumParam212;
                case BagItem(enumParam213):
                    enumParam = enumParam213;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam214):
                    enumParam = enumParam214;
                case PreciousLoot(enumParam215):
                    enumParam = enumParam215;
                case Meta(enumParam216):
                    enumParam = enumParam216;
                case Perk(enumParam217):
                    enumParam = enumParam217;
                case Skin(enumParam218):
                    enumParam = enumParam218;
                case Head(enumParam219):
                    enumParam = enumParam219;
                case Aspect(enumParam220):
                    enumParam = enumParam220;
                case BossRushStatueUnlock(enumParam221):
                    enumParam = enumParam221;
            }
            bmp = Icon.createItemIcon(enumParam, flowIcon);
            t = "";
            if (Main.ME.options.synergyFeedback) {
                if (item._itemData == null) {
                    dataItem2 = Data.item;
                    itemKind2 = item.kind;
                    switch (itemKind2) {
                        case Weapon(enumParam234):
                            enumParam2 = enumParam234;
                        case Active(enumParam235):
                            enumParam2 = enumParam235;
                        case Talisman(enumParam236):
                            enumParam2 = enumParam236;
                        case BagItem(enumParam237):
                            enumParam2 = enumParam237;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam238):
                            enumParam2 = enumParam238;
                        case PreciousLoot(enumParam239):
                            enumParam2 = enumParam239;
                        case Meta(enumParam240):
                            enumParam2 = enumParam240;
                        case Perk(enumParam241):
                            enumParam2 = enumParam241;
                        case Skin(enumParam242):
                            enumParam2 = enumParam242;
                        case Head(enumParam243):
                            enumParam2 = enumParam243;
                        case Aspect(enumParam244):
                            enumParam2 = enumParam244;
                        case BossRushStatueUnlock(enumParam245):
                            enumParam2 = enumParam245;
                    }
                    item._itemData = dataItem2.byId.get(enumParam2);
                }
                for (synergy in (cast item._itemData.synergy : Array<{ var tag: String; var trigger: Bool; }>)) {
                    t = t + SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                }
            }
            enumParam2 = item.getGameplayDesc(null);
            t1 = t + enumParam2;
            tt = Assets.makeText(Lang.t.untranslated(t1), null, false, flow);
            me = Main.ME;
            options = me.options;
            tt.customScale = me.options.itemDescTextScale;
            this.perks.push({ f: flow, bmp: bmp, t: tt, l: line });
        }
        if (this.getPerkPagesCount() > 1) {
            var clScroll: ControlLabel = new ControlLabel([26, 27], Lang.t.untranslated((this.perkPage + 1) + "/" + this.getPerkPagesCount()), null, null, null, null);
            this.flowPerks.addChild(clScroll);
            this.flowPerks.getProperties(clScroll).horizontalAlign = h2d.Flow.FlowAlign.Middle;
        }
    }

    public function getPerkPagesCount(): Int {
        var value: Float = (pr.Game.ME.hero.inventory.getItemGroup(12).length + pr.Game.ME.hero.inventory.getItemGroup(15).length) / this.getMaxPerksPerPage();
        var n: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int = Std.int(value - 0.5);
                n = (n3 < value ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        return n < 1 ? 1 : n;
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
        {
        var title3: Text = this.title;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var x: Float = Std.int(customStageWidth - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.posChanged = true;
        @:bypassAccessor title3.x = x;
        var title4: Text = this.title;
        var bg4: BG = this.bg;
        var str: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str;
        }
        var process2: Process = bg4.process;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var title5: Text = this.title;
        var value: Float = title5.get_textHeight() * title5.scaleY;
        var y: Float = (cast(v02, Float) * 0.01 * customStageHeight - Std.int(value)) * 0.5;
        title4.posChanged = true;
        @:bypassAccessor title4.y = y;
        }
        this.weaLeft.onResize();
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg5: BG = this.bg;
        var str2: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v07: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + str2;
        }
        var process6: Process = bg5.process;
        var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var str3: String = (bg5.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v03: Null<Float> = (cast Data.gui.byId.get(str3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + str3;
        }
        var process3: Process = bg5.process;
        var customStageHeight4: Float = customStageHeight2;
        var value2: Float = cast(v07, Float) * 0.01 * customStageHeight3;
        var value3: Float = cast(v03, Float) * 0.01;
        var customStageHeight5: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value4: Float = customStageHeight4 - (value2 + value3 * customStageHeight5);
        var padV: Int = Std.int((value4 - this.weaLeft.hei * 2) / 3.0);
        var weaLeft2: NewItemDesc = this.weaLeft;
        var rpGuiKey = "pa_paddingLeftRight";
        var v04: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        var x2: Float = cast(v04, Float) * this.get_pixelScale();
        weaLeft2.posChanged = true;
        @:bypassAccessor weaLeft2.x = x2;
        var weaLeft3: NewItemDesc = this.weaLeft;
        var bg2: BG = this.bg;
        rpGuiKey = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v08 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        var process4: Process = bg2.process;
        var customStageHeight6: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        weaLeft3.posChanged = true;
        @:bypassAccessor weaLeft3.y = cast(v08, Float) * 0.01 * customStageHeight6 + padV;
        var arrowTopWea: HSprite = this.arrowTopWea;
        var pixelScale: Float = this.get_pixelScale();
        arrowTopWea.posChanged = true;
        @:bypassAccessor arrowTopWea.scaleX = pixelScale;
        arrowTopWea.posChanged = true;
        @:bypassAccessor arrowTopWea.scaleY = pixelScale;
        this.ciSwapWea.onResize();
        var arrowBotWea: HSprite = this.arrowBotWea;
        var pixelScale2: Float = this.get_pixelScale();
        arrowBotWea.posChanged = true;
        @:bypassAccessor arrowBotWea.scaleX = pixelScale2;
        arrowBotWea.posChanged = true;
        @:bypassAccessor arrowBotWea.scaleY = pixelScale2;
        this.flowMiddleWea.set_verticalSpacing(Std.int(2.0 * this.get_pixelScale()));
        this.flowMiddleWea.reflow();
        var flowMiddleWea2: h2d.Flow = this.flowMiddleWea;
        flowMiddleWea2.posChanged = true;
        @:bypassAccessor flowMiddleWea2.x = this.weaLeft.x + this.weaLeft.wid;
        var flowMiddleWea3: h2d.Flow = this.flowMiddleWea;
        var y2: Float = this.weaLeft.y + (this.weaLeft.hei - this.flowMiddleWea.get_outerHeight()) * 0.5;
        flowMiddleWea3.posChanged = true;
        @:bypassAccessor flowMiddleWea3.y = y2;
        this.weaRight.onResize();
        var weaRight2: NewItemDesc = this.weaRight;
        var x3: Float = this.flowMiddleWea.x + this.flowMiddleWea.get_outerWidth();
        weaRight2.posChanged = true;
        @:bypassAccessor weaRight2.x = x3;
        var weaRight3: NewItemDesc = this.weaRight;
        weaRight3.posChanged = true;
        @:bypassAccessor weaRight3.y = this.weaLeft.y;
        this.skillLeft.onResize();
        var skillLeft2: NewItemDesc = this.skillLeft;
        skillLeft2.posChanged = true;
        @:bypassAccessor skillLeft2.x = this.weaLeft.x;
        var skillLeft3: NewItemDesc = this.skillLeft;
        skillLeft3.posChanged = true;
        @:bypassAccessor skillLeft3.y = this.weaLeft.y + this.weaLeft.hei + padV;
        var arrowTopSki: HSprite = this.arrowTopSki;
        var pixelScale3: Float = this.get_pixelScale();
        arrowTopSki.posChanged = true;
        @:bypassAccessor arrowTopSki.scaleX = pixelScale3;
        arrowTopSki.posChanged = true;
        @:bypassAccessor arrowTopSki.scaleY = pixelScale3;
        this.ciSwapSki.onResize();
        var arrowBotSki: HSprite = this.arrowBotSki;
        var pixelScale4: Float = this.get_pixelScale();
        arrowBotSki.posChanged = true;
        @:bypassAccessor arrowBotSki.scaleX = pixelScale4;
        arrowBotSki.posChanged = true;
        @:bypassAccessor arrowBotSki.scaleY = pixelScale4;
        this.flowMiddleSki.set_verticalSpacing(Std.int(2.0 * this.get_pixelScale()));
        this.flowMiddleSki.reflow();
        var flowMiddleSki2: h2d.Flow = this.flowMiddleSki;
        flowMiddleSki2.posChanged = true;
        @:bypassAccessor flowMiddleSki2.x = this.skillLeft.x + this.skillLeft.wid;
        {
        var flowMiddleSki3: h2d.Flow = this.flowMiddleSki;
        var y3: Float = this.skillLeft.y + (this.skillLeft.hei - this.flowMiddleSki.get_outerHeight()) * 0.5;
        flowMiddleSki3.posChanged = true;
        @:bypassAccessor flowMiddleSki3.y = y3;
        }
        this.skillRight.onResize();
        {
        var skillRight2: NewItemDesc = this.skillRight;
        var x4: Float = this.flowMiddleSki.x + this.flowMiddleSki.get_outerWidth();
        skillRight2.posChanged = true;
        @:bypassAccessor skillRight2.x = x4;
        }
        var skillRight3: NewItemDesc = this.skillRight;
        skillRight3.posChanged = true;
        @:bypassAccessor skillRight3.y = this.skillLeft.y;
        var backpackFlowHeight: Int = Std.int(this.get_pixelScale() * 42.0);
        {
        var amulet2: NewItemDesc = this.amulet;
        var x5: Float = this.weaRight.x + this.weaRight.wid + Std.int(8.0 * this.get_pixelScale());
        amulet2.posChanged = true;
        @:bypassAccessor amulet2.x = x5;
        }
        var amulet3: NewItemDesc = this.amulet;
        amulet3.posChanged = true;
        @:bypassAccessor amulet3.y = this.weaLeft.y;
        var amulet4: NewItemDesc = this.amulet;
        var value5: Float = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - this.amulet.x;
        rpGuiKey = "pa_paddingLeftRight";
        var v09: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v09 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        amulet4.onResize(value5 - cast(v09, Float) * this.get_pixelScale(), this.hasBackpack ? this.weaRight.hei - backpackFlowHeight - padV : -1.0);
        if (this.hasBackpack) {
            var backpackFlow2: h2d.Flow = this.backpackFlow;
            var backpackBox2: UIBox = this.backpackBox;
            backpackBox2.posChanged = true;
            backpackFlow2.posChanged = true;
            @:bypassAccessor backpackFlow2.x = @:bypassAccessor backpackBox2.x = this.amulet.x;
            var backpackFlow3: h2d.Flow = this.backpackFlow;
            var backpackBox3: UIBox = this.backpackBox;
            backpackBox3.posChanged = true;
            backpackFlow3.posChanged = true;
            var value6: Float = this.skillLeft.y - backpackFlowHeight;
            @:bypassAccessor backpackFlow3.y = @:bypassAccessor backpackBox3.y = value6 - padV;
            this.backpackFlow.set_minWidth(this.backpackFlow.set_maxWidth(this.amulet.wid));
            this.backpackFlow.set_minHeight(this.backpackFlow.set_maxHeight(backpackFlowHeight));
            this.backpackBox.onResize(cast(this.backpackFlow.minWidth, Int), cast(this.backpackFlow.minHeight, Int));
            var skillBackpack2: Skill = this.skillBackpack;
            skillBackpack2.posChanged = true;
            @:bypassAccessor skillBackpack2.x = 0.0;
            var skillBackpack3: Skill = this.skillBackpack;
            skillBackpack3.posChanged = true;
            @:bypassAccessor skillBackpack3.y = 0.0;
            var rpTextA = this.backpackTextFlow;
            var rpTextB = this.backpackTextFlow;
            var amuletWid: Int = this.amulet.wid;
            var skillBackpack4: Skill = this.skillBackpack;

            var rpIcon: Float = Skill.ICONBG_SIZE + (skillBackpack4.mainBg == null ? 0 : 2);
            var rpSize = skillBackpack4.get_pixelScale() * rpIcon;
            rpTextA.set_minWidth(rpTextB.set_maxWidth(amuletWid - Std.int(rpSize)));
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
        @:bypassAccessor flowPerks3.x = this.amulet.x;
        var flowPerks4: h2d.Flow = this.flowPerks;
        flowPerks4.posChanged = true;
        @:bypassAccessor flowPerks4.y = this.skillLeft.y;
        this.fbPerks.onResize(cast(this.flowPerks.maxWidth, Int), this.skillRight.hei);
        var fbPerks: UIBox = this.fbPerks;
        fbPerks.posChanged = true;
        @:bypassAccessor fbPerks.x = this.flowPerks.x;
        fbPerks.posChanged = true;
        @:bypassAccessor fbPerks.y = this.flowPerks.y;
        if (this.tierBar != null) {
            this.tierBar.onResize();
        }
        {
        var botMenu2: h2d.Flow = this.botMenu;
        var n: Int = Std.int(this.get_pixelScale() * 10.0);
        botMenu2.set_paddingLeft(n);
        botMenu2.set_paddingRight(n);
        }
        for (option in this.options) {
            option.t.onResize();
            var n2: Int = 0;
            if (this.tierBar != null) {
                var tierBar: TierBar = this.tierBar;
                n2 += Std.int(Math.round(tierBar.widAsk * tierBar.get_pixelScale()) * 3 + Std.int(2.0 * tierBar.get_pixelScale()) * 2);
            }
            var t2: Text = option.t;
            var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value7: Float = (customStageWidth2 - n2 - this.botMenu.paddingLeft * 2) / this.options.length;
            var value8: Int = Std.int(value7);
            var properties: h2d.Flow.FlowProperties = this.botMenu.getProperties(option.t);
            var rpWanted: Float = cast((properties.minWidth = value8), Int);
            t2.maxWidthWanted = rpWanted;
            t2.onResize();
            var inter: h2d.Interactive = option.inter;
            inter.width = cast(this.botMenu.getProperties(option.t).minWidth, Int) / option.t.scaleX;
            option.inter.height = option.t.get_textHeight();
            var n3: Int = Std.int(this.get_pixelScale() * 2.0);
            this.botMenu.getProperties(option.t).paddingTop = -n3;
        }
        var botMenu3: h2d.Flow = this.botMenu;
        var botMenu4: h2d.Flow = this.botMenu;
        var bg6: BG = this.bg;
        var str4: String = (bg6.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v05: Null<Float> = (cast Data.gui.byId.get(str4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + str4;
        }
        var process7: Process = bg6.process;
        var value9: Float = cast(v05, Float) * 0.01;
        var rpHeight = value9 * (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        botMenu3.set_minHeight(botMenu4.set_maxHeight(Std.int(rpHeight)));
        this.botMenu.reflow();
        {
        var botMenu5: h2d.Flow = this.botMenu;
        var customStageHeight7: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg3: BG = this.bg;
        var str5: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(str5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + str5;
        }
        var process5: Process = bg3.process;
        var customStageHeight8: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        botMenu5.posChanged = true;
        @:bypassAccessor botMenu5.y = customStageHeight7 - cast(v06, Float) * 0.01 * customStageHeight8;
        }
        var selection2: HSprite = this.selection;
        var pixelScale5: Float = this.get_pixelScale();
        selection2.posChanged = true;
        @:bypassAccessor selection2.scaleX = pixelScale5;
        selection2.posChanged = true;
        @:bypassAccessor selection2.scaleY = pixelScale5;
        var curOptionId: Int = this.curOptionId;
        if (curOptionId == this.options.length) {
            curOptionId = 0;
        }
        if (curOptionId < 0) {
            curOptionId = this.options.length - 1;
        }
        if (this.curOptionId != curOptionId) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = curOptionId;
        var globalToLocal: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var x6: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var y4: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        var color2: h3d.Vector;
        if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
            {
            var selectionColor: h3d.Vector = this.selection.color;
            var value10: Null<Float> = 1.0;
            if (value10 == null) {
                value10 = 1.0;
            }
            var n4: Int = Std.int(cast(value10, Float) * 255.0) << 24 | 10060031;
            @:bypassAccessor selectionColor.x = (n4 >> 16 & 255) / 255.0;
            @:bypassAccessor selectionColor.y = (n4 >> 8 & 255) / 255.0;
            selectionColor.z = (n4 & 255) / 255.0;
            selectionColor.w = (n4 >>> 24) / 255.0;
            }
            this.options[this.curOptionId].t.set_textColor(10060031);
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            color2 = this.selection.color;
            var value11: Null<Float> = 1.0;
            if (value11 == null) {
                value11 = 1.0;
            }
            var n5: Int = Std.int(cast(value11, Float) * 255.0) << 24 | 16777215;
            @:bypassAccessor color2.x = (n5 >> 16 & 255) / 255.0;
            @:bypassAccessor color2.y = (n5 >> 8 & 255) / 255.0;
            color2.z = (n5 & 255) / 255.0;
            color2.w = (n5 >>> 24) / 255.0;
        }
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        @:bypassAccessor selection3.x = x6;
        var selection4: HSprite = this.selection;
        selection4.posChanged = true;
        @:bypassAccessor selection4.y = y4;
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
            var isPressedDir: Bool;
            if (this.curOptionId < this.options.length - 1) {
                var controller12: tool.Controller.ControllerAccess = this.controller;
                isPressedDir = ((controller12.isDownDir(13)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller13: tool.Controller.ControllerAccess = this.controller;
                isPressedDir = controller13.isPressedDir(13);
            }
            if (isPressedDir) {
                {
                    var curOptionId: Int = this.curOptionId + 1;
                    if (curOptionId == this.options.length) {
                        curOptionId = 0;
                    }
                    if (curOptionId < 0) {
                        curOptionId = this.options.length - 1;
                    }
                    if (this.curOptionId != curOptionId) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    }
                    this.curOptionId = curOptionId;
                }
                var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var x: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var y: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                    var selectionColor: h3d.Vector = this.selection.color;
                    var value: Null<Float> = 1.0;
                    if (value == null) {
                        value = 1.0;
                    }
                    var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 10060031;
                    selectionColor.x = (n >> 16 & 255) / 255.0;
                    selectionColor.y = (n >> 8 & 255) / 255.0;
                    selectionColor.z = (n & 255) / 255.0;
                    selectionColor.w = (n >>> 24) / 255.0;
                    this.options[this.curOptionId].t.set_textColor(10060031);
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var color: h3d.Vector = this.selection.color;
                    var value2: Null<Float> = 1.0;
                    if (value2 == null) {
                        value2 = 1.0;
                    }
                    var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 16777215;
                    color.x = (n2 >> 16 & 255) / 255.0;
                    color.y = (n2 >> 8 & 255) / 255.0;
                    color.z = (n2 & 255) / 255.0;
                    color.w = (n2 >>> 24) / 255.0;
                }
                var selection2: HSprite = this.selection;
                selection2.x = x;
                var selection3: HSprite = this.selection;
                selection3.y = y;
                var cd2: Cooldown = this.cd;
                var rtTimer4324 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer4324.baseFps, false, null);
                var cd3: Cooldown = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var isPressedDir2: Bool;
            if (this.curOptionId > 0) {
                var controller14: tool.Controller.ControllerAccess = this.controller;
                isPressedDir2 = ((controller14.isDownDir(11)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller15: tool.Controller.ControllerAccess = this.controller;
                isPressedDir2 = controller15.isPressedDir(11);
            }
            if (isPressedDir2) {
                {
                    var curOptionId2: Int = this.curOptionId - 1;
                    if (curOptionId2 == this.options.length) {
                        curOptionId2 = 0;
                    }
                    if (curOptionId2 < 0) {
                        curOptionId2 = this.options.length - 1;
                    }
                    if (this.curOptionId != curOptionId2) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    }
                    this.curOptionId = curOptionId2;
                }
                var globalToLocal3: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var x2: Float = globalToLocal3.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var y2: Float = globalToLocal3.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                    var selectionColor2: h3d.Vector = this.selection.color;
                    var value3: Null<Float> = 1.0;
                    if (value3 == null) {
                        value3 = 1.0;
                    }
                    var n3: Int = Std.int(cast(value3, Float) * 255.0) << 24 | 10060031;
                    selectionColor2.x = (n3 >> 16 & 255) / 255.0;
                    selectionColor2.y = (n3 >> 8 & 255) / 255.0;
                    selectionColor2.z = (n3 & 255) / 255.0;
                    selectionColor2.w = (n3 >>> 24) / 255.0;
                    this.options[this.curOptionId].t.set_textColor(10060031);
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var color2: h3d.Vector = this.selection.color;
                    var value4: Null<Float> = 1.0;
                    if (value4 == null) {
                        value4 = 1.0;
                    }
                    var n4: Int = Std.int(cast(value4, Float) * 255.0) << 24 | 16777215;
                    color2.x = (n4 >> 16 & 255) / 255.0;
                    color2.y = (n4 >> 8 & 255) / 255.0;
                    color2.z = (n4 & 255) / 255.0;
                    color2.w = (n4 >>> 24) / 255.0;
                }
                var selection4: HSprite = this.selection;
                selection4.x = x2;
                var selection5: HSprite = this.selection;
                selection5.y = y2;
                var cd4: Cooldown = this.cd;
                var rtTimer8707 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer8707.baseFps, false, null);
                var cd5: Cooldown = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller16: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller16.isDownDir(12);
            var flag: Bool;
            if (!isDownDir) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                flag = !((controller2.isDownDir(10)) : Bool);
            } else {
                flag = false;
            }
            if (flag) {
                var cd6: Cooldown = this.cd;
                for (item in cd6.cdList) {
                    if (item.k == 218103808) {
                        var cdList: Array<CdInst> = cast cd6.cdList;
                        cdList.remove(item);
                        item.frames = 0.0;
                        item.cb = null;
                        cd6.fastCheck.remove(item.k);
                        break;
                    }
                }
            }
            var controller17: tool.Controller.ControllerAccess = this.controller;
            var isDown: Bool = controller17.isDown(27);
            var isDown2: Bool;
            if (!isDown) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                isDown2 = controller3.isDown(12);
            } else {
                isDown2 = true;
            }
            var flag2: Bool;
            if (!isDown2) {
                var controller18: tool.Controller.ControllerAccess = this.controller;
                var n5: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller18.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone2: Null<Float> = controller18.rightDeadZone;
                flag2 = (((if (controller18.isInputLocked()) 0.0 else if (controller18.parent.isHeld(back)) -1.0 * n5 else if (controller18.parent.isHeld(forward)) 1.0 * n5 else if (controller18.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks) total += controller18.parent.gc.stickValue(stick, rightDeadZone2);
                    total * n5;
                })) : Float) < 0.0;
            } else {
                flag2 = true;
            }
            if (flag2) {
                var weaLeft2: NewItemDesc = this.weaLeft;
                if ((((weaLeft2.scrollableMask == null ? false : weaLeft2.scrollableContentHeight > weaLeft2.scrollableMask.height)) : Bool)) {
                    var scrollableContent2: h2d.Layers = weaLeft2.scrollableContent;
                    var y3: Float = scrollableContent2.y - Std.int(weaLeft2.get_pixelScale() * 5.0);
                    scrollableContent2.y = y3;
                    var scrollableContentY: Float = weaLeft2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        var scrollableContent3: h2d.Layers = weaLeft2.scrollableContent;
                        scrollableContent3.y = 0.0;
                    }
                    if (((weaLeft2.scrollableContent.y + weaLeft2.scrollableContentHeight) : Float) < weaLeft2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers = weaLeft2.scrollableContent;
                        scrollableContent4.y = weaLeft2.scrollableMask.height - weaLeft2.scrollableContentHeight;
                    }
                }
                var weaRight2: NewItemDesc = this.weaRight;
                if ((((weaRight2.scrollableMask == null ? false : weaRight2.scrollableContentHeight > weaRight2.scrollableMask.height)) : Bool)) {
                    var scrollableContent5: h2d.Layers = weaRight2.scrollableContent;
                    var y4: Float = scrollableContent5.y - Std.int(weaRight2.get_pixelScale() * 5.0);
                    scrollableContent5.y = y4;
                    var scrollableContentY2: Float = weaRight2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers = weaRight2.scrollableContent;
                        scrollableContent6.y = 0.0;
                    }
                    if (((weaRight2.scrollableContent.y + weaRight2.scrollableContentHeight) : Float) < weaRight2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers = weaRight2.scrollableContent;
                        scrollableContent7.y = weaRight2.scrollableMask.height - weaRight2.scrollableContentHeight;
                    }
                }
                var skillLeft2: NewItemDesc = this.skillLeft;
                if ((((skillLeft2.scrollableMask == null ? false : skillLeft2.scrollableContentHeight > skillLeft2.scrollableMask.height)) : Bool)) {
                    var scrollableContent8: h2d.Layers = skillLeft2.scrollableContent;
                    var y5: Float = scrollableContent8.y - Std.int(skillLeft2.get_pixelScale() * 5.0);
                    scrollableContent8.y = y5;
                    var scrollableContentY3: Float = skillLeft2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers = skillLeft2.scrollableContent;
                        scrollableContent9.y = 0.0;
                    }
                    if (((skillLeft2.scrollableContent.y + skillLeft2.scrollableContentHeight) : Float) < skillLeft2.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers = skillLeft2.scrollableContent;
                        scrollableContent10.y = skillLeft2.scrollableMask.height - skillLeft2.scrollableContentHeight;
                    }
                }
                var skillRight2: NewItemDesc = this.skillRight;
                if ((((skillRight2.scrollableMask == null ? false : skillRight2.scrollableContentHeight > skillRight2.scrollableMask.height)) : Bool)) {
                    var scrollableContent11: h2d.Layers = skillRight2.scrollableContent;
                    var y6: Float = scrollableContent11.y - Std.int(skillRight2.get_pixelScale() * 5.0);
                    scrollableContent11.y = y6;
                    var scrollableContentY4: Float = skillRight2.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers = skillRight2.scrollableContent;
                        scrollableContent12.y = 0.0;
                    }
                    if (((skillRight2.scrollableContent.y + skillRight2.scrollableContentHeight) : Float) < skillRight2.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers = skillRight2.scrollableContent;
                        scrollableContent13.y = skillRight2.scrollableMask.height - skillRight2.scrollableContentHeight;
                    }
                }
                var amulet2: NewItemDesc = this.amulet;
                if ((((amulet2.scrollableMask == null ? false : amulet2.scrollableContentHeight > amulet2.scrollableMask.height)) : Bool)) {
                    var scrollableContent14: h2d.Layers = amulet2.scrollableContent;
                    var y7: Float = scrollableContent14.y - Std.int(amulet2.get_pixelScale() * 5.0);
                    scrollableContent14.y = y7;
                    var scrollableContentY5: Float = amulet2.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        var scrollableContent15: h2d.Layers = amulet2.scrollableContent;
                        scrollableContent15.y = 0.0;
                    }
                    if (((amulet2.scrollableContent.y + amulet2.scrollableContentHeight) : Float) < amulet2.scrollableMask.height) {
                        var scrollableContent16: h2d.Layers = amulet2.scrollableContent;
                        scrollableContent16.y = amulet2.scrollableMask.height - amulet2.scrollableContentHeight;
                    }
                }
            }
            var controller19: tool.Controller.ControllerAccess = this.controller;
            var isDown3: Bool = controller19.isDown(26);
            var isDown4: Bool;
            if (!isDown3) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                isDown4 = controller4.isDown(10);
            } else {
                isDown4 = true;
            }
            var flag3: Bool;
            if (!isDown4) {
                var controller20: tool.Controller.ControllerAccess = this.controller;
                var n6: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller20.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone3: Null<Float> = controller20.rightDeadZone;
                flag3 = (((if (controller20.isInputLocked()) 0.0 else if (controller20.parent.isHeld(back)) -1.0 * n6 else if (controller20.parent.isHeld(forward)) 1.0 * n6 else if (controller20.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks2) total += controller20.parent.gc.stickValue(stick, rightDeadZone3);
                    total * n6;
                })) : Float) > 0.0;
            } else {
                flag3 = true;
            }
            if (flag3) {
                var weaLeft3: NewItemDesc = this.weaLeft;
                if ((((weaLeft3.scrollableMask == null ? false : weaLeft3.scrollableContentHeight > weaLeft3.scrollableMask.height)) : Bool)) {
                    var scrollableContent17: h2d.Layers = weaLeft3.scrollableContent;
                    var y8: Float = scrollableContent17.y + Std.int(weaLeft3.get_pixelScale() * 5.0);
                    scrollableContent17.y = y8;
                    var scrollableContentY6: Float = weaLeft3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        var scrollableContent18: h2d.Layers = weaLeft3.scrollableContent;
                        scrollableContent18.y = 0.0;
                    }
                    if (((weaLeft3.scrollableContent.y + weaLeft3.scrollableContentHeight) : Float) < weaLeft3.scrollableMask.height) {
                        var scrollableContent19: h2d.Layers = weaLeft3.scrollableContent;
                        scrollableContent19.y = weaLeft3.scrollableMask.height - weaLeft3.scrollableContentHeight;
                    }
                }
                var weaRight3: NewItemDesc = this.weaRight;
                if ((((weaRight3.scrollableMask == null ? false : weaRight3.scrollableContentHeight > weaRight3.scrollableMask.height)) : Bool)) {
                    var scrollableContent20: h2d.Layers = weaRight3.scrollableContent;
                    var y9: Float = scrollableContent20.y + Std.int(weaRight3.get_pixelScale() * 5.0);
                    scrollableContent20.y = y9;
                    var scrollableContentY7: Float = weaRight3.scrollableContent.y;
                    if (scrollableContentY7 > 0.0) {
                        var scrollableContent21: h2d.Layers = weaRight3.scrollableContent;
                        scrollableContent21.y = 0.0;
                    }
                    if (((weaRight3.scrollableContent.y + weaRight3.scrollableContentHeight) : Float) < weaRight3.scrollableMask.height) {
                        var scrollableContent22: h2d.Layers = weaRight3.scrollableContent;
                        scrollableContent22.y = weaRight3.scrollableMask.height - weaRight3.scrollableContentHeight;
                    }
                }
                var skillLeft3: NewItemDesc = this.skillLeft;
                if ((((skillLeft3.scrollableMask == null ? false : skillLeft3.scrollableContentHeight > skillLeft3.scrollableMask.height)) : Bool)) {
                    var scrollableContent23: h2d.Layers = skillLeft3.scrollableContent;
                    var y10: Float = scrollableContent23.y + Std.int(skillLeft3.get_pixelScale() * 5.0);
                    scrollableContent23.y = y10;
                    var scrollableContentY8: Float = skillLeft3.scrollableContent.y;
                    if (scrollableContentY8 > 0.0) {
                        var scrollableContent24: h2d.Layers = skillLeft3.scrollableContent;
                        scrollableContent24.y = 0.0;
                    }
                    if (((skillLeft3.scrollableContent.y + skillLeft3.scrollableContentHeight) : Float) < skillLeft3.scrollableMask.height) {
                        var scrollableContent25: h2d.Layers = skillLeft3.scrollableContent;
                        scrollableContent25.y = skillLeft3.scrollableMask.height - skillLeft3.scrollableContentHeight;
                    }
                }
                var skillRight3: NewItemDesc = this.skillRight;
                if ((((skillRight3.scrollableMask == null ? false : skillRight3.scrollableContentHeight > skillRight3.scrollableMask.height)) : Bool)) {
                    var scrollableContent26: h2d.Layers = skillRight3.scrollableContent;
                    var y11: Float = scrollableContent26.y + Std.int(skillRight3.get_pixelScale() * 5.0);
                    scrollableContent26.y = y11;
                    var scrollableContentY9: Float = skillRight3.scrollableContent.y;
                    if (scrollableContentY9 > 0.0) {
                        var scrollableContent27: h2d.Layers = skillRight3.scrollableContent;
                        scrollableContent27.y = 0.0;
                    }
                    if (((skillRight3.scrollableContent.y + skillRight3.scrollableContentHeight) : Float) < skillRight3.scrollableMask.height) {
                        var scrollableContent28: h2d.Layers = skillRight3.scrollableContent;
                        scrollableContent28.y = skillRight3.scrollableMask.height - skillRight3.scrollableContentHeight;
                    }
                }
                var amulet3: NewItemDesc = this.amulet;
                if ((((amulet3.scrollableMask == null ? false : amulet3.scrollableContentHeight > amulet3.scrollableMask.height)) : Bool)) {
                    var scrollableContent29: h2d.Layers = amulet3.scrollableContent;
                    var y12: Float = scrollableContent29.y + Std.int(amulet3.get_pixelScale() * 5.0);
                    scrollableContent29.y = y12;
                    var scrollableContentY10: Float = amulet3.scrollableContent.y;
                    if (scrollableContentY10 > 0.0) {
                        var scrollableContent30: h2d.Layers = amulet3.scrollableContent;
                        scrollableContent30.y = 0.0;
                    }
                    if (((amulet3.scrollableContent.y + amulet3.scrollableContentHeight) : Float) < amulet3.scrollableMask.height) {
                        var scrollableContent31: h2d.Layers = amulet3.scrollableContent;
                        scrollableContent31.y = amulet3.scrollableMask.height - amulet3.scrollableContentHeight;
                    }
                }
            }
            var controller21: tool.Controller.ControllerAccess = this.controller;
            if (((controller21.isDown(34)) : Bool)) {
                this.startSwapBackpack();
            }
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller5.isPressed(26);
            var flag4: Bool;
            var flag5: Bool;
            if (!isPressed) {
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var n7: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks3: Array<Int> = controller6.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone4: Null<Float> = controller6.rightDeadZone;
                if ((((if (controller6.isInputLocked()) 0.0 else if (controller6.parent.isHeld(back)) -1.0 * n7 else if (controller6.parent.isHeld(forward)) 1.0 * n7 else if (controller6.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks3) total += controller6.parent.gc.stickValue(stick, rightDeadZone4);
                    total * n7;
                })) : Float) >= 0.5) {
                    var lastDy2: Float = this.lastDy;
                    flag5 = (lastDy2 < 0.0 ? -lastDy2 : lastDy2) <= 0.3;
                } else {
                    flag5 = false;
                }
            } else {
                flag5 = true;
            }
            if (flag5) {
                if (!this.movedLastFrame) {
                    this.perkPage--;
                    if (this.perkPage < 0) {
                        this.perkPage = this.getPerkPagesCount() - 1;
                    }
                    this.reflowPerks();
                    this.movedLastFrame = true;
                }
            } else {
                var controller22: tool.Controller.ControllerAccess = this.controller;
                var isPressed2 = controller22.isPressed(27);
                var flag6: Bool;
                if (!isPressed2) {
                    var controller7: tool.Controller.ControllerAccess = this.controller;
                    var n8: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks4: Array<Int> = controller7.getCameraSticks(true);
                    var back = 31;
                    var forward = 29;
                    var rightDeadZone5: Null<Float> = controller7.rightDeadZone;
                    var value5 = (((if (controller7.isInputLocked()) 0.0 else if (controller7.parent.isHeld(back)) -1.0 * n8 else if (controller7.parent.isHeld(forward)) 1.0 * n8 else if (controller7.parent.gc == null) 0.0 else {
                        var total: Float = 0.0;
                        for (stick in cameraSticks4) total += controller7.parent.gc.stickValue(stick, rightDeadZone5);
                        total * n8;
                    })) : Float);
                    if (value5 <= -0.5) {
                        var lastDy3: Float = this.lastDy;
                        flag6 = (lastDy3 < 0.0 ? -lastDy3 : lastDy3) <= 0.3;
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = true;
                }
                if (flag6) {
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
            var n9: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks5: Array<Int> = controller23.getCameraSticks(true);
            var back = 31;
            var forward = 29;
            var rightDeadZone6: Null<Float> = controller23.rightDeadZone;
            this.lastDy = (((if (controller23.isInputLocked()) 0.0 else if (controller23.parent.isHeld(back)) -1.0 * n9 else if (controller23.parent.isHeld(forward)) 1.0 * n9 else if (controller23.parent.gc == null) 0.0 else {
                var total: Float = 0.0;
                for (stick in cameraSticks5) total += controller23.parent.gc.stickValue(stick, rightDeadZone6);
                total * n9;
            })) : Float);
            var controller24: tool.Controller.ControllerAccess = this.controller;
            var isPressed3 = controller24.isPressed(14);
            if (isPressed3) {
                if (!this.locked) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    this.options[this.curOptionId].cb();
                }
            } else {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var isPressed4 = controller8.isPressed(20);
                if (isPressed4) {
                    if (pr.Game.ME.hero.inventory.nbWeapons >= 2) {
                        var cd7: Cooldown = this.cd;
                        cd7._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                        var weaLeftX: Float = this.weaLeft.x;
                        var weaRightX: Float = this.weaRight.x;
                        var weaLeft4: NewItemDesc = this.weaLeft;
                        this.weaLeft = this.weaRight;
                        this.weaRight = weaLeft4;
                        var tw3: Tweenie = this.tw;
                        this.tw1 = tw3.create_(function(): Dynamic { return this.weaLeft.x; }, function(x3: Dynamic) {
                            var arg0WeaLeft: NewItemDesc = this.weaLeft;
                            arg0WeaLeft.x = cast(x3, Float);
                        }, null, weaLeftX, null, 200.0);
                        var tw4: Tweenie = this.tw;
                        this.tw2 = tw4.create_(function(): Dynamic { return this.weaRight.x; }, function(x3: Dynamic) {
                            var arg0WeaRight: NewItemDesc = this.weaRight;
                            arg0WeaRight.x = cast(x3, Float);
                        }, null, weaRightX, null, 200.0);
                        pr.Game.ME.hero.inventory.swapWeapons();
                        pr.Game.ME.hero.onEquipedItemsChange(true);
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_switch_weapon.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    }
                } else {
                    var controller9: tool.Controller.ControllerAccess = this.controller;
                    var isPressed5 = controller9.isPressed(21);
                    if (isPressed5) {
                        var cd8: Cooldown = this.cd;
                        cd8._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                        var skillLeftX: Float = this.skillLeft.x;
                        var skillRightX: Float = this.skillRight.x;
                        var skillLeft4: NewItemDesc = this.skillLeft;
                        this.skillLeft = this.skillRight;
                        this.skillRight = skillLeft4;
                        var tw5: Tweenie = this.tw;
                        this.tw1 = tw5.create_(function(): Dynamic { return this.skillLeft.x; }, function(x3: Dynamic) {
                            var arg0SkillLeft: NewItemDesc = this.skillLeft;
                            arg0SkillLeft.x = cast(x3, Float);
                        }, null, skillLeftX, null, 200.0);
                        var tw6: Tweenie = this.tw;
                        this.tw2 = tw6.create_(function(): Dynamic { return this.skillRight.x; }, function(x3: Dynamic) {
                            var arg0SkillRight: NewItemDesc = this.skillRight;
                            arg0SkillRight.x = cast(x3, Float);
                        }, null, skillRightX, null, 200.0);
                        pr.Game.ME.hero.inventory.swapSkills();
                        pr.Game.ME.hero.onEquipedItemsChange(true);
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_switch_active.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    } else {
                        var controller10: tool.Controller.ControllerAccess = this.controller;
                        var isPressed6: Bool = controller10.isPressed(16);
                        var isPressed7: Bool;
                        if (!isPressed6) {
                            var controller11: tool.Controller.ControllerAccess = this.controller;
                            isPressed7 = controller11.isPressed(8);
                        } else {
                            isPressed7 = true;
                        }
                        if (isPressed7) {
                            this.shouldClose = true;
                        }
                    }
                }
            }
            if (this.shouldClose) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                var tw7: Tweenie = this.tw;
                tw7.create_(function(): Dynamic { return this.root.alpha; }, function(x3: Dynamic): Void { this.root.alpha = cast(x3, Float); }, cast 1, 0.0, null, 100.0).onEnd = function(): Void { this.destroyed = true; };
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
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
    }
}
