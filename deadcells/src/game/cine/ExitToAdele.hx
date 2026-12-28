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
        var var57: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        blackScreen2.posChanged = true;
        blackScreen2.scaleX = var57;
        var blackScreen3: h2d.Bitmap = this.blackScreen;
        var var64: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        blackScreen3.posChanged = true;
        blackScreen3.scaleY = var64;
        this.blackScreen.alpha = 0.0;
        Main.ME.root.addChildAt(this.blackScreen, Const.ROOT_DP_CINE_BARS);
        var nextMusic: String = (cast Data.level.byId.get(to) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).props.musicLoop;
        this.setGradient();
        var chain: DeathChain = new DeathChain(pr.Game.ME.curLevel, (exit.cx + exit.xr) * 24.0 - 192.0, (exit.cy + 80) * 24, null, hero, this);
        chain.init();
        chain.active = false;
        var diveAttackData: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } = this.getDiveAttackData();
        var diveSkill: tool.mainSkills.ForcedDiveAttack = new tool.mainSkills.ForcedDiveAttack(game.hero, game, diveAttackData, false);
        var sfxShakeLoop: Array<Dynamic> = [true];
        var sfxChainLoop: Array<Dynamic> = [true];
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
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/env/purpleDLC_DeathChain_Loop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null).holdWhile(() -> sfxShakeLoop[0], true, 0.1, null);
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
        var var8: Int = (-exit.dir >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var8) {
            hero.onDirChange(var8);
        }
        hero.dir = var8;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function() {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        pr.Game.ME.curLevel.fx.deathTransitionExplosion((hero.cx + hero.xr) * 24.0, curLevelViewport.realY + curLevelViewport.hei * 0.5 + 24.0, 72.0, 7143676);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/env/purpleDLC_DeathChain_Grab.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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

        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventOn((cast loaderTmp3.loadCache("sfx/env/purpleDLC_DeathChain_LoopChain.wav", hxd.res.Sound) : hxd.res.Sound), chain, null, null, null).holdWhile(() -> sfxChainLoop[0], true, 0.1, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        sfxShakeLoop[0] = false;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function() {
        
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.blackScreen.alpha; }, function(_setV: Dynamic): Void { this.blackScreen.alpha = cast(_setV, Float); }, cast 0, 1.0, TType.TEaseIn, 500.0);
        _tween.end(() -> this.cm.signal("fadeToBlack"));
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "fadeToBlack");
        this.cm.__add(function(): Void {
        sfxChainLoop[0] = false;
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
        var var2: Null<Int> = 0;
        var var5: Null<Float> = (1 : Float);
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
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.gameElements, "whiteGradient", var2, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: libs.heaps.slib.SpritePivot = hSprite.pivot;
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
        var gradient3: libs.heaps.slib.HSprite = this.gradient;
        var var93: Int;
        if (libs.Process.CUSTOM_STAGE_WIDTH > 0) {
            var93 = libs.Process.CUSTOM_STAGE_WIDTH;
        } else {
            var93 = hxd.Window.getInstance().get_width();
        }
        var gradient2: libs.heaps.slib.HSprite = this.gradient;
        var var39: h2d.col.IPoint;
        if (!gradient2.destroyed && gradient2.lib != null && gradient2.groupName != null && gradient2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = gradient2.frameData;
            gradient2.rawTile.setPosition(frameData2.x, frameData2.y);
            gradient2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var39 = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = gradient2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var39.x = -Std.int(gradient2.pivot.coordX + realX2);
                var39.y = -Std.int(gradient2.pivot.coordY + realY2);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot;
                pivot4 = gradient2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    var39.x = -Std.int(realWid2 * gradient2.pivot.centerFactorX + realX2);
                    var39.y = -Std.int(realHei2 * gradient2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gradient2.rawTile.width;
            var rawTileHeight: Float = gradient2.rawTile.height;
            var39 = new h2d.col.IPoint();
            var pivot5: libs.heaps.slib.SpritePivot = gradient2.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                var39.x = -Std.int(gradient2.pivot.coordX);
                var39.y = -Std.int(gradient2.pivot.coordY);
            } else {
                var pivot6: libs.heaps.slib.SpritePivot;
                pivot6 = gradient2.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    var39.x = -Std.int(rawTileWidth * gradient2.pivot.centerFactorX);
                    var39.y = -Std.int(rawTileHeight * gradient2.pivot.centerFactorY);
                }
            }
        }
        gradient2.rawTile.dx = var39.x;
        gradient2.rawTile.dy = var39.y;
        gradient3.posChanged = true;
        gradient3.scaleY = var93 / gradient2.rawTile.height;
        var gradient4: libs.heaps.slib.HSprite = this.gradient;
        var gradient5: libs.heaps.slib.HSprite = this.gradient;
        var var196: h2d.col.IPoint;
        if (!gradient5.destroyed && gradient5.lib != null && gradient5.groupName != null && gradient5.frameData != null) {
            var frameData3: libs.heaps.slib.FrameData = gradient5.frameData;
            gradient5.rawTile.setPosition(frameData3.x, frameData3.y);
            gradient5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var196 = new h2d.col.IPoint();
            var pivot7: libs.heaps.slib.SpritePivot = gradient5.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                var196.x = -Std.int(gradient5.pivot.coordX + realX3);
                var196.y = -Std.int(gradient5.pivot.coordY + realY3);
            } else {
                var pivot8: libs.heaps.slib.SpritePivot;
                pivot8 = gradient5.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    var196.x = -Std.int(realWid3 * gradient5.pivot.centerFactorX + realX3);
                    var196.y = -Std.int(realHei3 * gradient5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gradient5.rawTile.width;
            var rawTileHeight2: Float = gradient5.rawTile.height;
            var196 = new h2d.col.IPoint();
            var pivot9: libs.heaps.slib.SpritePivot = gradient5.pivot;
            if (!pivot9.isUndefined && !pivot9.usingFactor) {
                var196.x = -Std.int(gradient5.pivot.coordX);
                var196.y = -Std.int(gradient5.pivot.coordY);
            } else {
                var pivot10: libs.heaps.slib.SpritePivot;
                pivot10 = gradient5.pivot;
                if (!pivot10.isUndefined && pivot10.usingFactor) {
                    var196.x = -Std.int(rawTileWidth2 * gradient5.pivot.centerFactorX);
                    var196.y = -Std.int(rawTileHeight2 * gradient5.pivot.centerFactorY);
                }
            }
        }
        gradient5.rawTile.dx = var196.x;
        gradient5.rawTile.dy = var196.y;
        gradient4.posChanged = true;
        gradient4.scaleX = 2400.0 / gradient5.rawTile.width;
        var gradient6: libs.heaps.slib.HSprite = this.gradient;
        gradient6.posChanged = true;
        gradient6.rotation += -Math.PI / 2.0;
        var gradient7: libs.heaps.slib.HSprite = this.gradient;
        var exit2: Entity = this.exit;
        var exit3: Entity = this.exit;
        gradient7.posChanged = true;
        gradient7.x = (exit2.cx + exit2.xr) * 24.0;
        gradient7.posChanged = true;
        gradient7.y = (exit3.cy + exit3.yr) * 24.0 - exit3.hei * 0.5 + 600.0;
        this.gradient.blendMode = h2d.BlendMode.Add;
    }

    public function getDiveAttackData(): { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } {
        var rtBatchRecord: { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<DynElem>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; } = cast Data.hero.byId.get("Beheaded");
        var rtBatchList = (cast rtBatchRecord.skills : Array<{ var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }>);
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
