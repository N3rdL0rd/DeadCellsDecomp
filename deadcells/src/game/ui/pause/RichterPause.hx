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
        var var124: CdInst;
        var var105: (Void -> Float);
        var var107: ((Float) -> Void);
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
        var var116: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var var20: CdInst = cd2._getCdObject(33554432);
        if (var20 == null || !(var116 < var20.frames) || !false) {
            if (var116 <= 0.0) {
                if (var20 != null) {
                    cd2.cdList.remove(var20);
                    var20.frames = 0.0;
                    var20.cb = null;
                    cd2.fastCheck.remove(var20.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var20 != null) {
                    var20.frames = var116;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var116));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var116 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var124 = cd2._getCdObject(33554432);
                    if (var124 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var124.cb = null;
                }
            }
        }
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
            this.heartCounter.setCount(hearts, (hearts < tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS ? 16777215 : 1035488), false);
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var arg0Tw: Tweenie = this.tw;
        var var13: (Void -> Dynamic) = () -> this.root.alpha;
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (var1) -> this.root.alpha = cast(var1, Float);
        cd2 = var15;
        arg0Tw.create_(var14, cd2, cast 1, 0.0, null, 100.0).onEnd = () -> this.destroyed = true;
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.options[this.curOptionId].cb();
    };
        interactive.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var117: Null<Float>;
        var var125: Int;
        var var173: h3d.Vector;
        var var175: Null<Float>;
        var var185: Int;
        var var2: Int = this.options.indexOf(var61, null);
        var options2: Array<Dynamic> = this.options;
        if (var2 == options2.length) {
            var2 = 0;
        }
        if (var2 < 0) {
            var2 = this.options.length - 1;
        }
        if (this.curOptionId != var2) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var2;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var117 = 1.0;
                if (var117 == null) {
                    var117 = 1.0;
                }
                var125 = Std.int(cast(var117, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var125 >> 16 & 255) / 255.0;
                selectionColor.y = (var125 >> 8 & 255) / 255.0;
                selectionColor.z = (var125 & 255) / 255.0;
                selectionColor.w = (var125 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var173 = this.selection.color;
                var175 = 1.0;
                if (var175 == null) {
                    var175 = 1.0;
                }
                var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
                var173.x = (var185 >> 16 & 255) / 255.0;
                var173.y = (var185 >> 8 & 255) / 255.0;
                var173.z = (var185 & 255) / 255.0;
                var173.w = (var185 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var173 = this.selection.color;
            var175 = 1.0;
            if (var175 == null) {
                var175 = 1.0;
            }
            var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
            var173.x = (var185 >> 16 & 255) / 255.0;
            var173.y = (var185 >> 8 & 255) / 255.0;
            var173.z = (var185 & 255) / 255.0;
            var173.w = (var185 >>> 24) / 255.0;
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.options[this.curOptionId].cb();
    };
        interactive2.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var117: Null<Float>;
        var var125: Int;
        var var173: h3d.Vector;
        var var175: Null<Float>;
        var var185: Int;
        var var2: Int = this.options.indexOf(var63, null);
        var options2: Array<Dynamic> = this.options;
        if (var2 == options2.length) {
            var2 = 0;
        }
        if (var2 < 0) {
            var2 = this.options.length - 1;
        }
        if (this.curOptionId != var2) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var2;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var117 = 1.0;
                if (var117 == null) {
                    var117 = 1.0;
                }
                var125 = Std.int(cast(var117, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var125 >> 16 & 255) / 255.0;
                selectionColor.y = (var125 >> 8 & 255) / 255.0;
                selectionColor.z = (var125 & 255) / 255.0;
                selectionColor.w = (var125 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var173 = this.selection.color;
                var175 = 1.0;
                if (var175 == null) {
                    var175 = 1.0;
                }
                var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
                var173.x = (var185 >> 16 & 255) / 255.0;
                var173.y = (var185 >> 8 & 255) / 255.0;
                var173.z = (var185 & 255) / 255.0;
                var173.w = (var185 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var173 = this.selection.color;
            var175 = 1.0;
            if (var175 == null) {
                var175 = 1.0;
            }
            var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
            var173.x = (var185 >> 16 & 255) / 255.0;
            var173.y = (var185 >> 8 & 255) / 255.0;
            var173.z = (var185 & 255) / 255.0;
            var173.w = (var185 >>> 24) / 255.0;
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.options[this.curOptionId].cb();
    };
        interactive3.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var117: Null<Float>;
        var var125: Int;
        var var173: h3d.Vector;
        var var175: Null<Float>;
        var var185: Int;
        var var2: Int = this.options.indexOf(var68, null);
        var options2: Array<Dynamic> = this.options;
        if (var2 == options2.length) {
            var2 = 0;
        }
        if (var2 < 0) {
            var2 = this.options.length - 1;
        }
        if (this.curOptionId != var2) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var2;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var117 = 1.0;
                if (var117 == null) {
                    var117 = 1.0;
                }
                var125 = Std.int(cast(var117, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var125 >> 16 & 255) / 255.0;
                selectionColor.y = (var125 >> 8 & 255) / 255.0;
                selectionColor.z = (var125 & 255) / 255.0;
                selectionColor.w = (var125 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var173 = this.selection.color;
                var175 = 1.0;
                if (var175 == null) {
                    var175 = 1.0;
                }
                var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
                var173.x = (var185 >> 16 & 255) / 255.0;
                var173.y = (var185 >> 8 & 255) / 255.0;
                var173.z = (var185 & 255) / 255.0;
                var173.w = (var185 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var173 = this.selection.color;
            var175 = 1.0;
            if (var175 == null) {
                var175 = 1.0;
            }
            var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
            var173.x = (var185 >> 16 & 255) / 255.0;
            var173.y = (var185 >> 8 & 255) / 255.0;
            var173.z = (var185 & 255) / 255.0;
            var173.w = (var185 >>> 24) / 255.0;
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
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.options[this.curOptionId].cb();
    };
            interactive4.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var117: Null<Float>;
        var var125: Int;
        var var173: h3d.Vector;
        var var175: Null<Float>;
        var var185: Int;
        var var2: Int = this.options.indexOf(var71, null);
        var options2: Array<Dynamic> = this.options;
        if (var2 == options2.length) {
            var2 = 0;
        }
        if (var2 < 0) {
            var2 = this.options.length - 1;
        }
        if (this.curOptionId != var2) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var2;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var117 = 1.0;
                if (var117 == null) {
                    var117 = 1.0;
                }
                var125 = Std.int(cast(var117, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var125 >> 16 & 255) / 255.0;
                selectionColor.y = (var125 >> 8 & 255) / 255.0;
                selectionColor.z = (var125 & 255) / 255.0;
                selectionColor.w = (var125 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var173 = this.selection.color;
                var175 = 1.0;
                if (var175 == null) {
                    var175 = 1.0;
                }
                var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
                var173.x = (var185 >> 16 & 255) / 255.0;
                var173.y = (var185 >> 8 & 255) / 255.0;
                var173.z = (var185 & 255) / 255.0;
                var173.w = (var185 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var173 = this.selection.color;
            var175 = 1.0;
            if (var175 == null) {
                var175 = 1.0;
            }
            var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
            var173.x = (var185 >> 16 & 255) / 255.0;
            var173.y = (var185 >> 8 & 255) / 255.0;
            var173.z = (var185 & 255) / 255.0;
            var173.w = (var185 >>> 24) / 255.0;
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
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/ui/menu_start.wav", hxd.res.Sound) : hxd.res.Sound);
        new Confirmation(this, confirmText, () -> {
        var var19: LaunchMode;
        if (isScoring) {
            var ef: Int = 0 | 2;
            tool.ServerApi.saveScore(Main.ME.dailyParam, -2, false, Math.round(pr.Game.ME.data.gameTimeS), ef, __anon_37826);
        }
        this.destroyed = true;
        Audio.ME.stopMusic(0.3);
        Main.ME.writeSave();
        var var33: Main = Main.ME;
        if (isScoring) {
            var19 = LaunchMode.NewScoringGame;
        } else {
            var19 = LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode);
        }
        var33.launchGame(var19, null, null);
        return;
        }, __anon_37827, null, null, loadCache2);
    } };
        this.options.push(var288);
        interactive6.onClick = function(var1: hxd.Event) {
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.options[this.curOptionId].cb();
    };
        interactive6.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var117: Null<Float>;
        var var125: Int;
        var var173: h3d.Vector;
        var var175: Null<Float>;
        var var185: Int;
        var var2: Int = this.options.indexOf(var288, null);
        var options2: Array<Dynamic> = this.options;
        if (var2 == options2.length) {
            var2 = 0;
        }
        if (var2 < 0) {
            var2 = this.options.length - 1;
        }
        if (this.curOptionId != var2) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var2;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var117 = 1.0;
                if (var117 == null) {
                    var117 = 1.0;
                }
                var125 = Std.int(cast(var117, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var125 >> 16 & 255) / 255.0;
                selectionColor.y = (var125 >> 8 & 255) / 255.0;
                selectionColor.z = (var125 & 255) / 255.0;
                selectionColor.w = (var125 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var173 = this.selection.color;
                var175 = 1.0;
                if (var175 == null) {
                    var175 = 1.0;
                }
                var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
                var173.x = (var185 >> 16 & 255) / 255.0;
                var173.y = (var185 >> 8 & 255) / 255.0;
                var173.z = (var185 & 255) / 255.0;
                var173.w = (var185 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var173 = this.selection.color;
            var175 = 1.0;
            if (var175 == null) {
                var175 = 1.0;
            }
            var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
            var173.x = (var185 >> 16 & 255) / 255.0;
            var173.y = (var185 >> 8 & 255) / 255.0;
            var173.z = (var185 & 255) / 255.0;
            var173.w = (var185 >>> 24) / 255.0;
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
        var var76: { var cb: (Void -> Void); var inter: h2d.Interactive; var t: Text; } = { t: makeText7, inter: interactive5, cb: () -> new Confirmation(this, GetText.inlineL113(Lang.t, "Voulez vous retourner à l'écran titre ?", null), (__anon_37831).bind(this), __anon_37834, null, null, null) };
        this.options.push(var76);
        interactive5.onClick = function(var1: hxd.Event) {
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.options[this.curOptionId].cb();
    };
        interactive5.onOver = (op) -> {
        var selectionColor: h3d.Vector;
        var var117: Null<Float>;
        var var125: Int;
        var var173: h3d.Vector;
        var var175: Null<Float>;
        var var185: Int;
        var var2: Int = this.options.indexOf(var76, null);
        var options2: Array<Dynamic> = this.options;
        if (var2 == options2.length) {
            var2 = 0;
        }
        if (var2 < 0) {
            var2 = this.options.length - 1;
        }
        if (this.curOptionId != var2) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var2;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var78: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var101: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            var tText: String = this.options[this.curOptionId].t.text;
            if (tText == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var117 = 1.0;
                if (var117 == null) {
                    var117 = 1.0;
                }
                var125 = Std.int(cast(var117, Float) * 255.0) << 24 | 10060031;
                selectionColor.x = (var125 >> 16 & 255) / 255.0;
                selectionColor.y = (var125 >> 8 & 255) / 255.0;
                selectionColor.z = (var125 & 255) / 255.0;
                selectionColor.w = (var125 >>> 24) / 255.0;
                this.options[this.curOptionId].t.set_textColor(10060031);
            } else {
                this.options[this.curOptionId].t.set_textColor(16777215);
                var173 = this.selection.color;
                var175 = 1.0;
                if (var175 == null) {
                    var175 = 1.0;
                }
                var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
                var173.x = (var185 >> 16 & 255) / 255.0;
                var173.y = (var185 >> 8 & 255) / 255.0;
                var173.z = (var185 & 255) / 255.0;
                var173.w = (var185 >>> 24) / 255.0;
            }
        } else {
            this.options[this.curOptionId].t.set_textColor(16777215);
            var173 = this.selection.color;
            var175 = 1.0;
            if (var175 == null) {
                var175 = 1.0;
            }
            var185 = Std.int(cast(var175, Float) * 255.0) << 24 | 16777215;
            var173.x = (var185 >> 16 & 255) / 255.0;
            var173.y = (var185 >> 8 & 255) / 255.0;
            var173.z = (var185 & 255) / 255.0;
            var173.w = (var185 >>> 24) / 255.0;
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
        if (var82 == null) {
            var82 = 0.0;
        }
        if (var81 == null) {
            var81 = 0.0;
        }
        if (var314 == null) {
            var314 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "selectMid", var314, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var81, Float);
        pivot2.centerFactorY = cast(var82, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.selection = hSprite;
        this.root.addChildAt(this.selection, 1);
        this.iiWeapon = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        this.iiSkill = pr.Game.ME.hero.inventory.getActiveOn(0);
        this.weapon = new NewItemDesc(this, this.iiWeapon, -1.0, null);
        this.root.addChildAt(this.weapon, 2);
        this.skill = new NewItemDesc(this, this.iiSkill, -1.0, null);
        this.root.addChildAt(this.skill, 2);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_character_sheet.wav", hxd.res.Sound) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        this.onResize();
        var tw2: Tweenie = this.tw;
        var var104: (Void -> Dynamic) = () -> this.root.alpha;
        if (var104 == null) {
            var105 = null;
        } else {
            var105 = () -> cast(var104(), Float);
        }
        var var106: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
        var107 = var106;
        var _tween: Tween = tw2.create_(var105, var107, cast 0, 1.0, TType.TBurnIn, 100.0);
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
        var var98: Int;
        var var115: Int;
        var var148: Int;
        var var156: Int;
        var var172: Int;
        var var189: Int;
        var var199: Int;
        var var209: Int;
        var var245: Int;
        var tierBar2: TierBar;
        var var267: Float;
        var t2: Text;
        var var279: Int;
        var var290: Float;
        var var291: Int;
        var properties: h2d.Flow.FlowProperties;
        var var60: Null<Int>;
        var inter2: h2d.Interactive;
        var properties2: h2d.Flow.FlowProperties;
        var minWidth2: Null<Int>;
        var var313: Int;
        var var334: Int;
        var var347: Int;
        var var361: Int;
        var selectionColor: h3d.Vector;
        var var445: Null<Float>;
        var var453: Int;
        var var497: h3d.Vector;
        var var499: Null<Float>;
        var var509: Int;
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
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var98 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var98 = hxd.Window.getInstance().get_width();
        }
        var title2: Text = this.title;
        var var105: Int = Std.int(var98 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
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
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var115 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var115 = hxd.Window.getInstance().get_height();
        }
        var title5: Text = this.title;
        var var121: Float = title5.get_textHeight() * title5.scaleY;
        var var129: Float = cast(v02, Float) * 0.01 * var115 - Std.int(var121);
        title4.posChanged = true;
        title4.y = var129 * 0.5;
        var v07: Null<Float> = (cast Data.gui.byId.get("pa_paddingLeftRight") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v07 == null) {
            throw "Castle - GUI : there is no float value for " + "pa_paddingLeftRight";
        }
        var padH: Float = cast(v07, Float) * this.get_pixelScale();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var148 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var148 = hxd.Window.getInstance().get_width();
        }
        var itemDescWid: Float = var148 * 0.4;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var156 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var156 = hxd.Window.getInstance().get_height();
        }
        var bg6: BG = this.bg;
        var var160: String = (bg6.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v03: Null<Float> = (cast Data.gui.byId.get(var160) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + var160;
        }
        var process6: Process = bg6.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var172 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var172 = hxd.Window.getInstance().get_height();
        }
        var bg2: BG = this.bg;
        var var175: String = (bg2.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v04: Null<Float> = (cast Data.gui.byId.get(var175) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + var175;
        }
        var process3: Process = bg2.process;
        var var184: Float = var156 - cast(v03, Float) * 0.01 * var172;
        var var15: Float = cast(v04, Float) * 0.01;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var189 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var189 = hxd.Window.getInstance().get_height();
        }
        var15 *= var189;
        var itemDescHei: Float = (var184 - var15) * 0.6;
        this.weapon.onResize(itemDescWid, itemDescHei);
        var weapon2: NewItemDesc = this.weapon;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var199 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var199 = hxd.Window.getInstance().get_width();
        }
        weapon2.posChanged = true;
        weapon2.x = (var199 - this.weapon.wid * 2 - padH) * 0.5;
        var weapon3: NewItemDesc = this.weapon;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var209 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var209 = hxd.Window.getInstance().get_height();
        }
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
            var245 = 0;
            if (this.tierBar != null) {
                tierBar2 = this.tierBar;
                var245 += Std.int(Math.round(tierBar2.widAsk * tierBar2.get_pixelScale()) * 3 + Std.int(2.0 * tierBar2.get_pixelScale()) * 2);
            }
            if (this.heartCounter != null) {
                var267 = HeartCounter.WIDTH;
                var245 += Std.int(this.heartCounter.get_pixelScale() * var267);
            }
            t2 = var53.t;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var279 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var279 = hxd.Window.getInstance().get_width();
            }
            var290 = (var279 - var245 - this.botMenu.paddingLeft * 2) / this.options.length;
            var291 = Std.int(var290);
            properties = this.botMenu.getProperties(var53.t);
            var60 = var291;
            properties.minWidth = var60;
            t2.maxWidthWanted = cast(var60, Int);
            t2.onResize();
            inter2 = var53.inter;
            properties2 = this.botMenu.getProperties(var53.t);
            minWidth2 = properties2.minWidth;
            inter2.width = cast(properties2.minWidth, Int) / var53.t.scaleX;
            var53.inter.height = var53.t.get_textHeight();
            var313 = Std.int(this.get_pixelScale() * 2.0);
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
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var334 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var334 = hxd.Window.getInstance().get_height();
        }
        botMenu4.set_minHeight(botMenu3.set_maxHeight(Std.int(var329 * var334)));
        this.botMenu.reflow();
        var botMenu5: h2d.Flow = this.botMenu;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var347 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var347 = hxd.Window.getInstance().get_height();
        }
        var bg4: BG = this.bg;
        var var350: String = (bg4.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v06: Null<Float> = (cast Data.gui.byId.get(var350) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + var350;
        }
        var process5: Process = bg4.process;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var361 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var361 = hxd.Window.getInstance().get_height();
        }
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
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curOptionId = var373;
        var globalToLocal2: h2d.col.Point = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
        var var410: Float = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
        var var430: Float = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
        if (Main.ME.options.assistMode.enabled) {
            if (this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                selectionColor = this.selection.color;
                var445 = 1.0;
                if (var445 == null) {
                    var445 = 1.0;
                }
                var453 = Std.int(cast(var445, Float) * 255.0) << 24 | 10060031;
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
        var controller7: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var145: Int;
        var var153: Bool;
        var var157: Int;
        var var23: Bool;
        var var169: Int;
        var var25: Bool;
        var var179: Bool;
        var var199: Bool;
        var var206: Bool;
        var controller8: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var248: Int;
        var var258: Bool;
        var var262: Int;
        var var272: Bool;
        var var276: Int;
        var var26: Bool;
        var var286: Bool;
        var var309: Int;
        var globalToLocal2: h2d.col.Point;
        var var337: Float;
        var var356: Float;
        var selectionColor: h3d.Vector;
        var var371: Null<Float>;
        var var379: Int;
        var var423: h3d.Vector;
        var var425: Null<Float>;
        var var435: Int;
        var selection2: HSprite;
        var selection3: HSprite;
        var cd2: Cooldown;
        var var475: Float;
        var var60: CdInst;
        var var496: CdInst;
        var cd3: Cooldown;
        var var521: Float;
        var var524: CdInst;
        var var545: CdInst;
        var controller9: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var604: Int;
        var var614: Bool;
        var var618: Int;
        var var628: Bool;
        var var632: Int;
        var var642: Bool;
        var var643: Bool;
        var var663: Bool;
        var var670: Bool;
        var controller10: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var712: Int;
        var var722: Bool;
        var var726: Int;
        var var736: Bool;
        var var740: Int;
        var var64: Bool;
        var var750: Bool;
        var var773: Int;
        var globalToLocal3: h2d.col.Point;
        var var819: Float;
        var var841: Float;
        var selectionColor2: h3d.Vector;
        var var863: Null<Float>;
        var var873: Int;
        var var917: h3d.Vector;
        var var919: Null<Float>;
        var var929: Int;
        var selection4: HSprite;
        var selection5: HSprite;
        var cd4: Cooldown;
        var var972: Float;
        var var975: CdInst;
        var var996: CdInst;
        var cd5: Cooldown;
        var var1022: Float;
        var var1025: CdInst;
        var var1046: CdInst;
        var parent7: tool.Controller;
        var var1103: Int;
        var var1113: Bool;
        var var1117: Int;
        var var1127: Bool;
        var var1131: Int;
        var var1141: Bool;
        var var1142: Bool;
        var var1162: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent8: tool.Controller;
        var var1204: Int;
        var var1214: Bool;
        var var1218: Int;
        var var1227: Bool;
        var var1231: Int;
        var var67: Bool;
        var var1241: Bool;
        var var1261: Bool;
        var var1264: Bool;
        var cd6: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var parent9: tool.Controller;
        var var1323: Int;
        var var1333: Bool;
        var var1337: Int;
        var var1347: Bool;
        var var1351: Int;
        var var69: Bool;
        var var1361: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var var1369: Int;
        var cameraSticks: Array<Int>;
        var rightDeadZone2: Null<Float>;
        var parent10: tool.Controller;
        var var1390: Int;
        var var1399: Bool;
        var var1403: Int;
        var var1412: Bool;
        var var1416: Int;
        var var76: Bool;
        var var1387: Float;
        var parent2: tool.Controller;
        var var1456: Int;
        var var1466: Bool;
        var var1470: Int;
        var var77: Bool;
        var var1482: Int;
        var var79: Bool;
        var var1520: Float;
        var parent11: tool.Controller;
        var parentGc: GamePad;
        var var1531: Float;
        var var1532: Float;
        var var1537: Int;
        var device2: hxd.Pad;
        var var1546: Float;
        var var1551: Float;
        var var1552: Float;
        var var1558: Bool;
        var weapon2: NewItemDesc;
        var var1559: Bool;
        var scrollableContent2: h2d.Layers;
        var var1570: Float;
        var scrollableContentY: Float;
        var scrollableContent3: h2d.Layers;
        var var1581: Float;
        var scrollableContent4: h2d.Layers;
        var skill2: NewItemDesc;
        var var1594: Bool;
        var scrollableContent5: h2d.Layers;
        var var1606: Float;
        var scrollableContentY2: Float;
        var scrollableContent6: h2d.Layers;
        var var1617: Float;
        var scrollableContent7: h2d.Layers;
        var parent12: tool.Controller;
        var var1669: Int;
        var var1679: Bool;
        var var1683: Int;
        var var1693: Bool;
        var var1697: Int;
        var var1707: Bool;
        var var1708: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var var1716: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var parent13: tool.Controller;
        var var1740: Int;
        var var1750: Bool;
        var var1754: Int;
        var var1764: Bool;
        var var1768: Int;
        var var1778: Bool;
        var var1735: Float;
        var parent14: tool.Controller;
        var var1810: Int;
        var var1820: Bool;
        var var1824: Int;
        var var92: Bool;
        var var1837: Int;
        var var93: Bool;
        var var1877: Float;
        var parent15: tool.Controller;
        var parentGc2: GamePad;
        var var1888: Float;
        var var1889: Float;
        var var1897: Int;
        var device3: hxd.Pad;
        var var1907: Float;
        var var1912: Float;
        var var1915: Float;
        var var1921: Bool;
        var weapon3: NewItemDesc;
        var var1924: Bool;
        var scrollableContent8: h2d.Layers;
        var var1936: Float;
        var scrollableContentY3: Float;
        var scrollableContent9: h2d.Layers;
        var var1947: Float;
        var scrollableContent10: h2d.Layers;
        var skill3: NewItemDesc;
        var var1960: Bool;
        var scrollableContent11: h2d.Layers;
        var var1972: Float;
        var scrollableContentY4: Float;
        var scrollableContent12: h2d.Layers;
        var var1983: Float;
        var scrollableContent13: h2d.Layers;
        var parent16: tool.Controller;
        var var2023: Int;
        var var2033: Bool;
        var var2037: Int;
        var var2047: Bool;
        var var2051: Int;
        var var2061: Bool;
        var var2018: Float;
        var parent17: tool.Controller;
        var var2093: Int;
        var var2103: Bool;
        var var2107: Int;
        var var2117: Bool;
        var var2121: Int;
        var var95: Bool;
        var var2161: Float;
        var parent18: tool.Controller;
        var parentGc3: GamePad;
        var var2172: Float;
        var var2173: Float;
        var var2181: Int;
        var device4: hxd.Pad;
        var var2192: Float;
        var var2197: Float;
        var var2200: Float;
        var parent19: tool.Controller;
        var var2245: Int;
        var var2255: Bool;
        var var2259: Int;
        var var2269: Bool;
        var var2273: Int;
        var var2283: Bool;
        var var2284: Bool;
        var controller6: tool.Controller.ControllerAccess;
        var parent20: tool.Controller;
        var var2345: Int;
        var var2355: Bool;
        var var2359: Int;
        var var2369: Bool;
        var var2373: Int;
        var var2383: Bool;
        var var2384: Bool;
        var controller15: tool.Controller.ControllerAccess;
        var parent21: tool.Controller;
        var var2430: Int;
        var var2440: Bool;
        var var2444: Int;
        var var2454: Bool;
        var var2458: Int;
        var var2468: Bool;
        var var2469: Bool;
        var tw2: Tweenie;
        var var99: (Void -> Dynamic);
        var var2483: (Void -> Float);
        var var100: ((Dynamic) -> Void);
        var var101: ((Float) -> Void);
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            if (this.curOptionId < this.options.length - 1) {
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    parent3 = controller7.parent;
                    if (!parent3.padIsDown(parent3.get_bindings().padA[13]) && !parent3.padIsDown(parent3.get_bindings().padB[13]) && !parent3.padIsDown(parent3.get_bindings().padC[13])) {
                        var145 = parent3.get_bindings().primary[13];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var145 >= 0) {
                            var153 = hxd.Key.isDown(var145);
                        } else {
                            var153 = false;
                        }
                        if (!var153) {
                            var157 = parent3.get_bindings().secondary[13];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var157 >= 0) {
                                var23 = hxd.Key.isDown(var157);
                            } else {
                                var23 = false;
                            }
                        } else {
                            var23 = true;
                        }
                        if (!var23) {
                            var169 = parent3.get_bindings().third[13];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var169 >= 0) {
                                var25 = hxd.Key.isDown(var169);
                            } else {
                                var25 = false;
                            }
                            var179 = var25;
                        } else {
                            var179 = true;
                        }
                    } else {
                        var179 = true;
                    }
                    var199 = var179 || parent3.padIsDown(parent3.defaultInputsForDir(13)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(13)[1]);
                } else {
                    var199 = false;
                }
                var206 = var199 && !this.cd.fastCheck.exists(54525952);
            } else {
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    parent4 = controller8.parent;
                    if (!parent4.padIsPressed(parent4.get_bindings().padA[13]) && !parent4.padIsPressed(parent4.get_bindings().padB[13]) && !parent4.padIsPressed(parent4.get_bindings().padC[13])) {
                        var248 = parent4.get_bindings().primary[13];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var248 >= 0) {
                            var258 = hxd.Key.isPressed(var248);
                        } else {
                            var258 = false;
                        }
                        if (!var258) {
                            var262 = parent4.get_bindings().secondary[13];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var262 >= 0) {
                                var272 = hxd.Key.isPressed(var262);
                            } else {
                                var272 = false;
                            }
                        } else {
                            var272 = true;
                        }
                        if (!var272) {
                            var276 = parent4.get_bindings().third[13];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var276 >= 0) {
                                var26 = hxd.Key.isPressed(var276);
                            } else {
                                var26 = false;
                            }
                            var286 = var26;
                        } else {
                            var286 = true;
                        }
                    } else {
                        var286 = true;
                    }
                    var206 = var286 || parent4.padIsPressed(parent4.defaultInputsForDir(13)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(13)[1]);
                } else {
                    var206 = false;
                }
            }
            if (var206) {
                var309 = this.curOptionId + 1;
                if (var309 == this.options.length) {
                    var309 = 0;
                }
                if (var309 < 0) {
                    var309 = this.options.length - 1;
                }
                if (this.curOptionId != var309) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                }
                this.curOptionId = var309;
                globalToLocal2 = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var337 = globalToLocal2.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var356 = globalToLocal2.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled) {
                    if (this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                        selectionColor = this.selection.color;
                        var371 = 1.0;
                        if (var371 == null) {
                            var371 = 1.0;
                        }
                        var379 = Std.int(cast(var371, Float) * 255.0) << 24 | 10060031;
                        selectionColor.x = (var379 >> 16 & 255) / 255.0;
                        selectionColor.y = (var379 >> 8 & 255) / 255.0;
                        selectionColor.z = (var379 & 255) / 255.0;
                        selectionColor.w = (var379 >>> 24) / 255.0;
                        this.options[this.curOptionId].t.set_textColor(10060031);
                    } else {
                        this.options[this.curOptionId].t.set_textColor(16777215);
                        var423 = this.selection.color;
                        var425 = 1.0;
                        if (var425 == null) {
                            var425 = 1.0;
                        }
                        var435 = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                        var423.x = (var435 >> 16 & 255) / 255.0;
                        var423.y = (var435 >> 8 & 255) / 255.0;
                        var423.z = (var435 & 255) / 255.0;
                        var423.w = (var435 >>> 24) / 255.0;
                    }
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var423 = this.selection.color;
                    var425 = 1.0;
                    if (var425 == null) {
                        var425 = 1.0;
                    }
                    var435 = Std.int(cast(var425, Float) * 255.0) << 24 | 16777215;
                    var423.x = (var435 >> 16 & 255) / 255.0;
                    var423.y = (var435 >> 8 & 255) / 255.0;
                    var423.z = (var435 & 255) / 255.0;
                    var423.w = (var435 >>> 24) / 255.0;
                }
                selection2 = this.selection;
                selection2.posChanged = true;
                selection2.x = var337;
                selection3 = this.selection;
                selection3.posChanged = true;
                selection3.y = var356;
                cd2 = this.cd;
                var475 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var60 = cd2._getCdObject(54525952);
                if (var60 == null || !(var475 < var60.frames) || !false) {
                    if (var475 <= 0.0) {
                        if (var60 != null) {
                            cd2.cdList.remove(var60);
                            var60.frames = 0.0;
                            var60.cb = null;
                            cd2.fastCheck.remove(var60.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var60 != null) {
                            var60.frames = var475;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var475));
                        }
                    }
                    var zzCb1: (Void -> Dynamic) = null;
                    if (zzCb1 != null) {
                        if (var475 <= 0.0) {
                            (zzCb1 : () -> Dynamic)();
                        } else {
                            var496 = cd2._getCdObject(54525952);
                            if (var496 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var496.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var521 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var524 = cd3._getCdObject(218103808);
                if (var524 == null || !(var521 < var524.frames) || !false) {
                    if (var521 <= 0.0) {
                        if (var524 != null) {
                            cd3.cdList.remove(var524);
                            var524.frames = 0.0;
                            var524.cb = null;
                            cd3.fastCheck.remove(var524.k);
                        }
                    } else {
                        cd3.fastCheck.set(218103808, true);
                        if (var524 != null) {
                            var524.frames = var521;
                        } else {
                            cd3.cdList.push(new CdInst(218103808, var521));
                        }
                    }
                    var zzCb2: (Void -> Dynamic) = null;
                    if (zzCb2 != null) {
                        if (var521 <= 0.0) {
                            (zzCb2 : () -> Dynamic)();
                        } else {
                            var545 = cd3._getCdObject(218103808);
                            if (var545 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var545.cb = null;
                        }
                    }
                }
            }
            if (this.curOptionId > 0) {
                controller9 = this.controller;
                if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                    parent5 = controller9.parent;
                    if (!parent5.padIsDown(parent5.get_bindings().padA[11]) && !parent5.padIsDown(parent5.get_bindings().padB[11]) && !parent5.padIsDown(parent5.get_bindings().padC[11])) {
                        var604 = parent5.get_bindings().primary[11];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var604 >= 0) {
                            var614 = hxd.Key.isDown(var604);
                        } else {
                            var614 = false;
                        }
                        if (!var614) {
                            var618 = parent5.get_bindings().secondary[11];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var618 >= 0) {
                                var628 = hxd.Key.isDown(var618);
                            } else {
                                var628 = false;
                            }
                        } else {
                            var628 = true;
                        }
                        if (!var628) {
                            var632 = parent5.get_bindings().third[11];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var632 >= 0) {
                                var642 = hxd.Key.isDown(var632);
                            } else {
                                var642 = false;
                            }
                            var643 = var642;
                        } else {
                            var643 = true;
                        }
                    } else {
                        var643 = true;
                    }
                    var663 = var643 || parent5.padIsDown(parent5.defaultInputsForDir(11)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(11)[1]);
                } else {
                    var663 = false;
                }
                var670 = var663 && !this.cd.fastCheck.exists(54525952);
            } else {
                controller10 = this.controller;
                if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                    parent6 = controller10.parent;
                    if (!parent6.padIsPressed(parent6.get_bindings().padA[11]) && !parent6.padIsPressed(parent6.get_bindings().padB[11]) && !parent6.padIsPressed(parent6.get_bindings().padC[11])) {
                        var712 = parent6.get_bindings().primary[11];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var712 >= 0) {
                            var722 = hxd.Key.isPressed(var712);
                        } else {
                            var722 = false;
                        }
                        if (!var722) {
                            var726 = parent6.get_bindings().secondary[11];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var726 >= 0) {
                                var736 = hxd.Key.isPressed(var726);
                            } else {
                                var736 = false;
                            }
                        } else {
                            var736 = true;
                        }
                        if (!var736) {
                            var740 = parent6.get_bindings().third[11];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var740 >= 0) {
                                var64 = hxd.Key.isPressed(var740);
                            } else {
                                var64 = false;
                            }
                            var750 = var64;
                        } else {
                            var750 = true;
                        }
                    } else {
                        var750 = true;
                    }
                    var670 = var750 || parent6.padIsPressed(parent6.defaultInputsForDir(11)[0]) || parent6.padIsPressed(parent6.defaultInputsForDir(11)[1]);
                } else {
                    var670 = false;
                }
            }
            if (var670) {
                var773 = this.curOptionId - 1;
                if (var773 == this.options.length) {
                    var773 = 0;
                }
                if (var773 < 0) {
                    var773 = this.options.length - 1;
                }
                if (this.curOptionId != var773) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                }
                this.curOptionId = var773;
                globalToLocal3 = this.selection.parent.globalToLocal(this.options[this.curOptionId].t.localToGlobal(null));
                var819 = globalToLocal3.x + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedWidth * 0.5;
                var841 = globalToLocal3.y + this.botMenu.getProperties(this.options[this.curOptionId].t).calculatedHeight * 0.5 + Std.int(this.get_pixelScale() * 2.0);
                if (Main.ME.options.assistMode.enabled) {
                    if (this.options[this.curOptionId].t.text == Lang.t.get("U29_ASSIST_MODE", null)) {
                        selectionColor2 = this.selection.color;
                        var863 = 1.0;
                        if (var863 == null) {
                            var863 = 1.0;
                        }
                        var873 = Std.int(cast(var863, Float) * 255.0) << 24 | 10060031;
                        selectionColor2.x = (var873 >> 16 & 255) / 255.0;
                        selectionColor2.y = (var873 >> 8 & 255) / 255.0;
                        selectionColor2.z = (var873 & 255) / 255.0;
                        selectionColor2.w = (var873 >>> 24) / 255.0;
                        this.options[this.curOptionId].t.set_textColor(10060031);
                    } else {
                        this.options[this.curOptionId].t.set_textColor(16777215);
                        var917 = this.selection.color;
                        var919 = 1.0;
                        if (var919 == null) {
                            var919 = 1.0;
                        }
                        var929 = Std.int(cast(var919, Float) * 255.0) << 24 | 16777215;
                        var917.x = (var929 >> 16 & 255) / 255.0;
                        var917.y = (var929 >> 8 & 255) / 255.0;
                        var917.z = (var929 & 255) / 255.0;
                        var917.w = (var929 >>> 24) / 255.0;
                    }
                } else {
                    this.options[this.curOptionId].t.set_textColor(16777215);
                    var917 = this.selection.color;
                    var919 = 1.0;
                    if (var919 == null) {
                        var919 = 1.0;
                    }
                    var929 = Std.int(cast(var919, Float) * 255.0) << 24 | 16777215;
                    var917.x = (var929 >> 16 & 255) / 255.0;
                    var917.y = (var929 >> 8 & 255) / 255.0;
                    var917.z = (var929 & 255) / 255.0;
                    var917.w = (var929 >>> 24) / 255.0;
                }
                selection4 = this.selection;
                selection4.posChanged = true;
                selection4.x = var819;
                selection5 = this.selection;
                selection5.posChanged = true;
                selection5.y = var841;
                cd4 = this.cd;
                var972 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var975 = cd4._getCdObject(54525952);
                if (var975 == null || !(var972 < var975.frames) || !false) {
                    if (var972 <= 0.0) {
                        if (var975 != null) {
                            cd4.cdList.remove(var975);
                            var975.frames = 0.0;
                            var975.cb = null;
                            cd4.fastCheck.remove(var975.k);
                        }
                    } else {
                        cd4.fastCheck.set(54525952, true);
                        if (var975 != null) {
                            var975.frames = var972;
                        } else {
                            cd4.cdList.push(new CdInst(54525952, var972));
                        }
                    }
                    var zzCb3: (Void -> Dynamic) = null;
                    if (zzCb3 != null) {
                        if (var972 <= 0.0) {
                            (zzCb3 : () -> Dynamic)();
                        } else {
                            var996 = cd4._getCdObject(54525952);
                            if (var996 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var996.cb = null;
                        }
                    }
                }
                cd5 = this.cd;
                var1022 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var1025 = cd5._getCdObject(218103808);
                if (var1025 == null || !(var1022 < var1025.frames) || !false) {
                    if (var1022 <= 0.0) {
                        if (var1025 != null) {
                            cd5.cdList.remove(var1025);
                            var1025.frames = 0.0;
                            var1025.cb = null;
                            cd5.fastCheck.remove(var1025.k);
                        }
                    } else {
                        cd5.fastCheck.set(218103808, true);
                        if (var1025 != null) {
                            var1025.frames = var1022;
                        } else {
                            cd5.cdList.push(new CdInst(218103808, var1022));
                        }
                    }
                    var zzCb4: (Void -> Dynamic) = null;
                    if (zzCb4 != null) {
                        if (var1022 <= 0.0) {
                            (zzCb4 : () -> Dynamic)();
                        } else {
                            var1046 = cd5._getCdObject(218103808);
                            if (var1046 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var1046.cb = null;
                        }
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                parent7 = controller11.parent;
                if (!parent7.padIsDown(parent7.get_bindings().padA[12]) && !parent7.padIsDown(parent7.get_bindings().padB[12]) && !parent7.padIsDown(parent7.get_bindings().padC[12])) {
                    var1103 = parent7.get_bindings().primary[12];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1103 >= 0) {
                        var1113 = hxd.Key.isDown(var1103);
                    } else {
                        var1113 = false;
                    }
                    if (!var1113) {
                        var1117 = parent7.get_bindings().secondary[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1117 >= 0) {
                            var1127 = hxd.Key.isDown(var1117);
                        } else {
                            var1127 = false;
                        }
                    } else {
                        var1127 = true;
                    }
                    if (!var1127) {
                        var1131 = parent7.get_bindings().third[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1131 >= 0) {
                            var1141 = hxd.Key.isDown(var1131);
                        } else {
                            var1141 = false;
                        }
                        var1142 = var1141;
                    } else {
                        var1142 = true;
                    }
                } else {
                    var1142 = true;
                }
                var1162 = var1142 || parent7.padIsDown(parent7.defaultInputsForDir(12)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(12)[1]);
            } else {
                var1162 = false;
            }
            if (!var1162) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent8 = controller2.parent;
                    if (!parent8.padIsDown(parent8.get_bindings().padA[10]) && !parent8.padIsDown(parent8.get_bindings().padB[10]) && !parent8.padIsDown(parent8.get_bindings().padC[10])) {
                        var1204 = parent8.get_bindings().primary[10];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1204 >= 0) {
                            var1214 = hxd.Key.isDown(var1204);
                        } else {
                            var1214 = false;
                        }
                        if (!var1214) {
                            var1218 = parent8.get_bindings().secondary[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1218 >= 0) {
                                var1227 = hxd.Key.isDown(var1218);
                            } else {
                                var1227 = false;
                            }
                        } else {
                            var1227 = true;
                        }
                        if (!var1227) {
                            var1231 = parent8.get_bindings().third[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1231 >= 0) {
                                var67 = hxd.Key.isDown(var1231);
                            } else {
                                var67 = false;
                            }
                            var1241 = var67;
                        } else {
                            var1241 = true;
                        }
                    } else {
                        var1241 = true;
                    }
                    var1261 = var1241 || parent8.padIsDown(parent8.defaultInputsForDir(10)[0]) || parent8.padIsDown(parent8.defaultInputsForDir(10)[1]);
                } else {
                    var1261 = false;
                }
                var1264 = !var1261;
            } else {
                var1264 = false;
            }
            if (var1264) {
                cd6 = this.cd;
                for (var1271 in cd6.cdList) {
                    if (var1271.k == 218103808) {
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var1271);
                        var1271.frames = 0.0;
                        var1271.cb = null;
                        k2 = var1271.k;
                        cd6.fastCheck.remove(var1271.k);
                        break;
                    }
                }
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                parent9 = controller12.parent;
                if (!parent9.padIsDown(parent9.get_bindings().padA[27]) && !parent9.padIsDown(parent9.get_bindings().padB[27]) && !parent9.padIsDown(parent9.get_bindings().padC[27])) {
                    var1323 = parent9.get_bindings().primary[27];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1323 >= 0) {
                        var1333 = hxd.Key.isDown(var1323);
                    } else {
                        var1333 = false;
                    }
                    if (!var1333) {
                        var1337 = parent9.get_bindings().secondary[27];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1337 >= 0) {
                            var1347 = hxd.Key.isDown(var1337);
                        } else {
                            var1347 = false;
                        }
                    } else {
                        var1347 = true;
                    }
                    if (!var1347) {
                        var1351 = parent9.get_bindings().third[27];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1351 >= 0) {
                            var69 = hxd.Key.isDown(var1351);
                        } else {
                            var69 = false;
                        }
                        var1361 = var69;
                    } else {
                        var1361 = true;
                    }
                } else {
                    var1361 = true;
                }
            } else {
                var1361 = false;
            }
            if (!var1361) {
                controller3 = this.controller;
                var1369 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks = controller3.getCameraSticks(true);
                rightDeadZone2 = controller3.rightDeadZone;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent10 = controller3.parent;
                    var1390 = parent10.get_bindings().primary[31];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1390 >= 0) {
                        var1399 = hxd.Key.isDown(var1390);
                    } else {
                        var1399 = false;
                    }
                    if (!var1399) {
                        var1403 = parent10.get_bindings().secondary[31];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1403 >= 0) {
                            var1412 = hxd.Key.isDown(var1403);
                        } else {
                            var1412 = false;
                        }
                    } else {
                        var1412 = true;
                    }
                    if (!var1412) {
                        var1416 = parent10.get_bindings().third[31];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1416 >= 0) {
                            var76 = hxd.Key.isDown(var1416);
                        } else {
                            var76 = false;
                        }
                    } else {
                        var76 = true;
                    }
                    if (!(!var76 && !parent10.padIsDown(parent10.get_bindings().padA[31]) && !parent10.padIsDown(parent10.get_bindings().padB[31])) || parent10.padIsDown(parent10.get_bindings().padC[31])) {
                        var1387 = -1.0 * var1369;
                    } else {
                        parent2 = controller3.parent;
                        var1456 = parent2.get_bindings().primary[29];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1456 >= 0) {
                            var1466 = hxd.Key.isDown(var1456);
                        } else {
                            var1466 = false;
                        }
                        if (!var1466) {
                            var1470 = parent2.get_bindings().secondary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1470 >= 0) {
                                var77 = hxd.Key.isDown(var1470);
                            } else {
                                var77 = false;
                            }
                        } else {
                            var77 = true;
                        }
                        if (!var77) {
                            var1482 = parent2.get_bindings().third[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1482 >= 0) {
                                var79 = hxd.Key.isDown(var1482);
                            } else {
                                var79 = false;
                            }
                        } else {
                            var79 = true;
                        }
                        if (!(!var79 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                            var1387 = 1.0 * var1369;
                        } else {
                            if (controller3.parent.gc == null) {
                                var1387 = 0.0;
                            } else {
                                var1520 = 0.0;
                                for (var1524 in cameraSticks) {
                                    parent11 = controller3.parent;
                                    parentGc = controller3.parent.gc;
                                    if (rightDeadZone2 == null) {
                                        var1531 = -1.0;
                                    } else {
                                        var1532 = cast(rightDeadZone2, Float);
                                        var1531 = (var1532 < 0.0 ? 0.0 : (var1532 > 1.0 ? 1.0 : var1532));
                                    }
                                    if (parentGc.device != null) {
                                        var1537 = GamePad.MAPPING[var1524];
                                        if (var1537 > -1 && var1537 < parentGc.device.values.length) {
                                            device2 = parentGc.device;
                                            var1546 = parentGc.device.values[var1537];
                                        } else {
                                            var1546 = 0.0;
                                        }
                                        if (var1531 < 0.0) {
                                            var1551 = parentGc.deadZone;
                                        } else {
                                            var1551 = var1531;
                                        }
                                        var1552 = (-var1551 < var1546 && var1546 < var1551 ? 0.0 : var1546);
                                    } else {
                                        var1552 = 0.0;
                                    }
                                    var1520 += var1552;
                                }
                                var1387 = var1520 * var1369;
                            }
                        }
                    }
                } else {
                    var1387 = 0.0;
                }
                var1558 = var1387 < 0.0;
            } else {
                var1558 = true;
            }
            if (var1558) {
                weapon2 = this.weapon;
                if (weapon2.scrollableMask == null) {
                    var1559 = false;
                } else {
                    var1559 = weapon2.scrollableContentHeight > weapon2.scrollableMask.height;
                }
                if (var1559) {
                    scrollableContent2 = weapon2.scrollableContent;
                    var1570 = scrollableContent2.y - Std.int(weapon2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var1570;
                    scrollableContentY = weapon2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        scrollableContent3 = weapon2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    var1581 = weapon2.scrollableContent.y + weapon2.scrollableContentHeight;
                    if (var1581 < weapon2.scrollableMask.height) {
                        scrollableContent4 = weapon2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = weapon2.scrollableMask.height - weapon2.scrollableContentHeight;
                    }
                }
                skill2 = this.skill;
                if (skill2.scrollableMask == null) {
                    var1594 = false;
                } else {
                    var1594 = skill2.scrollableContentHeight > skill2.scrollableMask.height;
                }
                if (var1594) {
                    scrollableContent5 = skill2.scrollableContent;
                    var1606 = scrollableContent5.y - Std.int(skill2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var1606;
                    scrollableContentY2 = skill2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        scrollableContent6 = skill2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    var1617 = skill2.scrollableContent.y + skill2.scrollableContentHeight;
                    if (var1617 < skill2.scrollableMask.height) {
                        scrollableContent7 = skill2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = skill2.scrollableMask.height - skill2.scrollableContentHeight;
                    }
                }
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            if (!controller13.manualLock && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                parent12 = controller13.parent;
                if (!parent12.padIsDown(parent12.get_bindings().padA[26]) && !parent12.padIsDown(parent12.get_bindings().padB[26]) && !parent12.padIsDown(parent12.get_bindings().padC[26])) {
                    var1669 = parent12.get_bindings().primary[26];
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1669 >= 0) {
                        var1679 = hxd.Key.isDown(var1669);
                    } else {
                        var1679 = false;
                    }
                    if (!var1679) {
                        var1683 = parent12.get_bindings().secondary[26];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1683 >= 0) {
                            var1693 = hxd.Key.isDown(var1683);
                        } else {
                            var1693 = false;
                        }
                    } else {
                        var1693 = true;
                    }
                    if (!var1693) {
                        var1697 = parent12.get_bindings().third[26];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1697 >= 0) {
                            var1707 = hxd.Key.isDown(var1697);
                        } else {
                            var1707 = false;
                        }
                        var1708 = var1707;
                    } else {
                        var1708 = true;
                    }
                } else {
                    var1708 = true;
                }
            } else {
                var1708 = false;
            }
            if (!var1708) {
                controller4 = this.controller;
                var1716 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller4.getCameraSticks(true);
                rightDeadZone3 = controller4.rightDeadZone;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    parent13 = controller4.parent;
                    var1740 = parent13.get_bindings().primary[31];
                    if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1740 >= 0) {
                        var1750 = hxd.Key.isDown(var1740);
                    } else {
                        var1750 = false;
                    }
                    if (!var1750) {
                        var1754 = parent13.get_bindings().secondary[31];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1754 >= 0) {
                            var1764 = hxd.Key.isDown(var1754);
                        } else {
                            var1764 = false;
                        }
                    } else {
                        var1764 = true;
                    }
                    if (!var1764) {
                        var1768 = parent13.get_bindings().third[31];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1768 >= 0) {
                            var1778 = hxd.Key.isDown(var1768);
                        } else {
                            var1778 = false;
                        }
                    } else {
                        var1778 = true;
                    }
                    if (!(!var1778 && !parent13.padIsDown(parent13.get_bindings().padA[31]) && !parent13.padIsDown(parent13.get_bindings().padB[31])) || parent13.padIsDown(parent13.get_bindings().padC[31])) {
                        var1735 = -1.0 * var1716;
                    } else {
                        parent14 = controller4.parent;
                        var1810 = parent14.get_bindings().primary[29];
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1810 >= 0) {
                            var1820 = hxd.Key.isDown(var1810);
                        } else {
                            var1820 = false;
                        }
                        if (!var1820) {
                            var1824 = parent14.get_bindings().secondary[29];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1824 >= 0) {
                                var92 = hxd.Key.isDown(var1824);
                            } else {
                                var92 = false;
                            }
                        } else {
                            var92 = true;
                        }
                        if (!var92) {
                            var1837 = parent14.get_bindings().third[29];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1837 >= 0) {
                                var93 = hxd.Key.isDown(var1837);
                            } else {
                                var93 = false;
                            }
                        } else {
                            var93 = true;
                        }
                        if (!(!var93 && !parent14.padIsDown(parent14.get_bindings().padA[29]) && !parent14.padIsDown(parent14.get_bindings().padB[29])) || parent14.padIsDown(parent14.get_bindings().padC[29])) {
                            var1735 = 1.0 * var1716;
                        } else {
                            if (controller4.parent.gc == null) {
                                var1735 = 0.0;
                            } else {
                                var1877 = 0.0;
                                for (var1881 in cameraSticks2) {
                                    parent15 = controller4.parent;
                                    parentGc2 = controller4.parent.gc;
                                    if (rightDeadZone3 == null) {
                                        var1888 = -1.0;
                                    } else {
                                        var1889 = cast(rightDeadZone3, Float);
                                        var1888 = (var1889 < 0.0 ? 0.0 : (var1889 > 1.0 ? 1.0 : var1889));
                                    }
                                    if (parentGc2.device != null) {
                                        var1897 = GamePad.MAPPING[var1881];
                                        if (var1897 > -1 && var1897 < parentGc2.device.values.length) {
                                            device3 = parentGc2.device;
                                            var1907 = parentGc2.device.values[var1897];
                                        } else {
                                            var1907 = 0.0;
                                        }
                                        if (var1888 < 0.0) {
                                            var1912 = parentGc2.deadZone;
                                        } else {
                                            var1912 = var1888;
                                        }
                                        var1915 = (-var1912 < var1907 && var1907 < var1912 ? 0.0 : var1907);
                                    } else {
                                        var1915 = 0.0;
                                    }
                                    var1877 += var1915;
                                }
                                var1735 = var1877 * var1716;
                            }
                        }
                    }
                } else {
                    var1735 = 0.0;
                }
                var1921 = var1735 > 0.0;
            } else {
                var1921 = true;
            }
            if (var1921) {
                weapon3 = this.weapon;
                if (weapon3.scrollableMask == null) {
                    var1924 = false;
                } else {
                    var1924 = weapon3.scrollableContentHeight > weapon3.scrollableMask.height;
                }
                if (var1924) {
                    scrollableContent8 = weapon3.scrollableContent;
                    var1936 = scrollableContent8.y + Std.int(weapon3.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var1936;
                    scrollableContentY3 = weapon3.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        scrollableContent9 = weapon3.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    var1947 = weapon3.scrollableContent.y + weapon3.scrollableContentHeight;
                    if (var1947 < weapon3.scrollableMask.height) {
                        scrollableContent10 = weapon3.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = weapon3.scrollableMask.height - weapon3.scrollableContentHeight;
                    }
                }
                skill3 = this.skill;
                if (skill3.scrollableMask == null) {
                    var1960 = false;
                } else {
                    var1960 = skill3.scrollableContentHeight > skill3.scrollableMask.height;
                }
                if (var1960) {
                    scrollableContent11 = skill3.scrollableContent;
                    var1972 = scrollableContent11.y + Std.int(skill3.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var1972;
                    scrollableContentY4 = skill3.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        scrollableContent12 = skill3.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    var1983 = skill3.scrollableContent.y + skill3.scrollableContentHeight;
                    if (var1983 < skill3.scrollableMask.height) {
                        scrollableContent13 = skill3.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = skill3.scrollableMask.height - skill3.scrollableContentHeight;
                    }
                }
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var var1999: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller14.getCameraSticks(true);
            var rightDeadZone4: Null<Float> = controller14.rightDeadZone;
            if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                parent16 = controller14.parent;
                var2023 = parent16.get_bindings().primary[31];
                if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var2023 >= 0) {
                    var2033 = hxd.Key.isDown(var2023);
                } else {
                    var2033 = false;
                }
                if (!var2033) {
                    var2037 = parent16.get_bindings().secondary[31];
                    if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var2037 >= 0) {
                        var2047 = hxd.Key.isDown(var2037);
                    } else {
                        var2047 = false;
                    }
                } else {
                    var2047 = true;
                }
                if (!var2047) {
                    var2051 = parent16.get_bindings().third[31];
                    if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var2051 >= 0) {
                        var2061 = hxd.Key.isDown(var2051);
                    } else {
                        var2061 = false;
                    }
                } else {
                    var2061 = true;
                }
                if (!(!var2061 && !parent16.padIsDown(parent16.get_bindings().padA[31]) && !parent16.padIsDown(parent16.get_bindings().padB[31])) || parent16.padIsDown(parent16.get_bindings().padC[31])) {
                    var2018 = -1.0 * var1999;
                } else {
                    parent17 = controller14.parent;
                    var2093 = parent17.get_bindings().primary[29];
                    if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var2093 >= 0) {
                        var2103 = hxd.Key.isDown(var2093);
                    } else {
                        var2103 = false;
                    }
                    if (!var2103) {
                        var2107 = parent17.get_bindings().secondary[29];
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var2107 >= 0) {
                            var2117 = hxd.Key.isDown(var2107);
                        } else {
                            var2117 = false;
                        }
                    } else {
                        var2117 = true;
                    }
                    if (!var2117) {
                        var2121 = parent17.get_bindings().third[29];
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var2121 >= 0) {
                            var95 = hxd.Key.isDown(var2121);
                        } else {
                            var95 = false;
                        }
                    } else {
                        var95 = true;
                    }
                    if (!(!var95 && !parent17.padIsDown(parent17.get_bindings().padA[29]) && !parent17.padIsDown(parent17.get_bindings().padB[29])) || parent17.padIsDown(parent17.get_bindings().padC[29])) {
                        var2018 = 1.0 * var1999;
                    } else {
                        if (controller14.parent.gc == null) {
                            var2018 = 0.0;
                        } else {
                            var2161 = 0.0;
                            for (var2165 in cameraSticks3) {
                                parent18 = controller14.parent;
                                parentGc3 = controller14.parent.gc;
                                if (rightDeadZone4 == null) {
                                    var2172 = -1.0;
                                } else {
                                    var2173 = cast(rightDeadZone4, Float);
                                    var2172 = (var2173 < 0.0 ? 0.0 : (var2173 > 1.0 ? 1.0 : var2173));
                                }
                                if (parentGc3.device != null) {
                                    var2181 = GamePad.MAPPING[var2165];
                                    if (var2181 > -1 && var2181 < parentGc3.device.values.length) {
                                        device4 = parentGc3.device;
                                        var2192 = parentGc3.device.values[var2181];
                                    } else {
                                        var2192 = 0.0;
                                    }
                                    if (var2172 < 0.0) {
                                        var2197 = parentGc3.deadZone;
                                    } else {
                                        var2197 = var2172;
                                    }
                                    var2200 = (-var2197 < var2192 && var2192 < var2197 ? 0.0 : var2192);
                                } else {
                                    var2200 = 0.0;
                                }
                                var2161 += var2200;
                            }
                            var2018 = var2161 * var1999;
                        }
                    }
                }
            } else {
                var2018 = 0.0;
            }
            this.lastDy = var2018;
            var controller5: tool.Controller.ControllerAccess = this.controller;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                parent19 = controller5.parent;
                if (!parent19.padIsPressed(parent19.get_bindings().padA[14]) && !parent19.padIsPressed(parent19.get_bindings().padB[14]) && !parent19.padIsPressed(parent19.get_bindings().padC[14])) {
                    var2245 = parent19.get_bindings().primary[14];
                    if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var2245 >= 0) {
                        var2255 = hxd.Key.isPressed(var2245);
                    } else {
                        var2255 = false;
                    }
                    if (!var2255) {
                        var2259 = parent19.get_bindings().secondary[14];
                        if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var2259 >= 0) {
                            var2269 = hxd.Key.isPressed(var2259);
                        } else {
                            var2269 = false;
                        }
                    } else {
                        var2269 = true;
                    }
                    if (!var2269) {
                        var2273 = parent19.get_bindings().third[14];
                        if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var2273 >= 0) {
                            var2283 = hxd.Key.isPressed(var2273);
                        } else {
                            var2283 = false;
                        }
                        var2284 = var2283;
                    } else {
                        var2284 = true;
                    }
                } else {
                    var2284 = true;
                }
            } else {
                var2284 = false;
            }
            if (var2284) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
                this.options[this.curOptionId].cb();
            } else {
                if (!this.shouldClose) {
                    controller6 = this.controller;
                    if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                        parent20 = controller6.parent;
                        if (!parent20.padIsPressed(parent20.get_bindings().padA[16]) && !parent20.padIsPressed(parent20.get_bindings().padB[16]) && !parent20.padIsPressed(parent20.get_bindings().padC[16])) {
                            var2345 = parent20.get_bindings().primary[16];
                            if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var2345 >= 0) {
                                var2355 = hxd.Key.isPressed(var2345);
                            } else {
                                var2355 = false;
                            }
                            if (!var2355) {
                                var2359 = parent20.get_bindings().secondary[16];
                                if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var2359 >= 0) {
                                    var2369 = hxd.Key.isPressed(var2359);
                                } else {
                                    var2369 = false;
                                }
                            } else {
                                var2369 = true;
                            }
                            if (!var2369) {
                                var2373 = parent20.get_bindings().third[16];
                                if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var2373 >= 0) {
                                    var2383 = hxd.Key.isPressed(var2373);
                                } else {
                                    var2383 = false;
                                }
                                var2384 = var2383;
                            } else {
                                var2384 = true;
                            }
                        } else {
                            var2384 = true;
                        }
                    } else {
                        var2384 = false;
                    }
                } else {
                    var2384 = true;
                }
                if (!var2384) {
                    controller15 = this.controller;
                    if (!controller15.manualLock && !controller15.parent.isLocked && (controller15.parent.exclusiveId == null || controller15.parent.exclusiveId == controller15.id) && !(Sys.time() < controller15.parent.suspendTimer)) {
                        parent21 = controller15.parent;
                        if (!parent21.padIsPressed(parent21.get_bindings().padA[8]) && !parent21.padIsPressed(parent21.get_bindings().padB[8]) && !parent21.padIsPressed(parent21.get_bindings().padC[8])) {
                            var2430 = parent21.get_bindings().primary[8];
                            if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2430 >= 0) {
                                var2440 = hxd.Key.isPressed(var2430);
                            } else {
                                var2440 = false;
                            }
                            if (!var2440) {
                                var2444 = parent21.get_bindings().secondary[8];
                                if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2444 >= 0) {
                                    var2454 = hxd.Key.isPressed(var2444);
                                } else {
                                    var2454 = false;
                                }
                            } else {
                                var2454 = true;
                            }
                            if (!var2454) {
                                var2458 = parent21.get_bindings().third[8];
                                if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2458 >= 0) {
                                    var2468 = hxd.Key.isPressed(var2458);
                                } else {
                                    var2468 = false;
                                }
                                var2469 = var2468;
                            } else {
                                var2469 = true;
                            }
                        } else {
                            var2469 = true;
                        }
                    } else {
                        var2469 = false;
                    }
                } else {
                    var2469 = true;
                }
                if (var2469) {
                    Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                    tw2 = this.tw;
                    var99 = () -> this.root.alpha;
                    if (var99 == null) {
                        var2483 = null;
                    } else {
                        var2483 = () -> cast(var99(), Float);
                    }
                    var100 = (var1) -> this.root.alpha = cast(var1, Float);
                    var101 = var100;
                    tw2.create_(var2483, var101, cast 1, 0.0, null, 100.0).onEnd = () -> this.destroyed = true;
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
