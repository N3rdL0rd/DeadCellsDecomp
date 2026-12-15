// This file has been completely decompiled.
package cine;

class NunchuckPanIntro extends GameCinematic {
    public var hero: en.Hero;
    public var bigShroom: en.mob.NunchuckPitcher;
    public var smallShroom: en.mob.ThrowableMushroom.NunchuckThrowableMushroom;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        this.bigShroom = (cast ((pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 33887) : Array<en.mob.NunchuckPitcher>)[0]) : en.mob.NunchuckPitcher);
        this.smallShroom = (cast ((pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 55332) : Array<en.mob.ThrowableMushroom.NunchuckThrowableMushroom>)[0]) : en.mob.ThrowableMushroom.NunchuckThrowableMushroom);
        this.bigShroom.lockAiS(99999.0);
        this.smallShroom.lockAiS(99999.0);
        hero.cancelVelocities();
        hero.resetTpItems();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> {
        var smallShroom2: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = this.smallShroom;
        this.heroWalkUntil(hero, (smallShroom2.cx + smallShroom2.xr) * 24.0 - hero.dir * 6 * 24, -1, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("headPopStart", null, null).play("headPopLoop", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(() -> {
        var var5: Int;
        var smallShroom2: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = this.smallShroom;
        var smallShroom3: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = this.smallShroom;
        if (hero == null) {
            var5 = smallShroom3.dir;
        } else {
            var var14: Float = smallShroom3.cx + smallShroom3.xr;
            var5 = ((hero.cx + hero.xr) * 24.0 < var14 * 24.0 ? -1 : 1);
        }
        var var24: Int = (var5 >= 0 ? 1 : -1);
        if (smallShroom2.onDirChange != null && smallShroom2.dir != var24) {
            smallShroom2.onDirChange(var24);
        }
        smallShroom2.dir = var24;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.smallShroom);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.bigShroom.forceReveal();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function() {
        var arg0BigShroom: en.mob.NunchuckPitcher = this.bigShroom;
        this.walkUntil(this.smallShroom, (arg0BigShroom.cx + arg0BigShroom.xr) * 24.0 - this.bigShroom.dir * 1.5 * 24.0, this.bigShroom.dir, 0.5, false, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("headPopEnd", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        this.bigShroom.unlockAi();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.smallShroom.unlockAi();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.bigShroom.setAttackTarget(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.bigShroom.onCineEnd();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.smallShroom.onCineEnd();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }








}
