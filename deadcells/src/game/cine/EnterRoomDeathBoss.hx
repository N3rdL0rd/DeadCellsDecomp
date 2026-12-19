// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;






class EnterRoomDeathBoss extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        var game: pr.Game = pr.Game.ME;
        var boss: en.mob.boss.death.Death = (cast hero._level.boss : en.mob.boss.death.Death);
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        var entitiesByClass2: haxe.ds.IntMap<Array<Dynamic>> = hero._level.entitiesByClass;
        var forceFields: Array<en.inter.ForceField> = pr.Level.inlineL41(entitiesByClass2, 47407);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (boss != null) {
            for (e in (cast pr.Level.inlineL41(boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var fxDeath: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath);
            var var23: Null<Float> = 0.5;
            var var24: Null<Float> = 0.5;
            if (var24 == null) {
                var24 = 0.0;
            }
            if (var23 == null) {
                var23 = 0.0;
            }
            var hSprite: HSprite = new HSprite(fxDeath, "AdeleShadow_background", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var23, Float);
            pivot2.centerFactorY = cast(var24, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            var shadowSprBack: HSprite = hSprite;
            var var103: Null<Float> = 0.5;
            var var36: Null<Float> = 0.5;
            if (var36 == null) {
                var36 = 0.0;
            }
            if (var103 == null) {
                var103 = 0.0;
            }
            var hSprite2: HSprite = new HSprite(fxDeath, "AdeleShadow_foreground", 0, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var103, Float);
            pivot3.centerFactorY = cast(var36, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            var shadowSprFront: HSprite = hSprite2;
            pr.Game.ME.curLevel.scroller.addChildAt(shadowSprBack, Const.DP_BACKGROUND);
            pr.Game.ME.curLevel.scroller.addChildAt(shadowSprFront, Const.DP_FOREGROUND);
            shadowSprBack.set_visible(false);
            shadowSprFront.set_visible(false);
            var langT: GetText = Lang.t;
            if (boss._infos == null) {
                boss._infos = Data.mob.byId.get(boss.type);
            }
            var name: String = langT.get(boss._infos.name, null);
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            var var141: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var141 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var141 = hxd.Window.getInstance().get_width();
            }
            var var149: Int = Std.int(var141 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.posChanged = true;
            nameBossTxt.x = var149;
            var var155: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var155 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var155 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt.posChanged = true;
            nameBossTxt.y = var155 * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var var65: Room;
            if (hero._level == null) {
                var65 = null;
            } else {
                var var66: LevelMap;
                if (hero._level == null) {
                    var66 = null;
                } else {
                    var66 = hero._level.map;
                }
                var65 = var66.getRoomAt(hero.cx, hero.cy);
            }
            var m: Marker = var65.getMarker("BossSpot", null, false);
            var var174: Room;
            if (hero._level == null) {
                var174 = null;
            } else {
                var var176: LevelMap;
                if (hero._level == null) {
                    var176 = null;
                } else {
                    var176 = hero._level.map;
                }
                var174 = var176.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestX: Int = var174.x + m.cx;
            var var183: Room;
            if (hero._level == null) {
                var183 = null;
            } else {
                var var185: LevelMap;
                if (hero._level == null) {
                    var185 = null;
                } else {
                    var185 = hero._level.map;
                }
                var183 = var185.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestY: Int = var183.y + m.cy;
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/rtc_death_intro.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.lookAt(hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(moveDestX * 24, moveDestY * 24, null);
    }, 0, null);
            if (bossDoors.length > 0) {
                for (e2 in bossDoors) {
                    this.cm.__add(function(): Void {

        e2.closeAndLock(function() {
        if (e2.isMain) {
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            hero.lookAt(e2);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
        }
    });
    
        }, 0, null);
                }
            }
            this.cm.__add(function(): Void {

    
        }, 1500, null);
            this.cm.__add(() -> {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        shadowSprBack.posChanged = true;
        shadowSprBack.x = curLevelViewport.realX + curLevelViewport.wid * 0.5 + 360.0;
        shadowSprBack.posChanged = true;
        shadowSprBack.y = (moveDestY - 1.5) * 24.0;
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        shadowSprBack.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {

        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> shadowSprBack.x;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = function(this_: Dynamic) {
        shadowSprBack.posChanged = true;
        shadowSprBack.x = cast(this_, Float);
    };
        var12 = var11;
        var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, null, curLevelViewport.realX - curLevelViewport.wid * 0.5 - 240.0, 600.0);
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.7, 0.7, 1.0);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
            this.cm.__add(function() {
        if (shadowSprBack != null && shadowSprBack.parent != null) {
            shadowSprBack.parent.removeChild(shadowSprBack);
        }
    }, 0, null);
            this.cm.__add(() -> {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        shadowSprFront.posChanged = true;
        shadowSprFront.x = curLevelViewport.realX - curLevelViewport.wid * 0.5 - 360.0;
        shadowSprFront.posChanged = true;
        shadowSprFront.y = moveDestY * 24;
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        shadowSprFront.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {

        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> shadowSprFront.x;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = function(this_: Dynamic) {
        shadowSprFront.posChanged = true;
        shadowSprFront.x = cast(this_, Float);
    };
        var12 = var11;
        var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, null, curLevelViewport.realX + curLevelViewport.wid * 0.5 + 240.0, 750.0);
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.5, 1.5, 0.7);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 1000, null);
            this.cm.__add(function() {
        if (shadowSprFront != null && shadowSprFront.parent != null) {
            shadowSprFront.parent.removeChild(shadowSprFront);
        }
    }, 0, null);
            this.cm.__add(function(): Void {

        boss.get_mvFly().onTargetReached = function() {
        boss.setPosPixel(moveDestX * 24, (boss.cy + boss.yr) * 24.0);
        boss.resetMove();
        this.cm.signal("targetReached");
    };
    
        }, 0, null);
            this.cm.__add(function(): Void {
        boss.move.goto(moveDestX, boss.cy);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.move.speed = 7.0;
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.get_anim().play("walk", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "targetReached");
            this.cm.__add(function(): Void {

    
        }, 100, null);
            this.cm.__add(function(): Void {
        boss.spr.get_anim().play("taunt_start", null, null).play("taunt_loop", 99999, true);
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
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    
        }, 0, null);
            if (boss._infos == null) {
                boss._infos = Data.mob.byId.get(boss.type);
            }
            if (boss._infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        if (boss._infos == null) {
            boss._infos = Data.mob.byId.get(boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(boss._infos.props.combatMusic, null);
        if (boss._infos == null) {
            boss._infos = Data.mob.byId.get(boss.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(boss._infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {

    
        }, 500, null);
            if (game.isScoring()) {
                this.cm.__add(function(): Void {

    
        }, 500, null);
                this.cm.__add(function(): Void {
        this.triggerEliteScoring();
    }, 0, null);
            }
            this.cm.__add(function(): Void {

    
        }, 1500, null);
            for (e1 in forceFields) {
                this.cm.__add(function(): Void {
        e1.close(null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        hero.lookAt(boss);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.spr.get_anim().stopWithStateAnims();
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
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    
        }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.setNemesisTarget(hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        boss.unlockAi();
    }, 0, null);
            this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = boss._level.viewport;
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
        boss.setReady();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        }
    }

    public function triggerEliteScoring(): Void {
        for (es in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 53571) : Array<en.inter.EliteShrine>)) {
            if (!es.used) {
                es.trigger(pr.Game.ME.hero);
            }
        }
    }



















}
