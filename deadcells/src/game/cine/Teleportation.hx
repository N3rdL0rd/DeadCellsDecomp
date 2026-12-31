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
            tw3.create_(function(): Dynamic { return curLevelViewport2.zoom; }, function(chromaticAberration: Dynamic): Void { curLevelViewport2.set_zoom(cast(chromaticAberration, Float)); }, null, 1.1, null, ds * 1000.0).update(curLevelViewport2.updateSizes);
        }
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var _tween: Tween = curLevelTw.create_(function(): Dynamic { return pr.Game.ME.curLevel.scroller.chromaticAberration; }, function(chromaticAberration: Dynamic): Void { pr.Game.ME.curLevel.scroller.chromaticAberration = cast(chromaticAberration, Float); }, cast 0, 4.0, null, (ds + 0.4) * 1000.0);
        var audioTmp = Audio.ME;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playUIEvent((cast loaderTmp.loadCache("sfx/inter/portal_use1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var cd3: Cooldown = this.cd;
        cd3._setCd(792723456, df, false, () -> {
            hero.visible = false;
            var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
            var tw2: Tweenie = curLevelViewport.tw;
            tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(chromaticAberration: Dynamic): Void { curLevelViewport.set_zoom(cast(chromaticAberration, Float)); }, null, 1.7, null, 400.0).update(curLevelViewport.updateSizes);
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
        var value: Float = 0.35 * this.cd.baseFps;
        var end: (Void -> Void) = this.end;
        var frames: Float = Math.ffloor(value * 1000.0) / 1000.0;
        var getCdObject: CdInst = cd2._getCdObject(805306368);
        if (getCdObject != null && frames < getCdObject.frames && false) {
        } else {
            if (frames <= 0.0) {
                if (getCdObject != null) {
                    cd2.cdList.remove(getCdObject);
                    getCdObject.frames = 0.0;
                    getCdObject.cb = null;
                    cd2.fastCheck.remove(getCdObject.k);
                }
            } else {
                cd2.fastCheck.set(805306368, true);
                if (getCdObject != null) {
                    getCdObject.frames = frames;
                } else {
                    cd2.cdList.push(new CdInst(805306368, frames));
                }
            }
            if (end != null) {
                if (frames <= 0.0) {
                    end();
                } else {
                    var getCdObject2: CdInst;
                    getCdObject2 = cd2._getCdObject(805306368);
                    if (getCdObject2 == null) {
                        throw 'cannot bind onComplete(${805306368}): cooldown ${805306368} isn\'t running';
                    }
                    getCdObject2.cb = end;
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
        var getCdObject: CdInst;
        var audioTmp = Audio.ME;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playUIEvent((cast loaderTmp.loadCache("sfx/inter/portal_use2.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.hero.visible = true;
        if (Std.is(this.to, en.inter.Teleport)) {
            pr.Game.ME.curLevel.fx.teleporterEnd((cast this.to : en.inter.Teleport), 53492);
        }
        var cd2: Cooldown = this.cd;
        var value: Float = 0.2 * this.cd.baseFps;
        var destroy: (Void -> Void) = this.destroy;
        var frames: Float = Math.ffloor(value * 1000.0) / 1000.0;
        var getCdObject2: CdInst = cd2._getCdObject(268435456);
        if (getCdObject2 != null && frames < getCdObject2.frames && false) {
        } else {
            if (frames <= 0.0) {
                if (getCdObject2 != null) {
                    cd2.cdList.remove(getCdObject2);
                    getCdObject2.frames = 0.0;
                    getCdObject2.cb = null;
                    cd2.fastCheck.remove(getCdObject2.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (getCdObject2 != null) {
                    getCdObject2.frames = frames;
                } else {
                    cd2.cdList.push(new CdInst(268435456, frames));
                }
            }
            if (destroy != null) {
                if (frames <= 0.0) {
                    destroy();
                } else {
                    getCdObject = cd2._getCdObject(268435456);
                    if (getCdObject == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    getCdObject.cb = destroy;
                }
            }
        }
        pr.Game.ME.curLevel.viewport.zoomFromTo(1.7, 1.0, 0.6, TType.TEaseOut);
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        curLevelTw.terminate_(function(): Dynamic { return pr.Game.ME.curLevel.scroller.chromaticAberration; }, function(chromaticAberration: Dynamic): Void { pr.Game.ME.curLevel.scroller.chromaticAberration = cast(chromaticAberration, Float); }, false);
        var _tween: Tween = Tweenie.inlineL357(pr.Game.ME.curLevel.tw, function(): Dynamic { return pr.Game.ME.curLevel.scroller.chromaticAberration; }, function(chromaticAberration: Dynamic): Void { pr.Game.ME.curLevel.scroller.chromaticAberration = cast(chromaticAberration, Float); }, cast 4, 0.0, 600.0);
        HUD.ME.show(null);
    }

    public override function onExit(): Bool {
        this.move();
        this.hero.visible = true;
        this.destroyed = true;
        return true;
    }
}
