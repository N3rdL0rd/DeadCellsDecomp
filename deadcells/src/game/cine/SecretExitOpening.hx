// This file has been completely decompiled.
package cine;

import level.GameplayMod;
import level.LevelMap;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;




class SecretExitOpening extends GameCinematic {
    public function new(hero: en.Hero, lever: en.inter.SecretLever, portal: en.inter.Portal) {
        var var172: Bool;
        super();
        var c: Int = (portal.isExit ? 16301458 : 8450041);
        var oc: Int = (!portal.isExit ? 16301458 : 8450041);
        var userUserStats: UserStats = pr.Game.ME.user.userStats;
        userUserStats.secretPortalOpened++;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.lookAt(lever);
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
        tw2.create_(var8, var10, null, 1.5, null, 500.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("secretPortal", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = Audio.ME;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/cine/rune_summon.wav", hxd.res.Sound) : hxd.res.Sound), null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.handClap((hero.cx + hero.xr) * 24.0 + hero.dir * 6, (hero.cy + hero.yr) * 24.0 - 50.0), 750, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1170, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.secretLeverGround((lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0, c, 0.6);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.8, 0.1);
    }, 0, null);
        this.cm.__add(function(): Void {
        lever.runeShake = 1.0;
    }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> lever.runeScale;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> lever.runeScale = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, 1.2, 2.0, null, cast 600);
    
        }, 0, null);
        var i: Int = 0;
        while (i < 20) {
            i++;
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.electricGround((lever.cx + lever.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1), (lever.cy + lever.yr) * 24.0, 2399195);
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.7, 1.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.secretLeverActivated((lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0, c);
    }, 0, null);
        this.cm.__add(() -> {
        var var2: Null<Float> = 0.25;
        var var4: Null<Float> = 0.2;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(c, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        lever.isUsed = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        lever.runeShake = 0.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        FlashLight.create(pr.Game.ME.curLevel, (lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0 - 30.0, 33023, 144.0, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.lightningBolt((lever.cx + lever.xr) * 24.0, (lever.cy + lever.yr) * 24.0 - 96.0, (portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, Math.random() * 15.0 * (Std.random(2) * 2 - 1), c, 12526114, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.track(portal, null), 150, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.portalStart((portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, c, oc);
    }, 0, null);
        this.cm.__add(function(): Void {
        portal.lightVisible = true;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(() -> {
        var var2: Null<Float> = 0.25;
        var var4: Null<Float> = 0.5;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(c, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.portalEnd((portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, c);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.dispShockWave((portal.cx + portal.xr) * 24.0, (portal.cy + portal.yr) * 24.0 - portal.hei * 0.5, 96.0, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.3, 0.3, 1.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.log.text(Lang.t.get("Faille de défi découverte", null), 16777215, null, 0.6);
    }, 0, null);
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var var32: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = curLevelMap.infos.flagsProps;
        if (null != null) {
            var172 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var172 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var32 != null) {
                    var172 = infosFlagsProps.gameplayFlags & 1 << cast(var32, Int) != 0;
                } else {
                    if (null != null) {
                        var172 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var172 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var172 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && curLevelMap.infos.group != 3 && curLevelMap.infos.group != 1) {
            this.cm.__add(function() {
        var var2: Null<Bool> = true;
        if (var2 == null) {
            var2 = false;
        }
        (new en.inter.DarknessRemover(pr.Game.ME.curLevel, lever.cx, lever.cy, cast 5, var2)).init();
    }, 0, null);
        }
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("rise", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        portal.show();
    }, 0, null);
        this.cm.__add(function(): Void {
        lever.destroy();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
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
        pr.Game.ME.curLevel.viewport.track(hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }















}
