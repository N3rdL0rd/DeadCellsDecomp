// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.Room;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.__ClosureCtx_6266;
import libs.Cooldown.__ClosureCtx_6270;
import libs.Cooldown.CdInst;
import ui.HUD;
class EnterDualBehemoth extends GameCinematic {
    public var boss: en.mob.boss.Behemoth;
    public var secondBoss: en.mob.boss.Behemoth;

    public function new(hero: en.Hero) {
        var var76: Int;
        var var90: Int;
        var var286: Int;
        var var50: en.inter.ForceField;
        var e3: en.inter.ForceField;
        super();
        var game: pr.Game = pr.Game.ME;
        var boss3: en.mob.Boss = hero._level.boss;
        this.boss = (cast boss3 : en.mob.boss.Behemoth);
        if (this.boss != null) {
            this.secondBoss = this.boss.bossRushModifiers.bossRushClone;
        }
        var forceFields: Array<en.inter.ForceField> = pr.Level.inlineL41(hero._level.entitiesByClass, 47407);
        hero.mainSkillsManager.cancelMainSkills(tool.mainSkills.Dodge);
        hero.cancelVelocities();
        hero.resetTpItems();
        if (this.boss != null && this.secondBoss != null) {
            for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var boss5: en.mob.boss.Behemoth = this.boss;
            if (boss5._infos == null) {
                boss5._infos = Data.mob.byId.get(boss5.type);
            }
            var name: String = langT.get(boss5._infos.name, null);
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var76 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var76 = hxd.Window.getInstance().get_width();
            }
            var var84: Int = Std.int(var76 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.posChanged = true;
            nameBossTxt.x = var84;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var90 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var90 = hxd.Window.getInstance().get_height();
            }
            nameBossTxt.posChanged = true;
            nameBossTxt.y = var90 * 0.18;
            nameBossTxt.alpha = 0.0;
            nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
            var skipCine: Bool = false;
            this.cm.__beginNewQueue();
            this.cm.__add(() -> this.boss.lookAt(hero), 0, null);
            this.cm.__add(() -> HUD.ME.hide(null), 0, null);
            var boss4: en.mob.boss.Behemoth = this.boss;
            if (boss4._infos == null) {
                boss4._infos = Data.mob.byId.get(boss4.type);
            }
            if (boss4._infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        var arg0Boss: en.mob.boss.Behemoth = this.boss;
        if (arg0Boss._infos == null) {
            arg0Boss._infos = Data.mob.byId.get(arg0Boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Boss._infos.props.combatMusic, null);
        var arg0Boss2: en.mob.boss.Behemoth = this.boss;
        if (arg0Boss2._infos == null) {
            arg0Boss2._infos = Data.mob.byId.get(arg0Boss2.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(arg0Boss2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(__anon_11614, 500, null);
            if (skipCine) {
                for (e1 in forceFields) {
                    this.cm.__add(() -> e1.close(null), 0, null);
                }
                this.cm.__add(() -> {
        var var4: Room;
        var var7: LevelMap;
        var boss2: en.mob.boss.Behemoth = this.boss;
        if (boss2._level == null) {
            var4 = null;
        } else {
            if (boss2._level == null) {
                var7 = null;
            } else {
                var7 = boss2._level.map;
            }
            var4 = var7.getRoomAt(boss2.cx, boss2.cy);
        }
        var var22: Float = this.boss.battleZone.width / 2.0;
        var var30: Int = var4.x + this.boss.battleZone.cx + Std.int(var22);
        hero.setPosCase(var30, hero.cy, null, null);
        return;
    }, 0, null);
                this.cm.__add(function() {
        var var5: Room;
        var var8: LevelMap;
        var arg0Boss: en.mob.boss.Behemoth = this.boss;
        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
        if (arg0Boss._level == null) {
            var5 = null;
        } else {
            if (arg0Boss._level == null) {
                var8 = null;
            } else {
                var8 = arg0Boss._level.map;
            }
            var5 = var8.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        arg0SecondBoss.setPosCase(var5.x + this.boss.battleZone.cx + 1, this.secondBoss.cy, null, null);
    }, 0, null);
                this.cm.__add(() -> this.secondBoss.visible = true, 0, null);
            } else {
                this.cm.__add(__anon_11619, 0, null);
                this.cm.__add(() -> {
        var var4: Room;
        var var7: LevelMap;
        var boss2: en.mob.boss.Behemoth = this.boss;
        if (boss2._level == null) {
            var4 = null;
        } else {
            if (boss2._level == null) {
                var7 = null;
            } else {
                var7 = boss2._level.map;
            }
            var4 = var7.getRoomAt(boss2.cx, boss2.cy);
        }
        this.heroWalkUntil(hero, (var4.x + this.boss.battleZone.cx + this.boss.battleZone.width / 3.0) * 24.0, 1, 2.0, null);
        return;
    }, 0, null);
                this.cm.__add(__anon_11621, 0, "walk");
                this.cm.__add(__anon_11622, 500, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.boss, false), 0, null);
                this.cm.__add(__anon_11624, 1500, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
                this.cm.__add(__anon_11626, 0, null);
                this.cm.__add(function() {
        var var5: Room;
        var var8: LevelMap;
        var arg0Boss: en.mob.boss.Behemoth = this.boss;
        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
        if (arg0Boss._level == null) {
            var5 = null;
        } else {
            if (arg0Boss._level == null) {
                var8 = null;
            } else {
                var8 = arg0Boss._level.map;
            }
            var5 = var8.getRoomAt(arg0Boss.cx, arg0Boss.cy);
        }
        arg0SecondBoss.setPosCase(var5.x + this.boss.battleZone.cx + 1, this.secondBoss.cy - 9, null, null);
    }, 0, null);
                this.cm.__add(() -> this.secondBoss.dy = -3.0, 0, null);
                this.cm.__add(() -> this.secondBoss.visible = true, 0, null);
                this.cm.__add(() -> this.secondBoss.setAffectS(63, 10.0, 0.0, null), 0, null);
                this.cm.__add(() -> this.secondBoss.lookAt(hero), 0, null);
                this.cm.__add(() -> this.secondBoss.onLandCb = () -> this.cm.signal("bossLand"), 0, null);
                this.cm.__add(__anon_11636, 0, "bossLand");
                this.cm.__add(() -> this.secondBoss.onLandCb = null, 0, null);
                this.cm.__add(() -> this.secondBoss.spr.get_anim().play("behemothLand", null, null).loop(null), 0, null);
                this.cm.__add(function() {
        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
        var arg0SecondBoss2: en.mob.boss.Behemoth = this.secondBoss;
        pr.Game.ME.curLevel.fx.landHeavy((arg0SecondBoss.cx + arg0SecondBoss.xr) * 24.0, (arg0SecondBoss2.cy + arg0SecondBoss2.yr) * 24.0, null, null);
    }, 0, null);
                this.cm.__add(() -> hero.bump(0.5, -0.2, null), 0, null);
                this.cm.__add(() -> hero.lookAt(this.secondBoss), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
                this.cm.__add(__anon_11643, 500, null);
                this.cm.__add(__anon_11644, 0, null);
                this.cm.__add(() -> this.secondBoss.spr.get_anim().play("behemothRise", null, null).play("behemothWalkIdleB", 1, true), 0, null);
                this.cm.__add(__anon_11648, 1000, null);
                this.cm.__add(() -> hero.spr.get_anim().play("travolta", null, null), 0, null);
                this.cm.__add(__anon_11650, 1000, null);
                this.cm.__add((__anon_11651).bind(__ClosureCtx_6266.Ctx(nameBossTxt, this)), 0, null);
                this.cm.__add(__anon_11654, 500, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.boss.Behemoth = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
                this.cm.__add(function() {
        var arg0SecondBoss: en.mob.boss.Behemoth = this.secondBoss;
        if (arg0SecondBoss.life > 0 && !arg0SecondBoss.destroyed) {
            arg0SecondBoss.onScream();
        }
    }, 0, null);
                if (game.isScoring()) {
                    this.cm.__add(__anon_11657, 500, null);
                    this.cm.__add(() -> this.triggerEliteScoring(), 0, null);
                }
                this.cm.__add(__anon_11659, 2000, null);
                var286 = 0;
                while (var286 < forceFields.length) {
                    if ((var286 : UInt) >= (forceFields.length : UInt)) {
                        var50 = null;
                    } else {
                        e3 = forceFields[var286];
                        var50 = e3;
                    }
                    var286++;
                    this.cm.__add(() -> var50.close(null), 0, null);
                }
                this.cm.__add(__anon_11661, 500, null);
            }
            this.cm.__add(() -> hero.lookAt(this.boss), 0, null);
            this.cm.__add((__anon_11663).bind(__ClosureCtx_6270.Ctx(game, nameBossTxt)), 0, null);
            this.cm.__add(() -> HUD.ME.show(null), 0, null);
            this.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
            this.cm.__add(() -> this.boss.unlockAi(), 0, null);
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

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_11614(): Void {
    }

    public static function __anon_11619(): Void {
        var var44: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        var var28: Float = Math.ffloor(8.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(159383552);
        if (var11 == null || var28 >= var11.frames || !false) {
            if (var28 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var11 != null) {
                    var11.frames = var28;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var28));
                }
            }
            if (null != null) {
                if (var28 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var44 = cd2._getCdObject(159383552);
                    if (var44 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var44.cb = null;
                }
            }
        }
    }

    public static function __anon_11621(): Void {
    }

    public static function __anon_11622(): Void {
    }

    public static function __anon_11624(): Void {
    }

    public static function __anon_11626(): Void {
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
        tw2.create_(var8, var10, null, 0.8, null, 300.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_11636(): Void {
    }

    public static function __anon_11643(): Void {
    }

    public static function __anon_11644(): Void {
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

    public static function __anon_11648(): Void {
    }

    public static function __anon_11650(): Void {
    }

    public static function __anon_11651(nameBossTxt: __ClosureCtx_6266): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6266.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6266.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6266.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_11654(): Void {
    }

    public static function __anon_11657(): Void {
    }

    public static function __anon_11659(): Void {
    }

    public static function __anon_11661(): Void {
    }

    public static function __anon_11663(game: __ClosureCtx_6270): Void {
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
}
