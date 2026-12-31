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
        inline function setY(o: FlowBox, v: Float): Void {
            o.y = v;
        }
        super(Main.ME);
        SpriteLib.TMOD = 1.0;
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.cm = new Cinematic(30);
        this.controller = Boot.ME.controller.createAccess("endScoreMode", true);
        pr.Game.ME.log.clearAll();
        pr.Game.ME.modalPause();
        if (!(!pr.Game.ME.scoring.isFail && pr.Game.ME.hero.life > 0)) {
            pr.Game.ME.hud.hide(null);
        } else {
            pr.Game.ME.hud.hideRightAndPerks(null);
            pr.Game.ME.hud.hideScore(null);
        }
        this.steps = ([] : Array<{ var flow: h2d.Flow; var v: Text; }>);
        this.spaceLine = ([] : Array<HSprite>);
        this.totalScore = 0;
        this.setControlLabel(true);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(this.root, cast 0, cast 10);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.titleText = Assets.makeMedievalText(null, null, this.fb, null);
        this.titleText.set_textAlign(h2d.Text.Align.MultilineCenter);
        var titleText: Text = this.titleText;
        var caption: String;
        caption = GetText.inlineL113(Lang.t, "Défi Quotidien", null).toUpperCase();
        titleText.set_text(caption);
        this.addSpacerLine();
        this.subTitleText = Assets.makeText(null, null, true, this.fb);
        this.subTitleText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.subTitleText2 = Assets.makeText(null, null, true, this.fb);
        this.subTitleText2.set_textAlign(h2d.Text.Align.MultilineCenter);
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
                    pr.Game.ME.user.userStats.dailyRunWon++;
                }
                Main.ME.writeSave();
                this.scoreState = this.scoreState | 1;
                this.subTitleText.set_text(GetText.inlineL113(Lang.t, "Félicitations, vous avez terminé la partie quotidienne !", null));
                var daysLeft: Null<Int>;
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
        var fb: FlowBox = this.fb;
        setY(fb, fb.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())));
    }, 0, null);
        this.cm.__add(function() {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
        }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), null, 300.0);
        _tween.end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        }, 1000, null);
        if (this.stepBonus != null) {
            this.cm.__add(function() {
        (this.tw.create_(function(): Dynamic { return this.stepBonus.flow.alpha; }, function(_setV: Dynamic): Void { this.stepBonus.flow.alpha = cast(_setV, Float); }, null, 1.0, null, 300.0)).end(() -> this.cm.signal(null));
    }, 0, null);
            this.cm.__add(function(): Void {
            }, 0, "");
            this.cm.__add(function(): Void {
            }, 300, null);
        }
        this.cm.__add(function() {
        (this.tw.create_(function(): Dynamic { return this.stepChrono.flow.alpha; }, function(_setV: Dynamic): Void { this.stepChrono.flow.alpha = cast(_setV, Float); }, null, 1.0, null, 300.0)).end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        }, 300, null);
        this.cm.__add(function() {
        (this.tw.create_(function(): Dynamic { return this.stepTotal.flow.alpha; }, function(_setV: Dynamic): Void { this.stepTotal.flow.alpha = cast(_setV, Float); }, null, 1.0, null, 300.0)).end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        }, 300, null);
        this.cm.__add(() -> this.growTotalScore(pr.Game.ME.scoring.exploScore.get()), 0, null);
        this.cm.__add(function(): Void {
        }, 0, "growScore");
        this.cm.__add(function(): Void {
        }, 300, null);
        this.cm.__add(function() {
        (this.tw.create_(function(): Dynamic { return this.sendText.alpha; }, function(_setV: Dynamic): Void { this.sendText.alpha = cast(_setV, Float); }, null, 1.0, null, 200.0)).end(() -> this.cm.signal(null));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(() -> this.onResize(), 0, null);
        this.onResize();
    }

    public function setControlLabel(fail: Bool): Void {
        super.createControlLabel([cast { acts: [14], label: fail ? GetText.inlineL113(Lang.t, "Réessayer l'envoi", null) : GetText.inlineL113(Lang.t, "Recommencer", null), cond: (null : (Void -> Bool)) }, cast { acts: [16], label: GetText.inlineL113(Lang.t, "Menu principal", null), cond: (null : (Void -> Bool)) }]);
    }

    public function saveScore(): Void {
        if (!tool.ServerApi.canSaveScore() || pr.Game.ME.scoring.startedWithAssistMode) {
        this.sendText.set_text("");
        this.saveScoreSuccess = true;
        this.setControlLabel(false);
            return;
        }
        this.controller.manualLock = true;
        this.saveScoreSuccess = null;
        this.fControlLabel.alpha = 0.0;
        tool.ServerApi.saveScore(Main.ME.dailyParam, pr.Game.ME.scoring.exploScore.get(), pr.Game.ME.scoring.exploScore.bug, Math.round(pr.Game.ME.data.gameTimeS), this.scoreState, function(r: tool.Result) {
        var _tween: Tween;
        switch (r) {
        case Error(s):
            this.saveScoreSuccess = false;
            this.sendText.set_text(GetText.inlineL113(Lang.t, "Échec de l'envoi du score : ::reason::", { _reason: s }));
            this.sendText.set_textColor(15081242);
            _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.sendText.alpha; }, function(_setV: Dynamic): Void { this.sendText.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
        case Data(enumParam73):
            var sr: { var newRank: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var oldRank: { var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }; var saved: Bool; var valid: Bool; } = enumParam73;
            this.saveScoreSuccess = true;
            this.sendText.set_text(GetText.inlineL113(Lang.t, "Score envoyé avec succés !", null));
            this.sendText.set_textColor(1632035);
            this.setControlLabel(false);
            _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.sendText.alpha; }, function(_setV: Dynamic): Void { this.sendText.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
            this.showRank(sr);
        }
        this.onResize();
        this.controller.manualLock = false;
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 200.0);
    });
    }

    public function growTotalScore(scoreAdded: Int): Void {
        var nt: Int = this.totalScore + scoreAdded;
        var tween = this.tw.create_(function(): Dynamic { return this.totalScore; }, function(_setV: Dynamic): Void { this.totalScore = cast(_setV, Int); }, null, nt, null, 200);
        tween.onUpdate = function(): Void {
            this.stepTotal.v.set_text(Lang.t.untranslated(this.totalScore));
        };
        tween.end(() -> this.cm.signal("growScore"));
    }

    public function addStep(desc: String, v: String, textBig: Bool = false): { var flow: h2d.Flow; var v: Text; } {
        var flowStep: h2d.Flow = new h2d.Flow(this.fb);
        var color: Null<Int> = (textBig ? 16777215 : Text.COLORS.get("ST"));
        var t1: Text = Assets.makeText(desc, color, textBig, flowStep);
        var color2: Null<Int> = (textBig ? 16777215 : Text.COLORS.get("ST"));
        var t2: Text = Assets.makeText(v, color2, textBig, flowStep);
        flowStep.getProperties(t1).horizontalAlign = h2d.Flow.FlowAlign.Left;
        flowStep.getProperties(t2).horizontalAlign = h2d.Flow.FlowAlign.Right;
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = cast 0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", n);
        var zzParent: h2d.Object = null;
        if (zzParent != null) {
            zzParent.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = cast(centerFactorX, Float);
        linePivot.centerFactorY = cast(centerFactorY, Float);
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth: Null<Bool> = null;
        if (zzSmooth != null) {
            line.smooth = zzSmooth;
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
            var _tween: Tween;
            if (t1 != null) {
                var rankText1: Text;
                rankText1 = Assets.makeText(t1, null, false, this.fb);
                var tw2: Tweenie;
                tw2 = this.tw;

                _tween = Tweenie.inlineL357(tw2, function(): Dynamic { return rankText1.alpha; }, function(_setV: Dynamic): Void { rankText1.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
            }
            if (t2 != null) {
                var rankText11: Text;
                rankText11 = Assets.makeText(t2, null, true, this.fb);
                var tw3: Tweenie;
                tw3 = this.tw;

                _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return rankText11.alpha; }, function(_setV: Dynamic): Void { rankText11.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
            }
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        this.wid = Std.int(customStageWidth * 0.6);
        this.fb.set_minWidth(this.fb.set_maxWidth(this.wid));
        this.titleText.onResize();
        var titleText: Text = this.titleText;
        titleText.maxWidthWanted = this.wid;
        titleText.onResize();
        this.subTitleText.onResize();
        var subTitleText3: Text = this.subTitleText;
        subTitleText3.maxWidthWanted = this.wid;
        subTitleText3.onResize();
        this.subTitleText2.onResize();
        var subTitleText22: Text = this.subTitleText2;
        subTitleText22.maxWidthWanted = this.wid;
        subTitleText22.onResize();
        this.sendText.onResize();
        var sendText: Text = this.sendText;
        sendText.maxWidthWanted = this.wid;
        sendText.onResize();
        for (sl in this.spaceLine) {
            var scaleX: Float;
            scaleX = this.wid - Std.int(this.get_pixelScale() * 6.0);
            sl.scaleX = scaleX;
            var pixelScale: Float;
            pixelScale = this.get_pixelScale();
            sl.scaleY = pixelScale;
        }
        for (s in this.steps) {
            s.flow.set_minWidth(s.flow.set_maxWidth(Std.int(this.wid * 0.75)));
            s.flow.reflow();
        }
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.titleText).paddingBottom = paddingBottom;
        var subTitleText: Text = (this.subTitleText2.visible ? this.subTitleText2 : this.subTitleText);
        var paddingBottom2: Int = Std.int(this.get_pixelScale() * 20.0);
        this.fb.getProperties(subTitleText).paddingBottom = paddingBottom2;
        var paddingBottom3: Int = Std.int(this.get_pixelScale() * 20.0);
        this.fb.getProperties(this.stepTotal.flow).paddingBottom = paddingBottom3;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = customStageWidth2 - this.fb.get_outerWidth() >> 1;
        var y: Int = Std.int(this.fControlLabel.y - this.fb.get_outerHeight()) >> 1;
        fb2.x = x;
        fb2.y = y;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.cm.destroy();
        this.cm = null;
        this.controller.dispose();
        this.controller = null;
    }

    public override function update(): Void {
        super.update();
        if (!(pr.Game.ME != null && !pr.Game.ME.destroyed)) {
            this.destroyed = true;
            return;
        } else {
            this.cm.update(this.tmod);
            if (!this.controller.isInputLocked() && !this.cd.fastCheck.exists(645922816)) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var isPressed: Bool;
                var rtInputAction602: Int = 16;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent2: tool.Controller = controller2.parent;
                    if (!parent2.padIsPressed(parent2.get_bindings().padA[rtInputAction602]) && !parent2.padIsPressed(parent2.get_bindings().padB[rtInputAction602]) && !parent2.padIsPressed(parent2.get_bindings().padC[rtInputAction602])) {
                        var primary: Int = parent2.get_bindings().primary[rtInputAction602];
                        var isPressed2: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                            isPressed2 = false;
                        } else {
                            isPressed2 = hxd.Key.isPressed(primary);
                        }
                        var isPressed3: Bool;
                        if (!isPressed2) {
                            var secondary: Int = parent2.get_bindings().secondary[rtInputAction602];
                            if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                                isPressed3 = false;
                            } else {
                                isPressed3 = hxd.Key.isPressed(secondary);
                            }
                        } else {
                            isPressed3 = true;
                        }
                        if (!isPressed3) {
                            var third: Int = parent2.get_bindings().third[rtInputAction602];
                            isPressed = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isPressed(third));
                        } else {
                            isPressed = true;
                        }
                    } else {
                        isPressed = true;
                    }
                } else {
                    isPressed = false;
                }
                if (isPressed) {
                    if (this.cm.queues.length == 0) {
                        this.controller.manualLock = true;
                        this.destroyed = true;
                        Main.ME.transition(null, function(): Pkg_libs_Process {
                            Main.ME.writeSave();
                            return new TitleScreen(null);
                        }, (null : Null<Float>), null);
                    } else {
                        var cd2: Cooldown;
                        cd2 = this.cd;
                        cd2._setCd(645922816, 0.5 * this.cd.baseFps, false, null);
                        this.cm.skip();
                    }
                } else {
                    var controller3: tool.Controller.ControllerAccess;
                    controller3 = this.controller;
                    var isPressed4: Bool;
                    var rtInputAction3452: Int = 14;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        var parent3: tool.Controller = controller3.parent;
                        if (!parent3.padIsPressed(parent3.get_bindings().padA[rtInputAction3452]) && !parent3.padIsPressed(parent3.get_bindings().padB[rtInputAction3452]) && !parent3.padIsPressed(parent3.get_bindings().padC[rtInputAction3452])) {
                            var primary2: Int = parent3.get_bindings().primary[rtInputAction3452];
                            var isPressed5: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isPressed(primary2));
                            var isPressed6: Bool;
                            if (!isPressed5) {
                                var secondary2: Int = parent3.get_bindings().secondary[rtInputAction3452];
                                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                                    isPressed6 = false;
                                } else {
                                    isPressed6 = hxd.Key.isPressed(secondary2);
                                }
                            } else {
                                isPressed6 = true;
                            }
                            if (!isPressed6) {
                                var third2: Int = parent3.get_bindings().third[rtInputAction3452];
                                isPressed4 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isPressed(third2));
                            } else {
                                isPressed4 = true;
                            }
                        } else {
                            isPressed4 = true;
                        }
                    } else {
                        isPressed4 = false;
                    }
                    if (isPressed4) {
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
                            var cd3: Cooldown;
                            cd3 = this.cd;
                            cd3._setCd(645922816, 0.5 * this.cd.baseFps, false, null);
                            this.cm.skip();
                        }
                    }
                }
            }
        }
    }
}
