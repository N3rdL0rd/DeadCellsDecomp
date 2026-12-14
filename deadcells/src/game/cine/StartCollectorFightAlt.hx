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

enum __ClosureCtx_6954 {
    Ctx(arg0: en.Hero, arg1: StartCollectorFightAlt);
}

enum __ClosureCtx_6959 {
    Ctx(arg0: en.Hero, arg1: UpgradeCell);
}

enum __ClosureCtx_6961 {
    Ctx(arg0: StartCollectorFightAlt, arg1: UpgradeCell);
}

enum __ClosureCtx_6965 {
    Ctx(arg0: Text, arg1: StartCollectorFightAlt);
}

class StartCollectorFightAlt extends GameCinematic {
    public var hero: en.Hero;
    public var boss: en.mob.boss.Collector;

    public function new(hero: en.Hero) {
        var c: UpgradeCell;
        var var119: Int;
        var var134: Int;
        super();
        this.hero = hero;
        this.boss = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 24919) : Array<Dynamic>)[0];
        hero.cancelVelocities();
        hero.resetTpItems();
        var cells: Array<UpgradeCell> = ([] : Array<UpgradeCell>);
        var i: Int = 0;
        while (i < 100) {
            i++;
            c = new UpgradeCell(pr.Game.ME, true, cast 0, null);
            var var71: pr.Game = pr.Game.ME;
            var curLevel2: pr.Level = var71.curLevel;
            var71.curLevel.scroller.addChildAt(c, Const.DP_ROOM_MAIN);
            cells.push(c);
            var var73: Null<Int> = 0;
            var var75: Null<Float> = 0.5;
            var var25: Null<Float> = 0.5;
            if (var25 == null) {
                var25 = 0.0;
            }
            if (var75 == null) {
                var75 = 0.0;
            }
            if (var73 == null) {
                var73 = 0;
            }
            var blueGlow: HSprite = new HSprite(Assets.fx, "fxGlowBlue", var73, null);
            if (null != null) {
                null.addChild(blueGlow);
            }
            var blueGlowPivot: SpritePivot = blueGlow.pivot;
            blueGlowPivot.centerFactorX = cast(var75, Float);
            blueGlowPivot.centerFactorY = cast(var25, Float);
            blueGlowPivot.usingFactor = true;
            blueGlowPivot.isUndefined = false;
            if (null != null) {
                blueGlow.smooth = null;
            }
            blueGlow.alpha = 0.5;
            blueGlow.blendMode = h2d.BlendMode.Add;
            blueGlow.posChanged = true;
            blueGlow.scaleX = 0.5;
            blueGlow.posChanged = true;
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
            var name: String = langT.get(boss2._infos.name, null);
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var119 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var119 = hxd.Window.getInstance().get_width();
            }
            var var128: Int = Std.int(var119 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.posChanged = true;
            nameBossTxt.x = var128;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var134 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var134 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt.posChanged = true;
            nameBossTxt.y = var134 * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            if (!pr.Game.ME.isTraining()) {
                this.cm.__beginNewQueue();
                this.cm.__add(() -> this.heroWalkUntilEntity(hero, this.boss, cast 240, 2.0, null), 0, null);
                this.cm.__add(__anon_15981, 0, "walk");
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo((hero.cx + hero.xr) * 24.0 + 120.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 50.0, null), 0, null);
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Ah ah ah, te revoilà, comme je l'avais dit !", null), null, null, null), 0, null);
                this.cm.__add(__anon_15984, 0, "");
                this.cm.__add(() -> this.closeAllSays(), 0, null);
                this.cm.__add(() -> hero.spr.get_anim().play("fuckOff", null, null), 0, null);
                this.cm.__add(__anon_15987, 1000, null);
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Laisse moi te débarrasser de tes Cellules, mon bon ami...", null), null, null, null), 0, null);
                this.cm.__add(__anon_15989, 0, "");
                this.cm.__add(() -> this.closeAllSays(), 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("idleAbsorb", null, null).play("absorb", 99999, true), 0, null);
                this.cm.__add(__anon_15992, 200, null);
                this.cm.__add((__anon_15993).bind(__ClosureCtx_6954.Ctx(hero, this)), 0, null);
                this.cm.__add(function() {
        var langT: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(507510784);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(507510784, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(507510784, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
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
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_absorb.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(() -> this.cd.fastCheck.exists(507510784), true, 0.25, null), 0, null);
                this.cm.__add(__anon_15998, 500, null);
                for (c in cells) {
                    this.cm.__add((__anon_15999).bind(__ClosureCtx_6959.Ctx(hero, c)), 0, null);
                    this.cm.__add((__anon_16000).bind(__ClosureCtx_6961.Ctx(this, c)), 0, null);
                    this.cm.__add(__anon_16012, 20, null);
                }
                this.cm.__add(__anon_16013, 400, null);
                this.cm.__add(function() {
        var arg0Cd: Cooldown = this.cd;
        for (var8 in arg0Cd.cdList) {
            if (var8.k == 507510784) {
                arg0Cd.cdList.remove(var8);
                var8.frames = 0.0;
                var8.cb = null;
                arg0Cd.fastCheck.remove(var8.k);
                break;
            }
        }
    }, 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("idleAbsorb", null, null).reverse(), 0, null);
                this.cm.__add(() -> hero.spr.get_anim().play("stun", null, null).loop(null), 0, null);
                this.cm.__add(() -> hero.removeAllAffects(4), 0, null);
                this.cm.__add(function() {
        var langT: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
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
                    langT = arg0Cd._getCdObject(163577856);
                    if (langT == null) {
                        throw 'cannot bind onComplete(${163577856}): cooldown ${163577856} isn\'t running';
                    }
                    langT.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(__anon_16019, 1000, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("laugh", null, null), 0, null);
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Cette sensation... Je ne m'en lasse pas.", null), null, null, null), 0, null);
                this.cm.__add(__anon_16022, 0, "");
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Je ne me suis pas senti aussi bien depuis une éternité !", null), null, null, null), 0, null);
                this.cm.__add(__anon_16024, 0, "");
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "Sois gentil et ramènes en plus...  Je vais te montrer la sortie !", null), null, null, null), 0, null);
                this.cm.__add(__anon_16026, 0, "");
                this.cm.__add(() -> this.closeAllSays(), 0, null);
                this.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("boss_collector1_loop", null), tool.MusicManager.get("boss_collector1_intro", null), null), 0, null);
                this.cm.__add(function() {
        var langT: CdInst;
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
                    langT = arg0Cd._getCdObject(167772160);
                    if (langT == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    langT.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().stopWithStateAnims(), 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("teleport", null, null).loop(null), 0, null);
                this.cm.__add((__anon_16032).bind(__ClosureCtx_6954.Ctx(hero, this)), 0, null);
                this.cm.__add((__anon_16034).bind(__ClosureCtx_6954.Ctx(hero, this)), 0, null);
                this.cm.__add(() -> this.cm.__addParallel((__anon_16037).bind(this), 600, null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
                this.cm.__add(__anon_16039, 2000, null);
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
        arg0Boss._level.delayer.addS(null, (__anon_16043).bind(arg0Boss), 0.1);
        arg0Boss._level.delayer.addS(null, (__anon_16044).bind(arg0Boss), 0.25);
    }, 0, null);
                this.cm.__add(() -> this.cm.__addParallel(() -> this.boss.spr.get_anim().stopWithStateAnims(), 400, null), 0, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var arg0Boss2: en.mob.boss.Collector = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 144.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5, null);
    }, 0, null);
                this.cm.__add(__anon_16048, 1000, null);
                this.cm.__add((__anon_16049).bind(__ClosureCtx_6965.Ctx(nameBossTxt, this)), 0, null);
                this.cm.__add(__anon_16052, 2000, null);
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
                this.cm.__add(__anon_16057, 600, null);
                this.cm.__add(() -> this.boss.say(GetText.inlineL113(Lang.t, "C’est l’heure de la piqûre !", null), null, null, null), 0, null);
                this.cm.__add(__anon_16059, 0, "");
                this.cm.__add(() -> this.closeAllSays(), 0, null);
                this.cm.__add(() -> HUD.ME.show(null), 0, null);
                this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
                this.cm.__add(() -> this.boss.unlockAi(), 0, null);
                this.cm.__add(__anon_16064, 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
                this.cm.__add(() -> this.boss.setReady(), 0, null);
                this.cm.__add(() -> this.destroyed = true, 0, null);
            } else {
                this.cm.__beginNewQueue();
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo((hero.cx + hero.xr) * 24.0 + 120.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 50.0, null), 0, null);
                this.cm.__add(function() {
        var langT: CdInst;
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
                    langT = arg0Cd._getCdObject(163577856);
                    if (langT == null) {
                        throw 'cannot bind onComplete(${163577856}): cooldown ${163577856} isn\'t running';
                    }
                    langT.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(__anon_16072, 1000, null);
                this.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("boss_collector1_loop", null), tool.MusicManager.get("boss_collector1_intro", null), null), 0, null);
                this.cm.__add(function() {
        var langT: CdInst;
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
                    langT = arg0Cd._getCdObject(167772160);
                    if (langT == null) {
                        throw 'cannot bind onComplete(${167772160}): cooldown ${167772160} isn\'t running';
                    }
                    langT.cb = null;
                }
            }
        }
    }, 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().stopWithStateAnims(), 0, null);
                this.cm.__add(() -> this.boss.spr.get_anim().play("teleport", null, null).loop(null), 0, null);
                this.cm.__add((__anon_16077).bind(__ClosureCtx_6954.Ctx(hero, this)), 0, null);
                this.cm.__add((__anon_16079).bind(__ClosureCtx_6954.Ctx(hero, this)), 0, null);
                this.cm.__add(() -> this.cm.__addParallel((__anon_16082).bind(this), 600, null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
                this.cm.__add(__anon_16084, 2000, null);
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
        arg0Boss._level.delayer.addS(null, (__anon_16088).bind(arg0Boss), 0.1);
        arg0Boss._level.delayer.addS(null, (__anon_16089).bind(arg0Boss), 0.25);
    }, 0, null);
                this.cm.__add(() -> this.cm.__addParallel(() -> this.boss.spr.get_anim().stopWithStateAnims(), 400, null), 0, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Collector = this.boss;
        var arg0Boss2: en.mob.boss.Collector = this.boss;
        pr.Game.ME.curLevel.viewport.goTo((arg0Boss.cx + arg0Boss.xr) * 24.0 - 144.0, (arg0Boss2.cy + arg0Boss2.yr) * 24.0 - arg0Boss2.hei * 0.5, null);
    }, 0, null);
                this.cm.__add(__anon_16093, 1000, null);
                this.cm.__add((__anon_16094).bind(__ClosureCtx_6965.Ctx(nameBossTxt, this)), 0, null);
                this.cm.__add(__anon_16097, 2000, null);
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
                this.cm.__add(__anon_16102, 600, null);
                this.cm.__add(() -> HUD.ME.show(null), 0, null);
                this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
                this.cm.__add(() -> this.boss.unlockAi(), 0, null);
                this.cm.__add(__anon_16106, 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
                this.cm.__add(() -> this.boss.setReady(), 0, null);
                this.cm.__add(() -> this.destroyed = true, 0, null);
            }
        }
    }

    public override function postUpdate(): Void {
        var var15: Bool;
        var var64: Float;
        var var19: CdInst;
        var var83: CdInst;
        var var95: Bool;
        var var174: Bool;
        var var180: Float;
        var var183: CdInst;
        var var204: CdInst;
        var var220: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(167772160)) {
            pr.Game.ME.curLevel.fx.beamMeUpCollector(this.boss);
            pr.Game.ME.curLevel.fx.beamMeUpCollector(this.hero);
        }
        if (this.cd.fastCheck.exists(507510784)) {
            var cd2: Cooldown = this.cd;
            var var58: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(574619648)) {
                var15 = true;
            } else {
                var64 = Math.ffloor(var58 * 1000.0) / 1000.0;
                var19 = cd2._getCdObject(574619648);
                if (var19 == null || var64 >= var19.frames || !false) {
                    if (var64 <= 0.0) {
                        if (var19 != null) {
                            cd2.cdList.remove(var19);
                            var19.frames = 0.0;
                            var19.cb = null;
                            cd2.fastCheck.remove(var19.k);
                        }
                    } else {
                        cd2.fastCheck.set(574619648, true);
                        if (var19 != null) {
                            var19.frames = var64;
                        } else {
                            cd2.cdList.push(new CdInst(574619648, var64));
                        }
                    }
                    if (null != null) {
                        if (var64 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var83 = cd2._getCdObject(574619648);
                            if (var83 == null) {
                                throw 'cannot bind onComplete(${574619648}): cooldown ${574619648} isn\'t running';
                            }
                            var83.cb = null;
                        }
                    }
                }
                var15 = false;
            }
            var95 = !var15;
        } else {
            var95 = false;
        }
        if (var95) {
            var boss3: en.mob.boss.Collector = this.boss;
            var boss2: en.mob.boss.Collector = this.boss;
            var hero3: en.Hero = this.hero;
            var hero2: en.Hero = this.hero;
            var heroRadius: Float = this.hero.radius;
            pr.Game.ME.curLevel.fx.lightningBolt((boss3.cx + boss3.xr) * 24.0 + 25 * this.boss.dir, (boss2.cy + boss2.yr) * 24.0 - boss2.hei * 0.5 - 25.0, (hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 + Math.random() * heroRadius * (Std.random(2) * 2 - 1), 5.0, cast(Text.COLORS.get("CE"), Int), 2740223, cast 1, true, false);
        }
        if (this.cd.fastCheck.exists(163577856)) {
            var cd3: Cooldown = this.cd;
            var var170: Float = (0.1 + Math.random() * 0.19999999999999998) * this.cd.baseFps;
            if (cd3.fastCheck.exists(180355072)) {
                var174 = true;
            } else {
                var180 = Math.ffloor(var170 * 1000.0) / 1000.0;
                var183 = cd3._getCdObject(180355072);
                if (var183 == null || var180 >= var183.frames || !false) {
                    if (var180 <= 0.0) {
                        if (var183 != null) {
                            cd3.cdList.remove(var183);
                            var183.frames = 0.0;
                            var183.cb = null;
                            cd3.fastCheck.remove(var183.k);
                        }
                    } else {
                        cd3.fastCheck.set(180355072, true);
                        if (var183 != null) {
                            var183.frames = var180;
                        } else {
                            cd3.cdList.push(new CdInst(180355072, var180));
                        }
                    }
                    if (null != null) {
                        if (var180 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var204 = cd3._getCdObject(180355072);
                            if (var204 == null) {
                                throw 'cannot bind onComplete(${180355072}): cooldown ${180355072} isn\'t running';
                            }
                            var204.cb = null;
                        }
                    }
                }
                var174 = false;
            }
            var220 = !var174;
        } else {
            var220 = false;
        }
        if (var220) {
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var boss4: en.mob.boss.Collector = this.boss;
            var bossRadius: Float = this.boss.radius;
            var var245: Float = (boss4.cx + boss4.xr) * 24.0 + Math.random() * bossRadius * (Std.random(2) * 2 - 1);
            var boss5: en.mob.boss.Collector = this.boss;
            var bossHei: Float = this.boss.hei;
            var p: HParticle = curLevelFx.playAnimOld("collectorElectricA", var245, (boss5.cy + boss5.yr) * 24.0 - Math.random() * bossHei, Std.random(2) * 2 - 1, 0.4 + Math.random() * 0.6, null, null);
            p.rotation = Math.random() * 6.28;
        }
    }

    public static function __anon_15981(): Void {
    }

    public static function __anon_15984(): Void {
    }

    public static function __anon_15987(): Void {
    }

    public static function __anon_15989(): Void {
    }

    public static function __anon_15992(): Void {
    }

    public static function __anon_15993(hero: __ClosureCtx_6954): Void {
        (switch (hero) { case __ClosureCtx_6954.Ctx(_, __param): __param; }).cm.__addParallel(function() {
        var playCustomSequence2: AnimManager = (switch (hero) { case __ClosureCtx_6954.Ctx(__param, _): __param; }).spr.get_anim().playCustomSequence("fear", 0, 6, null);
        playCustomSequence2.playCustomSequence("fear", 4, 7, true);
        playCustomSequence2.loop(null);
    }, 75, null);
    }

    public static function __anon_15998(): Void {
    }

    public static function __anon_15999(hero: __ClosureCtx_6959): Void {
        var var13: Float = (switch (hero) { case __ClosureCtx_6959.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6959.Ctx(__param, _): __param; }).xr;
        var radius2: Float = (switch (hero) { case __ClosureCtx_6959.Ctx(__param, _): __param; }).radius;
        var var37: Float = ((switch (hero) { case __ClosureCtx_6959.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_6959.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (hero) { case __ClosureCtx_6959.Ctx(__param, _): __param; }).hei * 0.5 + Math.random() * radius2 * (Std.random(2) * 2 - 1);
        (switch (hero) { case __ClosureCtx_6959.Ctx(_, __param): __param; }).posChanged = true;
        (switch (hero) { case __ClosureCtx_6959.Ctx(_, __param): __param; }).x = var13 * 24.0;
        (switch (hero) { case __ClosureCtx_6959.Ctx(_, __param): __param; }).posChanged = true;
        (switch (hero) { case __ClosureCtx_6959.Ctx(_, __param): __param; }).y = var37;
    }

    public static function __anon_16000(arg0: __ClosureCtx_6961): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw5: Tweenie = (switch (arg0) { case __ClosureCtx_6961.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).cellScale;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (c) -> (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).cellScale = cast(c, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw5, var5, var7, null, 1.0, 200.0);
        _tween.end(function() {
        var var22: (Void -> Float);
        var var24: ((Float) -> Void);
        var var60: (Void -> Float);
        var var62: ((Float) -> Void);
        var var89: (Void -> Float);
        var var91: ((Float) -> Void);
        pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/upgrade_invest.wav", hxd.res.Sound) : hxd.res.Sound), (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).x, (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).y, null, null, null);
        var boss2: en.mob.boss.Collector = (switch (arg0) { case __ClosureCtx_6961.Ctx(__param, _): __param; }).boss;
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_6961.Ctx(__param, _): __param; }).tw;
        var var21: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).x;
        if (var21 == null) {
            var22 = null;
        } else {
            var22 = () -> cast(var21(), Float);
        }
        var var23: ((Dynamic) -> Void) = function(c: Dynamic) {
        (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).x = cast(c, Float);
        };
        var24 = var23;
        var _tween: Tween = Tweenie.inlineL357(tw2, var22, var24, null, (boss2.cx + boss2.xr) * 24.0 + 25 * (switch (arg0) { case __ClosureCtx_6961.Ctx(__param, _): __param; }).boss.dir, (0.1 + Math.random() * 0.1) * 1000.0);
        var boss3: en.mob.boss.Collector = (switch (arg0) { case __ClosureCtx_6961.Ctx(__param, _): __param; }).boss;
        var tw3: Tweenie = (switch (arg0) { case __ClosureCtx_6961.Ctx(__param, _): __param; }).tw;
        var var59: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).y;
        if (var59 == null) {
            var60 = null;
        } else {
            var60 = () -> cast(var59(), Float);
        }
        var var61: ((Dynamic) -> Void) = function(c: Dynamic) {
        (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).y = cast(c, Float);
        };
        var62 = var61;
        _tween = Tweenie.inlineL357(tw3, var60, var62, null, (boss3.cy + boss3.yr) * 24.0 - boss3.hei * 0.5 - 25.0, (0.1 + Math.random() * 0.1) * 1000.0);
        _tween.end(__anon_16008);
        var tw4: Tweenie = (switch (arg0) { case __ClosureCtx_6961.Ctx(__param, _): __param; }).tw;
        var var88: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).cellScale;
        if (var88 == null) {
            var89 = null;
        } else {
            var89 = () -> cast(var88(), Float);
        }
        var var90: ((Dynamic) -> Void) = (c) -> (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).cellScale = cast(c, Float);
        var91 = var90;
        _tween = Tweenie.inlineL357(tw4, var89, var91, null, 0.0, 200.0);
        _tween.end(function() {
        if ((switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }) != null && (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).parent != null) {
            (switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }).parent.removeChild((switch (arg0) { case __ClosureCtx_6961.Ctx(_, __param): __param; }));
        }
        });
    });
    }

    public static function __anon_16008(): Void {
    }

    public static function __anon_16012(): Void {
    }

    public static function __anon_16013(): Void {
    }

    public static function __anon_16019(): Void {
    }

    public static function __anon_16022(): Void {
    }

    public static function __anon_16024(): Void {
    }

    public static function __anon_16026(): Void {
    }

    public static function __anon_16032(hero: __ClosureCtx_6954): Void {
        (switch (hero) { case __ClosureCtx_6954.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6954.Ctx(__param, _): __param; })), 200, null);
    }

    public static function __anon_16034(hero: __ClosureCtx_6954): Void {
        (switch (hero) { case __ClosureCtx_6954.Ctx(_, __param): __param; }).cm.__addParallel(() -> (switch (hero) { case __ClosureCtx_6954.Ctx(__param, _): __param; }).spr.get_anim().play("travolta", null, null), 300, null);
    }

    public static function __anon_16037(arg0: StartCollectorFightAlt): Void {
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

    public static function __anon_16039(): Void {
    }

    public static function __anon_16043(arg0: en.mob.boss.Collector): Void {
        arg0.set_sprAlpha(1.0);
        arg0._level.game.hero.set_sprAlpha(1.0);
    }

    public static function __anon_16044(arg0: en.mob.boss.Collector): Void {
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

    public static function __anon_16048(): Void {
    }

    public static function __anon_16049(nameBossTxt: __ClosureCtx_6965): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6965.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6965.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6965.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_16052(): Void {
    }

    public static function __anon_16057(): Void {
    }

    public static function __anon_16059(): Void {
    }

    public static function __anon_16064(): Void {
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

    public static function __anon_16072(): Void {
    }

    public static function __anon_16077(hero: __ClosureCtx_6954): Void {
        (switch (hero) { case __ClosureCtx_6954.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6954.Ctx(__param, _): __param; })), 200, null);
    }

    public static function __anon_16079(hero: __ClosureCtx_6954): Void {
        (switch (hero) { case __ClosureCtx_6954.Ctx(_, __param): __param; }).cm.__addParallel(() -> (switch (hero) { case __ClosureCtx_6954.Ctx(__param, _): __param; }).spr.get_anim().play("travolta", null, null), 300, null);
    }

    public static function __anon_16082(arg0: StartCollectorFightAlt): Void {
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

    public static function __anon_16084(): Void {
    }

    public static function __anon_16088(arg0: en.mob.boss.Collector): Void {
        arg0.set_sprAlpha(1.0);
        arg0._level.game.hero.set_sprAlpha(1.0);
    }

    public static function __anon_16089(arg0: en.mob.boss.Collector): Void {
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

    public static function __anon_16093(): Void {
    }

    public static function __anon_16094(nameBossTxt: __ClosureCtx_6965): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6965.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6965.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6965.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_16097(): Void {
    }

    public static function __anon_16102(): Void {
    }

    public static function __anon_16106(): Void {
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
