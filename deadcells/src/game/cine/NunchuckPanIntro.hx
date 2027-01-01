// This file has been completely decompiled.
package cine;

class NunchuckPanIntro extends GameCinematic {
    public var hero: en.Hero;
    public var bigShroom: en.mob.Pitcher.NunchuckPitcher;
    public var smallShroom: en.mob.ThrowableMushroom.NunchuckThrowableMushroom;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        this.bigShroom = cast(pr.Game.ME.curLevel.getEntities(en.mob.Pitcher)[0], en.mob.Pitcher.NunchuckPitcher);
        this.smallShroom = cast(pr.Game.ME.curLevel.getEntities(en.mob.ThrowableMushroom)[0], en.mob.ThrowableMushroom.NunchuckThrowableMushroom);
        this.bigShroom.lockAiS(99999.0);
        this.smallShroom.lockAiS(99999.0);
        hero.cancelVelocities();
        hero.resetTpItems();
        this.cm.create({
            this.heroWalkUntil(hero, this.smallShroom.getFootX() - hero.dir * 6 * 24, -1, (null : (Void -> Void)));
            end("walk");
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            800;
            hero.spr.get_anim().play("headPopStart", null, null).play("headPopLoop", 99999, true);
            1000;
            @:step {
                var dir: Int;
                var smallShroom2: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = this.smallShroom;
                var smallShroom3: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = this.smallShroom;
                if (hero == null) {
                    dir = smallShroom3.dir;
                } else {
                    var smallShroomCellX: Float = smallShroom3.cx + smallShroom3.xr;
                    dir = ((hero.cx + hero.xr) * 24.0 < smallShroomCellX * 24.0 ? -1 : 1);
                }
                smallShroom2.dir = dir;
            };
            pr.Game.ME.curLevel.fx.attackAnnounce(this.smallShroom);
            500;
            this.bigShroom.forceReveal();
            1000;
            @:step {
                var arg0BigShroom: en.mob.Pitcher.NunchuckPitcher = this.bigShroom;
                this.walkUntil(this.smallShroom, (arg0BigShroom.cx + arg0BigShroom.xr) * 24.0 - this.bigShroom.dir * 1.5 * 24.0, this.bigShroom.dir, 0.5, false, 2.0, null);
            };
            end("walk");
            300;
            hero.spr.get_anim().play("headPopEnd", null, null);
            800;
            this.bigShroom.unlockAi();
            this.smallShroom.unlockAi();
            this.bigShroom.setAttackTarget(hero);
            this.bigShroom.onCineEnd();
            this.smallShroom.onCineEnd();
            this.destroyed = true;
        });
    }
}
