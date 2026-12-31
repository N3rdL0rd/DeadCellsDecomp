// This file has been completely decompiled.
package cine;

class FlyingSwordCine extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, doorPosX: Float, doorPosY: Float, door: en.FlyingSwordDoor, sword: en.SpeakingFlyingSword) {
        super();
        this.hero = h;
        this.cm.create({
            this.hero.cancelVelocities();
            door.shake(1.0, 0.8);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.tumulus_hit_stone, 0.75, null, null);
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.hero.spr.get_anim().play("crouch", null, null).loop(null);
            1000;
            door.shake(1.0, 0.8);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.tumulus_hit_stone, 0.75, null, null);
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            500;
            door.shake(1.0, 0.8);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.tumulus_hit_stone, 0.75, null, null);
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            500;
            this.hero.spr.get_anim().play("what", null, null);
            2000;
            this.heroWalkUntil(this.hero, doorPosX, (doorPosX - this.hero.getFootX() > 0.0 ? 1 : -1), (null : (Void -> Void)));
            end("walk");
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.hero.spr.get_anim().play("interact", null, null).loop(null);
            800;
            this.hero.spr.get_anim().stopWithStateAnims();
            door.openDoor(null);
            pr.Game.ME.curLevel.viewport.shakeS(3.0, 3.0, 3.0);
            3000;
            pr.Game.ME.curLevel.viewport.shakeS(4.0, 4.0, 0.5);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.env.tumulus_rolling_stone_end, 0.75, null, null);
            sword.playFirstAnim();
            800;
            sword.setIdleState();
            sword.say(Lang.t.get("Was it you... Was it you that freed me?", null), null, null, null);
            end;
            this.hero.spr.get_anim().play("what", null, null);
            500;
            sword.say(Lang.t.get("You smell like rotting flesh... and bloodlust and a lack of respect for life...", null), null, null, null);
            end;
            this.hero.spr.get_anim().play("fuckOff", null, null);
            1500;
            sword.say(Lang.t.get("But don’t think I’m just going to follow you around from now on! We could have a lot of fun together... if you remember to treat me well!!", null), null, null, null);
            end;
            sword.forceEquipItem();
            sword.destroy();
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.hero.spr.get_anim().play("what", null, null);
            1000;
            this.closeAllSays();
            this.destroyed = true;
        });
        pr.Game.ME.hero.pickBlueprint("FlyingSword");
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }
}
