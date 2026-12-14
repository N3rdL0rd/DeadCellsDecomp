// This file has been completely decompiled.
package cine;

import en.mob.boss.death.DeathChain;
import ui.HUD;
import libs.Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_6455 {
    Ctx(arg0: en.Hero, arg1: Entity, arg2: ExitToAdele);
}

enum __ClosureCtx_6458 {
    Ctx(arg0: DeathChain, arg1: Array<Dynamic>);
}

class ExitToAdele extends GameCinematic {
    public var blackScreen: h2d.Bitmap;
    public var hero: en.Hero;
    public var exit: Entity;
    public var gradient: HSprite;

    public function new(game: pr.Game, hero: en.Hero, exit: Entity, to: String) {
        var var57: Int;
        var var64: Int;
        super();
        this.hero = hero;
        this.exit = exit;
        this.blackScreen = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, cast 1, null), null);
        var blackScreen2: h2d.Bitmap = this.blackScreen;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var57 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var57 = hxd.Window.getInstance().get_width();
        }
        blackScreen2.posChanged = true;
        blackScreen2.scaleX = var57;
        var blackScreen3: h2d.Bitmap = this.blackScreen;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var64 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var64 = hxd.Window.getInstance().get_height();
        }
        blackScreen3.posChanged = true;
        blackScreen3.scaleY = var64;
        this.blackScreen.alpha = 0.0;
        Main.ME.root.addChildAt(this.blackScreen, Const.ROOT_DP_CINE_BARS);
        var nextMusic: String = (cast Data.level.byId.get(to) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.musicLoop;
        this.setGradient();
        var chain: DeathChain = new DeathChain(pr.Game.ME.curLevel, (exit.cx + exit.xr) * 24.0 - 192.0, (exit.cy + 80) * 24, null, hero, this);
        chain.init();
        chain.active = false;
        var diveAttackData: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } = this.getDiveAttackData();
        var diveSkill: tool.mainSkills.ForcedDiveAttack = new tool.mainSkills.ForcedDiveAttack(game.hero, game, diveAttackData, false);
        var sfxShakeLoop: Array<Dynamic> = [true];
        var sfxChainLoop: Array<Dynamic> = [true];
        this.cm.__beginNewQueue();
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        if (nextMusic == null || !tool.MusicManager.isCurrentMusic(nextMusic)) {
            this.cm.__add(() -> Audio.ME.stopMusic(1.0), 0, null);
        }
        this.cm.__add((__anon_12815).bind(__ClosureCtx_6455.Ctx(hero, exit, this)), 0, null);
        this.cm.__add(__anon_12817, 0, "");
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_DeathChain_Loop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(() -> sfxShakeLoop[0], true, 0.1, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(8.0, 8.0, 4.0), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("idleHoulala", null, null).play("houlala", 99999, true), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(__anon_12823, 500, null);
        this.cm.__add(() -> chain.active = true, 0, null);
        this.cm.__add(__anon_12825, 500, null);
        this.cm.__add(() -> {
        var var8: Int = (-exit.dir >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var8) {
            hero.onDirChange(var8);
        }
        hero.dir = var8;
        return;
    }, 0, null);
        this.cm.__add(__anon_12827, 1000, null);
        this.cm.__add(function() {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        pr.Game.ME.curLevel.fx.deathTransitionExplosion((hero.cx + hero.xr) * 24.0, curLevelViewport.realY + curLevelViewport.hei * 0.5 + 24.0, 72.0, 7143676);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_DeathChain_Grab.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        this.cm.__add(__anon_12830, 0, "heroCaught");
        this.cm.__add(() -> hero.setDepth(Const.DP_FOREGROUND), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("Choke", null, null).loop(null), 0, null);
        this.cm.__add(__anon_12833, 1500, null);
        this.cm.__add(() -> hero.collisionMode = CollisionMode.None, 0, null);
        this.cm.__add(() -> diveSkill.prepare(), 0, null);
        this.cm.__add((__anon_12836).bind(__ClosureCtx_6458.Ctx(chain, sfxChainLoop)), 0, null);
        this.cm.__add(__anon_12838, 500, null);
        this.cm.__add(() -> sfxShakeLoop[0] = false, 0, null);
        this.cm.__add(__anon_12840, 1000, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.blackScreen.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.blackScreen.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, TType.TEaseIn, 500.0);
        _tween.end(() -> this.cm.signal("fadeToBlack"));
    }, 0, null);
        this.cm.__add(__anon_12845, 0, "fadeToBlack");
        this.cm.__add(() -> sfxChainLoop[0] = false, 0, null);
        this.cm.__add(__anon_12847, 1000, null);
        this.cm.__add(() -> this.resetHeroBeforeTransition(), 0, null);
        if (to != null) {
            this.cm.__add(() -> cine.LevelTransition.goto(to), 0, null);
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
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public function resetHeroBeforeTransition(): Void {
        this.hero.collisionMode = CollisionMode.Normal;
        this.hero.setDepth(Const.DP_ROOM_MAIN_HERO);
        this.hero.spr.get_anim().stopWithStateAnims();
    }

    public function setGradient(): Void {
        var var93: Int;
        var var39: h2d.col.IPoint;
        var var196: h2d.col.IPoint;
        var var2: Null<Int> = 0;
        var var5: Null<Float> = cast 1;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "whiteGradient", var2, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.gradient = hSprite;
        pr.Game.ME.curLevel.scroller.addChildAt(this.gradient, Const.DP_FOREGROUND);
        var gradientColor: h3d.Vector = this.gradient.color;
        var var58: Null<Float> = 1.0;
        if (var58 == null) {
            var58 = 1.0;
        }
        var var65: Int = Std.int(cast(var58, Float) * 255.0) << 24 | 65348;
        gradientColor.x = (var65 >> 16 & 255) / 255.0;
        gradientColor.y = (var65 >> 8 & 255) / 255.0;
        gradientColor.z = (var65 & 255) / 255.0;
        gradientColor.w = (var65 >>> 24) / 255.0;
        var gradient3: HSprite = this.gradient;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var93 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var93 = hxd.Window.getInstance().get_width();
        }
        var gradient2: HSprite = this.gradient;
        if (!gradient2.destroyed && gradient2.lib != null && gradient2.groupName != null && gradient2.frameData != null) {
            var frameData2: FrameData = gradient2.frameData;
            gradient2.rawTile.setPosition(frameData2.x, frameData2.y);
            gradient2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var39 = new h2d.col.IPoint();
            if (!gradient2.pivot.isUndefined && !gradient2.pivot.usingFactor) {
                var39.x = -Std.int(gradient2.pivot.coordX + realX2);
                var39.y = -Std.int(gradient2.pivot.coordY + realY2);
            } else {
                if (!gradient2.pivot.isUndefined && gradient2.pivot.usingFactor) {
                    var39.x = -Std.int(realWid2 * gradient2.pivot.centerFactorX + realX2);
                    var39.y = -Std.int(realHei2 * gradient2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gradient2.rawTile.width;
            var rawTileHeight: Float = gradient2.rawTile.height;
            var39 = new h2d.col.IPoint();
            if (!gradient2.pivot.isUndefined && !gradient2.pivot.usingFactor) {
                var39.x = -Std.int(gradient2.pivot.coordX);
                var39.y = -Std.int(gradient2.pivot.coordY);
            } else {
                if (!gradient2.pivot.isUndefined && gradient2.pivot.usingFactor) {
                    var39.x = -Std.int(rawTileWidth * gradient2.pivot.centerFactorX);
                    var39.y = -Std.int(rawTileHeight * gradient2.pivot.centerFactorY);
                }
            }
        }
        gradient2.rawTile.dx = var39.x;
        gradient2.rawTile.dy = var39.y;
        gradient3.posChanged = true;
        gradient3.scaleY = var93 / gradient2.rawTile.height;
        var gradient4: HSprite = this.gradient;
        var gradient5: HSprite = this.gradient;
        if (!gradient5.destroyed && gradient5.lib != null && gradient5.groupName != null && gradient5.frameData != null) {
            var frameData3: FrameData = gradient5.frameData;
            gradient5.rawTile.setPosition(frameData3.x, frameData3.y);
            gradient5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var196 = new h2d.col.IPoint();
            if (!gradient5.pivot.isUndefined && !gradient5.pivot.usingFactor) {
                var196.x = -Std.int(gradient5.pivot.coordX + realX3);
                var196.y = -Std.int(gradient5.pivot.coordY + realY3);
            } else {
                if (!gradient5.pivot.isUndefined && gradient5.pivot.usingFactor) {
                    var196.x = -Std.int(realWid3 * gradient5.pivot.centerFactorX + realX3);
                    var196.y = -Std.int(realHei3 * gradient5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gradient5.rawTile.width;
            var rawTileHeight2: Float = gradient5.rawTile.height;
            var196 = new h2d.col.IPoint();
            if (!gradient5.pivot.isUndefined && !gradient5.pivot.usingFactor) {
                var196.x = -Std.int(gradient5.pivot.coordX);
                var196.y = -Std.int(gradient5.pivot.coordY);
            } else {
                if (!gradient5.pivot.isUndefined && gradient5.pivot.usingFactor) {
                    var196.x = -Std.int(rawTileWidth2 * gradient5.pivot.centerFactorX);
                    var196.y = -Std.int(rawTileHeight2 * gradient5.pivot.centerFactorY);
                }
            }
        }
        gradient5.rawTile.dx = var196.x;
        gradient5.rawTile.dy = var196.y;
        gradient4.posChanged = true;
        gradient4.scaleX = 2400.0 / gradient5.rawTile.width;
        var gradient6: HSprite = this.gradient;
        gradient6.posChanged = true;
        gradient6.rotation += -Math.PI / 2.0;
        var gradient7: HSprite = this.gradient;
        var exit2: Entity = this.exit;
        var exit3: Entity = this.exit;
        gradient7.posChanged = true;
        gradient7.x = (exit2.cx + exit2.xr) * 24.0;
        gradient7.posChanged = true;
        gradient7.y = (exit3.cy + exit3.yr) * 24.0 - exit3.hei * 0.5 + 600.0;
        this.gradient.blendMode = h2d.BlendMode.Add;
    }

    public function getDiveAttackData(): { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } {
        for (skill in (cast (cast Data.hero.byId.get("Beheaded") : { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<Dynamic>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; }).skills : Array<{ var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }>)) {
            if (skill.skill == "DiveAttack") {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/cine/ExitToAdele.hx", lineNumber: 113, className: "cine.ExitToAdele", methodName: "getDiveAttackData" });
        return null;
    }

    public static function __anon_12815(hero: __ClosureCtx_6455): Void {
        (switch (hero) { case __ClosureCtx_6455.Ctx(_, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_6455.Ctx(__param, _, _): __param; }), ((switch (hero) { case __ClosureCtx_6455.Ctx(_, __param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_6455.Ctx(_, __param, _): __param; }).xr) * 24.0 - 192.0, (switch (hero) { case __ClosureCtx_6455.Ctx(_, __param, _): __param; }).dir, cast 99999, () -> (switch (hero) { case __ClosureCtx_6455.Ctx(_, _, __param): __param; }).cm.signal(null));
    }

    public static function __anon_12817(): Void {
    }

    public static function __anon_12823(): Void {
    }

    public static function __anon_12825(): Void {
    }

    public static function __anon_12827(): Void {
    }

    public static function __anon_12830(): Void {
    }

    public static function __anon_12833(): Void {
    }

    public static function __anon_12836(chain: __ClosureCtx_6458): Void {
        pr.Game.ME.curLevel.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_DeathChain_LoopChain.wav", hxd.res.Sound) : hxd.res.Sound), (switch (chain) { case __ClosureCtx_6458.Ctx(__param, _): __param; }), null, null, null).holdWhile(() -> (switch (chain) { case __ClosureCtx_6458.Ctx(_, __param): __param; })[0], true, 0.1, null);
    }

    public static function __anon_12838(): Void {
    }

    public static function __anon_12840(): Void {
    }

    public static function __anon_12845(): Void {
    }

    public static function __anon_12847(): Void {
    }
}
