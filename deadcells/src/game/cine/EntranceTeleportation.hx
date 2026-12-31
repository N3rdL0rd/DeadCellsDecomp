// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.heaps.slib.AnimManager;

class EntranceTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleporter: Entity, t: tool.CPoint, map: LevelMap, linkId: Null<Int>) {
        super();
        var c: Int = 16101164;
        var tDir: Int = (teleporter.cx < t.cx ? 1 : -1);
        var endAnim: (Void -> Void) = function(): Void {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cd2: tool.Cooldown = hero.cd;
        cd2.setF("noZDoor", 0.5 * hero.cd.baseFps, false);
        this.cm.create({
            pr.Game.ME.curLevel.fx.electricPillar((teleporter.cx + teleporter.xr) * 24.0, (teleporter.cy + teleporter.yr) * 24.0, 24.0, 60.0, 2071776);
            pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
            hero.spr.get_anim().suspend();
            pr.Game.ME.curLevel.fx.customMask(59537, 1.0, 0.0, 0.0, 1.0, null);
            hero.onTeleportation();
            pr.Game.ME.curLevel.viewport.track(hero, true);
            100;
            pr.Game.ME.curLevel.fx.entityTeleport((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, (t.cx + 0.5) * 24.0, (t.cy + 1) * 24 - hero.hei * 0.5, c);
            hero.spr.get_anim().stopWithoutStateAnims("secretPortal", 23);
            150;
            hero.spr.get_anim().unsuspend();
            hero.spr.get_anim().stopWithStateAnims();
            50;
            this.destroyed = true;
        });
        };
        var loadSubLevel: (Void -> Void) = () -> {
        pr.Game.ME.activateSubLevel(map, linkId, true, false);
        hero.setPosCase(t.cx, t.cy, null, null);
        Main.ME.fadeOut(0.5);
        endAnim();
        return;
    };
        if (!(map != null && linkId != null)) {
            this.cm.create({
                this.heroWalkUntil(hero, (teleporter.cx + teleporter.xr) * 24.0 + 15 * (hero == null ? teleporter.dir : ((teleporter.cx + teleporter.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)), cast((teleporter == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (teleporter.cx + teleporter.xr) * 24.0 ? -1 : 1)), Int), () -> this.cm.signal(null));
                end;
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rune_tp, null, null, null);
                200;
                pr.Game.ME.curLevel.viewport.stopTracking();
                hero.spr.get_anim().play("secretPortal", null, null).setSpeed(1.4);
                500;
                teleporter.cd.setF("used", teleporter.cd.baseFps, false);
                endAnim();
            });
        } else {
            this.cm.create({
                this.heroWalkUntil(hero, (teleporter.cx + teleporter.xr) * 24.0 + 15 * (hero == null ? teleporter.dir : ((teleporter.cx + teleporter.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)), cast((teleporter == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (teleporter.cx + teleporter.xr) * 24.0 ? -1 : 1)), Int), () -> this.cm.signal(null));
                end;
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rune_tp, null, null, null);
                200;
                pr.Game.ME.curLevel.viewport.stopTracking();
                hero.spr.get_anim().play("secretPortal", null, null).setSpeed(1.4);
                500;
                teleporter.cd.setF("used", teleporter.cd.baseFps, false);
                Main.ME.fadeIn(null, null, 0.5, () -> this.delayer.addF(null, loadSubLevel, 1.0));
            });
        }
    }
}
