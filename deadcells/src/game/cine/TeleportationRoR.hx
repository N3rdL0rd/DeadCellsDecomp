// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;

class TeleportationRoR extends GameCinematic {
    public var hero: en.Hero;
    public var to: Entity;

    public function new(hero: en.Hero, from: en.inter.Teleport, to: Entity) {
        super();
        this.hero = hero;
        this.to = to;
        HUD.ME.fullscreenMap(false, false);
        var ds: Float = 0.75;
        hero.setAffectS(4, ds + 0.9);
        hero.disableRepellingForS(ds + 1.2, true);
        hero.lockControlsS(2.5);
        hero.cancelVelocities();
        pr.Game.ME.curLevel.fx.teleporterStart(from, 16022016, 53492);
        Audio.ME.playUIEvent(hxd.Res.sfx.inter.portal_use1, null);
        this.cd.setS("heroFx", (ds - 0.1), true, function() {
            pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 96.0, 1, 1.5, null, null);
        });
        this.cd.setS("preMove", ds, true, function() {
            hero.visible = false;
            this.cd.setS("move", 0.6, true, this.move);
        });
        this.cd.setS("fade", (ds + 0.3), true, function() {
            pr.Game.ME.curLevel.fx.customMask(0, 1.0, 0.3, 0.4, 0.3, false);
        });
    }

    public function move(): Void {
        this.hero.setPosCase(this.to.cx, this.to.cy, null, null);
        this.hero.onTeleportation();
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
        this.cd.setS("tpFx", 0.4, true, function() {
            if (Std.is(this.to, en.inter.Teleport)) {
                pr.Game.ME.curLevel.fx.teleporterEnd((cast this.to : en.inter.Teleport), 53492);
            }
        });
        this.cd.setS("heroFx", 0.7, true, function() {
            var arg0Hero: en.Hero = this.hero;
            var arg0Hero2: en.Hero = this.hero;
            pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5 - 96.0, 1, 1.5, null, null);
        });
        this.cd.setS("end", 0.8, true, this.end);
        for (e in (cast this.hero._level.entitiesByClass.get(584) : Array<en.TwitchPet>)) {
            e.onHeroTeleport();
        }
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.teleportation++;
    }

    public function end(): Void {
        Audio.ME.playUIEvent(hxd.Res.sfx.inter.portal_use2, null);
        this.hero.visible = true;
        this.cd.setS("destroy", 0.2, this.destroy);
        HUD.ME.show(null);
    }

    public override function onExit(): Bool {
        this.move();
        this.hero.visible = true;
        this.destroyed = true;
        return true;
    }
}
