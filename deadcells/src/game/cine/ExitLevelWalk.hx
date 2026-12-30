// This file has been completely decompiled.
package cine;

import ui.HUD;


class ExitLevelWalk extends GameCinematic {
    public function new(game: pr.Game, hero: en.Hero, exit: Entity, to: String) {
        super();
        var nextMusic: String = (cast Data.level.byId.get(to) : Rows.LevelRow2).props.musicLoop;
        var vpRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = hero._level.map.viewportRect;
        var dest: Float = (exit.dir > 0 ? Math.min((vpRect.xMax + 2) * 24, (exit.cx + exit.xr) * 24.0 + Viewport.NATIVE_WIDTH * 0.55) : Math.max((vpRect.xMin - 2) * 24, (exit.cx + exit.xr) * 24.0 - Viewport.NATIVE_WIDTH * 0.55));
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(function(): Void {
        Audio.ME.stopMusic(1.0);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        hero.collisionMode = CollisionMode.IgnoreWalls;
    }, 0, null);
        this.cm.__add(function(): Void {
        hero._level.viewport.track(exit, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, dest, exit.dir, cast 5, () -> this.cm.signal(null));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.collisionMode = CollisionMode.Normal;
    }, 0, null);
        if (to != null) {
            this.cm.__add(function(): Void {
        cine.LevelTransition.goto(to);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }


}
