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
    var game: pr.Game = pr.Game.ME;
    if (game == null || game.destroyed || this.destroyed) {
        return;
    }
    var y: Float = 0.0;
    for (v in game.twitchVotes) {
        if (!v.isSuspended() && v.visible) {
            v.onResize();
            if (!v.cd._hasSetS(161480704, 99999.0, false)) {
                v.cd._setS(163577856, 0.45, false);
                var var122: Int;
                var get4: tool.Cooldown.CdInst;
                if (Main.ME.options.twitchUIIsOnRight) {
                    var tw2: Tweenie = this.tw;
                    var var107: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width();
                    var var111: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width();
                    var windowBox: UIBox = v.window.box;
                    var122 = var111 - (windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2) - Std.int(this.get_pixelScale());
                    get4 = v.cd.fastCheck.get(163577856);
                    var _tween: Tween = tw2.create_(function(): Dynamic { return v.window.x; }, function(_setV: Dynamic): Void {
                        var vWindow: FlowBox = v.window;
                        vWindow.posChanged = true;
                        vWindow.x = cast(_setV, Float);
                    }, (var107 : Float), var122, TType.TElasticEnd, (get4 == null ? 0.0 : get4.frames) / v.cd.baseFps * 1000.0);
                } else {
                    var tw3: Tweenie = this.tw;
                    var windowBox2: UIBox = v.window.box;
                    var var147: Int = windowBox2.wid + Std.int(windowBox2.padH * windowBox2.get_pixelScale()) * 2;
                    var pixelScale: Int = Std.int(this.get_pixelScale());
                    var get5: tool.Cooldown.CdInst = v.cd.fastCheck.get(163577856);
                    var _tween2: Tween = tw3.create_(function(): Dynamic { return v.window.x; }, function(_setV: Dynamic): Void {
                        var vWindow: FlowBox = v.window;
                        vWindow.posChanged = true;
                        vWindow.x = cast(_setV, Float);
                    }, (-var147 : Float), pixelScale, TType.TElasticEnd, (get5 == null ? 0.0 : get5.frames) / v.cd.baseFps * 1000.0);
                }
                var vWindow2: FlowBox = v.window;
                vWindow2.posChanged = true;
                vWindow2.y = Std.int(y);
            } else {
                if (!v.cd.fastCheck.exists(163577856)) {
                    var vWindow3: FlowBox = v.window;
                    var var209: Float;
                    if (Main.ME.options.twitchUIIsOnRight) {
                        var var190: Int = Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width();
                        var windowBox3: UIBox = v.window.box;
                        var209 = var190 - (windowBox3.wid + Std.int(windowBox3.padH * windowBox3.get_pixelScale()) * 2) - Std.int(this.get_pixelScale());
                    } else {
                        var209 = Std.int(this.get_pixelScale());
                    }
                    vWindow3.posChanged = true;
                    vWindow3.x = var209;
                    var tw4: Tweenie = this.tw;
                    var _tween3: Tween = tw4.create_(function(): Dynamic { return v.window.y; }, function(_setV: Dynamic): Void {
                        var vWindow: FlowBox = v.window;
                        vWindow.posChanged = true;
                        vWindow.y = cast(_setV, Float);
                    }, null, Std.int(y), TType.TEaseIn, 200.0);
                } else {
                    var vWindow4: FlowBox = v.window;
                    vWindow4.posChanged = true;
                    vWindow4.y = Std.int(y);
                }
            }
            y += v.window.get_outerHeight() + Std.int(this.get_pixelScale());
        }
    }
}

    public override function onResize(): Void {
        super.onResize();
        var game: pr.Game = pr.Game.ME;
        if (game == null || game.destroyed || this.destroyed) {
            return;
        }
        var alreadyInBossCombat: Bool = game.curLevel != null && game.hud != null && game.curLevel.alreadyInBossCombat();
        var tw2: Tweenie = this.tw;
        var var44: Float;
        if (alreadyInBossCombat) {
            var hudBossLifebar: Pkg_libs_Cooldown_LifeBar = game.hud.bossLifebar;
            var oldStateOuterHei: Float = hudBossLifebar.oldState.outerHei;
            var44 = game.hud.bossLifebar.y + Std.int((hudBossLifebar.curState.outerHei - oldStateOuterHei) * hudBossLifebar.stateFade + oldStateOuterHei) + Std.int(this.get_pixelScale() * 5.0);
        } else {
            var44 = Std.int(this.get_pixelScale());
        }
        
        
        var _tween: Tween = tw2.create_(function(): Dynamic { return cast this.root.y; }, function(_setV: Dynamic) {
            var arg0Root: h2d.Layers = this.root;
            arg0Root.posChanged = true;
            arg0Root.y = cast(_setV, Float);
        }, null, var44, TType.TEaseIn, 300.0);
        this.onVoteChange();
    }
}
