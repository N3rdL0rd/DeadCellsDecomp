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
        this.nbWidthCase = 2;
        super();
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        var game: pr.Game = pr.Game.ME;
        this.servanteSurvival = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
        this.servanteTactic = (pr.Level.inlineL41(hero._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
        this.servanteBrutal = (pr.Level.inlineL41(hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        var lustre: en.inter.Lustre = (pr.Level.inlineL41(hero._level.entitiesByClass, 14369) : Array<en.inter.Lustre>)[0];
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
        var var130: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var130 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var130 = hxd.Window.getInstance().get_width();
        }
        var var138: Int = Std.int(var130 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var138;
        var var144: Int;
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
        this.cm.__add(function(): Void {
        this.manager.chaseStarted = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.startFightMusic(true);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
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
        tw2.create_(var8, var10, null, 1.2, null, 300.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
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
        var var8: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(lustre, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 450, null);
        for (e in (cast pr.Game.ME.curLevel.entitiesByClass.get(30847) : Array<en.inter.door.BossDoor>)) {
            this.cm.__add(function(): Void {
        e.shine = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        e.closeAndLock(null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        hero.lookAt(this.servanteSurvival);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.servanteSurvival);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 260, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> lustre.spr.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(x_cap: Dynamic) {
        var spr2: HSprite = lustre.spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x_cap, Float);
    };
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, -0.7, TType.TBurnIn, 700.0);
        var var15: Array<Dynamic> = x;
        var15[0] = _tween;
    
        }, 0, null);
        this.cm.__add(function(): Void {

        x[0].onEnd = function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw4: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> lustre.spr.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(x_cap: Dynamic) {
        var spr2: HSprite = lustre.spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x_cap, Float);
        };
        var7 = var6;
        var _tween: Tween = tw4.create_(var5, var7, null, 0.3, TType.TBurnIn, 1100.0);
        var var15: Array<Dynamic> = x;
        var15[0] = _tween;
        x[0].onEnd = function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw3: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> lustre.spr.rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = function(x_cap: Dynamic) {
        var spr2: HSprite = lustre.spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x_cap, Float);
        };
        var7 = var6;
        var _tween: Tween = tw3.create_(var5, var7, null, -0.15, TType.TBurnIn, 700.0);
        var var15: Array<Dynamic> = x;
        var15[0] = _tween;
        x[0].onEnd = function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        lustre.enableAllPhysics();
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> lustre.spr.rotation;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = function(x_cap: Dynamic) {
        var spr2: HSprite = lustre.spr;
        spr2.posChanged = true;
        spr2.rotation = cast(x_cap, Float);
        };
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, null, -0.4, TType.TLinear, 1800.0);
        };
        };
    };
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1865, null);
        this.cm.__add(function(): Void {
        hero.setPosCase(this.entranceRoom.x + playerFinalPos.cx, this.entranceRoom.y + playerFinalPos.cy, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servanteSurvival, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.spr.get_anim().play("introduction", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.didIntroduce = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.lookAt(hero);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 1.0, null, 400.0);
    
        }, 0, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        var var24: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = arg0Cd._getCdObject(528482304);
        if (var8 != null && var24 < var8.frames && false) {
        } else {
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
        this.cm.__add(function(): Void {

    
        }, 2500, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.scream();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.manager.fireStarted = true;
    }, 0, null);
        this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = game.tw;
        var var4: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt_cap) -> nameBossTxt.alpha = cast(nameBossTxt_cap, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, null, 600.0);
        _tween.end(nameBossTxt.remove);
    
        }, 0, null);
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
        var var8: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.lookAt(this.servanteSurvival);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.noDamageDuringBossBattle = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.tpAwayFromHeroBool = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servanteSurvival.setNemesisTarget(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.fireScroll = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.initFireStartingPoint();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.manager.initSanicAchievement();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function postUpdate(): Void {
        this.tw.update();
        if (this.cd.fastCheck.exists(528482304)) {
            var cd2: Cooldown = this.cd;
            var var37: Float = 0.06 * this.cd.baseFps;
            var var11: Bool;
            if (cd2.fastCheck.exists(570425344)) {
                var11 = true;
            } else {
                var var43: Float;
                var43 = Math.ffloor(var37 * 1000.0) / 1000.0;
                var var15: CdInst;
                var15 = cd2._getCdObject(570425344);
                if (var15 != null && var43 < var15.frames && false) {
                } else {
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
                            var var62: CdInst;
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
                var nbWidthCase2: Int;
                nbWidthCase2 = this.nbWidthCase;
                for (i in 0...nbWidthCase2) {
                    var var29: pr.Game;
                    var29 = pr.Game.ME;
                    var curLevel2: pr.Level;
                    curLevel2 = var29.curLevel;
                    var curLevelFx: Fx;
                    curLevelFx = var29.curLevel.fx;
                    var servanteSurvival2: en.mob.AmazonSurvival;
                    servanteSurvival2 = this.servanteSurvival;
                    var var81: Float;
                    var81 = this.nbWidthCase / 2.0;
                    var cx2: Int;
                    cx2 = servanteSurvival2.cx;
                    var cx3: Float;
                    cx3 = servanteSurvival2.cx;
                    var xr2: Float;
                    xr2 = servanteSurvival2.xr;
                    var var91: Float;
                    var91 = (cx3 + servanteSurvival2.xr) * 24.0 - Std.int(var81) * 24;
                    var var94: Float;
                    var94 = i * 24;
                    var servanteSurvival3: en.mob.AmazonSurvival;
                    servanteSurvival3 = this.servanteSurvival;
                    var cy3: Int;
                    cy3 = servanteSurvival3.cy;
                    var cy2: Float;
                    cy2 = servanteSurvival3.cy;
                    var yr2: Float;
                    yr2 = servanteSurvival3.yr;
                    curLevelFx.fireBlue(var91 + var94, (cy2 + servanteSurvival3.yr) * 24.0 + 5.0);
                }
            }
        }
    }














}
