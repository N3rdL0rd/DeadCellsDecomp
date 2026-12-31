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
        var entitiesByClass: haxe.ds.IntMap<Array<Dynamic>> = hero._level.entitiesByClass;
        var forceFields: Array<en.inter.ForceField> = pr.Level.inlineL41(entitiesByClass, 47407);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (boss != null) {
            for (e in (cast pr.Level.inlineL41(boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var fxDeath: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath);
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var smooth1: Null<Bool> = null;
            var parent1: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var hSprite: HSprite = new HSprite(fxDeath, "AdeleShadow_background", 0);
            if (parent1 != null) {
                parent1.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(centerFactorX, Float);
            pivot2.centerFactorY = cast(centerFactorY, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (smooth1 != null) {
                hSprite.smooth = smooth1;
            }
            var shadowSprBack: HSprite = hSprite;
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.5;
            var smooth2: Null<Bool> = null;
            var parent2: h2d.Object = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            var hSprite2: HSprite = new HSprite(fxDeath, "AdeleShadow_foreground", 0);
            if (parent2 != null) {
                parent2.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(centerFactorX2, Float);
            pivot3.centerFactorY = cast(centerFactorY2, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (smooth2 != null) {
                hSprite2.smooth = smooth2;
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
            var x: Int = Std.int(((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.x = x;
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            nameBossTxt.y = customStageHeight * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var roomAt: Room;
            if (hero._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
                roomAt = levelMap.getRoomAt(hero.cx, hero.cy);
            }
            var m: Marker = roomAt.getMarker("BossSpot", null, false);
            var roomAt2: Room;
            if (hero._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (hero._level == null ? null : hero._level.map);
                roomAt2 = levelMap2.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestX: Int = roomAt2.x + m.cx;
            var roomAt3: Room;
            if (hero._level == null) {
                roomAt3 = null;
            } else {
                var levelMap3: LevelMap = (hero._level == null ? null : hero._level.map);
                roomAt3 = levelMap3.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestY: Int = roomAt3.y + m.cy;
            this.cm.__beginNewQueue();
            this.cm.__add(function(): Void {
        var audioTmp = pr.Game.ME.curLevel.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/rtc_death_intro.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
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
        shadowSprBack.x = curLevelViewport.realX + curLevelViewport.wid * 0.5 + 360.0;
        shadowSprBack.y = (moveDestY - 1.5) * 24.0;
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        shadowSprBack.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return shadowSprBack.x; }, function(this_: Dynamic) {
        shadowSprBack.x = cast(this_, Float);
    }, null, curLevelViewport.realX - curLevelViewport.wid * 0.5 - 240.0, 600.0);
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
        shadowSprFront.x = curLevelViewport.realX - curLevelViewport.wid * 0.5 - 360.0;
        shadowSprFront.y = moveDestY * 24;
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        shadowSprFront.set_visible(true);
    }, 0, null);
            this.cm.__add(function(): Void {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return shadowSprFront.x; }, function(this_: Dynamic) {
        shadowSprFront.x = cast(this_, Float);
    }, null, curLevelViewport.realX + curLevelViewport.wid * 0.5 + 240.0, 750.0);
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
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return nameBossTxt.alpha; }, function(this_: Dynamic): Void { nameBossTxt.alpha = cast(this_, Float); }, null, 1.0, 400.0);
        }, 0, null);
            if (boss._infos == null) {
                boss._infos = Data.mob.byId.get(boss.type);
            }
            if (boss._infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var me: Audio = Audio.ME;
        if (boss._infos == null) {
            boss._infos = Data.mob.byId.get(boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(boss._infos.props.combatMusic, null);
        if (boss._infos == null) {
            boss._infos = Data.mob.byId.get(boss.type);
        }
        me.overrideMusic(get2, tool.MusicManager.get(boss._infos.props.combatMusicIntro, null), null);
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
        var tw2: Tweenie = game.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return nameBossTxt.alpha; }, function(nameBossTxt_cap: Dynamic): Void { nameBossTxt.alpha = cast(nameBossTxt_cap, Float); }, null, 0.0, 600.0);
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
        var viewport: Viewport = boss._level.viewport;

        viewport.tw.create_(function(): Dynamic { return viewport.zoom; }, function(me: Dynamic): Void {
        (viewport).set_zoom(cast(me, Float));
        }, null, 1.0, null, 500.0).update(viewport.updateSizes);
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
