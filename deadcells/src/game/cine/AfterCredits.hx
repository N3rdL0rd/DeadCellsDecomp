// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.misc.Tweenie;

class AfterCredits extends GameCinematic {
    public var hom: en.Homunculus;

    public function new() {
        super();
        var pile: en.inter.RockPile = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 3848) : Array<en.inter.RockPile>)[0];
        if (pile == null) {
            throw "Pile not found!";
        }
        this.hom = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 17969) : Array<en.Homunculus>)[0];
        if (this.hom == null) {
            throw "Homunculus not found!";
        }
        this.hom.hasMoveSounds = true;
        this.hom.visible = false;
        this.hom.setPosCase(pile.cx, pile.cy, 0.5, cast 1);
        var throne: en.inter.Throne = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 7136) : Array<en.inter.Throne>)[0];
        if (throne == null) {
            throw "Throne not found!";
        }
        pr.Game.ME.curLevel.playMusic();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo((throne.cx + throne.xr) * 24.0, (throne.cy + throne.yr) * 24.0 - throne.hei * 0.5 - 200.0, true);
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
        pr.Game.ME.curLevel.viewport.goTo((throne.cx + throne.xr) * 24.0, (throne.cy + throne.yr) * 24.0 - throne.hei * 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        }, 3000, null);
        this.cm.__add(function(): Void {
        pile.shakeForS(0.3);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), 0.2, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        }, 2000, null);
        this.cm.__add(function(): Void {
        pile.shakeForS(0.6);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), 0.6, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.thronePileStone(pile.hole.x, pile.hole.y, pile.rockColor, 5, 0.3);
    }, 0, null);
        this.cm.__add(function(): Void {

        }, 600, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(pile, null);
    }, 0, null);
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
        tw2.create_(var8, var10, null, 1.3, null, 2500.0).update(curLevelViewport.updateSizes);
        }, 0, null);
        this.cm.__add(function(): Void {

        }, 3000, null);
        this.cm.__add(function(): Void {
        pile.shakeForS(1.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.thronePileStone(pile.hole.x, pile.hole.y, pile.rockColor, 15, 0.4);
    }, 0, null);
        this.cm.__add(function(): Void {

        }, 3000, null);
        this.cm.__add(function(): Void {
        pile.shakeForS(2.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp4 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.thronePileStone(pile.hole.x, pile.hole.y, pile.rockColor, 25, 1.0);
    }, 0, null);
        this.cm.__add(function(): Void {

        }, 1000, null);
        this.cm.__add(function(): Void {
        pile.explode();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hom.visible = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hom.setPosPixel(pile.hole.x, pile.hole.y);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hom.bump(-0.6, -0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hom.bodyScale = 0.2;
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var homCd: tool.Cooldown = this.hom.cd;
        var var20: Float = Math.ffloor(0.4 * this.hom.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = homCd.fastCheck.get(255852544);
        if (get2 != null && var20 < get2.frames && false) {
        } else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    homCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    homCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(255852544, var20);
                    homCd.fastCheck.set(255852544, cdInst);
                    homCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp5 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.playEvent((cast loaderTmp5.loadCache("sfx/hero/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
        this.cm.__add(() -> {
        var hom2: en.Homunculus = this.hom;
        var hom3: en.Homunculus = this.hom;
        pr.Game.ME.curLevel.fx.thronePileExtraction((hom2.cx + hom2.xr) * 24.0, (hom3.cy + hom3.yr) * 24.0 - hom3.hei * 0.5, 72.0, pile.rockColor, this.hom.color);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        var var1: Null<Float> = 0.3;
        var var4: Null<Float> = cast 1;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(12932666, cast(var1, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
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
        pr.Game.ME.curLevel.viewport.track(this.hom, null);
    }, 0, null);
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
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function update(): Void {
        super.update();
    }













}
