// This file has been completely decompiled.
package cine;

import level.LevelTypes.Marker;
import level.Room;
import libs.Process;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.__ClosureCtx_6270;
import libs.Cooldown.__ClosureCtx_6297;
import libs.Cooldown.__ClosureCtx_6303;
import libs.Cooldown.CdInst;
import ui.HUD;
class EnterLighthouse extends GameCinematic {
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var servanteTactic: en.mob.AmazonTactic;
    public var servanteBrutal: en.mob.AmazonBrutal;
    public var manager: en.AmazonManager;
    public var nbWidthCase: Int;
    public var entranceRoom: Room;

    public function new(hero: en.Hero) {
        var var130: Int;
        var var144: Int;
        this.nbWidthCase = 2;
        super();
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<Dynamic>)[0];
        var game: pr.Game = pr.Game.ME;
        this.servanteSurvival = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<Dynamic>)[0];
        this.servanteTactic = (pr.Level.inlineL41(hero._level.entitiesByClass, 52880) : Array<Dynamic>)[0];
        this.servanteBrutal = (pr.Level.inlineL41(hero._level.entitiesByClass, 38651) : Array<Dynamic>)[0];
        var lustre: en.inter.Lustre = (pr.Level.inlineL41(hero._level.entitiesByClass, 14369) : Array<Dynamic>)[0];
        var var100: Array<Room> = ([] : Array<Room>);
        for (var24 in pr.Game.ME.curLevel.map.rooms) {
            if (var24.name == "startLighthouse") {
                var100.push(var24);
            }
        }
        this.entranceRoom = var100[0];
        var servanteTactic2: en.mob.AmazonTactic = this.servanteTactic;
        if (servanteTactic2.onDirChange != null && servanteTactic2.dir != -1) {
            servanteTactic2.onDirChange(-1);
        }
        servanteTactic2.dir = -1;
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        hero.resetChargeDashItems();
        var playerFinalPos: Marker = this.entranceRoom.getMarker("CustomSpot", "PlayerFinalPos");
        var name: String = Lang.t.get(pr.Game.ME.curLevel.map.infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var130 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var130 = hxd.Window.getInstance().get_width();
        }
        var var138: Int = Std.int(var130 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var138;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var144 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var144 = hxd.Window.getInstance().get_height();
        }
        nameBossTxt.posChanged = true;
        nameBossTxt.y = var144 * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        var lustreBaseY: Float = lustre.spr.y;
        var x: Array<Tween> = ([] : Array<Tween>);
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.manager.chaseStarted = true, 0, null);
        this.cm.__add(() -> this.manager.startFightMusic(true), 0, null);
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        this.cm.__add(__anon_11922, 0, null);
        this.cm.__add(__anon_11925, 150, null);
        this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = hero._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_11928).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(lustre, false), 0, null);
        this.cm.__add(__anon_11930, 450, null);
        for (e in (cast pr.Game.ME.curLevel.entitiesByClass.get(30847) : Array<en.inter.door.BossDoor>)) {
            this.cm.__add(() -> e.shine = false, 0, null);
            this.cm.__add(() -> e.closeAndLock(null), 0, null);
        }
        this.cm.__add(() -> hero.lookAt(this.servanteSurvival), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.servanteSurvival), 0, null);
        this.cm.__add(__anon_11936, 260, null);
        this.cm.__add((__anon_11937).bind(__ClosureCtx_6297.Ctx(lustre, x, this)), 0, null);
        this.cm.__add((__anon_11940).bind(__ClosureCtx_6297.Ctx(lustre, x, this)), 0, null);
        this.cm.__add(__anon_11950, 1865, null);
        this.cm.__add(() -> hero.setPosCase(this.entranceRoom.x + playerFinalPos.cx, this.entranceRoom.y + playerFinalPos.cy, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.servanteSurvival, false), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5), 0, null);
        this.cm.__add(() -> this.servanteSurvival.spr.get_anim().play("introduction", null, null), 0, null);
        this.cm.__add(__anon_11955, 200, null);
        this.cm.__add(() -> this.servanteSurvival.didIntroduce = true, 0, null);
        this.cm.__add(() -> this.servanteSurvival.lookAt(hero), 0, null);
        this.cm.__add((__anon_11958).bind(__ClosureCtx_6303.Ctx(nameBossTxt, this)), 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(528482304);
        if (var8 == null || var24 >= var8.frames || !false) {
            if (var24 <= 0.0) {
                if (var8 != null) {
                    arg0Cd.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    arg0Cd.fastCheck.remove(var8.k);
                }
            } else {
                arg0Cd.fastCheck.set(528482304, true);
                if (var8 != null) {
                    var8.frames = var24;
                } else {
                    arg0Cd.cdList.push(new CdInst(528482304, var24));
                }
            }
            if (null != null) {
                if (var24 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var40 = arg0Cd._getCdObject(528482304);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${528482304}): cooldown ${528482304} isn\'t running';
                    }
                    var40.cb = null;
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.manager.fireAmbientChannel.volume;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.manager.fireAmbientChannel.set_volume(cast(_setV, Float));
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, cast 1000);
    }, 0, null);
        this.cm.__add(__anon_11965, 2500, null);
        this.cm.__add(() -> this.servanteSurvival.scream(), 0, null);
        this.cm.__add(__anon_11967, 1000, null);
        this.cm.__add(() -> this.manager.fireStarted = true, 0, null);
        this.cm.__add((__anon_11969).bind(__ClosureCtx_6270.Ctx(game, nameBossTxt)), 0, null);
        this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = hero._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_11974).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(() -> hero.lookAt(this.servanteSurvival), 0, null);
        this.cm.__add(() -> hero.noDamageDuringBossBattle = true, 0, null);
        this.cm.__add(() -> this.servanteSurvival.tpAwayFromHeroBool = false, 0, null);
        this.cm.__add(() -> this.servanteSurvival.setNemesisTarget(hero), 0, null);
        this.cm.__add(() -> this.manager.fireScroll = true, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
        this.cm.__add(() -> HUD.ME.show(null), 0, null);
        this.cm.__add(() -> this.manager.initFireStartingPoint(), 0, null);
        this.cm.__add(() -> this.manager.initSanicAchievement(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var var43: Float;
        var var15: CdInst;
        var var62: CdInst;
        var nbWidthCase2: Int;
        var var29: pr.Game;
        var curLevel2: pr.Level;
        var curLevelFx: Fx;
        var servanteSurvival2: en.mob.AmazonSurvival;
        var var81: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var91: Float;
        var var94: Float;
        var servanteSurvival3: en.mob.AmazonSurvival;
        var cy3: Int;
        var cy2: Float;
        var yr2: Float;
        this.tw.update();
        if (this.cd.fastCheck.exists(528482304)) {
            var cd2: Cooldown = this.cd;
            var var37: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(570425344)) {
                var11 = true;
            } else {
                var43 = Math.ffloor(var37 * 1000.0) / 1000.0;
                var15 = cd2._getCdObject(570425344);
                if (var15 == null || var43 >= var15.frames || !false) {
                    if (var43 <= 0.0) {
                        if (var15 != null) {
                            cd2.cdList.remove(var15);
                            var15.frames = 0.0;
                            var15.cb = null;
                            cd2.fastCheck.remove(var15.k);
                        }
                    } else {
                        cd2.fastCheck.set(570425344, true);
                        if (var15 != null) {
                            var15.frames = var43;
                        } else {
                            cd2.cdList.push(new CdInst(570425344, var43));
                        }
                    }
                    if (null != null) {
                        if (var43 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var62 = cd2._getCdObject(570425344);
                            if (var62 == null) {
                                throw 'cannot bind onComplete(${570425344}): cooldown ${570425344} isn\'t running';
                            }
                            var62.cb = null;
                        }
                    }
                }
                var11 = false;
            }
            if (!var11) {
                if (this.nbWidthCase < 20) {
                    this.nbWidthCase++;
                }
                nbWidthCase2 = this.nbWidthCase;
                for (i in 0...nbWidthCase2) {
                    var29 = pr.Game.ME;
                    curLevel2 = var29.curLevel;
                    curLevelFx = var29.curLevel.fx;
                    servanteSurvival2 = this.servanteSurvival;
                    var81 = this.nbWidthCase / 2.0;
                    cx2 = servanteSurvival2.cx;
                    cx3 = servanteSurvival2.cx;
                    xr2 = servanteSurvival2.xr;
                    var91 = (cx3 + servanteSurvival2.xr) * 24.0 - Std.int(var81) * 24;
                    var94 = i * 24;
                    servanteSurvival3 = this.servanteSurvival;
                    cy3 = servanteSurvival3.cy;
                    cy2 = servanteSurvival3.cy;
                    yr2 = servanteSurvival3.yr;
                    curLevelFx.fireBlue(var91 + var94, (cy2 + servanteSurvival3.yr) * 24.0 + 5.0);
                }
            }
        }
    }

    public static function __anon_11922(): Void {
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
        tw2.create_(var8, var10, null, 1.2, null, 300.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_11925(): Void {
    }

    public static function __anon_11928(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_11930(): Void {
    }

    public static function __anon_11936(): Void {
    }

    public static function __anon_11937(lustre: __ClosureCtx_6297): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (lustre) { case __ClosureCtx_6297.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(x: Dynamic) {
        var spr2: HSprite = (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, -0.7, TType.TBurnIn, 700.0);
        var var15: Array<Dynamic> = (switch (lustre) { case __ClosureCtx_6297.Ctx(_, __param, _): __param; });
        var15[0] = _tween;
    }

    public static function __anon_11940(lustre: __ClosureCtx_6297): Void {
        (switch (lustre) { case __ClosureCtx_6297.Ctx(_, __param, _): __param; })[0].onEnd = function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw4: Tweenie = (switch (lustre) { case __ClosureCtx_6297.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(x: Dynamic) {
        var spr2: HSprite = (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x, Float);
        };
        var7 = var6;
        var _tween: Tween = tw4.create_(var5, var7, null, 0.3, TType.TBurnIn, 1100.0);
        var var15: Array<Dynamic> = (switch (lustre) { case __ClosureCtx_6297.Ctx(_, __param, _): __param; });
        var15[0] = _tween;
        (switch (lustre) { case __ClosureCtx_6297.Ctx(_, __param, _): __param; })[0].onEnd = function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw3: Tweenie = (switch (lustre) { case __ClosureCtx_6297.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(x: Dynamic) {
        var spr2: HSprite = (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x, Float);
        };
        var7 = var6;
        var _tween: Tween = tw3.create_(var5, var7, null, -0.15, TType.TBurnIn, 700.0);
        var var15: Array<Dynamic> = (switch (lustre) { case __ClosureCtx_6297.Ctx(_, __param, _): __param; });
        var15[0] = _tween;
        (switch (lustre) { case __ClosureCtx_6297.Ctx(_, __param, _): __param; })[0].onEnd = function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).enableAllPhysics();
        var tw2: Tweenie = (switch (lustre) { case __ClosureCtx_6297.Ctx(_, _, __param): __param; }).tw;
        var var7: (Void -> Dynamic) = () -> (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr.rotation;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = function(x: Dynamic) {
        var spr2: HSprite = (switch (lustre) { case __ClosureCtx_6297.Ctx(__param, _, _): __param; }).spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x, Float);
        };
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, null, -0.4, TType.TLinear, 1800.0);
        };
        };
    };
    }

    public static function __anon_11950(): Void {
    }

    public static function __anon_11955(): Void {
    }

    public static function __anon_11958(nameBossTxt: __ClosureCtx_6303): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6303.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6303.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6303.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 1.0, null, 400.0);
    }

    public static function __anon_11965(): Void {
    }

    public static function __anon_11967(): Void {
    }

    public static function __anon_11969(game: __ClosureCtx_6270): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6270.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt) -> (switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).alpha = cast(nameBossTxt, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, null, 600.0);
        _tween.end((switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).remove);
    }

    public static function __anon_11974(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
