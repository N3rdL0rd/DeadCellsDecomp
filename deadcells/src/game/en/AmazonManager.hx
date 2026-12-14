// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import ui.HUD;
import ui.hud.LifeBar;
import libs.Delayer;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import steam.Api;
import tool.Cooldown.__ClosureCtx_7437;
class AmazonManager extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.AmazonManager);
    public static var __eclids: Array<Int> = [26020, 38538];

    public var nearbyPlatforms: Array<Platform>;
    public var amazonSurvival: en.mob.AmazonSurvival;
    public var amazonTactic: en.mob.AmazonTactic;
    public var amazonBrutal: en.mob.AmazonBrutal;
    public var fireScroll: Bool;
    public var fireInitDone: Bool;
    public var lastKnownHeroRoom: Room;
    public var lastRoom: Room;
    public var activeAmazon: Array<{ var amazon: en.mob.AmazonBase; var name: String; }>;
    public var hero: en.Hero;
    public var hitAreaFire: tool.Area;
    public var fireHitUpOffset: Float;
    public var fireHitDownOffset: Float;
    public var fireHitMinDamageDist: Float;
    public var fireHitMaxDamageDist: Float;
    public var chaseStarted: Bool;
    public var fireStarted: Bool;
    public var fireTargetY: Float;
    public var currentFireSpeed: Float;
    public var noChase: Bool;
    public var currentHeroRoom: Room;
    public var heroTriggeredBossRoom: Bool;
    public var heroYOnBossRoomStart: Float;
    public var offsetMinCameraY: Int;
    public var phase: Int;
    public var inFightAmazon: Int;
    public var fightAmazonIndex: Int;
    public var restCycle: Int;
    public var timeInBossRoom: Array<Float>;
    public var factorBossdeactivated: Array<Float>;
    public var bossRestCycleCount: Array<Int>;
    public var timeBossRest: Array<Float>;
    public var phaseLifeRatio: Array<Float>;
    public var timeInAscension: Float;
    public var factorBossdeactivatedAsc: Float;
    public var entranceRoom: Room;
    public var chasePhase: Int;
    public var chaseFleeSpot1: tool.CPoint;
    public var chaseFleeSpot2: tool.CPoint;
    public var chaseFleeSpot3: tool.CPoint;
    public var canPlaceFire: Bool;
    public var fireMinX: Int;
    public var fireMaxX: Int;
    public var fireFatalFallOffsetCase: Int;
    public var fireStopBeforeBossSpot1: tool.CPoint;
    public var fireStopBeforeBossSpot2: tool.CPoint;
    public var fireStopBeforeBossSpot3: tool.CPoint;
    public var fireStopBeforeBossOffsetCase: Int;
    public var playerQuitedLastBossFight: Bool;
    public var fireStopDuringBossSpot: tool.CPoint;
    public var gameTimeAtStartS: Float;
    public var sanicAchievementChecked: Bool;
    public var shouldDropSanicBlueprint: Bool;
    public var canTrackHeroOutOfBossRoom: Bool;
    public var openedDoors: Bool;
    public var afterImageAmazon: HSprite;
    public var fireAmbientChannel: hxd.snd.Channel;
    public var smogGradientInBossFightMode: Bool;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        this.smogGradientInBossFightMode = false;
        this.openedDoors = false;
        this.canTrackHeroOutOfBossRoom = false;
        this.shouldDropSanicBlueprint = false;
        this.sanicAchievementChecked = false;
        this.gameTimeAtStartS = 0.0;
        this.fireStopDuringBossSpot = null;
        this.playerQuitedLastBossFight = true;
        this.fireStopBeforeBossOffsetCase = 6;
        this.fireStopBeforeBossSpot3 = null;
        this.fireStopBeforeBossSpot2 = null;
        this.fireStopBeforeBossSpot1 = null;
        this.fireFatalFallOffsetCase = 0;
        this.fireMaxX = 0;
        this.fireMinX = 99999;
        this.canPlaceFire = false;
        this.chaseFleeSpot3 = null;
        this.chaseFleeSpot2 = null;
        this.chaseFleeSpot1 = null;
        this.chasePhase = 0;
        this.factorBossdeactivatedAsc = 0.35;
        this.timeInAscension = 2.75;
        this.phaseLifeRatio = [1.0, 0.65, 0.35];
        this.timeBossRest = [2.5, 2.0, 1.5, 1.5];
        this.bossRestCycleCount = [6, 9, 11, 14];
        this.factorBossdeactivated = [0.05, 0.2, 0.35, 0.4];
        this.timeInBossRoom = [5.0, 4.5, 3.5, 3.0];
        this.restCycle = 0;
        this.fightAmazonIndex = 0;
        this.inFightAmazon = 0;
        this.phase = 0;
        this.offsetMinCameraY = 100;
        this.heroYOnBossRoomStart = 0.0;
        this.heroTriggeredBossRoom = false;
        this.noChase = false;
        this.currentFireSpeed = 0.0;
        this.fireTargetY = -1.0;
        this.fireStarted = false;
        this.chaseStarted = false;
        this.fireHitMaxDamageDist = 0.0;
        this.fireHitMinDamageDist = -3.0;
        this.fireHitDownOffset = 2.0;
        this.fireHitUpOffset = -3.0;
        this.activeAmazon = ([] : Array<{ var amazon: en.mob.AmazonBase; var name: String; }>);
        this.fireInitDone = false;
        this.fireScroll = false;
        super(lvl, cx, cy);
        this.collisionMode = CollisionMode.None;
        this.hero = hero;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.nearbyPlatforms = ([] : Array<Platform>);
        var var172: Array<Room> = ([] : Array<Room>);
        for (var23 in this._level.map.rooms) {
            if (var23.name == "startLighthouse") {
                var172.push(var23);
            }
        }
        this.entranceRoom = var172[0];
        this.colLayer = 0;
    }

    public function get_currentTimeInBossRoom(): Float {
        return this.timeInBossRoom[this.phase];
    }

    public function get_allAmazonsDefeated(): Bool {
        var var10: Bool;
        var amazonTactic2: en.mob.AmazonTactic;
        var var15: Bool;
        var amazonBrutal2: en.mob.AmazonBrutal;
        var var20: Bool;
        if (this.amazonSurvival != null) {
            var amazonSurvival2: en.mob.AmazonSurvival = this.amazonSurvival;
            var10 = !(amazonSurvival2.life > 0 && !amazonSurvival2.destroyed);
        } else {
            var10 = true;
        }
        if (var10) {
            if (this.amazonTactic != null) {
                amazonTactic2 = this.amazonTactic;
                var15 = !(amazonTactic2.life > 0 && !amazonTactic2.destroyed);
            } else {
                var15 = true;
            }
        } else {
            var15 = false;
        }
        if (var15) {
            if (this.amazonBrutal != null) {
                amazonBrutal2 = this.amazonBrutal;
                var20 = amazonBrutal2.life > 0 && !amazonBrutal2.destroyed;
            } else {
                return true;
            }
            return !var20;
        }
        return false;
    }

    public override function init(): Void {
        super.init();
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
        this.amazonSurvival = (pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<Dynamic>)[0];
        this.amazonTactic = (pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<Dynamic>)[0];
        this.amazonBrutal = (pr.Level.inlineL41(this._level.entitiesByClass, 38651) : Array<Dynamic>)[0];
        this.hitAreaFire = new tool.Area(this._level.viewport.wid, 24.0 * (this.fireHitDownOffset - this.fireHitUpOffset));
        this._level.onMusicInitialized = this.overrideLevelInitMusic;
        this.fireAmbientChannel = this._level.lAudio.addAmbientLoop(tool.MusicManager.get(this._level.map.infos.props.droneMusic, null), cast 0);
        this.initChaseFleeSpots();
        this.initFireStopBeforeBossSpots();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "afterImage_amazon", var3, null);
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
        this.afterImageAmazon = hSprite;
        this.afterImageAmazon.alpha = 0.0;
        this._level.scroller.addChildAt(this.afterImageAmazon, Const.DP_FOREGROUND_FX);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function overrideLevelInitMusic(): Void {
        if (this.chaseStarted) {
            this.startFightMusic(false);
        }
    }

    public function startFightMusic(playIntro: Bool): Void {
        var var16: hxd.res.Sound;
        var var17: Null<Float>;
        var amazonInfo: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("AmazonSurvival");
        var introMusic: String = amazonInfo.props.combatMusicIntro;
        var loopMusic: String = amazonInfo.props.combatMusic;
        var var11: Audio = Audio.ME;
        var get2: hxd.res.Sound = tool.MusicManager.get(amazonInfo.props.combatMusic, null);
        if (playIntro) {
            var16 = tool.MusicManager.get(amazonInfo.props.combatMusicIntro, null);
        } else {
            var16 = null;
        }
        if (playIntro) {
            var17 = 0.75;
        } else {
            var17 = cast 0;
        }
        var11.overrideMusic(get2, var16, var17);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "fireRestart") {
            this.fireScroll = true;
        }
    }

    public override function onLeaveMap(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
    }

    public override function onDie(): Void {
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public function checkActiveAmazon(): Void {
        var var22: Bool;
        var var40: Bool;
        var var62: Bool;
        this.inFightAmazon = 0;
        this.activeAmazon = ([] : Array<{ var amazon: en.mob.AmazonBase; var name: String; }>);
        if (this.amazonSurvival != null && this.amazonSurvival.didIntroduce) {
            var amazonSurvival2: en.mob.AmazonSurvival = this.amazonSurvival;
            var22 = amazonSurvival2.life > 0 && !amazonSurvival2.destroyed;
        } else {
            var22 = false;
        }
        if (var22 && !this.amazonSurvival.cd.fastCheck.exists(-1746927616) && !this.amazonSurvival.fledChase) {
            this.activeAmazon.push(cast { amazon: this.amazonSurvival, name: "survival" });
            if (this.amazonSurvival.insideRoom()) {
                this.inFightAmazon++;
            }
        }
        if (this.amazonTactic != null && this.amazonTactic.didIntroduce) {
            var amazonTactic2: en.mob.AmazonTactic = this.amazonTactic;
            var40 = amazonTactic2.life > 0 && !amazonTactic2.destroyed;
        } else {
            var40 = false;
        }
        if (var40 && !this.amazonTactic.cd.fastCheck.exists(-1746927616) && !this.amazonTactic.fledChase) {
            this.activeAmazon.push(cast { amazon: this.amazonTactic, name: "tactic" });
            if (this.amazonTactic.insideRoom()) {
                this.inFightAmazon++;
            }
        }
        if (this.amazonBrutal != null && this.amazonBrutal.didIntroduce) {
            var amazonBrutal2: en.mob.AmazonBrutal = this.amazonBrutal;
            var62 = amazonBrutal2.life > 0 && !amazonBrutal2.destroyed;
        } else {
            var62 = false;
        }
        if (var62 && !this.amazonBrutal.cd.fastCheck.exists(-1746927616) && !this.amazonBrutal.fledChase) {
            this.activeAmazon.push(cast { amazon: this.amazonBrutal, name: "brutal" });
            if (this.amazonBrutal.insideRoom()) {
                this.inFightAmazon++;
            }
        }
    }

    public function onAmazonDeath(): Void {
        this.fightAmazonIndex--;
    }

    public function checkPrctTowerAscent(): Float {
        return (this._level.map.hei - this.hero.cy) / this._level.map.hei;
    }

    public function initFireStartingPoint(): Void {
        if (!this.fireInitDone) {
            this.fireInitDone = true;
            var hero2: en.Hero = this.hero;
            this.fireTargetY = (hero2.cy + hero2.yr) * 24.0 + 250.0;
        }
        this.amazonSurvival.removeAllAffects(27);
        this.amazonSurvival.removeAllAffects(25);
        this.amazonSurvival.removeAllAffects(5);
        tool.log.LogUtils.logInformation("Init Lighthouse fire", cast { fileName: "src/en/AmazonManager.hx", lineNumber: 250, className: "en.AmazonManager", methodName: "initFireStartingPoint" });
    }

    public function heroSecurityCheck(): Void {
        if (pr.Game.ME.isTraining() || pr.Game.ME.isBossRush() || this.fireStarted) {
            return;
        }
        if (this.entranceRoom == null) {
            var var7: Array<Room> = ([] : Array<Room>);
            for (var29 in this._level.map.rooms) {
                if (var29.name == "startLighthouse") {
                    var7.push(var29);
                }
            }
            this.entranceRoom = var7[0];
        }
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero.cy < this.entranceRoom.y) {
            var playerFinalPos: Marker = this.entranceRoom.getMarker("CustomSpot", "PlayerFinalPos");
            hero.setPosCase(this.entranceRoom.x + playerFinalPos.cx, this.entranceRoom.y + playerFinalPos.cy, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var var28: (Void -> Float);
        var var30: ((Float) -> Void);
        var var40: Room;
        var var42: LevelMap;
        var eCx: Int;
        var var32: Float;
        var eXr: Float;
        var heroCx: Int;
        var heroCx2: Float;
        var heroXr: Float;
        var var237: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var rects: Array<tool.CRect>;
        var hero2: en.Hero;
        var heroCx3: Int;
        var hero3: en.Hero;
        var heroCy: Int;
        var var59: Bool;
        var hero4: en.Hero;
        var heroCx4: Int;
        var hero5: en.Hero;
        var heroCy2: Int;
        var var358: Bool;
        var r1Y: Int;
        var r1Y2: Float;
        var fireTargetY2: Float;
        var markersBgWalls: Array<Marker>;
        var mCx: Int;
        var mCx2: Int;
        var var397: Int;
        var mWidth: Int;
        var mCx3: Int;
        var relativeTo2: Entity;
        var var439: Float;
        var var66: Float;
        var var446: Float;
        var relativeTo3: Entity;
        var var72: Bool;
        var var469: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var73: Bool;
        var var513: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var touch: Bool;
        var relativeTo8: Entity;
        var var569: Float;
        var var573: Float;
        var relativeTo9: Entity;
        var var589: Bool;
        var var591: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var629: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var668: Float;
        var relativeTo14: Entity;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var708: Float;
        var var740: Float;
        var relativeTo17: Entity;
        var var753: Float;
        var relativeTo18: Entity;
        var var777: Bool;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var var878: Float;
        var var885: Float;
        var relativeTo24: Entity;
        var var908: Float;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var var77: Bool;
        var var952: Float;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var var863: Bool;
        var relativeTo29: Entity;
        var var1010: Float;
        var var1014: Float;
        var relativeTo30: Entity;
        var var1031: Float;
        var relativeTo31: Entity;
        var relativeTo32: Entity;
        var var1068: Bool;
        var var1070: Float;
        var relativeTo33: Entity;
        var relativeTo34: Entity;
        var var1111: Float;
        var relativeTo35: Entity;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var var1151: Float;
        var var1186: Float;
        var relativeTo38: Entity;
        var var1199: Float;
        var relativeTo39: Entity;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var var1263: Bool;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var var1315: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var hero8: en.Hero;
        var heroDiffWithFlames: Float;
        var var1341: Float;
        var distanceCoeff: Float;
        var var78: Array<Float>;
        var var1359: Float;
        var var1362: Float;
        var var1369: Float;
        var var1374: Float;
        var var1386: Float;
        var var1400: Float;
        var var1403: Float;
        var var1419: Float;
        var var1427: Float;
        var var81: Array<Float>;
        var var1462: Float;
        var var1465: Float;
        var var1474: Float;
        var var1479: Float;
        var var1491: Float;
        var var1507: Float;
        var var1510: Float;
        var var1526: Float;
        var var1534: Float;
        var dmg: Float;
        var a: tool.atk.AttackData;
        var gameHero: en.Hero;
        var minFireSpeed: Float;
        var maxFireSpeed: Float;
        var minFireSpeedDistance: Int;
        var maxFireSpeedDistance: Int;
        var slowScrollMultiplier: Float;
        var var1594: en.Hero;
        var distWithFire: Float;
        var targetSpeedCoefficient: Float;
        var var1657: Float;
        var amazonAmazon: en.mob.AmazonBase;
        var amazonAmazon2: en.mob.AmazonBase;
        var amazonCd: tool.Cooldown;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var amazonAmazon3: en.mob.AmazonBase;
        var amazonCd2: tool.Cooldown;
        var amazonAmazon4: en.mob.AmazonBase;
        var amazonCd3: tool.Cooldown;
        var baseFps2: Float;
        var var1692: Float;
        var var1693: Float;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var get6: Dynamic;
        var var1697: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst4: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<Dynamic>;
        var bossLifebar3: LifeBar;
        var oldStateLife: Float;
        var bossLifebar2: LifeBar;
        var oldStateMaxLife: Float;
        var var1768: Float;
        var var99: User;
        var var1862: tool.Cooldown;
        var var1866: tool.Cooldown.CdInst;
        super.fixedUpdate();
        this.heroSecurityCheck();
        if (this.activeAmazon.length > 0 && this.activeAmazon[0].amazon.inBossRoom() && !this.noChase && !this._level.game.hasCinematic() && HUD.ME.bossLifebar.visible == false) {
            if (this.activeAmazon[0].amazon.inFirstBossFight && this.amazonSurvival != null) {
                HUD.ME.initBossBar(this.amazonSurvival, null);
            }
            if (this.activeAmazon[0].amazon.inSecondBossFight) {
                if (this.amazonTactic != null) {
                    HUD.ME.initBossBar(this.amazonTactic, [this.amazonSurvival]);
                } else {
                    if (this.amazonSurvival != null) {
                        HUD.ME.initBossBar(this.amazonSurvival, [this.amazonTactic]);
                    }
                }
            }
            if (this.activeAmazon[0].amazon.inThirdBossFight) {
                if (this.amazonBrutal != null) {
                    HUD.ME.initBossBar(this.amazonBrutal, [this.amazonSurvival, this.amazonTactic]);
                } else {
                    if (this.amazonTactic != null) {
                        HUD.ME.initBossBar(this.amazonTactic, [this.amazonSurvival, this.amazonBrutal]);
                    } else {
                        if (this.amazonSurvival != null) {
                            HUD.ME.initBossBar(this.amazonSurvival, [this.amazonTactic, this.amazonBrutal]);
                        }
                    }
                }
            }
            HUD.ME.showBossBar();
        }
        if (!this.sanicAchievementChecked) {
            this.checkSanicAchievement();
        }
        if (this.shouldDropSanicBlueprint) {
            this.checkSanicAchievementDrop();
        }
        this.checkActiveAmazon();
        this.updateCurrentRoom();
        this.noChase = false;
        if (this.get_allAmazonsDefeated() && !this.openedDoors) {
            tool.log.LogUtils.logInformation("Killed all amazons", cast { fileName: "src/en/AmazonManager.hx", lineNumber: 328, className: "en.AmazonManager", methodName: "fixedUpdate" });
            this.openedDoors = true;
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var27: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var27 == null) {
                var28 = null;
            } else {
                var28 = () -> cast(var27(), Float);
            }
            var var29: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var30 = var29;
            tw2.create_(var28, var30, null, 1.0, null, 500.0).update(viewport2.updateSizes);
            HUD.ME.hideBossBar();
            var hero: en.Hero = this._level.game.hero;
            if (hero._level == null) {
                var40 = null;
            } else {
                if (hero._level == null) {
                    var42 = null;
                } else {
                    var42 = hero._level.map;
                }
                var40 = var42.getRoomAt(hero.cx, hero.cy);
            }
            if (StringTools.startsWith(var40.name, "Boss")) {
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                    eCx = e.cx;
                    var32 = e.cx;
                    eXr = e.xr;
                    var32 += e.xr;
                    var32 *= 24.0;
                    heroCx = hero.cx;
                    heroCx2 = hero.cx;
                    heroXr = hero.xr;
                    if (var32 < (heroCx2 + hero.xr) * 24.0 && (e._closed || e.locked)) {
                        e.openAndUnlock();
                    }
                }
                this.fireScroll = false;
            }
        }
        if (this.fireInitDone) {
            var237 = this.hero.cy > Std.int(this.fireTargetY / 24.0) + this.fireFatalFallOffsetCase;
        } else {
            var237 = false;
        }
        if (var237 && this.hero.collisionMode != CollisionMode.Pully && this.hero.dy >= 0.0 && this.hero.cd != null && !this.hero.cd.fastCheck.exists(264241152)) {
            var heroCd: tool.Cooldown = this.hero.cd;
            var var255: Float = Math.ffloor(0.5 * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(836763648);
            if (get2 == null || var255 >= get2.frames || !false) {
                if (var255 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var255;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(836763648, var255);
                        heroCd.fastCheck.set(836763648, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
            this.hero.cancelSkillControlLock();
            var cd2: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(815792128);
            if (get3 != null) {
                cd2.cdList.remove(get3);
                get3.frames = 0.0;
                cd2.fastCheck.remove(get3.k);
            }
            this.hero.onFatalFallStart(0.15);
            var cd3: tool.Cooldown = this.cd;
            var var290: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(-1723858944);
            if (get4 == null || var290 >= get4.frames || !false) {
                if (var290 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var290;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1723858944, var290);
                        cd3.fastCheck.set(-1723858944, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this.fireScroll = false;
        }
        var slowScroll: Bool = false;
        if (this.currentHeroRoom != null) {
            rects = this.currentHeroRoom.getMarkerRects("CustomEntity", "slowScroll");
            for (r in rects) {
                if (r != null) {
                    hero2 = this.hero;
                    heroCx3 = this.hero.cx;
                    hero3 = this.hero;
                    heroCy = this.hero.cy;
                    var59 = heroCx3 >= r.cx && r.cx + r.wid - 1 >= heroCx3 && heroCy >= r.cy && r.cy + r.hei - 1 >= heroCy;
                } else {
                    var59 = false;
                }
                if (var59) {
                    slowScroll = true;
                }
            }
        }
        if (this.currentHeroRoom != null) {
            rects = this.currentHeroRoom.getMarkerRects("CustomEntity", "noChaseBelow");
            for (r in rects) {
                if (r != null) {
                    hero4 = this.hero;
                    heroCx4 = this.hero.cx;
                    hero5 = this.hero;
                    heroCy2 = this.hero.cy;
                    var358 = heroCx4 >= r.cx && r.cx + r.wid - 1 >= heroCx4 && heroCy2 >= r.cy && r.cy + r.hei - 1 >= heroCy2;
                } else {
                    var358 = false;
                }
                if (var358) {
                    this.noChase = true;
                    break;
                }
            }
        }
        this.canPlaceFire = false;
        for (r1 in this._level.map.rooms) {
            r1Y = r1.y;
            r1Y2 = r1.y;
            fireTargetY2 = this.fireTargetY;
            if (r1Y2 < this.fireTargetY / 24.0 && this.fireTargetY / 24.0 < r1.y + r1.hei) {
                markersBgWalls = r1.getMarkersOfType("BgWall");
                if (markersBgWalls.length > 0) {
                    this.canPlaceFire = true;
                    this.fireMinX = 99999;
                    this.fireMaxX = 0;
                    for (m in markersBgWalls) {
                        mCx = m.cx;
                        if (r1.x + m.cx < this.fireMinX) {
                            this.fireMinX = r1.x + m.cx;
                        }
                        mCx2 = m.cx;
                        var397 = r1.x + m.cx;
                        mWidth = m.width;
                        if (this.fireMaxX < var397 + m.width) {
                            mCx3 = m.cx;
                            this.fireMaxX = r1.x + m.cx + m.width;
                        }
                    }
                    break;
                }
            }
        }
        var fireZoneX: Float = (this.fireMinX + this.fireMaxX) * 0.5 * 24.0;
        this.hitAreaFire.widPx = (this.fireMaxX - this.fireMinX) * 24.0;
        var var56: Float = this.fireTargetY + 24.0 * (0.5 * (this.fireHitDownOffset + this.fireHitUpOffset));
        this.hitAreaFire.setAbsolutePos(fireZoneX, var56);
        var hitAreaFire3: tool.Area = this.hitAreaFire;
        var hero6: en.Hero = this.hero;
        if (hero6.life > 0 && !hero6.destroyed) {
            if (hero6.useRectHitbox) {
                if (hitAreaFire3.isCircle) {
                    if (hitAreaFire3.relativeTo == null) {
                        var56 = hitAreaFire3.x;
                    } else {
                        relativeTo2 = hitAreaFire3.relativeTo;
                        var56 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                    }
                    var439 = (hero6.cx + hero6.xr) * 24.0 - hero6.radius;
                    var66 = hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    if (var56 >= var439 - var66) {
                        if (hitAreaFire3.relativeTo == null) {
                            var446 = hitAreaFire3.x;
                        } else {
                            relativeTo3 = hitAreaFire3.relativeTo;
                            var446 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        }
                        var72 = var446 < (hero6.cx + hero6.xr) * 24.0 + hero6.radius + hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var72 = false;
                    }
                    if (var72) {
                        if (hitAreaFire3.relativeTo == null) {
                            var469 = hitAreaFire3.y;
                        } else {
                            if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                relativeTo4 = hitAreaFire3.relativeTo;
                                var469 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                            } else {
                                relativeTo5 = hitAreaFire3.relativeTo;
                                var469 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitAreaFire3.y;
                            }
                        }
                        var73 = var469 >= (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 - hero6.hei * 0.5 - hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var73 = false;
                    }
                    if (var73) {
                        if (hitAreaFire3.relativeTo == null) {
                            var513 = hitAreaFire3.y;
                        } else {
                            if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                relativeTo6 = hitAreaFire3.relativeTo;
                                var513 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                            } else {
                                relativeTo7 = hitAreaFire3.relativeTo;
                                var513 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitAreaFire3.y;
                            }
                        }
                        touch = var513 < (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 + hero6.hei * 0.5 + hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        touch = false;
                    }
                } else {
                    if (hitAreaFire3.relativeTo == null) {
                        var56 = hitAreaFire3.x;
                    } else {
                        relativeTo8 = hitAreaFire3.relativeTo;
                        var56 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                    }
                    var569 = (hero6.cx + hero6.xr) * 24.0 - hero6.radius;
                    var66 = hitAreaFire3.widPx * 0.5;
                    if (var56 >= var569 - var66) {
                        if (hitAreaFire3.relativeTo == null) {
                            var573 = hitAreaFire3.x;
                        } else {
                            relativeTo9 = hitAreaFire3.relativeTo;
                            var573 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        }
                        var589 = var573 < (hero6.cx + hero6.xr) * 24.0 + hero6.radius + hitAreaFire3.widPx * 0.5;
                    } else {
                        var589 = false;
                    }
                    if (var589) {
                        if (hitAreaFire3.relativeTo == null) {
                            var591 = hitAreaFire3.y;
                        } else {
                            if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                relativeTo10 = hitAreaFire3.relativeTo;
                                var591 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                            } else {
                                relativeTo11 = hitAreaFire3.relativeTo;
                                var591 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitAreaFire3.y;
                            }
                        }
                        var73 = var591 >= (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 - hero6.hei * 0.5 - hitAreaFire3.heiPx * 0.5;
                    } else {
                        var73 = false;
                    }
                    if (var73) {
                        if (hitAreaFire3.relativeTo == null) {
                            var629 = hitAreaFire3.y;
                        } else {
                            if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                relativeTo12 = hitAreaFire3.relativeTo;
                                var629 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                            } else {
                                relativeTo13 = hitAreaFire3.relativeTo;
                                var629 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + hitAreaFire3.y;
                            }
                        }
                        touch = var629 < (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 + hero6.hei * 0.5 + hitAreaFire3.heiPx * 0.5;
                    } else {
                        touch = false;
                    }
                }
            } else {
                if (hitAreaFire3.isCircle) {
                    if (hitAreaFire3.relativeTo == null) {
                        var56 = hitAreaFire3.x;
                        var668 = var56;
                    } else {
                        relativeTo14 = hitAreaFire3.relativeTo;
                        var56 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        var668 = var56;
                    }
                    if (hitAreaFire3.relativeTo == null) {
                        var56 = hitAreaFire3.y;
                    } else {
                        if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                            relativeTo15 = hitAreaFire3.relativeTo;
                            var56 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                        } else {
                            relativeTo16 = hitAreaFire3.relativeTo;
                            var56 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitAreaFire3.y;
                        }
                    }
                    var708 = (hero6.cx + hero6.xr) * 24.0;
                    var66 = (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5;
                    touch = (var668 - var708) * (var668 - var708) + (var56 - var66) * (var56 - var66) <= (hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 + hero6.radius) * (hitAreaFire3.widPx / 24.0 * 24.0 * 0.5 + hero6.radius);
                } else {
                    if (hitAreaFire3.relativeTo == null) {
                        var740 = hitAreaFire3.x;
                    } else {
                        relativeTo17 = hitAreaFire3.relativeTo;
                        var740 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                    }
                    var56 = (hero6.cx + hero6.xr) * 24.0;
                    var753 = var740 - hitAreaFire3.widPx * 0.5;
                    var66 = hero6.radius * 0.75;
                    if (var56 >= var753 - var66) {
                        if (hitAreaFire3.relativeTo == null) {
                            var56 = hitAreaFire3.x;
                        } else {
                            relativeTo18 = hitAreaFire3.relativeTo;
                            var56 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitAreaFire3.x * hitAreaFire3.relativeTo.dir;
                        }
                        var777 = (hero6.cx + hero6.xr) * 24.0 < var56 + hitAreaFire3.widPx * 0.5 + hero6.radius * 0.75;
                    } else {
                        var777 = false;
                    }
                    if (var777) {
                        if (hitAreaFire3.relativeTo == null) {
                            var56 = hitAreaFire3.y;
                        } else {
                            if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                relativeTo19 = hitAreaFire3.relativeTo;
                                var56 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                            } else {
                                relativeTo20 = hitAreaFire3.relativeTo;
                                var56 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitAreaFire3.y;
                            }
                        }
                        var73 = (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 >= var56 - hitAreaFire3.heiPx * 0.5 - hero6.radius * 0.75;
                    } else {
                        var73 = false;
                    }
                    if (var73) {
                        if (hitAreaFire3.relativeTo == null) {
                            var56 = hitAreaFire3.y;
                        } else {
                            if (hitAreaFire3.relativeTo.affects[0].length > 0) {
                                relativeTo21 = hitAreaFire3.relativeTo;
                                var56 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitAreaFire3.relativeTo.hei * 0.5 + hitAreaFire3.y;
                            } else {
                                relativeTo22 = hitAreaFire3.relativeTo;
                                var56 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + hitAreaFire3.y;
                            }
                        }
                        touch = (hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5 < var56 + hitAreaFire3.heiPx * 0.5 + hero6.radius * 0.75;
                    } else {
                        touch = false;
                    }
                }
            }
        } else {
            touch = false;
        }
        var hitAreaFire2: tool.Area = this.hitAreaFire;
        var hero7: en.Hero = this.hero;
        if (hero7.life > 0 && !hero7.destroyed) {
            if (hero7.useRectHitbox) {
                if (hitAreaFire2.isCircle) {
                    if (hitAreaFire2.relativeTo == null) {
                        var56 = hitAreaFire2.x;
                    } else {
                        relativeTo23 = hitAreaFire2.relativeTo;
                        var56 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                    }
                    var878 = (hero7.cx + hero7.xr) * 24.0 - hero7.radius;
                    var66 = hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    if (var56 >= var878 - var66) {
                        if (hitAreaFire2.relativeTo == null) {
                            var885 = hitAreaFire2.x;
                        } else {
                            relativeTo24 = hitAreaFire2.relativeTo;
                            var885 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        }
                        var73 = var885 < (hero7.cx + hero7.xr) * 24.0 + hero7.radius + hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var73 = false;
                    }
                    if (var73) {
                        if (hitAreaFire2.relativeTo == null) {
                            var908 = hitAreaFire2.y;
                        } else {
                            if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                relativeTo25 = hitAreaFire2.relativeTo;
                                var908 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                            } else {
                                relativeTo26 = hitAreaFire2.relativeTo;
                                var908 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + hitAreaFire2.y;
                            }
                        }
                        var77 = var908 >= (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 - hero7.hei * 0.5 - hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var77 = false;
                    }
                    if (var77) {
                        if (hitAreaFire2.relativeTo == null) {
                            var952 = hitAreaFire2.y;
                        } else {
                            if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                relativeTo27 = hitAreaFire2.relativeTo;
                                var952 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                            } else {
                                relativeTo28 = hitAreaFire2.relativeTo;
                                var952 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + hitAreaFire2.y;
                            }
                        }
                        var863 = var952 < (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 + hero7.hei * 0.5 + hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var863 = false;
                    }
                } else {
                    if (hitAreaFire2.relativeTo == null) {
                        var56 = hitAreaFire2.x;
                    } else {
                        relativeTo29 = hitAreaFire2.relativeTo;
                        var56 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                    }
                    var1010 = (hero7.cx + hero7.xr) * 24.0 - hero7.radius;
                    var66 = hitAreaFire2.widPx * 0.5;
                    if (var56 >= var1010 - var66) {
                        if (hitAreaFire2.relativeTo == null) {
                            var1014 = hitAreaFire2.x;
                        } else {
                            relativeTo30 = hitAreaFire2.relativeTo;
                            var1014 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        }
                        var73 = var1014 < (hero7.cx + hero7.xr) * 24.0 + hero7.radius + hitAreaFire2.widPx * 0.5;
                    } else {
                        var73 = false;
                    }
                    if (var73) {
                        if (hitAreaFire2.relativeTo == null) {
                            var1031 = hitAreaFire2.y;
                        } else {
                            if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                relativeTo31 = hitAreaFire2.relativeTo;
                                var1031 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                            } else {
                                relativeTo32 = hitAreaFire2.relativeTo;
                                var1031 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + hitAreaFire2.y;
                            }
                        }
                        var1068 = var1031 >= (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 - hero7.hei * 0.5 - hitAreaFire2.heiPx * 0.5;
                    } else {
                        var1068 = false;
                    }
                    if (var1068) {
                        if (hitAreaFire2.relativeTo == null) {
                            var1070 = hitAreaFire2.y;
                        } else {
                            if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                relativeTo33 = hitAreaFire2.relativeTo;
                                var1070 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                            } else {
                                relativeTo34 = hitAreaFire2.relativeTo;
                                var1070 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + hitAreaFire2.y;
                            }
                        }
                        var863 = var1070 < (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 + hero7.hei * 0.5 + hitAreaFire2.heiPx * 0.5;
                    } else {
                        var863 = false;
                    }
                }
            } else {
                if (hitAreaFire2.isCircle) {
                    if (hitAreaFire2.relativeTo == null) {
                        var56 = hitAreaFire2.x;
                        var1111 = var56;
                    } else {
                        relativeTo35 = hitAreaFire2.relativeTo;
                        var56 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        var1111 = var56;
                    }
                    if (hitAreaFire2.relativeTo == null) {
                        var56 = hitAreaFire2.y;
                    } else {
                        if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                            relativeTo36 = hitAreaFire2.relativeTo;
                            var56 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                        } else {
                            relativeTo37 = hitAreaFire2.relativeTo;
                            var56 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + hitAreaFire2.y;
                        }
                    }
                    var1151 = (hero7.cx + hero7.xr) * 24.0;
                    var66 = (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5;
                    var863 = (var1111 - var1151) * (var1111 - var1151) + (var56 - var66) * (var56 - var66) <= (hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 + hero7.radius) * (hitAreaFire2.widPx / 24.0 * 24.0 * 0.5 + hero7.radius);
                } else {
                    if (hitAreaFire2.relativeTo == null) {
                        var1186 = hitAreaFire2.x;
                    } else {
                        relativeTo38 = hitAreaFire2.relativeTo;
                        var1186 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                    }
                    var56 = (hero7.cx + hero7.xr) * 24.0;
                    var1199 = var1186 - hitAreaFire2.widPx * 0.5;
                    var66 = hero7.radius * 0.75;
                    if (var56 >= var1199 - var66) {
                        if (hitAreaFire2.relativeTo == null) {
                            var56 = hitAreaFire2.x;
                        } else {
                            relativeTo39 = hitAreaFire2.relativeTo;
                            var56 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + hitAreaFire2.x * hitAreaFire2.relativeTo.dir;
                        }
                        var73 = (hero7.cx + hero7.xr) * 24.0 < var56 + hitAreaFire2.widPx * 0.5 + hero7.radius * 0.75;
                    } else {
                        var73 = false;
                    }
                    if (var73) {
                        if (hitAreaFire2.relativeTo == null) {
                            var56 = hitAreaFire2.y;
                        } else {
                            if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                relativeTo40 = hitAreaFire2.relativeTo;
                                var56 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                            } else {
                                relativeTo41 = hitAreaFire2.relativeTo;
                                var56 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + hitAreaFire2.y;
                            }
                        }
                        var1263 = (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 >= var56 - hitAreaFire2.heiPx * 0.5 - hero7.radius * 0.75;
                    } else {
                        var1263 = false;
                    }
                    if (var1263) {
                        if (hitAreaFire2.relativeTo == null) {
                            var56 = hitAreaFire2.y;
                        } else {
                            if (hitAreaFire2.relativeTo.affects[0].length > 0) {
                                relativeTo42 = hitAreaFire2.relativeTo;
                                var56 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - hitAreaFire2.relativeTo.hei * 0.5 + hitAreaFire2.y;
                            } else {
                                relativeTo43 = hitAreaFire2.relativeTo;
                                var56 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + hitAreaFire2.y;
                            }
                        }
                        var863 = (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5 < var56 + hitAreaFire2.heiPx * 0.5 + hero7.radius * 0.75;
                    } else {
                        var863 = false;
                    }
                }
            }
        } else {
            var863 = false;
        }
        if (var863) {
            var cd4: tool.Cooldown = this.cd;
            var var1309: Float = 0.5 * this.cd.baseFps;
            if (cd4.fastCheck.exists(-1713373184)) {
                var73 = true;
            } else {
                var1315 = Math.ffloor(var1309 * 1000.0) / 1000.0;
                get5 = cd4.fastCheck.get(-1713373184);
                if (get5 == null || var1315 >= get5.frames || !false) {
                    if (var1315 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var1315;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(-1713373184, var1315);
                            cd4.fastCheck.set(-1713373184, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var73 = false;
            }
            if (!var73) {
                hero8 = this.hero;
                heroDiffWithFlames = (hero8.cy + hero8.yr) * 24.0 - this.fireTargetY;
                var1341 = (heroDiffWithFlames - this.fireHitMinDamageDist * 24.0) / (this.fireHitMaxDamageDist * 24.0 - this.fireHitMinDamageDist * 24.0);
                distanceCoeff = (var1341 < 0.0 ? 0.0 : (var1341 > 1.0 ? 1.0 : var1341));
                var78 = [5.0];
                if (var78.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var1359 = var78[0];
                    } else {
                        var1362 = var78[0];
                        if (null == null) {
                            var1369 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var1374 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var1374;
                            var1369 = 0.9 + ((Std.int(var1374) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var1386 = var1362 * var1369;
                        if (Type.typeof(var78[0]) == Type.ValueType.TInt) {
                            var1400 = Std.int((var1386 > 0.0 ? var1386 + 0.5 : (var1386 < 0.0 ? var1386 - 0.5 : 0.0)));
                        } else {
                            var1400 = var1386;
                        }
                        var1359 = var1400;
                    }
                } else {
                    if (null == null) {
                        var1403 = var78[0];
                        var1359 = var1403 + Math.random() * (var78[1] - var1403);
                    } else {
                        var1419 = var78[0];
                        var1427 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var1427;
                        var1359 = var1419 + ((Std.int(var1427) & 1073741823) : Int) % 10007 / 10007.0 * (var78[1] - var1419);
                    }
                }
                var81 = [20.0];
                if (var81.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var1462 = var81[0];
                    } else {
                        var1465 = var81[0];
                        if (null == null) {
                            var1474 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var1479 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var1479;
                            var1474 = 0.9 + ((Std.int(var1479) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var1491 = var1465 * var1474;
                        if (Type.typeof(var81[0]) == Type.ValueType.TInt) {
                            var1507 = Std.int((var1491 > 0.0 ? var1491 + 0.5 : (var1491 < 0.0 ? var1491 - 0.5 : 0.0)));
                        } else {
                            var1507 = var1491;
                        }
                        var1462 = var1507;
                    }
                } else {
                    if (null == null) {
                        var1510 = var81[0];
                        var1462 = var1510 + Math.random() * (var81[1] - var1510);
                    } else {
                        var1526 = var81[0];
                        var1534 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var1534;
                        var1462 = var1526 + ((Std.int(var1534) & 1073741823) : Int) % 10007 / 10007.0 * (var81[1] - var1526);
                    }
                }
                dmg = var1359 + (var1462 - var1359) * distanceCoeff;
                a = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(4);
                a.dmgType = DamageType.Fire;
                tool.atk.AttackUtils.hit(a, this.hero);
            }
        }
        this.currentFireSpeed = 0.0;
        if (this.fireScroll && this.currentHeroRoom != null && !this.get_allAmazonsDefeated()) {
            if (!this.playerQuitedLastBossFight && this.currentHeroRoom.rType != "Boss") {
                gameHero = this._level.game.hero;
                var73 = (gameHero.cy + gameHero.yr) * 24.0 < this.heroYOnBossRoomStart;
            } else {
                var73 = false;
            }
            if (var73) {
                this.playerQuitedLastBossFight = true;
                this.onBossFightRoomLeft();
            }
            var fireBeforeBossLimit: Float = this.getFireStopBeforeBossSpotY();
            if ((this.amazonSurvival == null || this.amazonSurvival.didIntroduce) && (this.currentHeroRoom.rType != "Boss" || this.playerQuitedLastBossFight)) {
                if (this.activeAmazon.length != 0) {
                    if (!this.activeAmazon[0].amazon.get_inBossFight() && !(this._level.game.hasCinematic() && this.currentHeroRoom.tplName != "LH_Entrance" || !(fireBeforeBossLimit < this.fireTargetY))) {
                        minFireSpeed = 1.2;
                        maxFireSpeed = 2.8;
                        minFireSpeedDistance = 120;
                        maxFireSpeedDistance = 288;
                        slowScrollMultiplier = 0.5;
                        var1594 = this.hero;
                        distWithFire = this.fireTargetY - ((var1594.cy + var1594.yr) * 24.0 - var1594.hei * 0.5);
                        targetSpeedCoefficient = (distWithFire - minFireSpeedDistance) / (maxFireSpeedDistance - minFireSpeedDistance);
                        if (targetSpeedCoefficient < 0.0) {
                            targetSpeedCoefficient = 0.0;
                        }
                        if (targetSpeedCoefficient > 1.0) {
                            targetSpeedCoefficient *= targetSpeedCoefficient;
                        }
                        this.currentFireSpeed = minFireSpeed + maxFireSpeed * targetSpeedCoefficient;
                        this.currentFireSpeed *= (slowScroll ? slowScrollMultiplier : 1.0);
                        this.fireTargetY -= this.currentFireSpeed;
                        if (this.fireTargetY < fireBeforeBossLimit) {
                            this.fireTargetY = fireBeforeBossLimit;
                        }
                    }
                } else {
                    if ((!this._level.game.hasCinematic() || this.currentHeroRoom.tplName == "LH_Entrance") && fireBeforeBossLimit < this.fireTargetY) {
                        minFireSpeed = 1.2;
                        maxFireSpeed = 2.8;
                        minFireSpeedDistance = 120;
                        maxFireSpeedDistance = 288;
                        slowScrollMultiplier = 0.5;
                        var1594 = this.hero;
                        distWithFire = this.fireTargetY - ((var1594.cy + var1594.yr) * 24.0 - var1594.hei * 0.5);
                        targetSpeedCoefficient = (distWithFire - minFireSpeedDistance) / (maxFireSpeedDistance - minFireSpeedDistance);
                        if (targetSpeedCoefficient < 0.0) {
                            targetSpeedCoefficient = 0.0;
                        }
                        if (targetSpeedCoefficient > 1.0) {
                            targetSpeedCoefficient *= targetSpeedCoefficient;
                        }
                        this.currentFireSpeed = minFireSpeed + maxFireSpeed * targetSpeedCoefficient;
                        this.currentFireSpeed *= (slowScroll ? slowScrollMultiplier : 1.0);
                        this.fireTargetY -= this.currentFireSpeed;
                        if (this.fireTargetY < fireBeforeBossLimit) {
                            this.fireTargetY = fireBeforeBossLimit;
                        }
                    }
                }
            }
            if (this.noChase) {
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                    if (!e._closed && !e.locked) {
                        continue;
                    }
                    e.openAndUnlock();
                }
            }
            if (this.noChase == false && this.currentHeroRoom.rType == "Boss" && this.fireStopDuringBossSpot != null && (this.fireStopDuringBossSpot.cy + 0.5) * 24.0 < this.fireTargetY) {
                this.fireTargetY -= 3.0;
                if (this.fireTargetY < (this.fireStopDuringBossSpot.cy + 0.5) * 24.0) {
                    this.fireTargetY = (this.fireStopDuringBossSpot.cy + 0.5) * 24.0;
                }
                var1657 = (this.fireStopDuringBossSpot.cy + 0.5) * 24.0;
                if (this.fireTargetY == var1657) {
                    this.fireStopDuringBossSpot = null;
                }
            }
            var73 = this.noChase;
            if (var73) {
                for (amazon in this.activeAmazon) {
                    if (amazon.amazon.teleJump != null) {
                        amazonAmazon = amazon.amazon;
                        amazon.amazon.teleJump.interrupt();
                    }
                    amazonAmazon2 = amazon.amazon;
                    amazonCd = amazon.amazon.cd;
                    fastCheck2 = amazonCd.fastCheck;
                    var73 = amazonCd.fastCheck.exists(1046478848);
                    if (!var73 && amazon.amazon.tpAwayFromHeroBool == false && !amazon.amazon.cd.fastCheck.exists(1044381696) && !amazon.amazon.cd.fastCheck.exists(-1744830464) && !amazon.amazon.cd.fastCheck.exists(1048576000)) {
                        amazonAmazon3 = amazon.amazon;
                        amazonCd2 = amazon.amazon.cd;
                        amazonAmazon4 = amazon.amazon;
                        amazonCd3 = amazon.amazon.cd;
                        baseFps2 = amazonCd3.baseFps;
                        var56 = 99999.0 * amazonCd3.baseFps;
                        var1692 = Math.ffloor(var56 * 1000.0);
                        var1693 = var1692 / 1000.0;
                        fastCheck3 = amazonCd2.fastCheck;
                        get6 = amazonCd2.fastCheck.get(1048576000);
                        var1697 = get6;
                        if (var1697 == null || var1693 >= var1697.frames || !false) {
                            if (var1693 <= 0.0 && var1697 != null) {
                                if (var1697 != null) {
                                    cdList2 = cast amazonCd2.cdList;
                                    amazonCd2.cdList.remove(var1697);
                                    var1697.frames = 0.0;
                                    amazonCd2.fastCheck.remove(var1697.k);
                                }
                            } else {
                                if (var1697 != null) {
                                    var1697.frames = var1693;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(1048576000, var1693);
                                    fastCheck4 = amazonCd2.fastCheck;
                                    amazonCd2.fastCheck.set(1048576000, cdInst4);
                                    amazonCd2.cdList.push(cdInst4);
                                }
                            }
                        }
                        amazon.amazon.tpAwayFromHero(0.1, true, false);
                    }
                }
                return;
            }
            if (this.currentHeroRoom.rType != "Boss" && !this.noChase || this._level.game.hasCinematic()) {
                if (this.lastRoom != null && this.lastRoom.rType == "Boss" && this.canTrackHeroOutOfBossRoom) {
                    this.canTrackHeroOutOfBossRoom = false;
                }
            } else {
                if (!this.canTrackHeroOutOfBossRoom) {
                    this.openedDoors = false;
                }
                this.canTrackHeroOutOfBossRoom = true;
            }
        }
        if (this.currentHeroRoom != null && this.activeAmazon.length > 0) {
            if (this.activeAmazon[0].amazon.inBossRoom()) {
                if (this.activeAmazon[0].amazon.get_inBossFight() && !this.noChase && !this._level.game.hasCinematic() && this.currentHeroRoom.rType == "Boss") {
                    bossLifebar3 = HUD.ME.bossLifebar;
                    oldStateLife = bossLifebar3.oldState.life;
                    bossLifebar2 = HUD.ME.bossLifebar;
                    oldStateMaxLife = bossLifebar2.oldState.maxLife;
                    var1768 = ((bossLifebar3.curState.life - oldStateLife) * bossLifebar3.stateFade + oldStateLife) / ((bossLifebar2.curState.maxLife - oldStateMaxLife) * bossLifebar2.stateFade + oldStateMaxLife);
                    this.phase = 0;
                    if (var1768 < this.phaseLifeRatio[1]) {
                        this.phase = 1;
                    }
                    if (!(var1768 < this.phaseLifeRatio[2])) {
                        if (this.activeAmazon.length == 2) {
                            if (this.activeAmazon[0].amazon.inThirdBossFight) {
                                this.phase = 2;
                            }
                        }
                    } else {
                        this.phase = 2;
                    }
                    if (this._level == null) {
                        var99 = null;
                    } else {
                        var99 = this._level.game.user;
                    }
                    if (var99.br_numActivated() >= 1) {
                        this.phase += 1;
                    }
                    if (this.activeAmazon.length > 1) {
                        this.activateDeactivateAmazonsBossRoom();
                        if (this.amazonBrutal != null) {
                            this.brutalDashAttackManagement();
                        }
                    } else {
                        if (this.activeAmazon.length == 1) {
                            if (!this.activeAmazon[0].amazon.inSecondBossFight) {
                                if (this.activeAmazon[0].amazon.inThirdBossFight) {
                                    if (!this.activeAmazon[0].amazon.insideRoom() && !this.activeAmazon[0].amazon.cd.fastCheck.exists(-1725956096)) {
                                        this.activeAmazon[0].amazon.tpInsideBossRoom(0.1);
                                    }
                                    var1862 = this.activeAmazon[0].amazon.cd;
                                    var1866 = var1862.fastCheck.get(1042284544);
                                    if (var1866 != null) {
                                        var1862.cdList.remove(var1866);
                                        var1866.frames = 0.0;
                                        var1862.fastCheck.remove(var1866.k);
                                    }
                                }
                            } else {
                                if (!this.activeAmazon[0].amazon.insideRoom() && !this.activeAmazon[0].amazon.cd.fastCheck.exists(-1725956096)) {
                                    this.activeAmazon[0].amazon.tpInsideBossRoom(0.1);
                                }
                                var1862 = this.activeAmazon[0].amazon.cd;
                                var1866 = var1862.fastCheck.get(1042284544);
                                if (var1866 != null) {
                                    var1862.cdList.remove(var1866);
                                    var1866.frames = 0.0;
                                    var1862.fastCheck.remove(var1866.k);
                                }
                            }
                        }
                    }
                } else {
                    if (!this._level.game.hasCinematic() && this.currentHeroRoom != null && this.currentHeroRoom.rType != "Boss" && !this.noChase) {
                        this.activateDeactivateAmazons();
                    }
                }
            } else {
                if (!this._level.game.hasCinematic() && this.currentHeroRoom != null && this.currentHeroRoom.rType != "Boss" && !this.noChase) {
                    this.activateDeactivateAmazons();
                }
            }
        } else {
            if (!this._level.game.hasCinematic() && this.currentHeroRoom != null && this.currentHeroRoom.rType != "Boss" && !this.noChase) {
                this.activateDeactivateAmazons();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.fireStarted) {
            this.updateFireSfxVolume();
        }
    }

    public function updateFireSfxVolume(): Void {
        if (this.fireTargetY <= 0.0) {
            return;
        }
        var dist: Float = this.fireTargetY - this._level.viewport.y;
        if (dist < 0.0) {
            dist = 0.0;
        }
        var minVolumeDist: Int = 288;
        var maxVolumeDist: Int = 576;
        var var18: Float = (maxVolumeDist - dist) / (maxVolumeDist - minVolumeDist);
        this.fireAmbientChannel.set_volume((var18 < 0.0 ? 0.0 : (var18 > 1.0 ? 1.0 : var18)));
    }

    public function activateDeactivateAmazonsBossRoom(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var60: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var114: { var amazon: en.mob.AmazonBase; var name: String; };
        var var123: Int;
        var exists2: Bool;
        var cd5: tool.Cooldown;
        var var248: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var amazonCd3: tool.Cooldown;
        var var290: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var amazonCd4: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var amazonCd5: tool.Cooldown;
        var get9: tool.Cooldown.CdInst;
        var amazonCd6: tool.Cooldown;
        var get10: tool.Cooldown.CdInst;
        var amazonCd7: tool.Cooldown;
        var get11: tool.Cooldown.CdInst;
        var var411: Int;
        var cd4: tool.Cooldown;
        var var162: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var amazonCd: tool.Cooldown;
        var amazonCd2: tool.Cooldown;
        var baseFps2: Float;
        var var201: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var amazonCd8: tool.Cooldown;
        var var445: Float;
        var get12: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var amazonCd9: tool.Cooldown;
        var var476: Float;
        var get13: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var var533: tool.Cooldown;
        var var537: tool.Cooldown.CdInst;
        var fightTime: Float = this.timeInBossRoom[this.phase];
        var deactivatedFactor: Float = this.factorBossdeactivated[this.phase];
        if (this.activeAmazon.length > 1) {
            if (this.cd.fastCheck.exists(-1711276032)) {
                if (this.inFightAmazon == 0) {
                    cd2 = this.cd;
                    get2 = cd2.fastCheck.get(-1711276032);
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                    cd3 = this.cd;
                    var60 = Math.ffloor(this.timeBossRest[this.phase] * this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(-1709178880);
                    if (get3 == null || var60 >= get3.frames || !false) {
                        if (var60 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var60;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1709178880, var60);
                                cd3.fastCheck.set(-1709178880, cdInst);
                                cd3.cdList.push(cdInst);
                            }
                        }
                    }
                } else {
                    for (a in this.activeAmazon) {
                        if (a.amazon.insideRoom() && !a.amazon.cd.fastCheck.exists(1044381696) && !a.amazon.cd.fastCheck.exists(1046478848) && !a.amazon.cd.fastCheck.exists(1061158912)) {
                            a.amazon.nextIsTp();
                            a.amazon.tpAwayFromHeroBool = true;
                        }
                    }
                }
                return;
            }
            if (this.cd.fastCheck.exists(-1709178880)) {
                return;
            }
            if (this.activeAmazon[this.fightAmazonIndex] != null) {
                var114 = this.activeAmazon[this.fightAmazonIndex];
                if (var114.amazon == null) {
                    if (this.fightAmazonIndex + 1 >= this.activeAmazon.length) {
                        var123 = 0;
                    } else {
                        var123 = this.fightAmazonIndex + 1;
                    }
                    this.fightAmazonIndex = var123;
                }
            } else {
                if (this.fightAmazonIndex + 1 >= this.activeAmazon.length) {
                    var123 = 0;
                } else {
                    var123 = this.fightAmazonIndex + 1;
                }
                this.fightAmazonIndex = var123;
            }
            var amazon2: en.mob.AmazonBase = this.activeAmazon[this.fightAmazonIndex].amazon;
            if (!amazon2.hasFight && !this.cd.fastCheck.exists(1052770304)) {
                exists2 = this.activeAmazon[this.fightAmazonIndex].amazon.cd.fastCheck.exists(-1707081728);
                if (!exists2) {
                    if (this.restCycle > 0) {
                        this.restCycle--;
                        cd5 = this.cd;
                        var248 = Math.ffloor((fightTime - fightTime * (deactivatedFactor / (3 - this.activeAmazon.length + 1))) * this.cd.baseFps * 1000.0) / 1000.0;
                        get6 = cd5.fastCheck.get(1052770304);
                        if (get6 == null || var248 >= get6.frames || !false) {
                            if (var248 <= 0.0 && get6 != null) {
                                if (get6 != null) {
                                    cd5.cdList.remove(get6);
                                    get6.frames = 0.0;
                                    cd5.fastCheck.remove(get6.k);
                                }
                            } else {
                                if (get6 != null) {
                                    get6.frames = var248;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(1052770304, var248);
                                    cd5.fastCheck.set(1052770304, cdInst4);
                                    cd5.cdList.push(cdInst4);
                                }
                            }
                        }
                        amazonCd3 = this.activeAmazon[this.fightAmazonIndex].amazon.cd;
                        var290 = Math.ffloor(fightTime * this.activeAmazon[this.fightAmazonIndex].amazon.cd.baseFps * 1000.0) / 1000.0;
                        get7 = amazonCd3.fastCheck.get(1050673152);
                        if (get7 == null || var290 >= get7.frames || !false) {
                            if (var290 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    amazonCd3.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    amazonCd3.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var290;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(1050673152, var290);
                                    amazonCd3.fastCheck.set(1050673152, cdInst5);
                                    amazonCd3.cdList.push(cdInst5);
                                }
                            }
                        }
                        this.activeAmazon[this.fightAmazonIndex].amazon.tpAwayFromHeroBool = false;
                        amazonCd4 = this.activeAmazon[this.fightAmazonIndex].amazon.cd;
                        get8 = amazonCd4.fastCheck.get(1042284544);
                        if (get8 != null) {
                            amazonCd4.cdList.remove(get8);
                            get8.frames = 0.0;
                            amazonCd4.fastCheck.remove(get8.k);
                        }
                        amazonCd5 = this.activeAmazon[this.fightAmazonIndex].amazon.cd;
                        get9 = amazonCd5.fastCheck.get(-1746927616);
                        if (get9 != null) {
                            amazonCd5.cdList.remove(get9);
                            get9.frames = 0.0;
                            amazonCd5.fastCheck.remove(get9.k);
                        }
                        amazonCd6 = this.activeAmazon[this.fightAmazonIndex].amazon.cd;
                        get10 = amazonCd6.fastCheck.get(1048576000);
                        if (get10 != null) {
                            amazonCd6.cdList.remove(get10);
                            get10.frames = 0.0;
                            amazonCd6.fastCheck.remove(get10.k);
                        }
                        amazonCd7 = this.activeAmazon[this.fightAmazonIndex].amazon.cd;
                        get11 = amazonCd7.fastCheck.get(-1744830464);
                        if (get11 != null) {
                            amazonCd7.cdList.remove(get11);
                            get11.frames = 0.0;
                            amazonCd7.fastCheck.remove(get11.k);
                        }
                        this.activeAmazon[this.fightAmazonIndex].amazon.hasFight = true;
                        this.activeAmazon[this.fightAmazonIndex].amazon.tpInsideBossRoom(0.1);
                        if (this.fightAmazonIndex + 1 >= this.activeAmazon.length) {
                            var411 = 0;
                        } else {
                            var411 = this.fightAmazonIndex + 1;
                        }
                        this.fightAmazonIndex = var411;
                    } else {
                        cd4 = this.cd;
                        var162 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                        get4 = cd4.fastCheck.get(-1711276032);
                        if (get4 == null || var162 >= get4.frames || !false) {
                            if (var162 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd4.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd4.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var162;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(-1711276032, var162);
                                    cd4.fastCheck.set(-1711276032, cdInst2);
                                    cd4.cdList.push(cdInst2);
                                }
                            }
                        }
                        for (a in this.activeAmazon) {
                            a.amazon.hasFight = false;
                            amazonCd = a.amazon.cd;
                            amazonCd2 = a.amazon.cd;
                            baseFps2 = amazonCd2.baseFps;
                            var201 = Math.ffloor(99999.0 * amazonCd2.baseFps * 1000.0) / 1000.0;
                            fastCheck2 = amazonCd.fastCheck;
                            get5 = amazonCd.fastCheck.get(1042284544);
                            if (get5 == null || var201 >= get5.frames || !false) {
                                if (var201 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        amazonCd.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        amazonCd.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var201;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(1042284544, var201);
                                        amazonCd.fastCheck.set(1042284544, cdInst3);
                                        amazonCd.cdList.push(cdInst3);
                                    }
                                }
                            }
                            if (a.amazon.insideRoom()) {
                                a.amazon.nextIsTp();
                                a.amazon.tpAwayFromHeroBool = true;
                            }
                        }
                        this.restCycle = this.bossRestCycleCount[this.phase];
                        return;
                    }
                }
            }
            for (a in this.activeAmazon) {
                if (a.amazon.hasFight && !a.amazon.cd.fastCheck.exists(1050673152) && !a.amazon.cd.fastCheck.exists(-1704984576) && !a.amazon.spinning) {
                    a.amazon.hasFight = false;
                    amazonCd8 = a.amazon.cd;
                    var445 = Math.ffloor(a.amazon.cd.baseFps * 1000.0) / 1000.0;
                    get12 = amazonCd8.fastCheck.get(-1707081728);
                    if (get12 == null || var445 >= get12.frames || !false) {
                        if (var445 <= 0.0 && get12 != null) {
                            if (get12 != null) {
                                amazonCd8.cdList.remove(get12);
                                get12.frames = 0.0;
                                amazonCd8.fastCheck.remove(get12.k);
                            }
                        } else {
                            if (get12 != null) {
                                get12.frames = var445;
                            } else {
                                cdInst6 = new tool.Cooldown.CdInst(-1707081728, var445);
                                amazonCd8.fastCheck.set(-1707081728, cdInst6);
                                amazonCd8.cdList.push(cdInst6);
                            }
                        }
                    }
                    amazonCd9 = a.amazon.cd;
                    var476 = Math.ffloor(99999.0 * a.amazon.cd.baseFps * 1000.0) / 1000.0;
                    get13 = amazonCd9.fastCheck.get(1042284544);
                    if (get13 == null || var476 >= get13.frames || !false) {
                        if (var476 <= 0.0 && get13 != null) {
                            if (get13 != null) {
                                amazonCd9.cdList.remove(get13);
                                get13.frames = 0.0;
                                amazonCd9.fastCheck.remove(get13.k);
                            }
                        } else {
                            if (get13 != null) {
                                get13.frames = var476;
                            } else {
                                cdInst7 = new tool.Cooldown.CdInst(1042284544, var476);
                                amazonCd9.fastCheck.set(1042284544, cdInst7);
                                amazonCd9.cdList.push(cdInst7);
                            }
                        }
                    }
                    a.amazon.nextIsTp();
                    a.amazon.tpAwayFromHeroBool = true;
                }
            }
        } else {
            if (this.activeAmazon.length > 0) {
                if (this.activeAmazon[0].amazon.insideRoom()) {
                    if (!this.activeAmazon[0].amazon.hasFight) {
                        this.activeAmazon[0].amazon.tpAwayFromHeroBool = false;
                        var533 = this.activeAmazon[0].amazon.cd;
                        var537 = var533.fastCheck.get(1042284544);
                        if (var537 != null) {
                            var533.cdList.remove(var537);
                            var537.frames = 0.0;
                            var533.fastCheck.remove(var537.k);
                        }
                        this.activeAmazon[0].amazon.hasFight = true;
                        if (!this.activeAmazon[0].amazon.insideRoom()) {
                            this.activeAmazon[0].amazon.tpAwayFromHeroBool = false;
                            this.activeAmazon[0].amazon.tpInsideBossRoom(0.1);
                        }
                        return;
                    }
                } else {
                    this.activeAmazon[0].amazon.tpAwayFromHeroBool = false;
                    var533 = this.activeAmazon[0].amazon.cd;
                    var537 = var533.fastCheck.get(1042284544);
                    if (var537 != null) {
                        var533.cdList.remove(var537);
                        var537.frames = 0.0;
                        var533.fastCheck.remove(var537.k);
                    }
                    this.activeAmazon[0].amazon.hasFight = true;
                    if (!this.activeAmazon[0].amazon.insideRoom()) {
                        this.activeAmazon[0].amazon.tpAwayFromHeroBool = false;
                        this.activeAmazon[0].amazon.tpInsideBossRoom(0.1);
                    }
                    return;
                }
            }
        }
    }

    public function activateDeactivateAmazons(): Void {
        var var28: { var amazon: en.mob.AmazonBase; var name: String; };
        var var36: Int;
        var cd2: tool.Cooldown;
        var var70: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var amazonCd: tool.Cooldown;
        var var114: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var amazonCd2: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var165: Int;
        var amazonCd3: tool.Cooldown;
        var var193: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var amazonCd4: tool.Cooldown;
        var var249: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var amazonCd5: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var prctAscenssionTower: Float = this.checkPrctTowerAscent();
        if (this.activeAmazon.length > 1) {
            if (this.activeAmazon[this.fightAmazonIndex] != null) {
                var28 = this.activeAmazon[this.fightAmazonIndex];
                if (var28.amazon == null) {
                    if (this.fightAmazonIndex + 1 >= this.activeAmazon.length) {
                        var36 = 0;
                    } else {
                        var36 = this.fightAmazonIndex + 1;
                    }
                    this.fightAmazonIndex = var36;
                }
            } else {
                if (this.fightAmazonIndex + 1 >= this.activeAmazon.length) {
                    var36 = 0;
                } else {
                    var36 = this.fightAmazonIndex + 1;
                }
                this.fightAmazonIndex = var36;
            }
            var amazon2: en.mob.AmazonBase = this.activeAmazon[this.fightAmazonIndex].amazon;
            if (!amazon2.hasFight && !this.cd.fastCheck.exists(1052770304)) {
                cd2 = this.cd;
                var70 = Math.ffloor((this.timeInAscension + prctAscenssionTower * 2.0 - (this.timeInAscension + prctAscenssionTower * 2.0) * (this.factorBossdeactivatedAsc / (3 - this.activeAmazon.length + 1))) * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1052770304);
                if (get2 == null || var70 >= get2.frames || !false) {
                    if (var70 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var70;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1052770304, var70);
                            cd2.fastCheck.set(1052770304, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                amazonCd = this.activeAmazon[this.fightAmazonIndex].amazon.cd;
                var114 = Math.ffloor((2.5 + 2.0 * prctAscenssionTower) * this.activeAmazon[this.fightAmazonIndex].amazon.cd.baseFps * 1000.0) / 1000.0;
                get3 = amazonCd.fastCheck.get(1050673152);
                if (get3 == null || var114 >= get3.frames || !false) {
                    if (var114 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            amazonCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            amazonCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var114;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1050673152, var114);
                            amazonCd.fastCheck.set(1050673152, cdInst2);
                            amazonCd.cdList.push(cdInst2);
                        }
                    }
                }
                amazonCd2 = this.activeAmazon[this.fightAmazonIndex].amazon.cd;
                get4 = amazonCd2.fastCheck.get(1042284544);
                if (get4 != null) {
                    amazonCd2.cdList.remove(get4);
                    get4.frames = 0.0;
                    amazonCd2.fastCheck.remove(get4.k);
                }
                this.activeAmazon[this.fightAmazonIndex].amazon.hasFight = true;
                if (this.fightAmazonIndex + 1 >= this.activeAmazon.length) {
                    var165 = 0;
                } else {
                    var165 = this.fightAmazonIndex + 1;
                }
                this.fightAmazonIndex = var165;
            }
            for (a in this.activeAmazon) {
                if (a.amazon.hasFight && !a.amazon.cd.fastCheck.exists(1050673152)) {
                    a.amazon.hasFight = false;
                    amazonCd3 = a.amazon.cd;
                    var193 = Math.ffloor(99999.0 * a.amazon.cd.baseFps * 1000.0) / 1000.0;
                    get5 = amazonCd3.fastCheck.get(1042284544);
                    if (get5 != null && var193 < get5.frames && false) {
                        continue;
                    }
                    if (var193 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            amazonCd3.cdList.remove(get5);
                            get5.frames = 0.0;
                            amazonCd3.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var193;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1042284544, var193);
                            amazonCd3.fastCheck.set(1042284544, cdInst3);
                            amazonCd3.cdList.push(cdInst3);
                        }
                    }
                }
            }
        } else {
            if (this.activeAmazon.length > 0 && !this.activeAmazon[0].amazon.cd.fastCheck.exists(-1700790272)) {
                amazonCd4 = this.activeAmazon[0].amazon.cd;
                var249 = Math.ffloor(this.timeInAscension * this.activeAmazon[0].amazon.cd.baseFps * 1000.0) / 1000.0;
                get6 = amazonCd4.fastCheck.get(-1700790272);
                if (get6 == null || var249 >= get6.frames || !false) {
                    if (var249 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            amazonCd4.cdList.remove(get6);
                            get6.frames = 0.0;
                            amazonCd4.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var249;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(-1700790272, var249);
                            amazonCd4.fastCheck.set(-1700790272, cdInst4);
                            amazonCd4.cdList.push(cdInst4);
                        }
                    }
                }
                amazonCd5 = this.activeAmazon[0].amazon.cd;
                get7 = amazonCd5.fastCheck.get(1042284544);
                if (get7 != null) {
                    amazonCd5.cdList.remove(get7);
                    get7.frames = 0.0;
                    amazonCd5.fastCheck.remove(get7.k);
                }
                return;
            }
        }
    }

    public function resetBossFightData(): Void {
        var var12: User;
        var cdInst: tool.Cooldown.CdInst;
        this.fightAmazonIndex = 0;
        this.restCycle = this.bossRestCycleCount[0];
        this.inFightAmazon = 1;
        this.phase = 0;
        if (this.activeAmazon.length == 2) {
            if (this.activeAmazon[0].amazon.inThirdBossFight) {
                this.phase = 2;
            }
        }
        if (this._level == null) {
            var12 = null;
        } else {
            var12 = this._level.game.user;
        }
        if (var12.br_numActivated() >= 1) {
            this.phase += 1;
        }
        var cd2: tool.Cooldown = this.cd;
        var var72: Float = Math.ffloor((this.timeInBossRoom[this.phase] - this.timeInBossRoom[this.phase] * this.factorBossdeactivated[this.phase]) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1052770304);
        if (get2 == null || var72 >= get2.frames || !false) {
            if (var72 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var72;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1052770304, var72);
                    cd2.fastCheck.set(1052770304, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.chasePhase++;
        if (this.amazonSurvival != null) {
            this.amazonSurvival.currentBossRoom = this.currentHeroRoom;
            this.amazonSurvival.resetFledDuringChase();
        }
        if (this.amazonTactic != null) {
            this.amazonTactic.currentBossRoom = this.currentHeroRoom;
            this.amazonTactic.resetFledDuringChase();
        }
        if (this.amazonBrutal != null) {
            this.amazonBrutal.currentBossRoom = this.currentHeroRoom;
            this.amazonBrutal.resetFledDuringChase();
        }
        this.playerQuitedLastBossFight = false;
        var gameHero: en.Hero = this._level.game.hero;
        this.heroYOnBossRoomStart = (gameHero.cy + gameHero.yr) * 24.0;
    }

    public function brutalDashAttackManagement(): Void {
        var amazonBrutalCd: tool.Cooldown;
        var var48: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var amazonBrutalCd2: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var amazonBrutal3: en.mob.AmazonBrutal;
        var var107: Bool;
        if (this.amazonBrutal.currentSkill < 0) {
            return;
        }
        var amazonBrutal2: en.mob.AmazonBrutal = this.amazonBrutal;
        if (amazonBrutal2.life > 0 && !amazonBrutal2.destroyed && !this.amazonBrutal.cd.fastCheck.exists(1042284544) && this.currentHeroRoom != null) {
            var roomForDashAtk: Bool = false;
            if (this.currentHeroRoom.getMarker("CustomEntity", "dashMode", false) != null && !this.amazonBrutal.cd.fastCheck.exists(155189248)) {
                roomForDashAtk = true;
                amazonBrutalCd = this.amazonBrutal.cd;
                var48 = Math.ffloor(99999.0 * this.amazonBrutal.cd.baseFps * 1000.0) / 1000.0;
                get2 = amazonBrutalCd.fastCheck.get(-1702887424);
                if (get2 == null || var48 >= get2.frames || !false) {
                    if (var48 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            amazonBrutalCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            amazonBrutalCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var48;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1702887424, var48);
                            amazonBrutalCd.fastCheck.set(-1702887424, cdInst);
                            amazonBrutalCd.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                roomForDashAtk = false;
                if (this.amazonBrutal.cd.fastCheck.exists(-1702887424)) {
                    this.amazonBrutal.stopDashPhase();
                }
                amazonBrutalCd2 = this.amazonBrutal.cd;
                get3 = amazonBrutalCd2.fastCheck.get(-1702887424);
                if (get3 != null) {
                    amazonBrutalCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    amazonBrutalCd2.fastCheck.remove(get3.k);
                }
            }
            if (this.amazonBrutal.skillsPattern[this.amazonBrutal.currentSkill] == "dashAtk") {
                roomForDashAtk = true;
            } else {
                if (this.currentHeroRoom.rType == "Boss") {
                    if (this.amazonBrutal.skillsPattern[this.amazonBrutal.currentSkill] != "dashAtk") {
                        return;
                    }
                }
            }
            if (roomForDashAtk) {
                amazonBrutal3 = this.amazonBrutal;
                var107 = amazonBrutal3.life > 0 && !amazonBrutal3.destroyed;
            } else {
                var107 = false;
            }
            if (var107 && !this.amazonBrutal.earlyDashPhase && this.amazonBrutal.didIntroduce && !this.amazonBrutal.cd.fastCheck.exists(-1715470336) && (this.amazonBrutal.onWall || !this.amazonBrutal.insideRoom()) && this.amazonBrutal.inBossRoom()) {
                if (this.amazonBrutal.skillsPattern[this.amazonBrutal.currentSkill] == "dashAtk" && !this.amazonBrutal.cd.fastCheck.exists(1061158912) && !this.amazonBrutal.cd.fastCheck.exists(153092096) && !this.amazonBrutal.cd.fastCheck.exists(1042284544)) {
                    this.amazonBrutal.move.stop();
                    this.amazonBrutal.dx = 0.0;
                    this.amazonBrutal.dy = 0.0;
                    this.amazonBrutal.findSpotInBossRoom();
                    this.amazonBrutal.startDashPhase({ cx: this.amazonBrutal.spotInBossRoom.cx, cy: this.amazonBrutal.spotInBossRoom.cy, h: 1 });
                    return;
                }
            }
        }
    }

    public function updateCurrentRoom(): Void {
        this.currentHeroRoom = this._level.map.getRoomAt(this.hero.cx, this.hero.cy);
        if (this.lastKnownHeroRoom != this.currentHeroRoom) {
            this.lastRoom = this.lastKnownHeroRoom;
            this.lastKnownHeroRoom = this.currentHeroRoom;
            if (this.lastKnownHeroRoom != null) {
                this.nearbyPlatforms = this._level.map.getRoomPlatforms(this.lastKnownHeroRoom.id, false);
            }
        }
    }

    public override function destroy(): Void {
        super.destroy();
    }

    public function initChaseFleeSpots(): Void {
        var marker1: Marker;
        var marker2: Marker;
        var marker3: Marker;
        for (r in this._level.map.rooms) {
            marker1 = r.getMarker("CustomSpot", "chaseFlee01", false);
            marker2 = r.getMarker("CustomSpot", "chaseFlee02", false);
            marker3 = r.getMarker("CustomSpot", "chaseFlee03", false);
            if (marker1 != null) {
                this.chaseFleeSpot1 = new tool.CPoint(marker1.cx + r.x, marker1.cy + r.y);
            }
            if (marker2 != null) {
                this.chaseFleeSpot2 = new tool.CPoint(marker2.cx + r.x, marker2.cy + r.y);
            }
            if (marker3 != null) {
                this.chaseFleeSpot3 = new tool.CPoint(marker3.cx + r.x, marker3.cy + r.y);
            }
        }
    }

    public function getChaseFleeSpotX(amazonIndex: Int): Int {
        var chasePhase2: Int = this.chasePhase;
        switch (chasePhase2) {
            case 0:
                return this.chaseFleeSpot1.cx + amazonIndex * 2;
            case 1:
                return this.chaseFleeSpot2.cx + amazonIndex * 2;
            case 2:
                return this.chaseFleeSpot3.cx + amazonIndex * 2;
            default:
                return 0;
        }
    }

    public function getChaseFleeSpotY(amazonIndex: Int): Int {
        var chasePhase2: Int = this.chasePhase;
        switch (chasePhase2) {
            case 0:
                return this.chaseFleeSpot1.cy;
            case 1:
                return this.chaseFleeSpot2.cy;
            case 2:
                return this.chaseFleeSpot3.cy;
            default:
                return 0;
        }
    }

    public function initFireStopBeforeBossSpots(): Void {
        var marker1: Marker;
        var marker2: Marker;
        var marker3: Marker;
        for (r in this._level.map.rooms) {
            marker1 = r.getMarker("CustomSpot", "fireStopBeforeBoss01", false);
            marker2 = r.getMarker("CustomSpot", "fireStopBeforeBoss02", false);
            marker3 = r.getMarker("CustomSpot", "fireStopBeforeBoss03", false);
            if (marker1 != null) {
                this.fireStopBeforeBossSpot1 = new tool.CPoint(marker1.cx + r.x, marker1.cy + r.y);
            }
            if (marker2 != null) {
                this.fireStopBeforeBossSpot2 = new tool.CPoint(marker2.cx + r.x, marker2.cy + r.y);
            }
            if (marker3 != null) {
                this.fireStopBeforeBossSpot3 = new tool.CPoint(marker3.cx + r.x, marker3.cy + r.y);
            }
        }
    }

    public function getFireStopBeforeBossSpotY(): Float {
        var chasePhase2: Int = this.chasePhase;
        switch (chasePhase2) {
            case 0:
                return (this.fireStopBeforeBossSpot1.cy + this.fireStopBeforeBossOffsetCase) * 24;
            case 1:
                return (this.fireStopBeforeBossSpot2.cy + this.fireStopBeforeBossOffsetCase) * 24;
            case 2:
                return (this.fireStopBeforeBossSpot3.cy + this.fireStopBeforeBossOffsetCase) * 24;
            default:
                return (this.fireStopBeforeBossSpot3.cy + this.fireStopBeforeBossOffsetCase) * 24;
        }
    }

    public function initCurrentFireStopDuringnBossSpot(): Void {
        var marker: Marker = this.currentHeroRoom.getMarker("CustomSpot", "bossRoomFireStop", false);
        this.fireStopDuringBossSpot = new tool.CPoint(marker.cx + this.currentHeroRoom.x, marker.cy + this.currentHeroRoom.y);
    }

    public function initSanicAchievement(): Void {
        var revealed: Bool = pr.Game.ME.user.itemMeta.hasRevealedItem("BlueErinaceus");
        var hasBlueprint: Bool = this._level.game.hero.hasBlueprint("BlueErinaceus");
        if (!revealed && !hasBlueprint) {
            this.gameTimeAtStartS = this._level.game.data.gameTimeS;
            return;
        }
        this.sanicAchievementChecked = true;
    }

    public function checkSanicAchievement(): Void {
        if (this.get_allAmazonsDefeated()) {
            this.sanicAchievementChecked = true;
            var finalTime: Float = this._level.game.data.gameTimeS - this.gameTimeAtStartS;
            this.shouldDropSanicBlueprint = finalTime <= cast((cast Data.truelle.byId.get("BlueErinaceusAchievement") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float);
        }
    }

    public function checkSanicAchievementDrop(): Void {
        var var5: Room;
        var var7: LevelMap;
        var var58: Room;
        var var60: LevelMap;
        var gameHero3: en.Hero;
        var heroCx: Int;
        var var71: Room;
        var var73: LevelMap;
        var var17: Bool;
        var gameHero5: en.Hero;
        var heroCx2: Int;
        var var87: Room;
        var var89: LevelMap;
        var var20: Bool;
        var gameHero6: en.Hero;
        var heroCy: Int;
        var var106: Room;
        var var108: LevelMap;
        var var21: Bool;
        var gameHero7: en.Hero;
        var heroCy2: Int;
        var var123: Room;
        var var125: LevelMap;
        var var22: Bool;
        var delayer2: Delayer;
        var dropSanicBlueprint2: ((Int, Int) -> Void);
        var gameHero8: en.Hero;
        var var138: Room;
        var var140: LevelMap;
        var c: Int;
        var gameHero9: en.Hero;
        var gameHero4: en.Hero;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero._level == null) {
            var5 = null;
        } else {
            if (gameHero._level == null) {
                var7 = null;
            } else {
                var7 = gameHero._level.map;
            }
            var5 = var7.getRoomAt(gameHero.cx, gameHero.cy);
        }
        if (var5 != null && !pr.Game.ME.isBossRush()) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2._level == null) {
                var58 = null;
            } else {
                if (gameHero2._level == null) {
                    var60 = null;
                } else {
                    var60 = gameHero2._level.map;
                }
                var58 = var60.getRoomAt(gameHero2.cx, gameHero2.cy);
            }
            var marker: Marker = var58.getMarker("CustomEntity", "unlockSanic", false);
            if (marker != null) {
                gameHero3 = this._level.game.hero;
                heroCx = this._level.game.hero.cx;
                if (gameHero3._level == null) {
                    var71 = null;
                } else {
                    if (gameHero3._level == null) {
                        var73 = null;
                    } else {
                        var73 = gameHero3._level.map;
                    }
                    var71 = var73.getRoomAt(gameHero3.cx, gameHero3.cy);
                }
                var17 = heroCx >= var71.x + marker.cx;
            } else {
                var17 = false;
            }
            if (var17) {
                gameHero5 = this._level.game.hero;
                heroCx2 = this._level.game.hero.cx;
                if (gameHero5._level == null) {
                    var87 = null;
                } else {
                    if (gameHero5._level == null) {
                        var89 = null;
                    } else {
                        var89 = gameHero5._level.map;
                    }
                    var87 = var89.getRoomAt(gameHero5.cx, gameHero5.cy);
                }
                var20 = heroCx2 <= var87.x + marker.cx + marker.width;
            } else {
                var20 = false;
            }
            if (var20) {
                gameHero6 = this._level.game.hero;
                heroCy = this._level.game.hero.cy;
                if (gameHero6._level == null) {
                    var106 = null;
                } else {
                    if (gameHero6._level == null) {
                        var108 = null;
                    } else {
                        var108 = gameHero6._level.map;
                    }
                    var106 = var108.getRoomAt(gameHero6.cx, gameHero6.cy);
                }
                var21 = heroCy >= var106.y + marker.cy;
            } else {
                var21 = false;
            }
            if (var21) {
                gameHero7 = this._level.game.hero;
                heroCy2 = this._level.game.hero.cy;
                if (gameHero7._level == null) {
                    var123 = null;
                } else {
                    if (gameHero7._level == null) {
                        var125 = null;
                    } else {
                        var125 = gameHero7._level.map;
                    }
                    var123 = var125.getRoomAt(gameHero7.cx, gameHero7.cy);
                }
                var22 = heroCy2 <= var123.y + marker.cy + marker.height;
            } else {
                var22 = false;
            }
            if (var22) {
                delayer2 = this.delayer;
                dropSanicBlueprint2 = this.dropSanicBlueprint;
                gameHero8 = this._level.game.hero;
                if (gameHero8._level == null) {
                    var138 = null;
                } else {
                    if (gameHero8._level == null) {
                        var140 = null;
                    } else {
                        var140 = gameHero8._level.map;
                    }
                    var138 = var140.getRoomAt(gameHero8.cx, gameHero8.cy);
                }
                delayer2.addS(null, (__anon_18400).bind(__ClosureCtx_7437.Ctx(dropSanicBlueprint2, var138.x + marker.cx + 12, this.hero.cy)), 0.5);
                this.shouldDropSanicBlueprint = false;
                c = 17663;
                this._level.game.hero.setHeadMode(tool.HeadMode.Electric(c, c), 3.0, null);
                this._level.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null);
                gameHero9 = this._level.game.hero;
                gameHero4 = this._level.game.hero;
                FlashLight.create(this._level, (gameHero9.cx + gameHero9.xr) * 24.0, (gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5, c, 192.0, cast 2, cast 2, null);
                this._level.fx.heroHeadPopFinal(this._level.game.hero, c, null, null);
                this._level.viewport.shakeS(0.2, 0.8, 1.0);
                this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/portal_use1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            }
        }
    }

    public function dropSanicBlueprint(dropX: Int, dropY: Int): Void {
        var dlc2: String;
        var enumFromCdbId: tool.DLCId;
        var dLCInstallMaskCacheDirty: Bool;
        var var7: Int;
        var var8: Int;
        var itemDrop: en.Loot = en.Loot.create(LootType.Blueprint("BlueErinaceus"), this._level, dropX, dropY);
        var ik: String = "BlueErinaceus";
        if (itemDrop != null) {
            itemDrop.onDropAsLoot();
        } else {
            if (!this._level.game.user.itemMeta.hasRevealedItem(ik) && !this._level.game.hero.hasBlueprint(ik)) {
                dlc2 = (cast Data.item.byId.get(ik) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).dlc;
                if (dlc2 != null) {
                    enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                    dLCInstallMaskCacheDirty = tool.DLC.installMaskCacheDirty;
                    if (dLCInstallMaskCacheDirty) {
                        var7 = 0;
                        var8 = 1;
                        for (var29 in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(var29))) {
                                var7 = var7 | var8;
                            }
                            var8 = var8 << 1;
                        }
                        tool.DLC.installMask = var7;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            tool.DLC.installMask & 8 != 0;
                        case Purple:
                            tool.DLC.installMask & 16 != 0;
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.AmazonManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.amazonSurvival);
        __ctx.addKnownRef(this.amazonTactic);
        __ctx.addKnownRef(this.amazonBrutal);
        var var7: Int = (this.fireScroll ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var7;
        var var26: Int = (this.fireInitDone ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var26;
        var var36: Int = (this.chaseStarted ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var36;
        var var46: Int = (this.fireStarted ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out5.b);
        var pos5: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos5 + 1;
        b5[pos5] = var46;
        var fireTargetY2: Float = this.fireTargetY;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), fireTargetY2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, fireTargetY2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var currentFireSpeed2: Float = this.currentFireSpeed;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), currentFireSpeed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, currentFireSpeed2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var var106: Int = (this.noChase ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var106;
        var heroYOnBossRoomStart2: Float = this.heroYOnBossRoomStart;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), heroYOnBossRoomStart2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, heroYOnBossRoomStart2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var fightAmazonIndex2: Int = this.fightAmazonIndex;
        if (fightAmazonIndex2 >= 0 && fightAmazonIndex2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out10.b);
            var pos7: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos7 + 1;
            b7[pos7] = fightAmazonIndex2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out11.b);
            var pos8: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos8 + 1;
            b8[pos8] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), fightAmazonIndex2);
            @:privateAccess out12.pos += 4;
        }
        var restCycle2: Int = this.restCycle;
        if (restCycle2 >= 0 && restCycle2 < 128) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out13.b);
            var pos9: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos9 + 1;
            b9[pos9] = restCycle2;
        } else {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out14.b);
            var pos10: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos10 + 1;
            b10[pos10] = 128;
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                (@:privateAccess out15.__expand(0));
            }
            (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), restCycle2);
            @:privateAccess out15.pos += 4;
        }
        var chasePhase2: Int = this.chasePhase;
        if (chasePhase2 >= 0 && chasePhase2 < 128) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out16.b);
            var pos11: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos11 + 1;
            b11[pos11] = chasePhase2;
        } else {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out17.b);
            var pos12: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos12 + 1;
            b12[pos12] = 128;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), chasePhase2);
            @:privateAccess out18.pos += 4;
        }
        var var235: Int = (this.playerQuitedLastBossFight ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b13: hl.Bytes = (@:privateAccess out19.b);
        var pos13: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos13 + 1;
        b13[pos13] = var235;
        __ctx.addKnownRef(this.fireStopDuringBossSpot);
        var gameTimeAtStartS2: Float = this.gameTimeAtStartS;
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
            (@:privateAccess out20.__expand(0));
        }
        if ((@:privateAccess out20.pos) & 3 == 0) {
            (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), gameTimeAtStartS2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, gameTimeAtStartS2);
            ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out20.pos += 4;
        var var273: Int = (this.sanicAchievementChecked ? 1 : 0);
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
            (@:privateAccess out21.__expand(0));
        }
        var b14: hl.Bytes = (@:privateAccess out21.b);
        var pos14: Int = (@:privateAccess out21.pos);
        @:privateAccess out21.pos = pos14 + 1;
        b14[pos14] = var273;
        var var283: Int = (this.shouldDropSanicBlueprint ? 1 : 0);
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
            (@:privateAccess out22.__expand(0));
        }
        var b15: hl.Bytes = (@:privateAccess out22.b);
        var pos15: Int = (@:privateAccess out22.pos);
        @:privateAccess out22.pos = pos15 + 1;
        b15[pos15] = var283;
        var var293: Int = (this.openedDoors ? 1 : 0);
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
            (@:privateAccess out23.__expand(0));
        }
        var b16: hl.Bytes = (@:privateAccess out23.b);
        var pos16: Int = (@:privateAccess out23.pos);
        @:privateAccess out23.pos = pos16 + 1;
        b16[pos16] = var293;
        var var303: Int = (this.smogGradientInBossFightMode ? 1 : 0);
        var out24: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
            (@:privateAccess out24.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out24.b);
        var pos17: Int = (@:privateAccess out24.pos);
        @:privateAccess out24.pos = pos17 + 1;
        b17[pos17] = var303;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("amazonSurvival");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.AmazonSurvival"));
        schema.fieldsNames.push("amazonTactic");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.AmazonTactic"));
        schema.fieldsNames.push("amazonBrutal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.AmazonBrutal"));
        schema.fieldsNames.push("fireScroll");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fireInitDone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("chaseStarted");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fireStarted");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fireTargetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("currentFireSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("noChase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("heroYOnBossRoomStart");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("fightAmazonIndex");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("restCycle");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chasePhase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("playerQuitedLastBossFight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fireStopDuringBossSpot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("gameTimeAtStartS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sanicAchievementChecked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shouldDropSanicBlueprint");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("openedDoors");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("smogGradientInBossFightMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.AmazonManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.fireScroll = false;
        this.fireInitDone = false;
        this.activeAmazon = ([] : Array<{ var amazon: en.mob.AmazonBase; var name: String; }>);
        this.fireHitUpOffset = -3.0;
        this.fireHitDownOffset = 2.0;
        this.fireHitMinDamageDist = -3.0;
        this.fireHitMaxDamageDist = 0.0;
        this.chaseStarted = false;
        this.fireStarted = false;
        this.fireTargetY = -1.0;
        this.currentFireSpeed = 0.0;
        this.noChase = false;
        this.heroTriggeredBossRoom = false;
        this.heroYOnBossRoomStart = 0.0;
        this.offsetMinCameraY = 100;
        this.phase = 0;
        this.inFightAmazon = 0;
        this.fightAmazonIndex = 0;
        this.restCycle = 0;
        this.timeInBossRoom = [5.0, 4.5, 3.5, 3.0];
        this.factorBossdeactivated = [0.05, 0.2, 0.35, 0.4];
        this.bossRestCycleCount = [6, 9, 11, 14];
        this.timeBossRest = [2.5, 2.0, 1.5, 1.5];
        this.phaseLifeRatio = [1.0, 0.65, 0.35];
        this.timeInAscension = 2.75;
        this.factorBossdeactivatedAsc = 0.35;
        this.chasePhase = 0;
        this.chaseFleeSpot1 = null;
        this.chaseFleeSpot2 = null;
        this.chaseFleeSpot3 = null;
        this.canPlaceFire = false;
        this.fireMinX = 99999;
        this.fireMaxX = 0;
        this.fireFatalFallOffsetCase = 0;
        this.fireStopBeforeBossSpot1 = null;
        this.fireStopBeforeBossSpot2 = null;
        this.fireStopBeforeBossSpot3 = null;
        this.fireStopBeforeBossOffsetCase = 6;
        this.playerQuitedLastBossFight = true;
        this.fireStopDuringBossSpot = null;
        this.gameTimeAtStartS = 0.0;
        this.sanicAchievementChecked = false;
        this.shouldDropSanicBlueprint = false;
        this.canTrackHeroOutOfBossRoom = false;
        this.openedDoors = false;
        this.smogGradientInBossFightMode = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.amazonSurvival = (cast __ctx.getRef(en.mob.AmazonSurvival, en.mob.AmazonSurvival.__clid) : en.mob.AmazonSurvival);
        this.amazonTactic = (cast __ctx.getRef(en.mob.AmazonTactic, en.mob.AmazonTactic.__clid) : en.mob.AmazonTactic);
        this.amazonBrutal = (cast __ctx.getRef(en.mob.AmazonBrutal, en.mob.AmazonBrutal.__clid) : en.mob.AmazonBrutal);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.fireScroll = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.fireInitDone = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.chaseStarted = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.fireStarted = input5.get(inPos5) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.fireTargetY = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.currentFireSpeed = float2;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.noChase = input6.get(inPos6) != 0;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.heroYOnBossRoomStart = float3;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var80: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var82: Int = input7.get(inPos7);
        if (var82 == 128) {
            var82 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.fightAmazonIndex = var82;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var91: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var93: Int = input8.get(inPos8);
        if (var93 == 128) {
            var93 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.restCycle = var93;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var102: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var104: Int = input9.get(inPos9);
        if (var104 == 128) {
            var104 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chasePhase = var104;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        __ctx.inPos = inPos10 + 1;
        this.playerQuitedLastBossFight = input10.get(inPos10) != 0;
        this.fireStopDuringBossSpot = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.gameTimeAtStartS = float4;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        __ctx.inPos = inPos11 + 1;
        this.sanicAchievementChecked = input11.get(inPos11) != 0;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        __ctx.inPos = inPos12 + 1;
        this.shouldDropSanicBlueprint = input12.get(inPos12) != 0;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        __ctx.inPos = inPos13 + 1;
        this.openedDoors = input13.get(inPos13) != 0;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        __ctx.inPos = inPos14 + 1;
        this.smogGradientInBossFightMode = input14.get(inPos14) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.AmazonManager.__eclids;
    }

    public dynamic function onBossFightRoomLeft(): Void {
    }

    public dynamic function onBossFightCinematicStarted(): Void {
    }

    public static function __anon_18400(f: __ClosureCtx_7437): Void {
        (switch (f) { case __ClosureCtx_7437.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_7437.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_7437.Ctx(_, _, __param): __param; }));
    }
}
