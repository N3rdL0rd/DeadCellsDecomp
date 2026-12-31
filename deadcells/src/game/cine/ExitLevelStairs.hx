// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ExitLevelStairs extends GameCinematic {
    public function new(game: pr.Game, hero: en.Hero, exit: Entity, to: String) {
        super();
        var nextMusic: String = (to != null ? (cast Data.level.byId.get(to) : Rows.LevelRow2).props.musicLoop : null);
        this.cm.create({
            this.heroWalkUntil(hero, (exit.cx + exit.xr) * 24.0 - 10.0, 1, (null : (Void -> Void)));
            HUD.ME.hide(null);
            if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
                Audio.ME.stopMusic(1.6);
            }
            end;
            hero.hasGravity = false;
            hero.spr.get_anim().play("stairs", null, null).loop(null).setSpeed(1.0);
            150;
            this.tw.create_(function(): Dynamic { return (hero.sprScaleX + hero.sprScaleY) * 0.5; }, function(this_: Dynamic): Void { hero.sprScaleX = hero.sprScaleY = cast(this_, Float); }, null, 0.8, TType.TLinear, 1300.0);
            this.tw.createMs(hero.yr, 0.0, TType.TLinear, 1300.0);
            this.tw.createMs(hero.xr, hero.xr + 1.3, TType.TLinear, 1300.0);
            300;
            this.tw.createMs(hero.sprAlpha, 1>0.0, 1000);
            1300;
            hero.sprScaleX = hero.sprScaleY = 1.0;
            hero.hasGravity = true;
            if (to != null) {
                cine.LevelTransition.goto(to);
            }
            this.destroyed = true;
        });
    }
}
