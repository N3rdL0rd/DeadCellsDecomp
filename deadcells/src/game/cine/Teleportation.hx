// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Teleportation extends GameCinematic {
    public var hero: en.Hero;
    public var to: Entity;

    public function new(hero: en.Hero, from: en.inter.Teleport, to: Entity) {
        super();
        this.hero = hero;
        this.to = to;
        HUD.ME.fullscreenMap(false, false);
        var df: Int = 66;
        var ds: Float = df / 60.0;
        hero.spr.get_anim().play("teleport", null, null);
        hero.setAffectS(4, ds + 0.9);
        hero.disableRepellingForS(ds + 1.2, true);
        hero.lockControlsS(2.5);
        var heroCd: tool.Cooldown = hero.cd;
        heroCd.setF("teleporting", (ds + 1.2) * hero.cd.baseFps, false);
        hero.cancelVelocities();
        hero.dx = ((from.cx + from.xr) * 24.0 - (hero.cx + hero.xr) * 24.0) * 0.03;
        pr.Game.ME.curLevel.fx.teleporterStart(from, 16022016, 53492);
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        if (ds == 0.0) {
            curLevelViewport2.set_zoom(1.1);
            curLevelViewport2.updateSizes();
        } else {
            curLevelViewport2.tw.createS(curLevelViewport2.zoom, 1.1, ds).update(curLevelViewport2.updateSizes);
        }
        pr.Game.ME.curLevel.tw.createS(pr.Game.ME.curLevel.scroller.chromaticAberration, 0>4.0, ds + 0.4);
        Audio.ME.playUIEvent(hxd.Res.sfx.inter.portal_use1, null);
        var cd3: Cooldown = this.cd;
        cd3.setF("preMove", df, true, () -> {
            hero.visible = false;
            var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
            curLevelViewport.tw.createMs(curLevelViewport.zoom, 1.7, 400.0).update(curLevelViewport.updateSizes);
            pr.Game.ME.curLevel.fx.teleportLightBeam((from.cx + from.xr) * 24.0, 200, 0.4);
            pr.Game.ME.curLevel.fx.customMask(16776658, 1.0, 0.2, 0.2, 0.2, false);
            this.cd.setS("move", 0.2, true, this.move);
        });
    }

    public function move(): Void {
        this.hero.setPosCase(this.to.cx, this.to.cy - 1, null, null);
        this.hero.onTeleportation();
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
        this.cd.setS("end", 0.35, this.end);
        for (e in (cast this.hero._level.entitiesByClass.get(584) : Array<en.TwitchPet>)) {
            e.onHeroTeleport();
        }
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.teleportation++;
    }

    public function end(): Void {
        Audio.ME.playUIEvent(hxd.Res.sfx.inter.portal_use2, null);
        this.hero.visible = true;
        if (Std.is(this.to, en.inter.Teleport)) {
            pr.Game.ME.curLevel.fx.teleporterEnd((cast this.to : en.inter.Teleport), 53492);
        }
        this.cd.setS("destroy", 0.2, this.destroy);
        pr.Game.ME.curLevel.viewport.zoomFromTo(1.7, 1.0, 0.6, TType.TEaseOut);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        curLevelTw.terminate_(function(): Dynamic { return pr.Game.ME.curLevel.scroller.chromaticAberration; }, function(chromaticAberration: Dynamic): Void { pr.Game.ME.curLevel.scroller.chromaticAberration = cast(chromaticAberration, Float); }, false);
        pr.Game.ME.curLevel.tw.createMs(pr.Game.ME.curLevel.scroller.chromaticAberration, 4>0.0, 600.0);
        HUD.ME.show(null);
    }

    public override function onExit(): Bool {
        this.move();
        this.hero.visible = true;
        this.destroyed = true;
        return true;
    }
}
