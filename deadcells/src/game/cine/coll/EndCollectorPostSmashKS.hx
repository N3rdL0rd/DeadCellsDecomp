// This file has been completely decompiled.
package cine.coll;

import level.LevelAudio;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.Process;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import cine.DoubleHero;
class EndCollectorPostSmashKS extends GameCinematic {
    public var hero: en.Hero;
    public var collectorCorpse: en.CollectorCorpse;
    public var endMask: h2d.Graphics;
    public var roomCenterX: Float;
    public var exitDir: Int;

    public function new() {
        var var10: Room;
        var var13: LevelMap;
        var var45: Room;
        var var47: LevelMap;
        this.exitDir = 0;
        this.roomCenterX = 0.0;
        super();
        this.hero = pr.Game.ME.hero;
        this.endMask = new h2d.Graphics(null);
        this.endMask.alpha = 0.0;
        pr.Game.ME.root.addChildAt(this.endMask, 999);
        var hero3: en.Hero = this.hero;
        if (hero3._level == null) {
            var10 = null;
        } else {
            if (hero3._level == null) {
                var13 = null;
            } else {
                var13 = hero3._level.map;
            }
            var10 = var13.getRoomAt(hero3.cx, hero3.cy);
        }
        var x2: Int = var10.x;
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var45 = null;
        } else {
            if (hero2._level == null) {
                var47 = null;
            } else {
                var47 = hero2._level.map;
            }
            var45 = var47.getRoomAt(hero2.cx, hero2.cy);
        }
        this.roomCenterX = (x2 + var45.x + var45.wid) * 0.5 * 24.0;
        this.exitDir = ((this.hero.cx + this.hero.xr) * 24.0 >= this.roomCenterX ? -1 : 1);
        this.collectorCorpse = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 36999) : Array<Dynamic>)[0];
        Audio.ME.overrideMusic(tool.MusicManager.get("obesvatory_end_loop", null), null, null);
        super.showGameTime();
        this.onResize();
        this.cm.__beginNewQueue();
        this.cm.__add(__anon_16988, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, true), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().playCustomSequence("kickChest", 19, 34, null), 0, null);
        this.cm.__add(__anon_16993, 2000, null);
        this.cm.__add(() -> this.hero.say(Lang.t.get("C'est enfin terminé... Quel gâchis !", null), null, null, null), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_16996, 1000, null);
        this.cm.__add(__anon_16997, 0, "");
        this.cm.__add(() -> this.hero.say(Lang.t.get("Le remède...", null), null, null, null), 0, null);
        this.cm.__add(__anon_16999, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("lookAtHimself", null, null), 0, null);
        this.cm.__add(__anon_17002, 2500, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.hero.say(Lang.t.get("Malgrès le peu que j'en ai bu...On dirait qu'il fonctionne !", null), null, null, null), 0, null);
        this.cm.__add(__anon_17005, 0, "");
        this.cm.__add(() -> this.hero.say(Lang.t.get("Mon enveloppe semble enfin à nouveau lié à mon esprit...", null), null, null, null), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("determined", null, null), 0, null);
        this.cm.__add(__anon_17008, 1000, null);
        this.cm.__add(__anon_17009, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(function() {
        var var24: Float;
        var var28: Int;
        var pf: Platform;
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        var var20: Float = arg0Hero2.cx + arg0Hero2.xr;
        var arg0Hero3: en.Hero = this.hero;
        var arg0ExitDir: Int = this.exitDir;
        if (arg0Hero3.get_pf() == null) {
            var24 = 0.0;
        } else {
            var var26: Float = arg0Hero3.cx + arg0Hero3.xr;
            if (arg0ExitDir == -1) {
                var28 = arg0Hero3.get_pf().left;
            } else {
                pf = arg0Hero3.get_pf();
                var28 = pf.left + pf.wid - 1 + 1;
            }
            var var14: Float = var28;
            var var35: Float = var26 - var14;
            var14 = (var26 - var14 < 0.0 ? -var35 : var35);
            var24 = var14;
        }
        this.walkUntil(arg0Hero, var20 * 24.0 + (var24 - 1.0) * this.exitDir * 24.0, null, 0.1, true, cast 99999, null);
    }, 0, null);
        this.cm.__add(() -> this.cm.__addParallel((__anon_17014).bind(this), 500, null), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> Audio.ME.stopMusic(2.4), 500, null), 0, null);
        this.cm.__add(__anon_17019, 3000, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onDisposeCb = function() {
        pr.Game.ME.user.itemMeta.unlockItem("KingDefault");
        pr.Game.ME.user.story.counters.set("kickedBackByBerserk", 0);
        Main.ME.writeSave();
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        for (var22 in cd2.cdList) {
            if (var22.k == 159383552) {
                cd2.cdList.remove(var22);
                var22.frames = 0.0;
                var22.cb = null;
                cd2.fastCheck.remove(var22.k);
                break;
            }
        }
        var lt: cine.LevelTransition = cine.LevelTransition.gotoNoLoading("Throne");
        lt.onLoad = function() {
        var arg0EndMask: h2d.Graphics = this.endMask;
        if (arg0EndMask != null && arg0EndMask.parent != null) {
            arg0EndMask.parent.removeChild(arg0EndMask);
        }
        new DoubleHero();
        };
    };
    }

    public override function onResize(): Void {
        var var19: Int;
        var var24: Int;
        super.onResize();
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(0, 1.0);
            var endMask2: h2d.Graphics = this.endMask;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var19 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var19 = hxd.Window.getInstance().get_width();
            }
            var var13: Float = var19;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var24 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var24 = hxd.Window.getInstance().get_height();
            }
            endMask2.drawRect(0.0, 0.0, var13, var24);
            this.endMask.endFill();
        }
    }

    public override function update(): Void {
        var var10: Bool;
        var var40: Float;
        var var13: CdInst;
        var var59: CdInst;
        var var71: Bool;
        super.update();
        if (this.cd.fastCheck.exists(847249408)) {
            var cd2: Cooldown = this.cd;
            var var33: Float = (1.0 + Math.random() * 0.5) * this.cd.baseFps;
            if (cd2.fastCheck.exists(851443712)) {
                var10 = true;
            } else {
                var40 = Math.ffloor(var33 * 1000.0) / 1000.0;
                var13 = cd2._getCdObject(851443712);
                if (var13 == null || var40 >= var13.frames || !false) {
                    if (var40 <= 0.0) {
                        if (var13 != null) {
                            cd2.cdList.remove(var13);
                            var13.frames = 0.0;
                            var13.cb = null;
                            cd2.fastCheck.remove(var13.k);
                        }
                    } else {
                        cd2.fastCheck.set(851443712, true);
                        if (var13 != null) {
                            var13.frames = var40;
                        } else {
                            cd2.cdList.push(new CdInst(851443712, var40));
                        }
                    }
                    if (null != null) {
                        if (var40 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var59 = cd2._getCdObject(851443712);
                            if (var59 == null) {
                                throw 'cannot bind onComplete(${851443712}): cooldown ${851443712} isn\'t running';
                            }
                            var59.cb = null;
                        }
                    }
                }
                var10 = false;
            }
            var71 = !var10;
        } else {
            var71 = false;
        }
        if (var71) {
            this.hero.spr.get_anim().play("kickChest", null, null);
            this.delayer.addS(null, function() {
        en.BodyPart.fromEntity(this.collectorCorpse, [6843289], 2.0, null, true, null, null, null, null);
        pr.Game.ME.curLevel.viewport.bumpDir(this.hero.dir, null);
        this.collectorCorpse.bumpAwayFrom(this.hero, null, null);
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_zmb_die.wav", hxd.res.Sound) : hxd.res.Sound);
        var arg0CollectorCorpse2: en.CollectorCorpse = this.collectorCorpse;
        var arg0CollectorCorpse: en.CollectorCorpse = this.collectorCorpse;
        curLevelLAudio.playEventAt(loadCache2, (arg0CollectorCorpse2.cx + arg0CollectorCorpse2.xr) * 24.0, (arg0CollectorCorpse.cy + arg0CollectorCorpse.yr) * 24.0 - arg0CollectorCorpse.hei * 0.5, null, null, null);
    }, 0.66);
        }
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_16988(): Void {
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
        tw2.create_(var8, var10, null, 1.3, null, cast 1000).update(curLevelViewport.updateSizes);
    }

    public static function __anon_16993(): Void {
    }

    public static function __anon_16996(): Void {
    }

    public static function __anon_16997(): Void {
    }

    public static function __anon_16999(): Void {
    }

    public static function __anon_17002(): Void {
    }

    public static function __anon_17005(): Void {
    }

    public static function __anon_17008(): Void {
    }

    public static function __anon_17009(): Void {
    }

    public static function __anon_17014(arg0: EndCollectorPostSmashKS): Void {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = arg0.tw;
        var var3: (Void -> Dynamic) = () -> arg0.endMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> arg0.endMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 1.0, null, cast 2000);
    }

    public static function __anon_17019(): Void {
    }
}
