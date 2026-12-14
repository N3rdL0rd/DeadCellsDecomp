// This file has been completely decompiled.
package ui;

import ui.hud.LifeBar as Pkg_libs_Cooldown_LifeBar;
import libs.Process as Pkg_libs_Process;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.FlowBox;
import ui.Process;
import ui.UIBox;
class VoteWindowManager extends Process {
    public function new(p: Pkg_libs_Process) {
        super(p);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_TWITCHVOTES);
    }

    public override function pause(): Void {
        super.pause();
        var game: pr.Game = pr.Game.ME;
        if (game == null || game.destroyed || this.destroyed) {
            return;
        }
        var gameTwitchVotes: Array<tool.Cooldown.TwitchVote> = cast game.twitchVotes;
        for (v in gameTwitchVotes) {
            if (!v.isClosing) {
                v.window.alpha = 0.5;
            }
        }
    }

    public override function resume(): Void {
        super.resume();
        var game: pr.Game = pr.Game.ME;
        if (game == null || game.destroyed || this.destroyed) {
            return;
        }
        var gameTwitchVotes: Array<tool.Cooldown.TwitchVote> = cast game.twitchVotes;
        for (v in gameTwitchVotes) {
            if (!v.isClosing) {
                v.window.alpha = 1.0;
            }
        }
    }

    public function onVoteChange(): Void {
        var vCd: tool.Cooldown;
        var var54: Float;
        var var19: Bool;
        var var58: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var vCd2: tool.Cooldown;
        var var83: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var tw2: Tweenie;
        var var107: Int;
        var var111: Int;
        var windowBox: UIBox;
        var var122: Int;
        var get4: tool.Cooldown.CdInst;
        var var40: (Void -> Dynamic);
        var var128: (Void -> Float);
        var var41: ((Dynamic) -> Void);
        var var42: ((Float) -> Void);
        var var43: Null<Float>;
        var var130: Float;
        var var44: TType;
        var var45: Float;
        var _tween: Tween;
        var tw3: Tweenie;
        var windowBox2: UIBox;
        var var147: Int;
        var pixelScale: Int;
        var get5: tool.Cooldown.CdInst;
        var var157: (Void -> Dynamic);
        var var158: (Void -> Float);
        var var159: ((Dynamic) -> Void);
        var var160: ((Float) -> Void);
        var var162: Null<Float>;
        var var163: Float;
        var var164: TType;
        var var165: Float;
        var vWindow2: FlowBox;
        var var175: Float;
        var vWindow3: FlowBox;
        var var190: Int;
        var windowBox3: UIBox;
        var var209: Float;
        var tw4: Tweenie;
        var var216: (Void -> Dynamic);
        var var217: (Void -> Float);
        var var218: ((Dynamic) -> Void);
        var var219: ((Float) -> Void);
        var vWindow4: FlowBox;
        var var229: Float;
        var game: pr.Game = pr.Game.ME;
        if (game == null || game.destroyed || this.destroyed) {
            return;
        }
        var y: Float = 0.0;
        var gameTwitchVotes: Array<tool.Cooldown.TwitchVote> = cast game.twitchVotes;
        for (v in gameTwitchVotes) {
            if (!v.isSuspended() && v.visible) {
                v.onResize();
                vCd = v.cd;
                var54 = 99999.0 * v.cd.baseFps;
                if (vCd.fastCheck.exists(161480704)) {
                    var19 = true;
                } else {
                    var58 = Math.ffloor(var54 * 1000.0) / 1000.0;
                    get2 = vCd.fastCheck.get(161480704);
                    if (get2 == null || var58 >= get2.frames || !false) {
                        if (var58 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                vCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                vCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var58;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(161480704, var58);
                                vCd.fastCheck.set(161480704, cdInst);
                                vCd.cdList.push(cdInst);
                            }
                        }
                    }
                    var19 = false;
                }
                if (!var19) {
                    vCd2 = v.cd;
                    var83 = Math.ffloor(0.45 * v.cd.baseFps * 1000.0) / 1000.0;
                    get3 = vCd2.fastCheck.get(163577856);
                    if (get3 == null || var83 >= get3.frames || !false) {
                        if (var83 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                vCd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                vCd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var83;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(163577856, var83);
                                vCd2.fastCheck.set(163577856, cdInst2);
                                vCd2.cdList.push(cdInst2);
                            }
                        }
                    }
                    if (Main.ME.options.twitchUIIsOnRight) {
                        tw2 = this.tw;
                        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                            var107 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var107 = hxd.Window.getInstance().get_width();
                        }
                        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                            var111 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                        } else {
                            var111 = hxd.Window.getInstance().get_width();
                        }
                        windowBox = v.window.box;
                        var122 = var111 - (windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2) - Std.int(this.get_pixelScale());
                        get4 = v.cd.fastCheck.get(163577856);
                        var40 = () -> v.window.x;
                        if (var40 == null) {
                            var128 = null;
                        } else {
                            var128 = () -> cast(var40(), Float);
                        }
                        var41 = function(_setV: Dynamic) {
        var vWindow: FlowBox = v.window;
        vWindow.posChanged = true;
        vWindow.x = cast(_setV, Float);
    };
                        var42 = var41;
                        var43 = (var107 : Float);
                        var130 = var122;
                        var44 = TType.TElasticEnd;
                        if (get4 == null) {
                            var45 = 0.0;
                        } else {
                            var45 = get4.frames;
                        }
                        _tween = tw2.create_(var128, var42, var43, var130, var44, var45 / v.cd.baseFps * 1000.0);
                    } else {
                        tw3 = this.tw;
                        windowBox2 = v.window.box;
                        var147 = windowBox2.wid + Std.int(windowBox2.padH * windowBox2.get_pixelScale()) * 2;
                        pixelScale = Std.int(this.get_pixelScale());
                        get5 = v.cd.fastCheck.get(163577856);
                        var157 = () -> v.window.x;
                        if (var157 == null) {
                            var158 = null;
                        } else {
                            var158 = () -> cast(var157(), Float);
                        }
                        var159 = function(_setV: Dynamic) {
        var vWindow: FlowBox = v.window;
        vWindow.posChanged = true;
        vWindow.x = cast(_setV, Float);
    };
                        var160 = var159;
                        var162 = (-var147 : Float);
                        var163 = pixelScale;
                        var164 = TType.TElasticEnd;
                        if (get5 == null) {
                            var165 = 0.0;
                        } else {
                            var165 = get5.frames;
                        }
                        _tween = tw3.create_(var158, var160, var162, var163, var164, var165 / v.cd.baseFps * 1000.0);
                    }
                    vWindow2 = v.window;
                    var175 = Std.int(y);
                    vWindow2.posChanged = true;
                    vWindow2.y = var175;
                } else {
                    if (!v.cd.fastCheck.exists(163577856)) {
                        vWindow3 = v.window;
                        if (Main.ME.options.twitchUIIsOnRight) {
                            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                                var190 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                            } else {
                                var190 = hxd.Window.getInstance().get_width();
                            }
                            windowBox3 = v.window.box;
                            var209 = var190 - (windowBox3.wid + Std.int(windowBox3.padH * windowBox3.get_pixelScale()) * 2) - Std.int(this.get_pixelScale());
                        } else {
                            var209 = Std.int(this.get_pixelScale());
                        }
                        vWindow3.posChanged = true;
                        vWindow3.x = var209;
                        tw4 = this.tw;
                        var216 = () -> v.window.y;
                        if (var216 == null) {
                            var217 = null;
                        } else {
                            var217 = () -> cast(var216(), Float);
                        }
                        var218 = function(_setV: Dynamic) {
        var vWindow: FlowBox = v.window;
        vWindow.posChanged = true;
        vWindow.y = cast(_setV, Float);
    };
                        var219 = var218;
                        _tween = tw4.create_(var217, var219, null, Std.int(y), TType.TEaseIn, 200.0);
                    } else {
                        vWindow4 = v.window;
                        var229 = Std.int(y);
                        vWindow4.posChanged = true;
                        vWindow4.y = var229;
                    }
                }
                y += v.window.get_outerHeight() + Std.int(this.get_pixelScale());
            }
        }
    }

    public override function onResize(): Void {
        var var44: Float;
        var var49: (Void -> Float);
        var var23: ((Float) -> Void);
        super.onResize();
        var game: pr.Game = pr.Game.ME;
        if (game == null || game.destroyed || this.destroyed) {
            return;
        }
        var alreadyInBossCombat: Bool = game.curLevel != null && game.hud != null && game.curLevel.alreadyInBossCombat();
        var tw2: Tweenie = this.tw;
        if (alreadyInBossCombat) {
            var hudBossLifebar: Pkg_libs_Cooldown_LifeBar = game.hud.bossLifebar;
            var oldStateOuterHei: Float = hudBossLifebar.oldState.outerHei;
            var44 = game.hud.bossLifebar.y + Std.int((hudBossLifebar.curState.outerHei - oldStateOuterHei) * hudBossLifebar.stateFade + oldStateOuterHei) + Std.int(this.get_pixelScale() * 5.0);
        } else {
            var44 = Std.int(this.get_pixelScale());
        }
        var var21: (Void -> Dynamic) = () -> this.root.y;
        if (var21 == null) {
            var49 = null;
        } else {
            var49 = () -> cast(var21(), Float);
        }
        var var22: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Root: h2d.Layers = this.root;
        arg0Root.posChanged = true;
        arg0Root.y = cast(_setV, Float);
    };
        var23 = var22;
        var _tween: Tween = tw2.create_(var49, var23, null, var44, TType.TEaseIn, 300.0);
        this.onVoteChange();
    }
}
