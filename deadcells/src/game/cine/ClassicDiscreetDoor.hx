// This file has been completely decompiled.
package cine;



class ClassicDiscreetDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.Interactive, onWonder: (Void -> Void)) {
        super();
        var sfx: hxd.res.Sound;
        if (Std.is(door, en.inter.exit.BgDoor)) {
            var loaderTmp: hxd.res.Loader = hxd.Res.get_loader();
            sfx = (cast loaderTmp.loadCache("sfx/gpfeedback/daily_endbonus.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            var loaderTmp: hxd.res.Loader = hxd.Res.get_loader();
            sfx = (cast loaderTmp.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("knocking", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.8, null, null);
    }, 600, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 600, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir), 600, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.6, null, null);
    }, 850, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 850, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir), 850, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(sfx, 0.7, null, null);
    }, 1200, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.5), 1200, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor((hero.cx + hero.xr) * 24.0 + hero.dir * 20, (hero.cy + hero.yr) * 24.0 - 60.0, -hero.dir), 1200, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1300, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        if (onWonder != null) {
            this.cm.__add(function(): Void {
        onWonder();
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }










}
