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

enum __ClosureCtx_6270_EnterRoomDeathBoss {
    Ctx(arg0: pr.Game, arg1: Text);
}

enum __ClosureCtx_6328_EnterRoomDeathBoss {
    Ctx(arg0: en.Hero, arg1: en.inter.door.BossDoor);
}

enum __ClosureCtx_6342 {
    Ctx(arg0: HSprite, arg1: EnterRoomDeathBoss);
}

enum __ClosureCtx_6347 {
    Ctx(arg0: en.mob.boss.death.Death, arg1: Int, arg2: EnterRoomDeathBoss);
}

enum __ClosureCtx_6352 {
    Ctx(arg0: Text, arg1: EnterRoomDeathBoss);
}

class EnterRoomDeathBoss extends GameCinematic {
    public function new(hero: en.Hero) {
        var var141: Int;
        var var155: Int;
        var var65: Room;
        var var66: LevelMap;
        var var174: Room;
        var var176: LevelMap;
        var var183: Room;
        var var185: LevelMap;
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
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var141 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var141 = hxd.Window.getInstance().get_width();
            }
            var var149: Int = Std.int(var141 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.posChanged = true;
            nameBossTxt.x = var149;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var155 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var155 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt.posChanged = true;
            nameBossTxt.y = var155 * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            if (hero._level == null) {
                var65 = null;
            } else {
                if (hero._level == null) {
                    var66 = null;
                } else {
                    var66 = hero._level.map;
                }
                var65 = var66.getRoomAt(hero.cx, hero.cy);
            }
            var m: Marker = var65.getMarker("BossSpot", null, false);
            if (hero._level == null) {
                var174 = null;
            } else {
                if (hero._level == null) {
                    var176 = null;
                } else {
                    var176 = hero._level.map;
                }
                var174 = var176.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestX: Int = var174.x + m.cx;
            if (hero._level == null) {
                var183 = null;
            } else {
                if (hero._level == null) {
                    var185 = null;
                } else {
                    var185 = hero._level.map;
                }
                var183 = var185.getRoomAt(hero.cx, hero.cy);
            }
            var moveDestY: Int = var183.y + m.cy;
            this.cm.__beginNewQueue();
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_death_intro.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
            this.cm.__add(() -> boss.lookAt(hero), 0, null);
            this.cm.__add(() -> HUD.ME.hide(null), 0, null);
            this.cm.__add(__anon_12124, 500, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo(moveDestX * 24, moveDestY * 24, null), 0, null);
            if (bossDoors.length > 0) {
                for (e2 in bossDoors) {
                    this.cm.__add((__anon_12126).bind(__ClosureCtx_6328_EnterRoomDeathBoss.Ctx(hero, e2)), 0, null);
                }
            }
            this.cm.__add(__anon_12128, 1500, null);
            this.cm.__add(() -> {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        shadowSprBack.posChanged = true;
        shadowSprBack.x = curLevelViewport.realX + curLevelViewport.wid * 0.5 + 360.0;
        shadowSprBack.posChanged = true;
        shadowSprBack.y = (moveDestY - 1.5) * 24.0;
        return;
    }, 0, null);
            this.cm.__add(() -> shadowSprBack.set_visible(true), 0, null);
            this.cm.__add((__anon_12131).bind(__ClosureCtx_6342.Ctx(shadowSprBack, this)), 0, null);
            this.cm.__add(__anon_12134, 300, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.7, 0.7, 1.0), 0, null);
            this.cm.__add(__anon_12136, 1000, null);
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
            this.cm.__add(() -> shadowSprFront.set_visible(true), 0, null);
            this.cm.__add((__anon_12140).bind(__ClosureCtx_6342.Ctx(shadowSprFront, this)), 0, null);
            this.cm.__add(__anon_12143, 300, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.5, 1.5, 0.7), 0, null);
            this.cm.__add(__anon_12145, 1000, null);
            this.cm.__add(function() {
        if (shadowSprFront != null && shadowSprFront.parent != null) {
            shadowSprFront.parent.removeChild(shadowSprFront);
        }
    }, 0, null);
            this.cm.__add((__anon_12147).bind(__ClosureCtx_6347.Ctx(boss, moveDestX, this)), 0, null);
            this.cm.__add(() -> boss.move.goto(moveDestX, boss.cy), 0, null);
            this.cm.__add(() -> boss.move.speed = 7.0, 0, null);
            this.cm.__add(() -> boss.spr.get_anim().play("walk", null, null).loop(null), 0, null);
            this.cm.__add(__anon_12152, 0, "targetReached");
            this.cm.__add(__anon_12153, 100, null);
            this.cm.__add(() -> boss.spr.get_anim().play("taunt_start", null, null).play("taunt_loop", 99999, true), 0, null);
            this.cm.__add((__anon_12155).bind(__ClosureCtx_6352.Ctx(nameBossTxt, this)), 0, null);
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
            this.cm.__add(__anon_12159, 500, null);
            if (game.isScoring()) {
                this.cm.__add(__anon_12160, 500, null);
                this.cm.__add(() -> this.triggerEliteScoring(), 0, null);
            }
            this.cm.__add(__anon_12162, 1500, null);
            for (e1 in forceFields) {
                this.cm.__add(() -> e1.close(null), 0, null);
            }
            this.cm.__add(__anon_12164, 500, null);
            this.cm.__add(() -> hero.lookAt(boss), 0, null);
            this.cm.__add(() -> boss.spr.get_anim().stopWithStateAnims(), 0, null);
            this.cm.__add((__anon_12167).bind(__ClosureCtx_6270_EnterRoomDeathBoss.Ctx(game, nameBossTxt)), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
            this.cm.__add(() -> HUD.ME.show(null), 0, null);
            this.cm.__add(() -> boss.setNemesisTarget(hero), 0, null);
            this.cm.__add(() -> boss.unlockAi(), 0, null);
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
        var var8: ((Dynamic) -> Void) = (__anon_12176).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(() -> boss.setReady(), 0, null);
            this.cm.__add(() -> this.destroyed = true, 0, null);
        }
    }

    public function triggerEliteScoring(): Void {
        for (es in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 53571) : Array<en.inter.EliteShrine>)) {
            if (!es.used) {
                es.trigger(pr.Game.ME.hero);
            }
        }
    }

    public static function __anon_12124(): Void {
    }

    public static function __anon_12126(hero: __ClosureCtx_6328_EnterRoomDeathBoss): Void {
        (switch (hero) { case __ClosureCtx_6328_EnterRoomDeathBoss.Ctx(_, __param): __param; }).closeAndLock(function() {
        if ((switch (hero) { case __ClosureCtx_6328_EnterRoomDeathBoss.Ctx(_, __param): __param; }).isMain) {
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            (switch (hero) { case __ClosureCtx_6328_EnterRoomDeathBoss.Ctx(__param, _): __param; }).lookAt((switch (hero) { case __ClosureCtx_6328_EnterRoomDeathBoss.Ctx(_, __param): __param; }));
            pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6328_EnterRoomDeathBoss.Ctx(__param, _): __param; }));
        }
    });
    }

    public static function __anon_12128(): Void {
    }

    public static function __anon_12131(shadowSprBack: __ClosureCtx_6342): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = (switch (shadowSprBack) { case __ClosureCtx_6342.Ctx(_, __param): __param; }).tw;
        var var9: (Void -> Dynamic) = () -> (switch (shadowSprBack) { case __ClosureCtx_6342.Ctx(__param, _): __param; }).x;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (shadowSprBack) { case __ClosureCtx_6342.Ctx(__param, _): __param; }).posChanged = true;
        (switch (shadowSprBack) { case __ClosureCtx_6342.Ctx(__param, _): __param; }).x = cast(this_, Float);
    };
        var12 = var11;
        var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, null, curLevelViewport.realX - curLevelViewport.wid * 0.5 - 240.0, 600.0);
    }

    public static function __anon_12134(): Void {
    }

    public static function __anon_12136(): Void {
    }

    public static function __anon_12140(shadowSprFront: __ClosureCtx_6342): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = (switch (shadowSprFront) { case __ClosureCtx_6342.Ctx(_, __param): __param; }).tw;
        var var9: (Void -> Dynamic) = () -> (switch (shadowSprFront) { case __ClosureCtx_6342.Ctx(__param, _): __param; }).x;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = function(this_: Dynamic) {
        (switch (shadowSprFront) { case __ClosureCtx_6342.Ctx(__param, _): __param; }).posChanged = true;
        (switch (shadowSprFront) { case __ClosureCtx_6342.Ctx(__param, _): __param; }).x = cast(this_, Float);
    };
        var12 = var11;
        var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, null, curLevelViewport.realX + curLevelViewport.wid * 0.5 + 240.0, 750.0);
    }

    public static function __anon_12143(): Void {
    }

    public static function __anon_12145(): Void {
    }

    public static function __anon_12147(boss: __ClosureCtx_6347): Void {
        (switch (boss) { case __ClosureCtx_6347.Ctx(__param, _, _): __param; }).get_mvFly().onTargetReached = function() {
        (switch (boss) { case __ClosureCtx_6347.Ctx(__param, _, _): __param; }).setPosPixel((switch (boss) { case __ClosureCtx_6347.Ctx(_, __param, _): __param; }) * 24, ((switch (boss) { case __ClosureCtx_6347.Ctx(__param, _, _): __param; }).cy + (switch (boss) { case __ClosureCtx_6347.Ctx(__param, _, _): __param; }).yr) * 24.0);
        (switch (boss) { case __ClosureCtx_6347.Ctx(__param, _, _): __param; }).resetMove();
        (switch (boss) { case __ClosureCtx_6347.Ctx(_, _, __param): __param; }).cm.signal("targetReached");
    };
    }

    public static function __anon_12152(): Void {
    }

    public static function __anon_12153(): Void {
    }

    public static function __anon_12155(nameBossTxt: __ClosureCtx_6352): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6352.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6352.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6352.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_12159(): Void {
    }

    public static function __anon_12160(): Void {
    }

    public static function __anon_12162(): Void {
    }

    public static function __anon_12164(): Void {
    }

    public static function __anon_12167(game: __ClosureCtx_6270_EnterRoomDeathBoss): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6270_EnterRoomDeathBoss.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6270_EnterRoomDeathBoss.Ctx(_, __param): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt) -> (switch (game) { case __ClosureCtx_6270_EnterRoomDeathBoss.Ctx(_, __param): __param; }).alpha = cast(nameBossTxt, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end((switch (game) { case __ClosureCtx_6270_EnterRoomDeathBoss.Ctx(_, __param): __param; }).remove);
    }

    public static function __anon_12176(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
