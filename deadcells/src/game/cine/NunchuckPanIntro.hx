// This file has been completely decompiled.
package cine;

class NunchuckPanIntro extends GameCinematic {
    public var hero: en.Hero;
    public var bigShroom: en.mob.NunchuckPitcher;
    public var smallShroom: en.mob.ThrowableMushroom.NunchuckThrowableMushroom;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        this.bigShroom = (cast ((pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 33887) : Array<Dynamic>)[0]) : en.mob.NunchuckPitcher);
        this.smallShroom = (cast ((pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 55332) : Array<Dynamic>)[0]) : en.mob.ThrowableMushroom.NunchuckThrowableMushroom);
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
        this.cm.__add(__anon_15057, 0, "walk");
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(__anon_15059, 800, null);
        this.cm.__add(() -> hero.spr.get_anim().play("headPopStart", null, null).play("headPopLoop", 99999, true), 0, null);
        this.cm.__add(__anon_15061, 1000, null);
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
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.smallShroom), 0, null);
        this.cm.__add(__anon_15064, 500, null);
        this.cm.__add(() -> this.bigShroom.forceReveal(), 0, null);
        this.cm.__add(__anon_15066, 1000, null);
        this.cm.__add(function() {
        var arg0BigShroom: en.mob.NunchuckPitcher = this.bigShroom;
        this.walkUntil(this.smallShroom, (arg0BigShroom.cx + arg0BigShroom.xr) * 24.0 - this.bigShroom.dir * 1.5 * 24.0, this.bigShroom.dir, 0.5, false, 2.0, null);
    }, 0, null);
        this.cm.__add(__anon_15068, 0, "walk");
        this.cm.__add(__anon_15069, 300, null);
        this.cm.__add(() -> hero.spr.get_anim().play("headPopEnd", null, null), 0, null);
        this.cm.__add(__anon_15071, 800, null);
        this.cm.__add(() -> this.bigShroom.unlockAi(), 0, null);
        this.cm.__add(() -> this.smallShroom.unlockAi(), 0, null);
        this.cm.__add(() -> this.bigShroom.setAttackTarget(hero), 0, null);
        this.cm.__add(() -> this.bigShroom.onCineEnd(), 0, null);
        this.cm.__add(() -> this.smallShroom.onCineEnd(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_15057(): Void {
    }

    public static function __anon_15059(): Void {
    }

    public static function __anon_15061(): Void {
    }

    public static function __anon_15064(): Void {
    }

    public static function __anon_15066(): Void {
    }

    public static function __anon_15068(): Void {
    }

    public static function __anon_15069(): Void {
    }

    public static function __anon_15071(): Void {
    }
}
