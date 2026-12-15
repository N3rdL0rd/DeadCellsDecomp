// This file has been completely decompiled.
package cine.queen;

import ui.LightTip;

class EndQueenPreSmash extends GameCinematic {
    public var queen: en.mob.boss.Queen;
    public var hero: en.Hero;

    public function new(_queen: en.mob.boss.Queen) {
        super();
        this.queen = _queen;
        this.hero = pr.Game.ME.hero;
        var lt: LightTip = this.queen.createLightTip(Direction.Up);
        var get2: String = Lang.t.get("DLC3_FINISH_QUEEN || Prompt for killing Queen", null);
        lt.addControlLabel([14], get2, null);
        lt.hide();
        pr.Game.ME.curLevel.viewport.track(this.queen, null);
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var arg0Queen: en.mob.boss.Queen = this.queen;
        this.walkUntil(this.hero, (arg0Queen.cx + arg0Queen.xr) * 24.0 + 24 * this.queen.dir * 2, null, 0.15, true, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function() {
        var var5: Int;
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen == null) {
            var5 = arg0Hero2.dir;
        } else {
            var5 = ((arg0Queen.cx + arg0Queen.xr) * 24.0 < (arg0Hero2.cx + arg0Hero2.xr) * 24.0 ? -1 : 1);
        }
        var var20: Int = (var5 >= 0 ? 1 : -1);
        if (arg0Hero.onDirChange != null && arg0Hero.dir != var20) {
            arg0Hero.onDirChange(var20);
        }
        arg0Hero.dir = var20;
    }, 0, null);
        this.cm.__add(function(): Void {
        lt.show();
    }, 0, null);
        this.cm.__add(function(): Void {
        lt.setDelayS(1.5);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        lt.hide();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onDisposeCb = function() {
        this.queen.ambiantChannel.stop();
        this.disableBars();
        this.hero.visible = false;
        this.queen.kill();
    };
    }



}
