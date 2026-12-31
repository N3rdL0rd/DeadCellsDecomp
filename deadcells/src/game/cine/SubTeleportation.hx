// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.heaps.slib.AnimManager;

class SubTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleporter: Entity, t: tool.CPoint, targetIsTeleporter: Bool, onComplete: (Void -> Void), onEnd: (Void -> Void)) {
        super();
        var c: Int = 16101164;
        var xOff: Int;
        if (!targetIsTeleporter) {
            xOff = 0;
        } else {
            var noColl: Bool;
            if (teleporter.cx < t.cx) {
                var levelMap: LevelMap;
                levelMap = hero._level.map;
                var rightTCx: Int;
                rightTCx = t.cx + 1;
                var tCy: Int;
                tCy = t.cy;
                noColl = !(levelMap.hasColl(rightTCx, tCy));
            } else {
                noColl = false;
            }
            if (noColl) {
                xOff = 1;
            } else {
                var levelMap: LevelMap;
                levelMap = hero._level.map;
                var leftTCx: Int;
                leftTCx = t.cx - 1;
                var tCy2: Int;
                tCy2 = t.cy;
                xOff = (!(levelMap.hasColl(leftTCx, tCy2)) ? -1 : 0);
            }
        }
        var tang: Float = Math.atan2((t.cy + 0.5) * 24.0 - ((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5), (t.cx + 0.5) * 24.0 - (hero.cx + hero.xr) * 24.0);
        if (hero.cy != teleporter.cy) {
            var teleporterCx: Int = teleporter.cx;
            var dir: Int = cast((hero == null ? teleporter.dir : ((teleporter.cx + teleporter.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)), Int);
            hero.setPosCase(teleporterCx + dir, teleporter.cy, null, null);
        }
        this.cm.create({
            this.heroWalkUntil(hero, (teleporter.cx + teleporter.xr) * 24.0 + 15 * cast((hero == null ? teleporter.dir : ((teleporter.cx + teleporter.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)), Int), cast((teleporter == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (teleporter.cx + teleporter.xr) * 24.0 ? -1 : 1)), Int), () -> this.cm.signal(null));
            end;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.cine.rune_tp, null, null, null);
            200;
            pr.Game.ME.curLevel.viewport.stopTracking();
            hero.spr.get_anim().play("secretPortal", null, null).setSpeed(1.4);
            500;
            teleporter.cd.setF("used", teleporter.cd.baseFps, false);
            pr.Game.ME.curLevel.fx.electricPillar((teleporter.cx + teleporter.xr) * 24.0, (teleporter.cy + teleporter.yr) * 24.0, 24.0, 60.0, 2071776);
            pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
            hero.spr.get_anim().suspend();
            pr.Game.ME.curLevel.fx.customMask(59537, 1.0, 0.0, 0.0, 1.0, null);
            pr.Game.ME.curLevel.fx.entityTeleport((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, (t.cx + 0.5) * 24.0, (t.cy + 1) * 24 - hero.hei * 0.5, c);
            hero.setPosCase(t.cx + xOff, t.cy, null, null);
            hero.onTeleportation();
            pr.Game.ME.curLevel.viewport.track(hero, true);
            pr.Game.ME.curLevel.viewport.x -= Math.cos(tang) * 100.0;
            pr.Game.ME.curLevel.viewport.y -= Math.sin(tang) * 100.0;
            pr.Game.ME.curLevel.viewport.shakeS(0.5, 1.0, 1.0);
            if (onComplete != null) {
                onComplete();
            }
            200;
            hero.spr.get_anim().stopWithoutStateAnims("secretPortal", 23);
            150;
            hero.spr.get_anim().unsuspend();
            hero.spr.get_anim().stopWithStateAnims();
            hero.disableRepellingForS(1.0, true);
            50;
            this.destroyed = true;
            if (onEnd != null) {
                onEnd();
            }
        });
    }
}
