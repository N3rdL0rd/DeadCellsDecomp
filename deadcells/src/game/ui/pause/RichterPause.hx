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
        makeText5.set_textAlign(h2d.Text.Align.Center);
        var interactive: h2d.Interactive = new h2d.Interactive(makeText5.get_textWidth(), makeText5.get_textHeight(), makeText5, null);
        var menuBack: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText5, inter: interactive, cb: function() {
                var fn: (Void -> Float);
                var cd2: ((Float) -> Void);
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive.onOver = (op) -> {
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive2.onOver = (op) -> {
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive3.onOver = (op) -> {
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
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            };
            interactive4.onOver = (op) -> {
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
                }, function(): Void {
                }, null, null, loadCache);
            } };
        this.options.push(menuStart);
        interactive6.onClick = function(alpha: hxd.Event) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive6.onOver = (op) -> {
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
        var info4: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText7, inter: interactive5, cb: function():Void { new Confirmation(this, GetText.inlineL113(Lang.t, "Voulez vous retourner à l'écran titre ?", null), function():Void {
                    Main.ME.writeSave();
                    if (pr.Game.ME.isScoring()) {
                        var baseFlags = 0; var ef = baseFlags | 2;
                        tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, function(_arg: tool.Result): Void {
                        });
                    }
                    this.destroyed = true;
                    Main.ME.transition(null, () -> new TitleScreen(null), (null:Null<Float>), null);
                }, function(): Void {
                }, null, null, null); } };
        this.options.push(info4);
        interactive5.onClick = function(alpha: hxd.Event) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.options[this.curOptionId].cb();
        };
        interactive5.onOver = (op) -> {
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
        var zzSmooth: Null<Bool> = null;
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
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.selection = hSprite;
        this.root.addChildAt(this.selection, 1);
        this.iiWeapon = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        this.iiSkill = pr.Game.ME.hero.inventory.getActiveOn(0);
        this.weapon = new NewItemDesc(this, this.iiWeapon, (null:h2d.Object));
        this.root.addChildAt(this.weapon, 2);
        this.skill = new NewItemDesc(this, this.iiSkill, (null:h2d.Object));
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
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var x: Float = Std.int(customStageWidth - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.x = x;
        var title4: Text = this.title;
        var bg5: BG = this.bg;
        var str: String = (bg5.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + str;
        }
        var process2: Process = bg5.process;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var title5: Text = this.title;
        var value: Float = title5.get_textHeight() * title5.scaleY;
        var y: Float = (cast(v02, Float) * 0.01 * customStageHeight - Std.int(value)) * 0.5;
        title4.y = y;
        }
        var rpGuiKey = "pa_paddingLeftRight";
        var v07: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        var padH: Float = cast(v07, Float) * this.get_pixelScale();
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var itemDescWid: Float = customStageWidth2 * 0.4;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg6: BG = this.bg;
        var str2: String = (bg6.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v03: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + str2;
        }
        var process6: Process = bg6.process;
        var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg2: BG = this.bg;
        var str3: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v04: Null<Float> = (cast Data.gui.byId.get(str3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + str3;
        }
        var process3: Process = bg2.process;
        var itemDescHei: Float = (customStageHeight2 - cast(v03, Float) * 0.01 * customStageHeight3 - cast(v04, Float) * 0.01 * (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) * 0.6;
        this.weapon.onResize(itemDescWid, itemDescHei);
        var weapon2: NewItemDesc = this.weapon;
        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        weapon2.x = (customStageWidth3 - this.weapon.wid * 2 - padH) * 0.5;
        var weapon3: NewItemDesc = this.weapon;
        var customStageHeight4: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        weapon3.y = (customStageHeight4 - this.weapon.hei) * 0.5;
        this.skill.onResize(itemDescWid, itemDescHei);
        var skill2: NewItemDesc = this.skill;
        skill2.x = this.weapon.x + this.weapon.wid + padH;
        var skill3: NewItemDesc = this.skill;
        skill3.y = this.weapon.y;
        if (this.tierBar != null) {
            this.tierBar.onResize();
        }
        if (this.heartCounter != null) {
            this.heartCounter.onResize();
        }
        var botMenu2: h2d.Flow = this.botMenu;
        var n: Int = Std.int(this.get_pixelScale() * 10.0);
        botMenu2.set_paddingLeft(n);
        botMenu2.set_paddingRight(n);
        for (option in this.options) {
            option.t.onResize();
            var n2: Int = 0;
            if (this.tierBar != null) {
                var tierBar: TierBar = this.tierBar;
                n2 += Std.int(Math.round(tierBar.widAsk * tierBar.get_pixelScale()) * 3 + Std.int(2.0 * tierBar.get_pixelScale()) * 2);
            }
            if (this.heartCounter != null) {
                var width: Float = HeartCounter.WIDTH;
                n2 += Std.int(this.heartCounter.get_pixelScale() * width);
            }
            var t2: Text = option.t;
            var customStageWidth4: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value2: Float = (customStageWidth4 - n2 - this.botMenu.paddingLeft * 2) / this.options.length;
            var value3: Int = Std.int(value2);
            var properties: h2d.Flow.FlowProperties = this.botMenu.getProperties(option.t);
            var rpWanted: Float = cast((properties.minWidth = value3), Int);
            t2.maxWidthWanted = rpWanted;
            t2.onResize();
            var inter: h2d.Interactive = option.inter;
            inter.width = cast(this.botMenu.getProperties(option.t).minWidth, Int) / option.t.scaleX;
            option.inter.height = option.t.get_textHeight();
            var n3: Int = Std.int(this.get_pixelScale() * 2.0);
            this.botMenu.getProperties(option.t).paddingTop = -n3;
        }
        var botMenu4: h2d.Flow = this.botMenu;
        var botMenu3: h2d.Flow = this.botMenu;
        var bg3: BG = this.bg;
        var str4: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v05: Null<Float> = (cast Data.gui.byId.get(str4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + str4;
        }
        var process4: Process = bg3.process;
        var value4: Float = cast(v05, Float) * 0.01;
        var customStageHeight5: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var rpHeight = value4 * customStageHeight5;
        botMenu4.set_minHeight(botMenu3.set_maxHeight(Std.int(rpHeight)));
        this.botMenu.reflow();
        var botMenu5: h2d.Flow = this.botMenu;
        var customStageHeight6: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var bg4: BG = this.bg;
        var str5: String = (bg4.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(str5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + str5;
        }
        var process5: Process = bg4.process;
        var customStageHeight7: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        botMenu5.y = customStageHeight6 - cast(v06, Float) * 0.01 * customStageHeight7;
        var selection2: HSprite = this.selection;
        var pixelScale: Float = this.get_pixelScale();
        selection2.scaleX = pixelScale;
        selection2.scaleY = pixelScale;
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
        var x2: Float = globalToLocal.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var y2: Float = globalToLocal.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        var color2: h3d.Vector;
        var value5: Null<Float>;
        var n4: Int;
        if (Main.ME.options.assistMode.enabled && this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
            var selectionColor: h3d.Vector = this.selection.color;
            var value6: Null<Float> = 1.0;
            if (value6 == null) {
                value6 = 1.0;
            }
            var n5: Int = Std.int(cast(value6, Float) * 255.0) << 24 | 10060031;
            selectionColor.x = (n5 >> 16 & 255) / 255.0;
            selectionColor.y = (n5 >> 8 & 255) / 255.0;
            selectionColor.z = (n5 & 255) / 255.0;
            selectionColor.w = (n5 >>> 24) / 255.0;
            this.options[this.curOptionId].t.set_textColor(10060031);
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            color2 = this.selection.color;
            value5 = 1.0;
            if (value5 == null) {
                value5 = 1.0;
            }
            n4 = Std.int(cast(value5, Float) * 255.0) << 24 | 16777215;
            color2.x = (n4 >> 16 & 255) / 255.0;
            color2.y = (n4 >> 8 & 255) / 255.0;
            color2.z = (n4 & 255) / 255.0;
            color2.w = (n4 >>> 24) / 255.0;
        }
        var selection3: HSprite = this.selection;
        selection3.x = x2;
        var selection4: HSprite = this.selection;
        selection4.y = y2;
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
            var isPressedDir: Bool;
            if (this.curOptionId < this.options.length - 1) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                isPressedDir = ((controller7.isDownDir(13)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                isPressedDir = controller8.isPressedDir(13);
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
                var rtTimer4273 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer4273.baseFps, false, null);
                var cd3: Cooldown = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var isPressedDir2: Bool;
            if (this.curOptionId > 0) {
                var controller9: tool.Controller.ControllerAccess = this.controller;
                isPressedDir2 = ((controller9.isDownDir(11)) : Bool) && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                isPressedDir2 = controller10.isPressedDir(11);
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
                var rtTimer8653 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * rtTimer8653.baseFps, false, null);
                var cd5: Cooldown = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller11.isDownDir(12);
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
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var isDown: Bool = controller12.isDown(27);
            var flag2: Bool;
            if (!isDown) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var n5: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller3.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone2: Null<Float> = controller3.rightDeadZone;
                flag2 = (((if (controller3.isInputLocked()) 0.0 else if (controller3.parent.isHeld(back)) -1.0 * n5 else if (controller3.parent.isHeld(forward)) 1.0 * n5 else if (controller3.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks) total += controller3.parent.gc.stickValue(stick, rightDeadZone2);
                    total * n5;
                })) : Float) < 0.0;
            } else {
                flag2 = true;
            }
            if (flag2) {
                var weapon2: NewItemDesc = this.weapon;
                if ((((weapon2.scrollableMask == null ? false : weapon2.scrollableContentHeight > weapon2.scrollableMask.height)) : Bool)) {
                    var scrollableContent2: h2d.Layers = weapon2.scrollableContent;
                    var y3: Float = scrollableContent2.y - Std.int(weapon2.get_pixelScale() * 5.0);
                    scrollableContent2.y = y3;
                    var scrollableContentY: Float = weapon2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        var scrollableContent3: h2d.Layers = weapon2.scrollableContent;
                        scrollableContent3.y = 0.0;
                    }
                    if (((weapon2.scrollableContent.y + weapon2.scrollableContentHeight) : Float) < weapon2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers = weapon2.scrollableContent;
                        scrollableContent4.y = weapon2.scrollableMask.height - weapon2.scrollableContentHeight;
                    }
                }
                var skill2: NewItemDesc = this.skill;
                if ((((skill2.scrollableMask == null ? false : skill2.scrollableContentHeight > skill2.scrollableMask.height)) : Bool)) {
                    var scrollableContent5: h2d.Layers = skill2.scrollableContent;
                    var y4: Float = scrollableContent5.y - Std.int(skill2.get_pixelScale() * 5.0);
                    scrollableContent5.y = y4;
                    var scrollableContentY2: Float = skill2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers = skill2.scrollableContent;
                        scrollableContent6.y = 0.0;
                    }
                    if (((skill2.scrollableContent.y + skill2.scrollableContentHeight) : Float) < skill2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers = skill2.scrollableContent;
                        scrollableContent7.y = skill2.scrollableMask.height - skill2.scrollableContentHeight;
                    }
                }
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            var isDown2: Bool = controller13.isDown(26);
            var flag3: Bool;
            if (!isDown2) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var n6: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller4.getCameraSticks(true);
                var back = 31;
                var forward = 29;
                var rightDeadZone3: Null<Float> = controller4.rightDeadZone;
                flag3 = (((if (controller4.isInputLocked()) 0.0 else if (controller4.parent.isHeld(back)) -1.0 * n6 else if (controller4.parent.isHeld(forward)) 1.0 * n6 else if (controller4.parent.gc == null) 0.0 else {
                    var total: Float = 0.0;
                    for (stick in cameraSticks2) total += controller4.parent.gc.stickValue(stick, rightDeadZone3);
                    total * n6;
                })) : Float) > 0.0;
            } else {
                flag3 = true;
            }
            if (flag3) {
                var weapon3: NewItemDesc = this.weapon;
                if ((((weapon3.scrollableMask == null ? false : weapon3.scrollableContentHeight > weapon3.scrollableMask.height)) : Bool)) {
                    var scrollableContent8: h2d.Layers = weapon3.scrollableContent;
                    var y5: Float = scrollableContent8.y + Std.int(weapon3.get_pixelScale() * 5.0);
                    scrollableContent8.y = y5;
                    var scrollableContentY3: Float = weapon3.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers = weapon3.scrollableContent;
                        scrollableContent9.y = 0.0;
                    }
                    if (((weapon3.scrollableContent.y + weapon3.scrollableContentHeight) : Float) < weapon3.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers = weapon3.scrollableContent;
                        scrollableContent10.y = weapon3.scrollableMask.height - weapon3.scrollableContentHeight;
                    }
                }
                var skill3: NewItemDesc = this.skill;
                if ((((skill3.scrollableMask == null ? false : skill3.scrollableContentHeight > skill3.scrollableMask.height)) : Bool)) {
                    var scrollableContent11: h2d.Layers = skill3.scrollableContent;
                    var y6: Float = scrollableContent11.y + Std.int(skill3.get_pixelScale() * 5.0);
                    scrollableContent11.y = y6;
                    var scrollableContentY4: Float = skill3.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers = skill3.scrollableContent;
                        scrollableContent12.y = 0.0;
                    }
                    if (((skill3.scrollableContent.y + skill3.scrollableContentHeight) : Float) < skill3.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers = skill3.scrollableContent;
                        scrollableContent13.y = skill3.scrollableMask.height - skill3.scrollableContentHeight;
                    }
                }
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var n7: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller14.getCameraSticks(true);
            var back = 31;
            var forward = 29;
            var rightDeadZone4: Null<Float> = controller14.rightDeadZone;
            this.lastDy = (((if (controller14.isInputLocked()) 0.0 else if (controller14.parent.isHeld(back)) -1.0 * n7 else if (controller14.parent.isHeld(forward)) 1.0 * n7 else if (controller14.parent.gc == null) 0.0 else {
                var total: Float = 0.0;
                for (stick in cameraSticks3) total += controller14.parent.gc.stickValue(stick, rightDeadZone4);
                total * n7;
            })) : Float);
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (((controller5.isPressed(14)) : Bool)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            } else {
                var isPressed: Bool;
                if (!this.shouldClose) {
                    var controller6: tool.Controller.ControllerAccess = this.controller;
                    isPressed = controller6.isPressed(16);
                } else {
                    isPressed = true;
                }
                var isPressed2: Bool;
                if (!isPressed) {
                    var controller15: tool.Controller.ControllerAccess = this.controller;
                    isPressed2 = controller15.isPressed(8);
                } else {
                    isPressed2 = true;
                }
                if (isPressed2) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    var tw2: Tweenie = this.tw;
                    tw2.create_(function(): Dynamic { return this.root.alpha; }, function(alpha: Dynamic): Void { this.root.alpha = cast(alpha, Float); }, cast 1, 0.0, null, 100.0).onEnd = function(): Void { this.destroyed = true; };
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
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
    }
}
