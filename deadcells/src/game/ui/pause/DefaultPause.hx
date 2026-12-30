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
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                var arg0Tw: Tweenie = this.tw;
                arg0Tw.create_(function(): Dynamic { return this.root.alpha; }, function(var1: Dynamic): Void { this.root.alpha = cast(var1, Float); }, cast 1, 0.0, null, 100.0).onEnd = function(): Void { this.destroyed = true; };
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
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        var var127: String;
        interactive.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var var6: Int = this.options.indexOf(var54, null);
            var options2 = this.options;
            if (var6 == options2.length) {
                var6 = 0;
            }
            if (var6 < 0) {
                var6 = this.options.length - 1;
            }
            if (this.curOptionId != var6) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var6;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var var371: Null<Float> = 1.0;
                if (var371 == null) {
                    var371 = 1.0;
                }
                var var379: Int = Std.int(cast(var371, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var379 >> 16 & 255) / 255.0;
                selectionColor.y = (var379 >> 8 & 255) / 255.0;
                selectionColor.z = (var379 & 255) / 255.0;
                selectionColor.w = (var379 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var var423: h3d.Vector = this.selection.color;
                var var425: Null<Float> = 1.0;
                if (var425 == null) {
                    var425 = 1.0;
                }
                var var435: Int = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                var423.x = (var435 >> 16 & 255) / 255.0;
                var423.y = (var435 >> 8 & 255) / 255.0;
                var423.z = (var435 & 255) / 255.0;
                var423.w = (var435 >>> 24) / 255.0;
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
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        interactive2.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var var6: Int = this.options.indexOf(var56, null);
            var options2 = this.options;
            if (var6 == options2.length) {
                var6 = 0;
            }
            if (var6 < 0) {
                var6 = this.options.length - 1;
            }
            if (this.curOptionId != var6) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var6;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var var371: Null<Float> = 1.0;
                if (var371 == null) {
                    var371 = 1.0;
                }
                var var379: Int = Std.int(cast(var371, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var379 >> 16 & 255) / 255.0;
                selectionColor.y = (var379 >> 8 & 255) / 255.0;
                selectionColor.z = (var379 & 255) / 255.0;
                selectionColor.w = (var379 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var var423: h3d.Vector = this.selection.color;
                var var425: Null<Float> = 1.0;
                if (var425 == null) {
                    var425 = 1.0;
                }
                var var435: Int = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                var423.x = (var435 >> 16 & 255) / 255.0;
                var423.y = (var435 >> 8 & 255) / 255.0;
                var423.z = (var435 & 255) / 255.0;
                var423.w = (var435 >>> 24) / 255.0;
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
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            }
        };
        interactive3.onOver = (op) -> {
            if (this.locked) {
                return;
            }
            var var6: Int = this.options.indexOf(var61, null);
            var options2 = this.options;
            if (var6 == options2.length) {
                var6 = 0;
            }
            if (var6 < 0) {
                var6 = this.options.length - 1;
            }
            if (this.curOptionId != var6) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var6;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var var371: Null<Float> = 1.0;
                if (var371 == null) {
                    var371 = 1.0;
                }
                var var379: Int = Std.int(cast(var371, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var379 >> 16 & 255) / 255.0;
                selectionColor.y = (var379 >> 8 & 255) / 255.0;
                selectionColor.z = (var379 & 255) / 255.0;
                selectionColor.w = (var379 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var var423: h3d.Vector = this.selection.color;
                var var425: Null<Float> = 1.0;
                if (var425 == null) {
                    var425 = 1.0;
                }
                var var435: Int = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                var423.x = (var435 >> 16 & 255) / 255.0;
                var423.y = (var435 >> 8 & 255) / 255.0;
                var423.z = (var435 & 255) / 255.0;
                var423.w = (var435 >>> 24) / 255.0;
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
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    this.options[this.curOptionId].cb();
                }
            };
            interactive4.onOver = (op) -> {
                if (this.locked) {
                    return;
                }
                var var6: Int = this.options.indexOf(var64, null);
                var options2 = this.options;
                if (var6 == options2.length) {
                    var6 = 0;
                }
                if (var6 < 0) {
                    var6 = this.options.length - 1;
                }
                if (this.curOptionId != var6) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                }
                this.curOptionId = var6;
                var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                    var selectionColor: h3d.Vector = this.selection.color;
                    var var371: Null<Float> = 1.0;
                    if (var371 == null) {
                        var371 = 1.0;
                    }
                    var var379: Int = Std.int(cast(var371, Float) * 255.0) << 24 | 10060031;
                    selectionColor.x = (var379 >> 16 & 255) / 255.0;
                    selectionColor.y = (var379 >> 8 & 255) / 255.0;
                    selectionColor.z = (var379 & 255) / 255.0;
                    selectionColor.w = (var379 >>> 24) / 255.0;
                    this.options[this.curOptionId].t.set_textColor(10060031);
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var var423: h3d.Vector = this.selection.color;
                    var var425: Null<Float> = 1.0;
                    if (var425 == null) {
                        var425 = 1.0;
                    }
                    var var435: Int = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                    var423.x = (var435 >> 16 & 255) / 255.0;
                    var423.y = (var435 >> 8 & 255) / 255.0;
                    var423.z = (var435 & 255) / 255.0;
                    var423.w = (var435 >>> 24) / 255.0;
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
                var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_start.wav", hxd.res.Sound); }) : hxd.res.Sound);
                new Confirmation(this, confirmText, () -> {
                    var cd2: LaunchMode;
                    if (isScoring) {
                        var baseFlags = 0; var ef = baseFlags | 2;
                        tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37781);
                    }
                    this.destroyed = true;
                    Audio.ME.stopMusic(0.3);
                    Main.ME.writeSave();
                    Main.ME.launchGame(isScoring ? LaunchMode.NewScoringGame : LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode),null,null);
                    return;
                }, function():Void { this.locked = false; }, null, null, loadCache2);
                this.locked = true;
            } };
        this.options.push(var467);
        interactive6.onClick = function(var1: hxd.Event) {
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
            var var6: Int = this.options.indexOf(var467, null);
            var options2 = this.options;
            if (var6 == options2.length) {
                var6 = 0;
            }
            if (var6 < 0) {
                var6 = this.options.length - 1;
            }
            if (this.curOptionId != var6) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var6;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var var371: Null<Float> = 1.0;
                if (var371 == null) {
                    var371 = 1.0;
                }
                var var379: Int = Std.int(cast(var371, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var379 >> 16 & 255) / 255.0;
                selectionColor.y = (var379 >> 8 & 255) / 255.0;
                selectionColor.z = (var379 & 255) / 255.0;
                selectionColor.w = (var379 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var var423: h3d.Vector = this.selection.color;
                var var425: Null<Float> = 1.0;
                if (var425 == null) {
                    var425 = 1.0;
                }
                var var435: Int = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                var423.x = (var435 >> 16 & 255) / 255.0;
                var423.y = (var435 >> 8 & 255) / 255.0;
                var423.z = (var435 & 255) / 255.0;
                var423.w = (var435 >>> 24) / 255.0;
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
                        var baseFlags = 0; var ef = baseFlags | 2;
                        tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37787);
                    }
                    this.destroyed = true;
                    Main.ME.transition(null, () -> new TitleScreen(null), (null:Null<Float>), null);
                }, function():Void { this.locked = false; }, null, null, null);
                this.locked = true;
            } };
        this.options.push(var69);
        interactive5.onClick = function(var1: hxd.Event) {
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
            var var6: Int = this.options.indexOf(var69, null);
            var options2 = this.options;
            if (var6 == options2.length) {
                var6 = 0;
            }
            if (var6 < 0) {
                var6 = this.options.length - 1;
            }
            if (this.curOptionId != var6) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var6;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var79: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var102: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
            if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                var selectionColor: h3d.Vector = this.selection.color;
                var var371: Null<Float> = 1.0;
                if (var371 == null) {
                    var371 = 1.0;
                }
                var var379: Int = Std.int(cast(var371, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var379 >> 16 & 255) / 255.0;
                selectionColor.y = (var379 >> 8 & 255) / 255.0;
                selectionColor.z = (var379 & 255) / 255.0;
                selectionColor.w = (var379 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var var423: h3d.Vector = this.selection.color;
                var var425: Null<Float> = 1.0;
                if (var425 == null) {
                    var425 = 1.0;
                }
                var var435: Int = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                var423.x = (var435 >> 16 & 255) / 255.0;
                var423.y = (var435 >> 8 & 255) / 255.0;
                var423.z = (var435 & 255) / 255.0;
                var423.w = (var435 >>> 24) / 255.0;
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
        var zzSmooth0: Null<Bool> = null;
        var zzParent0: h2d.Object<Dynamic> = null;
        if (var75 == null) {
            var75 = 0.0;
        }
        if (var74 == null) {
            var74 = 0.0;
        }
        if (var493 == null) {
            var493 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "selectMid", var493);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var74, Float);
        pivot2.centerFactorY = cast(var75, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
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
        var zzSmooth1: Null<Bool> = null;
        var flowMiddleWea2: h2d.Object<Dynamic> = this.flowMiddleWea;
        if (var522 == null) {
            var522 = 0.0;
        }
        if (var520 == null) {
            var520 = 0.0;
        }
        if (var518 == null) {
            var518 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrow", var518);
        if (flowMiddleWea2 != null) {
            flowMiddleWea2.addChild(hSprite4);
        }
        var pivot3: SpritePivot = hSprite4.pivot;
        pivot3.centerFactorX = cast(var520, Float);
        pivot3.centerFactorY = cast(var522, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite4.smooth = zzSmooth1;
        }
        this.arrowTopWea = hSprite4;
        this.ciSwapWea = ControlIcon.action(20, cast 0, cast 0, this.flowMiddleWea);
        this.ciSwapWea.onSync = this.onResize;
        var var547: Null<Int> = 0;
        var var549: Null<Float> = cast 0;
        var var551: Null<Float> = cast 0;
        var zzSmooth2: Null<Bool> = null;
        var flowMiddleWea3: h2d.Object<Dynamic> = this.flowMiddleWea;
        if (var551 == null) {
            var551 = 0.0;
        }
        if (var549 == null) {
            var549 = 0.0;
        }
        if (var547 == null) {
            var547 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "arrowReverse", var547);
        if (flowMiddleWea3 != null) {
            flowMiddleWea3.addChild(hSprite5);
        }
        var pivot4: SpritePivot = hSprite5.pivot;
        pivot4.centerFactorX = cast(var549, Float);
        pivot4.centerFactorY = cast(var551, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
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
        var zzSmooth3: Null<Bool> = null;
        var flowMiddleSki2: h2d.Object<Dynamic> = this.flowMiddleSki;
        if (var94 == null) {
            var94 = 0.0;
        }
        if (var578 == null) {
            var578 = 0.0;
        }
        if (var576 == null) {
            var576 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "arrow", var576);
        if (flowMiddleSki2 != null) {
            flowMiddleSki2.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(var578, Float);
        pivot5.centerFactorY = cast(var94, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.arrowTopSki = hSprite2;
        this.ciSwapSki = ControlIcon.action(21, cast 0, cast 0, this.flowMiddleSki);
        this.ciSwapSki.onSync = this.onResize;
        var var601: Null<Int> = 0;
        var var603: Null<Float> = cast 0;
        var var605: Null<Float> = cast 0;
        var zzSmooth4: Null<Bool> = null;
        var flowMiddleSki3: h2d.Object<Dynamic> = this.flowMiddleSki;
        if (var605 == null) {
            var605 = 0.0;
        }
        if (var603 == null) {
            var603 = 0.0;
        }
        if (var601 == null) {
            var601 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowReverse", var601);
        if (flowMiddleSki3 != null) {
            flowMiddleSki3.addChild(hSprite3);
        }
        var pivot6: SpritePivot = hSprite3.pivot;
        pivot6.centerFactorX = cast(var603, Float);
        pivot6.centerFactorY = cast(var605, Float);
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
        this.weaLeft = new NewItemDesc(this, this.iiWLeft, (null:h2d.Object<Dynamic>));
        this.root.addChildAt(this.weaLeft, 2);
        this.weaRight = new NewItemDesc(this, this.iiWRight, (null:h2d.Object<Dynamic>));
        this.root.addChildAt(this.weaRight, 2);
        this.skillLeft = new NewItemDesc(this, this.iiSLeft, (null:h2d.Object<Dynamic>));
        this.root.addChildAt(this.skillLeft, 2);
        this.skillRight = new NewItemDesc(this, this.iiSRight, (null:h2d.Object<Dynamic>));
        this.root.addChildAt(this.skillRight, 2);
        this.amulet = new NewItemDesc(this, pr.Game.ME.hero.inventory.getTalisman(), (null:h2d.Object<Dynamic>));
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
            var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack");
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
            var var124: String;
            if (item != null) {
                var hero2: en.Hero = pr.Game.ME.hero;
                var var123: String;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemKind: tool.InventItemKind = item.kind;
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
                var isAffectedByTier2: Bool = item.isAffectedByTier(hero2, item._itemData.tier1);
                if (isAffectedByTier2) {
                    if (item._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var itemKind2: tool.InventItemKind = item.kind;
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
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var itemKind3: tool.InventItemKind = item.kind;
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
            var var844: String;
            if (item != null) {
                var rpShortName:Bool = false;
                if (item.hasAffix("Legendary")) {
                    var langT: GetText = Lang.t;
                    var itemKind4: tool.InventItemKind = item.kind;
                    switch (itemKind4) {
                        case Weapon(_):
                            var onlyName: String = item.getOnlyName(rpShortName);
                            if (item.hasLevels()) {
                                var124 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var124 = "";
                            }
                            var124 = (onlyName : LocaleString).add(var124);
                        case Active(_):
                            var onlyName2: String = item.getOnlyName(rpShortName);
                            var var862: String;
                            if (item.hasLevels()) {
                                var862 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var862 = "";
                            }
                            var124 = (onlyName2 : LocaleString).add(var862);
                        case Talisman(_):
                            var onlyName3: String = item.getOnlyName(rpShortName);
                            var var871: String;
                            if (item.hasLevels()) {
                                var871 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var871 = "";
                            }
                            var124 = (onlyName3 : LocaleString).add(var871);
                        case BagItem(_):
                            var onlyName4: String = item.getOnlyName(rpShortName);
                            var var880: String;
                            if (item.hasLevels()) {
                                var880 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var880 = "";
                            }
                            var124 = (onlyName4 : LocaleString).add(var880);
                        case __D_Passive:
                            var124 = "";
                        case Consumable(_):
                            var onlyName5: String = item.getOnlyName(rpShortName);
                            var var890: String;
                            if (item.hasLevels()) {
                                var890 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var890 = "";
                            }
                            var124 = (onlyName5 : LocaleString).add(var890);
                        case PreciousLoot(_):
                            var onlyName6: String = item.getOnlyName(rpShortName);
                            var var899: String;
                            if (item.hasLevels()) {
                                var899 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var899 = "";
                            }
                            var124 = (onlyName6 : LocaleString).add(var899);
                        case Meta(_):
                            var onlyName7: String = item.getOnlyName(rpShortName);
                            var var908: String;
                            if (item.hasLevels()) {
                                var908 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var908 = "";
                            }
                            var124 = (onlyName7 : LocaleString).add(var908);
                        case Perk(_):
                            var onlyName8: String = item.getOnlyName(rpShortName);
                            var var917: String;
                            if (item.hasLevels()) {
                                var917 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var917 = "";
                            }
                            var124 = (onlyName8 : LocaleString).add(var917);
                        case Skin(_):
                            var onlyName9: String = item.getOnlyName(rpShortName);
                            var var926: String;
                            if (item.hasLevels()) {
                                var926 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var926 = "";
                            }
                            var124 = (onlyName9 : LocaleString).add(var926);
                        case Head(_):
                            var onlyName10: String = item.getOnlyName(rpShortName);
                            var var935: String;
                            if (item.hasLevels()) {
                                var935 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var935 = "";
                            }
                            var124 = (onlyName10 : LocaleString).add(var935);
                        case Aspect(_):
                            var onlyName11: String = item.getOnlyName(rpShortName);
                            var var944: String;
                            if (item.hasLevels()) {
                                var944 = (" " : LocaleString).add(item.getNameSuffix());
                            } else {
                                var944 = "";
                            }
                            var124 = (onlyName11 : LocaleString).add(var944);
                        case BossRushStatueUnlock(_):
                            var onlyName12: String = item.getOnlyName(rpShortName);
                            var var953: String;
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
                        var langT2: GetText = Lang.t;
                        var itemKind5: tool.InventItemKind = item.kind;
                        switch (itemKind5) {
                            case Weapon(_):
                                var onlyName13: String = item.getOnlyName(rpShortName);
                                if (item.hasLevels()) {
                                    var127 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var127 = "";
                                }
                                var127 = (onlyName13 : LocaleString).add(var127);
                            case Active(_):
                                var onlyName14: String = item.getOnlyName(rpShortName);
                                var var980: String;
                                if (item.hasLevels()) {
                                    var980 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var980 = "";
                                }
                                var127 = (onlyName14 : LocaleString).add(var980);
                            case Talisman(_):
                                var onlyName15: String = item.getOnlyName(rpShortName);
                                var var989: String;
                                if (item.hasLevels()) {
                                    var989 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var989 = "";
                                }
                                var127 = (onlyName15 : LocaleString).add(var989);
                            case BagItem(_):
                                var onlyName16: String = item.getOnlyName(rpShortName);
                                var var998: String;
                                if (item.hasLevels()) {
                                    var998 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var998 = "";
                                }
                                var127 = (onlyName16 : LocaleString).add(var998);
                            case __D_Passive:
                                var127 = "";
                            case Consumable(_):
                                var onlyName17: String = item.getOnlyName(rpShortName);
                                var var1008: String;
                                if (item.hasLevels()) {
                                    var1008 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1008 = "";
                                }
                                var127 = (onlyName17 : LocaleString).add(var1008);
                            case PreciousLoot(_):
                                var onlyName18: String = item.getOnlyName(rpShortName);
                                var var1017: String;
                                if (item.hasLevels()) {
                                    var1017 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1017 = "";
                                }
                                var127 = (onlyName18 : LocaleString).add(var1017);
                            case Meta(_):
                                var onlyName19: String = item.getOnlyName(rpShortName);
                                var var1026: String;
                                if (item.hasLevels()) {
                                    var1026 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1026 = "";
                                }
                                var127 = (onlyName19 : LocaleString).add(var1026);
                            case Perk(_):
                                var onlyName20: String = item.getOnlyName(rpShortName);
                                var var1035: String;
                                if (item.hasLevels()) {
                                    var1035 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1035 = "";
                                }
                                var127 = (onlyName20 : LocaleString).add(var1035);
                            case Skin(_):
                                var onlyName21: String = item.getOnlyName(rpShortName);
                                var var1044: String;
                                if (item.hasLevels()) {
                                    var1044 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1044 = "";
                                }
                                var127 = (onlyName21 : LocaleString).add(var1044);
                            case Head(_):
                                var onlyName22: String = item.getOnlyName(rpShortName);
                                var var1053: String;
                                if (item.hasLevels()) {
                                    var1053 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1053 = "";
                                }
                                var127 = (onlyName22 : LocaleString).add(var1053);
                            case Aspect(_):
                                var onlyName23: String = item.getOnlyName(rpShortName);
                                var var1062: String;
                                if (item.hasLevels()) {
                                    var1062 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1062 = "";
                                }
                                var127 = (onlyName23 : LocaleString).add(var1062);
                            case BossRushStatueUnlock(_):
                                var onlyName24: String = item.getOnlyName(rpShortName);
                                var var1071: String;
                                if (item.hasLevels()) {
                                    var1071 = (" " : LocaleString).add(item.getNameSuffix());
                                } else {
                                    var1071 = "";
                                }
                                var127 = (onlyName24 : LocaleString).add(var1071);
                        }
                        var844 = langT2.untranslated("{" + var127 + "@CL}");
                    } else {
                        var var155: Bool;
                        if (mainTier == null) {
                            if (item._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var itemKind6: tool.InventItemKind = item.kind;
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
                            var155 = item._itemData.tier1 != (var124 = null);
                        } else {
                            var155 = false;
                        }
                        if (var155) {
                            if (item._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var itemKind7: tool.InventItemKind = item.kind;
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
                            var tier12: String = item._itemData.tier1;
                            var nestedShort = false;
                            var var128: String;
                            if (item.hasAffix("Legendary")) {
                                var langT3: GetText = Lang.t;
                                var itemKind8: tool.InventItemKind = item.kind;
                                switch (itemKind8) {
                                    case Weapon(_):
                                        var onlyName25: String = item.getOnlyName(nestedShort);
                                        if (item.hasLevels()) {
                                            var128 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var128 = "";
                                        }
                                        var128 = (onlyName25 : LocaleString).add(var128);
                                    case Active(_):
                                        var onlyName26: String = item.getOnlyName(nestedShort);
                                        var var1144: String;
                                        if (item.hasLevels()) {
                                            var1144 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1144 = "";
                                        }
                                        var128 = (onlyName26 : LocaleString).add(var1144);
                                    case Talisman(_):
                                        var onlyName27: String = item.getOnlyName(nestedShort);
                                        var var1153: String;
                                        if (item.hasLevels()) {
                                            var1153 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1153 = "";
                                        }
                                        var128 = (onlyName27 : LocaleString).add(var1153);
                                    case BagItem(_):
                                        var onlyName28: String = item.getOnlyName(nestedShort);
                                        var var1162: String;
                                        if (item.hasLevels()) {
                                            var1162 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1162 = "";
                                        }
                                        var128 = (onlyName28 : LocaleString).add(var1162);
                                    case __D_Passive:
                                        var128 = "";
                                    case Consumable(_):
                                        var onlyName29: String = item.getOnlyName(nestedShort);
                                        var var1172: String;
                                        if (item.hasLevels()) {
                                            var1172 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1172 = "";
                                        }
                                        var128 = (onlyName29 : LocaleString).add(var1172);
                                    case PreciousLoot(_):
                                        var onlyName30: String = item.getOnlyName(nestedShort);
                                        var var1181: String;
                                        if (item.hasLevels()) {
                                            var1181 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1181 = "";
                                        }
                                        var128 = (onlyName30 : LocaleString).add(var1181);
                                    case Meta(_):
                                        var onlyName31: String = item.getOnlyName(nestedShort);
                                        var var1190: String;
                                        if (item.hasLevels()) {
                                            var1190 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1190 = "";
                                        }
                                        var128 = (onlyName31 : LocaleString).add(var1190);
                                    case Perk(_):
                                        var onlyName32: String = item.getOnlyName(nestedShort);
                                        var var1199: String;
                                        if (item.hasLevels()) {
                                            var1199 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1199 = "";
                                        }
                                        var128 = (onlyName32 : LocaleString).add(var1199);
                                    case Skin(_):
                                        var onlyName33: String = item.getOnlyName(nestedShort);
                                        var var1208: String;
                                        if (item.hasLevels()) {
                                            var1208 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1208 = "";
                                        }
                                        var128 = (onlyName33 : LocaleString).add(var1208);
                                    case Head(_):
                                        var onlyName34: String = item.getOnlyName(nestedShort);
                                        var var1217: String;
                                        if (item.hasLevels()) {
                                            var1217 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1217 = "";
                                        }
                                        var128 = (onlyName34 : LocaleString).add(var1217);
                                    case Aspect(_):
                                        var onlyName35: String = item.getOnlyName(nestedShort);
                                        var var1226: String;
                                        if (item.hasLevels()) {
                                            var1226 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1226 = "";
                                        }
                                        var128 = (onlyName35 : LocaleString).add(var1226);
                                    case BossRushStatueUnlock(_):
                                        var onlyName36: String = item.getOnlyName(nestedShort);
                                        var var1235: String;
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
                                    var langT4: GetText = Lang.t;
                                    var itemKind9: tool.InventItemKind = item.kind;
                                    switch (itemKind9) {
                                        case Weapon(_):
                                            var onlyName37: String = item.getOnlyName(nestedShort);
                                            if (item.hasLevels()) {
                                                var128 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var128 = "";
                                            }
                                            var128 = (onlyName37 : LocaleString).add(var128);
                                        case Active(_):
                                            var onlyName38: String = item.getOnlyName(nestedShort);
                                            var var1263: String;
                                            if (item.hasLevels()) {
                                                var1263 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1263 = "";
                                            }
                                            var128 = (onlyName38 : LocaleString).add(var1263);
                                        case Talisman(_):
                                            var onlyName39: String = item.getOnlyName(nestedShort);
                                            var var1272: String;
                                            if (item.hasLevels()) {
                                                var1272 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1272 = "";
                                            }
                                            var128 = (onlyName39 : LocaleString).add(var1272);
                                        case BagItem(_):
                                            var onlyName40: String = item.getOnlyName(nestedShort);
                                            var var1281: String;
                                            if (item.hasLevels()) {
                                                var1281 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1281 = "";
                                            }
                                            var128 = (onlyName40 : LocaleString).add(var1281);
                                        case __D_Passive:
                                            var128 = "";
                                        case Consumable(_):
                                            var onlyName41: String = item.getOnlyName(nestedShort);
                                            var var1291: String;
                                            if (item.hasLevels()) {
                                                var1291 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1291 = "";
                                            }
                                            var128 = (onlyName41 : LocaleString).add(var1291);
                                        case PreciousLoot(_):
                                            var onlyName42: String = item.getOnlyName(nestedShort);
                                            var var1300: String;
                                            if (item.hasLevels()) {
                                                var1300 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1300 = "";
                                            }
                                            var128 = (onlyName42 : LocaleString).add(var1300);
                                        case Meta(_):
                                            var onlyName43: String = item.getOnlyName(nestedShort);
                                            var var1309: String;
                                            if (item.hasLevels()) {
                                                var1309 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1309 = "";
                                            }
                                            var128 = (onlyName43 : LocaleString).add(var1309);
                                        case Perk(_):
                                            var onlyName44: String = item.getOnlyName(nestedShort);
                                            var var1318: String;
                                            if (item.hasLevels()) {
                                                var1318 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1318 = "";
                                            }
                                            var128 = (onlyName44 : LocaleString).add(var1318);
                                        case Skin(_):
                                            var onlyName45: String = item.getOnlyName(nestedShort);
                                            var var1327: String;
                                            if (item.hasLevels()) {
                                                var1327 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1327 = "";
                                            }
                                            var128 = (onlyName45 : LocaleString).add(var1327);
                                        case Head(_):
                                            var onlyName46: String = item.getOnlyName(nestedShort);
                                            var var1336: String;
                                            if (item.hasLevels()) {
                                                var1336 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1336 = "";
                                            }
                                            var128 = (onlyName46 : LocaleString).add(var1336);
                                        case Aspect(_):
                                            var onlyName47: String = item.getOnlyName(nestedShort);
                                            var var1345: String;
                                            if (item.hasLevels()) {
                                                var1345 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1345 = "";
                                            }
                                            var128 = (onlyName47 : LocaleString).add(var1345);
                                        case BossRushStatueUnlock(_):
                                            var onlyName48: String = item.getOnlyName(nestedShort);
                                            var var1354: String;
                                            if (item.hasLevels()) {
                                                var1354 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var1354 = "";
                                            }
                                            var128 = (onlyName48 : LocaleString).add(var1354);
                                    }
                                    var844 = langT4.untranslated("{" + var128 + "@CL}");
                                } else {
                                    var var182: Bool;
                                    if (tier12 == null) {
                                        if (item._itemData == null) {
                                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var itemKind10: tool.InventItemKind = item.kind;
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
                                        var182 = item._itemData.tier1 != (var127 = null);
                                    } else {
                                        var182 = false;
                                    }
                                    if (var182) {
                                        if (item._itemData == null) {
                                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                            var itemKind11: tool.InventItemKind = item.kind;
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
                                            var langT5: GetText = Lang.t;
                                            var itemKind12: tool.InventItemKind = item.kind;
                                            switch (itemKind12) {
                                                case Weapon(_):
                                                    var onlyName49: String = item.getOnlyName(nestedShort);
                                                    if (item.hasLevels()) {
                                                        var128 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var128 = "";
                                                    }
                                                    var128 = (onlyName49 : LocaleString).add(var128);
                                                case Active(_):
                                                    var onlyName50: String = item.getOnlyName(nestedShort);
                                                    var var1430: String;
                                                    if (item.hasLevels()) {
                                                        var1430 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1430 = "";
                                                    }
                                                    var128 = (onlyName50 : LocaleString).add(var1430);
                                                case Talisman(_):
                                                    var onlyName51: String = item.getOnlyName(nestedShort);
                                                    var var1439: String;
                                                    if (item.hasLevels()) {
                                                        var1439 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1439 = "";
                                                    }
                                                    var128 = (onlyName51 : LocaleString).add(var1439);
                                                case BagItem(_):
                                                    var onlyName52: String = item.getOnlyName(nestedShort);
                                                    var var1448: String;
                                                    if (item.hasLevels()) {
                                                        var1448 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1448 = "";
                                                    }
                                                    var128 = (onlyName52 : LocaleString).add(var1448);
                                                case __D_Passive:
                                                    var128 = "";
                                                case Consumable(_):
                                                    var onlyName53: String = item.getOnlyName(nestedShort);
                                                    var var1458: String;
                                                    if (item.hasLevels()) {
                                                        var1458 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1458 = "";
                                                    }
                                                    var128 = (onlyName53 : LocaleString).add(var1458);
                                                case PreciousLoot(_):
                                                    var onlyName54: String = item.getOnlyName(nestedShort);
                                                    var var1467: String;
                                                    if (item.hasLevels()) {
                                                        var1467 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1467 = "";
                                                    }
                                                    var128 = (onlyName54 : LocaleString).add(var1467);
                                                case Meta(_):
                                                    var onlyName55: String = item.getOnlyName(nestedShort);
                                                    var var1476: String;
                                                    if (item.hasLevels()) {
                                                        var1476 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1476 = "";
                                                    }
                                                    var128 = (onlyName55 : LocaleString).add(var1476);
                                                case Perk(_):
                                                    var onlyName56: String = item.getOnlyName(nestedShort);
                                                    var var1485: String;
                                                    if (item.hasLevels()) {
                                                        var1485 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1485 = "";
                                                    }
                                                    var128 = (onlyName56 : LocaleString).add(var1485);
                                                case Skin(_):
                                                    var onlyName57: String = item.getOnlyName(nestedShort);
                                                    var var1494: String;
                                                    if (item.hasLevels()) {
                                                        var1494 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1494 = "";
                                                    }
                                                    var128 = (onlyName57 : LocaleString).add(var1494);
                                                case Head(_):
                                                    var onlyName58: String = item.getOnlyName(nestedShort);
                                                    var var1503: String;
                                                    if (item.hasLevels()) {
                                                        var1503 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1503 = "";
                                                    }
                                                    var128 = (onlyName58 : LocaleString).add(var1503);
                                                case Aspect(_):
                                                    var onlyName59: String = item.getOnlyName(nestedShort);
                                                    var var1512: String;
                                                    if (item.hasLevels()) {
                                                        var1512 = (" " : LocaleString).add(item.getNameSuffix());
                                                    } else {
                                                        var1512 = "";
                                                    }
                                                    var128 = (onlyName59 : LocaleString).add(var1512);
                                                case BossRushStatueUnlock(_):
                                                    var onlyName60: String = item.getOnlyName(nestedShort);
                                                    var var1521: String;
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
                                                var langT6: GetText = Lang.t;
                                                var itemKind13: tool.InventItemKind = item.kind;
                                                switch (itemKind13) {
                                                    case Weapon(_):
                                                        var onlyName61: String = item.getOnlyName(nestedShort);
                                                        if (item.hasLevels()) {
                                                            var128 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var128 = "";
                                                        }
                                                        var128 = (onlyName61 : LocaleString).add(var128);
                                                    case Active(_):
                                                        var onlyName62: String = item.getOnlyName(nestedShort);
                                                        var var1549: String;
                                                        if (item.hasLevels()) {
                                                            var1549 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1549 = "";
                                                        }
                                                        var128 = (onlyName62 : LocaleString).add(var1549);
                                                    case Talisman(_):
                                                        var onlyName63: String = item.getOnlyName(nestedShort);
                                                        var var1558: String;
                                                        if (item.hasLevels()) {
                                                            var1558 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1558 = "";
                                                        }
                                                        var128 = (onlyName63 : LocaleString).add(var1558);
                                                    case BagItem(_):
                                                        var onlyName64: String = item.getOnlyName(nestedShort);
                                                        var var1567: String;
                                                        if (item.hasLevels()) {
                                                            var1567 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1567 = "";
                                                        }
                                                        var128 = (onlyName64 : LocaleString).add(var1567);
                                                    case __D_Passive:
                                                        var128 = "";
                                                    case Consumable(_):
                                                        var onlyName65: String = item.getOnlyName(nestedShort);
                                                        var var1577: String;
                                                        if (item.hasLevels()) {
                                                            var1577 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1577 = "";
                                                        }
                                                        var128 = (onlyName65 : LocaleString).add(var1577);
                                                    case PreciousLoot(_):
                                                        var onlyName66: String = item.getOnlyName(nestedShort);
                                                        var var1586: String;
                                                        if (item.hasLevels()) {
                                                            var1586 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1586 = "";
                                                        }
                                                        var128 = (onlyName66 : LocaleString).add(var1586);
                                                    case Meta(_):
                                                        var onlyName67: String = item.getOnlyName(nestedShort);
                                                        var var1595: String;
                                                        if (item.hasLevels()) {
                                                            var1595 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1595 = "";
                                                        }
                                                        var128 = (onlyName67 : LocaleString).add(var1595);
                                                    case Perk(_):
                                                        var onlyName68: String = item.getOnlyName(nestedShort);
                                                        var var1604: String;
                                                        if (item.hasLevels()) {
                                                            var1604 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1604 = "";
                                                        }
                                                        var128 = (onlyName68 : LocaleString).add(var1604);
                                                    case Skin(_):
                                                        var onlyName69: String = item.getOnlyName(nestedShort);
                                                        var var1613: String;
                                                        if (item.hasLevels()) {
                                                            var1613 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1613 = "";
                                                        }
                                                        var128 = (onlyName69 : LocaleString).add(var1613);
                                                    case Head(_):
                                                        var onlyName70: String = item.getOnlyName(nestedShort);
                                                        var var1622: String;
                                                        if (item.hasLevels()) {
                                                            var1622 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1622 = "";
                                                        }
                                                        var128 = (onlyName70 : LocaleString).add(var1622);
                                                    case Aspect(_):
                                                        var onlyName71: String = item.getOnlyName(nestedShort);
                                                        var var1631: String;
                                                        if (item.hasLevels()) {
                                                            var1631 = (" " : LocaleString).add(item.getNameSuffix());
                                                        } else {
                                                            var1631 = "";
                                                        }
                                                        var128 = (onlyName71 : LocaleString).add(var1631);
                                                    case BossRushStatueUnlock(_):
                                                        var onlyName72: String = item.getOnlyName(nestedShort);
                                                        var var1640: String;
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
                                                    var langT7: GetText = Lang.t;
                                                    var itemKind14: tool.InventItemKind = item.kind;
                                                    switch (itemKind14) {
                                                        case Weapon(_):
                                                            var onlyName73: String = item.getOnlyName(nestedShort);
                                                            if (item.hasLevels()) {
                                                                var128 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var128 = "";
                                                            }
                                                            var128 = (onlyName73 : LocaleString).add(var128);
                                                        case Active(_):
                                                            var onlyName74: String = item.getOnlyName(nestedShort);
                                                            var var1668: String;
                                                            if (item.hasLevels()) {
                                                                var1668 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1668 = "";
                                                            }
                                                            var128 = (onlyName74 : LocaleString).add(var1668);
                                                        case Talisman(_):
                                                            var onlyName75: String = item.getOnlyName(nestedShort);
                                                            var var1677: String;
                                                            if (item.hasLevels()) {
                                                                var1677 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1677 = "";
                                                            }
                                                            var128 = (onlyName75 : LocaleString).add(var1677);
                                                        case BagItem(_):
                                                            var onlyName76: String = item.getOnlyName(nestedShort);
                                                            var var1686: String;
                                                            if (item.hasLevels()) {
                                                                var1686 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1686 = "";
                                                            }
                                                            var128 = (onlyName76 : LocaleString).add(var1686);
                                                        case __D_Passive:
                                                            var128 = "";
                                                        case Consumable(_):
                                                            var onlyName77: String = item.getOnlyName(nestedShort);
                                                            var var1696: String;
                                                            if (item.hasLevels()) {
                                                                var1696 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1696 = "";
                                                            }
                                                            var128 = (onlyName77 : LocaleString).add(var1696);
                                                        case PreciousLoot(_):
                                                            var onlyName78: String = item.getOnlyName(nestedShort);
                                                            var var1705: String;
                                                            if (item.hasLevels()) {
                                                                var1705 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1705 = "";
                                                            }
                                                            var128 = (onlyName78 : LocaleString).add(var1705);
                                                        case Meta(_):
                                                            var onlyName79: String = item.getOnlyName(nestedShort);
                                                            var var1714: String;
                                                            if (item.hasLevels()) {
                                                                var1714 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1714 = "";
                                                            }
                                                            var128 = (onlyName79 : LocaleString).add(var1714);
                                                        case Perk(_):
                                                            var onlyName80: String = item.getOnlyName(nestedShort);
                                                            var var1723: String;
                                                            if (item.hasLevels()) {
                                                                var1723 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1723 = "";
                                                            }
                                                            var128 = (onlyName80 : LocaleString).add(var1723);
                                                        case Skin(_):
                                                            var onlyName81: String = item.getOnlyName(nestedShort);
                                                            var var1732: String;
                                                            if (item.hasLevels()) {
                                                                var1732 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1732 = "";
                                                            }
                                                            var128 = (onlyName81 : LocaleString).add(var1732);
                                                        case Head(_):
                                                            var onlyName82: String = item.getOnlyName(nestedShort);
                                                            var var1741: String;
                                                            if (item.hasLevels()) {
                                                                var1741 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1741 = "";
                                                            }
                                                            var128 = (onlyName82 : LocaleString).add(var1741);
                                                        case Aspect(_):
                                                            var onlyName83: String = item.getOnlyName(nestedShort);
                                                            var var1750: String;
                                                            if (item.hasLevels()) {
                                                                var1750 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1750 = "";
                                                            }
                                                            var128 = (onlyName83 : LocaleString).add(var1750);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName84: String = item.getOnlyName(nestedShort);
                                                            var var1759: String;
                                                            if (item.hasLevels()) {
                                                                var1759 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1759 = "";
                                                            }
                                                            var128 = (onlyName84 : LocaleString).add(var1759);
                                                    }
                                                    var844 = langT7.untranslated("{" + var128 + "@SU}");
                                                } else {
                                                    var itemKind15: tool.InventItemKind = item.kind;
                                                    switch (itemKind15) {
                                                        case Weapon(_):
                                                            var onlyName85: String = item.getOnlyName(nestedShort);
                                                            var var1775: String;
                                                            if (item.hasLevels()) {
                                                                var1775 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1775 = "";
                                                            }
                                                            var844 = (onlyName85 : LocaleString).add(var1775);
                                                        case Active(_):
                                                            var onlyName86: String = item.getOnlyName(nestedShort);
                                                            var var1784: String;
                                                            if (item.hasLevels()) {
                                                                var1784 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1784 = "";
                                                            }
                                                            var844 = (onlyName86 : LocaleString).add(var1784);
                                                        case Talisman(_):
                                                            var onlyName87: String = item.getOnlyName(nestedShort);
                                                            var var1793: String;
                                                            if (item.hasLevels()) {
                                                                var1793 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1793 = "";
                                                            }
                                                            var844 = (onlyName87 : LocaleString).add(var1793);
                                                        case BagItem(_):
                                                            var onlyName88: String = item.getOnlyName(nestedShort);
                                                            var var1802: String;
                                                            if (item.hasLevels()) {
                                                                var1802 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1802 = "";
                                                            }
                                                            var844 = (onlyName88 : LocaleString).add(var1802);
                                                        case __D_Passive:
                                                            var844 = "";
                                                        case Consumable(_):
                                                            var onlyName89: String = item.getOnlyName(nestedShort);
                                                            var var1812: String;
                                                            if (item.hasLevels()) {
                                                                var1812 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1812 = "";
                                                            }
                                                            var844 = (onlyName89 : LocaleString).add(var1812);
                                                        case PreciousLoot(_):
                                                            var onlyName90: String = item.getOnlyName(nestedShort);
                                                            var var1821: String;
                                                            if (item.hasLevels()) {
                                                                var1821 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1821 = "";
                                                            }
                                                            var844 = (onlyName90 : LocaleString).add(var1821);
                                                        case Meta(_):
                                                            var onlyName91: String = item.getOnlyName(nestedShort);
                                                            var var1830: String;
                                                            if (item.hasLevels()) {
                                                                var1830 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1830 = "";
                                                            }
                                                            var844 = (onlyName91 : LocaleString).add(var1830);
                                                        case Perk(_):
                                                            var onlyName92: String = item.getOnlyName(nestedShort);
                                                            var var1839: String;
                                                            if (item.hasLevels()) {
                                                                var1839 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1839 = "";
                                                            }
                                                            var844 = (onlyName92 : LocaleString).add(var1839);
                                                        case Skin(_):
                                                            var onlyName93: String = item.getOnlyName(nestedShort);
                                                            var var1848: String;
                                                            if (item.hasLevels()) {
                                                                var1848 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1848 = "";
                                                            }
                                                            var844 = (onlyName93 : LocaleString).add(var1848);
                                                        case Head(_):
                                                            var onlyName94: String = item.getOnlyName(nestedShort);
                                                            var var1857: String;
                                                            if (item.hasLevels()) {
                                                                var1857 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1857 = "";
                                                            }
                                                            var844 = (onlyName94 : LocaleString).add(var1857);
                                                        case Aspect(_):
                                                            var onlyName95: String = item.getOnlyName(nestedShort);
                                                            var var1866: String;
                                                            if (item.hasLevels()) {
                                                                var1866 = (" " : LocaleString).add(item.getNameSuffix());
                                                            } else {
                                                                var1866 = "";
                                                            }
                                                            var844 = (onlyName95 : LocaleString).add(var1866);
                                                        case BossRushStatueUnlock(_):
                                                            var onlyName96: String = item.getOnlyName(nestedShort);
                                                            var var1875: String;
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
                                var langT8: GetText = Lang.t;
                                var itemKind16: tool.InventItemKind = item.kind;
                                switch (itemKind16) {
                                    case Weapon(_):
                                        var onlyName97: String = item.getOnlyName(rpShortName);
                                        if (item.hasLevels()) {
                                            var127 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var127 = "";
                                        }
                                        var127 = (onlyName97 : LocaleString).add(var127);
                                    case Active(_):
                                        var onlyName98: String = item.getOnlyName(rpShortName);
                                        var var1898: String;
                                        if (item.hasLevels()) {
                                            var1898 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1898 = "";
                                        }
                                        var127 = (onlyName98 : LocaleString).add(var1898);
                                    case Talisman(_):
                                        var onlyName99: String = item.getOnlyName(rpShortName);
                                        var var1907: String;
                                        if (item.hasLevels()) {
                                            var1907 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1907 = "";
                                        }
                                        var127 = (onlyName99 : LocaleString).add(var1907);
                                    case BagItem(_):
                                        var onlyName100: String = item.getOnlyName(rpShortName);
                                        var var1916: String;
                                        if (item.hasLevels()) {
                                            var1916 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1916 = "";
                                        }
                                        var127 = (onlyName100 : LocaleString).add(var1916);
                                    case __D_Passive:
                                        var127 = "";
                                    case Consumable(_):
                                        var onlyName101: String = item.getOnlyName(rpShortName);
                                        var var1926: String;
                                        if (item.hasLevels()) {
                                            var1926 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1926 = "";
                                        }
                                        var127 = (onlyName101 : LocaleString).add(var1926);
                                    case PreciousLoot(_):
                                        var onlyName102: String = item.getOnlyName(rpShortName);
                                        var var1935: String;
                                        if (item.hasLevels()) {
                                            var1935 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1935 = "";
                                        }
                                        var127 = (onlyName102 : LocaleString).add(var1935);
                                    case Meta(_):
                                        var onlyName103: String = item.getOnlyName(rpShortName);
                                        var var1944: String;
                                        if (item.hasLevels()) {
                                            var1944 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1944 = "";
                                        }
                                        var127 = (onlyName103 : LocaleString).add(var1944);
                                    case Perk(_):
                                        var onlyName104: String = item.getOnlyName(rpShortName);
                                        var var1953: String;
                                        if (item.hasLevels()) {
                                            var1953 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1953 = "";
                                        }
                                        var127 = (onlyName104 : LocaleString).add(var1953);
                                    case Skin(_):
                                        var onlyName105: String = item.getOnlyName(rpShortName);
                                        var var1962: String;
                                        if (item.hasLevels()) {
                                            var1962 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1962 = "";
                                        }
                                        var127 = (onlyName105 : LocaleString).add(var1962);
                                    case Head(_):
                                        var onlyName106: String = item.getOnlyName(rpShortName);
                                        var var1971: String;
                                        if (item.hasLevels()) {
                                            var1971 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1971 = "";
                                        }
                                        var127 = (onlyName106 : LocaleString).add(var1971);
                                    case Aspect(_):
                                        var onlyName107: String = item.getOnlyName(rpShortName);
                                        var var1980: String;
                                        if (item.hasLevels()) {
                                            var1980 = (" " : LocaleString).add(item.getNameSuffix());
                                        } else {
                                            var1980 = "";
                                        }
                                        var127 = (onlyName107 : LocaleString).add(var1980);
                                    case BossRushStatueUnlock(_):
                                        var onlyName108: String = item.getOnlyName(rpShortName);
                                        var var1989: String;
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
                                    var langT9: GetText = Lang.t;
                                    var itemKind17: tool.InventItemKind = item.kind;
                                    switch (itemKind17) {
                                        case Weapon(_):
                                            var onlyName109: String = item.getOnlyName(rpShortName);
                                            if (item.hasLevels()) {
                                                var127 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var127 = "";
                                            }
                                            var127 = (onlyName109 : LocaleString).add(var127);
                                        case Active(_):
                                            var onlyName110: String = item.getOnlyName(rpShortName);
                                            var var2017: String;
                                            if (item.hasLevels()) {
                                                var2017 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2017 = "";
                                            }
                                            var127 = (onlyName110 : LocaleString).add(var2017);
                                        case Talisman(_):
                                            var onlyName111: String = item.getOnlyName(rpShortName);
                                            var var2026: String;
                                            if (item.hasLevels()) {
                                                var2026 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2026 = "";
                                            }
                                            var127 = (onlyName111 : LocaleString).add(var2026);
                                        case BagItem(_):
                                            var onlyName112: String = item.getOnlyName(rpShortName);
                                            var var2035: String;
                                            if (item.hasLevels()) {
                                                var2035 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2035 = "";
                                            }
                                            var127 = (onlyName112 : LocaleString).add(var2035);
                                        case __D_Passive:
                                            var127 = "";
                                        case Consumable(_):
                                            var onlyName113: String = item.getOnlyName(rpShortName);
                                            var var2045: String;
                                            if (item.hasLevels()) {
                                                var2045 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2045 = "";
                                            }
                                            var127 = (onlyName113 : LocaleString).add(var2045);
                                        case PreciousLoot(_):
                                            var onlyName114: String = item.getOnlyName(rpShortName);
                                            var var2054: String;
                                            if (item.hasLevels()) {
                                                var2054 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2054 = "";
                                            }
                                            var127 = (onlyName114 : LocaleString).add(var2054);
                                        case Meta(_):
                                            var onlyName115: String = item.getOnlyName(rpShortName);
                                            var var2063: String;
                                            if (item.hasLevels()) {
                                                var2063 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2063 = "";
                                            }
                                            var127 = (onlyName115 : LocaleString).add(var2063);
                                        case Perk(_):
                                            var onlyName116: String = item.getOnlyName(rpShortName);
                                            var var2072: String;
                                            if (item.hasLevels()) {
                                                var2072 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2072 = "";
                                            }
                                            var127 = (onlyName116 : LocaleString).add(var2072);
                                        case Skin(_):
                                            var onlyName117: String = item.getOnlyName(rpShortName);
                                            var var2081: String;
                                            if (item.hasLevels()) {
                                                var2081 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2081 = "";
                                            }
                                            var127 = (onlyName117 : LocaleString).add(var2081);
                                        case Head(_):
                                            var onlyName118: String = item.getOnlyName(rpShortName);
                                            var var2090: String;
                                            if (item.hasLevels()) {
                                                var2090 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2090 = "";
                                            }
                                            var127 = (onlyName118 : LocaleString).add(var2090);
                                        case Aspect(_):
                                            var onlyName119: String = item.getOnlyName(rpShortName);
                                            var var2099: String;
                                            if (item.hasLevels()) {
                                                var2099 = (" " : LocaleString).add(item.getNameSuffix());
                                            } else {
                                                var2099 = "";
                                            }
                                            var127 = (onlyName119 : LocaleString).add(var2099);
                                        case BossRushStatueUnlock(_):
                                            var onlyName120: String = item.getOnlyName(rpShortName);
                                            var var2108: String;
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
                                        var langT10: GetText = Lang.t;
                                        var itemKind18: tool.InventItemKind = item.kind;
                                        switch (itemKind18) {
                                            case Weapon(_):
                                                var onlyName121: String = item.getOnlyName(rpShortName);
                                                if (item.hasLevels()) {
                                                    var127 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var127 = "";
                                                }
                                                var127 = (onlyName121 : LocaleString).add(var127);
                                            case Active(_):
                                                var onlyName122: String = item.getOnlyName(rpShortName);
                                                var var2136: String;
                                                if (item.hasLevels()) {
                                                    var2136 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2136 = "";
                                                }
                                                var127 = (onlyName122 : LocaleString).add(var2136);
                                            case Talisman(_):
                                                var onlyName123: String = item.getOnlyName(rpShortName);
                                                var var2145: String;
                                                if (item.hasLevels()) {
                                                    var2145 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2145 = "";
                                                }
                                                var127 = (onlyName123 : LocaleString).add(var2145);
                                            case BagItem(_):
                                                var onlyName124: String = item.getOnlyName(rpShortName);
                                                var var2154: String;
                                                if (item.hasLevels()) {
                                                    var2154 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2154 = "";
                                                }
                                                var127 = (onlyName124 : LocaleString).add(var2154);
                                            case __D_Passive:
                                                var127 = "";
                                            case Consumable(_):
                                                var onlyName125: String = item.getOnlyName(rpShortName);
                                                var var2164: String;
                                                if (item.hasLevels()) {
                                                    var2164 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2164 = "";
                                                }
                                                var127 = (onlyName125 : LocaleString).add(var2164);
                                            case PreciousLoot(_):
                                                var onlyName126: String = item.getOnlyName(rpShortName);
                                                var var2173: String;
                                                if (item.hasLevels()) {
                                                    var2173 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2173 = "";
                                                }
                                                var127 = (onlyName126 : LocaleString).add(var2173);
                                            case Meta(_):
                                                var onlyName127: String = item.getOnlyName(rpShortName);
                                                var var2182: String;
                                                if (item.hasLevels()) {
                                                    var2182 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2182 = "";
                                                }
                                                var127 = (onlyName127 : LocaleString).add(var2182);
                                            case Perk(_):
                                                var onlyName128: String = item.getOnlyName(rpShortName);
                                                var var2191: String;
                                                if (item.hasLevels()) {
                                                    var2191 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2191 = "";
                                                }
                                                var127 = (onlyName128 : LocaleString).add(var2191);
                                            case Skin(_):
                                                var onlyName129: String = item.getOnlyName(rpShortName);
                                                var var2200: String;
                                                if (item.hasLevels()) {
                                                    var2200 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2200 = "";
                                                }
                                                var127 = (onlyName129 : LocaleString).add(var2200);
                                            case Head(_):
                                                var onlyName130: String = item.getOnlyName(rpShortName);
                                                var var2209: String;
                                                if (item.hasLevels()) {
                                                    var2209 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2209 = "";
                                                }
                                                var127 = (onlyName130 : LocaleString).add(var2209);
                                            case Aspect(_):
                                                var onlyName131: String = item.getOnlyName(rpShortName);
                                                var var2218: String;
                                                if (item.hasLevels()) {
                                                    var2218 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2218 = "";
                                                }
                                                var127 = (onlyName131 : LocaleString).add(var2218);
                                            case BossRushStatueUnlock(_):
                                                var onlyName132: String = item.getOnlyName(rpShortName);
                                                var var2227: String;
                                                if (item.hasLevels()) {
                                                    var2227 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2227 = "";
                                                }
                                                var127 = (onlyName132 : LocaleString).add(var2227);
                                        }
                                        var844 = langT10.untranslated("{" + var127 + "@SU}");
                                    } else {
                                        var itemKind19: tool.InventItemKind = item.kind;
                                        switch (itemKind19) {
                                            case Weapon(_):
                                                var onlyName133: String = item.getOnlyName(rpShortName);
                                                var var2243: String;
                                                if (item.hasLevels()) {
                                                    var2243 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2243 = "";
                                                }
                                                var844 = (onlyName133 : LocaleString).add(var2243);
                                            case Active(_):
                                                var onlyName134: String = item.getOnlyName(rpShortName);
                                                var var2252: String;
                                                if (item.hasLevels()) {
                                                    var2252 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2252 = "";
                                                }
                                                var844 = (onlyName134 : LocaleString).add(var2252);
                                            case Talisman(_):
                                                var onlyName135: String = item.getOnlyName(rpShortName);
                                                var var2261: String;
                                                if (item.hasLevels()) {
                                                    var2261 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2261 = "";
                                                }
                                                var844 = (onlyName135 : LocaleString).add(var2261);
                                            case BagItem(_):
                                                var onlyName136: String = item.getOnlyName(rpShortName);
                                                var var2270: String;
                                                if (item.hasLevels()) {
                                                    var2270 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2270 = "";
                                                }
                                                var844 = (onlyName136 : LocaleString).add(var2270);
                                            case __D_Passive:
                                                var844 = "";
                                            case Consumable(_):
                                                var onlyName137: String = item.getOnlyName(rpShortName);
                                                var var2280: String;
                                                if (item.hasLevels()) {
                                                    var2280 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2280 = "";
                                                }
                                                var844 = (onlyName137 : LocaleString).add(var2280);
                                            case PreciousLoot(_):
                                                var onlyName138: String = item.getOnlyName(rpShortName);
                                                var var2289: String;
                                                if (item.hasLevels()) {
                                                    var2289 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2289 = "";
                                                }
                                                var844 = (onlyName138 : LocaleString).add(var2289);
                                            case Meta(_):
                                                var onlyName139: String = item.getOnlyName(rpShortName);
                                                var var2298: String;
                                                if (item.hasLevels()) {
                                                    var2298 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2298 = "";
                                                }
                                                var844 = (onlyName139 : LocaleString).add(var2298);
                                            case Perk(_):
                                                var onlyName140: String = item.getOnlyName(rpShortName);
                                                var var2307: String;
                                                if (item.hasLevels()) {
                                                    var2307 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2307 = "";
                                                }
                                                var844 = (onlyName140 : LocaleString).add(var2307);
                                            case Skin(_):
                                                var onlyName141: String = item.getOnlyName(rpShortName);
                                                var var2316: String;
                                                if (item.hasLevels()) {
                                                    var2316 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2316 = "";
                                                }
                                                var844 = (onlyName141 : LocaleString).add(var2316);
                                            case Head(_):
                                                var onlyName142: String = item.getOnlyName(rpShortName);
                                                var var2325: String;
                                                if (item.hasLevels()) {
                                                    var2325 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2325 = "";
                                                }
                                                var844 = (onlyName142 : LocaleString).add(var2325);
                                            case Aspect(_):
                                                var onlyName143: String = item.getOnlyName(rpShortName);
                                                var var2334: String;
                                                if (item.hasLevels()) {
                                                    var2334 = (" " : LocaleString).add(item.getNameSuffix());
                                                } else {
                                                    var2334 = "";
                                                }
                                                var844 = (onlyName143 : LocaleString).add(var2334);
                                            case BossRushStatueUnlock(_):
                                                var onlyName144: String = item.getOnlyName(rpShortName);
                                                var var2343: String;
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
            this.reflowPerks();
            for (p in this.perks) {
                if (p.l != null) {
                    var pL2: HSprite = p.l;
                    var var40: Float = cast(this.flowPerks.maxWidth, Int) - 6.0 * this.get_pixelScale();
                    var pL: HSprite = p.l;
                    var var24: h2d.col.IPoint;
                    if (!pL.destroyed && pL.lib != null && pL.groupName != null && pL.frameData != null) {
                        var frameData2: FrameData = pL.frameData;
                        pL.rawTile.setPosition(frameData2.x, frameData2.y);
                        pL.rawTile.setSize(frameData2.wid, frameData2.hei);
                        var realX2: Float = frameData2.realX;
                        var realY2: Float = frameData2.realY;
                        var realWid2: Float = frameData2.realWid;
                        var realHei2: Float = frameData2.realHei;
                        var24 = new h2d.col.IPoint();
                        var rpPivot = pL.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            var24.x = -Std.int(pL.pivot.coordX + realX2);
                            var24.y = -Std.int(pL.pivot.coordY + realY2);
                        } else {
                            var rpPivot2 = pL.pivot;
                            if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                var24.x = -Std.int(realWid2 * pL.pivot.centerFactorX + realX2);
                                var24.y = -Std.int(realHei2 * pL.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var rawTileWidth: Float = pL.rawTile.width;
                        var rawTileHeight: Float = pL.rawTile.height;
                        var24 = new h2d.col.IPoint();
                        var rpPivot3 = pL.pivot;
                        if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                            var24.x = -Std.int(pL.pivot.coordX);
                            var24.y = -Std.int(pL.pivot.coordY);
                        } else {
                            var rpPivot4 = pL.pivot;
                            if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                var24.x = -Std.int(rawTileWidth * pL.pivot.centerFactorX);
                                var24.y = -Std.int(rawTileHeight * pL.pivot.centerFactorY);
                            }
                        }
                    }
                    pL.rawTile.dx = var24.x;
                    pL.rawTile.dy = var24.y;
                    pL2.posChanged = true;
                    pL2.scaleX = var40 / pL.rawTile.width;
                    var pL3: HSprite = p.l;
                    var pixelScale: Float = this.get_pixelScale();
                    pL3.posChanged = true;
                    pL3.scaleY = pixelScale;
                }
                var pF: h2d.Flow = p.f;
                var var125: Int = Std.int(2.0 * this.get_pixelScale());
                pF.set_paddingLeft(var125);
                pF.set_paddingRight(var125);
                p.f.set_horizontalSpacing(Std.int(2.0 * this.get_pixelScale()));
                var pBmp: h2d.Bitmap = p.bmp;
                var arg0PixelScale: Float = this.get_pixelScale();
                pBmp.posChanged = true;
                pBmp.scaleX = arg0PixelScale;
                pBmp.posChanged = true;
                pBmp.scaleY = arg0PixelScale;
                var pT: Text = p.t;
                var flowPerksMaxWidth: Float = cast(this.flowPerks.maxWidth, Int);
                var bmpTile: h2d.Tile = p.bmp.tile;
                var width2: Int = bmpTile.width;
                var lineWidth = flowPerksMaxWidth - width2 * p.bmp.scaleX - p.f.horizontalSpacing - (p.f.paddingLeft : Int) * 2;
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
        var var48: String;
        var mainTier: String;
        var tierIcon: TierIcon;
        var var111: Float;
        var itemKind3: tool.InventItemKind;
        var bmp: Icon;
        var t: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var var55: String;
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
        var maxI: Int = (var76 < allListLength ? var76 : allListLength);
        var var17: Int = this.getMaxPerksPerPage();
        var17 *= this.perkPage;
        for (i in var17...maxI) {
            var item: tool.InventItem;
            item = allList[i];
            var line: HSprite;
            line = null;
            if (!first) {
                var zzSmooth5: Null<Bool> = null;
                var flowPerks2: h2d.Object<Dynamic>;
                flowPerks2 = this.flowPerks;
                var hSprite: HSprite;
                hSprite = new HSprite(Assets.ui, "walterWhite", 0);
                if (flowPerks2 != null) {
                    flowPerks2.addChild(hSprite);
                }
                var pivot2: SpritePivot;
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = 0.0;
                pivot2.centerFactorY = 0.0;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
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
                for (synergy in (cast item._itemData.synergy : Array<{ var tag: String; var trigger: Bool; }>)) {
                    t = t + SynergyUIHandler.getSynergyIcon(synergy.tag, null);
                }
            }
            var55 = item.getGameplayDesc(null);
            t1 = t + var55;
            tt = Assets.makeText(Lang.t.untranslated(t1), null, false, flow);
            var171 = Main.ME;
            options2 = var171.options;
            tt.customScale = var171.options.itemDescTextScale;
            this.perks.push({ f: flow, bmp: bmp, t: tt, l: line });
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
        {
        var title3: Text = this.title;
        var var113: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var var120: Float = Std.int(var113 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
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
        var var130: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var title5: Text = this.title;
        var var136: Float = title5.get_textHeight() * title5.scaleY;
        var var144: Float = (cast(v02, Float) * 0.01 * var130 - Std.int(var136)) * 0.5;
        title4.posChanged = true;
        title4.y = var144;
        }
        this.weaLeft.onResize();
        var var152: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg5: BG = this.bg;
        var var156: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v07: Null<Float> = (cast Data.gui.byId.get(var156) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + var156;
        }
        var process6: Process = bg5.process;
        var var170: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var173: String = (bg5.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v03: Null<Float> = (cast Data.gui.byId.get(var173) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + var173;
        }
        var process3: Process = bg5.process;
        var var180: Float = var152;
        var var185: Float = cast(v07, Float) * 0.01 * var170;
        var var187: Float = cast(v03, Float) * 0.01;
        var var191: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var196: Float = var180 - (var185 + var187 * var191);
        var padV: Int = Std.int((var196 - this.weaLeft.hei * 2) / 3.0);
        var weaLeft2: NewItemDesc = this.weaLeft;
        var rpGuiKey = "pa_paddingLeftRight";
        var v04: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        var var215: Float = cast(v04, Float) * this.get_pixelScale();
        weaLeft2.posChanged = true;
        weaLeft2.x = var215;
        var weaLeft3: NewItemDesc = this.weaLeft;
        var bg2: BG = this.bg;
        rpGuiKey = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v08 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        var process4: Process = bg2.process;
        var var231: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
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
        {
        var flowMiddleSki3: h2d.Flow = this.flowMiddleSki;
        var var342: Float = this.skillLeft.y + (this.skillLeft.hei - this.flowMiddleSki.get_outerHeight()) * 0.5;
        flowMiddleSki3.posChanged = true;
        flowMiddleSki3.y = var342;
        }
        this.skillRight.onResize();
        {
        var skillRight2: NewItemDesc = this.skillRight;
        var var353: Float = this.flowMiddleSki.x + this.flowMiddleSki.get_outerWidth();
        skillRight2.posChanged = true;
        skillRight2.x = var353;
        }
        var skillRight3: NewItemDesc = this.skillRight;
        skillRight3.posChanged = true;
        skillRight3.y = this.skillLeft.y;
        var backpackFlowHeight: Int = Std.int(this.get_pixelScale() * 42.0);
        {
        var amulet2: NewItemDesc = this.amulet;
        var var51: Float = this.weaRight.x + this.weaRight.wid + Std.int(8.0 * this.get_pixelScale());
        amulet2.posChanged = true;
        amulet2.x = var51;
        }
        var amulet3: NewItemDesc = this.amulet;
        amulet3.posChanged = true;
        amulet3.y = this.weaLeft.y;
        var amulet4: NewItemDesc = this.amulet;
        var var383: Float = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - this.amulet.x;
        rpGuiKey = "pa_paddingLeftRight";
        var v09: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v09 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        amulet4.onResize(var383 - cast(v09, Float) * this.get_pixelScale(), this.hasBackpack ? this.weaRight.hei - backpackFlowHeight - padV : -1.0);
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
        {
        var botMenu2: h2d.Flow = this.botMenu;
        var var547: Int = Std.int(this.get_pixelScale() * 10.0);
        botMenu2.set_paddingLeft(var547);
        botMenu2.set_paddingRight(var547);
        }
        for (var76 in this.options) {
            var76.t.onResize();
            var var555: Int = 0;
            if (this.tierBar != null) {
                var tierBar2: TierBar = this.tierBar;
                var555 += Std.int(Math.round(tierBar2.widAsk * tierBar2.get_pixelScale()) * 3 + Std.int(2.0 * tierBar2.get_pixelScale()) * 2);
            }
            var t2: Text = var76.t;
            var var580: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var591: Float = (var580 - var555 - this.botMenu.paddingLeft * 2) / this.options.length;
            var var592: Int = Std.int(var591);
            var properties: h2d.Flow.FlowProperties = this.botMenu.getProperties(var76.t);
            var rpWanted: Float = cast((properties.minWidth = var592), Int);
            t2.maxWidthWanted = rpWanted;
            t2.onResize();
            var inter2: h2d.Interactive = var76.inter;
            inter2.width = cast(this.botMenu.getProperties(var76.t).minWidth, Int) / var76.t.scaleX;
            var76.inter.height = var76.t.get_textHeight();
            var var615: Int = Std.int(this.get_pixelScale() * 2.0);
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
        var rpHeight = var635 * (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        botMenu3.set_minHeight(botMenu4.set_maxHeight(Std.int(rpHeight)));
        this.botMenu.reflow();
        {
        var botMenu5: h2d.Flow = this.botMenu;
        var var654: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg3: BG = this.bg;
        var var657: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(var657) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + var657;
        }
        var process5: Process = bg3.process;
        var var668: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        botMenu5.posChanged = true;
        botMenu5.y = var654 - cast(v06, Float) * 0.01 * var668;
        }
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var681;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var718: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var738: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        var var807: h3d.Vector;
        if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
            {
            var selectionColor: h3d.Vector = this.selection.color;
            var var755: Null<Float> = 1.0;
            if (var755 == null) {
                var755 = 1.0;
            }
            var var763: Int = Std.int(cast(var755, Float) * 255.0) << 24 | 10060031;
            selectionColor.x = (var763 >> 16 & 255) / 255.0;
            selectionColor.y = (var763 >> 8 & 255) / 255.0;
            selectionColor.z = (var763 & 255) / 255.0;
            selectionColor.w = (var763 >>> 24) / 255.0;
            }
            this.options[this.curOptionId].t.set_textColor(10060031);
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var807 = this.selection.color;
            var var809: Null<Float> = 1.0;
            if (var809 == null) {
                var809 = 1.0;
            }
            var var819: Int = Std.int(cast(var809, Float) * 255.0) << 24 | 16777215;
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
                var controller12: tool.Controller.ControllerAccess = this.controller;
                var231 = ((controller12.isDownDir(13)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller13: tool.Controller.ControllerAccess = this.controller;
                var231 = controller13.isPressedDir(13);
            }
            if (var231) {
                {
                    var var334: Int = this.curOptionId + 1;
                    if (var334 == this.options.length) {
                        var334 = 0;
                    }
                    if (var334 < 0) {
                        var334 = this.options.length - 1;
                    }
                    if (this.curOptionId != var334) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    }
                    this.curOptionId = var334;
                }
                var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var362: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var381: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                    var selectionColor: h3d.Vector = this.selection.color;
                    var var396: Null<Float> = 1.0;
                    if (var396 == null) {
                        var396 = 1.0;
                    }
                    var var404: Int = Std.int(cast(var396, Float) * 255.0) << 24 | 10060031;
                    selectionColor.x = (var404 >> 16 & 255) / 255.0;
                    selectionColor.y = (var404 >> 8 & 255) / 255.0;
                    selectionColor.z = (var404 & 255) / 255.0;
                    selectionColor.w = (var404 >>> 24) / 255.0;
                    this.options[this.curOptionId].t.set_textColor(10060031);
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var var448: h3d.Vector = this.selection.color;
                    var var450: Null<Float> = 1.0;
                    if (var450 == null) {
                        var450 = 1.0;
                    }
                    var var460: Int = Std.int(cast(var450, Float) * 255.0) << 24 | 16777215;
                    var448.x = (var460 >> 16 & 255) / 255.0;
                    var448.y = (var460 >> 8 & 255) / 255.0;
                    var448.z = (var460 & 255) / 255.0;
                    var448.w = (var460 >>> 24) / 255.0;
                }
                var selection2: HSprite = this.selection;
                selection2.posChanged = true;
                selection2.x = var362;
                var selection3: HSprite = this.selection;
                selection3.posChanged = true;
                selection3.y = var381;
                var cd2: Cooldown = this.cd;
                var rtTimer4324 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer4324.baseFps, false, null);
                var cd3: Cooldown = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var var695: Bool;
            if (this.curOptionId > 0) {
                var controller14: tool.Controller.ControllerAccess = this.controller;
                var695 = ((controller14.isDownDir(11)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller15: tool.Controller.ControllerAccess = this.controller;
                var695 = controller15.isPressedDir(11);
            }
            if (var695) {
                {
                    var var798: Int = this.curOptionId - 1;
                    if (var798 == this.options.length) {
                        var798 = 0;
                    }
                    if (var798 < 0) {
                        var798 = this.options.length - 1;
                    }
                    if (this.curOptionId != var798) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    }
                    this.curOptionId = var798;
                }
                var globalToLocal3: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var844: Float = globalToLocal3.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var866: Float = globalToLocal3.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                    var selectionColor2: h3d.Vector = this.selection.color;
                    var var888: Null<Float> = 1.0;
                    if (var888 == null) {
                        var888 = 1.0;
                    }
                    var var898: Int = Std.int(cast(var888, Float) * 255.0) << 24 | 10060031;
                    selectionColor2.x = (var898 >> 16 & 255) / 255.0;
                    selectionColor2.y = (var898 >> 8 & 255) / 255.0;
                    selectionColor2.z = (var898 & 255) / 255.0;
                    selectionColor2.w = (var898 >>> 24) / 255.0;
                    this.options[this.curOptionId].t.set_textColor(10060031);
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var var942: h3d.Vector = this.selection.color;
                    var var944: Null<Float> = 1.0;
                    if (var944 == null) {
                        var944 = 1.0;
                    }
                    var var954: Int = Std.int(cast(var944, Float) * 255.0) << 24 | 16777215;
                    var942.x = (var954 >> 16 & 255) / 255.0;
                    var942.y = (var954 >> 8 & 255) / 255.0;
                    var942.z = (var954 & 255) / 255.0;
                    var942.w = (var954 >>> 24) / 255.0;
                }
                var selection4: HSprite = this.selection;
                selection4.posChanged = true;
                selection4.x = var844;
                var selection5: HSprite = this.selection;
                selection5.posChanged = true;
                selection5.y = var866;
                var cd4: Cooldown = this.cd;
                var rtTimer8707 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer8707.baseFps, false, null);
                var cd5: Cooldown = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller16: tool.Controller.ControllerAccess = this.controller;
            var var1187: Bool = controller16.isDownDir(12);
            var var1289: Bool;
            if (!var1187) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var1289 = !((controller2.isDownDir(10)) : Bool);
            } else {
                var1289 = false;
            }
            if (var1289) {
                var cd6: Cooldown = this.cd;
                for (var1296 in cd6.cdList) {
                    if (var1296.k == 218103808) {
                        var cdList2: Array<CdInst> = cast cd6.cdList;
                        cdList2.remove(var1296);
                        var1296.frames = 0.0;
                        var1296.cb = null;
                        cd6.fastCheck.remove(var1296.k);
                        break;
                    }
                }
            }
            var controller17: tool.Controller.ControllerAccess = this.controller;
            var var1386: Bool = controller17.isDown(27);
            var var1467: Bool;
            if (!var1386) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var1467 = controller3.isDown(12);
            } else {
                var1467 = true;
            }
            var var1667: Bool;
            if (!var1467) {
                var controller18: tool.Controller.ControllerAccess = this.controller;
                var var1477: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller18.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone2: Null<Float> = controller18.rightDeadZone;
                var1667 = (((if (controller18.isInputLocked()) 0.0 else if (controller18.parent.isHeld(back)) -1.0 * var1477 else if (controller18.parent.isHeld(forward)) 1.0 * var1477 else if (controller18.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks) total += controller18.parent.gc.stickValue(stick, rightDeadZone2);
                    total * var1477;
                })) : Float) < 0.0;
            } else {
                var1667 = true;
            }
            if (var1667) {
                var weaLeft2: NewItemDesc = this.weaLeft;
                if ((((weaLeft2.scrollableMask == null ? false : weaLeft2.scrollableContentHeight > weaLeft2.scrollableMask.height)) : Bool)) {
                    var scrollableContent2: h2d.Layers = weaLeft2.scrollableContent;
                    var var1679: Float = scrollableContent2.y - Std.int(weaLeft2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var1679;
                    var scrollableContentY: Float = weaLeft2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        var scrollableContent3: h2d.Layers = weaLeft2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    if (((weaLeft2.scrollableContent.y + weaLeft2.scrollableContentHeight) : Float) < weaLeft2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers = weaLeft2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = weaLeft2.scrollableMask.height - weaLeft2.scrollableContentHeight;
                    }
                }
                var weaRight2: NewItemDesc = this.weaRight;
                if ((((weaRight2.scrollableMask == null ? false : weaRight2.scrollableContentHeight > weaRight2.scrollableMask.height)) : Bool)) {
                    var scrollableContent5: h2d.Layers = weaRight2.scrollableContent;
                    var var1715: Float = scrollableContent5.y - Std.int(weaRight2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var1715;
                    var scrollableContentY2: Float = weaRight2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers = weaRight2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    if (((weaRight2.scrollableContent.y + weaRight2.scrollableContentHeight) : Float) < weaRight2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers = weaRight2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = weaRight2.scrollableMask.height - weaRight2.scrollableContentHeight;
                    }
                }
                var skillLeft2: NewItemDesc = this.skillLeft;
                if ((((skillLeft2.scrollableMask == null ? false : skillLeft2.scrollableContentHeight > skillLeft2.scrollableMask.height)) : Bool)) {
                    var scrollableContent8: h2d.Layers = skillLeft2.scrollableContent;
                    var var1751: Float = scrollableContent8.y - Std.int(skillLeft2.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var1751;
                    var scrollableContentY3: Float = skillLeft2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers = skillLeft2.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    if (((skillLeft2.scrollableContent.y + skillLeft2.scrollableContentHeight) : Float) < skillLeft2.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers = skillLeft2.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = skillLeft2.scrollableMask.height - skillLeft2.scrollableContentHeight;
                    }
                }
                var skillRight2: NewItemDesc = this.skillRight;
                if ((((skillRight2.scrollableMask == null ? false : skillRight2.scrollableContentHeight > skillRight2.scrollableMask.height)) : Bool)) {
                    var scrollableContent11: h2d.Layers = skillRight2.scrollableContent;
                    var var1787: Float = scrollableContent11.y - Std.int(skillRight2.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var1787;
                    var scrollableContentY4: Float = skillRight2.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers = skillRight2.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    if (((skillRight2.scrollableContent.y + skillRight2.scrollableContentHeight) : Float) < skillRight2.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers = skillRight2.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = skillRight2.scrollableMask.height - skillRight2.scrollableContentHeight;
                    }
                }
                var amulet2: NewItemDesc = this.amulet;
                if ((((amulet2.scrollableMask == null ? false : amulet2.scrollableContentHeight > amulet2.scrollableMask.height)) : Bool)) {
                    var scrollableContent14: h2d.Layers = amulet2.scrollableContent;
                    var var1823: Float = scrollableContent14.y - Std.int(amulet2.get_pixelScale() * 5.0);
                    scrollableContent14.posChanged = true;
                    scrollableContent14.y = var1823;
                    var scrollableContentY5: Float = amulet2.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        var scrollableContent15: h2d.Layers = amulet2.scrollableContent;
                        scrollableContent15.posChanged = true;
                        scrollableContent15.y = 0.0;
                    }
                    if (((amulet2.scrollableContent.y + amulet2.scrollableContentHeight) : Float) < amulet2.scrollableMask.height) {
                        var scrollableContent16: h2d.Layers = amulet2.scrollableContent;
                        scrollableContent16.posChanged = true;
                        scrollableContent16.y = amulet2.scrollableMask.height - amulet2.scrollableContentHeight;
                    }
                }
            }
            var controller19: tool.Controller.ControllerAccess = this.controller;
            var var1925: Bool = controller19.isDown(26);
            var var2008: Bool;
            if (!var1925) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var2008 = controller4.isDown(10);
            } else {
                var2008 = true;
            }
            var var2219: Bool;
            if (!var2008) {
                var controller20: tool.Controller.ControllerAccess = this.controller;
                var var2018: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller20.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone3: Null<Float> = controller20.rightDeadZone;
                var2219 = (((if (controller20.isInputLocked()) 0.0 else if (controller20.parent.isHeld(back)) -1.0 * var2018 else if (controller20.parent.isHeld(forward)) 1.0 * var2018 else if (controller20.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks2) total += controller20.parent.gc.stickValue(stick, rightDeadZone3);
                    total * var2018;
                })) : Float) > 0.0;
            } else {
                var2219 = true;
            }
            if (var2219) {
                var weaLeft3: NewItemDesc = this.weaLeft;
                if ((((weaLeft3.scrollableMask == null ? false : weaLeft3.scrollableContentHeight > weaLeft3.scrollableMask.height)) : Bool)) {
                    var scrollableContent17: h2d.Layers = weaLeft3.scrollableContent;
                    var var2234: Float = scrollableContent17.y + Std.int(weaLeft3.get_pixelScale() * 5.0);
                    scrollableContent17.posChanged = true;
                    scrollableContent17.y = var2234;
                    var scrollableContentY6: Float = weaLeft3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        var scrollableContent18: h2d.Layers = weaLeft3.scrollableContent;
                        scrollableContent18.posChanged = true;
                        scrollableContent18.y = 0.0;
                    }
                    if (((weaLeft3.scrollableContent.y + weaLeft3.scrollableContentHeight) : Float) < weaLeft3.scrollableMask.height) {
                        var scrollableContent19: h2d.Layers = weaLeft3.scrollableContent;
                        scrollableContent19.posChanged = true;
                        scrollableContent19.y = weaLeft3.scrollableMask.height - weaLeft3.scrollableContentHeight;
                    }
                }
                var weaRight3: NewItemDesc = this.weaRight;
                if ((((weaRight3.scrollableMask == null ? false : weaRight3.scrollableContentHeight > weaRight3.scrollableMask.height)) : Bool)) {
                    var scrollableContent20: h2d.Layers = weaRight3.scrollableContent;
                    var var2270: Float = scrollableContent20.y + Std.int(weaRight3.get_pixelScale() * 5.0);
                    scrollableContent20.posChanged = true;
                    scrollableContent20.y = var2270;
                    var scrollableContentY7: Float = weaRight3.scrollableContent.y;
                    if (scrollableContentY7 > 0.0) {
                        var scrollableContent21: h2d.Layers = weaRight3.scrollableContent;
                        scrollableContent21.posChanged = true;
                        scrollableContent21.y = 0.0;
                    }
                    if (((weaRight3.scrollableContent.y + weaRight3.scrollableContentHeight) : Float) < weaRight3.scrollableMask.height) {
                        var scrollableContent22: h2d.Layers = weaRight3.scrollableContent;
                        scrollableContent22.posChanged = true;
                        scrollableContent22.y = weaRight3.scrollableMask.height - weaRight3.scrollableContentHeight;
                    }
                }
                var skillLeft3: NewItemDesc = this.skillLeft;
                if ((((skillLeft3.scrollableMask == null ? false : skillLeft3.scrollableContentHeight > skillLeft3.scrollableMask.height)) : Bool)) {
                    var scrollableContent23: h2d.Layers = skillLeft3.scrollableContent;
                    var var2306: Float = scrollableContent23.y + Std.int(skillLeft3.get_pixelScale() * 5.0);
                    scrollableContent23.posChanged = true;
                    scrollableContent23.y = var2306;
                    var scrollableContentY8: Float = skillLeft3.scrollableContent.y;
                    if (scrollableContentY8 > 0.0) {
                        var scrollableContent24: h2d.Layers = skillLeft3.scrollableContent;
                        scrollableContent24.posChanged = true;
                        scrollableContent24.y = 0.0;
                    }
                    if (((skillLeft3.scrollableContent.y + skillLeft3.scrollableContentHeight) : Float) < skillLeft3.scrollableMask.height) {
                        var scrollableContent25: h2d.Layers = skillLeft3.scrollableContent;
                        scrollableContent25.posChanged = true;
                        scrollableContent25.y = skillLeft3.scrollableMask.height - skillLeft3.scrollableContentHeight;
                    }
                }
                var skillRight3: NewItemDesc = this.skillRight;
                if ((((skillRight3.scrollableMask == null ? false : skillRight3.scrollableContentHeight > skillRight3.scrollableMask.height)) : Bool)) {
                    var scrollableContent26: h2d.Layers = skillRight3.scrollableContent;
                    var var2342: Float = scrollableContent26.y + Std.int(skillRight3.get_pixelScale() * 5.0);
                    scrollableContent26.posChanged = true;
                    scrollableContent26.y = var2342;
                    var scrollableContentY9: Float = skillRight3.scrollableContent.y;
                    if (scrollableContentY9 > 0.0) {
                        var scrollableContent27: h2d.Layers = skillRight3.scrollableContent;
                        scrollableContent27.posChanged = true;
                        scrollableContent27.y = 0.0;
                    }
                    if (((skillRight3.scrollableContent.y + skillRight3.scrollableContentHeight) : Float) < skillRight3.scrollableMask.height) {
                        var scrollableContent28: h2d.Layers = skillRight3.scrollableContent;
                        scrollableContent28.posChanged = true;
                        scrollableContent28.y = skillRight3.scrollableMask.height - skillRight3.scrollableContentHeight;
                    }
                }
                var amulet3: NewItemDesc = this.amulet;
                if ((((amulet3.scrollableMask == null ? false : amulet3.scrollableContentHeight > amulet3.scrollableMask.height)) : Bool)) {
                    var scrollableContent29: h2d.Layers = amulet3.scrollableContent;
                    var var2378: Float = scrollableContent29.y + Std.int(amulet3.get_pixelScale() * 5.0);
                    scrollableContent29.posChanged = true;
                    scrollableContent29.y = var2378;
                    var scrollableContentY10: Float = amulet3.scrollableContent.y;
                    if (scrollableContentY10 > 0.0) {
                        var scrollableContent30: h2d.Layers = amulet3.scrollableContent;
                        scrollableContent30.posChanged = true;
                        scrollableContent30.y = 0.0;
                    }
                    if (((amulet3.scrollableContent.y + amulet3.scrollableContentHeight) : Float) < amulet3.scrollableMask.height) {
                        var scrollableContent31: h2d.Layers = amulet3.scrollableContent;
                        scrollableContent31.posChanged = true;
                        scrollableContent31.y = amulet3.scrollableMask.height - amulet3.scrollableContentHeight;
                    }
                }
            }
            var controller21: tool.Controller.ControllerAccess = this.controller;
            if (((controller21.isDown(34)) : Bool)) {
                this.startSwapBackpack();
            }
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var2562: Bool = controller5.isPressed(26);
            var var102: Bool;
            var var96: Bool;
            if (!var2562) {
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var var2569: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks3: Array<Int> = controller6.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone4: Null<Float> = controller6.rightDeadZone;
                if ((((if (controller6.isInputLocked()) 0.0 else if (controller6.parent.isHeld(back)) -1.0 * var2569 else if (controller6.parent.isHeld(forward)) 1.0 * var2569 else if (controller6.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks3) total += controller6.parent.gc.stickValue(stick, rightDeadZone4);
                    total * var2569;
                })) : Float) >= 0.5) {
                    var lastDy2: Float = this.lastDy;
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
                var controller22: tool.Controller.ControllerAccess = this.controller;
                var var2853 = controller22.isPressed(27);
                var var3058: Bool;
                if (!var2853) {
                    var controller7: tool.Controller.ControllerAccess = this.controller;
                    var var2858: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks4: Array<Int> = controller7.getCameraSticks(true);
                    var back = 31;
                    var forward = 29;
                    var rightDeadZone5: Null<Float> = controller7.rightDeadZone;
                    var var2874 = (((if (controller7.isInputLocked()) 0.0 else if (controller7.parent.isHeld(back)) -1.0 * var2858 else if (controller7.parent.isHeld(forward)) 1.0 * var2858 else if (controller7.parent.gc == null) 0.0 else {
                        var total: Float = 0.0;
                        for (stick in cameraSticks4) total += controller7.parent.gc.stickValue(stick, rightDeadZone5);
                        total * var2858;
                    })) : Float);
                    if (var2874 <= -0.5) {
                        var lastDy3: Float = this.lastDy;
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
            var back = 31;
            var forward = 29;
            var rightDeadZone6: Null<Float> = controller23.rightDeadZone;
            this.lastDy = (((if (controller23.isInputLocked()) 0.0 else if (controller23.parent.isHeld(back)) -1.0 * var3071 else if (controller23.parent.isHeld(forward)) 1.0 * var3071 else if (controller23.parent.gc == null) 0.0 else {
                var total: Float = 0.0;
                for (stick in cameraSticks5) total += controller23.parent.gc.stickValue(stick, rightDeadZone6);
                total * var3071;
            })) : Float);
            var controller24: tool.Controller.ControllerAccess = this.controller;
            var var3347 = controller24.isPressed(14);
            if (var3347) {
                if (!this.locked) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    this.options[this.curOptionId].cb();
                }
            } else {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var var3437 = controller8.isPressed(20);
                if (var3437) {
                    if (pr.Game.ME.hero.inventory.nbWeapons >= 2) {
                        var cd7: Cooldown = this.cd;
                        cd7._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                        var weaLeftX: Float = this.weaLeft.x;
                        var weaRightX: Float = this.weaRight.x;
                        var weaLeft4: NewItemDesc = this.weaLeft;
                        this.weaLeft = this.weaRight;
                        this.weaRight = weaLeft4;
                        var tw3: Tweenie = this.tw;
                        this.tw1 = tw3.create_(function(): Dynamic { return this.weaLeft.x; }, function(var1: Dynamic) {
                            var arg0WeaLeft: NewItemDesc = this.weaLeft;
                            arg0WeaLeft.posChanged = true;
                            arg0WeaLeft.x = cast(var1, Float);
                        }, null, weaLeftX, null, 200.0);
                        var tw4: Tweenie = this.tw;
                        this.tw2 = tw4.create_(function(): Dynamic { return this.weaRight.x; }, function(var1: Dynamic) {
                            var arg0WeaRight: NewItemDesc = this.weaRight;
                            arg0WeaRight.posChanged = true;
                            arg0WeaRight.x = cast(var1, Float);
                        }, null, weaRightX, null, 200.0);
                        pr.Game.ME.hero.inventory.swapWeapons();
                        pr.Game.ME.hero.onEquipedItemsChange(true);
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_switch_weapon.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    }
                } else {
                    var controller9: tool.Controller.ControllerAccess = this.controller;
                    var var3594 = controller9.isPressed(21);
                    if (var3594) {
                        var cd8: Cooldown = this.cd;
                        cd8._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                        var skillLeftX: Float = this.skillLeft.x;
                        var skillRightX: Float = this.skillRight.x;
                        var skillLeft4: NewItemDesc = this.skillLeft;
                        this.skillLeft = this.skillRight;
                        this.skillRight = skillLeft4;
                        var tw5: Tweenie = this.tw;
                        this.tw1 = tw5.create_(function(): Dynamic { return this.skillLeft.x; }, function(var1: Dynamic) {
                            var arg0SkillLeft: NewItemDesc = this.skillLeft;
                            arg0SkillLeft.posChanged = true;
                            arg0SkillLeft.x = cast(var1, Float);
                        }, null, skillLeftX, null, 200.0);
                        var tw6: Tweenie = this.tw;
                        this.tw2 = tw6.create_(function(): Dynamic { return this.skillRight.x; }, function(var1: Dynamic) {
                            var arg0SkillRight: NewItemDesc = this.skillRight;
                            arg0SkillRight.posChanged = true;
                            arg0SkillRight.x = cast(var1, Float);
                        }, null, skillRightX, null, 200.0);
                        pr.Game.ME.hero.inventory.swapSkills();
                        pr.Game.ME.hero.onEquipedItemsChange(true);
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_switch_active.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    } else {
                        var controller10: tool.Controller.ControllerAccess = this.controller;
                        var var3766: Bool = controller10.isPressed(16);
                        var var3847: Bool;
                        if (!var3766) {
                            var controller11: tool.Controller.ControllerAccess = this.controller;
                            var3847 = controller11.isPressed(8);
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
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                var tw7: Tweenie = this.tw;
                tw7.create_(function(): Dynamic { return this.root.alpha; }, function(var1: Dynamic): Void { this.root.alpha = cast(var1, Float); }, cast 1, 0.0, null, 100.0).onEnd = function(): Void { this.destroyed = true; };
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
