// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

enum __ClosureCtx_6270 {
    Ctx(arg0: pr.Game, arg1: Text);
}

enum __ClosureCtx_6328 {
    Ctx(arg0: en.Hero, arg1: en.inter.door.BossDoor);
}

enum __ClosureCtx_6330 {
    Ctx(arg0: Text, arg1: EnterRoomBoss);
}

class EnterRoomBoss extends GameCinematic {
    public var boss: en.mob.Boss;

    public function new(hero: en.Hero) {
        var var82: Int;
        var var96: Int;
        var var157: Int;
        var var51: en.inter.door.BossDoor;
        var e4: en.inter.door.BossDoor;
        var var202: Int;
        var var52: en.inter.ForceField;
        var e12: en.inter.ForceField;
        super();
        var game: pr.Game = pr.Game.ME;
        this.boss = hero._level.boss;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        var forceFields: Array<en.inter.ForceField> = pr.Level.inlineL41(hero._level.entitiesByClass, 47407);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null) {
            for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var boss2: en.mob.Boss = this.boss;
            if (boss2._infos == null) {
                boss2._infos = Data.mob.byId.get(boss2.type);
            }
            var name: String = langT.get(boss2._infos.name, null);
            if (Std.is(this.boss, en.mob.boss.Behemoth) && game.user.story.hasEverVisitedLoreRoom("Behemoth4")) {
                name = "Castaing";
            }
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var82 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var82 = hxd.Window.getInstance().get_width();
            }
            var var90: Int = Std.int(var82 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.posChanged = true;
            nameBossTxt.x = var90;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var96 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var96 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt.posChanged = true;
            nameBossTxt.y = var96 * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var skipCine: Bool = false;
            this.cm.__beginNewQueue();
            this.cm.__add(() -> this.boss.lookAt(hero), 0, null);
            this.cm.__add(() -> HUD.ME.hide(null), 0, null);
            var boss3: en.mob.Boss = this.boss;
            if (boss3._infos == null) {
                boss3._infos = Data.mob.byId.get(boss3.type);
            }
            if (boss3._infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        var arg0Boss: en.mob.Boss = this.boss;
        if (arg0Boss._infos == null) {
            arg0Boss._infos = Data.mob.byId.get(arg0Boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Boss._infos.props.combatMusic, null);
        var arg0Boss2: en.mob.Boss = this.boss;
        if (arg0Boss2._infos == null) {
            arg0Boss2._infos = Data.mob.byId.get(arg0Boss2.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(arg0Boss2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(__anon_12084, 500, null);
            this.cm.__add(function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var viewport2: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (__anon_12087).bind(viewport2, _);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.3, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
            if (skipCine) {
                for (e2 in bossDoors) {
                    this.cm.__add(() -> e2.closeAndLock(__anon_12089), 0, null);
                }
                for (e1 in forceFields) {
                    this.cm.__add(() -> e1.close(null), 0, null);
                }
            } else {
                if (bossDoors.length > 0) {
                    var157 = 0;
                    while (var157 < bossDoors.length) {
                        if ((var157 : UInt) >= (bossDoors.length : UInt)) {
                            var51 = null;
                        } else {
                            e4 = bossDoors[var157];
                            var51 = e4;
                        }
                        var157++;
                        this.cm.__add((__anon_12091).bind(__ClosureCtx_6328.Ctx(hero, var51)), 0, null);
                    }
                    this.cm.__add(__anon_12093, 1500, null);
                }
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.boss, false), 0, null);
                this.cm.__add(__anon_12095, 500, null);
                this.cm.__add((__anon_12096).bind(__ClosureCtx_6330.Ctx(nameBossTxt, this)), 0, null);
                this.cm.__add(__anon_12099, 500, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.Boss = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
                if (game.isScoring()) {
                    this.cm.__add(__anon_12101, 500, null);
                    this.cm.__add(() -> this.triggerEliteScoring(), 0, null);
                }
                this.cm.__add(__anon_12103, 2000, null);
                var202 = 0;
                while (var202 < forceFields.length) {
                    if ((var202 : UInt) >= (forceFields.length : UInt)) {
                        var52 = null;
                    } else {
                        e12 = forceFields[var202];
                        var52 = e12;
                    }
                    var202++;
                    this.cm.__add(() -> var52.close(null), 0, null);
                }
                this.cm.__add(__anon_12105, 500, null);
            }
            this.cm.__add(() -> hero.lookAt(this.boss), 0, null);
            this.cm.__add((__anon_12107).bind(__ClosureCtx_6270.Ctx(game, nameBossTxt)), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
            this.cm.__add(() -> HUD.ME.show(null), 0, null);
            this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
            this.cm.__add(() -> this.boss.unlockAi(), 0, null);
            this.cm.__add(function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var viewport2: Viewport = this.boss._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (__anon_12116).bind(viewport2, _);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(() -> this.boss.setReady(), 0, null);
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

    public static function __anon_12084(): Void {
    }

    public static function __anon_12087(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_12089(): Void {
    }

    public static function __anon_12091(hero: __ClosureCtx_6328): Void {
        (switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }).closeAndLock(function() {
        if ((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }).isMain) {
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
            (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }).lookAt((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }));
            pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }));
        }
    });
    }

    public static function __anon_12093(): Void {
    }

    public static function __anon_12095(): Void {
    }

    public static function __anon_12096(nameBossTxt: __ClosureCtx_6330): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6330.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6330.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6330.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_12099(): Void {
    }

    public static function __anon_12101(): Void {
    }

    public static function __anon_12103(): Void {
    }

    public static function __anon_12105(): Void {
    }

    public static function __anon_12107(game: __ClosureCtx_6270): Void {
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
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end((switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).remove);
    }

    public static function __anon_12116(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
