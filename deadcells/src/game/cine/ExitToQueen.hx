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
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(function(): Void {
        Audio.ME.stopMusic(1.0);
    }, 0, null);
        }
        this.cm.__add(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.blackScreen.alpha; }, function(_setV: Dynamic): Void { this.blackScreen.alpha = cast(_setV, Float); }, cast 0, 1.0, TType.TEaseIn, 500.0);
        _tween.end(() -> this.cm.signal("fadeToBlack"));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "fadeToBlack");
        this.cm.__add(function(): Void {
        }, 1000, null);
        if (to != null) {
            this.cm.__add(function(): Void {
        cine.LevelTransition.goto(to);
    }, 0, null);
        }
        this.cm.__add(function() {
        var arg0BlackScreen: h2d.Bitmap = this.blackScreen;
        if (arg0BlackScreen != null && arg0BlackScreen.parent != null) {
            arg0BlackScreen.parent.removeChild(arg0BlackScreen);
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }
}
