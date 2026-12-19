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
        var var84: Float = Math.ffloor((ds + 1.2) * hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1323302912);
        if (get2 != null && var84 < get2.frames && false) {
        } else {
            if (var84 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var84;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(1323302912, var84);
                    heroCd.fastCheck.set(1323302912, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
        hero.cancelVelocities();
        hero.dx = ((from.cx + from.xr) * 24.0 - (hero.cx + hero.xr) * 24.0) * 0.03;
        pr.Game.ME.curLevel.fx.teleporterStart(from, 16022016, 53492);
        var curLevelViewport2: Viewport = pr.Game.ME.curLevel.viewport;
        if (ds == 0.0) {
            curLevelViewport2.set_zoom(1.1);
            curLevelViewport2.updateSizes();
        } else {
            var tw3: Tweenie = curLevelViewport2.tw;
            var var37: (Void -> Dynamic) = () -> curLevelViewport2.zoom;
            var var38: (Void -> Float);
            if (var37 == null) {
                var38 = null;
            } else {
                var38 = () -> cast(var37(), Float);
            }
            var var39: ((Dynamic) -> Void) = (var1) -> curLevelViewport2.set_zoom(cast(var1, Float));
            var var40: ((Float) -> Void);
            var40 = var39;
            tw3.create_(var38, var40, null, 1.1, null, ds * 1000.0).update(curLevelViewport2.updateSizes);
        }
        var curLevelTw: Tweenie = pr.Game.ME.curLevel.tw;
        var var117: (Void -> Float);
        if ((() -> pr.Game.ME.curLevel.scroller.chromaticAberration) == null) {
            var117 = null;
        } else {
            var117 = function(): Float {

        return cast((() -> pr.Game.ME.curLevel.scroller.chromaticAberration)(), Float);
    
        };
        }
        var var119: ((Float) -> Void);
        if (((_setV) -> pr.Game.ME.curLevel.scroller.chromaticAberration = cast(_setV, Float)) == null) {
            var119 = null;
        } else {
            var119 = (_setV) -> pr.Game.ME.curLevel.scroller.chromaticAberration = cast(_setV, Float);
        }
        var _tween: Tween = curLevelTw.create_(var117, var119, cast 0, 4.0, null, (ds + 0.4) * 1000.0);
        var audioTmp1 = Audio.ME;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/inter/portal_use1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var cd3: Cooldown = this.cd;
        var var131: (Void -> Void) = () -> {
        var var11: (Void -> Float);
        var var13: ((Float) -> Void);
        var var82: CdInst;
        hero.visible = false;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var10: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var10 == null) {
            var11 = null;
        } else {
            var11 = function(): Float {

        return cast((var10)(), Float);
    
        };
        }
        var var12: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        if (var12 == null) {
            var13 = null;
        } else {
            var13 = function(var1: Float): Void {

        (var12)(var1);
    
        };
        }
        tw2.create_(var11, var13, null, 1.7, null, 400.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.curLevel.fx.teleportLightBeam((from.cx + from.xr) * 24.0, 200, 0.4);
        pr.Game.ME.curLevel.fx.customMask(16776658, 1.0, 0.2, 0.2, 0.2, false);
        var cd2: Cooldown = this.cd;
        var var63: Float = 0.2 * this.cd.baseFps;
        var move2: (Void -> Void) = this.move;
        var var70: Float = Math.ffloor(var63 * 1000.0) / 1000.0;
        var var35: CdInst = cd2._getCdObject(796917760);
        if (var35 != null && var70 < var35.frames && false) {
        } else {
            if (var70 <= 0.0) {
                if (var35 != null) {
                    cd2.cdList.remove(var35);
                    var35.frames = 0.0;
                    var35.cb = null;
                    cd2.fastCheck.remove(var35.k);
                }
            } else {
                cd2.fastCheck.set(796917760, true);
                if (var35 != null) {
                    var35.frames = var70;
                } else {
                    cd2.cdList.push(new CdInst(796917760, var70));
                }
            }
            if (move2 != null) {
                if (var70 <= 0.0) {
                    move2();
                } else {
                    var82 = cd2._getCdObject(796917760);
                    if (var82 == null) {
                        throw 'cannot bind onComplete(${796917760}): cooldown ${796917760} isn\'t running';
                    }
                    var82.cb = move2;
                }
            }
        }
        return;
    };
        var var134: Float = Math.ffloor(df * 1000.0) / 1000.0;
        var var135: Float = var134;
        var var55: CdInst = cd3._getCdObject(792723456);
        if (var55 != null && var134 < var55.frames && false) {
        } else {
            if (var134 <= 0.0) {
                if (var55 != null) {
                    cd3.cdList.remove(var55);
                    var55.frames = 0.0;
                    var55.cb = null;
                    cd3.fastCheck.remove(var55.k);
                }
            } else {
                cd3.fastCheck.set(792723456, true);
                if (var55 != null) {
                    var55.frames = var134;
                } else {
                    cd3.cdList.push(new CdInst(792723456, var134));
                }
            }
            if (var131 != null) {
                if (var135 <= 0.0) {
                    hero.visible = false;
                    var curLevelViewport3: Viewport;
                    curLevelViewport3 = pr.Game.ME.curLevel.viewport;
                    var tw4: Tweenie;
                    tw4 = curLevelViewport3.tw;
                    var var152: (Void -> Dynamic);
                    var152 = () -> curLevelViewport3.zoom;
                    var var153: (Void -> Float);
                    if (var152 == null) {
                        var153 = null;
                    } else {
                        var153 = () -> cast(var152(), Float);
                    }
                    var var154: ((Dynamic) -> Void);
                    var154 = (var1) -> curLevelViewport3.set_zoom(cast(var1, Float));
                    var var155: ((Float) -> Void);
                    var155 = var154;
                    tw4.create_(var153, var155, null, 1.7, null, 400.0).update(curLevelViewport3.updateSizes);
                    pr.Game.ME.curLevel.fx.teleportLightBeam((from.cx + from.xr) * 24.0, 200, 0.4);
                    pr.Game.ME.curLevel.fx.customMask(16776658, 1.0, 0.2, 0.2, 0.2, false);
                    var cd4: Cooldown;
                    cd4 = this.cd;
                    var var180: Float;
                    var180 = 0.2 * this.cd.baseFps;
                    var move3: (Void -> Void);
                    move3 = this.move;
                    var var186: Float;
                    var186 = Math.ffloor(var180 * 1000.0) / 1000.0;
                    var var188: CdInst;
                    var188 = cd4._getCdObject(796917760);
                    if (var188 != null && var186 < var188.frames && false) {
                    } else {
                        if (var186 <= 0.0) {
                            if (var188 != null) {
                                cd4.cdList.remove(var188);
                                var188.frames = 0.0;
                                var188.cb = null;
                                cd4.fastCheck.remove(var188.k);
                            }
                        } else {
                            cd4.fastCheck.set(796917760, true);
                            if (var188 != null) {
                                var188.frames = var186;
                            } else {
                                cd4.cdList.push(new CdInst(796917760, var186));
                            }
                        }
                        if (move3 != null) {
                            if (var186 <= 0.0) {
                                move3();
                            } else {
                                var var202: CdInst;
                                var202 = cd4._getCdObject(796917760);
                                if (var202 == null) {
                                    throw 'cannot bind onComplete(${796917760}): cooldown ${796917760} isn\'t running';
                                }
                                var202.cb = move3;
                            }
                        }
                    }
                } else {
                    var var214: CdInst;
                    var214 = cd3._getCdObject(792723456);
                    if (var214 == null) {
                        throw 'cannot bind onComplete(${792723456}): cooldown ${792723456} isn\'t running';
                    }
                    var214.cb = var131;
                }
            }
        }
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
        var var40: (Void -> Float);
        var var42: ((Float) -> Void);
        var var101: (Void -> Float);
        var var103: ((Float) -> Void);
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
        if ((() -> pr.Game.ME.curLevel.scroller.chromaticAberration) == null) {
            var40 = null;
        } else {
            var40 = function(): Float {

        return cast((() -> pr.Game.ME.curLevel.scroller.chromaticAberration)(), Float);
    
        };
        }
        if (((_setV) -> pr.Game.ME.curLevel.scroller.chromaticAberration = cast(_setV, Float)) == null) {
            var42 = null;
        } else {
            var42 = (_setV) -> pr.Game.ME.curLevel.scroller.chromaticAberration = cast(_setV, Float);
        }
        curLevelTw.terminate_(var40, var42, false);
        var curLevelTw2: Tweenie = pr.Game.ME.curLevel.tw;
        if ((() -> pr.Game.ME.curLevel.scroller.chromaticAberration) == null) {
            var101 = null;
        } else {
            var101 = function(): Float {

        return cast((() -> pr.Game.ME.curLevel.scroller.chromaticAberration)(), Float);
    
        };
        }
        if (((_setV) -> pr.Game.ME.curLevel.scroller.chromaticAberration = cast(_setV, Float)) == null) {
            var103 = null;
        } else {
            var103 = (_setV) -> pr.Game.ME.curLevel.scroller.chromaticAberration = cast(_setV, Float);
        }
        var _tween: Tween = Tweenie.inlineL357(curLevelTw2, var101, var103, cast 4, 0.0, 600.0);
        HUD.ME.show(null);
    }

    public override function onExit(): Bool {
        this.move();
        this.hero.visible = true;
        this.destroyed = true;
        return true;
    }


}
