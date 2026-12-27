// This file has been completely decompiled.
package cine;

import cine.EndRunKind;
import level.LevelAudio.Event;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import cine.Credits;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;


class LighthousePipeExit extends GameCinematic {
    public var hom: en.Homunculus;

    public function new() {
        super();
        var pipe: en.inter.TopLighthouseGetAway = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 51492) : Array<en.inter.TopLighthouseGetAway>)[0];
        if (pipe == null) {
            throw "pipe not found!";
        }
        this.hom = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 17969) : Array<en.Homunculus>)[0];
        if (this.hom == null) {
            throw "Homunculus not found!";
        }
        this.hom.detachFromHero();
        this.hom.setPosPixel((pipe.cx + pipe.xr) * 24.0, (pipe.cy + pipe.yr) * 24.0 - 12.0);
        var hom2: en.Homunculus = this.hom;
        var baseY: Float = (hom2.cy + hom2.yr) * 24.0;
        this.hom.hasGravity = false;
        var insideVol: Float = 0.3;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
            var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
            var tw2: Tweenie = curLevelViewport.tw;
            var tween: Tween = tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.3, null, 1500.0);
            tween.update(curLevelViewport.updateSizes);
        }, 0, null);
        this.cm.__add(function(): Void {
            pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, baseY, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function() {
            var arg0Hom: en.Homunculus = this.hom;
            this.homMoveY((arg0Hom.cy + arg0Hom.yr) * 24.0, 0.1);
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
            var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
            curLevelViewport.customSlowSpeed = -1.0;
            curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 800, null);
        this.cm.__add(function() {
            var _tween: Tween = this.tw.create_(function(): Dynamic { return this.hom.bodyScale; }, function(_setV: Dynamic): Void { this.hom.bodyScale = cast(_setV, Float); }, null, 0.15, null, cast 2000);
        }, 0, null);
        this.cm.__add(function(): Void {
            this.homMoveY(baseY, 2000.0);
        }, 0, null);
        this.cm.__add(function(): Void {
            var audioTmp3 = pr.Game.ME.curLevel.lAudio;
            var loaderTmp3 = hxd.Res.get_loader();
            audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
        }, 0, null);
        this.cm.__add(function(): Void {
            this.cm.__addParallel(function(): Void {
                var audioTmp10 = pr.Game.ME.curLevel.lAudio;
                var loaderTmp10 = hxd.Res.get_loader();
                audioTmp10.playEvent((cast loaderTmp10.loadCache("sfx/cine/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
            }, 1000, null);
        }, 0, null);
        this.cm.__add(function(): Void {
            this.cm.__addParallel(function(): Void {
                var audioTmp11 = pr.Game.ME.curLevel.lAudio;
                var loaderTmp11 = hxd.Res.get_loader();
                audioTmp11.playEvent((cast loaderTmp11.loadCache("sfx/cine/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound), insideVol, null, null);
            }, 2000, null);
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
                var arg0Hom: en.Homunculus = this.hom;
                var arg0Hom2: en.Homunculus = this.hom;
                pr.Game.ME.curLevel.fx.throneFountainEnterDrips((arg0Hom.cx + arg0Hom.xr) * 24.0, (arg0Hom2.cy + arg0Hom2.yr) * 24.0 - arg0Hom2.hei * 0.5 + 5.0, this.hom.color);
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
            this.moveViewport(0.0, -48.0);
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
            this.moveViewport(-150.0, 0.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
            this.moveViewport(0.0, 100.0);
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
            this.moveViewport(0.0, 100.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 400, null);
        this.cm.__add(function(): Void {
            var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
            curLevelViewport.customSlowSpeed = -1.0;
            curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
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
            this.moveViewport(0.0, 50.0);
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
            var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
            curLevelViewport.customSlowSpeed = -1.0;
            curLevelViewport.cd._setCd(159383552, 99999.0 * curLevelViewport.cd.baseFps, false, null);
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
            this.onDisposeCb = function(): Void {
                pr.Game.ME.user.endMainGame();
                Main.ME.writeSave();
                Main.ME.launchGame(LaunchMode.NewGame(pr.Game.ME.data.cgData != null, pr.Game.ME.data._twitchMode), true, 1.5);
            };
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
        var audioTmp10 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp10 = hxd.Res.get_loader();
        var e: Event = audioTmp10.playEvent((cast loaderTmp10.loadCache("sfx/cine/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.06, null, null);
        e.holdWhile(() -> !this.destroyed && e.volume > 0.0, true, 0.0, null);
        var tw2: Tweenie = this.tw;
        var var25: (Void -> Float);
        var25 = function(): Dynamic { return e.volume; };

        var _tween: Tween = Tweenie.inlineL357(tw2, var25, function(_setV: Dynamic): Void { e.volume = cast(_setV, Float); }, null, 0.0, fadeOutS * 1000.0);
    }

    public function homMoveY(y: Float, ms: Float): Void {
        var hom3: en.Homunculus = this.hom;
        var var6: hl.Bytes = new hl.Bytes(8);
        var6.setF64(0 << 3, (hom3.cy + hom3.yr) * 24.0);
        var hy: Array<Float> = cast hl.types.ArrayBase.allocF64(var6, 1);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return hy[0]; }, function(_setV: Dynamic): Void { hy[0] = cast(_setV, Float); }, null, y, ms);
        var t: Tween = _tween;
        _tween.onUpdate = () -> {
        var hom2: en.Homunculus = this.hom;
        this.hom.setPosPixel((hom2.cx + hom2.xr) * 24.0, hy[0]);
        return;
    };
        _tween.onEnd = () -> this.cm.signal("move");
    }






















}
