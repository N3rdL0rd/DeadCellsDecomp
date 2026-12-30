// This file has been completely decompiled.
package ui.pause;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.AssistMode;
import ui.BG;
import ui.GameInfos;
import ui.NewItemDesc;
import ui.Pause;
import ui.Process;
import ui.SynergyUIHandler;
import ui.Text;
import ui.hud.HeartCounter;
import ui.hud.TierBar;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
import ui.Options;
import ui.Confirmation;
class RichterPause extends Pause {
    public var bg: BG;
    public var title: Text;
    public var botMenu: h2d.Flow;
    public var tierBar: TierBar;
    public var heartCounter: HeartCounter;
    public var selection: HSprite;
    public var options: Array<{ var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; }>;
    public var curOptionId: Int;
    public var iiWeapon: tool.InventItem;
    public var iiSkill: tool.InventItem;
    public var weapon: NewItemDesc;
    public var skill: NewItemDesc;
    public var lastDy: Float;
    public var btnBack: Text;
    public var btnInfos: Text;
    public var btnOptions: Text;
    public var btnRetry: Text;
    public var btnAssist: Text;
    public var btnQuit: Text;
    public var tw1: Tween;
    public var tw2: Tween;
    public var controller: tool.Controller.ControllerAccess;
    public dynamic function uponClosing(): Void {
    }
    public var showHUDonClose: Bool;
    public var shouldClose: Bool;

    public function new() {
        this.shouldClose = false;
        this.showHUDonClose = true;
        this.lastDy = 0.0;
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
        if (Std.is(pr.Game.ME.hero, en.hero.Richter)) {
            this.heartCounter = new HeartCounter(this.botMenu);
            var richterSkillsManager: tool.hero.activeSkills.RichterActiveSkillsManager = (cast pr.Game.ME.hero.activeSkillsManager : tool.hero.activeSkills.RichterActiveSkillsManager);
            var hearts: Int = richterSkillsManager.hearts;
            var maxHearts = tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS;
            this.heartCounter.setCount(hearts, (hearts < maxHearts ? 16777215 : 1035488), false);
        } else {
            this.tierBar = new TierBar(null, 18, 14, true);
            this.tierBar.brutalityTier.setValue(pr.Game.ME.hero.brutalityTier, false);
            this.tierBar.tacticTier.setValue(pr.Game.ME.hero.tacticTier, false);
            this.tierBar.survivalTier.setValue(pr.Game.ME.hero.survivalTier, false);
            this.botMenu.addChild(this.tierBar);
        }
        this.options = ([] : Array<{ var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; }>);
        this.curOptionId = 0;
        var makeText5: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Retour", null), null, true, this.botMenu);
        makeText5.set_textAlign(h2d.Align.Center);
        var interactive: h2d.Interactive = new h2d.Interactive(makeText5.get_textWidth(), makeText5.get_textHeight(), makeText5, null);
        var var61: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText5, inter: interactive, cb: function() {
                var var14: (Void -> Float);
                var cd2: ((Float) -> Void);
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
        this.options.push(var61);
        interactive.onClick = function(var1: hxd.Event) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive.onOver = (op) -> {
            var var2: Int = this.options.indexOf(var61, null);
            var options2 = this.options;
            if (var2 == options2.length) {
                var2 = 0;
            }
            if (var2 < 0) {
                var2 = this.options.length - 1;
            }
            if (this.curOptionId != var2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var2;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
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
            selection2.x = var78;
            var selection3: HSprite = this.selection;
            selection3.posChanged = true;
            selection3.y = var101;
            return;
        };
        this.btnBack = makeText5;
        var makeText2: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Infos", null), null, true, this.botMenu);
        makeText2.set_textAlign(h2d.Align.Center);
        var interactive2: h2d.Interactive = new h2d.Interactive(makeText2.get_textWidth(), makeText2.get_textHeight(), makeText2, null);
        var var63: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText2, inter: interactive2, cb: function() {
                this.root.set_visible(false);
                new GameInfos(this);
            } };
        this.options.push(var63);
        interactive2.onClick = function(var1: hxd.Event) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive2.onOver = (op) -> {
            var var2: Int = this.options.indexOf(var63, null);
            var options2 = this.options;
            if (var2 == options2.length) {
                var2 = 0;
            }
            if (var2 < 0) {
                var2 = this.options.length - 1;
            }
            if (this.curOptionId != var2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var2;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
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
            selection2.x = var78;
            var selection3: HSprite = this.selection;
            selection3.posChanged = true;
            selection3.y = var101;
            return;
        };
        this.btnInfos = makeText2;
        var makeText3: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Options", null), null, true, this.botMenu);
        makeText3.set_textAlign(h2d.Align.Center);
        var interactive3: h2d.Interactive = new h2d.Interactive(makeText3.get_textWidth(), makeText3.get_textHeight(), makeText3, null);
        var var68: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText3, inter: interactive3, cb: function() {
                this.root.set_visible(false);
                new Options(this, null, null);
            } };
        this.options.push(var68);
        interactive3.onClick = function(var1: hxd.Event) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive3.onOver = (op) -> {
            var var2: Int = this.options.indexOf(var68, null);
            var options2 = this.options;
            if (var2 == options2.length) {
                var2 = 0;
            }
            if (var2 < 0) {
                var2 = this.options.length - 1;
            }
            if (this.curOptionId != var2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var2;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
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
            selection2.x = var78;
            var selection3: HSprite = this.selection;
            selection3.posChanged = true;
            selection3.y = var101;
            return;
        };
        this.btnOptions = makeText3;
        if (!pr.Game.ME.isScoring() || pr.Game.ME.scoring == null || pr.Game.ME.scoring.startedWithAssistMode != false) {
            var makeText4: Text = Assets.makeText(GetText.inlineL113(Lang.t, "U29_ASSIST_MODE", null), null, true, this.botMenu);
            makeText4.set_textAlign(h2d.Align.Center);
            var interactive4: h2d.Interactive = new h2d.Interactive(makeText4.get_textWidth(), makeText4.get_textHeight(), makeText4, null);
            var var71: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText4, inter: interactive4, cb: function() {
                    this.root.set_visible(false);
                    new AssistMode(this);
                } };
            this.options.push(var71);
            interactive4.onClick = function(var1: hxd.Event) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            };
            interactive4.onOver = (op) -> {
                var var2: Int = this.options.indexOf(var71, null);
                var options2 = this.options;
                if (var2 == options2.length) {
                    var2 = 0;
                }
                if (var2 < 0) {
                    var2 = this.options.length - 1;
                }
                if (this.curOptionId != var2) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                }
                this.curOptionId = var2;
                var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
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
                selection2.x = var78;
                var selection3: HSprite = this.selection;
                selection3.posChanged = true;
                selection3.y = var101;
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
        var var288: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText6, inter: interactive6, cb: function() {
                var isScoring: Bool = pr.Game.ME != null && pr.Game.ME.isScoring();
                var confirmText: String = GetText.inlineL113(Lang.t, "Abandonner la partie en cours ?", null);
                if (!isScoring) {
                    confirmText = (confirmText : LocaleString).add((Lang.t.untranslated("\n\n") : LocaleString).add(GetText.inlineL113(Lang.t, "(La progression auprès du Collecteur et les Runes seront conservés)", null)));
                }
                var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_start.wav", hxd.res.Sound); }) : hxd.res.Sound);
                new Confirmation(this, confirmText, () -> {
                    if (isScoring) {
                        var baseFlags = 0; var ef = baseFlags | 2;
                        tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37826);
                    }
                    this.destroyed = true;
                    Audio.ME.stopMusic(0.3);
                    Main.ME.writeSave();
                    Main.ME.launchGame(isScoring ? LaunchMode.NewScoringGame : LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode),null,null);
                    return;
                }, __anon_37827, null, null, loadCache2);
            } };
        this.options.push(var288);
        interactive6.onClick = function(var1: hxd.Event) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive6.onOver = (op) -> {
            var var2: Int = this.options.indexOf(var288, null);
            var options2 = this.options;
            if (var2 == options2.length) {
                var2 = 0;
            }
            if (var2 < 0) {
                var2 = this.options.length - 1;
            }
            if (this.curOptionId != var2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var2;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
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
            selection2.x = var78;
            var selection3: HSprite = this.selection;
            selection3.posChanged = true;
            selection3.y = var101;
            return;
        };
        this.btnRetry = makeText6;
        var makeText7: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Quitter", null), null, true, this.botMenu);
        makeText7.set_textAlign(h2d.Align.Center);
        var interactive5: h2d.Interactive = new h2d.Interactive(makeText7.get_textWidth(), makeText7.get_textHeight(), makeText7, null);
        var var76: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText7, inter: interactive5, cb: function():Void { new Confirmation(this, GetText.inlineL113(Lang.t, "Voulez vous retourner à l'écran titre ?", null), function():Void {
                    Main.ME.writeSave();
                    if (pr.Game.ME.isScoring()) {
                        var baseFlags = 0; var ef = baseFlags | 2;
                        tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37832);
                    }
                    this.destroyed = true;
                    Main.ME.transition(null, () -> new TitleScreen(null), (null:Null<Float>), null);
                }, __anon_37834, null, null, null); } };
        this.options.push(var76);
        interactive5.onClick = function(var1: hxd.Event) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive5.onOver = (op) -> {
            var var2: Int = this.options.indexOf(var76, null);
            var options2 = this.options;
            if (var2 == options2.length) {
                var2 = 0;
            }
            if (var2 < 0) {
                var2 = this.options.length - 1;
            }
            if (this.curOptionId != var2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
            }
            this.curOptionId = var2;
            var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
            var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
            var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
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
            selection2.x = var78;
            var selection3: HSprite = this.selection;
            selection3.posChanged = true;
            selection3.y = var101;
            return;
        };
        this.btnQuit = makeText7;
        var var314: Null<Int> = 0;
        var var81: Null<Float> = 0.5;
        var var82: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var zzParent0: h2d.Object<Dynamic> = null;
        if (var82 == null) {
            var82 = 0.0;
        }
        if (var81 == null) {
            var81 = 0.0;
        }
        if (var314 == null) {
            var314 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "selectMid", var314);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var81, Float);
        pivot2.centerFactorY = cast(var82, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.selection = hSprite;
        this.root.addChildAt(this.selection, 1);
        this.iiWeapon = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        this.iiSkill = pr.Game.ME.hero.inventory.getActiveOn(0);
        this.weapon = new NewItemDesc(this, this.iiWeapon, (null:h2d.Object<Dynamic>));
        this.root.addChildAt(this.weapon, 2);
        this.skill = new NewItemDesc(this, this.iiSkill, (null:h2d.Object<Dynamic>));
        this.root.addChildAt(this.skill, 2);
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_character_sheet.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        this.onResize();
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.root.alpha; }, function(_setV: Dynamic): Void { this.root.alpha = cast(_setV, Float); }, cast 0, 1.0, TType.TBurnIn, 100.0);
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
        var var98: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var var105: Float = Std.int(var98 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.posChanged = true;
        title3.x = var105;
        var title4: Text = this.title;
        var bg5: BG = this.bg;
        var var16: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(var16) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var16;
        }
        var process2: Process = bg5.process;
        var var115: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var title5: Text = this.title;
        var var121: Float = title5.get_textHeight() * title5.scaleY;
        var var129: Float = (cast(v02, Float) * 0.01 * var115 - Std.int(var121)) * 0.5;
        title4.posChanged = true;
        title4.y = var129;
        }
        var rpGuiKey = "pa_paddingLeftRight";
        var v07: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        var padH: Float = cast(v07, Float) * this.get_pixelScale();
        var var148: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var itemDescWid: Float = var148 * 0.4;
        var var156: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg6: BG = this.bg;
        var var160: String = (bg6.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v03: Null<Float> = (cast Data.gui.byId.get(var160) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + var160;
        }
        var process6: Process = bg6.process;
        var var172: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg2: BG = this.bg;
        var var175: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v04: Null<Float> = (cast Data.gui.byId.get(var175) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + var175;
        }
        var process3: Process = bg2.process;
        var itemDescHei: Float = (var156 - cast(v03, Float) * 0.01 * var172 - cast(v04, Float) * 0.01 * (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) * 0.6;
        this.weapon.onResize(itemDescWid, itemDescHei);
        var weapon2: NewItemDesc = this.weapon;
        var var199: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        weapon2.posChanged = true;
        weapon2.x = (var199 - this.weapon.wid * 2 - padH) * 0.5;
        var weapon3: NewItemDesc = this.weapon;
        var var209: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        weapon3.posChanged = true;
        weapon3.y = (var209 - this.weapon.hei) * 0.5;
        this.skill.onResize(itemDescWid, itemDescHei);
        var skill2: NewItemDesc = this.skill;
        skill2.posChanged = true;
        var weaponX: Float = this.weapon.x;
        skill2.x = weaponX + this.weapon.wid + padH;
        var skill3: NewItemDesc = this.skill;
        skill3.posChanged = true;
        skill3.y = this.weapon.y;
        if (this.tierBar != null) {
            this.tierBar.onResize();
        }
        if (this.heartCounter != null) {
            this.heartCounter.onResize();
        }
        var botMenu2: h2d.Flow = this.botMenu;
        var var237: Int = Std.int(this.get_pixelScale() * 10.0);
        botMenu2.set_paddingLeft(var237);
        botMenu2.set_paddingRight(var237);
        for (var53 in this.options) {
            var53.t.onResize();
            var var245: Int = 0;
            if (this.tierBar != null) {
                var tierBar2: TierBar = this.tierBar;
                var245 += Std.int(Math.round(tierBar2.widAsk * tierBar2.get_pixelScale()) * 3 + Std.int(2.0 * tierBar2.get_pixelScale()) * 2);
            }
            if (this.heartCounter != null) {
                var var267: Float = HeartCounter.WIDTH;
                var245 += Std.int(this.heartCounter.get_pixelScale() * var267);
            }
            var t2: Text = var53.t;
            var var279: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var290: Float = (var279 - var245 - this.botMenu.paddingLeft * 2) / this.options.length;
            var var291: Int = Std.int(var290);
            var properties: h2d.Flow.FlowProperties = this.botMenu.getProperties(var53.t);
            var rpWanted: Float = cast((properties.minWidth = var291), Int);
            t2.maxWidthWanted = rpWanted;
            t2.onResize();
            var inter2: h2d.Interactive = var53.inter;
            inter2.width = cast(this.botMenu.getProperties(var53.t).minWidth, Int) / var53.t.scaleX;
            var53.inter.height = var53.t.get_textHeight();
            var var313: Int = Std.int(this.get_pixelScale() * 2.0);
            this.botMenu.getProperties(var53.t).paddingTop = -var313;
        }
        var botMenu4: h2d.Flow = this.botMenu;
        var botMenu3: h2d.Flow = this.botMenu;
        var bg3: BG = this.bg;
        var var320: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v05: Null<Float> = (cast Data.gui.byId.get(var320) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + var320;
        }
        var process4: Process = bg3.process;
        var var329: Float = cast(v05, Float) * 0.01;
        var var334: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var rpHeight = var329 * var334;
        botMenu4.set_minHeight(botMenu3.set_maxHeight(Std.int(rpHeight)));
        this.botMenu.reflow();
        var botMenu5: h2d.Flow = this.botMenu;
        var var347: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg4: BG = this.bg;
        var var350: String = (bg4.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(var350) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + var350;
        }
        var process5: Process = bg4.process;
        var var361: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        botMenu5.posChanged = true;
        botMenu5.y = var347 - cast(v06, Float) * 0.01 * var361;
        var selection2: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale;
        var var373: Int = this.curOptionId;
        if (var373 == this.options.length) {
            var373 = 0;
        }
        if (var373 < 0) {
            var373 = this.options.length - 1;
        }
        if (this.curOptionId != var373) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var373;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var410: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var430: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        var var497: h3d.Vector;
        var var499: Null<Float>;
        var var509: Int;
        if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
            var selectionColor: h3d.Vector = this.selection.color;
            var var445: Null<Float> = 1.0;
            if (var445 == null) {
                var445 = 1.0;
            }
            var var453: Int = Std.int(cast(var445, Float) * 255.0) << 24 | 10060031;
            selectionColor.x = (var453 >> 16 & 255) / 255.0;
            selectionColor.y = (var453 >> 8 & 255) / 255.0;
            selectionColor.z = (var453 & 255) / 255.0;
            selectionColor.w = (var453 >>> 24) / 255.0;
            this.options[this.curOptionId].t.set_textColor(10060031);
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var497 = this.selection.color;
            var499 = 1.0;
            if (var499 == null) {
                var499 = 1.0;
            }
            var509 = Std.int(cast(var499, Float) * 255.0) << 24 | 16777215;
            var497.x = (var509 >> 16 & 255) / 255.0;
            var497.y = (var509 >> 8 & 255) / 255.0;
            var497.z = (var509 & 255) / 255.0;
            var497.w = (var509 >>> 24) / 255.0;
        }
        var selection3: HSprite = this.selection;
        selection3.posChanged = true;
        selection3.x = var410;
        var selection4: HSprite = this.selection;
        selection4.posChanged = true;
        selection4.y = var430;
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

    public override function update(): Void {
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var var206: Bool;
            if (this.curOptionId < this.options.length - 1) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var206 = ((controller7.isDownDir(13)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var206 = controller8.isPressedDir(13);
            }
            if (var206) {
                {
                    var var309: Int = this.curOptionId + 1;
                    if (var309 == this.options.length) {
                        var309 = 0;
                    }
                    if (var309 < 0) {
                        var309 = this.options.length - 1;
                    }
                    if (this.curOptionId != var309) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    }
                    this.curOptionId = var309;
                }
                var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var337: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var356: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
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
                selection2.x = var337;
                var selection3: HSprite = this.selection;
                selection3.posChanged = true;
                selection3.y = var356;
                var cd2: Cooldown = this.cd;
                var rtTimer4273 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer4273.baseFps, false, null);
                var cd3: Cooldown = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var var670: Bool;
            if (this.curOptionId > 0) {
                var controller9: tool.Controller.ControllerAccess = this.controller;
                var670 = ((controller9.isDownDir(11)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                var670 = controller10.isPressedDir(11);
            }
            if (var670) {
                {
                    var var773: Int = this.curOptionId - 1;
                    if (var773 == this.options.length) {
                        var773 = 0;
                    }
                    if (var773 < 0) {
                        var773 = this.options.length - 1;
                    }
                    if (this.curOptionId != var773) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                    }
                    this.curOptionId = var773;
                }
                var globalToLocal3: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var var819: Float = globalToLocal3.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var var841: Float = globalToLocal3.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                    var selectionColor2: h3d.Vector = this.selection.color;
                    var var863: Null<Float> = 1.0;
                    if (var863 == null) {
                        var863 = 1.0;
                    }
                    var var873: Int = Std.int(cast(var863, Float) * 255.0) << 24 | 10060031;
                    selectionColor2.x = (var873 >> 16 & 255) / 255.0;
                    selectionColor2.y = (var873 >> 8 & 255) / 255.0;
                    selectionColor2.z = (var873 & 255) / 255.0;
                    selectionColor2.w = (var873 >>> 24) / 255.0;
                    this.options[this.curOptionId].t.set_textColor(10060031);
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var var917: h3d.Vector = this.selection.color;
                    var var919: Null<Float> = 1.0;
                    if (var919 == null) {
                        var919 = 1.0;
                    }
                    var var929: Int = Std.int(cast(var919, Float) * 255.0) << 24 | 16777215;
                    var917.x = (var929 >> 16 & 255) / 255.0;
                    var917.y = (var929 >> 8 & 255) / 255.0;
                    var917.z = (var929 & 255) / 255.0;
                    var917.w = (var929 >>> 24) / 255.0;
                }
                var selection4: HSprite = this.selection;
                selection4.posChanged = true;
                selection4.x = var819;
                var selection5: HSprite = this.selection;
                selection5.posChanged = true;
                selection5.y = var841;
                var cd4: Cooldown = this.cd;
                var rtTimer8653 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer8653.baseFps, false, null);
                var cd5: Cooldown = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var1162: Bool = controller11.isDownDir(12);
            var var1264: Bool;
            if (!var1162) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var1264 = !((controller2.isDownDir(10)) : Bool);
            } else {
                var1264 = false;
            }
            if (var1264) {
                var cd6: Cooldown = this.cd;
                for (var1271 in cd6.cdList) {
                    if (var1271.k == 218103808) {
                        var cdList2: Array<CdInst> = cast cd6.cdList;
                        cdList2.remove(var1271);
                        var1271.frames = 0.0;
                        var1271.cb = null;
                        cd6.fastCheck.remove(var1271.k);
                        break;
                    }
                }
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var var1361: Bool = controller12.isDown(27);
            var var1558: Bool;
            if (!var1361) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var var1369: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller3.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone2: Null<Float> = controller3.rightDeadZone;
                var1558 = (((if (controller3.isInputLocked()) 0.0 else if (controller3.parent.isHeld(back)) -1.0 * var1369 else if (controller3.parent.isHeld(forward)) 1.0 * var1369 else if (controller3.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks) total += controller3.parent.gc.stickValue(stick, rightDeadZone2);
                    total * var1369;
                })) : Float) < 0.0;
            } else {
                var1558 = true;
            }
            if (var1558) {
                var weapon2: NewItemDesc = this.weapon;
                if ((((weapon2.scrollableMask == null ? false : weapon2.scrollableContentHeight > weapon2.scrollableMask.height)) : Bool)) {
                    var scrollableContent2: h2d.Layers = weapon2.scrollableContent;
                    var var1570: Float = scrollableContent2.y - Std.int(weapon2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var1570;
                    var scrollableContentY: Float = weapon2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        var scrollableContent3: h2d.Layers = weapon2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    if (((weapon2.scrollableContent.y + weapon2.scrollableContentHeight) : Float) < weapon2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers = weapon2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = weapon2.scrollableMask.height - weapon2.scrollableContentHeight;
                    }
                }
                var skill2: NewItemDesc = this.skill;
                if ((((skill2.scrollableMask == null ? false : skill2.scrollableContentHeight > skill2.scrollableMask.height)) : Bool)) {
                    var scrollableContent5: h2d.Layers = skill2.scrollableContent;
                    var var1606: Float = scrollableContent5.y - Std.int(skill2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var1606;
                    var scrollableContentY2: Float = skill2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers = skill2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    if (((skill2.scrollableContent.y + skill2.scrollableContentHeight) : Float) < skill2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers = skill2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = skill2.scrollableMask.height - skill2.scrollableContentHeight;
                    }
                }
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            var var1708: Bool = controller13.isDown(26);
            var var1921: Bool;
            if (!var1708) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var var1716: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller4.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone3: Null<Float> = controller4.rightDeadZone;
                var1921 = (((if (controller4.isInputLocked()) 0.0 else if (controller4.parent.isHeld(back)) -1.0 * var1716 else if (controller4.parent.isHeld(forward)) 1.0 * var1716 else if (controller4.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks2) total += controller4.parent.gc.stickValue(stick, rightDeadZone3);
                    total * var1716;
                })) : Float) > 0.0;
            } else {
                var1921 = true;
            }
            if (var1921) {
                var weapon3: NewItemDesc = this.weapon;
                if ((((weapon3.scrollableMask == null ? false : weapon3.scrollableContentHeight > weapon3.scrollableMask.height)) : Bool)) {
                    var scrollableContent8: h2d.Layers = weapon3.scrollableContent;
                    var var1936: Float = scrollableContent8.y + Std.int(weapon3.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var1936;
                    var scrollableContentY3: Float = weapon3.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers = weapon3.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    if (((weapon3.scrollableContent.y + weapon3.scrollableContentHeight) : Float) < weapon3.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers = weapon3.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = weapon3.scrollableMask.height - weapon3.scrollableContentHeight;
                    }
                }
                var skill3: NewItemDesc = this.skill;
                if ((((skill3.scrollableMask == null ? false : skill3.scrollableContentHeight > skill3.scrollableMask.height)) : Bool)) {
                    var scrollableContent11: h2d.Layers = skill3.scrollableContent;
                    var var1972: Float = scrollableContent11.y + Std.int(skill3.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var1972;
                    var scrollableContentY4: Float = skill3.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers = skill3.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    if (((skill3.scrollableContent.y + skill3.scrollableContentHeight) : Float) < skill3.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers = skill3.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = skill3.scrollableMask.height - skill3.scrollableContentHeight;
                    }
                }
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var var1999: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller14.getCameraSticks(true);
            var back = 31;
            var forward = 29;
            var rightDeadZone4: Null<Float> = controller14.rightDeadZone;
            this.lastDy = (((if (controller14.isInputLocked()) 0.0 else if (controller14.parent.isHeld(back)) -1.0 * var1999 else if (controller14.parent.isHeld(forward)) 1.0 * var1999 else if (controller14.parent.gc == null) 0.0 else {
                var total: Float = 0.0;
                for (stick in cameraSticks3) total += controller14.parent.gc.stickValue(stick, rightDeadZone4);
                total * var1999;
            })) : Float);
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (((controller5.isPressed(14)) : Bool)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            } else {
                var var2384: Bool;
                if (!this.shouldClose) {
                    var controller6: tool.Controller.ControllerAccess = this.controller;
                    var2384 = controller6.isPressed(16);
                } else {
                    var2384 = true;
                }
                var var2469: Bool;
                if (!var2384) {
                    var controller15: tool.Controller.ControllerAccess = this.controller;
                    var2469 = controller15.isPressed(8);
                } else {
                    var2469 = true;
                }
                if (var2469) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    var tw2: Tweenie = this.tw;
                    tw2.create_(function(): Dynamic { return this.root.alpha; }, function(var1: Dynamic): Void { this.root.alpha = cast(var1, Float); }, cast 1, 0.0, null, 100.0).onEnd = function(): Void { this.destroyed = true; };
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

    public static function __anon_37826(_arg: tool.Result): Void {
    }

    public static function __anon_37827(): Void {
    }

    public static function __anon_37831(arg0: RichterPause): Void {
        Main.ME.writeSave();
        if (pr.Game.ME.isScoring()) {
            var ef: Int = 0 | 2;
            tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37832);
        }
        arg0.destroyed = true;
        Main.ME.transition(null, () -> new TitleScreen(null), true, null, null);
    }

    public static function __anon_37832(_arg: tool.Result): Void {
    }

    public static function __anon_37834(): Void {
    }
}
