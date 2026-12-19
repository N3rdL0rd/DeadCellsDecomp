// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;




class EnterRoomGardenerBoss extends GameCinematic {
    public var boss: en.mob.Boss;

    public function new(hero: en.Hero) {
        super();
        var game: pr.Game = pr.Game.ME;
        this.boss = hero._level.boss;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        var forceFields: Array<en.inter.ForceField> = pr.Level.inlineL41(hero._level.entitiesByClass, 47407);
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        var var61: Bool;
        if (this.boss != null) {
            var boss2: en.mob.Boss = this.boss;
            var61 = boss2.life > 0 && !boss2.destroyed;
        } else {
            var61 = false;
        }
        if (var61) {
            for (e in (cast pr.Level.inlineL41(this.boss._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var langT: GetText = Lang.t;
            var boss3: en.mob.Boss = this.boss;
            if (boss3._infos == null) {
                boss3._infos = Data.mob.byId.get(boss3.type);
            }
            var name: String = langT.get(boss3._infos.name, null);
            this.boss.setReady();
            this.boss.unlockAi();
            var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
            game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
            var var82: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var82 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var82 = hxd.Window.getInstance().get_width();
            }
            var var90: Int = Std.int(var82 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
            nameBossTxt.posChanged = true;
            nameBossTxt.x = var90;
            var var96: Int;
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
            this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
            var boss4: en.mob.Boss = this.boss;
            if (boss4._infos == null) {
                boss4._infos = Data.mob.byId.get(boss4.type);
            }
            if (boss4._infos.props.combatMusic != null) {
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
            this.cm.__add(function(): Void {

    
        }, 750, null);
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
        var var9: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var10 = var9;
        tw2.create_(var8, var10, null, 1.3, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
            if (skipCine) {
                for (e2 in bossDoors) {
                    this.cm.__add(function(): Void {
        e2.closeAndLock(function(): Void {

    
        });
    }, 0, null);
                }
                for (e1 in forceFields) {
                    this.cm.__add(function(): Void {
        e1.close(null);
    }, 0, null);
                }
            } else {
                if (bossDoors.length > 0) {
                    var var152: Int;
                    var152 = 0;
                    while (var152 < bossDoors.length) {
                        var var47: en.inter.door.BossDoor;
                        if ((var152 : UInt) >= (bossDoors.length : UInt)) {
                            var47 = null;
                        } else {
                            var e4: en.inter.door.BossDoor;
                            e4 = bossDoors[var152];
                            var47 = e4;
                        }
                        var152++;
                        this.cm.__add(function(): Void {

        var47.closeAndLock(function() {
        if (var47.isMain) {
            hero.lookAt(var47);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
        }
    });
    
        }, 0, null);
                    }
                    this.cm.__add(function(): Void {

    
        }, 750, null);
                }
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.boss, false);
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
                this.cm.__add(function(): Void {

    
        }, 1500, null);
                this.cm.__add(function() {
        var arg0Boss: en.mob.Boss = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
                if (game.isScoring()) {
                    this.cm.__add(function(): Void {

    
        }, 500, null);
                    this.cm.__add(function(): Void {
        this.triggerEliteScoring();
    }, 0, null);
                }
                this.cm.__add(function(): Void {

    
        }, 1000, null);
                var var197: Int;
                var197 = 0;
                while (var197 < forceFields.length) {
                    var var48: en.inter.ForceField;
                    if ((var197 : UInt) >= (forceFields.length : UInt)) {
                        var48 = null;
                    } else {
                        var e12: en.inter.ForceField;
                        e12 = forceFields[var197];
                        var48 = e12;
                    }
                    var197++;
                    this.cm.__add(function(): Void {
        var48.close(null);
    }, 0, null);
                }
                this.cm.__add(function(): Void {

    
        }, 500, null);
            }
            this.cm.__add(function(): Void {
        hero.lookAt(this.boss);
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
        this.boss.setNemesisTarget(hero);
    }, 0, null);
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
        var var9: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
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
