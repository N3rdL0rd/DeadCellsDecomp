// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.MLib;
import libs.data.GetText;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Color;
import libs.misc.Lib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;
import ui.GameOver;
import tool.Cooldown.__ClosureCtx_6477;
import tool.Cooldown.__ClosureCtx_6484;
class FakeHeroDeath extends GameCinematic {
    public var container: TopFx;
    public var hero: en.Hero;
    public var corpse: en.HeroDeadCorpse;
    public var mask: h2d.Bitmap;
    public var queen: en.mob.boss.Queen;
    public var gameOverScreen: GameOver;
    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var hom: en.Homunculus;
    public var pool: ParticlePool;
    public var fxSb: HSpriteBatch;
    public var heroDeathChannel: hxd.snd.Channel;
    public var baseColor: Int;
    public var furyColor: Int;
    public var lostBody: Bool;
    public var moveTimeS: Float;
    public var recoveringHero: Bool;
    public var recoverX: Float;
    public var recoverY: Float;

    public function new(e: en.Hero, q: en.mob.boss.Queen, lostBody: Bool, skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, heroDeathChannel: hxd.snd.Channel) {
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var cdInst8: tool.Cooldown.CdInst;
        var heroHealAmount: Int;
        var var406: Int;
        var queenDmgAmount: Int;
        var var65: LevelMap;
        var var475: LevelMap;
        var cx2: Int;
        var var479: Int;
        var yr2: Float;
        var var68: LevelMap;
        var groundYr: Float;
        var var523: Bool;
        var var505: LevelMap;
        var var507: Int;
        var var508: Int;
        this.recoverY = -0.25;
        this.recoverX = -1.0;
        this.recoveringHero = false;
        this.moveTimeS = 3.0;
        this.furyColor = 16744448;
        this.baseColor = 2001377;
        super();
        this.hero = e;
        this.queen = q;
        this.inf = skillInf;
        this.heroDeathChannel = heroDeathChannel;
        this.lostBody = lostBody;
        if (this.queen.get_isInCutScreenPhase()) {
            this.queen.prepareLevelUp();
        }
        this.queen.lockAiS(99999.0);
        for (e1 in this.hero._level.entities) {
            e1.hideUI();
        }
        this.container = new TopFx(null);
        this.hero._level.scroller.addChildAt(this.container, Const.DP_FOREGROUND);
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, null, null), this.container);
        var maskTile: h2d.Tile = this.mask.tile;
        maskTile.dx = -Std.int(0.5 * maskTile.width);
        maskTile.dy = -Std.int(0.5 * maskTile.height);
        var heroDeadCorpse: en.HeroDeadCorpse = new en.HeroDeadCorpse(this, this.hero);
        heroDeadCorpse.init();
        this.corpse = heroDeadCorpse;
        this.container.addChild(this.corpse.spr);
        if (!lostBody) {
            pr.Game.ME.curLevel.viewport.track(this.corpse, null);
        }
        this.hero.visible = false;
        var heroCd2: tool.Cooldown = this.hero.cd;
        var var122: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = heroCd2.fastCheck.get(-1807745024);
        if (get3 == null || var122 >= get3.frames || !false) {
            if (var122 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    heroCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    heroCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var122;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1807745024, var122);
                    heroCd2.fastCheck.set(-1807745024, cdInst2);
                    heroCd2.cdList.push(cdInst2);
                }
            }
        }
        var heroCd3: tool.Cooldown = this.hero.cd;
        var var150: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = heroCd3.fastCheck.get(815792128);
        if (get4 == null || var150 >= get4.frames || !false) {
            if (var150 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    heroCd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    heroCd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var150;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(815792128, var150);
                    heroCd3.fastCheck.set(815792128, cdInst3);
                    heroCd3.cdList.push(cdInst3);
                }
            }
        }
        var heroCd4: tool.Cooldown = this.hero.cd;
        var var181: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get5: tool.Cooldown.CdInst = heroCd4.fastCheck.get(335544320);
        if (get5 == null || var181 >= get5.frames || !false) {
            if (var181 <= 0.0 && get5 != null) {
                if (get5 != null) {
                    heroCd4.cdList.remove(get5);
                    get5.frames = 0.0;
                    heroCd4.fastCheck.remove(get5.k);
                }
            } else {
                if (get5 != null) {
                    get5.frames = var181;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(335544320, var181);
                    heroCd4.fastCheck.set(335544320, cdInst4);
                    heroCd4.cdList.push(cdInst4);
                }
            }
        }
        var heroCd5: tool.Cooldown = this.hero.cd;
        var var212: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get6: tool.Cooldown.CdInst = heroCd5.fastCheck.get(264241152);
        if (get6 == null || var212 >= get6.frames || !false) {
            if (var212 <= 0.0 && get6 != null) {
                if (get6 != null) {
                    heroCd5.cdList.remove(get6);
                    get6.frames = 0.0;
                    heroCd5.fastCheck.remove(get6.k);
                }
            } else {
                if (get6 != null) {
                    get6.frames = var212;
                } else {
                    cdInst5 = new tool.Cooldown.CdInst(264241152, var212);
                    heroCd5.fastCheck.set(264241152, cdInst5);
                    heroCd5.cdList.push(cdInst5);
                }
            }
        }
        var heroCd6: tool.Cooldown = this.hero.cd;
        var var243: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get7: tool.Cooldown.CdInst = heroCd6.fastCheck.get(736100352);
        if (get7 == null || var243 >= get7.frames || !false) {
            if (var243 <= 0.0 && get7 != null) {
                if (get7 != null) {
                    heroCd6.cdList.remove(get7);
                    get7.frames = 0.0;
                    heroCd6.fastCheck.remove(get7.k);
                }
            } else {
                if (get7 != null) {
                    get7.frames = var243;
                } else {
                    cdInst6 = new tool.Cooldown.CdInst(736100352, var243);
                    heroCd6.fastCheck.set(736100352, cdInst6);
                    heroCd6.cdList.push(cdInst6);
                }
            }
        }
        var heroCd7: tool.Cooldown = this.hero.cd;
        var var274: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get8: tool.Cooldown.CdInst = heroCd7.fastCheck.get(1258291199);
        if (get8 == null || var274 >= get8.frames || !false) {
            if (var274 <= 0.0 && get8 != null) {
                if (get8 != null) {
                    heroCd7.cdList.remove(get8);
                    get8.frames = 0.0;
                    heroCd7.fastCheck.remove(get8.k);
                }
            } else {
                if (get8 != null) {
                    get8.frames = var274;
                } else {
                    cdInst7 = new tool.Cooldown.CdInst(1258291199, var274);
                    heroCd7.fastCheck.set(1258291199, cdInst7);
                    heroCd7.cdList.push(cdInst7);
                }
            }
        }
        var heroCd8: tool.Cooldown = this.hero.cd;
        var var305: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get9: tool.Cooldown.CdInst = heroCd8.fastCheck.get(1256194049);
        if (get9 == null || var305 >= get9.frames || !false) {
            if (var305 <= 0.0 && get9 != null) {
                if (get9 != null) {
                    heroCd8.cdList.remove(get9);
                    get9.frames = 0.0;
                    heroCd8.fastCheck.remove(get9.k);
                }
            } else {
                if (get9 != null) {
                    get9.frames = var305;
                } else {
                    cdInst8 = new tool.Cooldown.CdInst(1256194049, var305);
                    heroCd8.fastCheck.set(1256194049, cdInst8);
                    heroCd8.cdList.push(cdInst8);
                }
            }
        }
        this.hero.setAffectS(13, 99999.0);
        if (this.queen != null && this.queen.spr != null) {
            var corpse2: en.HeroDeadCorpse = this.corpse;
            var var337: Int = (-this.hero.lastAtkData.dirSourceToTarget() >= 0 ? 1 : -1);
            if (corpse2.onDirChange != null && corpse2.dir != var337) {
                corpse2.onDirChange(var337);
            }
            corpse2.dir = var337;
            this.queen.setSpriteParent(this.container);
        }
        var homunculus: en.Homunculus = new en.Homunculus(this.hero._level, 0, 0, true, false, null);
        homunculus.init();
        this.hom = homunculus;
        this.hom.setSpriteParent(this.container);
        this.hom.hasGravity = false;
        this.hom.disableRepellingForS(99999.0, true);
        this.hom.bodyScale = 0.0;
        var hom2: en.Homunculus = this.hom;
        var var361: Int = (-this.corpse.dir >= 0 ? 1 : -1);
        if (hom2.onDirChange != null && hom2.dir != var361) {
            hom2.onDirChange(var361);
        }
        hom2.dir = var361;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pool = new ParticlePool(assetsFx.pages[0], 200, 30);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new HSpriteBatch(assetsFx2.pages[0], null);
        this.fxSb.hasRotationScale = true;
        this.container.addChild(this.fxSb);
        var var396: Float = this.hero.maxLife * 0.2;
        if (var396 > 0.0) {
            var var400: Int = Std.int(var396 + 0.5);
            heroHealAmount = (var400 < var396 ? var400 + 1 : var400);
        } else {
            if (var396 < 0.0) {
                var406 = Std.int(var396 - 0.5);
                heroHealAmount = (var406 < var396 ? var406 + 1 : var406);
            } else {
                heroHealAmount = 0;
            }
        }
        var var415: Float = this.queen.maxLife * 0.02;
        if (var415 >= 0.0) {
            queenDmgAmount = Std.int(var415);
        } else {
            var var417: Int = Std.int(var415);
            queenDmgAmount = (var415 == var417 ? var417 : var417 - 1);
        }
        var startDurationF: Int = 19;
        Audio.ME.fadeMusicToVolume(0.0, cast 4, this.pauseMusic);
        this.cm.__beginNewQueue();
        if (lostBody) {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 0, 1.0, cast 2000);
    }, 0, null);
            this.cm.__add(__anon_12906, 500, null);
            this.cm.__add(() -> this.gameOverScreen = this.gameOverTitle(), 0, null);
        } else {
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 0, 0.6, 500.0);
    }, 0, null);
            this.cm.__add(() -> Boot.ME.slowMo(0.8, 0.25, true, false), 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.dispShockWave((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, 10.0, null, null);
    }, 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.customMask(12976128, 0.35, 0.04, 0.1, 0.15000000000000002, null), 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.bleeding((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, this.corpse.dir);
    }, 0, null);
            this.cm.__add(() -> this.corpse.startLethalFall(), 0, null);
            this.cm.__add(__anon_12916, 1000, null);
            this.cm.__add(() -> this.gameOverScreen = this.gameOverTitle(), 0, null);
            this.cm.__add(__anon_12918, 0, "corpseStabilized");
            var corpse3: en.HeroDeadCorpse = this.corpse;
            if (corpse3._level != null) {
                if (corpse3._level == null) {
                    var65 = null;
                } else {
                    var65 = corpse3._level.map;
                }
                if (var65 != null) {
                    if (corpse3._level == null) {
                        var475 = null;
                    } else {
                        var475 = corpse3._level.map;
                    }
                    cx2 = corpse3.cx;
                    var479 = corpse3.cy + 1;
                    if (cx2 < 0 || cx2 >= var475.wid || var479 < 0 || var479 >= var475.hei || var475.collisions[cx2 + var479 * var475.wid] & 1 != 0) {
                        yr2 = corpse3.yr;
                        if (corpse3._level == null) {
                            var68 = null;
                        } else {
                            var68 = corpse3._level.map;
                        }
                        groundYr = var68.getGroundYr(corpse3.cx, corpse3.cy, corpse3.xr, corpse3.yr);
                        if (yr2 >= groundYr && corpse3.dy == 0.0) {
                            var523 = true;
                        } else {
                            if (!corpse3.ignoreSlopes && Math.abs(corpse3.dy) < 0.1) {
                                if (corpse3._level == null) {
                                    var505 = null;
                                } else {
                                    var505 = corpse3._level.map;
                                }
                                var507 = corpse3.cx;
                                var508 = corpse3.cy;
                                var523 = var507 >= 0 && var507 < var505.wid && var508 >= 0 && var508 < var505.hei && var505.collisions[var507 + var508 * var505.wid] & 512 != 0;
                            } else {
                                var523 = false;
                            }
                        }
                    } else {
                        if (!corpse3.ignoreSlopes && Math.abs(corpse3.dy) < 0.1) {
                            if (corpse3._level == null) {
                                var505 = null;
                            } else {
                                var505 = corpse3._level.map;
                            }
                            var507 = corpse3.cx;
                            var508 = corpse3.cy;
                            var523 = var507 >= 0 && var507 < var505.wid && var508 >= 0 && var508 < var505.hei && var505.collisions[var507 + var508 * var505.wid] & 512 != 0;
                        } else {
                            var523 = false;
                        }
                    }
                } else {
                    var523 = false;
                }
            } else {
                var523 = false;
            }
            if (!var523 || this.corpse.cd.fastCheck.exists(264241152)) {
                this.cm.__add(() -> this.lostBody = true, 0, null);
            }
            this.cm.__add(() -> this.delayer.cancelById("inCaseOfLongFall"), 0, null);
            this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 500.0);
    }, 0, null);
            if (this.queen != null && !this.queen.destroyed) {
                this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.queen.sprAlpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.queen.set_sprAlpha(cast(_setV, Float));
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 0.0, cast 700);
    }, 0, null);
            }
            this.cm.__add(() -> this.homunculusExit(), 0, null);
            this.cm.__add(__anon_12928, 500, null);
        }
        this.cm.__add(__anon_12929, 1700, null);
        this.cm.__add(() -> heroDeathChannel.stop(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.queen, null), 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 0.0, 200.0);
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.queen.sprAlpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.queen.set_sprAlpha(cast(_setV, Float));
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 200.0);
    }, 0, null);
        this.cm.__add(__anon_12938, 500, null);
        this.cm.__add(() -> this.gameOverScreen.dispose(), 0, null);
        this.cm.__add(() -> this.queen.say(GetText.inlineL113(Lang.t, "Oh no you don't! || Queen reacting to first hero death before reviving him.", null), null, null, null), 0, null);
        this.cm.__add(() -> this.queen.spr.get_anim().unsuspend(), 0, null);
        this.cm.__add(() -> this.hero.visible = true, 0, null);
        this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        this.hero.setPosPixel((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0);
    }, 0, null);
        this.cm.__add(function() {
        var var5: Int;
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen == null) {
            var5 = arg0Hero2.dir;
        } else {
            var5 = ((arg0Queen.cx + arg0Queen.xr) * 24.0 < (arg0Hero2.cx + arg0Hero2.xr) * 24.0 ? -1 : 1);
        }
        var var20: Int = (var5 >= 0 ? 1 : -1);
        if (arg0Hero.onDirChange != null && arg0Hero.dir != var20) {
            arg0Hero.onDirChange(var20);
        }
        arg0Hero.dir = var20;
    }, 0, null);
        this.cm.__add(function() {
        var loop2: AnimManager = this.hero.spr.get_anim().play("Choke", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
        }
    }, 0, null);
        this.cm.__add(() -> this.hero.setDepth(Const.DP_ROOM_MAIN), 0, null);
        this.cm.__add(() -> this.queen.setDepth(Const.DP_ROOM_MAIN), 0, null);
        this.cm.__add(() -> this.hom.kill(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.queen, null), 0, null);
        this.cm.__add(() -> this.corpse.destroy(), 0, null);
        this.cm.__add(() -> this.repeat(this.holdHeroFx, this.moveTimeS, 0.04), 0, null);
        this.cm.__add(() -> this.queen.spr.get_anim().play("bulletStop", null, null).setPlayRatio(0.66), 0, null);
        this.cm.__add(() -> this.recalHeroToQueen(), 0, null);
        this.cm.__add(() -> this.queen.spr.get_anim().play("idleBulletStop", null, null).play("bulletStop", 99999, true), 0, null);
        this.cm.__add(__anon_12955, 0, "heroBack");
        this.cm.__add(function() {
        var anim: AnimManager = this.hero.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 1.0;
        }
    }, 0, null);
        this.cm.__add(() -> this.queen.handGlintFx(), 0, null);
        this.cm.__add(() -> this.queen.grabbedHero = this.hero, 0, null);
        this.cm.__add(function() {
        var setPlayRatio2: AnimManager = this.queen.spr.get_anim().play("grab", null, null).setPlayRatio(0.66);
        if (!setPlayRatio2.destroyed && setPlayRatio2.stack.length > 0) {
            setPlayRatio2.stack[setPlayRatio2.stack.length - 1].speed = 0.5;
        }
        setPlayRatio2.stopOnLastFrame().onEnd(() -> this.cm.signal("beheadedRisen"));
    }, 0, null);
        this.cm.__add(__anon_12961, 0, "beheadedRisen");
        this.cm.__add(() -> this.queen.say(GetText.inlineL113(Lang.t, "I'm not done with you. || After Queen recovered beheaded's corpse and is about to revive him.", null), null, null, null), 0, null);
        this.cm.__add(() -> this.hideBars((__anon_12964).bind(this)), 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        var var20: Float = Math.ffloor(2.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(805306368);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(805306368, var20);
                    heroCd.fastCheck.set(805306368, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(__anon_12966, 400, null);
        this.cm.__add(() -> {
        var framesToSec2: Float = this.framesToSec(2 * startDurationF);
        this.repeat(this.headCharge, framesToSec2, 0.03);
        return;
    }, 0, null);
        this.cm.__add((__anon_12968).bind(__ClosureCtx_6477.Ctx(startDurationF, this)), 0, null);
        this.cm.__add(__anon_12970, 0, "pop");
        this.cm.__add(() -> this.hero.pushScarf(2.0), 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5, this.furyColor, 240.0, cast 2, 0.5, null);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.heroHeadPopFinal(this.hero, this.furyColor, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.3, 1.0, 1.0), 0, null);
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = null, 0, null);
        this.cm.__add(() -> this.hero.setHeadMode(tool.HeadMode.Electric(16742656, 15213312), 1.5, null), 0, null);
        this.cm.__add(function() {
        var anim: AnimManager = this.hero.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.0;
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.flaskHeal(this.hero, 2337619), 0, null);
        this.cm.__add(this.hero.heal.bind(heroHealAmount), 0, null);
        this.cm.__add(this.hitQueenFor.bind(queenDmgAmount), 0, null);
        this.cm.__add(__anon_12981, 200, null);
        this.cm.__add(this.hero.heal.bind(heroHealAmount), 0, null);
        this.cm.__add(this.hitQueenFor.bind(queenDmgAmount), 0, null);
        this.cm.__add(__anon_12984, 200, null);
        this.cm.__add(this.hero.heal.bind(heroHealAmount), 0, null);
        this.cm.__add(this.hitQueenFor.bind(queenDmgAmount), 0, null);
        this.cm.__add(__anon_12987, 200, null);
        this.cm.__add(this.hero.heal.bind(heroHealAmount), 0, null);
        this.cm.__add(this.hitQueenFor.bind(queenDmgAmount), 0, null);
        this.cm.__add(__anon_12990, 200, null);
        this.cm.__add(this.hero.heal.bind(heroHealAmount), 0, null);
        this.cm.__add(this.hitQueenFor.bind(queenDmgAmount), 0, null);
        this.cm.__add(__anon_12993, 500, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(-1807745024);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(815792128);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(335544320);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(264241152);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(736100352);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1258291199);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1256194049);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(() -> this.hero.removeAllAffects(13), 0, null);
        this.cm.__add(function() {
        var anim: AnimManager = this.hero.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 2.0;
        }
    }, 0, null);
        this.cm.__add(() -> this.queen.say(GetText.inlineL113(Lang.t, "Now fight. For real, this time. || After Queen revived the beheaded.", null), null, null, null), 0, null);
        this.cm.__add(() -> this.queen.unlockAi(), 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var queenCd: tool.Cooldown = this.queen.cd;
        var var20: Float = Math.ffloor(3.0 * this.queen.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = queenCd.fastCheck.get(-1755316224);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    queenCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    queenCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1755316224, var20);
                    queenCd.fastCheck.set(-1755316224, cdInst);
                    queenCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add(() -> this.hero.hasGravity = true, 0, null);
        this.cm.__add(() -> this.prepareForThrow(), 0, null);
        this.cm.__add(() -> this.restartMusic(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.delayer.addS("inCaseOfLongFall", function() {
        if (this.corpse.hasGravity) {
            this.cm.signal("corpseStabilized");
            pr.Game.ME.curLevel.viewport.stopTracking();
        }
    }, 3.0);
    }

    public function pauseMusic(): Void {
        Audio.ME.musicOverride.set_pause(true);
    }

    public function restartMusic(): Void {
        var var1: Audio = Audio.ME;
        var queen2: en.mob.boss.Queen = this.queen;
        if (queen2._infos == null) {
            queen2._infos = Data.mob.byId.get(queen2.type);
        }
        var1.overrideMusic(tool.MusicManager.get(queen2._infos.props.combatMusic, null), null, null);
        Audio.ME.musicOverride.set_pause(false);
        var musicOverride2: hxd.snd.Channel = Audio.ME.musicOverride;
        var queen3: en.mob.boss.Queen = this.queen;
        if (queen3._infos == null) {
            queen3._infos = Data.mob.byId.get(queen3.type);
        }
        musicOverride2.set_position(cast(queen3._infos.props.range, Float));
        Audio.ME.fadeOverrideMusicToVolume(1.0, 0.33, null);
    }

    public function hitQueenFor(dmg: Int): Void {
        var queen2: en.mob.boss.Queen = this.queen;
        queen2.life -= dmg;
        this.queen.colorBlink(16711680, 0.9, 0.15);
    }

    public function prepareForThrow(): Void {
        this.queen.throwHeroSkill.prepare(null);
        this.hero.lockControlsS(2.0);
        var throwInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.queen.getOldSkillInfos("throwHero");
        this.queen.throwHeroSkill.chargeF = throwInf.hitFrame * 2;
    }

    public function headCharge(r: Float): Void {
        pr.Game.ME.curLevel.fx.heroHeadCharge(this.hero, r, this.furyColor);
        var var10: Null<Float> = 0.05;
        var var11: Null<Float> = 0.03;
        if (var11 == null) {
            var11 = 0.1;
        }
        if (var10 == null) {
            var10 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(this.baseColor, cast(var10, Float), 0.04, cast(var11, Float), cast(var11, Float) * 1.5, null);
        var var46: pr.Level = this.hero._level;
        var hero7: en.Hero = this.hero;
        var var66: Float = (hero7.cx + hero7.xr) * 24.0 + (10.0 + Math.random() * 90.0) * (Std.random(2) * 2 - 1);
        var hero2: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        FlashLight.create(var46, var66, (hero2.cy + hero2.yr) * 24.0 - ((hero3.cy + hero3.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor, 144.0, 0.35, 0.2, null);
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var hero8: en.Hero = this.hero;
        var hero4: en.Hero = this.hero;
        var var118: Float = (hero4.cx + hero4.xr) * 24.0 + (40.0 + Math.random() * (40.0 + 150.0 * (1.0 - r) - 40.0)) * (Std.random(2) * 2 - 1);
        var hero5: en.Hero = this.hero;
        var var122: Float = hero5.cy + hero5.yr;
        var headX: Float = this.hero.get_headX();
        var hero9: en.Hero = this.hero;
        var hero6: en.Hero = this.hero;
        curLevelFx.heroHeadLightnings(hero8, var118, var122 * 24.0, headX, (hero9.cy + hero9.yr) * 24.0 - ((hero6.cy + hero6.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor);
    }

    public function holdHeroFx(r: Float): Void {
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.queen._level.fx;
        var fxTile: tool.FxTileCache = Assets.fxTile;
        var var35: ((HParticle) -> Void) = this.queen._level.fx._trackEntity;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var followFunction: ((HParticle) -> Void) = var35;
        var tracked: en.Hero = this.hero;
        var sizeScale: Float = 2.0;
        var colorHot: Int = 11158783;
        var colorCold: Int = 8913117;
        GRID = 24;
        PI = 3.1416;
        var n: Int = 2;
        var i: Int = 0;
        while (i < n) {
            i++;
            var lifeS: Float = 0.15;
            var p: HParticle = fx.allocBgNormal(fx.getTile("fxBlurrySmoke"), (tracked.cx + tracked.xr) * 24.0 + rnd(0.0, 5.0, true) * sizeScale, (tracked.cy + tracked.yr) * 24.0 - tracked.hei * 0.5 + rnd(0.0, 5.0, true) * sizeScale, (null : { var __alloc: Int; }));
            var pT: h2d.Tile = p.t;
            var width2: Int = pT.width;
            pT.dx = -Std.int(0.5 * pT.width);
            var height2: Int = pT.height;
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var var124: Float = 16777215 >>> 16;
            var var130: Float = ((0 >>> 16) - var124) * 1.0;
            var var131: Float = var124 + var130;
            p.r = Std.int((var124 + var130 > 0.0 ? var131 + 0.5 : (var131 < 0.0 ? var131 - 0.5 : 0.0))) / 255.0;
            var var145: Float = 16777215 >>> 8 & 255;
            var var153: Float = var145 + ((0 >>> 8 & 255) - var145) * 1.0;
            p.g = Std.int((var153 > 0.0 ? var153 + 0.5 : (var153 < 0.0 ? var153 - 0.5 : 0.0))) / 255.0;
            var var165: Float = 16777215 & 255;
            var var170: Float = ((0 & 255) - var165) * 1.0;
            var var171: Float = var165 + var170;
            p.b = Std.int((var165 + var170 > 0.0 ? var171 + 0.5 : (var171 < 0.0 ? var171 - 0.5 : 0.0))) / 255.0;
            p.rotation = rnd(0.0, PI, true);
            p.setFadeS(1.0, 0.0, lifeS);
            p.scaleX = rnd(0.25, 0.4) * sizeScale;
            p.scaleY = rnd(0.25, 0.4) * sizeScale;
            p.scaleYMul = 0.98;
            p.set_lifeS(0.0);
            p.data0 = 1.0;
            p.set_lifeS(lifeS);
            p.userData = tracked;
            p.onUpdate = followFunction;
        }
    }

    public function recalHeroToQueen(): Void {
        var var33: (Void -> Float);
        var var35: ((Float) -> Void);
        var var43: (Void -> Void);
        var var82: (Void -> Float);
        var var84: ((Float) -> Void);
        var ratioX: Float = 0.0;
        var ratioY: Float = 0.0;
        var hero2: en.Hero = this.hero;
        var startX: Float = (hero2.cx + hero2.xr) * 24.0;
        var hero3: en.Hero = this.hero;
        var startY: Float = (hero3.cy + hero3.yr) * 24.0;
        var queen2: en.mob.boss.Queen = this.queen;
        var targetHeight: Float = (queen2.cy + queen2.yr) * 24.0 - 96.0;
        var targetX: Float = this.queen.get_handX() + this.hero.dir * cast(this.inf.props.x, Float) * 24.0;
        var targetY: Float = this.queen.get_handY() + cast(this.inf.props.y, Float) * 24.0;
        var firstEnded: Array<Dynamic> = [false];
        this.queen.delayer.addS(null, () -> this.queen.startHandSmokeS(this.moveTimeS - 0.15), 0.15);
        this.hero.collisionMode = CollisionMode.None;
        this.hero.hasGravity = false;
        var endingFn: (Void -> Void) = () -> {
        var var5: Bool = firstEnded[0];
        if (var5) {
            this.recoveringHero = false;
            this.hero.setPosPixel(targetX, targetY);
            this.hero.cancelVelocities();
            this.hero.collisionMode = CollisionMode.Normal;
            this.queen.stopHandSmoke();
            this.cm.signal("heroBack");
        } else {
            var var24: Array<Dynamic> = firstEnded;
            var24[0] = true;
        }
        return;
    };
        var tw2: Tweenie = this.tw;
        var var32: (Void -> Dynamic) = () -> this.recoverY;
        if (var32 == null) {
            var33 = null;
        } else {
            var33 = () -> cast(var32(), Float);
        }
        var var34: ((Dynamic) -> Void) = (_setV) -> this.recoverY = cast(_setV, Float);
        var35 = var34;
        var _tween: Tween = tw2.create_(var33, var35, startY, targetHeight, TType.TEase, this.moveTimeS * 0.5 * 1000.0);
        var var41: (Void -> (Void -> Void)) = (__anon_13017).bind(__ClosureCtx_6484.Ctx(targetHeight, targetY, this, endingFn));
        var43 = var41;
        _tween.onEnd = var43;
        var tw3: Tweenie = this.tw;
        var var81: (Void -> Dynamic) = () -> this.recoverX;
        if (var81 == null) {
            var82 = null;
        } else {
            var82 = () -> cast(var81(), Float);
        }
        var var83: ((Dynamic) -> Void) = (_setV) -> this.recoverX = cast(_setV, Float);
        var84 = var83;
        _tween = tw3.create_(var82, var84, startX, targetX, TType.TEaseIn, this.moveTimeS * (this.lostBody ? 0.5 : 1.0) * 1000.0);
        var twPosX: Tween = _tween;
        _tween.onUpdateT = (remainingRatio) -> this.queen.fxChargeHand(remainingRatio, this.moveTimeS * (this.lostBody ? 0.5 : 1.0));
        _tween.onEnd = endingFn;
        if (this.lostBody) {
            _tween.delayMs(this.moveTimeS * 500.0);
        }
        this.recoveringHero = true;
    }

    public function homunculusExit(): Void {
        var cy: Int;
        var var64: Int;
        var map2: LevelMap;
        var homCy: Int;
        var wid2: Int;
        var c: Int;
        var map3: LevelMap;
        var collisions2: Array<Int>;
        var homCy2: Int;
        var wid3: Int;
        var var34: (Void -> Float);
        var var36: ((Float) -> Void);
        var var94: (Void -> Float);
        var var96: ((Float) -> Void);
        if (this.corpse.destroyed || this.corpse.cd.fastCheck.exists(264241152) || pr.Game.ME.curLevel.viewport.tracked != this.corpse) {
            return;
        }
        this.hom.setPosPixel(this.corpse.spr.x - this.corpse.dir * 22, this.corpse.spr.y - 8.0);
        var var57: Int = this.hom.cx - 2;
        var var60: Int = this.hom.cx + 3;
        for (cx in var57...var60) {
            cy = this.hom.cy - 1;
            var64 = this.hom.cy + 1;
            while (cy < var64) {
                cy++;
                map2 = this.hom._level.map;
                homCy = this.hom.cy;
                wid2 = map2.wid;
                c = map2.collisions[cx + homCy * map2.wid];
                c = c & -3;
                c = c & -2;
                c = c | 4;
                map3 = this.hom._level.map;
                collisions2 = map3.collisions;
                homCy2 = this.hom.cy;
                wid3 = map3.wid;
                collisions2[cx + homCy2 * map3.wid] = c;
            }
        }
        var tw2: Tweenie = this.tw;
        var var33: (Void -> Dynamic) = () -> this.hom.yr;
        if (var33 == null) {
            var34 = null;
        } else {
            var34 = () -> cast(var33(), Float);
        }
        var var35: ((Dynamic) -> Void) = (_setV) -> this.hom.yr = cast(_setV, Float);
        var36 = var35;
        var _tween: Tween = Tweenie.inlineL357(tw2, var34, var36, null, 1.0, cast 2000);
        super.repeat((r) -> this.hom.dx = this.hom.dir * 0.02, 1.5, 0.1);
        var tw3: Tweenie = this.tw;
        var var93: (Void -> Dynamic) = () -> this.hom.bodyScale;
        if (var93 == null) {
            var94 = null;
        } else {
            var94 = () -> cast(var93(), Float);
        }
        var var95: ((Dynamic) -> Void) = (_setV) -> this.hom.bodyScale = cast(_setV, Float);
        var96 = var95;
        _tween = tw3.create_(var94, var96, 0.1, 0.8, TType.TEaseIn, 1100.0);
        super.repeat(function(_arg: Float) {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var var19: Float = (arg0Corpse.cx + arg0Corpse.xr) * 24.0 - this.corpse.dir * 22;
        var arg0Corpse3: en.HeroDeadCorpse = this.corpse;
        var var23: Float = arg0Corpse3.cy + arg0Corpse3.yr;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        this.fxHomunculusExit(var19, var23 * 24.0 - 6.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0, this.hom.dir, Color.brightnessInt(this.hom.color, -0.3));
    }, 0.9, 0.1);
    }

    public function _fxHomunculusExit(p: HParticle): Void {
        p.dy = 0.0;
        p.gy = 0.0;
        p.frictX = p.frictY = 0.85;
    }

    public function fxHomunculusExit(x: Float, y: Float, groundY: Float, dir: Int, c: Int): Void {
        var i: Int = 0;
        var var55: Int = 2 + Std.random(9);
        while (i < var55) {
            i++;
            var pool2: ParticlePool = this.pool;
            var fxSb2: HSpriteBatch = this.fxSb;
            var var17: pr.Game = pr.Game.ME;
            var curLevel2: pr.Level = var17.curLevel;
            var makeFxTile2: tool.FxTileCache.FxTile = var17.curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxDirt", 0.0, 0.0, null, null), null);
            var p: HParticle = pool2.alloc(fxSb2, makeFxTile2, x + Math.random() * 8.0 * (Std.random(2) * 2 - 1), y - Math.random() * 3.0, false, null, null);
            var var69: Float = Math.random() * 0.5;
            var var72: Float = c >>> 16;
            var var79: Float = var72 + ((0 >>> 16) - var72) * var69;
            var var84: Float = c >>> 8 & 255;
            var var37: Float = var84 + ((0 >>> 8 & 255) - var84) * var69;
            var var94: Float = c & 255;
            var var39: Float = var94 + ((0 & 255) - var94) * var69;
            var var121: Int = Std.int((var79 > 0.0 ? var79 + 0.5 : (var79 < 0.0 ? var79 - 0.5 : 0.0))) << 16 | Std.int((var37 > 0.0 ? var37 + 0.5 : (var37 < 0.0 ? var37 - 0.5 : 0.0))) << 8 | Std.int((var39 > 0.0 ? var39 + 0.5 : (var39 < 0.0 ? var39 - 0.5 : 0.0)));
            var var126: Float = 16777215 >>> 16;
            var var44: Float = var121 >>> 16;
            var var43: Float = var126 + (var44 - var126) * 1.0;
            p.r = Std.int((var126 + (var44 - var126) * 1.0 > 0.0 ? var43 + 0.5 : (var43 < 0.0 ? var43 - 0.5 : 0.0))) / 255.0;
            var var144: Float = 16777215 >>> 8 & 255;
            var var46: Float = var121 >>> 8 & 255;
            var var151: Float = var144 + (var46 - var144) * 1.0;
            p.g = Std.int((var144 + (var46 - var144) * 1.0 > 0.0 ? var151 + 0.5 : (var151 < 0.0 ? var151 - 0.5 : 0.0))) / 255.0;
            var var163: Float = 16777215 & 255;
            var var48: Float = var121 & 255;
            var var168: Float = var163 + (var48 - var163) * 1.0;
            p.b = Std.int((var163 + (var48 - var163) * 1.0 > 0.0 ? var168 + 0.5 : (var168 < 0.0 ? var168 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(1.0, 0.1, 1.5);
            var var183: Float = Math.random() * 0.4;
            p.scaleX = p.scaleY = 0.35 + var183;
            p.rotation = Math.random() * 6.28;
            var var192: Float = 0.6 + Math.random() * 1.4;
            var pY: Float = p.y;
            var var194: Float = y - p.y;
            var pX: Float = p.x;
            var var197: Float = Math.atan2(var194, x - p.x);
            var var198: Float = Math.cos(var197);
            p.dx = -var198 * var192;
            var var201: Float = Math.sin(var197);
            p.dy = -var201 * var192;
            p.dx = dir * (0.5 + Math.random() * 2.5);
            p.dy = -(0.5 + Math.random() * 2.0);
            p.gy = 0.3;
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.95;
            p.scaleMul = 0.985;
            p.set_lifeS(1.0 + Math.random() * 2.0);
            p.groundY = groundY;
            var var247: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            var pFps: Int = p.fps;
            var pFps2: Float = p.fps;
            var var250: Float = var247 * pFps2;
            var var252: Float = (var247 * pFps2 < 0.0 ? 0.0 : var250);
            p.visible = !p.killed && var252 <= 0.0;
            p.delayF = var252;
            p.onBounce = this._fxHomunculusExit.bind(p);
        }
        var p1: HParticle = this.pool.alloc(this.fxSb, pr.Game.ME.curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxSmokeWhite", 0.0, 0.0, null, null), null), x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), false, null, null);
        var var303: Float = 16777215 >>> 16;
        var var309: Float = var303 + ((c >>> 16) - var303) * 1.0;
        p1.r = Std.int((var309 > 0.0 ? var309 + 0.5 : (var309 < 0.0 ? var309 - 0.5 : 0.0))) / 255.0;
        var var324: Float = 16777215 >>> 8 & 255;
        var var332: Float = var324 + ((c >>> 8 & 255) - var324) * 1.0;
        p1.g = Std.int((var332 > 0.0 ? var332 + 0.5 : (var332 < 0.0 ? var332 - 0.5 : 0.0))) / 255.0;
        var var345: Float = 16777215 & 255;
        var var351: Float = var345 + ((c & 255) - var345) * 1.0;
        p1.b = Std.int((var351 > 0.0 ? var351 + 0.5 : (var351 < 0.0 ? var351 - 0.5 : 0.0))) / 255.0;
        var var364: Float = Math.random() * 0.15;
        p1.scaleX = p1.scaleY = 0.1 + var364;
        p1.setFadeS(0.1 + Math.random() * 0.1, 0.1, 1.5);
        p1.ds = 0.1;
        p1.dsFrict = 0.6;
        p1.scaleMul = 0.95;
        var random2: Float = Math.random();
        p1.dx = dir * random2;
        p1.gy = -(0.01 + Math.random() * 0.04);
        p1.frictX = p1.frictY = 0.92;
        p1.rotation = Math.random() * 6.28;
        p1.dr = 0.03 + Math.random() * 0.03;
        p1.set_lifeS(0.3 + Math.random() * 0.2);
        p1 = this.pool.alloc(this.fxSb, pr.Game.ME.curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxSmokeWhite", 0.0, 0.0, null, null), null), x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), false, null, null);
        var var449: Float = 16777215 >>> 16;
        var var455: Float = var449 + ((c >>> 16) - var449) * 1.0;
        p1.r = Std.int((var455 > 0.0 ? var455 + 0.5 : (var455 < 0.0 ? var455 - 0.5 : 0.0))) / 255.0;
        var var470: Float = 16777215 >>> 8 & 255;
        var var478: Float = var470 + ((c >>> 8 & 255) - var470) * 1.0;
        p1.g = Std.int((var478 > 0.0 ? var478 + 0.5 : (var478 < 0.0 ? var478 - 0.5 : 0.0))) / 255.0;
        var var491: Float = 16777215 & 255;
        var var497: Float = var491 + ((c & 255) - var491) * 1.0;
        p1.b = Std.int((var497 > 0.0 ? var497 + 0.5 : (var497 < 0.0 ? var497 - 0.5 : 0.0))) / 255.0;
        var var510: Float = Math.random() * 0.15;
        p1.scaleX = p1.scaleY = 0.1 + var510;
        p1.setFadeS(0.1 + Math.random() * 0.1, 0.1, 1.5);
        p1.ds = 0.1;
        p1.dsFrict = 0.6;
        p1.scaleMul = 0.95;
        var random3: Float = Math.random();
        p1.dx = dir * random3;
        p1.gy = -(0.01 + Math.random() * 0.04);
        p1.frictX = p1.frictY = 0.92;
        p1.rotation = Math.random() * 6.28;
        p1.dr = 0.03 + Math.random() * 0.03;
        p1.set_lifeS(0.3 + Math.random() * 0.2);
    }

    public function gameOverTitle(): GameOver {
        var t: String;
        var hero2: en.Hero = this.hero;
        if (hero2._level.game.data.heroInfection >= hero2.getInfectionMax()) {
            t = GetText.inlineL113(Lang.t, "Mort par infection", null);
        } else {
            if (this.hero.affects[32].length <= 0 && !this.hero.hasWeaponEquipped("EvilSword") && !this.hero.hasWeaponEquippedInBackpack("EvilSword")) {
                if (this.hero.inventory.hasEquipedAffix("QuadDamage")) {
                    t = GetText.inlineL113(Lang.t, "Corps détruit (dégâts x4)", null);
                } else {
                    if (!this.hero.inventory.hasEquipedAffix("DoubleDamage") && !this.hero.inventory.hasEquipedAffix("DoubleDamage")) {
                        t = GetText.inlineL113(Lang.t, "Corps détruit", null);
                    } else {
                        t = GetText.inlineL113(Lang.t, "Corps détruit (dégâts x2)", null);
                    }
                }
            } else {
                t = GetText.inlineL113(Lang.t, "Mort par malédiction", null);
            }
        }
        return new GameOver(t, false, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.pool.dispose();
        var fxSb2: HSpriteBatch = this.fxSb;
        if (fxSb2 != null && fxSb2.parent != null) {
            fxSb2.parent.removeChild(fxSb2);
        }
        this.hom.destroy();
        this.corpse.destroy();
        var mask2: h2d.Bitmap = this.mask;
        if (mask2 != null && mask2.parent != null) {
            mask2.parent.removeChild(mask2);
        }
    }

    public override function postUpdate(): Void {
        var loop2: AnimManager;
        super.postUpdate();
        this.pool.update(this.tmod * 0.5, null);
        var mask2: h2d.Bitmap = this.mask;
        mask2.posChanged = true;
        mask2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var mask3: h2d.Bitmap = this.mask;
        mask3.posChanged = true;
        mask3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var mask4: h2d.Bitmap = this.mask;
        mask4.posChanged = true;
        mask4.x = pr.Game.ME.curLevel.viewport.x - this.mask.scaleX * 0.5;
        var mask5: h2d.Bitmap = this.mask;
        mask5.posChanged = true;
        mask5.y = pr.Game.ME.curLevel.viewport.y - this.mask.scaleY * 0.5;
        if (this.recoveringHero) {
            this.hero.setPosPixel(this.recoverX, this.recoverY);
            if (this.hero.spr.groupName != "Choke") {
                loop2 = this.hero.spr.get_anim().play("Choke", null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = 0.5;
                }
            }
        }
    }

    public static function __anon_12906(): Void {
    }

    public static function __anon_12916(): Void {
    }

    public static function __anon_12918(): Void {
    }

    public static function __anon_12928(): Void {
    }

    public static function __anon_12929(): Void {
    }

    public static function __anon_12938(): Void {
    }

    public static function __anon_12955(): Void {
    }

    public static function __anon_12961(): Void {
    }

    public static function __anon_12964(arg0: cine.FakeHeroDeath): Void {
        var arg0TopBar: h2d.Bitmap = arg0.topBar;
        if (arg0TopBar != null && arg0TopBar.parent != null) {
            arg0TopBar.parent.removeChild(arg0TopBar);
        }
        var arg0BottomBar: h2d.Bitmap = arg0.bottomBar;
        if (arg0BottomBar != null && arg0BottomBar.parent != null) {
            arg0BottomBar.parent.removeChild(arg0BottomBar);
        }
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.show(null);
        }
    }

    public static function __anon_12966(): Void {
    }

    public static function __anon_12968(startDurationF: __ClosureCtx_6477): Void {
        (switch (startDurationF) { case __ClosureCtx_6477.Ctx(_, __param): __param; }).delayer.addS(null, () -> (switch (startDurationF) { case __ClosureCtx_6477.Ctx(_, __param): __param; }).cm.signal("pop"), (switch (startDurationF) { case __ClosureCtx_6477.Ctx(_, __param): __param; }).framesToSec(2 * (switch (startDurationF) { case __ClosureCtx_6477.Ctx(__param, _): __param; })));
    }

    public static function __anon_12970(): Void {
    }

    public static function __anon_12981(): Void {
    }

    public static function __anon_12984(): Void {
    }

    public static function __anon_12987(): Void {
    }

    public static function __anon_12990(): Void {
    }

    public static function __anon_12993(): Void {
    }

    public static function __anon_13017(targetHeight: __ClosureCtx_6484): (Void -> Void) {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (targetHeight) { case __ClosureCtx_6484.Ctx(_, _, __param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (targetHeight) { case __ClosureCtx_6484.Ctx(_, _, __param, _): __param; }).recoverY;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (targetY) -> (switch (targetHeight) { case __ClosureCtx_6484.Ctx(_, _, __param, _): __param; }).recoverY = cast(targetY, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, (switch (targetHeight) { case __ClosureCtx_6484.Ctx(__param, _, _, _): __param; }), (switch (targetHeight) { case __ClosureCtx_6484.Ctx(_, __param, _, _): __param; }), TType.TEase, (switch (targetHeight) { case __ClosureCtx_6484.Ctx(_, _, __param, _): __param; }).moveTimeS * 0.5 * 1000.0);
        var var15: (Void -> Void) = (switch (targetHeight) { case __ClosureCtx_6484.Ctx(_, _, _, __param): __param; });
        _tween.onEnd = var15;
        return var15;
    }
}
