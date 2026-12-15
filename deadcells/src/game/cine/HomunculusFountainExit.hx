// This file has been completely decompiled.
package cine;

import cine.EndRunKind;
import level.LevelAudio.Event;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import cine.Credits;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;


class HomunculusFountainExit extends GameCinematic {
    public var hom: en.Homunculus;

    public function new() {
        super();
        var fountain: en.inter.HomonFountain = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 37908) : Array<en.inter.HomonFountain>)[0];
        if (fountain == null) {
            throw "Fountain not found!";
        }
        this.hom = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 17969) : Array<en.Homunculus>)[0];
        if (this.hom == null) {
            throw "Homunculus not found!";
        }
        this.hom.detachFromHero();
        this.hom.setPosPixel((fountain.cx + fountain.xr) * 24.0 - 55.199999999999996, (fountain.cy + fountain.yr) * 24.0 - 24.0);
        this.hom.hasGravity = false;
        var hom2: en.Homunculus = this.hom;
        var baseY: Float = (hom2.cy + hom2.yr) * 24.0;
        var insideVol: Float = 0.3;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.3, null, 1500.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, baseY, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.homMoveY(baseY - 16.799999999999997, 100.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_slime_release.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "move");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpAng(-1.57, 1.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/weapon/weapon_shovel_hit.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var44: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        var var28: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(159383552);
        if (var11 != null && var28 < var11.frames && false) {
        } else {
            if (var28 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var11 != null) {
                    var11.frames = var28;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var28));
                }
            }
            if (null != null) {
                if (var28 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var44 = cd2._getCdObject(159383552);
                    if (var44 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var44.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.hom.bodyScale;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.hom.bodyScale = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.15, null, cast 3000);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.homMoveY(baseY - 39.599999999999994, 3000.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null), 1000, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound), insideVol, null, null), 2000, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "move");
        this.cm.__add(function(): Void {
        this.hom.visible = false;
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hom: en.Homunculus = this.hom;
        var arg0Hom2: en.Homunculus = this.hom;
        pr.Game.ME.curLevel.fx.throneFountainEnterDrips((arg0Hom.cx + arg0Hom.xr) * 24.0, (arg0Hom2.cy + arg0Hom2.yr) * 24.0 - arg0Hom2.hei * 0.5 + 5.0, this.hom.color);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {

        var arg0Hom: en.Homunculus = (this).hom;
        var arg0Hom2: en.Homunculus = (this).hom;
        pr.Game.ME.curLevel.fx.throneFountainEnterDrips((arg0Hom.cx + arg0Hom.xr) * 24.0, (arg0Hom2.cy + arg0Hom2.yr) * 24.0 - arg0Hom2.hei * 0.5 + 5.0, (this).hom.color);
    
        }, 500, null);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hom: en.Homunculus = this.hom;
        var arg0Hom2: en.Homunculus = this.hom;
        pr.Game.ME.curLevel.fx.drips((arg0Hom.cx + arg0Hom.xr) * 24.0, (arg0Hom2.cy + arg0Hom2.yr) * 24.0, 15, this.hom.color, true, cast 8);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        var audioTmp4 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/cine/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound), insideVol, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.moveViewport(50.0, 0.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.startSfxLoop(4.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp5 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.playEvent((cast loaderTmp5.loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), insideVol, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.moveViewport(0.0, 100.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.moveViewport(-40.0, 5.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        var audioTmp6 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp6 = hxd.Res.get_loader();
        audioTmp6.playEvent((cast loaderTmp6.loadCache("sfx/cine/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), insideVol, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 159383552) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.moveViewport(5.0, 100.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {

        var var44: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        var var28: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(159383552);
        if (var11 != null && var28 < var11.frames && false) {
        } else {
            if (var28 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var11 != null) {
                    var11.frames = var28;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var28));
                }
            }
            if (null != null) {
                if (var28 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var44 = cd2._getCdObject(159383552);
                    if (var44 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var44.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpAng(0.7, 0.7);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp7 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp7 = hxd.Res.get_loader();
        audioTmp7.playEvent((cast loaderTmp7.loadCache("sfx/weapon/weapon_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound), insideVol, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        this.moveViewport(50.0, 0.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        var audioTmp8 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp8 = hxd.Res.get_loader();
        audioTmp8.playEvent((cast loaderTmp8.loadCache("sfx/cine/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound), insideVol * 0.5, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.moveViewport(0.0, 130.0);
    }, 0, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var12 in cd2.cdList) {
            if (var12.k == 159383552) {
                cd2.cdList.remove(var12);
                var12.frames = 0.0;
                var12.cb = null;
                cd2.fastCheck.remove(var12.k);
                break;
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {

        var var44: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        var var28: Float = Math.ffloor(99999.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(159383552);
        if (var11 != null && var28 < var11.frames && false) {
        } else {
            if (var28 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var11 != null) {
                    var11.frames = var28;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var28));
                }
            }
            if (null != null) {
                if (var28 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var44 = cd2._getCdObject(159383552);
                    if (var44 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var44.cb = null;
                }
            }
        }
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpAng(-1.57, cast 1);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp9 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp9 = hxd.Res.get_loader();
        audioTmp9.playEvent((cast loaderTmp9.loadCache("sfx/inter/forge_piston_hit.wav", hxd.res.Sound) : hxd.res.Sound), insideVol * 0.5, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.moveViewport(0.0, 100.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        super.showGameTime();
        if (pr.Game.ME.cd.fastCheck.exists(583008256)) {
            this.onDisposeCb = () -> this.checkForSpeedrun(function(): Void {

        pr.Game.ME.user.endMainGame();
        Main.ME.writeSave();
        Main.ME.launchGame(LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode), true, 1.5);
    
        });
        } else {
            this.onDisposeCb = function() {
                new Credits(EndRunKind.KingPossessed);
            };
        }
    }

    public function moveViewport(dx: Float, dy: Float): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x + dx, pr.Game.ME.curLevel.viewport.y + dy, null);
    }

    public function startSfxLoop(fadeOutS: Float): Void {
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var audioTmp10 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp10 = hxd.Res.get_loader();
        var e: Event = audioTmp10.playEvent((cast loaderTmp10.loadCache("sfx/cine/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.06, null, null);
        e.holdWhile(() -> !this.destroyed && e.volume > 0.0, true, 0.0, null);
        var tw2: Tweenie = this.tw;
        var var24: (Void -> Dynamic) = () -> e.volume;
        if (var24 == null) {
            var25 = null;
        } else {
            var25 = () -> cast(var24(), Float);
        }
        var var26: ((Dynamic) -> Void) = (_setV) -> e.volume = cast(_setV, Float);
        var27 = var26;
        var _tween: Tween = Tweenie.inlineL357(tw2, var25, var27, null, 0.0, fadeOutS * 1000.0);
    }

    public function homMoveY(y: Float, ms: Float): Void {
        var var14: (Void -> Float);
        var var16: ((Float) -> Void);
        var hom3: en.Homunculus = this.hom;
        var var6: hl.Bytes = new hl.Bytes(8);
        var6.setF64(0 << 3, (hom3.cy + hom3.yr) * 24.0);
        var hy: Array<Float> = cast hl.types.ArrayBase.allocF64(var6, 1);
        var tw2: Tweenie = this.tw;
        var var13: (Void -> Dynamic) = () -> hy[0];
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (_setV) -> hy[0] = cast(_setV, Float);
        var16 = var15;
        var _tween: Tween = Tweenie.inlineL357(tw2, var14, var16, null, y, ms);
        var t: Tween = _tween;
        _tween.onUpdate = () -> {
        var hom2: en.Homunculus = this.hom;
        this.hom.setPosPixel((hom2.cx + hom2.xr) * 24.0, hy[0]);
        return;
    };
        _tween.onEnd = () -> this.cm.signal("move");
    }






















}
