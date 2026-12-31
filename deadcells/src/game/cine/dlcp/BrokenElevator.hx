// This file has been completely decompiled.
package cine.dlcp;

class BrokenElevator extends GameCinematic {
    public function new(elevator: en.inter.elevator.PurpleElevator) {
        super();
        var hero: en.Hero = pr.Game.ME.hero;
        this.cm.create({
            pr.Game.ME.curLevel.viewport.shakeS(0.5, -2.0, 1.0);
            elevator.cineShake();
            hero.bump(0.0, -0.5, null);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
        });
        this.cm.__add(function(): Void {
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/rtc_purple_garden_elevator_stop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 2000, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }
}
