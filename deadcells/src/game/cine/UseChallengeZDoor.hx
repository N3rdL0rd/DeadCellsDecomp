// This file has been completely decompiled.
package cine;


class UseChallengeZDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.zdoor.ChallengeZDoor, willOpen: Bool, onComplete: (Void -> Void)) {
        super();
        if (!willOpen) {
            this.cm.create({
                this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 30.0, 1, (null : (Void -> Void)));
                end;
                hero.spr.get_anim().play("kickChest", null, null).setSpeed(1.5);
                416;
                hero._level.viewport.shakeS(0.75, 0.0, 0.5);
                pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
                pr.Game.ME.curLevel.fx.footKick(hero);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_break, 0.2, null, null);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_knock, cast 1, null, null);
                hero.bump(-hero.dir * 0.3, -0.15, true);
                50;
                onComplete();
                this.destroyed = true;
            });
        } else {
            this.cm.create({
                if (!door.isOpen) {
                    this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 24.0, 1, (null : (Void -> Void)));
                    end;
                    hero.spr.get_anim().play("kickChest", null, null);
                    625;
                    hero._level.viewport.shakeS(0.75, 0.0, 0.5);
                    pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
                    pr.Game.ME.curLevel.fx.zdoorExplosion((door.cx + door.xr) * 24.0, (door.cy + door.yr) * 24.0 - door.hei * 0.5, -hero.dir, 14063996);
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_break, 0.4, null, null);
                    pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_knock, cast 1, null, null);
                    door.open();
                    200 >> pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_knock, 0.33, null, null);
                    300;
                }
                this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0, hero.dir, (null : (Void -> Void)));
                end;
                hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
                hero.spr.get_anim().play("walkOut", null, null).setSpeed(1.5);
                100;
                this.tw.createMs(hero.sprAlpha, 1>0.0, 200);
                100;
                hero.heroHead.cineHeadMode = tool.HeadMode.None;
                100;
                onComplete();
                this.destroyed = true;
            });
        }
    }
}
