// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.__ClosureCtx_5920;
import tool.Cooldown.__ClosureCtx_5924;
class BossCellFound extends GameCinematic {
    public function new(hero: en.Hero, c: en.loot.BossCell, onComplete: ((Bool) -> Void)) {
        super();
        c.disableAllPhysics();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, c, cast 48, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        var audioTmp1 = Audio.ME;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playJingle((cast loaderTmp1.loadCache("sfx/inter/pick_bosscells.wav", hxd.res.Sound) : hxd.res.Sound), 4.0, 1.0, 4.0);
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("what", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        c.hasGravity = false;
    }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (this).tw;
        var var4: (Void -> Dynamic) = () -> ((c).sprScaleX + (c).sprScaleY) * 0.5;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (c).sprScaleX = (c).sprScaleY = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.75, null, cast 3000);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (this).tw;
        var var4: (Void -> Dynamic) = () -> ((c).cx + (c).xr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (c).cx = Std.int(tw2 / 24.0);
        (c).xr = (tw2 - (c).cx * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((hero).cx + (hero).xr) * 24.0 + (hero).dir * 35, null, 1200.0);
        _tween.end(function(): Void {

        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        (this).cm.signal(var3);
    
        });
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (this).tw;
        var var4: (Void -> Dynamic) = () -> ((c).cy + (c).yr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (c).cy = Std.int(tw2 / 24.0);
        (c).yr = (tw2 - (c).cy * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((hero).cy + (hero).yr) * 24.0 - (hero).hei * 0.5, null, 800.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        c.c.hasShineFx = false;
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var cCd: tool.Cooldown = c.cd;
        var var18: Float = Math.ffloor(99999.0 * c.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cCd.fastCheck.get(413138944);
        if (get2 != null && var18 < get2.frames && false) {
        } else {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    cCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var18);
                    cCd.fastCheck.set(413138944, cdInst);
                    cCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (this).tw;
        var var4: (Void -> Dynamic) = () -> ((c).cx + (c).xr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (c).cx = Std.int(tw2 / 24.0);
        (c).xr = (tw2 - (c).cx * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((hero).cx + (hero).xr) * 24.0 + (hero).dir * 20, TType.TEaseOut, 200.0);
        _tween.end(function(): Void {

        var var3: String;
        if (null == null) {
            var3 = null;
        } else {
            var3 = Std.string(null);
        }
        (this).cm.signal(var3);
    
        });
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.spr.get_anim().unsuspend();
    }, 0, null);
        this.cm.__add(function() {
        var cCd: tool.Cooldown = c.cd;
        var get2: tool.Cooldown.CdInst = cCd.fastCheck.get(413138944);
        if (get2 != null) {
            cCd.cdList.remove(get2);
            get2.frames = 0.0;
            cCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 13708850, 0.9);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("carryItem", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (this).tw;
        var var4: (Void -> Dynamic) = () -> ((c).cx + (c).xr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (c).cx = Std.int(tw2 / 24.0);
        (c).xr = (tw2 - (c).cx * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, ((hero).cx + (hero).xr) * 24.0 + (hero).dir * 20, ((hero).cx + (hero).xr) * 24.0, null, 300.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (this).tw;
        var var4: (Void -> Dynamic) = () -> ((c).cy + (c).yr) * 24.0;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(c: Dynamic) {
        var tw2: Float = cast(c, Float);
        (c).cy = Std.int(tw2 / 24.0);
        (c).yr = (tw2 - (c).cy * 24) / 24.0;
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (hero).get_headY() - 20.0, null, 450.0);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemShine((c.cx + c.xr) * 24.0, (c.cy + c.yr) * 24.0 - c.hei * 0.5, 16397829);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("secretPortal", null, null);
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var cCd: tool.Cooldown = c.cd;
        var var18: Float = Math.ffloor(99999.0 * c.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cCd.fastCheck.get(413138944);
        if (get2 != null && var18 < get2.frames && false) {
        } else {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    cCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var18);
                    cCd.fastCheck.set(413138944, cdInst);
                    cCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 750, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().suspend();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.35;
        var var3: Null<Float> = 0.8;
        if (var3 == null) {
            var3 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(16024595, cast(var1, Float), 0.04, cast(var3, Float), cast(var3, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemPick((c.cx + c.xr) * 24.0, (c.cy + c.yr) * 24.0 - c.hei * 0.5, 15876629);
    }, 0, null);
        this.cm.__add(function(): Void {
        c.visible = false;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        hero.setHeadMode(tool.HeadMode.Electric(16087306, 10814725), 1.2, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1400, null);
        this.cm.__add(function(): Void {
        hero.applyItemPickEffect(c, c.item);
    }, 0, null);
        if (onComplete != null) {
            this.cm.__add(function(): Void {
        onComplete(true);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        hero.spr.get_anim().unsuspend();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }
























}
