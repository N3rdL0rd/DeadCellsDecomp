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
    public var inf: Rows.MobSkillRow;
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

    public function new(e: en.Hero, q: en.mob.boss.Queen, lostBody: Bool, skillInf: Rows.MobSkillRow, heroDeathChannel: hxd.snd.Channel) {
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
        heroCd2._setF(-1807745024, 99999.0 * this.hero.cd.baseFps, false);
        var heroCd3: tool.Cooldown = this.hero.cd;
        heroCd3._setF(815792128, 99999.0 * this.hero.cd.baseFps, false);
        var heroCd4: tool.Cooldown = this.hero.cd;
        heroCd4._setF(335544320, 99999.0 * this.hero.cd.baseFps, false);
        var heroCd5: tool.Cooldown = this.hero.cd;
        heroCd5._setF(264241152, 99999.0 * this.hero.cd.baseFps, false);
        var heroCd6: tool.Cooldown = this.hero.cd;
        heroCd6._setF(736100352, 99999.0 * this.hero.cd.baseFps, false);
        var heroCd7: tool.Cooldown = this.hero.cd;
        heroCd7._setF(1258291199, 99999.0 * this.hero.cd.baseFps, false);
        var heroCd8: tool.Cooldown = this.hero.cd;
        heroCd8._setF(1256194049, 99999.0 * this.hero.cd.baseFps, false);
        this.hero.setAffectS(13, 99999.0);
        if (this.queen != null && this.queen.spr != null) {
            var corpse2: en.HeroDeadCorpse = this.corpse;
            var dir: Int = (-this.hero.lastAtkData.dirSourceToTarget() >= 0 ? 1 : -1);
            if (corpse2.onDirChange != null && corpse2.dir != dir) {
                corpse2.onDirChange(dir);
            }
            @:bypassAccessor corpse2.dir = dir;
            this.queen.setSpriteParent(this.container);
        }
        var homunculus: en.Homunculus = new en.Homunculus(this.hero._level, 0, 0, true, false, null);
        homunculus.init();
        this.hom = homunculus;
        this.hom.setSpriteParent(this.container);
        this.hom.hasGravity = false;
        this.hom.disableRepellingForS(99999.0, true);
        this.hom.bodyScale = 0.0;
        var hom: en.Homunculus = this.hom;
        var dir2: Int = (-this.corpse.dir >= 0 ? 1 : -1);
        if (hom.onDirChange != null && hom.dir != dir2) {
            hom.onDirChange(dir2);
        }
        @:bypassAccessor hom.dir = dir2;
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
        var value: Float = this.hero.maxLife * 0.2;
        var heroHealAmount: Int;
        if (value > 0.0) {
            var n: Int = Std.int(value + 0.5);
            heroHealAmount = (n < value ? n + 1 : n);
        } else {
            if (value < 0.0) {
                var n2: Int = Std.int(value - 0.5);
                heroHealAmount = (n2 < value ? n2 + 1 : n2);
            } else {
                heroHealAmount = 0;
            }
        }
        var value2: Float = this.queen.maxLife * 0.02;
        var queenDmgAmount: Int;
        if (value2 >= 0.0) {
            queenDmgAmount = Std.int(value2);
        } else {
            var value3: Int = Std.int(value2);
            queenDmgAmount = (value2 == value3 ? value3 : value3 - 1);
        }
        var startDurationF: Int = 19;
        Audio.ME.fadeMusicToVolume(0.0, cast 4, this.pauseMusic);
        this.cm.__beginNewQueue();
        if (lostBody) {
            this.cm.__add(function() {
        var fn: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.mask.alpha; }, function(_setV: Dynamic): Void { this.mask.alpha = cast(_setV, Float); }, cast 0, 1.0, null, cast 2000);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
            this.cm.__add(function(): Void {
        this.gameOverScreen = this.gameOverTitle();
    }, 0, null);
        } else {
            this.cm.__add(function() {
        var fn: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.mask.alpha; }, function(_setV: Dynamic): Void { this.mask.alpha = cast(_setV, Float); }, cast 0, 0.6, null, 500.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        Boot.ME.slowMo(0.8, 0.25, true, false);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.dispShockWave((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, 10.0, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(12976128, 0.35, 0.04, 0.1, 0.15000000000000002, null);
    }, 0, null);
            this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.bleeding((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, this.corpse.dir);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.corpse.startLethalFall();
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 1000, null);
            this.cm.__add(function(): Void {
        this.gameOverScreen = this.gameOverTitle();
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "corpseStabilized");
            var corpse3: en.HeroDeadCorpse = this.corpse;
            var flag: Bool;
            if (corpse3._level != null) {
                var levelMap: LevelMap = (corpse3._level == null ? null : corpse3._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (corpse3._level == null ? null : corpse3._level.map);
                    var cx2: Int = corpse3.cx;
                    var n3: Int = corpse3.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if (levelMap2.hasColl(cx2, n3) && corpse3.yr >= (corpse3._level == null ? null : corpse3._level.map).getGroundYr(corpse3.cx, corpse3.cy, corpse3.xr, corpse3.yr) && corpse3.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!corpse3.ignoreSlopes && Math.abs(corpse3.dy) < 0.1) {
                            if (corpse3._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = corpse3._level.map;
                            }
                            cx = corpse3.cx;
                            cy = corpse3.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (!flag || this.corpse.cd.fastCheck.exists(264241152)) {
                this.cm.__add(function(): Void {
        this.lostBody = true;
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        this.delayer.cancelById("inCaseOfLongFall");
    }, 0, null);
            this.cm.__add(function() {
        var fn: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.mask.alpha; }, function(_setV: Dynamic): Void { this.mask.alpha = cast(_setV, Float); }, null, 1.0, null, 500.0);
    }, 0, null);
            if (this.queen != null && !this.queen.destroyed) {
                this.cm.__add(function() {
        var fn: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.queen.sprAlpha; }, function(_setV: Dynamic): Void { this.queen.set_sprAlpha(cast(_setV, Float)); }, null, 0.0, null, cast 700);
    }, 0, null);
            }
            this.cm.__add(function(): Void {
        this.homunculusExit();
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 500, null);
        }
        this.cm.__add(function(): Void {
        }, 1700, null);
        this.cm.__add(function(): Void {
        heroDeathChannel.stop();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.queen, null);
    }, 0, null);
        this.cm.__add(function() {
        var fn: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.mask.alpha; }, function(_setV: Dynamic): Void { this.mask.alpha = cast(_setV, Float); }, null, 0.0, null, 200.0);
    }, 0, null);
        this.cm.__add(function() {
        var fn: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.queen.sprAlpha; }, function(_setV: Dynamic): Void { this.queen.set_sprAlpha(cast(_setV, Float)); }, null, 1.0, null, 200.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        this.gameOverScreen.dispose();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.say(GetText.inlineL113(Lang.t, "Oh no you don't! || Queen reacting to first hero death before reviving him.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.spr.get_anim().unsuspend();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.visible = true;
    }, 0, null);
        this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        this.hero.setPosPixel((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        var arg0Queen: en.mob.boss.Queen = this.queen;
        var dir3: Int = (arg0Queen == null ? arg0Hero2.dir : ((arg0Queen.cx + arg0Queen.xr) * 24.0 < (arg0Hero2.cx + arg0Hero2.xr) * 24.0 ? -1 : 1));
        var dir4: Int = (dir3 >= 0 ? 1 : -1);
        if (arg0Hero.onDirChange != null && arg0Hero.dir != dir4) {
            arg0Hero.onDirChange(dir4);
        }
        @:bypassAccessor arg0Hero.dir = dir4;
    }, 0, null);
        this.cm.__add(function() {
        var loop: AnimManager = this.hero.spr.get_anim().play("Choke", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.5;
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.setDepth(Const.DP_ROOM_MAIN);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.setDepth(Const.DP_ROOM_MAIN);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hom.kill();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.queen, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.corpse.destroy();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.repeat(this.holdHeroFx, this.moveTimeS, 0.04);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("bulletStop", null, null).setPlayRatio(0.66);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.recalHeroToQueen();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("idleBulletStop", null, null).play("bulletStop", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "heroBack");
        this.cm.__add(function() {
        var anim: AnimManager = this.hero.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 1.0;
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.handGlintFx();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.grabbedHero = this.hero;
    }, 0, null);
        this.cm.__add(function() {
        var setPlayRatio: AnimManager = this.queen.spr.get_anim().play("grab", null, null).setPlayRatio(0.66);
        if (!setPlayRatio.destroyed && setPlayRatio.stack.length > 0) {
            setPlayRatio.stack[setPlayRatio.stack.length - 1].speed = 0.5;
        }
        setPlayRatio.stopOnLastFrame().onEnd(() -> this.cm.signal("beheadedRisen"));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "beheadedRisen");
        this.cm.__add(function(): Void {
        this.queen.say(GetText.inlineL113(Lang.t, "I'm not done with you. || After Queen recovered beheaded's corpse and is about to revive him.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hideBars(function(): Void {
        var arg0TopBar: h2d.Bitmap = (this).topBar;
        if (arg0TopBar != null && arg0TopBar.parent != null) {
            arg0TopBar.parent.removeChild(arg0TopBar);
        }
        var arg0BottomBar: h2d.Bitmap = (this).bottomBar;
        if (arg0BottomBar != null && arg0BottomBar.parent != null) {
            arg0BottomBar.parent.removeChild(arg0BottomBar);
        }
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.show(null);
        }
        });
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(805306368, 2.0 * this.hero.cd.baseFps, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 400, null);
        this.cm.__add(() -> {
        var framesToSec: Float = this.framesToSec(2 * startDurationF);
        this.repeat(this.headCharge, framesToSec, 0.03);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.delayer.addS(null, () -> this.cm.signal("pop"), this.framesToSec(2 * startDurationF));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "pop");
        this.cm.__add(function(): Void {
        this.hero.pushScarf(2.0);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5, this.furyColor, 240.0, cast 2, 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.heroHeadPopFinal(this.hero, this.furyColor, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.3, 1.0, 1.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = null;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.setHeadMode(tool.HeadMode.Electric(16742656, 15213312), 1.5, null);
    }, 0, null);
        this.cm.__add(function() {
        var anim: AnimManager = this.hero.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.0;
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.flaskHeal(this.hero, 2337619);
    }, 0, null);
        this.cm.__add(function(): Void { this.hero.heal(heroHealAmount); }, 0, null);
        this.cm.__add(function(): Void { this.hitQueenFor(queenDmgAmount); }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void { this.hero.heal(heroHealAmount); }, 0, null);
        this.cm.__add(function(): Void { this.hitQueenFor(queenDmgAmount); }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void { this.hero.heal(heroHealAmount); }, 0, null);
        this.cm.__add(function(): Void { this.hitQueenFor(queenDmgAmount); }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void { this.hero.heal(heroHealAmount); }, 0, null);
        this.cm.__add(function(): Void { this.hitQueenFor(queenDmgAmount); }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function(): Void { this.hero.heal(heroHealAmount); }, 0, null);
        this.cm.__add(function(): Void { this.hitQueenFor(queenDmgAmount); }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(-1807745024);
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(815792128);
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(335544320);
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(264241152);
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(736100352);
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(1258291199);
    }, 0, null);
        this.cm.__add(function() {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(1256194049);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.removeAllAffects(13);
    }, 0, null);
        this.cm.__add(function() {
        var anim: AnimManager = this.hero.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 2.0;
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.say(GetText.inlineL113(Lang.t, "Now fight. For real, this time. || After Queen revived the beheaded.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.queen.unlockAi();
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var queenCd: tool.Cooldown = this.queen.cd;
        queenCd._setF(-1755316224, 3.0 * this.queen.cd.baseFps, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.hasGravity = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.prepareForThrow();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.restartMusic();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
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
        var me: Audio = Audio.ME;
        var queen2: en.mob.boss.Queen = this.queen;
        if (queen2._infos == null) {
            queen2._infos = Data.mob.byId.get(queen2.type);
        }
        me.overrideMusic(tool.MusicManager.get(queen2._infos.props.combatMusic, null), null, null);
        Audio.ME.musicOverride.set_pause(false);
        var musicOverride: hxd.snd.Channel = Audio.ME.musicOverride;
        var queen3: en.mob.boss.Queen = this.queen;
        if (queen3._infos == null) {
            queen3._infos = Data.mob.byId.get(queen3.type);
        }
        musicOverride.set_position(cast(queen3._infos.props.range, Float));
        Audio.ME.fadeOverrideMusicToVolume(1.0, 0.33, null);
    }

    public function hitQueenFor(dmg: Int): Void {
        var queen: en.mob.boss.Queen = this.queen;
        queen.life -= dmg;
        this.queen.colorBlink(16711680, 0.9, 0.15);
    }

    public function prepareForThrow(): Void {
        this.queen.throwHeroSkill.prepare(null);
        this.hero.lockControlsS(2.0);
        var throwInf: Rows.MobSkillRow = this.queen.getOldSkillInfos("throwHero");
        this.queen.throwHeroSkill.chargeF = throwInf.hitFrame * 2;
    }

    public function headCharge(r: Float): Void {
        pr.Game.ME.curLevel.fx.heroHeadCharge(this.hero, r, this.furyColor);
        var value: Null<Float> = 0.05;
        var value2: Null<Float> = 0.03;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(this.baseColor, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var level2: pr.Level = this.hero._level;
        var hero7: en.Hero = this.hero;
        var value3: Float = (hero7.cx + hero7.xr) * 24.0 + (10.0 + Math.random() * 90.0) * (Std.random(2) * 2 - 1);
        var hero2: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        FlashLight.create(level2, value3, (hero2.cy + hero2.yr) * 24.0 - ((hero3.cy + hero3.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor, 144.0, 0.35, 0.2, null);
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var hero8: en.Hero = this.hero;
        var hero4: en.Hero = this.hero;
        var value4: Float = (hero4.cx + hero4.xr) * 24.0 + (40.0 + Math.random() * (40.0 + 150.0 * (1.0 - r) - 40.0)) * (Std.random(2) * 2 - 1);
        var hero5: en.Hero = this.hero;
        var value5: Float = hero5.cy + hero5.yr;
        var headX: Float = this.hero.get_headX();
        var hero9: en.Hero = this.hero;
        var hero6: en.Hero = this.hero;
        curLevelFx.heroHeadLightnings(hero8, value4, value5 * 24.0, headX, (hero9.cy + hero9.yr) * 24.0 - ((hero6.cy + hero6.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor);
    }

    public function holdHeroFx(r: Float): Void {
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var pow: ((Float, Float) -> Float) = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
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
        var trackEntity: ((HParticle) -> Void) = this.queen._level.fx._trackEntity;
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
        var followFunction: ((HParticle) -> Void) = trackEntity;
        var tracked: en.Hero = this.hero;
        var sizeScale: Float = 2.0;
        var colorHot: Int = 11158783;
        var colorCold: Int = 8913117;
        GRID = 24;
        PI = 3.1416;
        var n: Int = 2;
        for (i in 0...n) {
            var lifeS: Float = 0.15;
            var p: HParticle = fx.allocBgNormal(fx.getTile("fxBlurrySmoke"), (tracked.cx + tracked.xr) * 24.0 + rnd(0.0, 5.0, true) * sizeScale, (tracked.cy + tracked.yr) * 24.0 - tracked.hei * 0.5 + rnd(0.0, 5.0, true) * sizeScale, (null : { var __alloc: Int; }));
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var rtRgbMix: Float = 1.0;
            var value: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value2: Float = ((((0 : UInt) >>> 16) : UInt) - value) * rtRgbMix;
            var value3: Float = value + value2;
            p.r = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) / 255.0;
            var value4: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value5: Float = value4 + ((((0 : UInt) >>> 8 & 255) : UInt) - value4) * rtRgbMix;
            p.g = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / 255.0;
            var value6: Float = (((16777215 : UInt) & 255) : UInt);
            var value7: Float = ((((0 : UInt) & 255) : UInt) - value6) * rtRgbMix;
            var value8: Float = value6 + value7;
            p.b = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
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
        var ratioX: Float = 0.0;
        var ratioY: Float = 0.0;
        var hero2: en.Hero = this.hero;
        var startX: Float = (hero2.cx + hero2.xr) * 24.0;
        var hero3: en.Hero = this.hero;
        var startY: Float = (hero3.cy + hero3.yr) * 24.0;
        var queen: en.mob.boss.Queen = this.queen;
        var targetHeight: Float = (queen.cy + queen.yr) * 24.0 - 96.0;
        var targetX: Float = this.queen.get_handX() + this.hero.dir * cast(this.inf.props.x, Float) * 24.0;
        var targetY: Float = this.queen.get_handY() + cast(this.inf.props.y, Float) * 24.0;
        var firstEnded = false;
        this.queen.delayer.addS(null, () -> this.queen.startHandSmokeS(this.moveTimeS - 0.15), 0.15);
        this.hero.collisionMode = CollisionMode.None;
        this.hero.hasGravity = false;
        var endingFn: (Void -> Void) = () -> {
        if (firstEnded) {
            this.recoveringHero = false;
            this.hero.setPosPixel(targetX, targetY);
            this.hero.cancelVelocities();
            this.hero.collisionMode = CollisionMode.Normal;
            this.queen.stopHandSmoke();
            this.cm.signal("heroBack");
        } else {
            firstEnded = true;
        }
        return;
    };
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.recoverY; }, function(_setV: Dynamic): Void { this.recoverY = cast(_setV, Float); }, startY, targetHeight, TType.TEase, this.moveTimeS * 0.5 * 1000.0);
        _tween.onEnd = () -> this.tw.create_(function(): Dynamic { return this.recoverY; }, function(_setV: Dynamic): Void { this.recoverY = cast(_setV, Float); }, targetHeight, targetY, TType.TEase, this.moveTimeS * 0.5 * 1000.0).onEnd = endingFn;
        _tween = this.tw.create_(function(): Dynamic { return this.recoverX; }, function(_setV: Dynamic): Void { this.recoverX = cast(_setV, Float); }, startX, targetX, TType.TEaseIn, this.moveTimeS * (this.lostBody ? 0.5 : 1.0) * 1000.0);
        var twPosX: Tween = _tween;
        _tween.onUpdateT = (remainingRatio) -> this.queen.fxChargeHand(remainingRatio, this.moveTimeS * (this.lostBody ? 0.5 : 1.0));
        _tween.onEnd = endingFn;
        if (this.lostBody) {
            _tween.delayMs(this.moveTimeS * 500.0);
        }
        this.recoveringHero = true;
    }

    public function homunculusExit(): Void {
        if (this.corpse.destroyed || this.corpse.cd.fastCheck.exists(264241152) || pr.Game.ME.curLevel.viewport.tracked != this.corpse) {
            return;
        }
        this.hom.setPosPixel(this.corpse.spr.x - this.corpse.dir * 22, this.corpse.spr.y - 8.0);
        for (cx in this.hom.cx - 2...this.hom.cx + 3) {
            var cy: Int = this.hom.cy - 1;
            var n: Int = this.hom.cy + 1;
            while (cy < n) {
                cy++;
                var map2: LevelMap = this.hom._level.map;
                var homCy: Int = this.hom.cy;
                var wid2: Int = map2.wid;
                var c: Int = map2.collisions[cx + homCy * wid2];
                c = c & -3 & -2 | 4;
                var map3: LevelMap = this.hom._level.map;
                var collisions = map3.collisions;
                var homCy2: Int = this.hom.cy;
                var wid3: Int = map3.wid;
                collisions[cx + homCy2 * wid3] = c;
            }
        }
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.hom.yr; }, function(_setV: Dynamic): Void { this.hom.yr = cast(_setV, Float); }, null, 1.0, cast 2000);
        super.repeat(function(r: Float) { this.hom.dx = this.hom.dir * 0.02; }, 1.5, 0.1);
        var tw3: Tweenie = this.tw;
        _tween = tw3.create_(function(): Dynamic { return this.hom.bodyScale; }, function(_setV: Dynamic): Void { this.hom.bodyScale = cast(_setV, Float); }, 0.1, 0.8, TType.TEaseIn, 1100.0);
        super.repeat(function(_arg: Float) {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var value: Float = (arg0Corpse.cx + arg0Corpse.xr) * 24.0 - this.corpse.dir * 22;
        var arg0Corpse3: en.HeroDeadCorpse = this.corpse;
        var value2: Float = arg0Corpse3.cy + arg0Corpse3.yr;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        this.fxHomunculusExit(value, value2 * 24.0 - 6.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0, this.hom.dir, Color.brightnessInt(this.hom.color, -0.3));
    }, 0.9, 0.1);
    }

    public function _fxHomunculusExit(p: HParticle): Void {
        p.dy = 0.0;
        p.gy = 0.0;
        p.frictX = p.frictY = 0.85;
    }

    public function fxHomunculusExit(x: Float, y: Float, groundY: Float, dir: Int, c: Int): Void {
        var i: Int = 0;
        var n: Int = 2 + Std.random(9);
        while (i < n) {
            i++;
            var pool: ParticlePool = this.pool;
            var fxSb: HSpriteBatch = this.fxSb;
            var me: pr.Game = pr.Game.ME;
            var curLevel: pr.Level = me.curLevel;
            var p: HParticle = pool.alloc(fxSb, (me.curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxDirt", (null : ((Int) -> Int)), null), null)), x + Math.random() * 8.0 * (Std.random(2) * 2 - 1), y - Math.random() * 3.0, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
            var value: Float = Math.random() * 0.5;
            var value2: Float = ((c >>> 16) : UInt);
            var value3: Float = value2 + ((((0 : UInt) >>> 16) : UInt) - value2) * value;
            var value4: Float = ((c >>> 8 & 255) : UInt);
            var value5: Float = value4 + ((((0 : UInt) >>> 8 & 255) : UInt) - value4) * value;
            var value6: Float = ((c & 255) : UInt);
            var value7: Float = value6 + ((((0 : UInt) & 255) : UInt) - value6) * value;
            var n2: Int = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
            p.colorize(n2);
            p.setFadeS(1.0, 0.1, 1.5);
            p.scaleX = p.scaleY = 0.35 + (Math.random() * 0.4);
            p.rotation = Math.random() * 6.28;
            var value8: Float = 0.6 + Math.random() * 1.4;
            var pY: Float = p.y;
            var value9: Float = y - p.y;
            var pX: Float = p.x;
            var value10: Float = Math.atan2(value9, x - p.x);
            var value11: Float = Math.cos(value10);
            p.dx = -value11 * value8;
            var value12: Float = Math.sin(value10);
            p.dy = -value12 * value8;
            p.dx = dir * (0.5 + Math.random() * 2.5);
            p.dy = -(0.5 + Math.random() * 2.0);
            p.gy = 0.3;
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.95;
            p.scaleMul = 0.985;
            p.set_lifeS(1.0 + Math.random() * 2.0);
            p.groundY = groundY;
            var value13: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            p.set_delayS(value13);
            p.onBounce = this._fxHomunculusExit.bind(p);
        }
        var p1: HParticle = this.pool.alloc(this.fxSb, pr.Game.ME.curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxSmokeWhite", (null : ((Int) -> Int)), null), null), x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        p1.colorize(c);
        var value14: Float = Math.random() * 0.15;
        p1.scaleX = p1.scaleY = 0.1 + value14;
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
        p1 = this.pool.alloc(this.fxSb, pr.Game.ME.curLevel.fx.makeFxTile(Assets.fx.getTileRandom("fxSmokeWhite", (null : ((Int) -> Int)), null), null), x + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.random() * 2.0 * (Std.random(2) * 2 - 1), (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        p1.colorize(c);
        var value15: Float = Math.random() * 0.15;
        p1.scaleX = p1.scaleY = 0.1 + value15;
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
        var hero: en.Hero = this.hero;
        var t: String;
        if (hero._level.game.data.heroInfection >= hero.getInfectionMax()) {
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
        var fxSb: HSpriteBatch = this.fxSb;
        if (fxSb != null && fxSb.parent != null) {
            fxSb.parent.removeChild(fxSb);
        }
        this.hom.destroy();
        this.corpse.destroy();
        var mask: h2d.Bitmap = this.mask;
        if (mask != null && mask.parent != null) {
            mask.parent.removeChild(mask);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.pool.update(this.tmod * 0.5, null);
        var mask2: h2d.Bitmap = this.mask;
        mask2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var mask3: h2d.Bitmap = this.mask;
        mask3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var mask4: h2d.Bitmap = this.mask;
        mask4.x = pr.Game.ME.curLevel.viewport.x - this.mask.scaleX * 0.5;
        var mask5: h2d.Bitmap = this.mask;
        mask5.y = pr.Game.ME.curLevel.viewport.y - this.mask.scaleY * 0.5;
        if (this.recoveringHero) {
            this.hero.setPosPixel(this.recoverX, this.recoverY);
            if (this.hero.spr.groupName != "Choke") {
                var loop: AnimManager;
                loop = this.hero.spr.get_anim().play("Choke", null, null).loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = 0.5;
                }
            }
        }
    }
}
