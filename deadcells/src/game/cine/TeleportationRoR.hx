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
        var audioTmp1 = Audio.ME;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/inter/portal_use1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.cd._setCd(788529152, (ds - 0.1) * this.cd.baseFps, false, function() {
            pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 96.0, 1, 1.5, null, null);
        });
        this.cd._setCd(792723456, ds * this.cd.baseFps, false, function() {
            hero.visible = false;
            this.cd._setCd(796917760, 0.6 * this.cd.baseFps, false, this.move);
        });
        this.cd._setCd(809500672, (ds + 0.3) * this.cd.baseFps, false, function() {
            pr.Game.ME.curLevel.fx.customMask(0, 1.0, 0.3, 0.4, 0.3, false);
        });
    }

    public function move(): Void {
        this.hero.setPosCase(this.to.cx, this.to.cy, null, null);
        this.hero.onTeleportation();
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
        this.cd._setCd(801112064, 0.4 * this.cd.baseFps, false, function() {
            if (Std.is(this.to, en.inter.Teleport)) {
                pr.Game.ME.curLevel.fx.teleporterEnd((cast this.to : en.inter.Teleport), 53492);
            }
        });
        this.cd._setCd(788529152, 0.7 * this.cd.baseFps, false, function() {
            var arg0Hero: en.Hero = this.hero;
            var arg0Hero2: en.Hero = this.hero;
            pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5 - 96.0, 1, 1.5, null, null);
        });
        this.cd._setCd(805306368, 0.8 * this.cd.baseFps, false, this.end);
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 584) : Array<en.TwitchPet>)) {
            e.onHeroTeleport();
        }
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.teleportation++;
    }

    public function end(): Void {
        var audioTmp2 = Audio.ME;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playUIEvent((cast loaderTmp2.loadCache("sfx/inter/portal_use2.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.hero.visible = true;
        var cd2: Cooldown = this.cd;
        var var32: Float = 0.2 * this.cd.baseFps;
        var destroy2: (Void -> Void) = this.destroy;
        var var36: Float = Math.ffloor(var32 * 1000.0) / 1000.0;
        var var19: CdInst = cd2._getCdObject(268435456);
        if (var19 != null && var36 < var19.frames && false) {
        } else {
            if (var36 <= 0.0) {
                if (var19 != null) {
                    cd2.cdList.remove(var19);
                    var19.frames = 0.0;
                    var19.cb = null;
                    cd2.fastCheck.remove(var19.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (var19 != null) {
                    var19.frames = var36;
                } else {
                    cd2.cdList.push(new CdInst(268435456, var36));
                }
            }
            if (destroy2 != null) {
                if (var36 <= 0.0) {
                    destroy2();
                } else {
                    var var53: CdInst;
                    var53 = cd2._getCdObject(268435456);
                    if (var53 == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    var53.cb = destroy2;
                }
            }
        }
        HUD.ME.show(null);
    }

    public override function onExit(): Bool {
        this.move();
        this.hero.visible = true;
        this.destroyed = true;
        return true;
    }
}
