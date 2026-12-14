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

enum __ClosureCtx_6946 {
    Ctx(arg0: en.Hero, arg1: StartCollectorFight);
}

enum __ClosureCtx_6949 {
    Ctx(arg0: StartCollectorFight, arg1: Text);
}

class StartCollectorFight extends GameCinematic {
    public var hero: en.Hero;
    public var boss: en.mob.boss.Collector;

    public function new(hero: en.Hero) {
        var var16: (Void -> Float);
        var var18: ((Float) -> Void);
        var var74: Int;
        var var89: Int;
        super();
        this.hero = hero;
        this.boss = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 24919) : Array<Dynamic>)[0];
        var tw3: Tweenie = this.tw;
        var var15: (Void -> Dynamic) = () -> this.bars;
        if (var15 == null) {
            var16 = null;
        } else {
            var16 = () -> cast(var15(), Float);
        }
        var var17: ((Dynamic) -> Void) = (_setV) -> this.bars = cast(_setV, Float);
        var18 = var17;
        tw3.terminate_(var16, var18, false);
        this.bars = 1.0;
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null) {
            for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var boss2: en.mob.boss.Collector = this.boss;
            if (boss2._infos == null) {
                boss2._infos = Data.mob.byId.get(boss2.type);
            }
            var name: String = langT.get(boss2._infos.name, null);
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var74 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var74 = hxd.Window.getInstance().get_width();
            }
            var var83: Int = Std.int(var74 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.posChanged = true;
            nameBossTxt.x = var83;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var89 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var89 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt.posChanged = true;
            nameBossTxt.y = var89 * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            if (!pr.Game.ME.isTraining()) {
                this.cm.__beginNewQueue();
                this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(163577856);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(163577856, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(163577856, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(163577856);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${163577856}): cooldown ${163577856} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(__anon_15882, 1000, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("laugh", null, null), 0, null);
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Cette sensation... Incroyable.", null), null, null, null), 0, null);
                this.cm.__add(__anon_15885, 0, "");
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Je ne me suis pas senti aussi bien depuis une éternité !", null), null, null, null), 0, null);
                this.cm.__add(__anon_15887, 0, "");
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Sois gentil et ramènes en plus...  Je vais te montrer la sortie !", null), null, null, null), 0, null);
                this.cm.__add(__anon_15889, 0, "");
                this.cm.__add(() -> this.closeAllSays(), 0, null);
                this.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("boss_collector1_loop", null), tool.MusicManager.get("boss_collector1_intro", null), null), 0, null);
                this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(167772160);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(167772160, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(167772160, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(167772160);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().stopWithStateAnims(), 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("teleport", null, null).loop(null), 0, null);
                this.cm.__add((__anon_15895).bind(__ClosureCtx_6946.Ctx(hero, this)), 0, null);
                this.cm.__add((__anon_15897).bind(__ClosureCtx_6946.Ctx(hero, this)), 0, null);
                this.cm.__add(() -> this.cm.__addParallel((__anon_15900).bind(this), 600, null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
                this.cm.__add(__anon_15902, 2000, null);
                this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (var8 in arg0Cd.cdList) {
            if (var8.k == 163577856) {
                arg0Cd.cdList.remove(var8);
                var8.frames = 0.0;
                var8.cb = null;
                arg0Cd.fastCheck.remove(var8.k);
                break;
            }
        }
    }, 0, null);
                this.cm.__add(function() {
        var bossCd: tool.Cooldown = this.boss.cd;
        var get2: tool.Cooldown.CdInst = bossCd.fastCheck.get(526385152);
        if (get2 != null) {
            bossCd.cdList.remove(get2);
            get2.frames = 0.0;
            bossCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
                this.cm.__add(function() {
        var var5: Room;
        var var7: LevelMap;
        var var49: Room;
        var var51: LevelMap;
        var var69: Room;
        var var71: LevelMap;
        var var79: Room;
        var var81: LevelMap;
        var var90: Room;
        var var92: LevelMap;
        var var100: Room;
        var var102: LevelMap;
        var var118: Room;
        var var120: LevelMap;
        var var126: Int;
        var var128: Room;
        var var130: LevelMap;
        var arg0Boss: en.mob.boss.Collector = this.boss;
        if (arg0Boss._level == null) {
            var5 = null;
        } else {
            if (arg0Boss._level == null) {
                var7 = null;
            } else {
                var7 = arg0Boss._level.map;
            }
            var5 = var7.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker: Marker = var5.getMarker("CustomSpot", "spawnBoss" + arg0Boss.phase);
        if (arg0Boss._level == null) {
            var49 = null;
        } else {
            if (arg0Boss._level == null) {
                var51 = null;
            } else {
                var51 = arg0Boss._level.map;
            }
            var49 = var51.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker2: Marker = var49.getMarker("CustomSpot", "spawnHero" + arg0Boss.phase);
        arg0Boss._level.viewport.stopTracking();
        arg0Boss._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var gameHero: en.Hero = arg0Boss._level.game.hero;
        if (arg0Boss._level == null) {
            var69 = null;
        } else {
            if (arg0Boss._level == null) {
                var71 = null;
            } else {
                var71 = arg0Boss._level.map;
            }
            var69 = var71.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var var77: Int = var69.x + marker2.cx;
        if (arg0Boss._level == null) {
            var79 = null;
        } else {
            if (arg0Boss._level == null) {
                var81 = null;
            } else {
                var81 = arg0Boss._level.map;
            }
            var79 = var81.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        gameHero.setPosCase(var77, var79.y + marker2.cy, null, null);
        if (arg0Boss._level == null) {
            var90 = null;
        } else {
            if (arg0Boss._level == null) {
                var92 = null;
            } else {
                var92 = arg0Boss._level.map;
            }
            var90 = var92.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var var98: Int = var90.x + marker.cx;
        if (arg0Boss._level == null) {
            var100 = null;
        } else {
            if (arg0Boss._level == null) {
                var102 = null;
            } else {
                var102 = arg0Boss._level.map;
            }
            var100 = var102.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        arg0Boss.setPosCase(var98, var100.y + marker.cy, null, null);
        for (var32 in (cast arg0Boss._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
            if (arg0Boss._level == null) {
                var118 = null;
            } else {
                if (arg0Boss._level == null) {
                    var120 = null;
                } else {
                    var120 = arg0Boss._level.map;
                }
                var118 = var120.getRoomAt(arg0Boss.cx, arg0Boss.cy);
            }
            var126 = var118.x + marker2.cx;
            if (arg0Boss._level == null) {
                var128 = null;
            } else {
                if (arg0Boss._level == null) {
                    var130 = null;
                } else {
                    var130 = arg0Boss._level.map;
                }
                var128 = var130.getRoomAt(arg0Boss.cx, arg0Boss.cy);
            }
            var32.setPosCase(var126, var128.y + marker2.cy, null, null);
        }
        arg0Boss._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
        arg0Boss._level.delayer.addS(null, (__anon_15906).bind(arg0Boss), 0.1);
        arg0Boss._level.delayer.addS(null, (__anon_15907).bind(arg0Boss), 0.25);
    }, 0, null);
                this.cm.__add(() -> this.cm.__addParallel(() -> this.boss.spr.get_anim().stopWithStateAnims(), 400, null), 0, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var arg0Boss2: en.mob.boss.Collector = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 144.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5, null);
    }, 0, null);
                this.cm.__add(__anon_15911, 1000, null);
                this.cm.__add((__anon_15912).bind(__ClosureCtx_6949.Ctx(this, nameBossTxt)), 0, null);
                this.cm.__add(__anon_15915, 2000, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, pr.Game.ME.curLevel.viewport.y, true), 0, null);
                this.cm.__add(function() {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var tw2: Tweenie = pr.Game.ME.tw;
        var var5: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> nameBossTxt.alpha = cast(_setV, Float);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    }, 0, null);
                this.cm.__add(__anon_15920, 600, null);
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "C’est l’heure de la piqûre !", null), null, null, null), 0, null);
                this.cm.__add(__anon_15922, 0, "");
                this.cm.__add(() -> this.closeAllSays(), 0, null);
                this.cm.__add(() -> HUD.ME.show(null), 0, null);
                this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
                this.cm.__add(() -> this.boss.unlockAi(), 0, null);
                this.cm.__add(__anon_15927, 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
                this.cm.__add(() -> this.boss.setReady(), 0, null);
                this.cm.__add(() -> this.destroyed = true, 0, null);
            } else {
                this.cm.__beginNewQueue();
                this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(163577856);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(163577856, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(163577856, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(163577856);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${163577856}): cooldown ${163577856} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(__anon_15934, 1000, null);
                this.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("boss_collector1_loop", null), tool.MusicManager.get("boss_collector1_intro", null), null), 0, null);
                this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(167772160);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(167772160, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(167772160, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(167772160);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().stopWithStateAnims(), 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("teleport", null, null).loop(null), 0, null);
                this.cm.__add((__anon_15939).bind(__ClosureCtx_6946.Ctx(hero, this)), 0, null);
                this.cm.__add((__anon_15941).bind(__ClosureCtx_6946.Ctx(hero, this)), 0, null);
                this.cm.__add(() -> this.cm.__addParallel((__anon_15944).bind(this), 600, null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
                this.cm.__add(__anon_15946, 2000, null);
                this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (var8 in arg0Cd.cdList) {
            if (var8.k == 163577856) {
                arg0Cd.cdList.remove(var8);
                var8.frames = 0.0;
                var8.cb = null;
                arg0Cd.fastCheck.remove(var8.k);
                break;
            }
        }
    }, 0, null);
                this.cm.__add(function() {
        var bossCd: tool.Cooldown = this.boss.cd;
        var get2: tool.Cooldown.CdInst = bossCd.fastCheck.get(526385152);
        if (get2 != null) {
            bossCd.cdList.remove(get2);
            get2.frames = 0.0;
            bossCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
                this.cm.__add(function() {
        var var5: Room;
        var var7: LevelMap;
        var var49: Room;
        var var51: LevelMap;
        var var69: Room;
        var var71: LevelMap;
        var var79: Room;
        var var81: LevelMap;
        var var90: Room;
        var var92: LevelMap;
        var var100: Room;
        var var102: LevelMap;
        var var118: Room;
        var var120: LevelMap;
        var var126: Int;
        var var128: Room;
        var var130: LevelMap;
        var arg0Boss: en.mob.boss.Collector = this.boss;
        if (arg0Boss._level == null) {
            var5 = null;
        } else {
            if (arg0Boss._level == null) {
                var7 = null;
            } else {
                var7 = arg0Boss._level.map;
            }
            var5 = var7.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker: Marker = var5.getMarker("CustomSpot", "spawnBoss" + arg0Boss.phase);
        if (arg0Boss._level == null) {
            var49 = null;
        } else {
            if (arg0Boss._level == null) {
                var51 = null;
            } else {
                var51 = arg0Boss._level.map;
            }
            var49 = var51.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var marker2: Marker = var49.getMarker("CustomSpot", "spawnHero" + arg0Boss.phase);
        arg0Boss._level.viewport.stopTracking();
        arg0Boss._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_golem_tprelease.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var gameHero: en.Hero = arg0Boss._level.game.hero;
        if (arg0Boss._level == null) {
            var69 = null;
        } else {
            if (arg0Boss._level == null) {
                var71 = null;
            } else {
                var71 = arg0Boss._level.map;
            }
            var69 = var71.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var var77: Int = var69.x + marker2.cx;
        if (arg0Boss._level == null) {
            var79 = null;
        } else {
            if (arg0Boss._level == null) {
                var81 = null;
            } else {
                var81 = arg0Boss._level.map;
            }
            var79 = var81.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        gameHero.setPosCase(var77, var79.y + marker2.cy, null, null);
        if (arg0Boss._level == null) {
            var90 = null;
        } else {
            if (arg0Boss._level == null) {
                var92 = null;
            } else {
                var92 = arg0Boss._level.map;
            }
            var90 = var92.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        var var98: Int = var90.x + marker.cx;
        if (arg0Boss._level == null) {
            var100 = null;
        } else {
            if (arg0Boss._level == null) {
                var102 = null;
            } else {
                var102 = arg0Boss._level.map;
            }
            var100 = var102.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        arg0Boss.setPosCase(var98, var100.y + marker.cy, null, null);
        for (var32 in (cast arg0Boss._level.entitiesByClass.get(21201) : Array<en.inter.ItemDrop>)) {
            if (arg0Boss._level == null) {
                var118 = null;
            } else {
                if (arg0Boss._level == null) {
                    var120 = null;
                } else {
                    var120 = arg0Boss._level.map;
                }
                var118 = var120.getRoomAt(arg0Boss.cx, arg0Boss.cy);
            }
            var126 = var118.x + marker2.cx;
            if (arg0Boss._level == null) {
                var128 = null;
            } else {
                if (arg0Boss._level == null) {
                    var130 = null;
                } else {
                    var130 = arg0Boss._level.map;
                }
                var128 = var130.getRoomAt(arg0Boss.cx, arg0Boss.cy);
            }
            var32.setPosCase(var126, var128.y + marker2.cy, null, null);
        }
        arg0Boss._level.fx.customMask(13756415, 1.0, 0.25, 0.4, 0.2, false);
        arg0Boss._level.delayer.addS(null, (__anon_15950).bind(arg0Boss), 0.1);
        arg0Boss._level.delayer.addS(null, (__anon_15951).bind(arg0Boss), 0.25);
    }, 0, null);
                this.cm.__add(() -> this.cm.__addParallel(() -> this.boss.spr.get_anim().stopWithStateAnims(), 400, null), 0, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var arg0Boss2: en.mob.boss.Collector = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 144.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5, null);
    }, 0, null);
                this.cm.__add(__anon_15955, 1000, null);
                this.cm.__add((__anon_15956).bind(__ClosureCtx_6949.Ctx(this, nameBossTxt)), 0, null);
                this.cm.__add(__anon_15959, 2000, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo(pr.Game.ME.curLevel.viewport.x, pr.Game.ME.curLevel.viewport.y, true), 0, null);
                this.cm.__add(function() {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var tw2: Tweenie = pr.Game.ME.tw;
        var var5: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> nameBossTxt.alpha = cast(_setV, Float);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    }, 0, null);
                this.cm.__add(__anon_15964, 600, null);
                this.cm.__add(() -> HUD.ME.show(null), 0, null);
                this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
                this.cm.__add(() -> this.boss.unlockAi(), 0, null);
                this.cm.__add(__anon_15968, 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
                this.cm.__add(() -> this.boss.setReady(), 0, null);
                this.cm.__add(() -> this.destroyed = true, 0, null);
            }
        }
    }

    public override function postUpdate(): Void {
        var var16: Bool;
        var var60: Float;
        var var19: CdInst;
        var var79: CdInst;
        var var91: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(167772160)) {
            pr.Game.ME.curLevel.fx.beamMeUpCollector(this.boss);
            pr.Game.ME.curLevel.fx.beamMeUpCollector(this.hero);
        }
        if (this.cd.fastCheck.exists(163577856)) {
            var cd2: Cooldown = this.cd;
            var var53: Float = (0.1 + Math.random() * 0.19999999999999998) * this.cd.baseFps;
            if (cd2.fastCheck.exists(180355072)) {
                var16 = true;
            } else {
                var60 = Math.ffloor(var53 * 1000.0) / 1000.0;
                var19 = cd2._getCdObject(180355072);
                if (var19 == null || var60 >= var19.frames || !false) {
                    if (var60 <= 0.0) {
                        if (var19 != null) {
                            cd2.cdList.remove(var19);
                            var19.frames = 0.0;
                            var19.cb = null;
                            cd2.fastCheck.remove(var19.k);
                        }
                    } else {
                        cd2.fastCheck.set(180355072, true);
                        if (var19 != null) {
                            var19.frames = var60;
                        } else {
                            cd2.cdList.push(new CdInst(180355072, var60));
                        }
                    }
                    if (null != null) {
                        if (var60 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var79 = cd2._getCdObject(180355072);
                            if (var79 == null) {
                                throw 'cannot bind onComplete(${180355072}): cooldown ${180355072} isn\'t running';
                            }
                            var79.cb = null;
                        }
                    }
                }
                var16 = false;
            }
            var91 = !var16;
        } else {
            var91 = false;
        }
        if (var91) {
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var boss2: en.mob.boss.Collector = this.boss;
            var bossRadius: Float = this.boss.radius;
            var var114: Float = (boss2.cx + boss2.xr) * 24.0 + Math.random() * bossRadius * (Std.random(2) * 2 - 1);
            var boss3: en.mob.boss.Collector = this.boss;
            var bossHei: Float = this.boss.hei;
            var p: HParticle = curLevelFx.playAnimOld("collectorElectricA", var114, (boss3.cy + boss3.yr) * 24.0 - Math.random() * bossHei, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.6, null, null);
            p.rotation = Math.random() * 6.28;
        }
    }

    public static function __anon_15882(): Void {
    }

    public static function __anon_15885(): Void {
    }

    public static function __anon_15887(): Void {
    }

    public static function __anon_15889(): Void {
    }

    public static function __anon_15895(hero: __ClosureCtx_6946): Void {
        (switch (hero) { case __ClosureCtx_6946.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6946.Ctx(__param, _): __param; })), 200, null);
    }

    public static function __anon_15897(hero: __ClosureCtx_6946): Void {
        (switch (hero) { case __ClosureCtx_6946.Ctx(_, __param): __param; }).cm.__addParallel(() -> (switch (hero) { case __ClosureCtx_6946.Ctx(__param, _): __param; }).spr.get_anim().play("travolta", null, null), 300, null);
    }

    public static function __anon_15900(arg0: StartCollectorFight): Void {
        var cdInst: tool.Cooldown.CdInst;
        var bossCd: tool.Cooldown = arg0.boss.cd;
        var var20: Float = Math.ffloor(99999.0 * arg0.boss.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = bossCd.fastCheck.get(526385152);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    bossCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    bossCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(526385152, var20);
                    bossCd.fastCheck.set(526385152, cdInst);
                    bossCd.cdList.push(cdInst);
                }
            }
        }
    }

    public static function __anon_15902(): Void {
    }

    public static function __anon_15906(arg0: en.mob.boss.Collector): Void {
        arg0.set_sprAlpha(1.0);
        arg0._level.game.hero.set_sprAlpha(1.0);
    }

    public static function __anon_15907(arg0: en.mob.boss.Collector): Void {
        var arg0Phase: Int = arg0.phase;
        switch (arg0Phase) {
            case 1:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
            case 2:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
            case 3:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
            case 4:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
            default:
                throw "There is no phase " + arg0.phase + " during Collector Fight";
        }
    }

    public static function __anon_15911(): Void {
    }

    public static function __anon_15912(arg0: __ClosureCtx_6949): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_6949.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6949.Ctx(_, __param): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt) -> (switch (arg0) { case __ClosureCtx_6949.Ctx(_, __param): __param; }).alpha = cast(nameBossTxt, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_15915(): Void {
    }

    public static function __anon_15920(): Void {
    }

    public static function __anon_15922(): Void {
    }

    public static function __anon_15927(): Void {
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
    }

    public static function __anon_15934(): Void {
    }

    public static function __anon_15939(hero: __ClosureCtx_6946): Void {
        (switch (hero) { case __ClosureCtx_6946.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6946.Ctx(__param, _): __param; })), 200, null);
    }

    public static function __anon_15941(hero: __ClosureCtx_6946): Void {
        (switch (hero) { case __ClosureCtx_6946.Ctx(_, __param): __param; }).cm.__addParallel(() -> (switch (hero) { case __ClosureCtx_6946.Ctx(__param, _): __param; }).spr.get_anim().play("travolta", null, null), 300, null);
    }

    public static function __anon_15944(arg0: StartCollectorFight): Void {
        var cdInst: tool.Cooldown.CdInst;
        var bossCd: tool.Cooldown = arg0.boss.cd;
        var var20: Float = Math.ffloor(99999.0 * arg0.boss.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = bossCd.fastCheck.get(526385152);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    bossCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    bossCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(526385152, var20);
                    bossCd.fastCheck.set(526385152, cdInst);
                    bossCd.cdList.push(cdInst);
                }
            }
        }
    }

    public static function __anon_15946(): Void {
    }

    public static function __anon_15950(arg0: en.mob.boss.Collector): Void {
        arg0.set_sprAlpha(1.0);
        arg0._level.game.hero.set_sprAlpha(1.0);
    }

    public static function __anon_15951(arg0: en.mob.boss.Collector): Void {
        var arg0Phase: Int = arg0.phase;
        switch (arg0Phase) {
            case 1:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom1"));
            case 2:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom2"));
            case 3:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("ObsRoom3"));
            case 4:
                arg0._level.lDisp.loadRenderConf(Data.biome.byId.get("Observatory"));
            default:
                throw "There is no phase " + arg0.phase + " during Collector Fight";
        }
    }

    public static function __anon_15955(): Void {
    }

    public static function __anon_15956(arg0: __ClosureCtx_6949): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_6949.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6949.Ctx(_, __param): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt) -> (switch (arg0) { case __ClosureCtx_6949.Ctx(_, __param): __param; }).alpha = cast(nameBossTxt, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_15959(): Void {
    }

    public static function __anon_15964(): Void {
    }

    public static function __anon_15968(): Void {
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
    }
}
