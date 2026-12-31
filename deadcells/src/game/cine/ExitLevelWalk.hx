// This file has been completely decompiled.
package cine;

import ui.HUD;

class ExitLevelWalk extends GameCinematic {
    public function new(game: pr.Game, hero: en.Hero, exit: Entity, to: String) {
        super();
        var nextMusic: String = (cast Data.level.byId.get(to) : Rows.LevelRow2).props.musicLoop;
        var vpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = hero._level.map.viewportRect;
        var dest: Float = (exit.dir > 0 ? Math.min((vpRect.xMax + 2) * 24, (exit.cx + exit.xr) * 24.0 + Viewport.NATIVE_WIDTH * 0.55) : Math.max((vpRect.xMin - 2) * 24, (exit.cx + exit.xr) * 24.0 - Viewport.NATIVE_WIDTH * 0.55));
        this.cm.create({
            HUD.ME.hide(null);
            if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
                Audio.ME.stopMusic(1.0);
            }
            hero.collisionMode = CollisionMode.IgnoreWalls;
            hero._level.viewport.track(exit, null);
            this.heroWalkUntil(hero, dest, exit.dir, cast 5, () -> this.cm.signal(null));
            end;
            hero.collisionMode = CollisionMode.Normal;
            if (to != null) {
                cine.LevelTransition.goto(to);
            }
            this.destroyed = true;
        });
    }
}
