// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class StartCollectorFight extends GameCinematic {
    public var hero: en.Hero;
    public var boss: en.mob.boss.Collector;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        this.boss = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 24919) : Array<en.mob.boss.Collector>)[0];
        var tw3: Tweenie = this.tw;
        tw3.terminate_(function(): Dynamic { return this.bars; }, function(_setV: Dynamic): Void { this.bars = cast(_setV, Float); }, false);
        this.bars = 1.0;
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null) {
            for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var boss: en.mob.boss.Collector = this.boss;
            if (boss._infos == null) {
                boss._infos = Data.mob.byId.get(boss.type);
            }
            var name: String = langT.get(boss._infos.name, null);
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var x: Float = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.x = x;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            nameBossTxt.y = customStageHeight * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            if (!pr.Game.ME.isTraining()) {
                this.cm.__beginNewQueue();
                this.cm.__add(function() {
        var getCdObject2: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd._setCd(163577856, 5.0 * this.cd.baseFps, false, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 1000, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("laugh", null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Cette sensation... Incroyable.", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Je ne me suis pas senti aussi bien depuis une éternité !", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "");
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Sois gentil et ramènes en plus...  Je vais te montrer la sortie !", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "");
                this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
                this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("boss_collector1_loop", null), tool.MusicManager.get("boss_collector1_intro", null), null);
    }, 0, null);
                this.cm.__add(function() {
        var getCdObject2: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var rtFrames = 2.0 * this.cd.baseFps;
        var rtCallback:Void->Void = null;
        var frames: Float = Math.ffloor(rtFrames * 1000.0) / 1000.0;
        var getCdObject: CdInst = arg0Cd._getCdObject(167772160);
        if (getCdObject != null && frames < getCdObject.frames && false) {
        } else {
            if (frames <= 0.0) {
                if (getCdObject != null) {
                    arg0Cd.cdList.remove(getCdObject);
                    getCdObject.frames = 0.0;
                    getCdObject.cb = null;
                    arg0Cd.fastCheck.remove(getCdObject.k);
                }
            } else {
                arg0Cd.fastCheck.set(167772160, true);
                if (getCdObject != null) {
                    getCdObject.frames = frames;
                } else {
                    arg0Cd.cdList.push(new CdInst(167772160, frames));
                }
            }
            if (rtCallback != null) {
                if (frames <= 0.0) {
                    rtCallback();
                } else {
                    getCdObject2 = arg0Cd._getCdObject(167772160);
                    if (getCdObject2 == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    getCdObject2.cb = rtCallback;
                }
            }
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().stopWithStateAnims();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("teleport", null, null).loop(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 200, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function() { hero.spr.get_anim().play("travolta", null, null); }, 300, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var cdInst: tool.Cooldown.ToolCdInst;
        var bossCd: tool.Cooldown = (this).boss.cd;
        bossCd._setF(526385152, 99999.0 * (this).boss.cd.baseFps, false);
        }, 600, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 2000, null);
                this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (getCdObject in arg0Cd.cdList) {
            if (getCdObject.k == 163577856) {
                arg0Cd.cdList.remove(getCdObject);
                getCdObject.frames = 0.0;
                getCdObject.cb = null;
                arg0Cd.fastCheck.remove(getCdObject.k);
                break;
            }
        }
    }, 0, null);
                this.cm.__add(function() {
        var bossCd: tool.Cooldown = this.boss.cd;
        bossCd._unsetK(526385152);
    }, 0, null);
                this.cm.__add(function() {
        var fn3: Room;
        var fn: LevelMap;
        var roomAt: Room;
        var levelMap: LevelMap;
        var roomAt2: Room;
        var levelMap2: LevelMap;
        var arg0Boss: en.mob.boss.Collector = this.boss;
        if (arg0Boss._level == null) {
            fn3 = null;
        } else {
            if (arg0Boss._level == null) {
                fn = null;
            } else {
                fn = arg0Boss._level.map;
            }
            fn3 = fn.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker: Marker = fn3.getMarker("CustomSpot", "spawnBoss" + arg0Boss.phase);
        if (arg0Boss._level == null) {
            roomAt = null;
        } else {
            if (arg0Boss._level == null) {
                levelMap = null;
            } else {
                levelMap = arg0Boss._level.map;
            }
            roomAt = levelMap.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker2: Marker = roomAt.getMarker("CustomSpot", "spawnHero" + arg0Boss.phase);
        arg0Boss._level.viewport.stopTracking();
        var audioTmp2 = arg0Boss._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        {
        var gameHero: en.Hero = arg0Boss._level.game.hero;
        gameHero.setPosCase((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).x + marker2.cx, (arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).y + marker2.cy, null, null);
        if (arg0Boss._level == null) {
            roomAt2 = null;
        } else {
            if (arg0Boss._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = arg0Boss._level.map;
            }
            roomAt2 = levelMap2.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        arg0Boss.setPosCase(roomAt2.x + marker.cx, (arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).y + marker.cy, null, null);
        }
        for (entitiesByCla in (cast arg0Boss._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
            entitiesByCla.setPosCase((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).x + marker2.cx, (arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).y + marker2.cy, null, null);
        }
        arg0Boss._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
        arg0Boss._level.delayer.addS(null, function(): Void {
        (arg0Boss).set_sprAlpha(1.0);
        (arg0Boss)._level.game.hero.set_sprAlpha(1.0);
        }, 0.1);
        arg0Boss._level.delayer.addS(null, function(): Void {
        var arg0Phase: Int = (arg0Boss).phase;
        switch (arg0Phase) {
            case 1:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
            case 2:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
            case 3:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
            case 4:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
            default:
                throw "There is no phase " + (arg0Boss).phase + " during Collector Fight";
        }
        }, 0.25);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.boss.spr.get_anim().stopWithStateAnims(), 400, null);
    }, 0, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var arg0Boss2: en.mob.boss.Collector = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 144.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 1000, null);
                this.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var fn2: (Void -> Dynamic) = function(): Dynamic { return nameBossTxt.alpha; };
        var fn3: (Void -> Float) = fn2;
        var fn5: ((Dynamic) -> Void) = function(nameBossTxt_cap: Dynamic): Void { nameBossTxt.alpha = cast(nameBossTxt_cap, Float); };
        fn = fn5;
        var _tween: Tween = Tweenie.inlineL357(tw2, fn3, fn, null, 1.0, 400.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        }, 2000, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, pr.Game.ME.curLevel.viewport.y, true);
    }, 0, null);
                this.cm.__add(function() {
        var getCdObject: ((Float) -> Void);
        var tw2: Tweenie = pr.Game.ME.tw;
        var fn3: (Void -> Dynamic) = function(): Dynamic { return nameBossTxt.alpha; };
        var fn5: (Void -> Float) = fn3;
        var fn: ((Dynamic) -> Void) = function(_setV: Dynamic): Void { nameBossTxt.alpha = cast(_setV, Float); };
        getCdObject = fn;
        var _tween: Tween = Tweenie.inlineL357(tw2, fn5, getCdObject, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 600, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "C’est l’heure de la piqûre !", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "");
                this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
                this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.setNemesisTarget(hero);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.unlockAi();
    }, 0, null);
                this.cm.__add(function(): Void {
        var fn6: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var fn: (Void -> Dynamic) = function(): Dynamic { return curLevelViewport.zoom; };
        var getCdObject: (Void -> Float) = fn;
        var fn4: ((Dynamic) -> Void) = function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); };
        fn6 = fn4;
        tw2.create_(getCdObject, fn6, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.setReady();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
            } else {
                this.cm.__beginNewQueue();
                this.cm.__add(function() {
        var getCdObject2: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd._setCd(163577856, 5.0 * this.cd.baseFps, false, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 1000, null);
                this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("boss_collector1_loop", null), tool.MusicManager.get("boss_collector1_intro", null), null);
    }, 0, null);
                this.cm.__add(function() {
        var getCdObject2: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var rtFrames = 2.0 * this.cd.baseFps;
        var rtCallback:Void->Void = null;
        var frames: Float = Math.ffloor(rtFrames * 1000.0) / 1000.0;
        var getCdObject: CdInst = arg0Cd._getCdObject(167772160);
        if (getCdObject != null && frames < getCdObject.frames && false) {
        } else {
            if (frames <= 0.0) {
                if (getCdObject != null) {
                    arg0Cd.cdList.remove(getCdObject);
                    getCdObject.frames = 0.0;
                    getCdObject.cb = null;
                    arg0Cd.fastCheck.remove(getCdObject.k);
                }
            } else {
                arg0Cd.fastCheck.set(167772160, true);
                if (getCdObject != null) {
                    getCdObject.frames = frames;
                } else {
                    arg0Cd.cdList.push(new CdInst(167772160, frames));
                }
            }
            if (rtCallback != null) {
                if (frames <= 0.0) {
                    rtCallback();
                } else {
                    getCdObject2 = arg0Cd._getCdObject(167772160);
                    if (getCdObject2 == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    getCdObject2.cb = rtCallback;
                }
            }
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().stopWithStateAnims();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("teleport", null, null).loop(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 200, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function() { hero.spr.get_anim().play("travolta", null, null); }, 300, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var cdInst: tool.Cooldown.ToolCdInst;
        var bossCd: tool.Cooldown = (this).boss.cd;
        bossCd._setF(526385152, 99999.0 * (this).boss.cd.baseFps, false);
        }, 600, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 2000, null);
                this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (getCdObject in arg0Cd.cdList) {
            if (getCdObject.k == 163577856) {
                arg0Cd.cdList.remove(getCdObject);
                getCdObject.frames = 0.0;
                getCdObject.cb = null;
                arg0Cd.fastCheck.remove(getCdObject.k);
                break;
            }
        }
    }, 0, null);
                this.cm.__add(function() {
        var bossCd: tool.Cooldown = this.boss.cd;
        bossCd._unsetK(526385152);
    }, 0, null);
                this.cm.__add(function() {
        var fn3: Room;
        var fn: LevelMap;
        var roomAt: Room;
        var levelMap: LevelMap;
        var roomAt2: Room;
        var levelMap2: LevelMap;
        var arg0Boss: en.mob.boss.Collector = this.boss;
        if (arg0Boss._level == null) {
            fn3 = null;
        } else {
            if (arg0Boss._level == null) {
                fn = null;
            } else {
                fn = arg0Boss._level.map;
            }
            fn3 = fn.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker: Marker = fn3.getMarker("CustomSpot", "spawnBoss" + arg0Boss.phase);
        if (arg0Boss._level == null) {
            roomAt = null;
        } else {
            if (arg0Boss._level == null) {
                levelMap = null;
            } else {
                levelMap = arg0Boss._level.map;
            }
            roomAt = levelMap.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker2: Marker = roomAt.getMarker("CustomSpot", "spawnHero" + arg0Boss.phase);
        arg0Boss._level.viewport.stopTracking();
        var audioTmp4 = arg0Boss._level.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        {
        var gameHero: en.Hero = arg0Boss._level.game.hero;
        gameHero.setPosCase((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).x + marker2.cx, (arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).y + marker2.cy, null, null);
        if (arg0Boss._level == null) {
            roomAt2 = null;
        } else {
            if (arg0Boss._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = arg0Boss._level.map;
            }
            roomAt2 = levelMap2.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        arg0Boss.setPosCase(roomAt2.x + marker.cx, (arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).y + marker.cy, null, null);
        }
        for (entitiesByCla in (cast arg0Boss._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
            entitiesByCla.setPosCase((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).x + marker2.cx, (arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy)).y + marker2.cy, null, null);
        }
        arg0Boss._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
        arg0Boss._level.delayer.addS(null, function(): Void {
        (arg0Boss).set_sprAlpha(1.0);
        (arg0Boss)._level.game.hero.set_sprAlpha(1.0);
        }, 0.1);
        arg0Boss._level.delayer.addS(null, function(): Void {
        var arg0Phase: Int = (arg0Boss).phase;
        switch (arg0Phase) {
            case 1:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
            case 2:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
            case 3:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
            case 4:
                (arg0Boss)._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
            default:
                throw "There is no phase " + (arg0Boss).phase + " during Collector Fight";
        }
        }, 0.25);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(() -> this.boss.spr.get_anim().stopWithStateAnims(), 400, null);
    }, 0, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var arg0Boss2: en.mob.boss.Collector = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 144.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 1000, null);
                this.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var fn2: (Void -> Dynamic) = function(): Dynamic { return nameBossTxt.alpha; };
        var fn3: (Void -> Float) = fn2;
        var fn5: ((Dynamic) -> Void) = function(nameBossTxt_cap: Dynamic): Void { nameBossTxt.alpha = cast(nameBossTxt_cap, Float); };
        fn = fn5;
        var _tween: Tween = Tweenie.inlineL357(tw2, fn3, fn, null, 1.0, 400.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        }, 2000, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, pr.Game.ME.curLevel.viewport.y, true);
    }, 0, null);
                this.cm.__add(function() {
        var getCdObject: ((Float) -> Void);
        var tw2: Tweenie = pr.Game.ME.tw;
        var fn3: (Void -> Dynamic) = function(): Dynamic { return nameBossTxt.alpha; };
        var fn5: (Void -> Float) = fn3;
        var fn: ((Dynamic) -> Void) = function(_setV: Dynamic): Void { nameBossTxt.alpha = cast(_setV, Float); };
        getCdObject = fn;
        var _tween: Tween = Tweenie.inlineL357(tw2, fn5, getCdObject, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 600, null);
                this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.setNemesisTarget(hero);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.unlockAi();
    }, 0, null);
                this.cm.__add(function(): Void {
        var fn6: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var fn: (Void -> Dynamic) = function(): Dynamic { return curLevelViewport.zoom; };
        var getCdObject: (Void -> Float) = fn;
        var fn4: ((Dynamic) -> Void) = function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); };
        fn6 = fn4;
        tw2.create_(getCdObject, fn6, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.setReady();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(167772160)) {
            pr.Game.ME.curLevel.fx.beamMeUpCollector(this.boss);
            pr.Game.ME.curLevel.fx.beamMeUpCollector(this.hero);
        }
        var flag: Bool;
        if (this.cd.fastCheck.exists(163577856)) {
            var cd2: Cooldown = this.cd;
            var cd3: Cooldown = this.cd;
            var value: Float = (0.1 + Math.random() * 0.19999999999999998) * cd3.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(180355072)) {
                flag2 = true;
            } else {
                cd2._setCd(180355072, value, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var boss2: en.mob.boss.Collector = this.boss;
            var bossRadius: Float = this.boss.radius;
            var value2: Float = (boss2.cx + boss2.xr) * 24.0 + Math.random() * bossRadius * (Std.random(2) * 2 - 1);
            var boss3: en.mob.boss.Collector = this.boss;
            var bossHei: Float = this.boss.hei;
            var p: HParticle = curLevelFx.playAnimOld("collectorElectricA", value2, (boss3.cy + boss3.yr) * 24.0 - Math.random() * bossHei, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.6, null, null);
            p.rotation = Math.random() * 6.28;
        }
    }
}
