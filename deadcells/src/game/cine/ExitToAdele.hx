// This file has been completely decompiled.
package cine;

import en.mob.boss.death.DeathChain;
import ui.HUD;
import libs.Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ExitToAdele extends GameCinematic {
    public var blackScreen: h2d.Bitmap;
    public var hero: en.Hero;
    public var exit: Entity;
    public var gradient: HSprite;

    public function new(game: pr.Game, hero: en.Hero, exit: Entity, to: String) {
        super();
        this.hero = hero;
        this.exit = exit;
        this.blackScreen = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, cast 1, null), null);
        var blackScreen2: h2d.Bitmap = this.blackScreen;
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        blackScreen2.scaleX = customStageWidth;
        var blackScreen3: h2d.Bitmap = this.blackScreen;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        blackScreen3.scaleY = customStageHeight;
        this.blackScreen.alpha = 0.0;
        Main.ME.root.addChildAt(this.blackScreen, Const.ROOT_DP_CINE_BARS);
        var nextMusic: String = (cast Data.level.byId.get(to) : Rows.LevelRow2).props.musicLoop;
        this.setGradient();
        var chain: DeathChain = new DeathChain(pr.Game.ME.curLevel, (exit.cx + exit.xr) * 24.0 - 192.0, (exit.cy + 80) * 24, null, hero, this);
        chain.init();
        chain.active = false;
        var diveAttackData: Rows.HeroSkillsRow = this.getDiveAttackData();
        var diveSkill: tool.mainSkills.ForcedDiveAttack = new tool.mainSkills.ForcedDiveAttack(game.hero, game, diveAttackData, false);
        var sfxShakeLoop = true;
        var sfxChainLoop = true;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(function(): Void {
        Audio.ME.stopMusic(1.0);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (exit.cx + exit.xr) * 24.0 - 192.0, exit.dir, cast 99999, () -> this.cm.signal(null));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "");
        this.cm.__add(function(): Void {
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/env/purpleDLC_DeathChain_Loop.wav", hxd.res.Sound), null, null, null).holdWhile(() -> sfxShakeLoop, true, 0.1, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(8.0, 8.0, 4.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("idleHoulala", null, null).play("houlala", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        chain.active = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(() -> {
        var dir: Int = (-exit.dir >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != dir) {
            hero.onDirChange(dir);
        }
        @:bypassAccessor hero.dir = dir;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function() {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        pr.Game.ME.curLevel.fx.deathTransitionExplosion((hero.cx + hero.xr) * 24.0, curLevelViewport.realY + curLevelViewport.hei * 0.5 + 24.0, 72.0, 7143676);
    }, 0, null);
        this.cm.__add(function(): Void {
        var rtMotion19Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion19Loader = hxd.Res.get_loader();
        rtMotion19Target.playEvent(rtMotion19Loader.loadCache("sfx/env/purpleDLC_DeathChain_Grab.wav", hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "heroCaught");
        this.cm.__add(function(): Void {
        hero.setDepth(Const.DP_FOREGROUND);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("Choke", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1500, null);
        this.cm.__add(function(): Void {
        hero.collisionMode = CollisionMode.None;
    }, 0, null);
        this.cm.__add(function(): Void {
        diveSkill.prepare();
    }, 0, null);
        this.cm.__add(function(): Void {
        var rtMotion20Target = pr.Game.ME.curLevel.lAudio;
        var rtMotion20Loader = hxd.Res.get_loader();
        rtMotion20Target.playEventOn(rtMotion20Loader.loadCache("sfx/env/purpleDLC_DeathChain_LoopChain.wav", hxd.res.Sound), chain, null, null, null).holdWhile(() -> sfxChainLoop, true, 0.1, null);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        this.cm.__add(function(): Void {
        sfxShakeLoop = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.tw.create_(function(): Dynamic { return this.blackScreen.alpha; }, function(_setV: Dynamic): Void { this.blackScreen.alpha = cast(_setV, Float); }, cast 0, 1.0, TType.TEaseIn, 500.0).end(() -> this.cm.signal("fadeToBlack"));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "fadeToBlack");
        this.cm.__add(function(): Void {
        sfxChainLoop = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.resetHeroBeforeTransition();
    }, 0, null);
        if (to != null) {
            this.cm.__add(function(): Void {
        cine.LevelTransition.goto(to);
    }, 0, null);
        }
        this.cm.__add(function() {
        var arg0BlackScreen: h2d.Bitmap = this.blackScreen;
        if (arg0BlackScreen != null && arg0BlackScreen.parent != null) {
            arg0BlackScreen.parent.removeChild(arg0BlackScreen);
        }
    }, 0, null);
        this.cm.__add(function() {
        var arg0Gradient: HSprite = this.gradient;
        if (arg0Gradient != null && arg0Gradient.parent != null) {
            arg0Gradient.parent.removeChild(arg0Gradient);
        }
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public function resetHeroBeforeTransition(): Void {
        this.hero.collisionMode = CollisionMode.Normal;
        this.hero.setDepth(Const.DP_ROOM_MAIN_HERO);
        this.hero.spr.get_anim().stopWithStateAnims();
    }

    public function setGradient(): Void {
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = (1 : Float);
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.gameElements, "whiteGradient", n, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: libs.heaps.slib.SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.gradient = hSprite;
        pr.Game.ME.curLevel.scroller.addChildAt(this.gradient, Const.DP_FOREGROUND);
        var gradientColor: h3d.Vector = this.gradient.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 65348;
        gradientColor.x = (n2 >> 16 & 255) / 255.0;
        gradientColor.y = (n2 >> 8 & 255) / 255.0;
        gradientColor.z = (n2 & 255) / 255.0;
        gradientColor.w = (n2 >>> 24) / 255.0;
        var gradient3: libs.heaps.slib.HSprite = this.gradient;
        var customStageWidth: Int;
        if (libs.Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = libs.Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var gradient2: libs.heaps.slib.HSprite = this.gradient;
        var iPoint: h2d.col.IPoint;
        if (!gradient2.destroyed && gradient2.lib != null && gradient2.groupName != null && gradient2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = gradient2.frameData;
            gradient2.rawTile.setPosition(frameData2.x, frameData2.y);
            gradient2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = gradient2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(gradient2.pivot.coordX + realX2);
                iPoint.y = -Std.int(gradient2.pivot.coordY + realY2);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot;
                pivot4 = gradient2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * gradient2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * gradient2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gradient2.rawTile.width;
            var rawTileHeight: Float = gradient2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot5: libs.heaps.slib.SpritePivot = gradient2.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                iPoint.x = -Std.int(gradient2.pivot.coordX);
                iPoint.y = -Std.int(gradient2.pivot.coordY);
            } else {
                var pivot6: libs.heaps.slib.SpritePivot;
                pivot6 = gradient2.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * gradient2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * gradient2.pivot.centerFactorY);
                }
            }
        }
        gradient2.rawTile.dx = iPoint.x;
        gradient2.rawTile.dy = iPoint.y;
        gradient3.scaleY = customStageWidth / gradient2.rawTile.height;
        var gradient4: libs.heaps.slib.HSprite = this.gradient;
        var gradient5: libs.heaps.slib.HSprite = this.gradient;
        var iPoint2: h2d.col.IPoint;
        if (!gradient5.destroyed && gradient5.lib != null && gradient5.groupName != null && gradient5.frameData != null) {
            var frameData3: libs.heaps.slib.FrameData = gradient5.frameData;
            gradient5.rawTile.setPosition(frameData3.x, frameData3.y);
            gradient5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var pivot7: libs.heaps.slib.SpritePivot = gradient5.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint2.x = -Std.int(gradient5.pivot.coordX + realX3);
                iPoint2.y = -Std.int(gradient5.pivot.coordY + realY3);
            } else {
                var pivot8: libs.heaps.slib.SpritePivot;
                pivot8 = gradient5.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * gradient5.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * gradient5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gradient5.rawTile.width;
            var rawTileHeight2: Float = gradient5.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pivot9: libs.heaps.slib.SpritePivot = gradient5.pivot;
            if (!pivot9.isUndefined && !pivot9.usingFactor) {
                iPoint2.x = -Std.int(gradient5.pivot.coordX);
                iPoint2.y = -Std.int(gradient5.pivot.coordY);
            } else {
                var pivot10: libs.heaps.slib.SpritePivot;
                pivot10 = gradient5.pivot;
                if (!pivot10.isUndefined && pivot10.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * gradient5.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * gradient5.pivot.centerFactorY);
                }
            }
        }
        gradient5.rawTile.dx = iPoint2.x;
        gradient5.rawTile.dy = iPoint2.y;
        gradient4.scaleX = 2400.0 / gradient5.rawTile.width;
        var gradient6: libs.heaps.slib.HSprite = this.gradient;
        gradient6.rotation += -Math.PI / 2.0;
        var gradient7: libs.heaps.slib.HSprite = this.gradient;
        var exit2: Entity = this.exit;
        var exit3: Entity = this.exit;
        gradient7.x = (exit2.cx + exit2.xr) * 24.0;
        gradient7.y = (exit3.cy + exit3.yr) * 24.0 - exit3.hei * 0.5 + 600.0;
        this.gradient.blendMode = h2d.BlendMode.Add;
    }

    public function getDiveAttackData(): Rows.HeroSkillsRow {
        var rtBatchRecord: { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<DynElem>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; } = cast Data.hero.byId.get("Beheaded");
        var rtBatchList = (cast rtBatchRecord.skills : Array<Rows.HeroSkillsRow>);
        var rtBatchPos = 0;
        while (rtBatchPos < rtBatchList.length) {
            var skill = rtBatchList[rtBatchPos++];
            if (skill.skill == "DiveAttack") {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/cine/ExitToAdele.hx", lineNumber: 113, className: "cine.ExitToAdele", methodName: "getDiveAttackData" });
        return null;
    }
}
