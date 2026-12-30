// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_6412;
import tool.Cooldown.__ClosureCtx_6417;
import tool.Cooldown.__ClosureCtx_6419;
class EntranceTeleportation extends GameCinematic {
    public function new(hero: en.Hero, teleporter: Entity, t: tool.CPoint, map: LevelMap, linkId: Null<Int>) {
        super();
        var c: Int = 16101164;
        var tDir: Int = (teleporter.cx < t.cx ? 1 : -1);
        var endAnim: (Void -> Void) = function(): Void {

        var cdInst: tool.Cooldown.ToolCdInst;
        var cd2: tool.Cooldown = hero.cd;
        cd2._setF(1128267776, 0.5 * hero.cd.baseFps, false);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.electricPillar((teleporter.cx + teleporter.xr) * 24.0, (teleporter.cy + teleporter.yr) * 24.0, 24.0, 60.0, 2071776);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().suspend();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(59537, 1.0, 0.0, 0.0, 1.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.onTeleportation();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function() {
        pr.Game.ME.curLevel.fx.entityTeleport((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, (t.cx + 0.5) * 24.0, (t.cy + 1) * 24 - hero.hei * 0.5, c);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithoutStateAnims("secretPortal", 23);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().unsuspend();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 50, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    
        };
        var loadSubLevel: (Void -> Void) = () -> {
        pr.Game.ME.activateSubLevel(map, linkId, true, false);
        hero.setPosCase(t.cx, t.cy, null, null);
        Main.ME.fadeOut(0.5);
        endAnim();
        return;
    };
        if (!(map != null && linkId != null)) {
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, (teleporter.cx + teleporter.xr) * 24.0 + 15 * (hero == null ? teleporter.dir : ((teleporter.cx + teleporter.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)), cast((teleporter == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (teleporter.cx + teleporter.xr) * 24.0 ? -1 : 1)), Int), () -> this.cm.signal(null));
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/rune_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 200, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.stopTracking();
    }, 0, null);
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("secretPortal", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.4;
        }
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var teleporterCd: tool.Cooldown = teleporter.cd;
        teleporterCd._setF(641728512, teleporter.cd.baseFps, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        endAnim();
    }, 0, null);
        } else {
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, (teleporter.cx + teleporter.xr) * 24.0 + 15 * (hero == null ? teleporter.dir : ((teleporter.cx + teleporter.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1)), cast((teleporter == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (teleporter.cx + teleporter.xr) * 24.0 ? -1 : 1)), Int), () -> this.cm.signal(null));
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/rune_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 200, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.stopTracking();
    }, 0, null);
            this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("secretPortal", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.4;
        }
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var teleporterCd: tool.Cooldown = teleporter.cd;
        teleporterCd._setF(641728512, teleporter.cd.baseFps, false);
    }, 0, null);
            this.cm.__add(function(): Void {

        Main.ME.fadeIn(null, null, 0.5, () -> this.delayer.addF(null, loadSubLevel, 1.0));
    
        }, 0, null);
        }
    }













}
