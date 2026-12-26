// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.misc.TType;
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
        heroCd._setF(1323302912, (ds + 1.2) * hero.cd.baseFps, false);
        hero.cancelVelocities();
        hero.dx = ((from.cx + from.xr) * 24.0 - (hero.cx + hero.xr) * 24.0) * 0.03;
        pr.Game.ME.curLevel.fx.teleporterStart(from, 16022016, 53492);
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        if (ds == 0.0) {
            curLevelViewport2.set_zoom(1.1);
            curLevelViewport2.updateSizes();
        } else {
            var tw3: Tweenie = curLevelViewport2.tw;
            tw3.create_(function(): Dynamic { return curLevelViewport2.zoom; }, function(var1: Dynamic): Void { curLevelViewport2.set_zoom(cast(var1, Float)); }, null, 1.1, null, ds * 1000.0).update(curLevelViewport2.updateSizes);
        }
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return pr.Game.ME.curLevel.scroller.chromaticAberration; }, function(var1: Dynamic): Void { pr.Game.ME.curLevel.scroller.chromaticAberration = cast(var1, Float); }, cast 0, 4.0, null, (ds + 0.4) * 1000.0);
        var audioTmp1 = Audio.ME;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/inter/portal_use1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var cd3: Cooldown = this.cd;
        cd3._setCd(792723456, df, false, () -> {
            hero.visible = false;
            var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
            var tw2: Tweenie = curLevelViewport.tw;
            tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.7, null, 400.0).update(curLevelViewport.updateSizes);
            pr.Game.ME.curLevel.fx.teleportLightBeam((from.cx + from.xr) * 24.0, 200, 0.4);
            pr.Game.ME.curLevel.fx.customMask(16776658, 1.0, 0.2, 0.2, 0.2, false);
            this.cd._setCd(796917760, 0.2 * this.cd.baseFps, false, this.move);
        });
    }

    public function move(): Void {
        this.hero.setPosCase(this.to.cx, this.to.cy - 1, null, null);
        this.hero.onTeleportation();
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
        var cd2: Cooldown = this.cd;
        var var39: Float = 0.35 * this.cd.baseFps;
        var end2: (Void -> Void) = this.end;
        var var43: Float = Math.ffloor(var39 * 1000.0) / 1000.0;
        var var21: CdInst = cd2._getCdObject(805306368);
        if (var21 != null && var43 < var21.frames && false) {
        } else {
            if (var43 <= 0.0) {
                if (var21 != null) {
                    cd2.cdList.remove(var21);
                    var21.frames = 0.0;
                    var21.cb = null;
                    cd2.fastCheck.remove(var21.k);
                }
            } else {
                cd2.fastCheck.set(805306368, true);
                if (var21 != null) {
                    var21.frames = var43;
                } else {
                    cd2.cdList.push(new CdInst(805306368, var43));
                }
            }
            if (end2 != null) {
                if (var43 <= 0.0) {
                    end2();
                } else {
                    var var61: CdInst;
                    var61 = cd2._getCdObject(805306368);
                    if (var61 == null) {
                        throw 'cannot bind onComplete(${805306368}): cooldown ${805306368} isn\'t running';
                    }
                    var61.cb = end2;
                }
            }
        }
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 584) : Array<en.TwitchPet>)) {
            e.onHeroTeleport();
        }
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.teleportation++;
    }

    public function end(): Void {
        var var73: CdInst;
        var audioTmp2 = Audio.ME;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playUIEvent((cast loaderTmp2.loadCache("sfx/inter/portal_use2.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.hero.visible = true;
        if (Std.is(this.to, en.inter.Teleport)) {
            pr.Game.ME.curLevel.fx.teleporterEnd((cast this.to : en.inter.Teleport), 53492);
        }
        var cd2: Cooldown = this.cd;
        var var51: Float = 0.2 * this.cd.baseFps;
        var destroy2: (Void -> Void) = this.destroy;
        var var55: Float = Math.ffloor(var51 * 1000.0) / 1000.0;
        var var27: CdInst = cd2._getCdObject(268435456);
        if (var27 != null && var55 < var27.frames && false) {
        } else {
            if (var55 <= 0.0) {
                if (var27 != null) {
                    cd2.cdList.remove(var27);
                    var27.frames = 0.0;
                    var27.cb = null;
                    cd2.fastCheck.remove(var27.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (var27 != null) {
                    var27.frames = var55;
                } else {
                    cd2.cdList.push(new CdInst(268435456, var55));
                }
            }
            if (destroy2 != null) {
                if (var55 <= 0.0) {
                    destroy2();
                } else {
                    var73 = cd2._getCdObject(268435456);
                    if (var73 == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    var73.cb = destroy2;
                }
            }
        }
        pr.Game.ME.curLevel.viewport.zoomFromTo(1.7, 1.0, 0.6, TType.TEaseOut);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        curLevelTw.terminate_(function(): Dynamic { return pr.Game.ME.curLevel.scroller.chromaticAberration; }, function(var1: Dynamic): Void { pr.Game.ME.curLevel.scroller.chromaticAberration = cast(var1, Float); }, false);
        var _tween: Tween = Tweenie.inlineL357(pr.Game.ME.curLevel.tw, function(): Dynamic { return pr.Game.ME.curLevel.scroller.chromaticAberration; }, function(var1: Dynamic): Void { pr.Game.ME.curLevel.scroller.chromaticAberration = cast(var1, Float); }, cast 4, 0.0, 600.0);
        HUD.ME.show(null);
    }

    public override function onExit(): Bool {
        this.move();
        this.hero.visible = true;
        this.destroyed = true;
        return true;
    }


}
