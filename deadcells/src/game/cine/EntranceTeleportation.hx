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

        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = hero.cd;
        var var24: Float = Math.ffloor(0.5 * hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1128267776);
        if (get2 != null && var24 < get2.frames && false) {
        } else {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1128267776, var24);
                    cd2.fastCheck.set(1128267776, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var var20: Float = hero.cx + hero.xr;
        var var33: Float = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
        var var39: Float = (t.cx + 0.5) * 24.0;
        var var44: Int = (t.cy + 1) * 24;
        var var47: Float = hero.hei * 0.5;
        curLevelFx.entityTeleport(var20 * 24.0, var33, var39, var44 - var47, c);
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
        if (map != null && linkId != null) {
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {

        var var8: Int;
        var var40: Int;
        var var2: cine.EntranceTeleportation = this;
        var var3: en.Hero = hero;
        var var18: Float = (teleporter.cx + teleporter.xr) * 24.0;
        if (hero == null) {
            var8 = teleporter.dir;
        } else {
            var var25: Float = teleporter.cx + teleporter.xr;
            var8 = ((hero.cx + hero.xr) * 24.0 < var25 * 24.0 ? -1 : 1);
        }
        var var37: Float = var18 + 15 * var8;
        if (teleporter == null) {
            var40 = hero.dir;
        } else {
            var var46: Float = hero.cx + hero.xr;
            var40 = ((teleporter.cx + teleporter.xr) * 24.0 < var46 * 24.0 ? -1 : 1);
        }
        var2.heroWalkUntil(var3, var37, var40, () -> this.cm.signal(null));
    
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
        var cdInst: tool.Cooldown.CdInst;
        var teleporterCd: tool.Cooldown = teleporter.cd;
        var var16: Float = Math.ffloor(teleporter.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = teleporterCd.fastCheck.get(641728512);
        if (get2 != null && var16 < get2.frames && false) {
        } else {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    teleporterCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    teleporterCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(641728512, var16);
                    teleporterCd.fastCheck.set(641728512, cdInst);
                    teleporterCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            this.cm.__add(function(): Void {

        Main.ME.fadeIn(null, null, 0.5, () -> this.delayer.addF(null, loadSubLevel, 1.0));
    
        }, 0, null);
        } else {
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {

        var var8: Int;
        var var40: Int;
        var var2: cine.EntranceTeleportation = this;
        var var3: en.Hero = hero;
        var var18: Float = (teleporter.cx + teleporter.xr) * 24.0;
        if (hero == null) {
            var8 = teleporter.dir;
        } else {
            var var25: Float = teleporter.cx + teleporter.xr;
            var8 = ((hero.cx + hero.xr) * 24.0 < var25 * 24.0 ? -1 : 1);
        }
        var var37: Float = var18 + 15 * var8;
        if (teleporter == null) {
            var40 = hero.dir;
        } else {
            var var46: Float = hero.cx + hero.xr;
            var40 = ((teleporter.cx + teleporter.xr) * 24.0 < var46 * 24.0 ? -1 : 1);
        }
        var2.heroWalkUntil(var3, var37, var40, () -> this.cm.signal(null));
    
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
        var cdInst: tool.Cooldown.CdInst;
        var teleporterCd: tool.Cooldown = teleporter.cd;
        var var16: Float = Math.ffloor(teleporter.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = teleporterCd.fastCheck.get(641728512);
        if (get2 != null && var16 < get2.frames && false) {
        } else {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    teleporterCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    teleporterCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(641728512, var16);
                    teleporterCd.fastCheck.set(641728512, cdInst);
                    teleporterCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        endAnim();
    }, 0, null);
        }
    }













}
