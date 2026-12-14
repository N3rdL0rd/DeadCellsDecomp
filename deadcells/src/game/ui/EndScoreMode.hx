// This file has been completely decompiled.
package ui;

import achievements.EAchievement;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Cinematic;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
class EndScoreMode extends Process {
    public var fb: FlowBox;
    public var titleText: Text;
    public var subTitleText: Text;
    public var subTitleText2: Text;
    public var steps: Array<{ var flow: h2d.Flow; var v: Text; }>;
    public var stepBonus: { var flow: h2d.Flow; var v: Text; };
    public var stepChrono: { var flow: h2d.Flow; var v: Text; };
    public var stepTotal: { var flow: h2d.Flow; var v: Text; };
    public var spaceLine: Array<HSprite>;
    public var sendText: Text;
    public var wid: Int;
    public var cm: Cinematic;
    public var totalScore: Int;
    public var scoreState: Int;
    public var controller: tool.Controller.ControllerAccess;
    public var saveScoreSuccess: Null<Bool>;

    public function new() {
        var userUserStats: UserStats;
        var daysLeft: Null<Int>;
        super(Main.ME);
        SpriteLib.TMOD = 1.0;
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.cm = new Cinematic(30);
        this.controller = Boot.ME.controller.createAccess("endScoreMode", true);
        pr.Game.ME.log.clearAll();
        pr.Game.ME.modalPause();
        if (!pr.Game.ME.scoring.isFail && pr.Game.ME.hero.life > 0) {
            pr.Game.ME.hud.hideRightAndPerks(null);
            pr.Game.ME.hud.hideScore(null);
        } else {
            pr.Game.ME.hud.hide(null);
        }
        this.steps = ([] : Array<{ var flow: h2d.Flow; var v: Text; }>);
        this.spaceLine = ([] : Array<HSprite>);
        this.totalScore = 0;
        this.setControlLabel(true);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(this.root, cast 0, cast 10);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.titleText = Assets.makeMedievalText(null, null, this.fb, null);
        this.titleText.set_textAlign(h2d.Align.MultilineCenter);
        this.titleText.set_text(GetText.inlineL113(Lang.t, "Défi Quotidien", null).toUpperCase());
        this.addSpacerLine();
        this.subTitleText = Assets.makeText(null, null, true, this.fb);
        this.subTitleText.set_textAlign(h2d.Align.MultilineCenter);
        this.subTitleText2 = Assets.makeText(null, null, true, this.fb);
        this.subTitleText2.set_textAlign(h2d.Align.MultilineCenter);
        this.subTitleText2.set_visible(false);
        this.scoreState = 0;
        if (pr.Game.ME.hero.life <= 0) {
            this.scoreState = this.scoreState | 8;
            if (pr.Game.ME.scoring.isBossBattle) {
                this.scoreState = this.scoreState | 64;
            }
            this.subTitleText.set_text(GetText.inlineL113(Lang.t, "Vous êtes mort, dommage !", null));
        } else {
            if (pr.Game.ME.scoring.isFail) {
                this.scoreState = this.scoreState | 4;
                this.subTitleText.set_text(GetText.inlineL113(Lang.t, "Plus de temps, dommage !", null));
            } else {
                Achievements.setAchievement(EAchievement.FEAT_COMPLETE_1_DAILYRUN);
                if ((pr.Game.ME.user.userStats.lastDailyRunWon == null || pr.Game.ME.user.userStats.lastDailyRunWon < Main.ME.dailyParam.date) && pr.Game.ME.user.howManyDaysBeforeDailyRun() != null) {
                    pr.Game.ME.user.userStats.lastDailyRunWon = Main.ME.dailyParam.date;
                    userUserStats = pr.Game.ME.user.userStats;
                    userUserStats.dailyRunWon++;
                }
                Main.ME.writeSave();
                this.scoreState = this.scoreState | 1;
                this.subTitleText.set_text(GetText.inlineL113(Lang.t, "Félicitations, vous avez terminé la partie quotidienne !", null));
                daysLeft = pr.Game.ME.user.howManyDaysBeforeDailyRun();
                if (daysLeft != null) {
                    this.subTitleText2.set_visible(true);
                    if (daysLeft == 1) {
                        this.subTitleText2.set_text(GetText.inlineL113(Lang.t, "Prochaine récompense dans ::num:: victoire quotidienne", { _num: daysLeft }));
                    } else {
                        this.subTitleText2.set_text(GetText.inlineL113(Lang.t, "Prochaine récompense dans ::num:: victoires quotidiennes", { _num: daysLeft }));
                    }
                }
                this.stepBonus = this.addStep(GetText.inlineL113(Lang.t, "Bonus de victoire contre le Boss :", null), Lang.t.untranslated(Std.int(cast 250)));
                pr.Game.ME.scoring.exploScore.addValue(Std.int(cast 250));
            }
        }
        this.stepChrono = this.addStep(GetText.inlineL113(Lang.t, "Temps Restant :", null), Lang.ftime(pr.Game.ME.scoring.getTimeLeftS(), true, null));
        this.stepTotal = this.addStep(GetText.inlineL113(Lang.t, "Score Total :", null), Lang.t.untranslated(0), true);
        this.addSpacerLine();
        this.sendText = Assets.makeText(GetText.inlineL113(Lang.t, "Connexion au serveur...", null), 1820644, true, this.fb);
        this.sendText.alpha = 0.0;
        this.stepTotal.flow.alpha = 0.0;
        if (this.stepBonus != null) {
            this.stepBonus.flow.alpha = 0.0;
        }
        this.stepChrono.flow.alpha = 0.0;
        this.saveScore();
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var var12: Int;
        var arg0Fb: FlowBox = this.fb;
        var y2: Float = arg0Fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var12 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var12 = hxd.Window.getInstance().get_height();
        }
        arg0Fb.posChanged = true;
        arg0Fb.y = y2 - var12;
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var var22: Int;
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fb.y;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
        };
        var6 = var5;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var22 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var22 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = arg0Tw.create_(var4, var6, null, fbY + var22, null, 300.0);
        _tween.end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(__anon_36832, 0, "");
        this.cm.__add(__anon_36833, 1000, null);
        if (this.stepBonus != null) {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.stepBonus.flow.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.stepBonus.flow.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, 300.0);
        _tween.end(() -> this.cm.signal(null));
    }, 0, null);
            this.cm.__add(__anon_36838, 0, "");
            this.cm.__add(__anon_36839, 300, null);
        }
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.stepChrono.flow.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.stepChrono.flow.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, 300.0);
        _tween.end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(__anon_36844, 0, "");
        this.cm.__add(__anon_36845, 300, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.stepTotal.flow.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.stepTotal.flow.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, 300.0);
        _tween.end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(__anon_36850, 0, "");
        this.cm.__add(__anon_36851, 300, null);
        this.cm.__add(() -> this.growTotalScore(pr.Game.ME.scoring.exploScore.get()), 0, null);
        this.cm.__add(__anon_36853, 0, "growScore");
        this.cm.__add(__anon_36854, 300, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.sendText.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.sendText.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, 200.0);
        _tween.end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(__anon_36859, 0, "");
        this.cm.__add(() -> this.onResize(), 0, null);
        this.onResize();
    }

    public function setControlLabel(fail: Bool): Void {
        var var19: String;
        if (fail) {
            var19 = GetText.inlineL113(Lang.t, "Réessayer l'envoi", null);
        } else {
            var19 = GetText.inlineL113(Lang.t, "Recommencer", null);
        }
        var var27: String = GetText.inlineL113(Lang.t, "Menu principal", null);
        var var9: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var9[0] = cast { acts: [14], label: var19, cond: null };
        var9[1] = cast { acts: [16], label: var27, cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var9));
    }

    public function saveScore(): Void {
        if (tool.ServerApi.canSaveScore() && !pr.Game.ME.scoring.startedWithAssistMode) {
            this.controller.manualLock = true;
            this.saveScoreSuccess = null;
            this.fControlLabel.alpha = 0.0;
            tool.ServerApi.saveScore(Main.ME.dailyParam, pr.Game.ME.scoring.exploScore.get(), pr.Game.ME.scoring.exploScore.bug, Math.round(pr.Game.ME.data.gameTimeS), this.scoreState, function(r: tool.Result) {
        var var15: (Void -> Float);
        var var17: ((Float) -> Void);
        var _tween: Tween;
        var var48: (Void -> Float);
        var var50: ((Float) -> Void);
        var var62: (Void -> Float);
        var var64: ((Float) -> Void);
        switch (r) {
            case Error(s):
                this.saveScoreSuccess = false;
                this.sendText.set_text(GetText.inlineL113(Lang.t, "Échec de l'envoi du score : ::reason::", { _reason: s }));
                this.sendText.set_textColor(15081242);
                var arg0Tw: Tweenie = this.tw;
                var var14: (Void -> Dynamic) = () -> this.sendText.alpha;
                if (var14 == null) {
                    var15 = null;
                } else {
                    var15 = () -> cast(var14(), Float);
                }
                var var16: ((Dynamic) -> Void) = (_setV) -> this.sendText.alpha = cast(_setV, Float);
                var17 = var16;
                _tween = Tweenie.inlineL357(arg0Tw, var15, var17, cast 0, 1.0, 200.0);
            case Data(enumParam73):
                var sr: { var newRank: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var oldRank: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var saved: Bool; var valid: Bool; } = enumParam73;
                this.saveScoreSuccess = true;
                this.sendText.set_text(GetText.inlineL113(Lang.t, "Score envoyé avec succés !", null));
                this.sendText.set_textColor(1632035);
                this.setControlLabel(false);
                var arg0Tw2: Tweenie = this.tw;
                var var47: (Void -> Dynamic) = () -> this.sendText.alpha;
                if (var47 == null) {
                    var48 = null;
                } else {
                    var48 = () -> cast(var47(), Float);
                }
                var var49: ((Dynamic) -> Void) = (_setV) -> this.sendText.alpha = cast(_setV, Float);
                var50 = var49;
                _tween = Tweenie.inlineL357(arg0Tw2, var48, var50, cast 0, 1.0, 200.0);
                this.showRank(sr);
        }
        this.onResize();
        this.controller.manualLock = false;
        var arg0Tw3: Tweenie = this.tw;
        var var61: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var61 == null) {
            var62 = null;
        } else {
            var62 = () -> cast(var61(), Float);
        }
        var var63: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var64 = var63;
        _tween = Tweenie.inlineL357(arg0Tw3, var62, var64, null, 1.0, 200.0);
    });
            return;
        }
        this.sendText.set_text("");
        this.saveScoreSuccess = true;
        this.setControlLabel(false);
    }

    public function growTotalScore(scoreAdded: Int): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var nt: Int = this.totalScore + scoreAdded;
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.totalScore;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.totalScore = cast(_setV, Int);
        var9 = var8;
        var _tween: Tween = Tweenie.inlineL357(tw2, var7, var9, null, nt, 200.0);
        var t: Tween = _tween;
        _tween.onUpdate = () -> this.stepTotal.v.set_text(Lang.t.untranslated(this.totalScore));
        _tween.end(() -> this.cm.signal("growScore"));
    }

    public function addStep(desc: String, v: String, textBig: Bool = false): { var flow: h2d.Flow; var v: Text; } {
        var var9: Null<Int>;
        var var24: Null<Int>;
        var flowStep: h2d.Flow = new h2d.Flow(this.fb);
        if (textBig) {
            var9 = 16777215;
        } else {
            var9 = Text.COLORS.get("ST");
        }
        var t1: Text = Assets.makeText(desc, var9, textBig, flowStep);
        if (textBig) {
            var24 = 16777215;
        } else {
            var24 = Text.COLORS.get("ST");
        }
        var t2: Text = Assets.makeText(v, var24, textBig, flowStep);
        flowStep.getProperties(t1).horizontalAlign = h2d.FlowAlign.Left;
        flowStep.getProperties(t2).horizontalAlign = h2d.FlowAlign.Right;
        flowStep.onBeforeReflow = () -> {
        t1.onResize();
        t2.onResize();
        return;
    };
        var ss: { var flow: h2d.Flow; var v: Text; } = { flow: flowStep, v: t2 };
        this.steps.push(ss);
        return ss;
    }

    public function addSpacerLine(): Void {
        var var2: Null<Int> = 0;
        var var5: Null<Float> = cast 0;
        var var6: Null<Float> = cast 0;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0;
        }
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", var2, null);
        if (null != null) {
            null.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = cast(var5, Float);
        linePivot.centerFactorY = cast(var6, Float);
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (null != null) {
            line.smooth = null;
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line.alpha = cast(v02, Float);
        this.fb.addChild(line);
        this.spaceLine.push(line);
    }

    public function showRank(sr: { var newRank: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var oldRank: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var saved: Bool; var valid: Bool; }): Void {
        var rankText1: Text;
        var tw2: Tweenie;
        var var21: (Void -> Dynamic);
        var var22: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var _tween: Tween;
        var rankText11: Text;
        var tw3: Tweenie;
        var var83: (Void -> Dynamic);
        var var84: (Void -> Float);
        var var85: ((Dynamic) -> Void);
        var var86: ((Float) -> Void);
        if (sr.saved && sr.valid && sr.newRank != null) {
            var t1: String = null;
            var t2: String = null;
            if (sr.oldRank == null) {
                t2 = GetText.inlineL113(Lang.t, "Vous êtes monté au rang ::rng:: !", { _rng: sr.newRank.pos });
            } else {
                if (sr.newRank.pos < sr.oldRank.pos) {
                    t1 = GetText.inlineL113(Lang.t, "Vous avez battu votre record !", null);
                    t2 = GetText.inlineL113(Lang.t, "Vous êtes désormais au rang ::rng:: !", { _rng: sr.newRank.pos });
                } else {
                    if (sr.newRank.pos >= sr.oldRank.pos) {
                        if (sr.oldRank.score == sr.newRank.score) {
                            t1 = GetText.inlineL113(Lang.t, "Malheureusement, vous n'avez pas battu votre record du jour, qui est de ::pts:: points.", { _pts: sr.oldRank.score });
                        } else {
                            t1 = GetText.inlineL113(Lang.t, "Vous avez battu votre record, mais pas assez pour changer de rang.", null);
                        }
                        t2 = GetText.inlineL113(Lang.t, "Vous êtes toujours au rang ::rng::.", { _rng: sr.newRank.pos });
                    }
                }
            }
            if (t1 != null) {
                rankText1 = Assets.makeText(t1, null, false, this.fb);
                tw2 = this.tw;
                var21 = () -> rankText1.alpha;
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var23 = (_setV) -> rankText1.alpha = cast(_setV, Float);
                var24 = var23;
                _tween = Tweenie.inlineL357(tw2, var22, var24, cast 0, 1.0, 200.0);
            }
            if (t2 != null) {
                rankText11 = Assets.makeText(t2, null, true, this.fb);
                tw3 = this.tw;
                var83 = () -> rankText11.alpha;
                if (var83 == null) {
                    var84 = null;
                } else {
                    var84 = () -> cast(var83(), Float);
                }
                var85 = (_setV) -> rankText11.alpha = cast(_setV, Float);
                var86 = var85;
                _tween = Tweenie.inlineL357(tw3, var84, var86, cast 0, 1.0, 200.0);
            }
        }
    }

    public override function onResize(): Void {
        var var33: Int;
        var var60: Float;
        var pixelScale: Float;
        var var88: Text;
        var var113: Int;
        super.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var33 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var33 = hxd.Window.getInstance().get_width();
        }
        this.wid = Std.int(var33 * 0.6);
        this.fb.set_minWidth(this.fb.set_maxWidth(this.wid));
        this.titleText.onResize();
        var titleText2: Text = this.titleText;
        titleText2.maxWidthWanted = this.wid;
        titleText2.onResize();
        this.subTitleText.onResize();
        var subTitleText3: Text = this.subTitleText;
        subTitleText3.maxWidthWanted = this.wid;
        subTitleText3.onResize();
        this.subTitleText2.onResize();
        var subTitleText22: Text = this.subTitleText2;
        subTitleText22.maxWidthWanted = this.wid;
        subTitleText22.onResize();
        this.sendText.onResize();
        var sendText2: Text = this.sendText;
        sendText2.maxWidthWanted = this.wid;
        sendText2.onResize();
        for (sl in this.spaceLine) {
            var60 = this.wid - Std.int(this.get_pixelScale() * 6.0);
            sl.posChanged = true;
            sl.scaleX = var60;
            pixelScale = this.get_pixelScale();
            sl.posChanged = true;
            sl.scaleY = pixelScale;
        }
        for (s in this.steps) {
            s.flow.set_minWidth(s.flow.set_maxWidth(Std.int(this.wid * 0.75)));
            s.flow.reflow();
        }
        var var83: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.titleText).paddingBottom = var83;
        if (this.subTitleText2.visible) {
            var88 = this.subTitleText2;
        } else {
            var88 = this.subTitleText;
        }
        var var92: Int = Std.int(this.get_pixelScale() * 20.0);
        this.fb.getProperties(var88).paddingBottom = var92;
        var var98: Int = Std.int(this.get_pixelScale() * 20.0);
        this.fb.getProperties(this.stepTotal.flow).paddingBottom = var98;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var113 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var113 = hxd.Window.getInstance().get_width();
        }
        var var119: Float = var113 - this.fb.get_outerWidth() >> 1;
        var var126: Int = Std.int(this.fControlLabel.y - this.fb.get_outerHeight()) >> 1;
        fb2.posChanged = true;
        fb2.x = var119;
        fb2.posChanged = true;
        fb2.y = var126;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.cm.destroy();
        this.cm = null;
        this.controller.dispose();
        this.controller = null;
    }

    public override function update(): Void {
        var controller2: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var95: Int;
        var var103: Bool;
        var var107: Int;
        var var25: Bool;
        var var119: Int;
        var var27: Bool;
        var var129: Bool;
        var cd2: Cooldown;
        var var145: Float;
        var var39: CdInst;
        var var165: CdInst;
        var controller3: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var222: Int;
        var var232: Bool;
        var var236: Int;
        var var245: Bool;
        var var249: Int;
        var var45: Bool;
        var var259: Bool;
        var cd3: Cooldown;
        var var289: Float;
        var var292: CdInst;
        var var313: CdInst;
        super.update();
        if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
            this.cm.update(this.tmod);
            if (!this.controller.manualLock && !this.controller.parent.isLocked && (this.controller.parent.exclusiveId == null || this.controller.parent.exclusiveId == this.controller.id) && !(Sys.time() < this.controller.parent.suspendTimer) && !this.cd.fastCheck.exists(645922816)) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent2 = controller2.parent;
                    if (!parent2.padIsPressed(parent2.get_bindings().padA[16]) && !parent2.padIsPressed(parent2.get_bindings().padB[16]) && !parent2.padIsPressed(parent2.get_bindings().padC[16])) {
                        var95 = parent2.get_bindings().primary[16];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var95 >= 0) {
                            var103 = hxd.Key.isPressed(var95);
                        } else {
                            var103 = false;
                        }
                        if (!var103) {
                            var107 = parent2.get_bindings().secondary[16];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var107 >= 0) {
                                var25 = hxd.Key.isPressed(var107);
                            } else {
                                var25 = false;
                            }
                        } else {
                            var25 = true;
                        }
                        if (!var25) {
                            var119 = parent2.get_bindings().third[16];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var119 >= 0) {
                                var27 = hxd.Key.isPressed(var119);
                            } else {
                                var27 = false;
                            }
                            var129 = var27;
                        } else {
                            var129 = true;
                        }
                    } else {
                        var129 = true;
                    }
                } else {
                    var129 = false;
                }
                if (var129) {
                    if (this.cm.queues.length == 0) {
                        this.controller.manualLock = true;
                        this.destroyed = true;
                        Main.ME.transition(null, __anon_36877, true, null, null);
                    } else {
                        cd2 = this.cd;
                        var145 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                        var39 = cd2._getCdObject(645922816);
                        if (var39 == null || var145 >= var39.frames || !false) {
                            if (var145 <= 0.0) {
                                if (var39 != null) {
                                    cd2.cdList.remove(var39);
                                    var39.frames = 0.0;
                                    var39.cb = null;
                                    cd2.fastCheck.remove(var39.k);
                                }
                            } else {
                                cd2.fastCheck.set(645922816, true);
                                if (var39 != null) {
                                    var39.frames = var145;
                                } else {
                                    cd2.cdList.push(new CdInst(645922816, var145));
                                }
                            }
                            if (null != null) {
                                if (var145 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var165 = cd2._getCdObject(645922816);
                                    if (var165 == null) {
                                        throw 'cannot bind onComplete(${645922816}): cooldown ${645922816} isn\'t running';
                                    }
                                    var165.cb = null;
                                }
                            }
                        }
                        this.cm.skip();
                    }
                } else {
                    controller3 = this.controller;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        parent3 = controller3.parent;
                        if (!parent3.padIsPressed(parent3.get_bindings().padA[14]) && !parent3.padIsPressed(parent3.get_bindings().padB[14]) && !parent3.padIsPressed(parent3.get_bindings().padC[14])) {
                            var222 = parent3.get_bindings().primary[14];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var222 >= 0) {
                                var232 = hxd.Key.isPressed(var222);
                            } else {
                                var232 = false;
                            }
                            if (!var232) {
                                var236 = parent3.get_bindings().secondary[14];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var236 >= 0) {
                                    var245 = hxd.Key.isPressed(var236);
                                } else {
                                    var245 = false;
                                }
                            } else {
                                var245 = true;
                            }
                            if (!var245) {
                                var249 = parent3.get_bindings().third[14];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var249 >= 0) {
                                    var45 = hxd.Key.isPressed(var249);
                                } else {
                                    var45 = false;
                                }
                                var259 = var45;
                            } else {
                                var259 = true;
                            }
                        } else {
                            var259 = true;
                        }
                    } else {
                        var259 = false;
                    }
                    if (var259) {
                        if (this.cm.queues.length == 0) {
                            if (cast(this.saveScoreSuccess, Bool)) {
                                this.controller.manualLock = true;
                                this.destroyed = true;
                                Main.ME.writeSave();
                                Main.ME.launchGame(LaunchMode.NewScoringGame, null, null);
                            } else {
                                if (this.saveScoreSuccess == false) {
                                    this.saveScore();
                                }
                            }
                        } else {
                            cd3 = this.cd;
                            var289 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                            var292 = cd3._getCdObject(645922816);
                            if (var292 == null || var289 >= var292.frames || !false) {
                                if (var289 <= 0.0) {
                                    if (var292 != null) {
                                        cd3.cdList.remove(var292);
                                        var292.frames = 0.0;
                                        var292.cb = null;
                                        cd3.fastCheck.remove(var292.k);
                                    }
                                } else {
                                    cd3.fastCheck.set(645922816, true);
                                    if (var292 != null) {
                                        var292.frames = var289;
                                    } else {
                                        cd3.cdList.push(new CdInst(645922816, var289));
                                    }
                                }
                                if (null != null) {
                                    if (var289 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var313 = cd3._getCdObject(645922816);
                                        if (var313 == null) {
                                            throw 'cannot bind onComplete(${645922816}): cooldown ${645922816} isn\'t running';
                                        }
                                        var313.cb = null;
                                    }
                                }
                            }
                            this.cm.skip();
                        }
                    }
                }
            }
        } else {
            this.destroyed = true;
            return;
        }
    }

    public static function __anon_36832(): Void {
    }

    public static function __anon_36833(): Void {
    }

    public static function __anon_36838(): Void {
    }

    public static function __anon_36839(): Void {
    }

    public static function __anon_36844(): Void {
    }

    public static function __anon_36845(): Void {
    }

    public static function __anon_36850(): Void {
    }

    public static function __anon_36851(): Void {
    }

    public static function __anon_36853(): Void {
    }

    public static function __anon_36854(): Void {
    }

    public static function __anon_36859(): Void {
    }

    public static function __anon_36877(): Pkg_libs_Process {
        Main.ME.writeSave();
        return new TitleScreen(null);
    }
}
