// This file has been completely decompiled.
package cine;

class MonsterDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.MonsterDoor) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().playCustomSequence("openChest", 12, 30, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        door.shake(0.2, 0.1, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 350, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/inter/door_lock3.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        door.shake(0.4, 0.2, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 350, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().playCustomSequence("openChest", 16, 30, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        door.shake(0.4, 0.2, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, door, 26.400000000000002, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("kickChest", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        hero.bump(-hero.dir * 0.1, 0.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.footKick(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        door.shake(1.0, 0.5, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpDir(-hero.dir, cast 1);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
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
