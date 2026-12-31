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
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.UpgradeCell;

class StartCollectorFightAlt extends GameCinematic {
    public var hero: en.Hero;
    public var boss: en.mob.boss.Collector;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        this.boss = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 24919) : Array<en.mob.boss.Collector>)[0];
        hero.cancelVelocities();
        hero.resetTpItems();
        var cells: Array<UpgradeCell> = ([] : Array<UpgradeCell>);
        var i: Int = 0;
        var c: UpgradeCell;
        for (_ in 0...100) {
            c = new UpgradeCell(pr.Game.ME, true, cast 0, null);
            var me: pr.Game = pr.Game.ME;
            me.curLevel.scroller.addChildAt(c, Const.DP_ROOM_MAIN);
            cells.push(c);
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var smooth_blueGlow: Null<Bool> = null;
            var parent_blueGlow: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var blueGlow: HSprite = new HSprite(Assets.fx, "fxGlowBlue", n);
            if (parent_blueGlow != null) {
                parent_blueGlow.addChild(blueGlow);
            }
            var blueGlowPivot: SpritePivot = blueGlow.pivot;
            blueGlowPivot.centerFactorX = cast(centerFactorX, Float);
            blueGlowPivot.centerFactorY = cast(centerFactorY, Float);
            blueGlowPivot.usingFactor = true;
            blueGlowPivot.isUndefined = false;
            if (smooth_blueGlow != null) {
                blueGlow.smooth = smooth_blueGlow;
            }
            blueGlow.alpha = 0.5;
            blueGlow.blendMode = h2d.BlendMode.Add;
            blueGlow.scaleX = 0.5;
            blueGlow.scaleY = 0.5;
            c.addChildAt(blueGlow, 0);
        }
        hero.substractCells(hero.cells, true);
        if (this.boss != null) {
            for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var boss2: en.mob.boss.Collector = this.boss;
            if (boss2._infos == null) {
                boss2._infos = Data.mob.byId.get(boss2.type);
            }
            var nameBossTxt: Text = Assets.makeMedievalText(langT.get(boss2._infos.name, null), true, null, null);
            pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            var x: Float = Std.int(((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.x = x;
            var moved2827: Int = ((Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));
            nameBossTxt.y = moved2827 * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            if (!pr.Game.ME.isTraining()) {
                this.cm.__beginNewQueue();
                this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(hero, this.boss, cast 240, 2.0, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "walk");
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo((hero.cx + hero.xr) * 24.0 + 120.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 50.0, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Ah ah ah, te revoilà, comme je l'avais dit !", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "");
                this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
                this.cm.__add(function(): Void {
        hero.spr.get_anim().play("fuckOff", null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 1000, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Laisse moi te débarrasser de tes Cellules, mon bon ami...", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 0, "");
                this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("idleAbsorb", null, null).play("absorb", 99999, true);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 200, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function() {
        var playCustomSequence: AnimManager = hero.spr.get_anim().playCustomSequence("fear", 0, 6, null);
        playCustomSequence.playCustomSequence("fear", 4, 7, true);
        playCustomSequence.loop(null);
    }, 75, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        var langT: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var frames: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var getCdObject: CdInst = arg0Cd._getCdObject(507510784);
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
                arg0Cd.fastCheck.set(507510784, true);
                if (getCdObject != null) {
                    getCdObject.frames = frames;
                } else {
                    arg0Cd.cdList.push(new CdInst(507510784, frames));
                }
            }
            if (null != null) {
                if (frames <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    langT = arg0Cd._getCdObject(507510784);
                    if (langT == null) {
                        throw 'cannot bind onComplete(${507510784}): cooldown ${507510784} isn\'t running';
                    }
                    langT.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/cine/rtc_collector_absorb.wav", hxd.res.Sound), null, null, null).holdWhile(() -> this.cd.fastCheck.exists(507510784), true, 0.25, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 500, null);
                for (c in cells) {
                    this.cm.__add(function(): Void {
        var moved7056: Float = (hero.cx + hero.xr) * 24.0;
        var heroRadius: Float = hero.radius;
        var moved7127: Float = ((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + Math.random() * heroRadius * (Std.random(2) * 2 - 1));
        c.x = moved7056;
        c.y = moved7127;
        }, 0, null);
                    this.cm.__add(function(): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic { return c.cellScale; }, function(c_cap: Dynamic): Void { c.cellScale = cast(c_cap, Float); }, null, 1.0, null, 200.0);
        _tween.end(function(): Void {
        var rtMotion179Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion179Loader = hxd.Res.get_loader();
        rtMotion179Target.playEventAt(rtMotion179Loader.loadCache("sfx/cine/upgrade_invest.wav", hxd.res.Sound), c.x, c.y, null, null, null);
        var boss2: en.mob.boss.Collector = this.boss;
        var _tween: Tween = this.tw.create_(function(): Dynamic { return c.x; }, function(c_cap: Dynamic): Void {
        c.x = cast(c_cap, Float);
        }, null, (boss2.cx + boss2.xr) * 24.0 + 25 * this.boss.dir, null, (0.1 + Math.random() * 0.1) * 1000.0);
        var boss3: en.mob.boss.Collector = this.boss;

        _tween = this.tw.create_(function(): Dynamic { return c.y; }, function(c_cap: Dynamic): Void {
        c.y = cast(c_cap, Float);
        }, null, (boss3.cy + boss3.yr) * 24.0 - boss3.hei * 0.5 - 25.0, null, (0.1 + Math.random() * 0.1) * 1000.0);
        _tween.end(function(): Void {
        });
        _tween = this.tw.create_(function(): Dynamic { return c.cellScale; }, function(c_cap: Dynamic): Void { c.cellScale = cast(c_cap, Float); }, null, 0.0, null, 200.0);
        _tween.end(function() {
        if (c != null && c.parent != null) {
            c.parent.removeChild(c);
        }
        });
    });
        }, 0, null);
                    this.cm.__add(function(): Void {
        }, 20, null);
                }
                this.cm.__add(function(): Void {
        }, 400, null);
                this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (getCdObject in arg0Cd.cdList) {
            if (getCdObject.k == 507510784) {
                arg0Cd.cdList.remove(getCdObject);
                getCdObject.frames = 0.0;
                getCdObject.cb = null;
                arg0Cd.fastCheck.remove(getCdObject.k);
                break;
            }
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("idleAbsorb", null, null).reverse();
    }, 0, null);
                this.cm.__add(function(): Void {
        hero.spr.get_anim().play("stun", null, null).loop(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        hero.removeAllAffects(4);
    }, 0, null);
                this.cm.__add(function(): Void {
        var langT: CdInst;
        this.cd._setCd(163577856, 99999.0 * this.cd.baseFps, false, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 1000, null);
                this.cm.__add(function(): Void {
        this.boss.spr.get_anim().play("laugh", null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.boss.say(GetText.inlineL113(Lang.t, "Cette sensation... Je ne m'en lasse pas.", null), null, null, null);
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
                this.cm.__add(function(): Void {
        var langT: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var frames: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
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
            if (null != null) {
                if (frames <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    langT = arg0Cd._getCdObject(167772160);
                    if (langT == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    langT.cb = null;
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
        this.cm.__addParallel(function(): Void { hero.spr.get_anim().play("travolta", null, null); }, 300, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var cdInst: tool.Cooldown.ToolCdInst;
        ((this).boss.cd)._setF(526385152, 99999.0 * (this).boss.cd.baseFps, false);
        }, 600, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound), null, null, null);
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
        this.boss.cd._unsetK(526385152);
    }, 0, null);
                this.cm.__add(function(): Void {
        var roomAt: Room;
        var levelMap: LevelMap;
        var roomAt2: Room;
        var levelMap2: LevelMap;
        var room: Room;
        var me: LevelMap;
        var room2: Room;
        var levelMap3: LevelMap;
        var room3: Room;
        var levelMap4: LevelMap;
        var room4: Room;
        var levelMap5: LevelMap;
        var room5: Room;
        var levelMap6: LevelMap;
                var x: Room;
        var levelMap7: LevelMap;
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var bossSelf: en.mob.boss.Collector = arg0Boss;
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
        var marker: Marker = roomAt.getMarker("CustomSpot", "spawnBoss" + arg0Boss.phase);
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
        var marker2: Marker = roomAt2.getMarker("CustomSpot", "spawnHero" + arg0Boss.phase);
        arg0Boss._level.viewport.stopTracking();
        var rtMotion1371Target = arg0Boss._level.lAudio;
        var rtMotion1371Loader = hxd.Res.get_loader();
        rtMotion1371Target.playEvent(rtMotion1371Loader.loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound), null, null, null);
        var gameHero: en.Hero = arg0Boss._level.game.hero;
        gameHero.setPosCase((((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).x + marker2.cx), ((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).y + marker2.cy, null, null);
        arg0Boss.setPosCase((((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).x + marker.cx), ((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).y + marker.cy, null, null);
        for (entitiesByCla in (cast arg0Boss._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
            entitiesByCla.setPosCase(((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).x + marker2.cx, ((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).y + marker2.cy, null, null);
        }
        arg0Boss._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
        arg0Boss._level.delayer.addS(null, function(): Void {
        bossSelf.set_sprAlpha(1.0);
        bossSelf._level.game.hero.set_sprAlpha(1.0);
        }, 0.1);
        arg0Boss._level.delayer.addS(null, function(): Void {
        switch ((bossSelf.phase)) {
            case 1:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
            case 2:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
            case 3:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
            case 4:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
            default:
                throw "There is no phase " + bossSelf.phase + " during Collector Fight";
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
        var _tween: Tween = this.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(this_: Dynamic): Void { nameBossTxt.alpha = cast(this_, Float); }, null, 1.0, null, 400.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        }, 2000, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, pr.Game.ME.curLevel.viewport.y, true);
    }, 0, null);
                this.cm.__add(function(): Void {
        (pr.Game.ME.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(_setV: Dynamic): Void { nameBossTxt.alpha = cast(_setV, Float); }, null, 0.0, null, 600.0)).end(nameBossTxt.remove);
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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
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
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo((hero.cx + hero.xr) * 24.0 + 120.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 50.0, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var langT: CdInst;
        this.cd._setCd(163577856, 5.0 * this.cd.baseFps, false, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 1000, null);
                this.cm.__add(function(): Void {
        Audio.ME.overrideMusic(tool.MusicManager.get("boss_collector1_loop", null), tool.MusicManager.get("boss_collector1_intro", null), null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var langT: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var frames: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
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
            if (null != null) {
                if (frames <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    langT = arg0Cd._getCdObject(167772160);
                    if (langT == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    langT.cb = null;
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
        this.cm.__addParallel(function(): Void { hero.spr.get_anim().play("travolta", null, null); }, 300, null);
        }, 0, null);
                this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var cdInst: tool.Cooldown.ToolCdInst;
        ((this).boss.cd)._setF(526385152, 99999.0 * (this).boss.cd.baseFps, false);
        }, 600, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound), null, null, null);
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
        this.boss.cd._unsetK(526385152);
    }, 0, null);
                this.cm.__add(function(): Void {
        var roomAt: Room;
        var levelMap: LevelMap;
        var roomAt2: Room;
        var levelMap2: LevelMap;
        var room: Room;
        var me: LevelMap;
        var room2: Room;
        var levelMap3: LevelMap;
        var room3: Room;
        var levelMap4: LevelMap;
        var room4: Room;
        var levelMap5: LevelMap;
        var room5: Room;
        var levelMap6: LevelMap;
                var x: Room;
        var levelMap7: LevelMap;
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var bossSelf: en.mob.boss.Collector = arg0Boss;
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
        var marker: Marker = roomAt.getMarker("CustomSpot", "spawnBoss" + arg0Boss.phase);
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
        var marker2: Marker = roomAt2.getMarker("CustomSpot", "spawnHero" + arg0Boss.phase);
        arg0Boss._level.viewport.stopTracking();
        var rtMotion1371Target = arg0Boss._level.lAudio;
        var rtMotion1371Loader = hxd.Res.get_loader();
        rtMotion1371Target.playEvent(rtMotion1371Loader.loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound), null, null, null);
        var gameHero: en.Hero = arg0Boss._level.game.hero;
        gameHero.setPosCase((((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).x + marker2.cx), ((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).y + marker2.cy, null, null);
        arg0Boss.setPosCase((((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).x + marker.cx), ((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).y + marker.cy, null, null);
        for (entitiesByCla in (cast arg0Boss._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
            entitiesByCla.setPosCase(((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).x + marker2.cx, ((arg0Boss._level == null ? null : (arg0Boss._level == null ? null : arg0Boss._level.map).getRoomAt(arg0Boss.cx, arg0Boss.cy))).y + marker2.cy, null, null);
        }
        arg0Boss._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
        arg0Boss._level.delayer.addS(null, function(): Void {
        bossSelf.set_sprAlpha(1.0);
        bossSelf._level.game.hero.set_sprAlpha(1.0);
        }, 0.1);
        arg0Boss._level.delayer.addS(null, function(): Void {
        switch ((bossSelf.phase)) {
            case 1:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
            case 2:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
            case 3:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
            case 4:
                bossSelf._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
            default:
                throw "There is no phase " + bossSelf.phase + " during Collector Fight";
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
        var _tween: Tween = this.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(this_: Dynamic): Void { nameBossTxt.alpha = cast(this_, Float); }, null, 1.0, null, 400.0);
        }, 0, null);
                this.cm.__add(function(): Void {
        }, 2000, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, pr.Game.ME.curLevel.viewport.y, true);
    }, 0, null);
                this.cm.__add(function(): Void {
        (pr.Game.ME.tw.create_(function(): Dynamic { return nameBossTxt.alpha; }, function(_setV: Dynamic): Void { nameBossTxt.alpha = cast(_setV, Float); }, null, 0.0, null, 600.0)).end(nameBossTxt.remove);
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
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(obj: Dynamic): Void { curLevelViewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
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
        if (this.cd.fastCheck.exists(507510784)) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.2 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(574619648)) {
                flag2 = true;
            } else {
                var value2: Float;
                cd2._setCd(574619648, value, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var boss3: en.mob.boss.Collector = this.boss;
            var boss2: en.mob.boss.Collector = this.boss;
            var hero3: en.Hero = this.hero;
            var hero2: en.Hero = this.hero;
            var heroRadius: Float = this.hero.radius;
            pr.Game.ME.curLevel.fx.lightningBolt((boss3.cx + boss3.xr) * 24.0 + 25 * this.boss.dir, (boss2.cy + boss2.yr) * 24.0 - boss2.hei * 0.5 - 25.0, (hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + Math.random() * heroRadius * (Std.random(2) * 2 - 1), 5.0, cast(Text.COLORS.get("CE"), Int), 2740223, cast 1, true, false);
        }
        var flag3: Bool;
        if (this.cd.fastCheck.exists(163577856)) {
            var cd3: Cooldown = this.cd;
            var cd4: Cooldown = this.cd;
            var value3: Float = (0.1 + Math.random() * 0.19999999999999998) * cd4.baseFps;
            var flag4: Bool;
            if (cd3.fastCheck.exists(180355072)) {
                flag4 = true;
            } else {
                var value4: Float;
                cd3._setCd(180355072, value3, false, null);
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var boss4: en.mob.boss.Collector = this.boss;
            var bossRadius: Float = this.boss.radius;
            var value5: Float = (boss4.cx + boss4.xr) * 24.0 + Math.random() * bossRadius * (Std.random(2) * 2 - 1);
            var boss5: en.mob.boss.Collector = this.boss;
            var bossHei: Float = this.boss.hei;
            var p: HParticle = curLevelFx.playAnimOld("collectorElectricA", value5, (boss5.cy + boss5.yr) * 24.0 - Math.random() * bossHei, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.6, null, null);
            p.rotation = Math.random() * 6.28;
        }
    }
}
