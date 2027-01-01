// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;

class GotoClockTower extends GameCinematic {
    public var hero: en.Hero;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        var portal: Array<en.inter.Portal> = ([] : Array<en.inter.Portal>);
        this.cm.create({
            hero.cancelVelocities();
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.clock_bell2, cast 1, cast 1, null);
            300 >> pr.Game.ME.curLevel.fx.attackAnnounce(hero);
            600 >> hero.spr.get_anim().play("what", null, null);
            1000;
            @:step {
                var portal_: en.inter.Portal = new en.inter.Portal(hero._level, hero.cx, hero.cy, null, false);
                portal_.init();
                portal[0] = portal_;
            };
            portal[0].setPosPixel((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 + 10.0);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rtc_assassin_portal_open, null, null, null);
            pr.Game.ME.curLevel.fx.portalStart((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041, 16301458);
            portal[0].lightVisible = true;
            1100;
            hero.spr.get_anim().play("travolta", null, null);
            portal[0].show();
            800;
            @:step {
                var arg0Cd: Cooldown = this.cd;
                arg0Cd.setF("fadeOut", 0.5 * this.cd.baseFps, true, null);
            };
            hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
            800;
            portal[0].close();
            pr.Game.ME.curLevel.fx.portalEnd((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041);
            2000;
            this.destroyed = true;
        });
    }

    public override function onDispose(): Void {
        super.onDispose();
        cine.LevelTransition.gotoNoLoading("TopClockTower");
    }

    public override function update(): Void {
        super.update();
        if (this.cd.has("fadeOut")) {
            this.hero.set_sprAlpha(this.cd._getRatio(libs.Cooldown.getKey("fadeOut")));
        }
    }
}
