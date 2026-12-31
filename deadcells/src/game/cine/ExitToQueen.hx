// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ExitToQueen extends GameCinematic {
    public var blackScreen: h2d.Bitmap;

    public function new(game: pr.Game, hero: en.Hero, to: String) {
        super();
        this.blackScreen = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, cast 1, null), null);
        var blackScreen2: h2d.Bitmap = this.blackScreen;
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        blackScreen2.scaleX = customStageWidth;
        var blackScreen3: h2d.Bitmap = this.blackScreen;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        blackScreen3.scaleY = customStageHeight;
        this.blackScreen.alpha = 0.0;
        Main.ME.root.addChildAt(this.blackScreen, Const.ROOT_DP_CINE_BARS);
        var nextMusic: String = (cast Data.level.byId.get(to) : Rows.LevelRow2).props.musicLoop;
        this.cm.create({
            HUD.ME.hide(null);
            if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
                Audio.ME.stopMusic(1.0);
            }
            this.tw.createMs(this.blackScreen.alpha, 0>1.0, TType.TEaseIn, 500.0).end(() -> this.cm.signal("fadeToBlack"));
            end("fadeToBlack");
            1000;
            if (to != null) {
                cine.LevelTransition.goto(to);
            }
            this.blackScreen.remove();
            this.destroyed = true;
        });
    }
}
