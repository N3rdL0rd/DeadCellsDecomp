// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.RandDeck;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_14867 {
    Ctx(arg0: GameCinematic, arg1: en.mob.boss.GardenerBoss);
}

class GardenerBoss extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var actionDeck1: RandDeck;
    public static var actionDeck2: RandDeck;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.GardenerBoss);
    public static var __eclids: Array<Int> = [65130, 44161, 32068, 38538];

    public var action: en.mob.boss.BossAction;
    public var lastAction: en.mob.boss.BossAction;
    public var phaseName: en.mob.boss.Phase;
    public var phase: Int;
    public var walkPhase: Bool;
    public var isJumping: Bool;
    public var shortRangeMax: Int;
    public var midRangeMin: Int;
    public var midRangeMax: Int;
    public var rangeDash: Int;
    public var longRangeMin: Int;
    public var maxSpeed: Float;
    public var currentNbLoop: Int;
    public var limitDistMushroom: Int;
    public var curActionTimeF: Float;
    public var defaultZoom: Float;
    public var nbBounce: Int;
    public var newAction: en.mob.boss.ActionDeck;
    public var nbPitchFork: Int;
    public var nbShovel: Int;
    public var nbSickle: Int;
    public var nbHoe: Int;
    public var currentPhaseStep: Int;
    public var hoeLoop: Int;
    public var forkLoop: Int;
    public var sicklesLoop: Int;
    public var shovelLoop: Int;
    public var mainRoomCenterX: Int;
    public var mainRoomLeftX: Int;
    public var mainRoomRightX: Int;
    public var roomOffsetX: Int;
    public var roomOffsetY: Int;
    public var roomFloorY: Int;
    public var phaseTimer: Float;
    public var initialTimer: Float;
    public var bossRushModifiers: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; };
    public var isBeaten: Bool;
    public var isBuried: Bool;
    public var plantAMush: Bool;
    public var looped: Bool;
    public var tryToPreventDeathBool: Bool;
    public var leftCarn: Bool;
    public var rightCarn: Bool;
    public var spawnCarn: Bool;
    public var leftLigamentAttacked: Bool;
    public var rightLigamentAttacked: Bool;
    public var upLigamentFromSource: Bool;
    public var duringVineLaunch: Bool;
    public var ligamentSb: HSpriteBatch;
    public var ligamentsLeft1: Array<tool.BrambleLigament>;
    public var ligamentsRight1: Array<tool.BrambleLigament>;
    public var ligamentsLeft2: Array<tool.BrambleLigament>;
    public var ligamentsRight2: Array<tool.BrambleLigament>;
    public var ligamentsLeft3: Array<tool.BrambleLigament>;
    public var ligamentsRight3: Array<tool.BrambleLigament>;
    public var isDashing: Bool;
    public var onCeiling: Bool;
    public var onCeilingPitchFork: Bool;
    public var newStepCreation: Bool;
    public var isNextStepANewPhase: Bool;
    public var currentLifeQuarter: Int;
    public var totalLifeQuarter: Int;
    public var extraOffsetY: Int;
    public var sicklesFloatingAround: Bool;
    public var isLigamentRemoval: Bool;
    public var counter: Int;
    public var currentSpeed: Float;
    public var currentHoeNbHit: Int;
    public var timeLockBetweenPhase: Float;
    public var atkHoe: tool.skill.OldMobSkill;
    public var ligamentTargetPos: Array<Int>;
    public var mushes: Array<en.mob.boss.gardener.Mushroom>;
    public var mushesCx: Array<Int>;
    public var mushesSide: Array<en.mob.boss.gardener.Mushroom>;
    public var mobs: Array<en.Mob>;
    public var sicklesAr: Array<en.mob.boss.gardener.Sickle>;
    public var seeds: Array<en.mob.boss.gardener.GardenerSeed>;
    public var butterflyColors: Array<Int>;
    public var roomLeftPointX: Int;
    public var roomRightPointX: Int;
    public var roomTopPointY: Int;
    public var tw_roomLeftPointX: Int;
    public var tw_roomRightPointX: Int;
    public var tw_roomTopLeftPointY: Int;
    public var tw_roomTopRightPointY: Int;
    public var waterColorLight: Int;
    public var waterPoisonColorLight: Int;
    public var isHittable: Bool;
    public var isWateringIntroAnim: Bool;
    public var isAngryIntroAnim: Bool;
    public var tmp: SpriteLib;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var var18: User;
        var var20: Null<Int>;
        var var83: User;
        this.tmp = Assets.lib.get("atlas/mushroom.atlas");
        this.isAngryIntroAnim = false;
        this.isWateringIntroAnim = false;
        this.isHittable = true;
        this.butterflyColors = new Array<Int>();
        this.seeds = new Array();
        this.sicklesAr = new Array();
        this.mobs = new Array();
        this.mushesSide = new Array();
        this.mushesCx = new Array<Int>();
        this.mushes = new Array();
        this.ligamentTargetPos = new Array<Int>();
        this.currentHoeNbHit = 0;
        this.currentSpeed = 1.0;
        this.counter = 0;
        this.isLigamentRemoval = false;
        this.sicklesFloatingAround = false;
        this.extraOffsetY = 100;
        this.totalLifeQuarter = 4;
        this.currentLifeQuarter = 4;
        this.isNextStepANewPhase = false;
        this.newStepCreation = false;
        this.onCeilingPitchFork = false;
        this.onCeiling = false;
        this.isDashing = false;
        this.duringVineLaunch = false;
        this.upLigamentFromSource = false;
        this.rightLigamentAttacked = false;
        this.leftLigamentAttacked = false;
        this.spawnCarn = false;
        this.rightCarn = false;
        this.leftCarn = false;
        this.plantAMush = true;
        this.isBuried = false;
        this.isBeaten = false;
        this.nbHoe = 0;
        this.nbSickle = 0;
        this.nbShovel = 0;
        this.nbPitchFork = 0;
        this.nbBounce = 0;
        this.curActionTimeF = 0.0;
        this.limitDistMushroom = 3;
        this.currentNbLoop = 3;
        this.maxSpeed = 1.8;
        this.longRangeMin = 16;
        this.rangeDash = 7;
        this.midRangeMax = 4;
        this.midRangeMin = 0;
        this.shortRangeMax = 4;
        this.isJumping = false;
        this.walkPhase = false;
        super(lvl, x, y, "GardenerBoss", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 26.400000000000002;
        this.multGlobalCD = 2.0;
        if (this._level == null) {
            var18 = null;
        } else {
            var18 = this._level.game.user;
        }
        var story2: tool.StoryManager = var18.story;
        if (story2.counters.exists("metGardener")) {
            var20 = story2.counters.get("metGardener");
        } else {
            var20 = 0;
        }
        if (var20 != 1) {
            if (this._level == null) {
                var83 = null;
            } else {
                var83 = this._level.game.user;
            }
            var83.story.counters.set("metGardener", 1);
        }
        this.isWateringIntroAnim = true;
        this.bossRushModifiers = { enabled: false, sicklesOnEveryAttack: false, spawnPitcher: false, moreSeeds: 0, spawnSpiker: false };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.GardenerBoss {
        var e: en.mob.boss.GardenerBoss = new en.mob.boss.GardenerBoss(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public function set_isHittable(v: Bool): Bool {
        this.isHittable = v;
        super.set_targetable(v);
        return v;
    }

    public override function init(): Void {
        var var74: Int;
        var var13: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var83: Int;
        var var88: Int;
        var var90: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var102: Int;
        super.init();
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
        super.setAffectResist(9, 0.7);
        super.setAffectResist(114, 0.8);
        super.setAffectResist(119, 0.4);
        super.setAffectResist(92, 0.4);
        super.setAffectResist(15, 0.75);
        super.setAffectResist(23, 0.75);
        super.setAffectResist(46, 0.75);
        super.setAffectResist(133, 0.75);
        super.setAffectResist(93, 0.75);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(63, 99999.0);
        this.looped = false;
        this.currentPhaseStep = 1;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56619) : Array<en.ltrap.UnstablePF>)) {
            if (e._level == null) {
                var74 = -1;
            } else {
                if (e._level == null) {
                    var13 = null;
                } else {
                    var13 = e._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                if (eCx >= 0 && eCx < var13.wid && eCy >= 0 && eCy < var13.hei) {
                    var83 = var13.cellToRoom[eCx + eCy * var13.wid];
                } else {
                    var83 = -1;
                }
                var74 = var83;
            }
            if (this._level == null) {
                var88 = -1;
            } else {
                if (this._level == null) {
                    var90 = null;
                } else {
                    var90 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                if (cx2 >= 0 && cx2 < var90.wid && cy2 >= 0 && cy2 < var90.hei) {
                    var102 = var90.cellToRoom[cx2 + cy2 * var90.wid];
                } else {
                    var102 = -1;
                }
                var88 = var102;
            }
            if (var74 == var88) {
                e.beforeOpenS = 0.55;
                e.openedDurationS = 7.0;
            }
        }
        this.tryToPreventDeathBool = false;
        this.action = this.lastAction = en.mob.boss.BossAction.Idle;
        this.mushes = ([] : Array<en.mob.boss.gardener.Mushroom>);
        this.mushesSide = ([] : Array<en.mob.boss.gardener.Mushroom>);
        this.lootDropDelay = 1.0;
        this.bossLevel = 1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.waterPoisonColorLight = cast(this._infos.flesh2, Int);
        this.waterColorLight = 7121892;
        this.initialTimer = 20.0;
        this.defaultZoom = 0.92;
        this.phaseTimer = this.initialTimer * 30.0;
        this.offsetCamY = -144;
        this.allowHitOverlapAnims = false;
        if (en.mob.boss.GardenerBoss.actionDeck1 == null) {
            en.mob.boss.GardenerBoss.actionDeck1 = new RandDeck(null);
            en.mob.boss.GardenerBoss.actionDeck1.push(en.mob.boss.ActionDeck.PitchFork);
            en.mob.boss.GardenerBoss.actionDeck1.push(en.mob.boss.ActionDeck.Shovel);
            en.mob.boss.GardenerBoss.actionDeck1.shuffle();
        }
        if (en.mob.boss.GardenerBoss.actionDeck2 == null) {
            en.mob.boss.GardenerBoss.actionDeck2 = new RandDeck(null);
            en.mob.boss.GardenerBoss.actionDeck2.push(en.mob.boss.ActionDeck.PitchFork);
            en.mob.boss.GardenerBoss.actionDeck2.push(en.mob.boss.ActionDeck.Shovel);
            en.mob.boss.GardenerBoss.actionDeck2.push(en.mob.boss.ActionDeck.WateringCan);
            en.mob.boss.GardenerBoss.actionDeck2.shuffle();
        }
        this.initRoomInfos();
        this.defeatAchievement = EAchievement.FIGHT_BEAT_GARDENER;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_GARDENER_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public function initRoomInfos(): Void {
        var battleZone: Marker = this.bossRoom.getMarker("CustomSpot", "battleZone");
        this.mainRoomCenterX = Std.int(battleZone.width / 2.0);
        this.roomOffsetX = this.bossRoom.x + battleZone.cx;
        this.roomOffsetY = this.bossRoom.y + battleZone.cy;
        this.roomFloorY = this.bossRoom.y + battleZone.cy + battleZone.height - 1;
        this.mainRoomLeftX = Std.int(this.roomOffsetX);
        this.mainRoomRightX = Std.int(this.roomOffsetX + battleZone.width);
    }

    public override function initGfx(): Void {
        var var209: Float;
        var var257: Float;
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Gardener.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Gardener0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("Gardener", "default", null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, function(): Bool {
        var var3: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var52: LevelMap;
        var var54: Int;
        var var55: Int;
        if (!this.isBuried) {
            if (this._level != null) {
                if (this._level == null) {
                    var3 = null;
                } else {
                    var3 = this._level.map;
                }
                if (var3 != null) {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var28 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var8 = null;
                        } else {
                            var8 = this._level.map;
                        }
                        groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (arg0Yr >= groundYr && this.dy == 0.0) {
                            var18 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var52 = null;
                                } else {
                                    var52 = this._level.map;
                                }
                                var54 = this.cx;
                                var55 = this.cy;
                                var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var52 = null;
                            } else {
                                var52 = this._level.map;
                            }
                            var54 = this.cx;
                            var55 = this.cy;
                            var18 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return var18 && this.action != en.mob.boss.BossAction.Shovel;
    }, true, null);
        this.spr.get_anim().registerStateAnim("run", 12, null, function(): Bool {
        var var4: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var27: Int;
        var arg0Yr: Float;
        var var10: LevelMap;
        var var50: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var61: Int;
        if (this.action == en.mob.boss.BossAction.Run) {
            if (this._level != null) {
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                if (var4 != null) {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var27 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[arg0Cx + var27 * var25.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        if (arg0Yr >= var10.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var50 = null;
                        } else {
                            var50 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < var50.wid && arg0Cy >= 0 && arg0Cy < var50.hei) {
                        var61 = var50.collisions[arg0Cx2 + arg0Cy * var50.wid];
                    } else {
                        return false;
                    }
                    return var61 & 512 != 0;
                }
            }
            return false;
        }
        return false;
    }, true, null);
        var anim: AnimManager = this.spr.get_anim();
        var var28: Array<String> = ["idle"];
        var var78_src = ["standUp"];
        for (var78 in var78_src) {
            for (var81 in var28) {
                anim.registerTransition(var78, var81, "standUpIdle", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var var102: Array<String> = ["walk"];
        var var106_src = ["standUp"];
        for (var106 in var106_src) {
            for (var112 in var102) {
                anim2.registerTransition(var106, var112, "standUpWalk", 1.0, false, null);
            }
        }
        this.butterflyColors = [16686643, 13901342, 1993428, 13291839, 15430786, 11756999];
        var killedByThisMobNb: Int = pr.Game.ME.user.userStats.getKilledMobCount("GardenerBoss");
        if (this._level.game.isBossRush()) {
            var isMaxBC: Bool = pr.Game.ME.user.br_numActivated() < 5;
            this.phase = (isMaxBC ? 1 : 2);
            this.looped = !isMaxBC;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.timeLockBetweenPhase = cast(this._infos.props.lockAiPhase, Float) * (isMaxBC ? 1.0 : 0.5);
        } else {
            if (pr.Game.ME.user.br_numActivated() >= 3 && killedByThisMobNb < 2) {
                this.phase = 1;
                this.looped = true;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                this.timeLockBetweenPhase = cast(this._infos.props.lockAiPhase, Float) * 0.75;
            } else {
                if (pr.Game.ME.user.br_numActivated() >= 3 && killedByThisMobNb >= 2) {
                    this.phase = 2;
                    this.looped = true;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.timeLockBetweenPhase = cast(this._infos.props.lockAiPhase, Float) * 0.25;
                    var209 = this.maxLife * 0.75;
                    this.maxLife = Std.int(var209);
                    this.life = this.maxLife;
                } else {
                    if (pr.Game.ME.user.br_numActivated() >= 1 && killedByThisMobNb < 3) {
                        this.phase = 1;
                        this.looped = true;
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        this.timeLockBetweenPhase = cast(this._infos.props.lockAiPhase, Float) * 0.8;
                    } else {
                        if (pr.Game.ME.user.br_numActivated() >= 1 && killedByThisMobNb >= 3) {
                            this.phase = 2;
                            this.looped = true;
                            if (this._infos == null) {
                                this._infos = Data.mob.byId.get(this.type);
                            }
                            this.timeLockBetweenPhase = cast(this._infos.props.lockAiPhase, Float) * 0.5;
                            var257 = this.maxLife * 0.75;
                            this.maxLife = Std.int(var257);
                            this.life = this.maxLife;
                        } else {
                            this.phase = 1;
                            this.looped = false;
                            if (this._infos == null) {
                                this._infos = Data.mob.byId.get(this.type);
                            }
                            this.timeLockBetweenPhase = cast(this._infos.props.lockAiPhase, Float);
                        }
                    }
                }
            }
        }
        this.currentPhaseStep = 1;
        var phase2: Int = this.phase;
        switch (phase2) {
            case 1:
                this.phaseName = en.mob.boss.Phase.HoeFork;
            case 2:
                this.phaseName = en.mob.boss.Phase.HoeForkSickles;
            case 3:
                this.phaseName = en.mob.boss.Phase.HoeForkSicklesShovel;
            case 4:
                this.phaseName = en.mob.boss.Phase.HoeForkSicklesShovelPlant;
            default:
                throw "There is no phase " + this.phase + " during Gardener Fight";
        }
        if (this.isWateringIntroAnim) {
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("introWatering", null, null).loop(null);
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
        }
    }

    public function nextStep(dynamicLockTiming: Null<Bool> = true): Void {
        this.currentPhaseStep++;
        if (cast(dynamicLockTiming, Bool)) {
            this.lockAiS(this.timeLockBetweenPhase / this.currentSpeed);
        } else {
            this.lockAiS(this.timeLockBetweenPhase);
        }
        this.nbShovel = 0;
        this.nbSickle = 0;
        this.nbHoe = 0;
        this.nbPitchFork = 0;
        this.newStepCreation = true;
        if (this.isNextStepANewPhase) {
            this.phase++;
            this.isNextStepANewPhase = false;
            this.currentPhaseStep = 1;
            if (this.phase > 4) {
                this.phase = 3;
                this.looped = true;
            }
            var phase2: Int = this.phase;
            switch (phase2) {
                case 1:
                    this.phaseName = en.mob.boss.Phase.HoeFork;
                case 2:
                    this.phaseName = en.mob.boss.Phase.HoeForkSickles;
                case 3:
                    this.phaseName = en.mob.boss.Phase.HoeForkSicklesShovel;
                case 4:
                    this.phaseName = en.mob.boss.Phase.HoeForkSicklesShovelPlant;
                default:
                    throw "There is no phase " + this.phase + " during Gardener Fight";
            }
            return;
        }
        if (this.action == en.mob.boss.BossAction.Hoe) {
            this.spr.get_anim().play("idle", null, null).loop(null);
        }
        if (this.currentPhaseStep > 4) {
            this.currentPhaseStep = 1;
            if (this.phase > 4) {
                this.phase = 3;
                this.looped = true;
            }
            var phase3: Int = this.phase;
            switch (phase3) {
                case 1:
                    this.phaseName = en.mob.boss.Phase.HoeFork;
                case 2:
                    this.phaseName = en.mob.boss.Phase.HoeForkSickles;
                case 3:
                    this.phaseName = en.mob.boss.Phase.HoeForkSicklesShovel;
                case 4:
                    this.phaseName = en.mob.boss.Phase.HoeForkSicklesShovelPlant;
                default:
                    throw "There is no phase " + this.phase + " during Gardener Fight";
            }
        }
    }

    public override function initSkills(): Void {
        this.initRoomInfos();
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("hoe");
        this.atkHoe = super.createOldMobSkill(inf);
        this.atkHoe.addFrontCircle(inf.radius, false, 0.5);
        this.atkHoe.dynOnChargeStart = () -> {
        this.action = en.mob.boss.BossAction.Hoe;
        var atkHoe2: tool.skill.OldMobSkill = this.atkHoe;
        var secToFrames2: Float = atkHoe2.secToFrames(this.getOldSkillInfos("hoe").coolDown);
        atkHoe2.coolDownF = secToFrames2;
        atkHoe2.onSetCooldown(secToFrames2);
        this.atkHoe.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        return;
    };
        this.atkHoe.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        this.bump(4.5 * this.dir, 0.0, null);
        return;
    };
        this.atkHoe.dynOnExecute = function(_arg: Float) {
        var arg0Cd: tool.Cooldown;
        var var46: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.spawnCarn) {
            this.initMushroomSide();
        } else {
            if (this.plantAMush) {
                this.initMushroom(this.cx + 3 * this.dir);
            } else {
                if (!this.plantAMush) {
                    this.corruptOrExplodeMushroom(3);
                    this.currentHoeNbHit--;
                    if (this.currentHoeNbHit == 0) {
                        this.nbHoe++;
                    }
                    arg0Cd = this.cd;
                    var46 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = arg0Cd.fastCheck.get(1979711488);
                    if (get2 == null || var46 >= get2.frames || !false) {
                        if (var46 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                arg0Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                arg0Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var46;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1979711488, var46);
                                arg0Cd.fastCheck.set(1979711488, cdInst);
                                arg0Cd.cdList.push(cdInst);
                            }
                        }
                    }
                }
            }
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_hoe_release.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.stoneExplosion((this.cx + 3 * this.dir) * 24, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
    };
        this.atkHoe.dynOnChargeComplete = function() {
        var p: HParticle = this._level.fx.playEnmAnim("fxGardenerAtkHoe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.currentSpeed * this.atkHoe.getCastSpeed(), true, 0.7);
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.atkHoe.dynOnTouchEntity = (this_) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var46: Float;
        var var22: Float;
        var var56: Float;
        var var68: Float;
        var var81: Float;
        var var99: Float;
        var var115: Float;
        var var123: Float;
        var power2: Dynamic = inf.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var46 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var56 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var56;
                                    var22 = 0.9 + ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var68 = var46 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var81 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0)));
                                } else {
                                    var81 = var68;
                                }
                                var8 = var81;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var99 = var18[0];
                                    var8 = var99 + Math.random() * (var18[1] - var99);
                                } else {
                                    var115 = var18[0];
                                    var123 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var123;
                                    var8 = var115 + ((Std.int(var123) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var115);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, var8, null, this_);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("pitchForkAtk");
        var atkPitchFork: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atkPitchFork.addBelowRect(2.0, 8.0, 0.5, null, false);
        atkPitchFork.dynOnChargeStart = () -> {
        atkPitchFork.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float) * this.currentSpeed;
        }
        this._level.fx.lineFork((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        return;
    };
        atkPitchFork.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.spr.get_anim().play(inf1.execAnim, null, null).stopOnLastFrame();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        this.onCeilingPitchFork = false;
        var var59: Float = this.cx + this.xr;
        var var68: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
        var var73: Float = this.cx + 0.5;
        var var79: Float = this.roomFloorY - 1 + 0.5;
        var distY: Float = Math.sqrt((var59 - var73) * (var59 - var73) + (var68 - var79) * (var68 - var79));
        var min2: Float = Math.min(8.0, distY * 1.35);
        this.bump(0.0, min2, null);
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1981808640);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var var109: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1981808640);
        if (get3 == null || var109 >= get3.frames || !false) {
            if (var109 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var109;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1981808640, var109);
                    cd3.fastCheck.set(1981808640, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1983905792);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        var cd5: tool.Cooldown = this.cd;
        var var154: Float = Math.ffloor(0.8 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(1983905792);
        if (get5 == null || var154 >= get5.frames || !false) {
            if (var154 <= 0.0 && get5 != null) {
                if (get5 != null) {
                    cd5.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd5.fastCheck.remove(get5.k);
                }
            } else {
                if (get5 != null) {
                    get5.frames = var154;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1983905792, var154);
                    cd5.fastCheck.set(1983905792, cdInst2);
                    cd5.cdList.push(cdInst2);
                }
            }
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_pitchfork.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkPitchFork.dynOnChargeComplete = () -> {
        atkPitchFork.playReleaseSfx(null, null, false, 0.0, null);
        var fx2: Fx = this._level.fx;
        var var29: Float = (this.cx + this.xr) * 24.0 + 12.0 * this.dir;
        var var34: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var var38: Null<Float> = 1.0;
        var var16: Float = this.currentSpeed;
        var16 *= atkPitchFork.getCastSpeed();
        var p: HParticle = fx2.playEnmAnim("fxGardenerAtkFork", var29, var34 * 24.0, dir2, var38, var16, true, 0.7);
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        atkPitchFork.dynOnTouchEntity = (inf) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var46: Float;
        var var22: Float;
        var var56: Float;
        var var68: Float;
        var var81: Float;
        var var99: Float;
        var var115: Float;
        var var123: Float;
        var power2: Dynamic = inf1.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var46 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var56 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var56;
                                    var22 = 0.9 + ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var68 = var46 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var81 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0)));
                                } else {
                                    var81 = var68;
                                }
                                var8 = var81;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var99 = var18[0];
                                    var8 = var99 + Math.random() * (var18[1] - var99);
                                } else {
                                    var115 = var18[0];
                                    var123 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var123;
                                    var8 = var115 + ((Std.int(var123) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var115);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var8, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sickleAtkA");
        var atkSickle: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atkSickle.addFrontRect(3.0, 2.0, cast 0, cast 0, true);
        atkSickle.dynOnChargeStart = () -> {
        atkSickle.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_sickleAtk.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkSickle.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf2.execAnim, null, null);
        this.spr.get_anim().stopOnLastFrame();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        this.sickleThrow(false);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_weapon_sickles.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkSickle.dynOnChargeComplete = () -> atkSickle.playReleaseSfx(null, null, false, 0.0, null);
        atkSickle.dynOnTouchEntity = (inf) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var46: Float;
        var var22: Float;
        var var56: Float;
        var var68: Float;
        var var81: Float;
        var var99: Float;
        var var115: Float;
        var var123: Float;
        var power2: Dynamic = inf2.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var46 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var56 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var56;
                                    var22 = 0.9 + ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var68 = var46 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var81 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0)));
                                } else {
                                    var81 = var68;
                                }
                                var8 = var81;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var99 = var18[0];
                                    var8 = var99 + Math.random() * (var18[1] - var99);
                                } else {
                                    var115 = var18[0];
                                    var123 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var123;
                                    var8 = var115 + ((Std.int(var123) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var115);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, var8, null, inf);
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sickleAtkB");
        var atkSickle1: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atkSickle1.addFrontRect(3.0, 2.0, cast 0, cast 0, true);
        atkSickle1.dynOnChargeStart = () -> {
        atkSickle1.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_sickleAtk.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkSickle1.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf3.execAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        this.sickleThrow(true);
        this.spr.get_anim().onEnd(this.endAirSickle);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_weapon_sickles.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkSickle1.dynOnChargeComplete = () -> atkSickle1.playReleaseSfx(null, null, false, 0.0, null);
        atkSickle1.dynOnTouchEntity = (inf) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var46: Float;
        var var22: Float;
        var var56: Float;
        var var68: Float;
        var var81: Float;
        var var99: Float;
        var var115: Float;
        var var123: Float;
        var power2: Dynamic = inf3.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var46 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var56 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var56;
                                    var22 = 0.9 + ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var68 = var46 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var81 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0)));
                                } else {
                                    var81 = var68;
                                }
                                var8 = var81;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var99 = var18[0];
                                    var8 = var99 + Math.random() * (var18[1] - var99);
                                } else {
                                    var115 = var18[0];
                                    var123 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var123;
                                    var8 = var115 + ((Std.int(var123) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var115);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, var8, null, inf);
        return;
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shovel");
        var atkShovel: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atkShovel.addFrontRect(7.0, 2.0, cast 0, cast 0, false);
        atkShovel.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        this.setAffectResist(15, 1.0);
        this.setAffectResist(23, 1.0);
        this.setAffectResist(46, 1.0);
        this.setAffectResist(133, 1.0);
        this.setAffectResist(93, 1.0);
        this.setAffectResist(9, 1.0);
        var cd2: tool.Cooldown = this.cd;
        var var63: Float = Math.ffloor(inf4.charge * 2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1977614336);
        if (get2 == null || var63 >= get2.frames || !false) {
            if (var63 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var63;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1977614336, var63);
                    cd2.fastCheck.set(1977614336, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atkShovel.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_shovelAtk.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkShovel.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        this.setAffectResist(15, 0.75);
        this.setAffectResist(23, 0.75);
        this.setAffectResist(46, 0.75);
        this.setAffectResist(133, 0.75);
        this.setAffectResist(93, 0.75);
        this.setAffectResist(9, 0.75);
        this.spr.get_anim().play(inf4.execAnim, null, null);
        this._level.fx.gardenerFrontShovelCharge(this, 67.19999999999999, 16767232, 14104348);
        this.action = en.mob.boss.BossAction.ShovelAtk;
        var cd2: tool.Cooldown = this.cd;
        var var55: Float = Math.ffloor(inf4.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1992294400);
        if (get2 == null || var55 >= get2.frames || !false) {
            if (var55 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var55;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1992294400, var55);
                    cd2.fastCheck.set(1992294400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atkShovel.dynOnChargeComplete = () -> {
        atkShovel.playReleaseSfx(null, null, false, 0.0, null);
        var fx2: Fx = this._level.fx;
        var var22: Float = this.cx + this.xr;
        var var29: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var var33: Null<Float> = 1.0;
        var var16: Float = this.currentSpeed;
        var16 *= atkShovel.getCastSpeed();
        var p: HParticle = fx2.playEnmAnim("fxGardenerAtkShovel", var22 * 24.0, var29 * 24.0, dir2, var33, var16, true, 0.7);
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        atkShovel.dynOnTouchEntity = (inf) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var56: Float;
        var var22: Float;
        var var66: Float;
        var var78: Float;
        var var91: Float;
        var var109: Float;
        var var125: Float;
        var var133: Float;
        var power2: Dynamic = inf4.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var56 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var66 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var66;
                                    var22 = 0.9 + ((Std.int(var66) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var78 = var56 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var91 = Std.int((var78 > 0.0 ? var78 + 0.5 : (var78 < 0.0 ? var78 - 0.5 : 0.0)));
                                } else {
                                    var91 = var78;
                                }
                                var8 = var91;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var109 = var18[0];
                                    var8 = var109 + Math.random() * (var18[1] - var109);
                                } else {
                                    var125 = var18[0];
                                    var133 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var133;
                                    var8 = var125 + ((Std.int(var133) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var125);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, var8, null, inf);
        if (a.isSuccess() && Std.is(inf, en.Hero)) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_shovel_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        return;
    };
        atkShovel.dynOnInterrupt = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        this.setAffectResist(15, 0.75);
        this.setAffectResist(23, 0.75);
        this.setAffectResist(46, 0.75);
        this.setAffectResist(133, 0.75);
        this.setAffectResist(93, 0.75);
        this.setAffectResist(9, 0.75);
        this.action = en.mob.boss.BossAction.ShovelAtk;
        var cd2: tool.Cooldown = this.cd;
        var var41: Float = Math.ffloor(inf4.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1992294400);
        if (get2 == null || var41 >= get2.frames || !false) {
            if (var41 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var41;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1992294400, var41);
                    cd2.fastCheck.set(1992294400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shovelUp");
        var atkShovelUp: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        atkShovelUp.addAboveRect(3.0, 6.0, cast 0, null);
        atkShovelUp.dynOnChargeStart = () -> this.spr.get_anim().stopWithStateAnims();
        atkShovelUp.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var41: Float = Math.ffloor(inf5.coolDown / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1994391552);
        if (get2 == null || var41 >= get2.frames || !false) {
            if (var41 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var41;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1994391552, var41);
                    cd2.fastCheck.set(1994391552, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var mushesLength: Int = this.mushes.length;
        if (mushesLength > 0) {
            this.cx = this.mushes[0].cx;
            this.xr = 0.5;
            this.cy = this.mushes[0].cy;
            this.mushes[0].popUp(this._level.game.hero.cx);
            (cast this.mushesCx.splice(this.mushesCx.indexOf(this.mushes[0].cx - 1, null), 1) : Array<Int>);
            (cast this.mushesCx.splice(this.mushesCx.indexOf(this.mushes[0].cx, null), 1) : Array<Int>);
            (cast this.mushesCx.splice(this.mushesCx.indexOf(this.mushes[0].cx + 1, null), 1) : Array<Int>);
            this.mushes.splice(0, 1);
        }
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
        this.spr.get_anim().play(inf5.execAnim, null, null);
        this.spr.get_anim().onEnd(this.shovelUpEnd);
        return;
    };
        atkShovelUp.dynOnChargeComplete = () -> atkShovelUp.playReleaseSfx(null, null, false, 0.0, null);
        atkShovelUp.dynOnTouchEntity = (inf) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var46: Float;
        var var22: Float;
        var var56: Float;
        var var68: Float;
        var var81: Float;
        var var99: Float;
        var var115: Float;
        var var123: Float;
        var power2: Dynamic = inf5.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var46 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var56 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var56;
                                    var22 = 0.9 + ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var68 = var46 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var81 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0)));
                                } else {
                                    var81 = var68;
                                }
                                var8 = var81;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var99 = var18[0];
                                    var8 = var99 + Math.random() * (var18[1] - var99);
                                } else {
                                    var115 = var18[0];
                                    var123 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var123;
                                    var8 = var115 + ((Std.int(var123) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var115);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, var8, null, inf);
        return;
    };
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("vineAtk");
        var atkVine: tool.skill.OldMobSkill = super.createOldMobSkill(inf6);
        atkVine.dynOnChargeStart = () -> this.spr.get_anim().play(inf6.chargeAnim, null, null).loop(null);
        atkVine.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.spr.get_anim().play(inf6.execAnim, null, null);
        this.gravity = 0.0;
        this.hasGravity = false;
        this.bump(0.0, -0.5, true);
        this.action = en.mob.boss.BossAction.Vine;
        this.duringVineLaunch = true;
        this.onCeiling = true;
        var cd2: tool.Cooldown = this.cd;
        var var53: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1996488704);
        if (get2 == null || var53 >= get2.frames || !false) {
            if (var53 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var53;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1996488704, var53);
                    cd2.fastCheck.set(1996488704, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var81: Float = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1998585856);
        if (get3 == null || var81 >= get3.frames || !false) {
            if (var81 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var81;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1998585856, var81);
                    cd3.fastCheck.set(1998585856, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.spr.get_anim().onEnd(this.vineEnd);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_ligaments.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkVine.dynOnChargeComplete = () -> {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var infPower: Dynamic;
        var var16: Float;
        var typeof2: Type.ValueType;
        var var37: String;
        var var26: Array<Float>;
        var var67: Float;
        var var30: Float;
        var var77: Float;
        var var89: Float;
        var var102: Float;
        var var120: Float;
        var var136: Float;
        var var144: Float;
        var atk: tool.atk.AttackData;
        var sickle: en.mob.boss.gardener.Sickle;
        var sickleCd: tool.Cooldown;
        var var188: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var sickleCd2: tool.Cooldown;
        var var223: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        atkVine.playReleaseSfx(null, null, false, 0.0, null);
        var bossRushModifiers2: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
            if (bossRushModifiers3.sicklesOnEveryAttack) {
                inf = this.getOldSkillInfos("sickle");
                infPower = inf.power;
                if (infPower == null) {
                    var16 = 0.0;
                } else {
                    typeof2 = Type.typeof(infPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var16 = cast(infPower, Float);
                        case TBool:
                            var16 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var23):
                            if (var23 != hl.types.ArrayBase) {
                                if (var23 != String) {
                                    var16 = 0.0;
                                } else {
                                    if (infPower == null) {
                                        var37 = null;
                                    } else {
                                        var37 = Std.string(infPower);
                                    }
                                    var16 = cast(Std.parseInt("0x" + var37.substr(1, 999)), Int);
                                }
                            } else {
                                var26 = infPower;
                                if (var26.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var67 = var26[0];
                                        if (null == null) {
                                            var30 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var77 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var77;
                                            var30 = 0.9 + ((Std.int(var77) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var89 = var67 * var30;
                                        if (Type.typeof(var26[0]) == Type.ValueType.TInt) {
                                            var102 = Std.int((var89 > 0.0 ? var89 + 0.5 : (var89 < 0.0 ? var89 - 0.5 : 0.0)));
                                        } else {
                                            var102 = var89;
                                        }
                                        var16 = var102;
                                    } else {
                                        var16 = var26[0];
                                    }
                                } else {
                                    if (false) {
                                        var16 = (var26[0] + var26[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var120 = var26[0];
                                            var16 = var120 + Math.random() * (var26[1] - var120);
                                        } else {
                                            var136 = var26[0];
                                            var144 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var144;
                                            var16 = var136 + ((Std.int(var144) & 1073741823) : Int) % 10007 / 10007.0 * (var26[1] - var136);
                                        }
                                    }
                                }
                            }
                        default:
                            var16 = 0.0;
                    }
                }
                atk = tool.atk.AttackUtils.createFromMob(this, var16, null);
                sickle = this.doThrowSickle(atk, Math.PI * 5.0 / 4.0, cast(inf.props.speed, Float));
                sickleCd = sickle.cd;
                var188 = Math.ffloor(0.1 * sickle.cd.baseFps * 1000.0) / 1000.0;
                get2 = sickleCd.fastCheck.get(1971322880);
                if (get2 == null || var188 >= get2.frames || !false) {
                    if (var188 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            sickleCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            sickleCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var188;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1971322880, var188);
                            sickleCd.fastCheck.set(1971322880, cdInst);
                            sickleCd.cdList.push(cdInst);
                        }
                    }
                }
                sickle = this.doThrowSickle(atk, Math.PI * 7.0 / 4.0, cast(inf.props.speed, Float));
                sickleCd2 = sickle.cd;
                var223 = Math.ffloor(0.1 * sickle.cd.baseFps * 1000.0) / 1000.0;
                get3 = sickleCd2.fastCheck.get(1971322880);
                if (get3 == null || var223 >= get3.frames || !false) {
                    if (var223 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            sickleCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            sickleCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var223;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1971322880, var223);
                            sickleCd2.fastCheck.set(1971322880, cdInst2);
                            sickleCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
        }
        return;
    };
        atkVine.dynOnTouchEntity = __anon_29482;
        var inf7: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("wateringCan");
        var atkRoots: tool.skill.OldMobSkill = super.createOldMobSkill(inf7);
        atkRoots.dynOnChargeStart = __anon_29483;
        atkRoots.dynOnAttackAnim = function() {
        var cdInst: tool.Cooldown.CdInst;
        this.gravity = 0.0;
        this.hasGravity = false;
        this.set_isHittable(false);
        var arg0Cd: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(0.5 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1998585856);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1998585856, var24);
                    arg0Cd.fastCheck.set(1998585856, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.action = en.mob.boss.BossAction.Vine;
    };
        atkRoots.dynOnChargeComplete = () -> atkRoots.playReleaseSfx(null, null, false, 0.0, null);
        atkRoots.dynOnTouchEntity = (inf) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var46: Float;
        var var22: Float;
        var var56: Float;
        var var68: Float;
        var var81: Float;
        var var99: Float;
        var var115: Float;
        var var123: Float;
        var power2: Dynamic = inf7.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var46 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var56 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var56;
                                    var22 = 0.9 + ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var68 = var46 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var81 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0)));
                                } else {
                                    var81 = var68;
                                }
                                var8 = var81;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var99 = var18[0];
                                    var8 = var99 + Math.random() * (var18[1] - var99);
                                } else {
                                    var115 = var18[0];
                                    var123 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var123;
                                    var8 = var115 + ((Std.int(var123) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var115);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var8, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf8: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sporeAtk");
        var atkSpore: tool.skill.OldMobSkill = super.createOldMobSkill(inf8);
        atkSpore.dynOnChargeStart = () -> this.spr.get_anim().play(inf8.chargeAnim, null, null).loop(null);
        atkSpore.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        this.spr.get_anim().play(inf8.execAnim, null, null);
        this.action = en.mob.boss.BossAction.Spore;
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2000683008);
        if (get2 == null || var30 >= get2.frames || !false) {
            if (var30 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var30;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2000683008, var30);
                    cd2.fastCheck.set(2000683008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atkSpore.dynOnChargeComplete = () -> {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var infPower: Dynamic;
        var var16: Float;
        var typeof2: Type.ValueType;
        var var37: String;
        var var26: Array<Float>;
        var var67: Float;
        var var30: Float;
        var var77: Float;
        var var89: Float;
        var var102: Float;
        var var120: Float;
        var var136: Float;
        var var144: Float;
        var atk: tool.atk.AttackData;
        var sickle: en.mob.boss.gardener.Sickle;
        var sickleCd: tool.Cooldown;
        var var188: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var sickleCd2: tool.Cooldown;
        var var223: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        atkSpore.playReleaseSfx(null, null, false, 0.0, null);
        var bossRushModifiers2: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
            if (bossRushModifiers3.sicklesOnEveryAttack) {
                inf = this.getOldSkillInfos("sickle");
                infPower = inf.power;
                if (infPower == null) {
                    var16 = 0.0;
                } else {
                    typeof2 = Type.typeof(infPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var16 = cast(infPower, Float);
                        case TBool:
                            var16 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var23):
                            if (var23 != hl.types.ArrayBase) {
                                if (var23 != String) {
                                    var16 = 0.0;
                                } else {
                                    if (infPower == null) {
                                        var37 = null;
                                    } else {
                                        var37 = Std.string(infPower);
                                    }
                                    var16 = cast(Std.parseInt("0x" + var37.substr(1, 999)), Int);
                                }
                            } else {
                                var26 = infPower;
                                if (var26.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var67 = var26[0];
                                        if (null == null) {
                                            var30 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var77 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var77;
                                            var30 = 0.9 + ((Std.int(var77) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var89 = var67 * var30;
                                        if (Type.typeof(var26[0]) == Type.ValueType.TInt) {
                                            var102 = Std.int((var89 > 0.0 ? var89 + 0.5 : (var89 < 0.0 ? var89 - 0.5 : 0.0)));
                                        } else {
                                            var102 = var89;
                                        }
                                        var16 = var102;
                                    } else {
                                        var16 = var26[0];
                                    }
                                } else {
                                    if (false) {
                                        var16 = (var26[0] + var26[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var120 = var26[0];
                                            var16 = var120 + Math.random() * (var26[1] - var120);
                                        } else {
                                            var136 = var26[0];
                                            var144 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var144;
                                            var16 = var136 + ((Std.int(var144) & 1073741823) : Int) % 10007 / 10007.0 * (var26[1] - var136);
                                        }
                                    }
                                }
                            }
                        default:
                            var16 = 0.0;
                    }
                }
                atk = tool.atk.AttackUtils.createFromMob(this, var16, null);
                sickle = this.doThrowSickle(atk, Math.PI * 5.0 / 4.0, cast(inf.props.speed, Float));
                sickleCd = sickle.cd;
                var188 = Math.ffloor(0.1 * sickle.cd.baseFps * 1000.0) / 1000.0;
                get2 = sickleCd.fastCheck.get(1971322880);
                if (get2 == null || var188 >= get2.frames || !false) {
                    if (var188 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            sickleCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            sickleCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var188;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1971322880, var188);
                            sickleCd.fastCheck.set(1971322880, cdInst);
                            sickleCd.cdList.push(cdInst);
                        }
                    }
                }
                sickle = this.doThrowSickle(atk, Math.PI * 7.0 / 4.0, cast(inf.props.speed, Float));
                sickleCd2 = sickle.cd;
                var223 = Math.ffloor(0.1 * sickle.cd.baseFps * 1000.0) / 1000.0;
                get3 = sickleCd2.fastCheck.get(1971322880);
                if (get3 == null || var223 >= get3.frames || !false) {
                    if (var223 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            sickleCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            sickleCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var223;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1971322880, var223);
                            sickleCd2.fastCheck.set(1971322880, cdInst2);
                            sickleCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
        }
        return;
    };
        atkSpore.dynOnTouchEntity = __anon_29490;
        var inf9: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stomp");
        var atkStomp: tool.skill.OldMobSkill = super.createOldMobSkill(inf9);
        atkStomp.addBelowRect(5.0, 3.0, cast 0, null, false);
        atkStomp.dynOnChargeStart = __anon_29491;
        atkStomp.dynOnAttackAnim = __anon_29492;
        atkStomp.dynOnChargeComplete = __anon_29493;
        atkStomp.dynOnTouchEntity = (inf) -> {
        var var8: Float;
        var var30: String;
        var var18: Array<Float>;
        var var46: Float;
        var var22: Float;
        var var56: Float;
        var var68: Float;
        var var81: Float;
        var var99: Float;
        var var115: Float;
        var var123: Float;
        var power2: Dynamic = inf9.power;
        if (power2 == null) {
            var8 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(power2);
            switch (typeof2) {
                case TInt, TFloat:
                    var8 = cast(power2, Float);
                case TBool:
                    var8 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                case TClass(var15):
                    if (var15 != hl.types.ArrayBase) {
                        if (var15 != String) {
                            var8 = 0.0;
                        } else {
                            if (power2 == null) {
                                var30 = null;
                            } else {
                                var30 = Std.string(power2);
                            }
                            var8 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                        }
                    } else {
                        var18 = power2;
                        if (var18.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var46 = var18[0];
                                if (null == null) {
                                    var22 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var56 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var56;
                                    var22 = 0.9 + ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var68 = var46 * var22;
                                if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                    var81 = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0)));
                                } else {
                                    var81 = var68;
                                }
                                var8 = var81;
                            } else {
                                var8 = var18[0];
                            }
                        } else {
                            if (false) {
                                var8 = (var18[0] + var18[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var99 = var18[0];
                                    var8 = var99 + Math.random() * (var18[1] - var99);
                                } else {
                                    var115 = var18[0];
                                    var123 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var123;
                                    var8 = var115 + ((Std.int(var123) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var115);
                                }
                            }
                        }
                    }
                default:
                    var8 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var8, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
    }

    public override function onScream(): Void {
        super.onScream();
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        this._level.fx.scream(super.get_headX() + 20 * this.dir, super.get_headY() + 35.0, this.dir, 1.2, 8);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var atkHoe2: tool.skill.OldMobSkill;
        var var17: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var251: Int;
        var fx2: Fx;
        var var351: Int;
        if (this.isBeaten) {
            return;
        }
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "addLigament":
                this.set_isHittable(false);
                this.addLigament();
                this.onCeiling = true;
                var cd2: tool.Cooldown = this.cd;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1996488704);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            case "comeBackCeiling":
                this.spr.get_anim().resumeCurrentAnim();
                this.onCeiling = true;
                if (this.action == en.mob.boss.BossAction.PitchFork) {
                    this.spr.get_anim().play("atkPitchforkRemoval", null, null).stopOnLastFrame();
                }
                this.bounceBackToCeiling();
                var cd3: tool.Cooldown = this.cd;
                var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1983905792);
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
                this.createMushMob();
            case "endLanding":
                var cd4: tool.Cooldown = this.cd;
                var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(2017460224);
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
                this.spr.get_anim().play("run", null, null).loop(null);
                this.action = en.mob.boss.BossAction.Run;
                this.isDashing = false;
            case "forkStuck":
                this.dy = 0.0;
                this.corruptOrExplodeMushroom(1);
                this.spr.get_anim().pauseCurrentAnim();
                this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, this.roomFloorY * 24, 1.0, 5388842, false, null);
                this.bdy = 0.0;
                var cd5: tool.Cooldown = this.cd;
                var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(1981808640);
                if (get5 != null) {
                    cd5.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd5.fastCheck.remove(get5.k);
                }
            case "hoeEnd":
                if (this.currentHoeNbHit > 0) {
                    this.spr.get_anim().stopWithStateAnims();
                    this.atkHoe.resume();
                    atkHoe2 = this.atkHoe;
                    var17 = atkHoe2.secToFrames(0.0);
                    atkHoe2.coolDownF = var17;
                    atkHoe2.onSetCooldown(var17);
                    this.atkHoe.prepareOnOwnerTarget(null, null);
                    this.atkHoe.speedMod = this.currentSpeed * 1.5;
                }
            case "isAngryIntroAnimEnd":
                this.isAngryIntroAnim = false;
            case "isAngryLoopEnd":
                this.spr.get_anim().play("introAngry", null, null);
                var cd6: tool.Cooldown = this.cd;
                var var231: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                var get6: tool.Cooldown.CdInst = cd6.fastCheck.get(2002780160);
                if (get6 == null || var231 >= get6.frames || !false) {
                    if (var231 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd6.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd6.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var231;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2002780160, var231);
                            cd6.fastCheck.set(2002780160, cdInst);
                            cd6.cdList.push(cdInst);
                        }
                    }
                }
                this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_shout.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
                var gameHero: en.Hero = this._level.game.hero;
                if (gameHero == null) {
                    var251 = this.dir;
                } else {
                    var251 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var var262: Int = (var251 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var262) {
                    this.onDirChange(var262);
                }
                this.dir = var262;
            case "isHittableTimer":
                this.set_isHittable(true);
                this.duringVineLaunch = false;
                var cd7: tool.Cooldown = this.cd;
                var get7: tool.Cooldown.CdInst = cd7.fastCheck.get(1998585856);
                if (get7 != null) {
                    cd7.cdList.remove(get7);
                    get7.frames = 0.0;
                    cd7.fastCheck.remove(get7.k);
                }
            case "jump":
                this.onCeiling = true;
                var cd8: tool.Cooldown = this.cd;
                var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(140509184);
                if (get8 != null) {
                    cd8.cdList.remove(get8);
                    get8.frames = 0.0;
                    cd8.fastCheck.remove(get8.k);
                }
            case "shovelAppear":
                this.shovelAttack();
                var cd9: tool.Cooldown = this.cd;
                var get9: tool.Cooldown.CdInst = cd9.fastCheck.get(2011168768);
                if (get9 != null) {
                    cd9.cdList.remove(get9);
                    get9.frames = 0.0;
                    cd9.fastCheck.remove(get9.k);
                }
            case "shovelDelay":
                this.action = en.mob.boss.BossAction.ShovelAtk;
                this.shovelDisappear();
            case "shovelEndAppear":
                this.isBuried = false;
            case "shovelMiddleDisappear":
                this.set_isHittable(false);
            case "sporeAtk":
                this.nextStep(null);
                var cd10: tool.Cooldown = this.cd;
                var get10: tool.Cooldown.CdInst = cd10.fastCheck.get(2015363072);
                if (get10 != null) {
                    cd10.cdList.remove(get10);
                    get10.frames = 0.0;
                    cd10.fastCheck.remove(get10.k);
                }
            case "throwSpores":
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_throwtorch_release.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                this.createSpores();
                var i: Int = 0;
                var var324: Int = 5 + Std.random(6);
                while (i < var324) {
                    i++;
                    fx2 = this._level.fx;
                    var17 = this.cx;
                    var17 += this.xr;
                    var17 *= 24.0;
                    var17 -= 1.0;
                    fx2.swampButterFly(var17, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 72.0, this.butterflyColors[Std.random(6)]);
                }
            case "turnBackLookAtHero":
                var gameHero2: en.Hero = this._level.game.hero;
                if (gameHero2 == null) {
                    var351 = this.dir;
                } else {
                    var351 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var var362: Int = (var351 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var362) {
                    this.onDirChange(var362);
                }
                this.dir = var362;
                this.spr.get_anim().play("introAngryLoop", null, null).loop(null);
                Audio.ME.playSpeechEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_hoe_charge.wav", hxd.res.Sound) : hxd.res.Sound), null, null);
            case "wateringAnticipation":
                var e: Event = this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_wateringCan.wav", hxd.res.Sound) : hxd.res.Sound), 0.08, null, null);
                e.holdWhile(function(): Bool {
        var var3: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var27: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var69: Bool;
        if (!this.onCeiling) {
            if (this._level != null) {
                if (this._level == null) {
                    var3 = null;
                } else {
                    var3 = this._level.map;
                }
                if (var3 != null) {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var27 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[arg0Cx + var27 * var25.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var8 = null;
                        } else {
                            var8 = this._level.map;
                        }
                        groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (arg0Yr >= groundYr && this.dy == 0.0) {
                            var18 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var51 = null;
                                } else {
                                    var51 = this._level.map;
                                }
                                var53 = this.cx;
                                var54 = this.cy;
                                var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            var69 = !var18;
        } else {
            var69 = true;
        }
        if (var69) {
            if (this.life > 0) {
                return !this.destroyed;
            }
            return false;
        }
        return false;
    }, true, 0.6, function(chan: hxd.snd.Channel) {
        var sqSpeed: Float = this.dx * this.dx + this.dy * this.dy;
        var target: Float = (sqSpeed > 0.0 ? 1.0 : 0.5);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
            case "wateringCan":
                this.cancelCeilingWalk();
                this.toggleVisibility(false);
                var cd11: tool.Cooldown = this.cd;
                var get11: tool.Cooldown.CdInst = cd11.fastCheck.get(2009071616);
                if (get11 != null) {
                    cd11.cdList.remove(get11);
                    get11.frames = 0.0;
                    cd11.fastCheck.remove(get11.k);
                }
                this.nextStep(null);
        }
    }

    public override function bump(_dx: Float, _dy: Float, ignoreResist: Null<Bool> = false): Void {
        var var16: LevelMap;
        var var48: LevelMap;
        var var50: Int;
        var var52: Int;
        var var9: Float;
        var var19: LevelMap;
        var var10: Float;
        var var27: Bool;
        var var76: LevelMap;
        var var78: Int;
        var var79: Int;
        if (this.action == en.mob.boss.BossAction.Vine) {
            return;
        }
        if ((this.isBuried || this.action == en.mob.boss.BossAction.Shovel) && _dy < 0.0) {
            return;
        }
        if (this.affects[15].length <= 0) {
            if (this.affects[23].length > 0) {
                if (this._level != null) {
                    if (this._level == null) {
                        var16 = null;
                    } else {
                        var16 = this._level.map;
                    }
                    if (var16 != null) {
                        if (this._level == null) {
                            var48 = null;
                        } else {
                            var48 = this._level.map;
                        }
                        var50 = this.cx;
                        var52 = this.cy + 1;
                        if (var50 < 0 || var50 >= var48.wid || var52 < 0 || var52 >= var48.hei || var48.collisions[var50 + var52 * var48.wid] & 1 != 0) {
                            var9 = this.yr;
                            if (this._level == null) {
                                var19 = null;
                            } else {
                                var19 = this._level.map;
                            }
                            var10 = var19.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var9 >= var10 && this.dy == 0.0) {
                                var27 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var76 = null;
                                    } else {
                                        var76 = this._level.map;
                                    }
                                    var78 = this.cx;
                                    var79 = this.cy;
                                    var27 = var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei && var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                                } else {
                                    var27 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var76 = null;
                                } else {
                                    var76 = this._level.map;
                                }
                                var78 = this.cx;
                                var79 = this.cy;
                                var27 = var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei && var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        var27 = false;
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
        } else {
            if (this._level != null) {
                if (this._level == null) {
                    var16 = null;
                } else {
                    var16 = this._level.map;
                }
                if (var16 != null) {
                    if (this._level == null) {
                        var48 = null;
                    } else {
                        var48 = this._level.map;
                    }
                    var50 = this.cx;
                    var52 = this.cy + 1;
                    if (var50 < 0 || var50 >= var48.wid || var52 < 0 || var52 >= var48.hei || var48.collisions[var50 + var52 * var48.wid] & 1 != 0) {
                        var9 = this.yr;
                        if (this._level == null) {
                            var19 = null;
                        } else {
                            var19 = this._level.map;
                        }
                        var10 = var19.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (var9 >= var10 && this.dy == 0.0) {
                            var27 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var76 = null;
                                } else {
                                    var76 = this._level.map;
                                }
                                var78 = this.cx;
                                var79 = this.cy;
                                var27 = var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei && var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var76 = null;
                            } else {
                                var76 = this._level.map;
                            }
                            var78 = this.cx;
                            var79 = this.cy;
                            var27 = var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei && var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                        } else {
                            var27 = false;
                        }
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
        }
        if (var27 && ignoreResist == false) {
            super.bump(_dx, 0.0, ignoreResist);
        } else {
            super.bump(_dx, _dy, ignoreResist);
        }
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        if (!Std.is(e, en.mob.boss.gardener.Mushroom) && !Std.is(e, en.mob.ThrowableMushroom)) {
            return super.canHaveRepellingWith(e);
        }
        return false;
    }

    public override function behaviourAi(): Void {
        var doorSocle: en.active.EtheralDoorSocle;
        var var182: LevelMap;
        var var185: LevelMap;
        var cx5: Int;
        var var190: Int;
        var yr4: Float;
        var var210: LevelMap;
        var var21: Float;
        var var243: Bool;
        var var223: LevelMap;
        var var225: Int;
        var var226: Int;
        var var7: LevelMap;
        var var56: LevelMap;
        var cx2: Int;
        var var58: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var81: LevelMap;
        var var83: Int;
        var var84: Int;
        var i: Int;
        var var105: Int;
        var gameHero2: en.Hero;
        var gameHero3: en.Hero;
        var fx2: Fx;
        var cx3: Int;
        var cx4: Float;
        var var113: Float;
        var cy2: Int;
        var yr3: Float;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (!super.aiLocked() && !this.isWateringIntroAnim && !this.isAngryIntroAnim) {
            if (this._level.game.hero.life <= 0) {
                if (this.onCeiling) {
                    this.cancelCeilingWalk();
                } else {
                    this.phaseName = en.mob.boss.Phase.Wait;
                    this.action = en.mob.boss.BossAction.Idle;
                }
                return;
            }
            if (!this._level.game.hasCinematic() && !this.isBeaten) {
                if (this.nemesisTarget != null) {
                    if (this.move.canGoto(this.nemesisTarget.cx, this.cy)) {
                        super.setAttackTarget(this.nemesisTarget);
                    } else {
                        if (this.aTarget == null || !this.move.goto(this.aTarget.cx, this.cy)) {
                            doorSocle = super.getNearestEtheralDoor();
                            if (doorSocle != null) {
                                super.setAttackTarget(doorSocle);
                                this.move.goto(doorSocle.cx, this.cy);
                            }
                        }
                    }
                }
                if (this.queuedOldSkill == null) {
                    if (this.affects[15].length <= 0) {
                        if (this.affects[8].length <= 0) {
                            if (this.affects[23].length <= 0) {
                                this.doActionAi();
                            }
                        }
                    }
                }
                return;
            }
            this.spr.get_anim().stopWithStateAnims();
            if (this._level != null) {
                if (this._level == null) {
                    var182 = null;
                } else {
                    var182 = this._level.map;
                }
                if (var182 != null) {
                    if (this._level == null) {
                        var185 = null;
                    } else {
                        var185 = this._level.map;
                    }
                    cx5 = this.cx;
                    var190 = this.cy + 1;
                    if (cx5 < 0 || cx5 >= var185.wid || var190 < 0 || var190 >= var185.hei || var185.collisions[cx5 + var190 * var185.wid] & 1 != 0) {
                        yr4 = this.yr;
                        if (this._level == null) {
                            var210 = null;
                        } else {
                            var210 = this._level.map;
                        }
                        var21 = var210.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr4 >= var21 && this.dy == 0.0) {
                            var243 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var223 = null;
                                } else {
                                    var223 = this._level.map;
                                }
                                var225 = this.cx;
                                var226 = this.cy;
                                var243 = var225 >= 0 && var225 < var223.wid && var226 >= 0 && var226 < var223.hei && var223.collisions[var225 + var226 * var223.wid] & 512 != 0;
                            } else {
                                var243 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var223 = null;
                            } else {
                                var223 = this._level.map;
                            }
                            var225 = this.cx;
                            var226 = this.cy;
                            var243 = var225 >= 0 && var225 < var223.wid && var226 >= 0 && var226 < var223.hei && var223.collisions[var225 + var226 * var223.wid] & 512 != 0;
                        } else {
                            var243 = false;
                        }
                    }
                } else {
                    var243 = false;
                }
            } else {
                var243 = false;
            }
            if (!var243) {
                this.fallFloorStun(true);
            }
            return;
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero._level != null) {
            if (gameHero._level == null) {
                var7 = null;
            } else {
                var7 = gameHero._level.map;
            }
            if (var7 != null) {
                if (gameHero._level == null) {
                    var56 = null;
                } else {
                    var56 = gameHero._level.map;
                }
                cx2 = gameHero.cx;
                var58 = gameHero.cy + 1;
                if (cx2 < 0 || cx2 >= var56.wid || var58 < 0 || var58 >= var56.hei || var56.collisions[cx2 + var58 * var56.wid] & 1 != 0) {
                    yr2 = gameHero.yr;
                    if (gameHero._level == null) {
                        var12 = null;
                    } else {
                        var12 = gameHero._level.map;
                    }
                    groundYr = var12.getGroundYr(gameHero.cx, gameHero.cy, gameHero.xr, gameHero.yr);
                    if (yr2 >= groundYr && gameHero.dy == 0.0) {
                        var22 = true;
                    } else {
                        if (!gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1) {
                            if (gameHero._level == null) {
                                var81 = null;
                            } else {
                                var81 = gameHero._level.map;
                            }
                            var83 = gameHero.cx;
                            var84 = gameHero.cy;
                            var22 = var83 >= 0 && var83 < var81.wid && var84 >= 0 && var84 < var81.hei && var81.collisions[var83 + var84 * var81.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    if (!gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1) {
                        if (gameHero._level == null) {
                            var81 = null;
                        } else {
                            var81 = gameHero._level.map;
                        }
                        var83 = gameHero.cx;
                        var84 = gameHero.cy;
                        var22 = var83 >= 0 && var83 < var81.wid && var84 >= 0 && var84 < var81.hei && var81.collisions[var83 + var84 * var81.wid] & 512 != 0;
                    } else {
                        var22 = false;
                    }
                }
            } else {
                var22 = false;
            }
        } else {
            var22 = false;
        }
        if (var22 == true && this.isWateringIntroAnim) {
            this.isWateringIntroAnim = false;
            this.isAngryIntroAnim = true;
            i = 0;
            var105 = 20 + Std.random(11);
            while (i < var105) {
                i++;
                gameHero2 = this._level.game.hero;
                gameHero3 = this._level.game.hero;
                fx2 = this._level.fx;
                cx3 = gameHero2.cx;
                cx4 = gameHero2.cx;
                var21 = gameHero2.xr;
                var113 = cx4 + var21;
                cy2 = gameHero3.cy;
                var21 = gameHero3.cy;
                yr3 = gameHero3.yr;
                var21 += gameHero3.yr;
                var21 *= 24.0;
                fx2.swampRosesPetals(var113 * 24.0, var21, 8661076, cast -3);
            }
            cd2 = this.cd;
            var21 = Math.ffloor(1.5 * this.cd.baseFps * 1000.0);
            var21 /= 1000.0;
            get2 = cd2.fastCheck.get(2023751680);
            if (get2 == null || var21 >= get2.frames || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2023751680, var21);
                        cd2.fastCheck.set(2023751680, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            cd3 = this.cd;
            var21 = Math.ffloor(2.75 * this.cd.baseFps * 1000.0);
            var21 /= 1000.0;
            get3 = cd3.fastCheck.get(2025848832);
            if (get3 == null || var21 >= get3.frames || !false) {
                if (var21 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var21;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(2025848832, var21);
                        cd3.fastCheck.set(2025848832, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            for (mush in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6950) : Array<en.mob.boss.gardener.Mushroom>)) {
                if (mush.gardenerBoss == null) {
                    mush.gardenerBoss = this;
                }
            }
        }
    }

    public function doActionAi(): Void {
        var var2: Int = Type.enumIndex(this.phaseName);
        switch (var2) {
            case 0:
                this.move.stop();
                super.lookAtDelayed(this.aTarget);
            case 1:
                var currentPhaseStep2: Int = this.currentPhaseStep;
                switch (currentPhaseStep2) {
                    case 1:
                        this.hoe(2, 1.0);
                    case 2:
                        this.sporeAtk(1, 1.3);
                    case 3:
                        if (this.newStepCreation) {
                            this.newStepCreation = false;
                            this.newAction = en.mob.boss.GardenerBoss.actionDeck1.pop();
                        }
                        if (this.newAction == en.mob.boss.ActionDeck.PitchFork) {
                            this.pitchFork(2, 1.0);
                        } else {
                            this.shovel(2, 1.0);
                        }
                    case 4:
                        this.sickles(1, 1.0);
                }
            case 2:
                var currentPhaseStep3: Int = this.currentPhaseStep;
                switch (currentPhaseStep3) {
                    case 1:
                        this.hoe(3, 1.3);
                    case 2:
                        this.sporeAtk(1, 1.3);
                    case 3:
                        if (this.newStepCreation) {
                            this.newStepCreation = false;
                            this.newAction = en.mob.boss.GardenerBoss.actionDeck1.pop();
                        }
                        if (this.newAction == en.mob.boss.ActionDeck.PitchFork) {
                            this.pitchFork(3, 1.3);
                        } else {
                            this.shovel(3, 1.3);
                        }
                    case 4:
                        this.sickles(2, 1.3);
                }
            case 3:
                var currentPhaseStep4: Int = this.currentPhaseStep;
                switch (currentPhaseStep4) {
                    case 1:
                        this.hoe(4, 1.5);
                    case 2:
                        this.sporeAtk(1, 1.5);
                    case 3:
                        if (this.newStepCreation) {
                            this.newStepCreation = false;
                            this.newAction = en.mob.boss.GardenerBoss.actionDeck2.pop();
                            if (this.mushes.length > 2) {
                                this.newAction = en.mob.boss.ActionDeck.Shovel;
                            }
                        }
                        if (this.newAction == en.mob.boss.ActionDeck.PitchFork) {
                            this.pitchFork(4, 1.5);
                        } else {
                            if (this.newAction == en.mob.boss.ActionDeck.Shovel) {
                                this.shovel(3, 1.5);
                            } else {
                                this.wateringCan(1, 1.5);
                            }
                        }
                    case 4:
                        this.sickles(2, 1.5);
                }
            case 4:
                var currentPhaseStep5: Int = this.currentPhaseStep;
                switch (currentPhaseStep5) {
                    case 1:
                        this.hoe(5, 1.8);
                    case 2:
                        this.sporeAtk(1, 1.8);
                    case 3:
                        if (this.newStepCreation) {
                            this.newStepCreation = false;
                            this.newAction = en.mob.boss.GardenerBoss.actionDeck2.pop();
                            if (this.mushes.length > 2) {
                                this.newAction = en.mob.boss.ActionDeck.Shovel;
                            }
                        }
                        if (this.newAction == en.mob.boss.ActionDeck.PitchFork) {
                            this.pitchFork(4, 1.8);
                        } else {
                            if (this.newAction == en.mob.boss.ActionDeck.WateringCan) {
                                this.wateringCan(1, 1.8);
                            } else {
                                this.shovel(3, 1.8);
                            }
                        }
                    case 4:
                        this.sickles(3, 1.8);
                }
        }
    }

    public function isLigamentComingBack(): Bool {
        return this.isLigamentRemoval;
    }

    public override function postUpdate(): Void {
        var var41: Int;
        var var43: Int;
        var var45: Float;
        var var52: Float;
        var var59: Float;
        var eOffX: Float;
        var eOffY: Float;
        var var65: Float;
        var var73: Float;
        var var80: Float;
        var var85: Float;
        var var86: Float;
        var var87: Float;
        var visible2: Bool;
        var var108: Int;
        var var110: Int;
        var var113: Float;
        var var121: Float;
        var var130: Float;
        var eOffX2: Float;
        var eOffY2: Float;
        var var138: Float;
        var var148: Float;
        var var156: Float;
        var var161: Float;
        var var162: Float;
        var var163: Float;
        var visible3: Bool;
        var var191: Int;
        var var193: Int;
        var var196: Float;
        var var204: Float;
        var var213: Float;
        var eOffX3: Float;
        var eOffY3: Float;
        var var221: Float;
        var var231: Float;
        var var239: Float;
        var var246: Float;
        var var247: Float;
        var var248: Float;
        var visible4: Bool;
        var var276: Int;
        var var278: Int;
        var var281: Float;
        var var289: Float;
        var var298: Float;
        var eOffX4: Float;
        var eOffY4: Float;
        var var306: Float;
        var var316: Float;
        var var324: Float;
        var var331: Float;
        var var332: Float;
        var var333: Float;
        var visible5: Bool;
        var var361: Int;
        var var363: Int;
        var var366: Float;
        var var374: Float;
        var var383: Float;
        var eOffX5: Float;
        var eOffY5: Float;
        var var391: Float;
        var var401: Float;
        var var409: Float;
        var var414: Float;
        var var415: Float;
        var var416: Float;
        var visible6: Bool;
        var var444: Int;
        var var446: Int;
        var var449: Float;
        var var457: Float;
        var var466: Float;
        var var469: Float;
        var eOffX6: Float;
        var eOffY6: Float;
        var var477: Float;
        var var487: Float;
        var var500: Float;
        var var504: Float;
        var var505: Float;
        var visible7: Bool;
        super.postUpdate();
        this.curActionTimeF += super.get_tmod();
        var offsetX: Int = 0;
        var offsetY: Int = 0;
        if (this.ligamentsLeft1 != null && this.ligamentsLeft1.length > 0) {
            var i: Int = 0;
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsLeft1) {
                e = e_it;
                if (!this.isLigamentRemoval && !this.leftLigamentAttacked) {
                    offsetX = 0;
                    offsetY = 50;
                } else {
                    offsetX = 0;
                    offsetY = 0;
                }
                var41 = this.tw_roomLeftPointX + offsetX;
                var43 = this.tw_roomTopLeftPointY + offsetY;
                if (this.spr != null) {
                    var45 = this.spr.x;
                } else {
                    var45 = (this.cx + this.xr) * 24.0;
                }
                if (this.spr != null) {
                    var52 = this.spr.y;
                } else {
                    var52 = (this.cy + this.yr) * 24.0;
                }
                var59 = var52 - this.hei / 2.0;
                eOffX = e.offX;
                eOffY = e.offY;
                var65 = (this.cx + this.xr) * 24.0;
                var73 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var80 = Math.sqrt((var65 - eOffX) * (var65 - eOffX) + (var73 - eOffY) * (var73 - eOffY));
                var85 = var80 / ((cast 18) * 24.0);
                var86 = var41;
                var87 = var43;
                e.render(var86, var87, var45 - 20.0, var59, (var85 < 0.0 ? 0.0 : (var85 > 1.0 ? 1.0 : var85)));
                visible2 = this.visible;
                e.visible = visible2;
                for (var30 in (cast e.parts : Array<HSpriteBE>)) {
                    var30.visible = visible2;
                }
                i++;
            }
            i = 0;
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsLeft2) {
                e = e_it;
                if (!this.isLigamentRemoval && !this.leftLigamentAttacked) {
                    offsetX = 100;
                    offsetY = 20;
                } else {
                    offsetX = 0;
                    offsetY = 0;
                }
                var108 = this.tw_roomLeftPointX + offsetX;
                var110 = this.tw_roomTopLeftPointY + offsetY;
                if (this.spr != null) {
                    var113 = this.spr.x;
                } else {
                    var113 = (this.cx + this.xr) * 24.0;
                }
                if (this.spr != null) {
                    var121 = this.spr.y;
                } else {
                    var121 = (this.cy + this.yr) * 24.0;
                }
                var130 = var121 - this.hei / 2.0;
                eOffX2 = e.offX;
                eOffY2 = e.offY;
                var138 = (this.cx + this.xr) * 24.0;
                var148 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var156 = Math.sqrt((var138 - eOffX2) * (var138 - eOffX2) + (var148 - eOffY2) * (var148 - eOffY2));
                var161 = var156 / ((cast 18) * 24.0);
                var162 = var108;
                var163 = var110;
                e.render(var162, var163, var113 - 20.0, var130, (var161 < 0.0 ? 0.0 : (var161 > 1.0 ? 1.0 : var161)));
                visible3 = this.visible;
                e.visible = visible3;
                for (var174 in (cast e.parts : Array<HSpriteBE>)) {
                    var174.visible = visible3;
                }
                i++;
            }
            i = 0;
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsLeft3) {
                e = e_it;
                if (!this.isLigamentRemoval && !this.leftLigamentAttacked) {
                    offsetX = 250;
                    offsetY = 0;
                } else {
                    offsetX = 0;
                    offsetY = 0;
                }
                var191 = this.tw_roomLeftPointX + offsetX;
                var193 = this.tw_roomTopLeftPointY + offsetY;
                if (this.spr != null) {
                    var196 = this.spr.x;
                } else {
                    var196 = (this.cx + this.xr) * 24.0;
                }
                if (this.spr != null) {
                    var204 = this.spr.y;
                } else {
                    var204 = (this.cy + this.yr) * 24.0;
                }
                var213 = var204 - this.hei / 2.0;
                eOffX3 = e.offX;
                eOffY3 = e.offY;
                var221 = (this.cx + this.xr) * 24.0;
                var231 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var239 = Math.sqrt((var221 - eOffX3) * (var221 - eOffX3) + (var231 - eOffY3) * (var231 - eOffY3));
                var246 = var239 / ((cast 18) / 2.0 * 24.0);
                var247 = var191;
                var248 = var193;
                e.render(var247, var248, var196 - 20.0, var213, (var246 < 0.0 ? 0.0 : (var246 > 1.0 ? 1.0 : var246)));
                visible4 = this.visible;
                e.visible = visible4;
                for (var259 in (cast e.parts : Array<HSpriteBE>)) {
                    var259.visible = visible4;
                }
                i++;
            }
            i = 0;
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsRight3) {
                e = e_it;
                if (!this.isLigamentRemoval && !this.rightLigamentAttacked) {
                    offsetX = 250;
                    offsetY = 0;
                } else {
                    offsetX = 0;
                    offsetY = 0;
                }
                var276 = this.tw_roomRightPointX - offsetX;
                var278 = this.tw_roomTopRightPointY + offsetY;
                if (this.spr != null) {
                    var281 = this.spr.x;
                } else {
                    var281 = (this.cx + this.xr) * 24.0;
                }
                if (this.spr != null) {
                    var289 = this.spr.y;
                } else {
                    var289 = (this.cy + this.yr) * 24.0;
                }
                var298 = var289 - this.hei / 2.0;
                eOffX4 = e.offX;
                eOffY4 = e.offY;
                var306 = (this.cx + this.xr) * 24.0;
                var316 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var324 = Math.sqrt((var306 - eOffX4) * (var306 - eOffX4) + (var316 - eOffY4) * (var316 - eOffY4));
                var331 = var324 / ((cast 18) / 2.0 * 24.0);
                var332 = var276;
                var333 = var278;
                e.render(var332, var333, var281 + 20.0, var298, (var331 < 0.0 ? 0.0 : (var331 > 1.0 ? 1.0 : var331)));
                visible5 = this.visible;
                e.visible = visible5;
                for (var344 in (cast e.parts : Array<HSpriteBE>)) {
                    var344.visible = visible5;
                }
                i++;
            }
            i = 0;
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsRight2) {
                e = e_it;
                if (!this.isLigamentRemoval && !this.rightLigamentAttacked) {
                    offsetX = 100;
                    offsetY = 20;
                } else {
                    offsetX = 0;
                    offsetY = 0;
                }
                var361 = this.tw_roomRightPointX - offsetX;
                var363 = this.tw_roomTopRightPointY + offsetY;
                if (this.spr != null) {
                    var366 = this.spr.x;
                } else {
                    var366 = (this.cx + this.xr) * 24.0;
                }
                if (this.spr != null) {
                    var374 = this.spr.y;
                } else {
                    var374 = (this.cy + this.yr) * 24.0;
                }
                var383 = var374 - this.hei / 2.0;
                eOffX5 = e.offX;
                eOffY5 = e.offY;
                var391 = (this.cx + this.xr) * 24.0;
                var401 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var409 = Math.sqrt((var391 - eOffX5) * (var391 - eOffX5) + (var401 - eOffY5) * (var401 - eOffY5));
                var414 = var409 / ((cast 18) * 24.0);
                var415 = var361;
                var416 = var363;
                e.render(var415, var416, var366 + 20.0, var383, (var414 < 0.0 ? 0.0 : (var414 > 1.0 ? 1.0 : var414)));
                visible6 = this.visible;
                e.visible = visible6;
                for (var427 in (cast e.parts : Array<HSpriteBE>)) {
                    var427.visible = visible6;
                }
                i++;
            }
            i = 0;
            for (e in this.ligamentsRight1) {
                if (!this.isLigamentRemoval && !this.rightLigamentAttacked) {
                    offsetX = 0;
                    offsetY = 100;
                } else {
                    offsetX = 0;
                    offsetY = 0;
                }
                var444 = this.tw_roomRightPointX + offsetX;
                var446 = this.tw_roomTopRightPointY + offsetY;
                if (this.spr != null) {
                    var449 = this.spr.x;
                } else {
                    var449 = (this.cx + this.xr) * 24.0;
                }
                if (this.spr != null) {
                    var457 = this.spr.y;
                } else {
                    var457 = (this.cy + this.yr) * 24.0;
                }
                var466 = var457 - this.hei / 2.0;
                if (this.isLigamentComingBack()) {
                    var469 = 1.0;
                } else {
                    eOffX6 = e.offX;
                    eOffY6 = e.offY;
                    var477 = (this.cx + this.xr) * 24.0;
                    var487 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var500 = Math.sqrt((var477 - eOffX6) * (var477 - eOffX6) + (var487 - eOffY6) * (var487 - eOffY6)) / ((cast 18) * 24.0);
                    var469 = (var500 < 0.0 ? 0.0 : (var500 > 1.0 ? 1.0 : var500));
                }
                var504 = var444;
                var505 = var446;
                e.render(var504, var505, var449 + 20.0, var466, var469);
                visible7 = this.visible;
                e.visible = visible7;
                for (var513 in (cast e.parts : Array<HSpriteBE>)) {
                    var513.visible = visible7;
                }
                i++;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var10: Bool;
        var var85: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var101: Bool;
        var var111: Bool;
        var var40: Bool;
        var var39: Float;
        var cdInst2: tool.Cooldown.CdInst;
        var var42: LevelMap;
        var var198: LevelMap;
        var cx2: Int;
        var var202: Int;
        var yr2: Float;
        var var45: LevelMap;
        var var50: Bool;
        var var229: LevelMap;
        var var231: Int;
        var var232: Int;
        var var254: String;
        var var255: Bool;
        var var68: Room;
        var var276: LevelMap;
        var var282: Room;
        var var284: LevelMap;
        var var306: Bool;
        super.fixedUpdate();
        this.counter++;
        var var4: Float = this.cy + this.yr;
        if (var4 < this.roomOffsetY + 7) {
            this.cy = this.roomOffsetY + 7;
            this.yr = 0.0;
            this.dy = 0.0;
        }
        if (this.cd.fastCheck.exists(1990197248)) {
            var cd2: tool.Cooldown = this.cd;
            var4 = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(597688320)) {
                var10 = true;
            } else {
                var85 = Math.ffloor(var4 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(597688320);
                if (get2 == null || var85 >= get2.frames || !false) {
                    if (var85 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var85;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(597688320, var85);
                            cd2.fastCheck.set(597688320, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var101 = !var10;
        } else {
            var101 = false;
        }
        if (var101) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
        }
        if (!this._level.game.hero.isChargingSkill()) {
            var gameHero: en.Hero = this._level.game.hero;
            var111 = !(gameHero.collisionMode == CollisionMode.Ladder || gameHero.collisionMode == CollisionMode.WallGrab);
        } else {
            var111 = false;
        }
        if (!var111 && !this.isBeaten) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this._level.game.hero.gravity = 0.065 / cast(this._infos.props.reducedGravityFactor, Float);
        } else {
            this._level.game.hero.gravity = 0.065;
        }
        if (this.isWateringIntroAnim) {
            this._level.fx.waterSpout((this.cx + this.xr) * 24.0 + this.dir * 60 + 2.0, (this.cy + this.yr) * 24.0 - 25.0, 1, this.waterColorLight);
            this._level.fx.waterSpout((this.cx + this.xr) * 24.0 + this.dir * 60 - 2.0, (this.cy + this.yr) * 24.0 - 25.0, -1, this.waterColorLight);
        }
        var cd3: tool.Cooldown = this.cd;
        var var174: Float = 0.2 * this.cd.baseFps;
        if (cd3.fastCheck.exists(2057306112)) {
            var40 = true;
        } else {
            var39 = Math.ffloor(var174 * 1000.0);
            var39 /= 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2057306112);
            if (get3 == null || var39 >= get3.frames || !false) {
                if (var39 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var39;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(2057306112, var39);
                        cd3.fastCheck.set(2057306112, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var40 = false;
        }
        if (!var40) {
            if (this._level != null) {
                if (this._level == null) {
                    var42 = null;
                } else {
                    var42 = this._level.map;
                }
                if (var42 != null) {
                    if (this._level == null) {
                        var198 = null;
                    } else {
                        var198 = this._level.map;
                    }
                    cx2 = this.cx;
                    var202 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var198.wid || var202 < 0 || var202 >= var198.hei || var198.collisions[cx2 + var202 * var198.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var45 = null;
                        } else {
                            var45 = this._level.map;
                        }
                        var39 = var45.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var39 && this.dy == 0.0) {
                            var50 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var229 = null;
                                } else {
                                    var229 = this._level.map;
                                }
                                var231 = this.cx;
                                var232 = this.cy;
                                var50 = var231 >= 0 && var231 < var229.wid && var232 >= 0 && var232 < var229.hei && var229.collisions[var231 + var232 * var229.wid] & 512 != 0;
                            } else {
                                var50 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var229 = null;
                            } else {
                                var229 = this._level.map;
                            }
                            var231 = this.cx;
                            var232 = this.cy;
                            var50 = var231 >= 0 && var231 < var229.wid && var232 >= 0 && var232 < var229.hei && var229.collisions[var231 + var232 * var229.wid] & 512 != 0;
                        } else {
                            var50 = false;
                        }
                    }
                } else {
                    var50 = false;
                }
            } else {
                var50 = false;
            }
        } else {
            var50 = false;
        }
        if (var50) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var254 = anim.stack[0].group;
            } else {
                var254 = null;
            }
            var255 = var254 == "run";
        } else {
            var255 = false;
        }
        if (var255) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_run.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        if (this._level == null) {
            var68 = null;
        } else {
            if (this._level == null) {
                var276 = null;
            } else {
                var276 = this._level.map;
            }
            var68 = var276.getRoomAt(this.cx, this.cy);
        }
        if (var68 != null && this.battleZone != null) {
            var battleZone2: Marker = this.battleZone;
            if (this._level == null) {
                var282 = null;
            } else {
                if (this._level == null) {
                    var284 = null;
                } else {
                    var284 = this._level.map;
                }
                var282 = var284.getRoomAt(this.cx, this.cy);
            }
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            var306 = !(cx3 >= var282.x + battleZone2.cx && cx3 < var282.x + battleZone2.cx + battleZone2.width && cy2 >= var282.y + battleZone2.cy && cy2 < var282.y + battleZone2.cy + battleZone2.height);
        } else {
            var306 = false;
        }
        if (var306) {
            if (this.cx < this.bossRoom.x + this.battleZone.cx) {
                super.setPosCase(this.bossRoom.x + this.battleZone.cx, this.cy, null, null);
            } else {
                if (this.bossRoom.x + this.battleZone.cx + this.battleZone.width - 1 < this.cx) {
                    super.setPosCase(this.bossRoom.x + this.battleZone.cx + this.battleZone.width - 1, this.cy, null, null);
                }
            }
            if (this.cy < this.bossRoom.y + this.battleZone.cy || this.bossRoom.y + this.battleZone.cy + this.battleZone.height - 1 < this.cy) {
                super.setPosCase(this.cx, this.bossRoom.y + this.battleZone.cy + this.battleZone.height - 1, null, null);
            }
        }
    }

    public function corruptOrExplodeMushroom(distDir: Int): Void {
        var dist: Float;
        var pointToCheckX: Int = this.cx + distDir * this.dir;
        for (mush in this.mushes) {
            dist = Math.abs(pointToCheckX + this.xr - (mush.cx + mush.xr));
            if (dist < this.limitDistMushroom) {
                mush.willExplode();
            }
        }
    }

    public function initMushroomSide(): Void {
        var var9: LevelMap;
        var var19: (Void -> Float);
        var var21: ((Float) -> Void);
        var var46: (Void -> Float);
        var var48: ((Float) -> Void);
        var roomSide: Int = 0;
        var plantCx: Int = 0;
        if (this.leftCarn == false) {
            roomSide = 1;
            plantCx = this.mainRoomLeftX + 1;
        } else {
            roomSide = -1;
            plantCx = this.mainRoomRightX - 1;
        }
        var var8: pr.Level = this._level;
        if (this._level == null) {
            var9 = null;
        } else {
            var9 = this._level.map;
        }
        var groundY: Int = var9.getGroundY(this.cx, this.cy);
        var var11: Null<Int> = roomSide;
        if (var11 == null) {
            var11 = 0;
        }
        var mush: en.mob.boss.gardener.Mushroom = new en.mob.boss.gardener.Mushroom(var8, plantCx, groundY, this, var11);
        mush.init();
        this.mushesSide.push(mush);
        mush.sprScaleX = 0.0;
        mush.sprScaleY = 0.0;
        var tw2: Tweenie = this.tw;
        var var18: (Void -> Dynamic) = () -> mush.sprScaleX;
        if (var18 == null) {
            var19 = null;
        } else {
            var19 = () -> cast(var18(), Float);
        }
        var var20: ((Dynamic) -> Void) = (_setV) -> mush.sprScaleX = cast(_setV, Float);
        var21 = var20;
        var _tween: Tween = tw2.create_(var19, var21, null, 1.0 * roomSide, TType.TElasticEnd, 400.0);
        var tw3: Tweenie = this.tw;
        var var45: (Void -> Dynamic) = () -> mush.sprScaleY;
        if (var45 == null) {
            var46 = null;
        } else {
            var46 = () -> cast(var45(), Float);
        }
        var var47: ((Dynamic) -> Void) = (_setV) -> mush.sprScaleY = cast(_setV, Float);
        var48 = var47;
        _tween = tw3.create_(var46, var48, null, 1.0, TType.TElasticEnd, 400.0);
        this.nbHoe++;
        if (this.leftCarn == false) {
            this.leftCarn = true;
        } else {
            if (this.rightCarn == false) {
                this.rightCarn = true;
            }
        }
    }

    public function initMushroom(posX: Int): Void {
        var var17: Bool;
        var var47: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var65: Bool;
        var var23: LevelMap;
        var var83: LevelMap;
        var isLastSeed: Bool = (pr.Level.inlineL41(this._level.entitiesByClass, 14796) : Array<Dynamic>).length == 1;
        var hasSpiker: Bool = (pr.Level.inlineL41(this._level.entitiesByClass, 43653) : Array<Dynamic>).length > 0;
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.spawnSpiker && isLastSeed && !hasSpiker) {
            var cd2: tool.Cooldown = this.cd;
            var var41: Float = 15.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1973420032)) {
                var17 = true;
            } else {
                var47 = Math.ffloor(var41 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1973420032);
                if (get2 == null || var47 >= get2.frames || !false) {
                    if (var47 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var47;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1973420032, var47);
                            cd2.fastCheck.set(1973420032, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            var65 = !var17;
        } else {
            var65 = false;
        }
        if (var65) {
            var var67: pr.Level = this._level;
            if (this._level == null) {
                var23 = null;
            } else {
                var23 = this._level.map;
            }
            var mob: en.mob.Spiker = new en.mob.Spiker(var67, posX, var23.getGroundY(this.cx, this.cy), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.trueLifeTier);
            mob.init();
            this.mobs.push(mob);
        } else {
            var var81: pr.Level = this._level;
            if (this._level == null) {
                var83 = null;
            } else {
                var83 = this._level.map;
            }
            var mushroom: en.mob.boss.gardener.Mushroom = new en.mob.boss.gardener.Mushroom(var81, posX, var83.getGroundY(this.cx, this.cy), this, 0);
            mushroom.init();
            this.mushes.push(mushroom);
        }
    }

    public function attackOnLigaments(): Void {
        var side: Int;
        var var34: Float;
        var var15: (Void -> Float);
        var var17: ((Float) -> Void);
        var _tween: Tween;
        var var46: Float;
        var var58: (Void -> Float);
        var var60: ((Float) -> Void);
        var var73: Float;
        var var83: (Void -> Float);
        var var85: ((Float) -> Void);
        var var95: Float;
        var var107: (Void -> Float);
        var var109: ((Float) -> Void);
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            side = this.dir;
        } else {
            side = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (side == -1) {
            if (this.spr != null) {
                var34 = this.spr.x;
            } else {
                var34 = (this.cx + this.xr) * 24.0;
            }
            var tw2: Tweenie = this.tw;
            var var14: (Void -> Dynamic) = () -> this.tw_roomLeftPointX;
            if (var14 == null) {
                var15 = null;
            } else {
                var15 = () -> cast(var14(), Float);
            }
            var var16: ((Dynamic) -> Void) = (_setV) -> this.tw_roomLeftPointX = cast(_setV, Int);
            var17 = var16;
            var var41: Int = Std.int(var34 - 15.0);
            var var19: TType = TType.TEaseOut;
            _tween = tw2.create_(var15, var17, null, var41, var19, 300.0);
            if (this.spr != null) {
                var46 = this.spr.y;
            } else {
                var46 = (this.cy + this.yr) * 24.0;
            }
            var var55: Float = var46 - this.hei / 4.0;
            var tw3: Tweenie = this.tw;
            var var57: (Void -> Dynamic) = () -> this.tw_roomTopLeftPointY;
            if (var57 == null) {
                var58 = null;
            } else {
                var58 = () -> cast(var57(), Float);
            }
            var var59: ((Dynamic) -> Void) = (_setV) -> this.tw_roomTopLeftPointY = cast(_setV, Int);
            var60 = var59;
            var var62: Int = Std.int(var55);
            var var64: TType = TType.TEaseOut;
            _tween = tw3.create_(var58, var60, null, var62, var64, 300.0);
            _tween.end(__anon_29505);
            this.upLigamentFromSource = true;
            if (this.rightLigamentAttacked || this.leftLigamentAttacked) {
                this.removeLigaments();
            }
            this.leftLigamentAttacked = true;
        } else {
            if (this.spr != null) {
                var73 = this.spr.x;
            } else {
                var73 = (this.cx + this.xr) * 24.0;
            }
            var tw4: Tweenie = this.tw;
            var var82: (Void -> Dynamic) = () -> this.tw_roomRightPointX;
            if (var82 == null) {
                var83 = null;
            } else {
                var83 = () -> cast(var82(), Float);
            }
            var var84: ((Dynamic) -> Void) = (_setV) -> this.tw_roomRightPointX = cast(_setV, Int);
            var85 = var84;
            var var87: Int = Std.int(var73 + 15.0);
            var var89: TType = TType.TEaseOut;
            _tween = tw4.create_(var83, var85, null, var87, var89, 300.0);
            if (this.spr != null) {
                var95 = this.spr.y;
            } else {
                var95 = (this.cy + this.yr) * 24.0;
            }
            var var104: Float = var95 - this.hei / 4.0;
            var tw5: Tweenie = this.tw;
            var var106: (Void -> Dynamic) = () -> this.tw_roomTopRightPointY;
            if (var106 == null) {
                var107 = null;
            } else {
                var107 = () -> cast(var106(), Float);
            }
            var var108: ((Dynamic) -> Void) = (_setV) -> this.tw_roomTopRightPointY = cast(_setV, Int);
            var109 = var108;
            var var111: Int = Std.int(var104);
            var var113: TType = TType.TEaseOut;
            _tween = tw5.create_(var107, var109, null, var111, var113, 300.0);
            _tween.end(__anon_29510);
            this.upLigamentFromSource = true;
            if (this.rightLigamentAttacked || this.leftLigamentAttacked) {
                this.removeLigaments();
            }
            this.rightLigamentAttacked = true;
        }
    }

    public function removeLigaments(): Void {
        var var32: Float;
        var var15: (Void -> Float);
        var var17: ((Float) -> Void);
        var var43: Float;
        var var53: (Void -> Float);
        var var55: ((Float) -> Void);
        var var65: Float;
        var var77: (Void -> Float);
        var var79: ((Float) -> Void);
        var var89: Float;
        var var101: (Void -> Float);
        var var103: ((Float) -> Void);
        this.isLigamentRemoval = true;
        this.rightLigamentAttacked = true;
        this.leftLigamentAttacked = true;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1996488704);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        if (this.spr != null) {
            var32 = this.spr.x;
        } else {
            var32 = (this.cx + this.xr) * 24.0;
        }
        var tw2: Tweenie = this.tw;
        var var14: (Void -> Dynamic) = () -> this.tw_roomLeftPointX;
        if (var14 == null) {
            var15 = null;
        } else {
            var15 = () -> cast(var14(), Float);
        }
        var var16: ((Dynamic) -> Void) = (_setV) -> this.tw_roomLeftPointX = cast(_setV, Int);
        var17 = var16;
        var var39: Int = Std.int(var32 - 15.0);
        var var19: TType = TType.TEaseOut;
        var _tween: Tween = tw2.create_(var15, var17, null, var39, var19, 200.0);
        if (this.spr != null) {
            var43 = this.spr.x;
        } else {
            var43 = (this.cx + this.xr) * 24.0;
        }
        var tw3: Tweenie = this.tw;
        var var52: (Void -> Dynamic) = () -> this.tw_roomRightPointX;
        if (var52 == null) {
            var53 = null;
        } else {
            var53 = () -> cast(var52(), Float);
        }
        var var54: ((Dynamic) -> Void) = (_setV) -> this.tw_roomRightPointX = cast(_setV, Int);
        var55 = var54;
        var var57: Int = Std.int(var43 + 15.0);
        var var59: TType = TType.TEaseOut;
        _tween = tw3.create_(var53, var55, null, var57, var59, 200.0);
        if (this.spr != null) {
            var65 = this.spr.y;
        } else {
            var65 = (this.cy + this.yr) * 24.0;
        }
        var var74: Float = var65 - this.hei / 4.0;
        var tw4: Tweenie = this.tw;
        var var76: (Void -> Dynamic) = () -> this.tw_roomTopLeftPointY;
        if (var76 == null) {
            var77 = null;
        } else {
            var77 = () -> cast(var76(), Float);
        }
        var var78: ((Dynamic) -> Void) = (_setV) -> this.tw_roomTopLeftPointY = cast(_setV, Int);
        var79 = var78;
        var var81: Int = Std.int(var74);
        var var83: TType = TType.TEaseOut;
        _tween = tw4.create_(var77, var79, null, var81, var83, 200.0);
        if (this.spr != null) {
            var89 = this.spr.y;
        } else {
            var89 = (this.cy + this.yr) * 24.0;
        }
        var var98: Float = var89 - this.hei / 4.0;
        var tw5: Tweenie = this.tw;
        var var100: (Void -> Dynamic) = () -> this.tw_roomTopRightPointY;
        if (var100 == null) {
            var101 = null;
        } else {
            var101 = () -> cast(var100(), Float);
        }
        var var102: ((Dynamic) -> Void) = (_setV) -> this.tw_roomTopRightPointY = cast(_setV, Int);
        var103 = var102;
        var var105: Int = Std.int(var98);
        var var107: TType = TType.TEaseOut;
        _tween = tw5.create_(var101, var103, null, var105, var107, 200.0);
        _tween.end(() -> this.removeLigament_exe());
    }

    public function removeLigament_exe(): Void {
        if (this.ligamentsLeft1 != null) {
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsLeft1) {
                e = e_it;
                if (e != null) {
                    e.dispose();
                }
            }
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsRight1) {
                e = e_it;
                if (e != null) {
                    e.dispose();
                }
            }
            var e: tool.BrambleLigament = null;
            for (e_it in this.ligamentsLeft2) {
                e = e_it;
                if (e != null) {
                    e.dispose();
                }
            }
            for (e in this.ligamentsRight2) {
                if (e != null) {
                    e.dispose();
                }
            }
            var ligamentSb2: HSpriteBatch = this.ligamentSb;
            if (ligamentSb2 != null && ligamentSb2.parent != null) {
                ligamentSb2.parent.removeChild(ligamentSb2);
            }
            this.ligamentSb = null;
            this.ligamentsLeft1 = null;
            this.ligamentsRight1 = null;
            this.ligamentsLeft2 = null;
            this.ligamentsRight2 = null;
        }
    }

    public override function preUpdate(): Void {
        var var3: Float;
        var var20: Float;
        var var32: Float;
        var var43: Float;
        super.preUpdate();
        if (!this.isLigamentRemoval && this.upLigamentFromSource) {
            if (this.leftLigamentAttacked) {
                if (this.spr != null) {
                    var3 = this.spr.x;
                } else {
                    var3 = (this.cx + this.xr) * 24.0;
                }
                this.tw_roomLeftPointX = Std.int(var3 - 5.0);
                if (this.spr != null) {
                    var20 = this.spr.y;
                } else {
                    var20 = (this.cy + this.yr) * 24.0;
                }
                this.tw_roomTopLeftPointY = Std.int(var20 - this.hei / 4.0);
            } else {
                if (this.rightLigamentAttacked) {
                    if (this.spr != null) {
                        var32 = this.spr.x;
                    } else {
                        var32 = (this.cx + this.xr) * 24.0;
                    }
                    this.tw_roomRightPointX = Std.int(var32 + 5.0);
                    if (this.spr != null) {
                        var43 = this.spr.y;
                    } else {
                        var43 = (this.cy + this.yr) * 24.0;
                    }
                    this.tw_roomTopRightPointY = Std.int(var43 - this.hei / 4.0);
                }
            }
        }
    }

    public function addLigament(): Void {
        var var8: Room;
        var var10: LevelMap;
        var var78: Float;
        var var88: Float;
        var var98: Float;
        var var108: Float;
        var var20: (Void -> Float);
        var var22: ((Float) -> Void);
        var var120: (Void -> Float);
        var var122: ((Float) -> Void);
        var var132: (Void -> Float);
        var var134: ((Float) -> Void);
        var var144: (Void -> Float);
        var var146: ((Float) -> Void);
        var e: tool.BrambleLigament;
        var e1: tool.BrambleLigament;
        var e11: tool.BrambleLigament;
        var n2: Int = 0;
        this.leftLigamentAttacked = false;
        this.rightLigamentAttacked = false;
        this.upLigamentFromSource = false;
        this.isLigamentRemoval = false;
        this.roomLeftPointX = Std.int(this.roomOffsetX * 24);
        var roomOffsetX2: Float = this.roomOffsetX;
        if (this._level == null) {
            var8 = null;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var8 = var10.getRoomAt(this.cx, this.cy);
        }
        this.roomRightPointX = Std.int((roomOffsetX2 + var8.wid / 1.75) * 24.0);
        this.roomTopPointY = Std.int((this.roomOffsetY + 1) * 24);
        if (this.spr != null) {
            var78 = this.spr.x;
        } else {
            var78 = (this.cx + this.xr) * 24.0;
        }
        this.tw_roomLeftPointX = Std.int(var78 - 15.0);
        if (this.spr != null) {
            var88 = this.spr.x;
        } else {
            var88 = (this.cx + this.xr) * 24.0;
        }
        this.tw_roomRightPointX = Std.int(var88 + 15.0);
        if (this.spr != null) {
            var98 = this.spr.y;
        } else {
            var98 = (this.cy + this.yr) * 24.0;
        }
        this.tw_roomTopLeftPointY = Std.int(var98 - this.hei);
        if (this.spr != null) {
            var108 = this.spr.y;
        } else {
            var108 = (this.cy + this.yr) * 24.0;
        }
        this.tw_roomTopRightPointY = Std.int(var108 - this.hei);
        var tw2: Tweenie = this.tw;
        var var19: (Void -> Dynamic) = () -> this.tw_roomLeftPointX;
        if (var19 == null) {
            var20 = null;
        } else {
            var20 = () -> cast(var19(), Float);
        }
        var var21: ((Dynamic) -> Void) = (_setV) -> this.tw_roomLeftPointX = cast(_setV, Int);
        var22 = var21;
        var _tween: Tween = tw2.create_(var20, var22, null, this.roomLeftPointX, TType.TEaseOut, 400.0);
        var tw3: Tweenie = this.tw;
        var var119: (Void -> Dynamic) = () -> this.tw_roomRightPointX;
        if (var119 == null) {
            var120 = null;
        } else {
            var120 = () -> cast(var119(), Float);
        }
        var var121: ((Dynamic) -> Void) = (_setV) -> this.tw_roomRightPointX = cast(_setV, Int);
        var122 = var121;
        _tween = tw3.create_(var120, var122, null, this.roomRightPointX, TType.TEaseOut, 400.0);
        var tw4: Tweenie = this.tw;
        var var131: (Void -> Dynamic) = () -> this.tw_roomTopLeftPointY;
        if (var131 == null) {
            var132 = null;
        } else {
            var132 = () -> cast(var131(), Float);
        }
        var var133: ((Dynamic) -> Void) = (_setV) -> this.tw_roomTopLeftPointY = cast(_setV, Int);
        var134 = var133;
        _tween = tw4.create_(var132, var134, null, this.roomTopPointY, TType.TEaseOut, 400.0);
        var tw5: Tweenie = this.tw;
        var var143: (Void -> Dynamic) = () -> this.tw_roomTopRightPointY;
        if (var143 == null) {
            var144 = null;
        } else {
            var144 = () -> cast(var143(), Float);
        }
        var var145: ((Dynamic) -> Void) = (_setV) -> this.tw_roomTopRightPointY = cast(_setV, Int);
        var146 = var145;
        _tween = tw5.create_(var144, var146, null, this.roomTopPointY, TType.TEaseOut, 400.0);
        if (this.ligamentsLeft1 == null) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            if (assetsGameElements.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.ligamentSb = new HSpriteBatch(assetsGameElements.pages[0], null);
            this.ligamentSb.hasRotationScale = true;
            this._level.scroller.addChildAt(this.ligamentSb, Const.DP_ROOM_WALLS_FX);
            this.ligamentsLeft1 = ([] : Array<tool.BrambleLigament>);
            this.ligamentsLeft2 = ([] : Array<tool.BrambleLigament>);
            this.ligamentsLeft3 = ([] : Array<tool.BrambleLigament>);
            var n: Int = 4;
            for (i in 0...n) {
                e = new tool.BrambleLigament(this.ligamentSb, 14 + i, 0.8 + Math.random() * 0.19999999999999996, 1);
                e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                this.ligamentsLeft1.push(e);
            }
            n = 4;
            for (i in 0...n) {
                e1 = new tool.BrambleLigament(this.ligamentSb, 10 + i, 0.8 + Math.random() * 0.19999999999999996, 2);
                e1.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e1.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e1.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                this.ligamentsLeft2.push(e1);
            }
            n = 4;
            for (i in 0...n) {
                e11 = new tool.BrambleLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, 3);
                e11.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e11.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e11.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                this.ligamentsLeft3.push(e11);
            }
            this.ligamentsRight1 = ([] : Array<tool.BrambleLigament>);
            this.ligamentsRight2 = ([] : Array<tool.BrambleLigament>);
            this.ligamentsRight3 = ([] : Array<tool.BrambleLigament>);
            n = 4;
            for (i in 0...n) {
                e = new tool.BrambleLigament(this.ligamentSb, 14 + i, 0.8 + Math.random() * 0.19999999999999996, 1);
                e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                this.ligamentsRight1.push(e);
            }
            var n1: Int = 4;
            for (i in 0...n1) {
                e1 = new tool.BrambleLigament(this.ligamentSb, 10 + i, 0.8 + Math.random() * 0.19999999999999996, 2);
                e1.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e1.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e1.curveDist = 70.0 + 30 * i / (n1 - 1) + Math.random() * 15.0;
                this.ligamentsRight2.push(e1);
            }
            for (i in 0...n2) {
                e11 = new tool.BrambleLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, 3);
                e11.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e11.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e11.curveDist = 70.0 + 30 * i / (4 - 1) + Math.random() * 15.0;
                this.ligamentsRight3.push(e11);
            }
        }
    }

    public function hoe(nbLoop: Int, speed: Float): Void {
        var var3: Float;
        var distC: Float;
        var var61: Float;
        var var64: Float;
        var var12: Float;
        var var17: LevelMap;
        var var81: LevelMap;
        var cx2: Int;
        var var84: Int;
        var yr2: Float;
        var var21: LevelMap;
        var groundYr: Float;
        var var27: Bool;
        var var109: LevelMap;
        var var111: Int;
        var var112: Int;
        var var128: Bool;
        var dx2: Float;
        var dx3: Float;
        var var201: String;
        var var210: LevelMap;
        var var213: LevelMap;
        var cx3: Int;
        var var218: Int;
        var yr3: Float;
        var var238: LevelMap;
        var var272: Bool;
        var var252: LevelMap;
        var var254: Int;
        var var255: Int;
        var var283: Int;
        var var300: Int;
        if (this.looped) {
            var3 = this.maxSpeed;
        } else {
            var3 = speed;
        }
        this.currentSpeed = var3;
        this.currentNbLoop = nbLoop;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            distC = 99999.0;
        } else {
            if (aTarget2 == null) {
                var61 = 99999.0;
            } else {
                var64 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                var12 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                var61 = var64 * var64 + var12 * var12;
            }
            distC = Math.sqrt(var61);
        }
        if (!this.onCeiling) {
            if (this._level != null) {
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                if (var17 != null) {
                    if (this._level == null) {
                        var81 = null;
                    } else {
                        var81 = this._level.map;
                    }
                    cx2 = this.cx;
                    var84 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var81.wid || var84 < 0 || var84 >= var81.hei || var81.collisions[cx2 + var84 * var81.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var21 = null;
                        } else {
                            var21 = this._level.map;
                        }
                        groundYr = var21.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var27 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var109 = null;
                                } else {
                                    var109 = this._level.map;
                                }
                                var111 = this.cx;
                                var112 = this.cy;
                                var27 = var111 >= 0 && var111 < var109.wid && var112 >= 0 && var112 < var109.hei && var109.collisions[var111 + var112 * var109.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var109 = null;
                            } else {
                                var109 = this._level.map;
                            }
                            var111 = this.cx;
                            var112 = this.cy;
                            var27 = var111 >= 0 && var111 < var109.wid && var112 >= 0 && var112 < var109.hei && var109.collisions[var111 + var112 * var109.wid] & 512 != 0;
                        } else {
                            var27 = false;
                        }
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
            var128 = !var27 && !this.isDashing;
        } else {
            var128 = true;
        }
        if (var128) {
            this.cancelCeilingWalk();
        }
        if (this.isBuried) {
            this.unBuried();
            return;
        }
        if (this.nbHoe >= nbLoop) {
            this.nbHoe = 0;
            this.move.stop();
            this.nextStep(null);
            return;
        }
        if (this.spawnCarn && this.leftCarn && this.rightCarn) {
            this.spawnCarn = false;
        }
        if (this.aTarget != null && !super.hasSkillCharging() && !this.cd.fastCheck.exists(2004877312) && this.action != en.mob.boss.BossAction.Dashing && !this.cd.fastCheck.exists(2017460224) && !this.isDashing && this.spawnCarn == false && this.midRangeMax < distC) {
            this.move.stop();
            if (this.aTarget.cx < this.cx) {
                if (-0.6 * this.currentSpeed < this.dx) {
                    dx2 = this.dx;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.dx = dx2 - cast(this._infos.props.speed, Float) * Math.max(1.0, this.currentSpeed / 4.0);
                }
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                this.dir = -1;
            }
            if (this.cx < this.aTarget.cx) {
                if (this.dx < 0.6 * this.currentSpeed) {
                    dx3 = this.dx;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.dx = dx3 + cast(this._infos.props.speed, Float) * Math.max(1.0, this.currentSpeed / 4.0);
                }
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                this.dir = 1;
            }
            this.action = en.mob.boss.BossAction.Run;
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var201 = anim.stack[0].group;
            } else {
                var201 = null;
            }
            if (var201 != "run") {
                this.spr.get_anim().play("run", null, null).loop(null);
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var210 = null;
            } else {
                var210 = this._level.map;
            }
            if (var210 != null) {
                if (this._level == null) {
                    var213 = null;
                } else {
                    var213 = this._level.map;
                }
                cx3 = this.cx;
                var218 = this.cy + 1;
                if (cx3 < 0 || cx3 >= var213.wid || var218 < 0 || var218 >= var213.hei || var213.collisions[cx3 + var218 * var213.wid] & 1 != 0) {
                    yr3 = this.yr;
                    if (this._level == null) {
                        var238 = null;
                    } else {
                        var238 = this._level.map;
                    }
                    var12 = var238.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr3 >= var12 && this.dy == 0.0) {
                        var272 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var252 = null;
                            } else {
                                var252 = this._level.map;
                            }
                            var254 = this.cx;
                            var255 = this.cy;
                            var272 = var254 >= 0 && var254 < var252.wid && var255 >= 0 && var255 < var252.hei && var252.collisions[var254 + var255 * var252.wid] & 512 != 0;
                        } else {
                            var272 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var252 = null;
                        } else {
                            var252 = this._level.map;
                        }
                        var254 = this.cx;
                        var255 = this.cy;
                        var272 = var254 >= 0 && var254 < var252.wid && var255 >= 0 && var255 < var252.hei && var252.collisions[var254 + var255 * var252.wid] & 512 != 0;
                    } else {
                        var272 = false;
                    }
                }
            } else {
                var272 = false;
            }
        } else {
            var272 = false;
        }
        if (var272 && this.aTarget != null && this.aTarget.life > 0 && !super.hasSkillCharging() && !this.isDashing && this.midRangeMax >= distC) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir2: Int = this.dir;
            if (gameHero == null) {
                var283 = this.dir;
            } else {
                var283 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (dir2 != var283 && !this.spawnCarn) {
                var300 = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var300) {
                    this.onDirChange(var300);
                }
                this.dir = var300;
            }
            this.plantAMush = false;
            if (this.looped && this.spawnCarn == false) {
                this.currentHoeNbHit = 2;
            } else {
                this.currentHoeNbHit = 1;
            }
            this.atkHoe.speedMod = this.currentSpeed;
            var oldSkill: OldSkill = super.getOldSkill("hoe");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "hoe";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            this.action = en.mob.boss.BossAction.Hoe;
        }
    }

    public function fallFloorStun(death: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var18: String;
        this.set_isHittable(false);
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1998585856);
        if (get2 == null || var32 >= get2.frames || !false) {
            if (var32 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var32;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1998585856, var32);
                    cd2.fastCheck.set(1998585856, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var55: Float = Math.ffloor(1.25 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2027945984);
        if (get3 == null || var55 >= get3.frames || !false) {
            if (var55 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var55;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(2027945984, var55);
                    cd3.fastCheck.set(2027945984, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1981808640);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        var cd5: tool.Cooldown = this.cd;
        var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(1983905792);
        if (get5 != null) {
            cd5.cdList.remove(get5);
            get5.frames = 0.0;
            cd5.fastCheck.remove(get5.k);
        }
        this.interruptSkills();
        this.cancelCeilingWalk();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var18 = anim.stack[0].group;
        } else {
            var18 = null;
        }
        if (var18 != "fall") {
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("fall", null, null).loop(null);
        }
        this.action = en.mob.boss.BossAction.Stun;
    }

    public function stunForS(duration: Float): Void {
        this.set_isHittable(true);
        if (this.onCeiling) {
            this.cancelCeilingWalk();
        } else {
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("stun", null, null).loop(null);
        }
        this.onCeiling = false;
        this.action = en.mob.boss.BossAction.Stun;
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed / 2.0;
        }
        this.lockAiS(duration / this.currentSpeed);
    }

    public function cancelCeilingWalk(): Void {
        this.offsetCamY = -144;
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().play("fall", null, null).loop(null);
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2004877312);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2006974464);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(2009071616);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        this.removeLigaments();
        this.dx = 0.0;
        this.dy = 0.0;
        this.onCeilingPitchFork = false;
        this.gravity = 0.065 * 2.0;
        this.hasGravity = true;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
    }

    public override function onTouchGround(): Void {
        var var5: String;
        var oldSkill: OldSkill;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var268: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var fx2: Fx;
        var var290: Float;
        var oldSkill2: OldSkill;
        var cdInst: tool.Cooldown.CdInst;
        if (this.tryToPreventDeathBool) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var5 = anim.stack[0].group;
            } else {
                var5 = null;
            }
            if (var5 != "death") {
                this.spr.get_anim().play("death", null, null).stopOnLastFrame();
            }
            return;
        }
        super.onTouchGround();
        if (!this.isDashing && this.action != en.mob.boss.BossAction.Dashing) {
            if (this.affects[8].length <= 0 && this.action != en.mob.boss.BossAction.Stun || !this.cd.fastCheck.exists(2027945984)) {
                if (this.action == en.mob.boss.BossAction.Sickles && this.cd.fastCheck.exists(1990197248)) {
                    oldSkill = super.getOldSkill("stomp");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "stomp";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    this.lockAiS(super.getOldSkillInfos("stomp").coolDown);
                    cd4 = this.cd;
                    get4 = cd4.fastCheck.get(1990197248);
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                    this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    this.spr.get_anim().play("stompLand", null, null).stopOnLastFrame();
                    this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, null, null);
                    this.onCeiling = false;
                    this.onCeilingPitchFork = false;
                    this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
                    return;
                }
                if (this.action == en.mob.boss.BossAction.Sickles && !this.cd.fastCheck.exists(1988100096) && !this.sicklesFloatingAround) {
                    this.set_isHittable(true);
                    cd5 = this.cd;
                    var268 = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(1988100096);
                    if (get5 == null || var268 >= get5.frames || !false) {
                        if (var268 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var268;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1988100096, var268);
                                cd5.fastCheck.set(1988100096, cdInst2);
                                cd5.cdList.push(cdInst2);
                            }
                        }
                    }
                    fx2 = this._level.fx;
                    if (this.spr != null) {
                        var290 = this.spr.x;
                    } else {
                        var290 = (this.cx + this.xr) * 24.0;
                    }
                    fx2.mushroomAnnounce(var290, (this.cy + this.yr) * 24.0, 1.0);
                    this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 8206400, 5188388, cast 1);
                    this.spr.get_anim().stopWithStateAnims();
                    this.onCeiling = false;
                    this.onCeilingPitchFork = false;
                    oldSkill2 = super.getOldSkill("sickleAtkA");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "sickleAtkA";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    this.nbSickle++;
                }
                if (super.aiLocked() && !this.isBuried && this.action != en.mob.boss.BossAction.Shovel && this.action != en.mob.boss.BossAction.Sickles) {
                    this.set_isHittable(true);
                    this.onCeiling = false;
                    this.spr.get_anim().play("stunIdle", null, null);
                }
                return;
            }
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2027945984);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            this.stunForS(1.5);
            var gameHero: en.Hero = this._level.game.hero;
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1000, Std.int((gameHero.brutalityTier + gameHero.survivalTier + gameHero.tacticTier) / 3.0), this);
            this.spr.get_anim().play("stunIdle", null, null);
            this.onCeiling = false;
            this.onCeilingPitchFork = false;
            this.nextStep(null);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_stomp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            return;
        }
        this.bump(this.dir * -1 * 3.5, 0.0, null);
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().play("jumpLoad", null, null);
        var cd2: tool.Cooldown = this.cd;
        var var80: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2017460224);
        if (get2 == null || var80 >= get2.frames || !false) {
            if (var80 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var80;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2017460224, var80);
                    cd2.fastCheck.set(2017460224, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.action = en.mob.boss.BossAction.Run;
        this.isDashing = false;
    }

    public function bounceBackToCeiling(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.gravity = 0.0;
        this.hasGravity = false;
        this.onCeilingPitchFork = true;
        this.bump(0.0, -0.35, true);
        this.offsetCamY = -72;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2004877312);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(140509184);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        var cd4: tool.Cooldown = this.cd;
        var var49: Float = Math.ffloor(0.5 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(140509184);
        if (get4 == null || var49 >= get4.frames || !false) {
            if (var49 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var49;
                } else {
                    cdInst = new tool.Cooldown.CdInst(140509184, var49);
                    cd4.fastCheck.set(140509184, cdInst);
                    cd4.cdList.push(cdInst);
                }
            }
        }
        this.spr.get_anim().play("atkPitchforkRemoval", null, null).onEnd(this.atkPitchForkLoad);
    }

    public function atkPitchForkLoad(): Void {
        this.spr.get_anim().play("loadAtkPitchfork", null, null).loop(null);
    }

    public function jumpToCeiling(speed: Float): Void {
        var var2: Float;
        var var8: String;
        var var50: Bool;
        var var31: Bool;
        var var19: LevelMap;
        var var56: LevelMap;
        var cx2: Int;
        var var60: Int;
        var yr2: Float;
        var var22: LevelMap;
        var groundYr: Float;
        var var85: LevelMap;
        var var87: Int;
        var var88: Int;
        var cdInst: tool.Cooldown.CdInst;
        if (this.looped) {
            var2 = this.maxSpeed;
        } else {
            var2 = speed;
        }
        this.currentSpeed = var2;
        if (!this.onCeiling) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var8 = anim.stack[0].group;
            } else {
                var8 = null;
            }
            var50 = var8 != "jumpLoad";
        } else {
            var50 = false;
        }
        if (var50 && this.action != en.mob.boss.BossAction.Jump && this.action != en.mob.boss.BossAction.Vine) {
            var31 = true;
        } else {
            if (this._level != null) {
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                if (var19 != null) {
                    if (this._level == null) {
                        var56 = null;
                    } else {
                        var56 = this._level.map;
                    }
                    cx2 = this.cx;
                    var60 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var56.wid || var60 < 0 || var60 >= var56.hei || var56.collisions[cx2 + var60 * var56.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var22 = null;
                        } else {
                            var22 = this._level.map;
                        }
                        groundYr = var22.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var31 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var85 = null;
                                } else {
                                    var85 = this._level.map;
                                }
                                var87 = this.cx;
                                var88 = this.cy;
                                var31 = var87 >= 0 && var87 < var85.wid && var88 >= 0 && var88 < var85.hei && var85.collisions[var87 + var88 * var85.wid] & 512 != 0;
                            } else {
                                var31 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var85 = null;
                            } else {
                                var85 = this._level.map;
                            }
                            var87 = this.cx;
                            var88 = this.cy;
                            var31 = var87 >= 0 && var87 < var85.wid && var88 >= 0 && var88 < var85.hei && var85.collisions[var87 + var88 * var85.wid] & 512 != 0;
                        } else {
                            var31 = false;
                        }
                    }
                } else {
                    var31 = false;
                }
            } else {
                var31 = false;
            }
        }
        if (var31) {
            this.offsetCamY = -72;
            var cd2: tool.Cooldown = this.cd;
            var var112: Float = Math.ffloor(0.5 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2032140288);
            if (get2 == null || var112 >= get2.frames || !false) {
                if (var112 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var112;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2032140288, var112);
                        cd2.fastCheck.set(2032140288, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.spr.get_anim().stopWithStateAnims();
            this.dx = 0.0;
            this.action = en.mob.boss.BossAction.JumpLoad;
            var oldSkill: OldSkill = super.getOldSkill("vineAtk");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "vineAtk";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            var oldSkill2: OldSkill = super.getOldSkill("vineAtk");
            if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "vineAtk";
            }
            Std.downcast(oldSkill2, tool.skill.OldMobSkill).speedMod = this.currentSpeed;
        }
    }

    public function vineEnd(): Void {
        this.onCeiling = true;
        this.set_isHittable(true);
    }

    public function toggleVisibility(zoom: Bool = true): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var var26: (Void -> Float);
        var var28: ((Float) -> Void);
        if (!zoom) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var8: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var8 == null) {
                var9 = null;
            } else {
                var9 = () -> cast(var8(), Float);
            }
            var var10: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var11 = var10;
            tw2.create_(var9, var11, null, 1.0, null, 500.0).update(viewport2.updateSizes);
            this.extraOffsetY = 0;
        } else {
            var viewport3: Viewport = this._level.viewport;
            var defaultZoom2: Float = this.defaultZoom;
            var tw3: Tweenie = viewport3.tw;
            var var25: (Void -> Dynamic) = () -> viewport3.zoom;
            if (var25 == null) {
                var26 = null;
            } else {
                var26 = () -> cast(var25(), Float);
            }
            var var27: ((Dynamic) -> Void) = (var1) -> viewport3.set_zoom(cast(var1, Float));
            var28 = var27;
            tw3.create_(var26, var28, null, defaultZoom2, null, 500.0).update(viewport3.updateSizes);
            this.extraOffsetY = 100;
        }
    }

    public function wateringCan(nbLoop: Int, speed: Float): Void {
        var var3: Float;
        var var15: Bool;
        var var68: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var134: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var163: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var190: String;
        var cd6: tool.Cooldown;
        var var293: Float;
        var var297: Bool;
        var var302: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var fx2: Fx;
        var var327: Float;
        var var40: LevelMap;
        var oldSkill: OldSkill;
        var atkRoots: tool.skill.OldMobSkill;
        var oldSkill2: OldSkill;
        var gameHero: en.Hero;
        var var391: Float;
        var gameHero2: en.Hero;
        var var50: Bool;
        var dx2: Float;
        var spr2: HSprite;
        var spr3: HSprite;
        var dx3: Float;
        if (this.looped) {
            var3 = this.maxSpeed;
        } else {
            var3 = speed;
        }
        this.currentSpeed = var3;
        this.currentNbLoop = nbLoop;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("wateringCan");
        if (!this.onCeiling && this.action != en.mob.boss.BossAction.Vine && !this.cd.fastCheck.exists(2006974464) && !this.cd.fastCheck.exists(2027945984)) {
            var cd2: tool.Cooldown = this.cd;
            var var62: Float = 2.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(2051014656)) {
                var15 = true;
            } else {
                var68 = Math.ffloor(var62 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2051014656);
                if (get2 == null || var68 >= get2.frames || !false) {
                    if (var68 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var68;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2051014656, var68);
                            cd2.fastCheck.set(2051014656, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var15 = false;
            }
            if (!var15) {
                this.toggleVisibility(true);
            }
            var cd3: tool.Cooldown = this.cd;
            var var95: Float = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2006974464);
            if (get3 == null || var95 >= get3.frames || !false) {
                if (var95 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var95;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(2006974464, var95);
                        cd3.fastCheck.set(2006974464, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this.jumpToCeiling(speed);
            return;
        }
        if (this.onCeiling && !this.cd.fastCheck.exists(2027945984) && this.aTarget != null) {
            if (!this.cd.fastCheck.exists(2009071616)) {
                cd4 = this.cd;
                var134 = Math.ffloor(cast(inf.props.duration, Float) / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(2009071616);
                if (get4 == null || var134 >= get4.frames || !false) {
                    if (var134 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var134;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(2009071616, var134);
                            cd4.fastCheck.set(2009071616, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                cd5 = this.cd;
                var163 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                get5 = cd5.fastCheck.get(2053111808);
                if (get5 == null || var163 >= get5.frames || !false) {
                    if (var163 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd5.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd5.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var163;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(2053111808, var163);
                            cd5.fastCheck.set(2053111808, cdInst4);
                            cd5.cdList.push(cdInst4);
                        }
                    }
                }
            }
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var190 = anim.stack[0].group;
            } else {
                var190 = null;
            }
            if (var190 != super.getOldSkillInfos("wateringCan").execAnim) {
                this.spr.get_anim().play(super.getOldSkillInfos("wateringCan").execAnim, null, null).loop(null);
            }
            this.gravity = 0.0;
            this.dy = 0.0;
            if (!this.cd.fastCheck.exists(2053111808)) {
                this._level.fx.waterShower((this.cx + this.xr) * 24.0 + this.dir * 20, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 55.0, 30.0, 10.0, this.waterPoisonColorLight);
                this._level.fx.waterSpout((this.cx + this.xr) * 24.0 + this.dir * 15 + 25.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 65.0, 1, this.waterPoisonColorLight);
                this._level.fx.waterSpout((this.cx + this.xr) * 24.0 + this.dir * 15 - 15.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 65.0, -1, this.waterPoisonColorLight);
                cd6 = this.cd;
                var293 = 0.5 * this.cd.baseFps;
                if (cd6.fastCheck.exists(2055208960)) {
                    var297 = true;
                } else {
                    var302 = Math.ffloor(var293 * 1000.0) / 1000.0;
                    get6 = cd6.fastCheck.get(2055208960);
                    if (get6 == null || var302 >= get6.frames || !false) {
                        if (var302 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                cd6.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd6.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var302;
                            } else {
                                cdInst5 = new tool.Cooldown.CdInst(2055208960, var302);
                                cd6.fastCheck.set(2055208960, cdInst5);
                                cd6.cdList.push(cdInst5);
                            }
                        }
                    }
                    var297 = false;
                }
                if (var297) {
                    fx2 = this._level.fx;
                    var327 = this.cx + this.xr;
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    fx2.mushSpores(var327 * 24.0, (var40.getGroundY(this.cx, this.cy) + 1) * 24, -0.5 + Math.random(), 0, 0.2);
                    oldSkill = super.getOldSkill("wateringCan");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "wateringCan";
                    }
                    atkRoots = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                    atkRoots.removeAllAreas();
                    atkRoots.addBelowRect(3.0, 10.0, cast 0, cast 1, false);
                    oldSkill2 = super.getOldSkill("wateringCan");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "wateringCan";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    this.spr.get_anim().play(super.getOldSkillInfos("wateringCan").execAnim, null, null).loop(null);
                }
                gameHero = this._level.game.hero;
                var391 = gameHero.cx + gameHero.xr - (this.cx + this.xr);
                if ((var391 < 0.0 ? -var391 : var391) < 2.0) {
                    gameHero2 = this._level.game.hero;
                    var50 = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
                } else {
                    var50 = false;
                }
                if (var50) {
                    this._level.game.hero.stopClimbing();
                }
            }
            if (this.aTarget.cx < this.cx) {
                dx2 = this.dx;
                if (-0.6 * this.currentSpeed < dx2) {
                    this.dx -= cast(inf.props.speed, Float) * (1.0 + (this.currentSpeed - 1.0) / 2.0);
                }
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.scaleX = -1.0;
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                this.dir = -1;
            }
            if (this.cx < this.aTarget.cx) {
                spr3 = this.spr;
                spr3.posChanged = true;
                spr3.scaleX = 1.0;
                dx3 = this.dx;
                if (dx3 < 0.6 * this.currentSpeed) {
                    this.dx += cast(inf.props.speed, Float) * (1.0 + (this.currentSpeed - 1.0) / 2.0);
                }
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                this.dir = 1;
            }
        }
    }

    public function pitchFork(nbLoop: Int, speed: Float): Void {
        var var3: Float;
        var var8: LevelMap;
        var var56: LevelMap;
        var cx2: Int;
        var var58: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var83: LevelMap;
        var var85: Int;
        var var86: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var37: String;
        var anim2: AnimManager;
        var var148: String;
        var var150: Bool;
        var dx2: Float;
        var spr2: HSprite;
        var spr3: HSprite;
        var dx3: Float;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var oldSkill: OldSkill;
        var oldSkill2: OldSkill;
        var cd4: tool.Cooldown;
        var var256: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.looped) {
            var3 = this.maxSpeed;
        } else {
            var3 = speed;
        }
        this.currentSpeed = var3;
        this.currentNbLoop = nbLoop;
        if (this.onCeiling) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var56 = null;
                    } else {
                        var56 = this._level.map;
                    }
                    cx2 = this.cx;
                    var58 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var56.wid || var58 < 0 || var58 >= var56.hei || var56.collisions[cx2 + var58 * var56.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var12 = null;
                        } else {
                            var12 = this._level.map;
                        }
                        groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var83 = null;
                                } else {
                                    var83 = this._level.map;
                                }
                                var85 = this.cx;
                                var86 = this.cy;
                                var21 = var85 >= 0 && var85 < var83.wid && var86 >= 0 && var86 < var83.hei && var83.collisions[var85 + var86 * var83.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var83 = null;
                            } else {
                                var83 = this._level.map;
                            }
                            var85 = this.cx;
                            var86 = this.cy;
                            var21 = var85 >= 0 && var85 < var83.wid && var86 >= 0 && var86 < var83.hei && var83.collisions[var85 + var86 * var83.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = true;
        }
        if (var21 && this.action != en.mob.boss.BossAction.Vine) {
            var cd2: tool.Cooldown = this.cd;
            var var109: Float = Math.ffloor(1.5 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2004877312);
            if (get2 == null || var109 >= get2.frames || !false) {
                if (var109 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var109;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2004877312, var109);
                        cd2.fastCheck.set(2004877312, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.jumpToCeiling(speed);
            this.onCeilingPitchFork = true;
            return;
        }
        if (this.onCeilingPitchFork && !this.cd.fastCheck.exists(2027945984) && this.aTarget != null) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var37 = anim.stack[0].group;
            } else {
                var37 = null;
            }
            if (var37 != "loadAtkPitchfork") {
                anim2 = this.spr.get_anim();
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    var148 = anim2.stack[0].group;
                } else {
                    var148 = null;
                }
                var150 = var148 != "atkPitchforkRemoval";
            } else {
                var150 = false;
            }
            if (var150) {
                this.spr.get_anim().play("loadAtkPitchfork", null, null).loop(null);
            }
            this.gravity = 0.0;
            var aTarget2: Entity = this.aTarget;
            var var167: Float = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
            if ((var167 < 0.0 ? -var167 : var167) > 1.3) {
                this.dy = 0.0;
                if (this.aTarget.cx < this.cx) {
                    dx2 = this.dx;
                    if (-0.6 * this.currentSpeed < dx2) {
                        this.dx -= 0.15 * this.currentSpeed;
                    }
                    spr2 = this.spr;
                    spr2.posChanged = true;
                    spr2.scaleX = -1.0;
                    if (this.onDirChange != null && this.dir != -1) {
                        this.onDirChange(-1);
                    }
                    this.dir = -1;
                }
                if (this.cx < this.aTarget.cx) {
                    spr3 = this.spr;
                    spr3.posChanged = true;
                    spr3.scaleX = 1.0;
                    dx3 = this.dx;
                    if (dx3 < 0.6 * this.currentSpeed) {
                        this.dx += 0.15 * this.currentSpeed;
                    }
                    if (this.onDirChange != null && this.dir != 1) {
                        this.onDirChange(1);
                    }
                    this.dir = 1;
                }
            } else {
                if (!this.cd.fastCheck.exists(2004877312)) {
                    if (this.nbPitchFork >= nbLoop) {
                        this.cancelCeilingWalk();
                        cd3 = this.cd;
                        get3 = cd3.fastCheck.get(2004877312);
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                        this.nextStep(null);
                        this.nbPitchFork = 0;
                        return;
                    }
                    oldSkill = super.getOldSkill("pitchForkAtk");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "pitchForkAtk";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    oldSkill2 = super.getOldSkill("pitchForkAtk");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "pitchForkAtk";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).speedMod = this.currentSpeed;
                    cd4 = this.cd;
                    var256 = Math.ffloor(0.8 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(2004877312);
                    if (get4 == null || var256 >= get4.frames || !false) {
                        if (var256 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var256;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(2004877312, var256);
                                cd4.fastCheck.set(2004877312, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.action = en.mob.boss.BossAction.PitchFork;
                    this.nbPitchFork++;
                }
            }
        }
    }

    public function createMushMob(): Void {
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var var44: (Void -> Float);
        var var46: ((Float) -> Void);
        var e: en.Mob = null;
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.spawnPitcher && this.nbPitchFork == 1) {
            e = this.createAlly("Pitcher", "", false);
        } else {
            e = this.createAlly("ThrowableMushroom", "", false);
            (cast e : en.mob.ThrowableMushroom).fromBoss = true;
            (cast e : en.mob.ThrowableMushroom).gardener = this;
        }
        this.mobs.push(e);
        if (e != null) {
            e.sprScaleX = 0.0;
            e.sprScaleY = 0.0;
        }
        var tw2: Tweenie = this.tw;
        var var16: (Void -> Dynamic) = () -> e.sprScaleX;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (_setV) -> e.sprScaleX = cast(_setV, Float);
        var19 = var18;
        var _tween: Tween = tw2.create_(var17, var19, null, 1.0, TType.TElasticEnd, 400.0);
        var tw3: Tweenie = this.tw;
        var var43: (Void -> Dynamic) = () -> e.sprScaleY;
        if (var43 == null) {
            var44 = null;
        } else {
            var44 = () -> cast(var43(), Float);
        }
        var var45: ((Dynamic) -> Void) = (_setV) -> e.sprScaleY = cast(_setV, Float);
        var46 = var45;
        _tween = tw3.create_(var44, var46, null, 1.0, TType.TElasticEnd, 400.0);
        this._level.fx.chargeSemiCircle(e.cx, e.cy, 1.0, 1.0, 11218261);
    }

    public function sickles(nbLoop: Int, speed: Float): Void {
        var var7: LevelMap;
        var var62: LevelMap;
        var cx2: Int;
        var var65: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var88: LevelMap;
        var var90: Int;
        var var91: Int;
        var var109: Float;
        var spr2: HSprite;
        var spr3: HSprite;
        var var158: LevelMap;
        var var161: LevelMap;
        var cx3: Int;
        var var166: Int;
        var yr3: Float;
        var var186: LevelMap;
        var groundYr2: Float;
        var var34: Bool;
        var var198: LevelMap;
        var var200: Int;
        var var201: Int;
        var anim: AnimManager;
        var var37: String;
        var var224: Bool;
        var var235: LevelMap;
        var var238: LevelMap;
        var cx4: Int;
        var var243: Int;
        var yr4: Float;
        var var263: LevelMap;
        var groundYr3: Float;
        var var46: Bool;
        var var274: LevelMap;
        var var276: Int;
        var var277: Int;
        var anim2: AnimManager;
        var var306: String;
        var var308: Bool;
        var var319: LevelMap;
        var var322: LevelMap;
        var cx5: Int;
        var var327: Int;
        var yr5: Float;
        var var347: LevelMap;
        var groundYr4: Float;
        var var378: Bool;
        var var358: LevelMap;
        var var360: Int;
        var var361: Int;
        var cd2: tool.Cooldown;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var anim3: AnimManager;
        var var425: String;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var494: LevelMap;
        var var497: LevelMap;
        var cx6: Int;
        var var502: Int;
        var yr6: Float;
        var var522: LevelMap;
        var var555: Bool;
        var var535: LevelMap;
        var var537: Int;
        var var538: Int;
        var cd5: tool.Cooldown;
        var var576: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var oldSkill: OldSkill;
        if (this.nbSickle >= nbLoop) {
            if (this._level != null) {
                if (this._level == null) {
                    var7 = null;
                } else {
                    var7 = this._level.map;
                }
                if (var7 != null) {
                    if (this._level == null) {
                        var62 = null;
                    } else {
                        var62 = this._level.map;
                    }
                    cx2 = this.cx;
                    var65 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var62.wid || var65 < 0 || var65 >= var62.hei || var62.collisions[cx2 + var65 * var62.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var88 = null;
                                } else {
                                    var88 = this._level.map;
                                }
                                var90 = this.cx;
                                var91 = this.cy;
                                var21 = var90 >= 0 && var90 < var88.wid && var91 >= 0 && var91 < var88.hei && var88.collisions[var90 + var91 * var88.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var88 = null;
                            } else {
                                var88 = this._level.map;
                            }
                            var90 = this.cx;
                            var91 = this.cy;
                            var21 = var90 >= 0 && var90 < var88.wid && var91 >= 0 && var91 < var88.hei && var88.collisions[var90 + var91 * var88.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            this.nbSickle = 0;
            this.nextStep(false);
            return;
        }
        if (this.looped) {
            var109 = this.maxSpeed;
        } else {
            var109 = speed;
        }
        this.currentSpeed = var109;
        this.currentNbLoop = nbLoop;
        if (this.isBuried) {
            this.unBuried();
            return;
        }
        var distCx: Float = Math.abs(this.mainRoomCenterX + this.roomOffsetX - this.cx);
        if (distCx > 2.0 && !this.cd.fastCheck.exists(2040528896) && !this.cd.fastCheck.exists(2040528896) && !this.cd.fastCheck.exists(2042626048)) {
            if (this.mainRoomCenterX + this.roomOffsetX < this.cx) {
                if (-0.6 * this.currentSpeed < this.dx) {
                    this.dx -= 0.15 * this.currentSpeed;
                }
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.scaleX = -1.0;
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                this.dir = -1;
            }
            if (this.cx < this.mainRoomCenterX + this.roomOffsetX) {
                spr3 = this.spr;
                spr3.posChanged = true;
                spr3.scaleX = 1.0;
                if (this.dx < 0.6 * this.currentSpeed) {
                    this.dx += 0.15 * this.currentSpeed;
                }
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                this.dir = 1;
            }
            this.action = en.mob.boss.BossAction.Sickles;
            if (this._level != null) {
                if (this._level == null) {
                    var158 = null;
                } else {
                    var158 = this._level.map;
                }
                if (var158 != null) {
                    if (this._level == null) {
                        var161 = null;
                    } else {
                        var161 = this._level.map;
                    }
                    cx3 = this.cx;
                    var166 = this.cy + 1;
                    if (cx3 < 0 || cx3 >= var161.wid || var166 < 0 || var166 >= var161.hei || var161.collisions[cx3 + var166 * var161.wid] & 1 != 0) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var186 = null;
                        } else {
                            var186 = this._level.map;
                        }
                        groundYr2 = var186.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= groundYr2 && this.dy == 0.0) {
                            var34 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var198 = null;
                                } else {
                                    var198 = this._level.map;
                                }
                                var200 = this.cx;
                                var201 = this.cy;
                                var34 = var200 >= 0 && var200 < var198.wid && var201 >= 0 && var201 < var198.hei && var198.collisions[var200 + var201 * var198.wid] & 512 != 0;
                            } else {
                                var34 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var198 = null;
                            } else {
                                var198 = this._level.map;
                            }
                            var200 = this.cx;
                            var201 = this.cy;
                            var34 = var200 >= 0 && var200 < var198.wid && var201 >= 0 && var201 < var198.hei && var198.collisions[var200 + var201 * var198.wid] & 512 != 0;
                        } else {
                            var34 = false;
                        }
                    }
                } else {
                    var34 = false;
                }
            } else {
                var34 = false;
            }
            if (var34) {
                anim = this.spr.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    var37 = anim.stack[0].group;
                } else {
                    var37 = null;
                }
                var224 = var37 != "run";
            } else {
                var224 = false;
            }
            if (var224) {
                this.cy = this.roomFloorY;
                this.spr.get_anim().play("run", null, null).loop(null);
            } else {
                if (this._level != null) {
                    if (this._level == null) {
                        var235 = null;
                    } else {
                        var235 = this._level.map;
                    }
                    if (var235 != null) {
                        if (this._level == null) {
                            var238 = null;
                        } else {
                            var238 = this._level.map;
                        }
                        cx4 = this.cx;
                        var243 = this.cy + 1;
                        if (cx4 < 0 || cx4 >= var238.wid || var243 < 0 || var243 >= var238.hei || var238.collisions[cx4 + var243 * var238.wid] & 1 != 0) {
                            yr4 = this.yr;
                            if (this._level == null) {
                                var263 = null;
                            } else {
                                var263 = this._level.map;
                            }
                            groundYr3 = var263.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr4 >= groundYr3 && this.dy == 0.0) {
                                var46 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var274 = null;
                                    } else {
                                        var274 = this._level.map;
                                    }
                                    var276 = this.cx;
                                    var277 = this.cy;
                                    var46 = var276 >= 0 && var276 < var274.wid && var277 >= 0 && var277 < var274.hei && var274.collisions[var276 + var277 * var274.wid] & 512 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var274 = null;
                                } else {
                                    var274 = this._level.map;
                                }
                                var276 = this.cx;
                                var277 = this.cy;
                                var46 = var276 >= 0 && var276 < var274.wid && var277 >= 0 && var277 < var274.hei && var274.collisions[var276 + var277 * var274.wid] & 512 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = false;
                    }
                } else {
                    var46 = false;
                }
                if (var46 == false) {
                    anim2 = this.spr.get_anim();
                    if (!anim2.destroyed && anim2.stack.length > 0) {
                        var306 = anim2.stack[0].group;
                    } else {
                        var306 = null;
                    }
                    var308 = var306 != "fall";
                } else {
                    var308 = false;
                }
                if (var308) {
                    this.spr.get_anim().play("fall", null, null).loop(null);
                }
            }
        } else {
            if (this._level != null) {
                if (this._level == null) {
                    var319 = null;
                } else {
                    var319 = this._level.map;
                }
                if (var319 != null) {
                    if (this._level == null) {
                        var322 = null;
                    } else {
                        var322 = this._level.map;
                    }
                    cx5 = this.cx;
                    var327 = this.cy + 1;
                    if (cx5 < 0 || cx5 >= var322.wid || var327 < 0 || var327 >= var322.hei || var322.collisions[cx5 + var327 * var322.wid] & 1 != 0) {
                        yr5 = this.yr;
                        if (this._level == null) {
                            var347 = null;
                        } else {
                            var347 = this._level.map;
                        }
                        groundYr4 = var347.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr5 >= groundYr4 && this.dy == 0.0) {
                            var378 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var358 = null;
                                } else {
                                    var358 = this._level.map;
                                }
                                var360 = this.cx;
                                var361 = this.cy;
                                var378 = var360 >= 0 && var360 < var358.wid && var361 >= 0 && var361 < var358.hei && var358.collisions[var360 + var361 * var358.wid] & 512 != 0;
                            } else {
                                var378 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var358 = null;
                            } else {
                                var358 = this._level.map;
                            }
                            var360 = this.cx;
                            var361 = this.cy;
                            var378 = var360 >= 0 && var360 < var358.wid && var361 >= 0 && var361 < var358.hei && var358.collisions[var360 + var361 * var358.wid] & 512 != 0;
                        } else {
                            var378 = false;
                        }
                    }
                } else {
                    var378 = false;
                }
            } else {
                var378 = false;
            }
            if (var378) {
                if (!this.cd.fastCheck.exists(2040528896) && !this.sicklesFloatingAround) {
                    cd2 = this.cd;
                    var49 = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0);
                    var49 /= 1000.0;
                    get2 = cd2.fastCheck.get(2040528896);
                    if (get2 == null || var49 >= get2.frames || !false) {
                        if (var49 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var49;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(2040528896, var49);
                                cd2.fastCheck.set(2040528896, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    this.spr.get_anim().play("jumpLoad", null, null).loop(null);
                }
                anim3 = this.spr.get_anim();
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    var425 = anim3.stack[0].group;
                } else {
                    var425 = null;
                }
                if (var425 == "jumpLoad" && !this.cd.fastCheck.exists(2044723200) && !this.sicklesFloatingAround) {
                    cd3 = this.cd;
                    var49 = Math.ffloor(0.4 / this.currentSpeed * this.cd.baseFps * 1000.0);
                    var49 /= 1000.0;
                    get3 = cd3.fastCheck.get(2044723200);
                    if (get3 == null || var49 >= get3.frames || !false) {
                        if (var49 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var49;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(2044723200, var49);
                                cd3.fastCheck.set(2044723200, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    cd4 = this.cd;
                    var49 = Math.ffloor(0.7 / this.currentSpeed * this.cd.baseFps * 1000.0);
                    var49 /= 1000.0;
                    get4 = cd4.fastCheck.get(2046820352);
                    if (get4 == null || var49 >= get4.frames || !false) {
                        if (var49 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var49;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(2046820352, var49);
                                cd4.fastCheck.set(2046820352, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    this.spr.get_anim().play("jump", null, null);
                    this.gravity = 0.0;
                    this.hasGravity = false;
                    this.bump(0.0, -0.5, true);
                }
            } else {
                if (this._level != null) {
                    if (this._level == null) {
                        var494 = null;
                    } else {
                        var494 = this._level.map;
                    }
                    if (var494 != null) {
                        if (this._level == null) {
                            var497 = null;
                        } else {
                            var497 = this._level.map;
                        }
                        cx6 = this.cx;
                        var502 = this.cy + 1;
                        if (cx6 < 0 || cx6 >= var497.wid || var502 < 0 || var502 >= var497.hei || var497.collisions[cx6 + var502 * var497.wid] & 1 != 0) {
                            yr6 = this.yr;
                            if (this._level == null) {
                                var522 = null;
                            } else {
                                var522 = this._level.map;
                            }
                            var49 = var522.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr6 >= var49 && this.dy == 0.0) {
                                var555 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var535 = null;
                                    } else {
                                        var535 = this._level.map;
                                    }
                                    var537 = this.cx;
                                    var538 = this.cy;
                                    var555 = var537 >= 0 && var537 < var535.wid && var538 >= 0 && var538 < var535.hei && var535.collisions[var537 + var538 * var535.wid] & 512 != 0;
                                } else {
                                    var555 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var535 = null;
                                } else {
                                    var535 = this._level.map;
                                }
                                var537 = this.cx;
                                var538 = this.cy;
                                var555 = var537 >= 0 && var537 < var535.wid && var538 >= 0 && var538 < var535.hei && var535.collisions[var537 + var538 * var535.wid] & 512 != 0;
                            } else {
                                var555 = false;
                            }
                        }
                    } else {
                        var555 = false;
                    }
                } else {
                    var555 = false;
                }
                if (var555 == false && !this.cd.fastCheck.exists(2048917504) && !this.cd.fastCheck.exists(2044723200) && !this.sicklesFloatingAround) {
                    cd5 = this.cd;
                    var576 = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(2048917504);
                    if (get5 == null || var576 >= get5.frames || !false) {
                        if (var576 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var576;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(2048917504, var576);
                                cd5.fastCheck.set(2048917504, cdInst4);
                                cd5.cdList.push(cdInst4);
                            }
                        }
                    }
                    cd6 = this.cd;
                    get6 = cd6.fastCheck.get(2046820352);
                    if (get6 != null) {
                        cd6.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd6.fastCheck.remove(get6.k);
                    }
                    this.spr.get_anim().stopWithStateAnims();
                    oldSkill = super.getOldSkill("sickleAtkB");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "sickleAtkB";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    this.gravity = 0.0;
                    this.dy = 0.0;
                    this.hasGravity = false;
                    this.nbSickle++;
                }
            }
            this.action = en.mob.boss.BossAction.Sickles;
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
    }

    public function doThrowSickle(atkData: tool.atk.AttackData, angle: Float, speed: Float): en.mob.boss.gardener.Sickle {
        var sickle: en.mob.boss.gardener.Sickle = new en.mob.boss.gardener.Sickle(this, atkData, angle, speed);
        sickle.init();
        sickle.setDepth(Const.DP_FOREGROUND);
        sickle.maxDist = (cast 11) * 1.5 * 24.0;
        return sickle;
    }

    public function sickleThrow(airSickle: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var90: Float;
        var typeof2: Type.ValueType;
        var var38: String;
        var var28: Array<Float>;
        var var105: Float;
        var var15: Float;
        var var115: Float;
        var var127: Float;
        var var140: Float;
        var var156: Float;
        var var171: Float;
        var var46: LevelMap;
        var var246: LevelMap;
        var cx2: Int;
        var var250: Int;
        var yr2: Float;
        var var49: LevelMap;
        var var296: Bool;
        var var278: LevelMap;
        var var280: Int;
        var var281: Int;
        if (!this.cd.fastCheck.exists(1986002944)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1988100096);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var cd3: tool.Cooldown = this.cd;
            var var70: Float = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1986002944);
            if (get3 == null || var70 >= get3.frames || !false) {
                if (var70 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var70;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1986002944, var70);
                        cd3.fastCheck.set(1986002944, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            this.action = en.mob.boss.BossAction.Attack;
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sickle");
            var infPower: Dynamic = inf.power;
            if (infPower == null) {
                var90 = 0.0;
            } else {
                typeof2 = Type.typeof(infPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var90 = cast(infPower, Float);
                    case TBool:
                        var90 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var25):
                        if (var25 != hl.types.ArrayBase) {
                            if (var25 != String) {
                                var90 = 0.0;
                            } else {
                                if (infPower == null) {
                                    var38 = null;
                                } else {
                                    var38 = Std.string(infPower);
                                }
                                var90 = cast(Std.parseInt("0x" + var38.substr(1, 999)), Int);
                            }
                        } else {
                            var28 = infPower;
                            if (var28.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var105 = var28[0];
                                    if (null == null) {
                                        var15 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var115 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var115;
                                        var15 = 0.9 + ((Std.int(var115) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var127 = var105 * var15;
                                    if (Type.typeof(var28[0]) == Type.ValueType.TInt) {
                                        var140 = Std.int((var127 > 0.0 ? var127 + 0.5 : (var127 < 0.0 ? var127 - 0.5 : 0.0)));
                                    } else {
                                        var140 = var127;
                                    }
                                    var90 = var140;
                                } else {
                                    var90 = var28[0];
                                }
                            } else {
                                if (false) {
                                    var90 = (var28[0] + var28[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var156 = var28[0];
                                        var90 = var156 + Math.random() * (var28[1] - var156);
                                    } else {
                                        var171 = var28[0];
                                        var15 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var15;
                                        var90 = var171 + ((Std.int(var15) & 1073741823) : Int) % 10007 / 10007.0 * (var28[1] - var171);
                                    }
                                }
                            }
                        }
                    default:
                        var90 = 0.0;
                }
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var90, null);
            var angle: Float = Math.PI / 4.0;
            if (!airSickle) {
                angle += Math.PI / 8.0;
            }
            var sickle: en.mob.boss.gardener.Sickle = this.doThrowSickle(a, angle, cast(inf.props.speed, Float));
            this.sicklesAr.push(sickle);
            angle = Math.PI * 3.0 / 4.0;
            if (!airSickle) {
                angle -= Math.PI / 8.0;
            }
            var sickle2: en.mob.boss.gardener.Sickle = this.doThrowSickle(a, angle, cast(inf.props.speed, Float));
            this.sicklesAr.push(sickle2);
            if (this.bossRushModifiers.enabled && this.bossRushModifiers.sicklesOnEveryAttack) {
                this.doThrowSickle(a, Math.PI * 5.0 / 4.0, cast(inf.props.speed, Float) * 0.8);
                this.doThrowSickle(a, Math.PI * 7.0 / 4.0, cast(inf.props.speed, Float) * 0.8);
            }
            this.sicklesFloatingAround = true;
            if (this._level != null) {
                if (this._level == null) {
                    var46 = null;
                } else {
                    var46 = this._level.map;
                }
                if (var46 != null) {
                    if (this._level == null) {
                        var246 = null;
                    } else {
                        var246 = this._level.map;
                    }
                    cx2 = this.cx;
                    var250 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var246.wid || var250 < 0 || var250 >= var246.hei || var246.collisions[cx2 + var250 * var246.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var15 = var49.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var15 && this.dy == 0.0) {
                            var296 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var278 = null;
                                } else {
                                    var278 = this._level.map;
                                }
                                var280 = this.cx;
                                var281 = this.cy;
                                var296 = var280 >= 0 && var280 < var278.wid && var281 >= 0 && var281 < var278.hei && var278.collisions[var280 + var281 * var278.wid] & 512 != 0;
                            } else {
                                var296 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var278 = null;
                            } else {
                                var278 = this._level.map;
                            }
                            var280 = this.cx;
                            var281 = this.cy;
                            var296 = var280 >= 0 && var280 < var278.wid && var281 >= 0 && var281 < var278.hei && var278.collisions[var280 + var281 * var278.wid] & 512 != 0;
                        } else {
                            var296 = false;
                        }
                    }
                } else {
                    var296 = false;
                }
            } else {
                var296 = false;
            }
            if (var296) {
                this.lockAiS(1.0);
            }
        }
    }

    public function endAirSickle(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var25: LevelMap;
        var var105: LevelMap;
        var var128: LevelMap;
        var var151: LevelMap;
        var var174: LevelMap;
        var var197: LevelMap;
        this.action = en.mob.boss.BossAction.Sickles;
        this.gravity = 0.065 * 3.0 * this.currentSpeed;
        this.hasGravity = true;
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 100.0, null);
        this.spr.get_anim().play("stomp", null, null).loop(null);
        var cd2: tool.Cooldown = this.cd;
        var var57: Float = Math.ffloor(1.25 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1990197248);
        if (get2 == null || var57 >= get2.frames || !false) {
            if (var57 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var57;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1990197248, var57);
                    cd2.fastCheck.set(1990197248, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var ox: Int = 3;
        var fx2: Fx = this._level.fx;
        var var81: Float = (this.cx + this.xr) * 24.0 + ox * 24;
        if (this._level == null) {
            var25 = null;
        } else {
            var25 = this._level.map;
        }
        fx2.diveAttack(var81, var25.getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = 2;
        var fx3: Fx = this._level.fx;
        var var103: Float = (this.cx + this.xr) * 24.0 + ox * 24;
        if (this._level == null) {
            var105 = null;
        } else {
            var105 = this._level.map;
        }
        fx3.diveAttack(var103, var105.getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = 1;
        var fx4: Fx = this._level.fx;
        var var126: Float = (this.cx + this.xr) * 24.0 + ox * 24;
        if (this._level == null) {
            var128 = null;
        } else {
            var128 = this._level.map;
        }
        fx4.diveAttack(var126, var128.getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = 0;
        var fx5: Fx = this._level.fx;
        var var149: Float = (this.cx + this.xr) * 24.0 + ox * 24;
        if (this._level == null) {
            var151 = null;
        } else {
            var151 = this._level.map;
        }
        fx5.diveAttack(var149, var151.getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = -1;
        var fx6: Fx = this._level.fx;
        var var172: Float = (this.cx + this.xr) * 24.0 + ox * 24;
        if (this._level == null) {
            var174 = null;
        } else {
            var174 = this._level.map;
        }
        fx6.diveAttack(var172, var174.getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = -2;
        var fx7: Fx = this._level.fx;
        var var195: Float = (this.cx + this.xr) * 24.0 + ox * 24;
        if (this._level == null) {
            var197 = null;
        } else {
            var197 = this._level.map;
        }
        fx7.diveAttack(var195, var197.getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
    }

    public function atkSickleReverse(s: en.mob.boss.gardener.Sickle): Void {
        this.sicklesAr.remove(s);
        if (this.sicklesAr.length == 0) {
            this.sicklesFloatingAround = false;
        }
    }

    public function sporeAtk(nbLoop: Int, speed: Float): Void {
        var var3: Float;
        var var8: LevelMap;
        var var51: LevelMap;
        var cx2: Int;
        var var53: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var77: LevelMap;
        var var79: Int;
        var var80: Int;
        var var95: Bool;
        var var103: LevelMap;
        var var106: LevelMap;
        var cx3: Int;
        var var111: Int;
        var yr3: Float;
        var var131: LevelMap;
        var groundYr2: Float;
        var var163: Bool;
        var var143: LevelMap;
        var var145: Int;
        var var146: Int;
        var cdInst: tool.Cooldown.CdInst;
        if (this.looped) {
            var3 = this.maxSpeed;
        } else {
            var3 = speed;
        }
        this.currentSpeed = var3;
        this.currentNbLoop = nbLoop;
        if (!this.onCeiling) {
            if (this._level != null) {
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
                    if (this._level == null) {
                        var51 = null;
                    } else {
                        var51 = this._level.map;
                    }
                    cx2 = this.cx;
                    var53 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var51.wid || var53 < 0 || var53 >= var51.hei || var51.collisions[cx2 + var53 * var51.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var12 = null;
                        } else {
                            var12 = this._level.map;
                        }
                        groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var77 = null;
                                } else {
                                    var77 = this._level.map;
                                }
                                var79 = this.cx;
                                var80 = this.cy;
                                var21 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var77 = null;
                            } else {
                                var77 = this._level.map;
                            }
                            var79 = this.cx;
                            var80 = this.cy;
                            var21 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
            var95 = !var21;
        } else {
            var95 = true;
        }
        if (var95) {
            this.cancelCeilingWalk();
        }
        if (this.isBuried) {
            this.unBuried();
            return;
        }
        if (!this.isBuried && !this.cd.fastCheck.exists(2015363072)) {
            if (this._level != null) {
                if (this._level == null) {
                    var103 = null;
                } else {
                    var103 = this._level.map;
                }
                if (var103 != null) {
                    if (this._level == null) {
                        var106 = null;
                    } else {
                        var106 = this._level.map;
                    }
                    cx3 = this.cx;
                    var111 = this.cy + 1;
                    if (cx3 < 0 || cx3 >= var106.wid || var111 < 0 || var111 >= var106.hei || var106.collisions[cx3 + var111 * var106.wid] & 1 != 0) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var131 = null;
                        } else {
                            var131 = this._level.map;
                        }
                        groundYr2 = var131.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= groundYr2 && this.dy == 0.0) {
                            var163 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var143 = null;
                                } else {
                                    var143 = this._level.map;
                                }
                                var145 = this.cx;
                                var146 = this.cy;
                                var163 = var145 >= 0 && var145 < var143.wid && var146 >= 0 && var146 < var143.hei && var143.collisions[var145 + var146 * var143.wid] & 512 != 0;
                            } else {
                                var163 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var143 = null;
                            } else {
                                var143 = this._level.map;
                            }
                            var145 = this.cx;
                            var146 = this.cy;
                            var163 = var145 >= 0 && var145 < var143.wid && var146 >= 0 && var146 < var143.hei && var143.collisions[var145 + var146 * var143.wid] & 512 != 0;
                        } else {
                            var163 = false;
                        }
                    }
                } else {
                    var163 = false;
                }
            } else {
                var163 = false;
            }
        } else {
            var163 = false;
        }
        if (var163 && this.mushes.length == 0) {
            this.action = en.mob.boss.BossAction.Spore;
            this.spr.get_anim().stopWithStateAnims();
            var oldSkill: OldSkill = super.getOldSkill("sporeAtk");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "sporeAtk";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            this.spr.get_anim().stack[0].speed = this.currentSpeed;
            var cd2: tool.Cooldown = this.cd;
            var var187: Float = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2015363072);
            if (get2 == null || var187 >= get2.frames || !false) {
                if (var187 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var187;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2015363072, var187);
                        cd2.fastCheck.set(2015363072, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            if (this.mushes.length != 0) {
                this.nextStep(null);
            }
        }
    }

    public function getRandFloorCx(): Int {
        var var6: Int = this.mainRoomLeftX + 3;
        return var6 + Std.random(this.mainRoomRightX - 3 - var6 + 1);
    }

    public function createSpores(): Void {
        var indexOf2: Int;
        var pickedCx: Int = this.getRandFloorCx();
        var nbSeeds: Int = 2 + Std.random(2);
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.moreSeeds > 0) {
            nbSeeds += this.bossRushModifiers.moreSeeds;
        }
        var i: Int = 0;
        while (i < nbSeeds) {
            i++;
            var gardenerSeed: en.mob.boss.gardener.GardenerSeed = new en.mob.boss.gardener.GardenerSeed(this, this.cx, this.cy - 3);
            gardenerSeed.init();
            var seed: en.mob.boss.gardener.GardenerSeed = gardenerSeed;
            if (this.mushesCx.length > 0) {
                while (this.mushesCx.indexOf(pickedCx, null) != -1) {
                    indexOf2 = this.mushesCx.indexOf(pickedCx - 1, null);
                    if (indexOf2 == -1 || this.mushesCx.indexOf(pickedCx + 1, null) == -1) {
                        break;
                    }
                    pickedCx = this.getRandFloorCx();
                }
            }
            seed.startLaunch(pickedCx);
            this.mushesCx.push(pickedCx - 1);
            this.mushesCx.push(pickedCx);
            this.mushesCx.push(pickedCx + 1);
            this.seeds.push(seed);
        }
    }

    public function shovel(nbLoop: Int, speed: Float): Void {
        var var3: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var30: Bool;
        var var127: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var188: Float;
        var var42: en.mob.boss.gardener.Mushroom;
        var distXFirstMush: Float;
        var cd4: tool.Cooldown;
        var var220: Float;
        var var43: Bool;
        var var227: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var277: Float;
        var oldSkill: OldSkill;
        var var386: tool.Cooldown;
        var var399: Float;
        var var403: tool.Cooldown.CdInst;
        var var413: tool.Cooldown.CdInst;
        var var425: Float;
        var var437: HSprite;
        var var451: HSprite;
        if (this.looped) {
            var3 = this.maxSpeed;
        } else {
            var3 = speed;
        }
        this.currentSpeed = var3;
        this.currentNbLoop = nbLoop;
        if (!this.isBuried && !this.cd.fastCheck.exists(2034237440) && !this.cd.fastCheck.exists(1994391552) && this.action != en.mob.boss.BossAction.ShovelAtk && this.action != en.mob.boss.BossAction.ShovelUp && this.action != en.mob.boss.BossAction.ShovelAppear) {
            this.action = en.mob.boss.BossAction.Shovel;
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("shovelBurry", null, null).stopOnLastFrame();
            this.spr.get_anim().stack[0].speed = cast(super.getOldSkillInfos("shovelBurry").chargeAnimSpd, Float) * this.currentSpeed;
            var cd2: tool.Cooldown = this.cd;
            var var87: Float = Math.ffloor(cast(super.getOldSkillInfos("shovelBurry").execAnimSpd, Float) / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2034237440);
            if (get2 == null || var87 >= get2.frames || !false) {
                if (var87 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var87;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2034237440, var87);
                        cd2.fastCheck.set(2034237440, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            return;
        }
        if (!this.isBuried && this.cd.fastCheck.exists(2034237440) && !this.cd.fastCheck.exists(1992294400)) {
            this.spr.get_anim().resumeCurrentAnim();
            var cd3: tool.Cooldown = this.cd;
            var var120: Float = 0.75 * this.cd.baseFps;
            if (cd3.fastCheck.exists(2036334592)) {
                var30 = true;
            } else {
                var127 = Math.ffloor(var120 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(2036334592);
                if (get3 == null || var127 >= get3.frames || !false) {
                    if (var127 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var127;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(2036334592, var127);
                            cd3.fastCheck.set(2036334592, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
                var30 = false;
            }
            if (!var30) {
                this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_burry.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(2034237440);
            if (get4 == null) {
                var188 = 0.0;
            } else {
                var188 = get4.frames;
            }
            if (var188 / this.cd.baseFps < 1.0 / this.currentSpeed && this.mushes.length > 0) {
                var42 = this.mushes[0];
                distXFirstMush = ((var42.cx + var42.xr) * 24.0 - (this.cx + this.xr) * 24.0) / 100.0;
                this.dx = distXFirstMush;
                cd4 = this.cd;
                var220 = 0.25 * this.cd.baseFps;
                if (cd4.fastCheck.exists(2038431744)) {
                    var43 = true;
                } else {
                    var227 = Math.ffloor(var220 * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(2038431744);
                    if (get5 == null || var227 >= get5.frames || !false) {
                        if (var227 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var227;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(2038431744, var227);
                                cd4.fastCheck.set(2038431744, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    var43 = false;
                }
                if (!var43) {
                    this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_shovelDig.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                }
            }
            var get6: tool.Cooldown.CdInst = this.cd.fastCheck.get(2034237440);
            if (get6 == null) {
                var277 = 0.0;
            } else {
                var277 = get6.frames;
            }
            if (var277 / this.cd.baseFps < 0.3 / this.currentSpeed) {
                this.isBuried = true;
                this.set_isHittable(false);
            }
        } else {
            if (this.isBuried) {
                if (this.mushes.length > 0) {
                    if (!this.mushes[0].willBeThrown && !this.cd.fastCheck.exists(1994391552)) {
                        this.action = en.mob.boss.BossAction.ShovelUp;
                        this.spr.get_anim().stopWithStateAnims();
                        this.mushes[0].willBeThrown = true;
                        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_digUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        oldSkill = super.getOldSkill("shovelUp");
                        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "shovelUp";
                        }
                        Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        if (!this.cd.fastCheck.exists(2011168768) && !this.cd.fastCheck.exists(2019557376) && !this.cd.fastCheck.exists(2013265920) && !super.isChargingSkill("shovel") && this.action != en.mob.boss.BossAction.ShovelAppear && this.action != en.mob.boss.BossAction.ShovelAtk) {
                            if (this.nbShovel >= nbLoop) {
                                this.nbShovel = 0;
                                this.nextStep(null);
                                return;
                            }
                            this.action = en.mob.boss.BossAction.ShovelAppear;
                            this.nbShovel++;
                            this.set_isHittable(true);
                            super.setAffectResist(15, 1.0);
                            super.setAffectResist(23, 1.0);
                            super.setAffectResist(46, 1.0);
                            super.setAffectResist(133, 1.0);
                            super.setAffectResist(93, 1.0);
                            super.setAffectResist(9, 1.0);
                            var386 = this.cd;
                            var399 = Math.ffloor(super.getOldSkillInfos("shovelAppear").coolDown / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
                            var403 = var386.fastCheck.get(2011168768);
                            if (var403 == null || var399 >= var403.frames || !false) {
                                if (var399 <= 0.0 && var403 != null) {
                                    if (var403 != null) {
                                        var386.cdList.remove(var403);
                                        var403.frames = 0.0;
                                        var386.fastCheck.remove(var403.k);
                                    }
                                } else {
                                    if (var403 != null) {
                                        var403.frames = var399;
                                    } else {
                                        var413 = new tool.Cooldown.CdInst(2011168768, var399);
                                        var386.fastCheck.set(2011168768, var413);
                                        var386.cdList.push(var413);
                                    }
                                }
                            }
                            var425 = this._level.game.hero.cx - this.roomOffsetX + this.xr;
                            if (this.mainRoomCenterX < var425) {
                                this.cx = this._level.game.hero.cx - 4;
                                if (this.onDirChange != null && this.dir != 1) {
                                    this.onDirChange(1);
                                }
                                this.dir = 1;
                                var437 = this.spr;
                                var437.posChanged = true;
                                var437.scaleX = 1.0;
                                this.xr = 0.5;
                            } else {
                                this.cx = this._level.game.hero.cx + 4;
                                if (this.onDirChange != null && this.dir != -1) {
                                    this.onDirChange(-1);
                                }
                                this.dir = -1;
                                var451 = this.spr;
                                var451.posChanged = true;
                                var451.scaleX = -1.0;
                                this.xr = 0.5;
                            }
                            this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
                            this.spr.get_anim().stopWithStateAnims();
                            this.spr.get_anim().play("shovelAppear", null, null);
                            this.spr.get_anim().stack[0].speed = this.currentSpeed;
                            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_rise.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        }
                    }
                } else {
                    if (!this.cd.fastCheck.exists(2011168768) && !this.cd.fastCheck.exists(2019557376) && !this.cd.fastCheck.exists(2013265920) && !super.isChargingSkill("shovel") && this.action != en.mob.boss.BossAction.ShovelAppear && this.action != en.mob.boss.BossAction.ShovelAtk) {
                        if (this.nbShovel >= nbLoop) {
                            this.nbShovel = 0;
                            this.nextStep(null);
                            return;
                        }
                        this.action = en.mob.boss.BossAction.ShovelAppear;
                        this.nbShovel++;
                        this.set_isHittable(true);
                        super.setAffectResist(15, 1.0);
                        super.setAffectResist(23, 1.0);
                        super.setAffectResist(46, 1.0);
                        super.setAffectResist(133, 1.0);
                        super.setAffectResist(93, 1.0);
                        super.setAffectResist(9, 1.0);
                        var386 = this.cd;
                        var399 = Math.ffloor(super.getOldSkillInfos("shovelAppear").coolDown / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
                        var403 = var386.fastCheck.get(2011168768);
                        if (var403 == null || var399 >= var403.frames || !false) {
                            if (var399 <= 0.0 && var403 != null) {
                                if (var403 != null) {
                                    var386.cdList.remove(var403);
                                    var403.frames = 0.0;
                                    var386.fastCheck.remove(var403.k);
                                }
                            } else {
                                if (var403 != null) {
                                    var403.frames = var399;
                                } else {
                                    var413 = new tool.Cooldown.CdInst(2011168768, var399);
                                    var386.fastCheck.set(2011168768, var413);
                                    var386.cdList.push(var413);
                                }
                            }
                        }
                        var425 = this._level.game.hero.cx - this.roomOffsetX + this.xr;
                        if (this.mainRoomCenterX < var425) {
                            this.cx = this._level.game.hero.cx - 4;
                            if (this.onDirChange != null && this.dir != 1) {
                                this.onDirChange(1);
                            }
                            this.dir = 1;
                            var437 = this.spr;
                            var437.posChanged = true;
                            var437.scaleX = 1.0;
                            this.xr = 0.5;
                        } else {
                            this.cx = this._level.game.hero.cx + 4;
                            if (this.onDirChange != null && this.dir != -1) {
                                this.onDirChange(-1);
                            }
                            this.dir = -1;
                            var451 = this.spr;
                            var451.posChanged = true;
                            var451.scaleX = -1.0;
                            this.xr = 0.5;
                        }
                        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
                        this.spr.get_anim().stopWithStateAnims();
                        this.spr.get_anim().play("shovelAppear", null, null);
                        this.spr.get_anim().stack[0].speed = this.currentSpeed;
                        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_rise.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    }
                }
            }
        }
    }

    public function shovelAttack(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.spr.get_anim().stopWithStateAnims();
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.removeAllAffects(16);
        var oldSkill: OldSkill = super.getOldSkill("shovel");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shovel";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        var oldSkill2: OldSkill = super.getOldSkill("shovel");
        if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shovel";
        }
        Std.downcast(oldSkill2, tool.skill.OldMobSkill).speedMod = this.currentSpeed;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2011168768);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var var57: Float = Math.ffloor(super.getOldSkillInfos("shovel").coolDown / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2013265920);
        if (get3 == null || var57 >= get3.frames || !false) {
            if (var57 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var57;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2013265920, var57);
                    cd3.fastCheck.set(2013265920, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        this.action = en.mob.boss.BossAction.ShovelAtk;
    }

    public function shovelDisappear(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.isBuried && !this.cd.fastCheck.exists(2019557376) && this.action == en.mob.boss.BossAction.ShovelAtk) {
            this.action = en.mob.boss.BossAction.ShovelDisappear;
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("shovelDisappear", null, null);
            this.spr.get_anim().stack[0].speed = this.currentSpeed;
            var cd2: tool.Cooldown = this.cd;
            var var54: Float = Math.ffloor(super.getOldSkillInfos("shovelDisappear").coolDown / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2019557376);
            if (get2 == null || var54 >= get2.frames || !false) {
                if (var54 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var54;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2019557376, var54);
                        cd2.fastCheck.set(2019557376, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var var87: Float = Math.ffloor(super.getOldSkillInfos("shovelDisappear").coolDown / 2.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(2021654528);
            if (get3 == null || var87 >= get3.frames || !false) {
                if (var87 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var87;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(2021654528, var87);
                        cd3.fastCheck.set(2021654528, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this.spr.get_anim().onEnd(this.shovelDisappear_end);
            this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_hide.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function shovelDisappear_end(): Void {
        if (this.nbShovel == this.currentNbLoop) {
            this.nbShovel = 0;
            this.nextStep(null);
            return;
        }
    }

    public function unBuried(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.isBuried && !this.cd.fastCheck.exists(2030043136)) {
            this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, null, null);
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("shovelEndAppear", null, null);
            this.spr.get_anim().stack[0].speed = this.currentSpeed;
            this.set_isHittable(true);
            var cd2: tool.Cooldown = this.cd;
            var var69: Float = Math.ffloor(super.getOldSkillInfos("shovelAppear").coolDown / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2030043136);
            if (get2 == null || var69 >= get2.frames || !false) {
                if (var69 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var69;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2030043136, var69);
                        cd2.fastCheck.set(2030043136, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.spr.get_anim().onEnd(this.shovelEndAppear_end);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_rise.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function shovelEndAppear_end(): Void {
        this.isBuried = false;
        this.set_isHittable(true);
        super.setAffectResist(15, 0.75);
        super.setAffectResist(23, 0.75);
        super.setAffectResist(46, 0.75);
        super.setAffectResist(133, 0.75);
        super.setAffectResist(93, 0.75);
        super.setAffectResist(9, 0.75);
    }

    public function shovelUpEnd(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1994391552);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.isBuried = true;
    }

    public function createAlly(k: String, markerId: String, elite: Null<Bool>): en.Mob {
        var var10: LevelMap;
        if (elite == null) {
            false;
        }
        var var6: pr.Level = this._level;
        var cx2: Int = this.cx;
        var roomFloorY2: Int = this.roomFloorY;
        if (this._level == null) {
            var10 = null;
        } else {
            var10 = this._level.map;
        }
        var e: en.Mob = en.Mob.create(k, var6, cx2, roomFloorY2, var10.mobDmgTier);
        e.setAffectS(35, 99999.0, 0.0, null);
        e.setAffectS(63, 3.0, 0.0, null);
        e.setNemesisTarget(this.aTarget);
        var i: Int = 0;
        var countAffect2: Int = super.countAffect(115);
        while (i < countAffect2) {
            i++;
            e.setAffectS(115, 99999.0, cast 0, null);
        }
        e.reveal();
        e.lockAiS(1.5);
        return e;
    }

    public override function getAffectResist(a: Null<Int>): Float {
        if (this.life > 0 && !this.destroyed) {
            if (!this.isHittable && (a == 23 || a == 8 || a == 9 || a == 10 || a == 15)) {
                return 1.0;
            }
            return super.getAffectResist(a);
        }
        return 1.0;
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.action == en.mob.boss.BossAction.Jump) {
        }
    }

    public function getHitLigament(): Void {
        if (this.duringVineLaunch == false && (this.action == en.mob.boss.BossAction.Vine || this.action == en.mob.boss.BossAction.PitchFork)) {
            this.attackOnLigaments();
            if (this.leftLigamentAttacked && this.rightLigamentAttacked) {
                this.fallFloorStun();
            }
        }
    }

    public override function onDirectHitFromHero(a: tool.atk.AttackData): Void {
        var var4: LevelMap;
        var var26: LevelMap;
        var cx2: Int;
        var var28: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                cx2 = this.cx;
                var28 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[cx2 + var28 * var26.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var10 = null;
                    } else {
                        var10 = this._level.map;
                    }
                    groundYr = var10.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var20 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var20 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (!var20) {
            this.getHitLigament();
        }
        super.onDirectHitFromHero(a);
    }

    public override function interruptSkills(): Void {
        if (this.cd == null) {
            return;
        }
        if (!this.cd.fastCheck.exists(1977614336)) {
            ui.Console.ME.flags.exists("aggTel");
            for (s in this.oldSkills) {
                s.interrupt();
            }
        }
    }

    public override function lockAiS(sec: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.cd.fastCheck.exists(1977614336)) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(54525952);
            if (get2 == null || var19 >= get2.frames) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(54525952, var19);
                        cd2.fastCheck.set(54525952, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function lockAiF(frames: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.cd.fastCheck.exists(1977614336)) {
            var cd2: tool.Cooldown = this.cd;
            var var16: Float = Math.ffloor(frames * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(54525952);
            if (get2 == null || var16 >= get2.frames) {
                if (var16 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var16;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(54525952, var16);
                        cd2.fastCheck.set(54525952, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        return this.isHittable;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        if (this.isBeaten) {
            return;
        }
        super.onDamage(a);
        var lifePercent: Int = Std.int(this.life / this.maxLife * 100.0);
        var var16: Float = lifePercent;
        var var17: Float = 100.0 / this.totalLifeQuarter;
        var var20: Float = this.currentLifeQuarter - 1;
        if (var16 < var17 * var20 && this.isNextStepANewPhase == false) {
            this.currentLifeQuarter--;
            this.isNextStepANewPhase = true;
        }
    }

    public override function onDie(): Void {
        var var6: LevelMap;
        var var73: LevelMap;
        var cx2: Int;
        var var75: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var99: LevelMap;
        var var101: Int;
        var var102: Int;
        var var117: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var441: String;
        if (this.isBeaten) {
            return;
        }
        if (this.ligamentsLeft1 == null && !this.onCeiling) {
            if (this._level != null) {
                if (this._level == null) {
                    var6 = null;
                } else {
                    var6 = this._level.map;
                }
                if (var6 != null) {
                    if (this._level == null) {
                        var73 = null;
                    } else {
                        var73 = this._level.map;
                    }
                    cx2 = this.cx;
                    var75 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var73.wid || var75 < 0 || var75 >= var73.hei || var73.collisions[cx2 + var75 * var73.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var99 = null;
                                } else {
                                    var99 = this._level.map;
                                }
                                var101 = this.cx;
                                var102 = this.cy;
                                var21 = var101 >= 0 && var101 < var99.wid && var102 >= 0 && var102 < var99.hei && var99.collisions[var101 + var102 * var99.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var99 = null;
                            } else {
                                var99 = this._level.map;
                            }
                            var101 = this.cx;
                            var102 = this.cy;
                            var21 = var101 >= 0 && var101 < var99.wid && var102 >= 0 && var102 < var99.hei && var99.collisions[var101 + var102 * var99.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
            var117 = !var21;
        } else {
            var117 = true;
        }
        if (var117) {
            this.cancelCeilingWalk();
        }
        this.isBeaten = true;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.removeLigaments();
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 1.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 1.0, null, null, null, null, null, null);
        var mushesSideLength: Int = this.mushesSide.length;
        for (i in 0...mushesSideLength) {
            if (this.mushesSide[i] != null) {
                this.mushesSide[i].kill();
            }
        }
        var mushesLength: Int = this.mushes.length;
        for (i in 0...mushesLength) {
            if (this.mushes[i] != null) {
                this.mushes[i].kill();
            }
        }
        var mobsLength: Int = this.mobs.length;
        for (i in 0...mobsLength) {
            if (this.mobs[i] != null) {
                this.mobs[i].kill();
            }
        }
        var sicklesArLength: Int = this.sicklesAr.length;
        for (i in 0...sicklesArLength) {
            if (this.sicklesAr[i] != null) {
                this.sicklesAr[i].kill();
            }
        }
        var seedsLength: Int = this.seeds.length;
        for (i in 0...seedsLength) {
            if (this.seeds[i] != null) {
                this.seeds[i].kill();
            }
        }
        this.mushesSide = ([] : Array<en.mob.boss.gardener.Mushroom>);
        this.mushes = ([] : Array<en.mob.boss.gardener.Mushroom>);
        this.mushesCx = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.mobs = ([] : Array<en.Mob>);
        this.sicklesAr = ([] : Array<en.mob.boss.gardener.Sickle>);
        this.seeds = ([] : Array<en.mob.boss.gardener.GardenerSeed>);
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2009071616);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1981808640);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(2011168768);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        var cd5: tool.Cooldown = this.cd;
        var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(2015363072);
        if (get5 != null) {
            cd5.cdList.remove(get5);
            get5.frames = 0.0;
            cd5.fastCheck.remove(get5.k);
        }
        var cd6: tool.Cooldown = this.cd;
        var get6: tool.Cooldown.CdInst = cd6.fastCheck.get(2059403264);
        if (get6 != null) {
            cd6.cdList.remove(get6);
            get6.frames = 0.0;
            cd6.fastCheck.remove(get6.k);
        }
        var cd7: tool.Cooldown = this.cd;
        var get7: tool.Cooldown.CdInst = cd7.fastCheck.get(1983905792);
        if (get7 != null) {
            cd7.cdList.remove(get7);
            get7.frames = 0.0;
            cd7.fastCheck.remove(get7.k);
        }
        var cd8: tool.Cooldown = this.cd;
        var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(2017460224);
        if (get8 != null) {
            cd8.cdList.remove(get8);
            get8.frames = 0.0;
            cd8.fastCheck.remove(get8.k);
        }
        var cd9: tool.Cooldown = this.cd;
        var get9: tool.Cooldown.CdInst = cd9.fastCheck.get(2030043136);
        if (get9 != null) {
            cd9.cdList.remove(get9);
            get9.frames = 0.0;
            cd9.fastCheck.remove(get9.k);
        }
        var cd10: tool.Cooldown = this.cd;
        var get10: tool.Cooldown.CdInst = cd10.fastCheck.get(1979711488);
        if (get10 != null) {
            cd10.cdList.remove(get10);
            get10.frames = 0.0;
            cd10.fastCheck.remove(get10.k);
        }
        var cd11: tool.Cooldown = this.cd;
        var get11: tool.Cooldown.CdInst = cd11.fastCheck.get(1996488704);
        if (get11 != null) {
            cd11.cdList.remove(get11);
            get11.frames = 0.0;
            cd11.fastCheck.remove(get11.k);
        }
        var cd12: tool.Cooldown = this.cd;
        var get12: tool.Cooldown.CdInst = cd12.fastCheck.get(1992294400);
        if (get12 != null) {
            cd12.cdList.remove(get12);
            get12.frames = 0.0;
            cd12.fastCheck.remove(get12.k);
        }
        Boot.ME.slowMo(1.5, 0.35, true, false);
        this._level.game.hero.gravity = 0.065;
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        var var377: Float = Math.ffloor(this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
        var get13: tool.Cooldown.CdInst = heroCd.fastCheck.get(1809842176);
        if (get13 == null || var377 >= get13.frames || !false) {
            if (var377 <= 0.0 && get13 != null) {
                if (get13 != null) {
                    heroCd.cdList.remove(get13);
                    get13.frames = 0.0;
                    heroCd.fastCheck.remove(get13.k);
                }
            } else {
                if (get13 != null) {
                    get13.frames = var377;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1809842176, var377);
                    heroCd.fastCheck.set(1809842176, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                e.open();
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e1.openAndUnlock();
            }
            this.giveAchievements();
        }
        this._level.game.hero.noDamageDuringBossBattle = null;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var441 = anim.stack[0].group;
        } else {
            var441 = null;
        }
        if (var441 != "death") {
            this.spr.get_anim().play("death", null, null).stopOnLastFrame();
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var11: LevelMap;
        var var58: LevelMap;
        var cx2: Int;
        var var61: Int;
        var yr2: Float;
        var var15: LevelMap;
        var groundYr: Float;
        var var24: Bool;
        var var86: LevelMap;
        var var88: Int;
        var var89: Int;
        var var104: Bool;
        var var117: Float;
        var var118: Float;
        var var124: Float;
        var var137: Float;
        var var147: Int;
        var var34: Float;
        var var169: LevelMap;
        var var172: LevelMap;
        var cx3: Int;
        var var177: Int;
        var yr3: Float;
        var var197: LevelMap;
        var var231: Bool;
        var var211: LevelMap;
        var var213: Int;
        var var214: Int;
        var anim: AnimManager;
        var var45: String;
        var var238: Bool;
        var anim2: AnimManager;
        var var254: String;
        this.tryToPreventDeathBool = true;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        this.lockAiS(99999.0);
        this.interruptSkills();
        super.cancelVelocities();
        if (this.ligamentsLeft1 == null && !this.onCeiling) {
            if (this._level != null) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                if (var11 != null) {
                    if (this._level == null) {
                        var58 = null;
                    } else {
                        var58 = this._level.map;
                    }
                    cx2 = this.cx;
                    var61 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var58.wid || var61 < 0 || var61 >= var58.hei || var58.collisions[cx2 + var61 * var58.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var15 = null;
                        } else {
                            var15 = this._level.map;
                        }
                        groundYr = var15.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var24 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var86 = null;
                                } else {
                                    var86 = this._level.map;
                                }
                                var88 = this.cx;
                                var89 = this.cy;
                                var24 = var88 >= 0 && var88 < var86.wid && var89 >= 0 && var89 < var86.hei && var86.collisions[var88 + var89 * var86.wid] & 512 != 0;
                            } else {
                                var24 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var86 = null;
                            } else {
                                var86 = this._level.map;
                            }
                            var88 = this.cx;
                            var89 = this.cy;
                            var24 = var88 >= 0 && var88 < var86.wid && var89 >= 0 && var89 < var86.hei && var86.collisions[var88 + var89 * var86.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    var24 = false;
                }
            } else {
                var24 = false;
            }
            var104 = !var24;
        } else {
            var104 = true;
        }
        if (var104) {
            this.cancelCeilingWalk();
        }
        super.setAffectS(5, 99999.0, 0.0, null);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var117 = 99999.0;
        } else {
            if (gameHero == null) {
                var118 = 99999.0;
            } else {
                var124 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var137 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var118 = var124 * var124 + var137 * var137;
            }
            var117 = Math.sqrt(var118);
        }
        if (var117 <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var147 = this.dir;
            } else {
                var147 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var34 = 1.0 + Math.random() * 0.19999999999999996;
            var var159: Float = var147 * var34;
            var34 = 0.2 + Math.random() * 0.3;
            var34 = -var34;
            gameHero3.bump(var159, var34, null);
        }
        if (!this._level.game.isTraining()) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            if (this._level != null) {
                if (this._level == null) {
                    var169 = null;
                } else {
                    var169 = this._level.map;
                }
                if (var169 != null) {
                    if (this._level == null) {
                        var172 = null;
                    } else {
                        var172 = this._level.map;
                    }
                    cx3 = this.cx;
                    var177 = this.cy + 1;
                    if (cx3 < 0 || cx3 >= var172.wid || var177 < 0 || var177 >= var172.hei || var172.collisions[cx3 + var177 * var172.wid] & 1 != 0) {
                        yr3 = this.yr;
                        if (this._level == null) {
                            var197 = null;
                        } else {
                            var197 = this._level.map;
                        }
                        var34 = var197.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= var34 && this.dy == 0.0) {
                            var231 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var211 = null;
                                } else {
                                    var211 = this._level.map;
                                }
                                var213 = this.cx;
                                var214 = this.cy;
                                var231 = var213 >= 0 && var213 < var211.wid && var214 >= 0 && var214 < var211.hei && var211.collisions[var213 + var214 * var211.wid] & 512 != 0;
                            } else {
                                var231 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var211 = null;
                            } else {
                                var211 = this._level.map;
                            }
                            var213 = this.cx;
                            var214 = this.cy;
                            var231 = var213 >= 0 && var213 < var211.wid && var214 >= 0 && var214 < var211.hei && var211.collisions[var213 + var214 * var211.wid] & 512 != 0;
                        } else {
                            var231 = false;
                        }
                    }
                } else {
                    var231 = false;
                }
            } else {
                var231 = false;
            }
            if (!var231) {
                anim = this.spr.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    var45 = anim.stack[0].group;
                } else {
                    var45 = null;
                }
                var238 = var45 != "fall";
            } else {
                var238 = false;
            }
            if (var238) {
                gc.cm.__add(() -> this.spr.get_anim().play("fall", null, null).loop(null), 0, null);
            } else {
                anim2 = this.spr.get_anim();
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    var254 = anim2.stack[0].group;
                } else {
                    var254 = null;
                }
                if (var254 != "death") {
                    gc.cm.__add(() -> this.spr.get_anim().play("death", null, null).stopOnLastFrame(), 0, null);
                }
            }
            gc.cm.__add((__anon_29538).bind(__ClosureCtx_14867.Ctx(gc, this)), 0, null);
            gc.cm.__add((__anon_29540).bind(__ClosureCtx_14867.Ctx(gc, this)), 0, null);
            gc.cm.__add(__anon_29542, 2000, null);
            gc.cm.__add(() -> this.kill(), 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
        } else {
            this.onDie();
        }
        super.notifyHeroOfDeath();
        return true;
    }

    public override function giveAchievements(): Void {
        super.giveAchievements();
        if (this._level.game.isBossRush()) {
            return;
        }
        if (this.nbBounce == 0) {
            Achievements.setAchievement(EAchievement.FIGHT_BEAT_GARDENER_NOBOUNCE);
        }
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        if (bossRushProps.extraAtk != null) {
            this.bossRushModifiers.sicklesOnEveryAttack = cast(bossRushProps.extraAtk, Bool);
        }
        if (bossRushProps.extraMob0 != null) {
            this.bossRushModifiers.spawnPitcher = cast(bossRushProps.extraMob0, Bool);
        }
        if (bossRushProps.buff != null) {
            this.bossRushModifiers.moreSeeds = Std.int(cast(bossRushProps.buff, Float));
        }
        if (bossRushProps.extraMob1 != null) {
            this.bossRushModifiers.spawnSpiker = cast(bossRushProps.extraMob1, Bool);
        }
        super.initLife(this.maxLife * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        super.setColorMap("Gardener", "bossRushHard", null);
    }

    public override function getCLID(): Int {
        return en.mob.boss.GardenerBoss.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out66: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var out67: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var out68: haxe.io.BytesBuffer;
        var out70: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var out71: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var out72: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        hxbit.enumSer.Macros.En_mob_boss_BossAction.doSerialize(__ctx, this.action);
        hxbit.enumSer.Macros.En_mob_boss_BossAction.doSerialize(__ctx, this.lastAction);
        hxbit.enumSer.Macros.En_mob_boss_Phase.doSerialize(__ctx, this.phaseName);
        var phase2: Int = this.phase;
        if (phase2 >= 0 && phase2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = phase2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), phase2);
            @:privateAccess out4.pos += 4;
        }
        var var44: Int = (this.walkPhase ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var44;
        var var54: Int = (this.isJumping ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out6.b);
        var pos5: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos5 + 1;
        b5[pos5] = var54;
        var shortRangeMax2: Int = this.shortRangeMax;
        if (shortRangeMax2 >= 0 && shortRangeMax2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = shortRangeMax2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out8.b);
            var pos7: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos7 + 1;
            b7[pos7] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), shortRangeMax2);
            @:privateAccess out9.pos += 4;
        }
        var midRangeMin2: Int = this.midRangeMin;
        if (midRangeMin2 >= 0 && midRangeMin2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = midRangeMin2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), midRangeMin2);
            @:privateAccess out12.pos += 4;
        }
        var midRangeMax2: Int = this.midRangeMax;
        if (midRangeMax2 >= 0 && midRangeMax2 < 128) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out13.b);
            var pos10: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos10 + 1;
            b10[pos10] = midRangeMax2;
        } else {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out14.b);
            var pos11: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos11 + 1;
            b11[pos11] = 128;
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                (@:privateAccess out15.__expand(0));
            }
            (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), midRangeMax2);
            @:privateAccess out15.pos += 4;
        }
        var rangeDash2: Int = this.rangeDash;
        if (rangeDash2 >= 0 && rangeDash2 < 128) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out16.b);
            var pos12: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos12 + 1;
            b12[pos12] = rangeDash2;
        } else {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out17.b);
            var pos13: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos13 + 1;
            b13[pos13] = 128;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), rangeDash2);
            @:privateAccess out18.pos += 4;
        }
        var longRangeMin2: Int = this.longRangeMin;
        if (longRangeMin2 >= 0 && longRangeMin2 < 128) {
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out19.b);
            var pos14: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos14 + 1;
            b14[pos14] = longRangeMin2;
        } else {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out20.b);
            var pos15: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos15 + 1;
            b15[pos15] = 128;
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                (@:privateAccess out21.__expand(0));
            }
            (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), longRangeMin2);
            @:privateAccess out21.pos += 4;
        }
        var maxSpeed2: Float = this.maxSpeed;
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
            (@:privateAccess out22.__expand(0));
        }
        if ((@:privateAccess out22.pos) & 3 == 0) {
            (@:privateAccess out22.b).setF32((@:privateAccess out22.pos), maxSpeed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, maxSpeed2);
            ((@:privateAccess out22.b)).blit((@:privateAccess out22.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out22.pos += 4;
        var currentNbLoop2: Int = this.currentNbLoop;
        if (currentNbLoop2 >= 0 && currentNbLoop2 < 128) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out23.b);
            var pos16: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos16 + 1;
            b16[pos16] = currentNbLoop2;
        } else {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out24.b);
            var pos17: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos17 + 1;
            b17[pos17] = 128;
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), currentNbLoop2);
            @:privateAccess out25.pos += 4;
        }
        var limitDistMushroom2: Int = this.limitDistMushroom;
        if (limitDistMushroom2 >= 0 && limitDistMushroom2 < 128) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out26.b);
            var pos18: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos18 + 1;
            b18[pos18] = limitDistMushroom2;
        } else {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out27.b);
            var pos19: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos19 + 1;
            b19[pos19] = 128;
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                (@:privateAccess out28.__expand(0));
            }
            (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), limitDistMushroom2);
            @:privateAccess out28.pos += 4;
        }
        var curActionTimeF2: Float = this.curActionTimeF;
        var out29: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
            (@:privateAccess out29.__expand(0));
        }
        if ((@:privateAccess out29.pos) & 3 == 0) {
            (@:privateAccess out29.b).setF32((@:privateAccess out29.pos), curActionTimeF2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, curActionTimeF2);
            ((@:privateAccess out29.b)).blit((@:privateAccess out29.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out29.pos += 4;
        var nbBounce2: Int = this.nbBounce;
        if (nbBounce2 >= 0 && nbBounce2 < 128) {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out30.b);
            var pos20: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos20 + 1;
            b20[pos20] = nbBounce2;
        } else {
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out31.b);
            var pos21: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos21 + 1;
            b21[pos21] = 128;
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                (@:privateAccess out32.__expand(0));
            }
            (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), nbBounce2);
            @:privateAccess out32.pos += 4;
        }
        var hoeLoop2: Int = this.hoeLoop;
        if (hoeLoop2 >= 0 && hoeLoop2 < 128) {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out33.b);
            var pos22: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos22 + 1;
            b22[pos22] = hoeLoop2;
        } else {
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out34.b);
            var pos23: Int = (@:privateAccess out34.pos);
            @:privateAccess out34.pos = pos23 + 1;
            b23[pos23] = 128;
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                (@:privateAccess out35.__expand(0));
            }
            (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), hoeLoop2);
            @:privateAccess out35.pos += 4;
        }
        var forkLoop2: Int = this.forkLoop;
        if (forkLoop2 >= 0 && forkLoop2 < 128) {
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out36.b);
            var pos24: Int = (@:privateAccess out36.pos);
            @:privateAccess out36.pos = pos24 + 1;
            b24[pos24] = forkLoop2;
        } else {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out37.b);
            var pos25: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos25 + 1;
            b25[pos25] = 128;
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.size) < (@:privateAccess out38.pos) + 4) {
                (@:privateAccess out38.__expand(0));
            }
            (@:privateAccess out38.b).setI32((@:privateAccess out38.pos), forkLoop2);
            @:privateAccess out38.pos += 4;
        }
        var sicklesLoop2: Int = this.sicklesLoop;
        if (sicklesLoop2 >= 0 && sicklesLoop2 < 128) {
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out39.b);
            var pos26: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos26 + 1;
            b26[pos26] = sicklesLoop2;
        } else {
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                (@:privateAccess out40.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out40.b);
            var pos27: Int = (@:privateAccess out40.pos);
            @:privateAccess out40.pos = pos27 + 1;
            b27[pos27] = 128;
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                (@:privateAccess out41.__expand(0));
            }
            (@:privateAccess out41.b).setI32((@:privateAccess out41.pos), sicklesLoop2);
            @:privateAccess out41.pos += 4;
        }
        var shovelLoop2: Int = this.shovelLoop;
        if (shovelLoop2 >= 0 && shovelLoop2 < 128) {
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out42.b);
            var pos28: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos28 + 1;
            b28[pos28] = shovelLoop2;
        } else {
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out43.b);
            var pos29: Int = (@:privateAccess out43.pos);
            @:privateAccess out43.pos = pos29 + 1;
            b29[pos29] = 128;
            var out44: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                (@:privateAccess out44.__expand(0));
            }
            (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), shovelLoop2);
            @:privateAccess out44.pos += 4;
        }
        var mainRoomCenterX2: Int = this.mainRoomCenterX;
        if (mainRoomCenterX2 >= 0 && mainRoomCenterX2 < 128) {
            var out45: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                (@:privateAccess out45.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out45.b);
            var pos30: Int = (@:privateAccess out45.pos);
            @:privateAccess out45.pos = pos30 + 1;
            b30[pos30] = mainRoomCenterX2;
        } else {
            var out46: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                (@:privateAccess out46.__expand(0));
            }
            var b31: hl.Bytes = (@:privateAccess out46.b);
            var pos31: Int = (@:privateAccess out46.pos);
            @:privateAccess out46.pos = pos31 + 1;
            b31[pos31] = 128;
            var out47: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                (@:privateAccess out47.__expand(0));
            }
            (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), mainRoomCenterX2);
            @:privateAccess out47.pos += 4;
        }
        var mainRoomLeftX2: Int = this.mainRoomLeftX;
        if (mainRoomLeftX2 >= 0 && mainRoomLeftX2 < 128) {
            var out48: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            var b32: hl.Bytes = (@:privateAccess out48.b);
            var pos32: Int = (@:privateAccess out48.pos);
            @:privateAccess out48.pos = pos32 + 1;
            b32[pos32] = mainRoomLeftX2;
        } else {
            var out49: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                (@:privateAccess out49.__expand(0));
            }
            var b33: hl.Bytes = (@:privateAccess out49.b);
            var pos33: Int = (@:privateAccess out49.pos);
            @:privateAccess out49.pos = pos33 + 1;
            b33[pos33] = 128;
            var out50: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
                (@:privateAccess out50.__expand(0));
            }
            (@:privateAccess out50.b).setI32((@:privateAccess out50.pos), mainRoomLeftX2);
            @:privateAccess out50.pos += 4;
        }
        var mainRoomRightX2: Int = this.mainRoomRightX;
        if (mainRoomRightX2 >= 0 && mainRoomRightX2 < 128) {
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                (@:privateAccess out51.__expand(0));
            }
            var b34: hl.Bytes = (@:privateAccess out51.b);
            var pos34: Int = (@:privateAccess out51.pos);
            @:privateAccess out51.pos = pos34 + 1;
            b34[pos34] = mainRoomRightX2;
        } else {
            var out52: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                (@:privateAccess out52.__expand(0));
            }
            var b35: hl.Bytes = (@:privateAccess out52.b);
            var pos35: Int = (@:privateAccess out52.pos);
            @:privateAccess out52.pos = pos35 + 1;
            b35[pos35] = 128;
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                (@:privateAccess out53.__expand(0));
            }
            (@:privateAccess out53.b).setI32((@:privateAccess out53.pos), mainRoomRightX2);
            @:privateAccess out53.pos += 4;
        }
        var roomOffsetX2: Int = this.roomOffsetX;
        if (roomOffsetX2 >= 0 && roomOffsetX2 < 128) {
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b36: hl.Bytes = (@:privateAccess out54.b);
            var pos36: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos36 + 1;
            b36[pos36] = roomOffsetX2;
        } else {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b37: hl.Bytes = (@:privateAccess out55.b);
            var pos37: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos37 + 1;
            b37[pos37] = 128;
            var out56: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out56.size) < (@:privateAccess out56.pos) + 4) {
                (@:privateAccess out56.__expand(0));
            }
            (@:privateAccess out56.b).setI32((@:privateAccess out56.pos), roomOffsetX2);
            @:privateAccess out56.pos += 4;
        }
        var roomOffsetY2: Int = this.roomOffsetY;
        if (roomOffsetY2 >= 0 && roomOffsetY2 < 128) {
            var out57: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                (@:privateAccess out57.__expand(0));
            }
            var b38: hl.Bytes = (@:privateAccess out57.b);
            var pos38: Int = (@:privateAccess out57.pos);
            @:privateAccess out57.pos = pos38 + 1;
            b38[pos38] = roomOffsetY2;
        } else {
            var out58: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                (@:privateAccess out58.__expand(0));
            }
            var b39: hl.Bytes = (@:privateAccess out58.b);
            var pos39: Int = (@:privateAccess out58.pos);
            @:privateAccess out58.pos = pos39 + 1;
            b39[pos39] = 128;
            var out59: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out59.size) < (@:privateAccess out59.pos) + 4) {
                (@:privateAccess out59.__expand(0));
            }
            (@:privateAccess out59.b).setI32((@:privateAccess out59.pos), roomOffsetY2);
            @:privateAccess out59.pos += 4;
        }
        var roomFloorY2: Int = this.roomFloorY;
        if (roomFloorY2 >= 0 && roomFloorY2 < 128) {
            var out60: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                (@:privateAccess out60.__expand(0));
            }
            var b40: hl.Bytes = (@:privateAccess out60.b);
            var pos40: Int = (@:privateAccess out60.pos);
            @:privateAccess out60.pos = pos40 + 1;
            b40[pos40] = roomFloorY2;
        } else {
            var out61: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                (@:privateAccess out61.__expand(0));
            }
            var b41: hl.Bytes = (@:privateAccess out61.b);
            var pos41: Int = (@:privateAccess out61.pos);
            @:privateAccess out61.pos = pos41 + 1;
            b41[pos41] = 128;
            var out62: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                (@:privateAccess out62.__expand(0));
            }
            (@:privateAccess out62.b).setI32((@:privateAccess out62.pos), roomFloorY2);
            @:privateAccess out62.pos += 4;
        }
        var phaseTimer2: Float = this.phaseTimer;
        var out63: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
            (@:privateAccess out63.__expand(0));
        }
        if ((@:privateAccess out63.pos) & 3 == 0) {
            (@:privateAccess out63.b).setF32((@:privateAccess out63.pos), phaseTimer2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, phaseTimer2);
            ((@:privateAccess out63.b)).blit((@:privateAccess out63.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out63.pos += 4;
        var initialTimer2: Float = this.initialTimer;
        var out64: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out64.size) < (@:privateAccess out64.pos) + 4) {
            (@:privateAccess out64.__expand(0));
        }
        if ((@:privateAccess out64.pos) & 3 == 0) {
            (@:privateAccess out64.b).setF32((@:privateAccess out64.pos), initialTimer2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, initialTimer2);
            ((@:privateAccess out64.b)).blit((@:privateAccess out64.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out64.pos += 4;
        var v: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
        if (v == null) {
            var out65: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                (@:privateAccess out65.__expand(0));
            }
            var b42: hl.Bytes = (@:privateAccess out65.b);
            var pos42: Int = (@:privateAccess out65.pos);
            @:privateAccess out65.pos = pos42 + 1;
            b42[pos42] = 0;
        } else {
            var fbits: Int = 0;
            var var735: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out66 = __ctx.out;
                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                    (@:privateAccess out66.__expand(0));
                }
                b43 = (@:privateAccess out66.b);
                pos43 = (@:privateAccess out66.pos);
                @:privateAccess out66.pos = pos43 + 1;
                b43[pos43] = var735;
            } else {
                out67 = __ctx.out;
                if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                    (@:privateAccess out67.__expand(0));
                }
                b44 = (@:privateAccess out67.b);
                pos44 = (@:privateAccess out67.pos);
                @:privateAccess out67.pos = pos44 + 1;
                b44[pos44] = 128;
                out68 = __ctx.out;
                if ((@:privateAccess out68.size) < (@:privateAccess out68.pos) + 4) {
                    (@:privateAccess out68.__expand(0));
                }
                (@:privateAccess out68.b).setI32((@:privateAccess out68.pos), var735);
                @:privateAccess out68.pos += 4;
            }
            var var766: Int = (v.enabled ? 1 : 0);
            var out69: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                (@:privateAccess out69.__expand(0));
            }
            var b45: hl.Bytes = (@:privateAccess out69.b);
            var pos45: Int = (@:privateAccess out69.pos);
            @:privateAccess out69.pos = pos45 + 1;
            b45[pos45] = var766;
            var vMoreSeeds: Int = v.moreSeeds;
            if (vMoreSeeds >= 0 && vMoreSeeds < 128) {
                out70 = __ctx.out;
                if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                    (@:privateAccess out70.__expand(0));
                }
                b46 = (@:privateAccess out70.b);
                pos46 = (@:privateAccess out70.pos);
                @:privateAccess out70.pos = pos46 + 1;
                b46[pos46] = vMoreSeeds;
            } else {
                out71 = __ctx.out;
                if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                    (@:privateAccess out71.__expand(0));
                }
                b47 = (@:privateAccess out71.b);
                pos47 = (@:privateAccess out71.pos);
                @:privateAccess out71.pos = pos47 + 1;
                b47[pos47] = 128;
                out72 = __ctx.out;
                if ((@:privateAccess out72.size) < (@:privateAccess out72.pos) + 4) {
                    (@:privateAccess out72.__expand(0));
                }
                (@:privateAccess out72.b).setI32((@:privateAccess out72.pos), vMoreSeeds);
                @:privateAccess out72.pos += 4;
            }
            var var807: Int = (v.sicklesOnEveryAttack ? 1 : 0);
            var out73: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                (@:privateAccess out73.__expand(0));
            }
            var b48: hl.Bytes = (@:privateAccess out73.b);
            var pos48: Int = (@:privateAccess out73.pos);
            @:privateAccess out73.pos = pos48 + 1;
            b48[pos48] = var807;
            var var817: Int = (v.spawnPitcher ? 1 : 0);
            var out74: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                (@:privateAccess out74.__expand(0));
            }
            var b49: hl.Bytes = (@:privateAccess out74.b);
            var pos49: Int = (@:privateAccess out74.pos);
            @:privateAccess out74.pos = pos49 + 1;
            b49[pos49] = var817;
            var var827: Int = (v.spawnSpiker ? 1 : 0);
            var out75: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                (@:privateAccess out75.__expand(0));
            }
            var b50: hl.Bytes = (@:privateAccess out75.b);
            var pos50: Int = (@:privateAccess out75.pos);
            @:privateAccess out75.pos = pos50 + 1;
            b50[pos50] = var827;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("action");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.BossAction"));
        schema.fieldsNames.push("lastAction");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.BossAction"));
        schema.fieldsNames.push("phaseName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.Phase"));
        schema.fieldsNames.push("phase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("walkPhase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isJumping");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shortRangeMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("midRangeMin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("midRangeMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rangeDash");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("longRangeMin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("maxSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("currentNbLoop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("limitDistMushroom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curActionTimeF");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("nbBounce");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hoeLoop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("forkLoop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("sicklesLoop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("shovelLoop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mainRoomCenterX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mainRoomLeftX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mainRoomRightX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("roomOffsetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("roomOffsetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("roomFloorY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("phaseTimer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("initialTimer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(5);
        var7[0] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "moreSeeds", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[2] = cast { name: "sicklesOnEveryAttack", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[3] = cast { name: "spawnPitcher", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[4] = cast { name: "spawnSpiker", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.GardenerBoss.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.walkPhase = false;
        this.isJumping = false;
        this.shortRangeMax = 4;
        this.midRangeMin = 0;
        this.midRangeMax = 4;
        this.rangeDash = 7;
        this.longRangeMin = 16;
        this.maxSpeed = 1.8;
        this.currentNbLoop = 3;
        this.limitDistMushroom = 3;
        this.curActionTimeF = 0.0;
        this.nbBounce = 0;
        this.nbPitchFork = 0;
        this.nbShovel = 0;
        this.nbSickle = 0;
        this.nbHoe = 0;
        this.isBeaten = false;
        this.isBuried = false;
        this.plantAMush = true;
        this.leftCarn = false;
        this.rightCarn = false;
        this.spawnCarn = false;
        this.leftLigamentAttacked = false;
        this.rightLigamentAttacked = false;
        this.upLigamentFromSource = false;
        this.duringVineLaunch = false;
        this.isDashing = false;
        this.onCeiling = false;
        this.onCeilingPitchFork = false;
        this.newStepCreation = false;
        this.isNextStepANewPhase = false;
        this.currentLifeQuarter = 4;
        this.totalLifeQuarter = 4;
        this.extraOffsetY = 100;
        this.sicklesFloatingAround = false;
        this.isLigamentRemoval = false;
        this.counter = 0;
        this.currentSpeed = 1.0;
        this.currentHoeNbHit = 0;
        this.ligamentTargetPos = new Array<Int>();
        this.mushes = new Array();
        this.mushesCx = new Array<Int>();
        this.mushesSide = new Array();
        this.mobs = new Array();
        this.sicklesAr = new Array();
        this.seeds = new Array();
        this.butterflyColors = new Array<Int>();
        this.set_isHittable(true);
        this.isWateringIntroAnim = false;
        this.isAngryIntroAnim = false;
        this.tmp = Assets.lib.get("atlas/mushroom.atlas");
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var __e: en.mob.boss.BossAction = hxbit.enumSer.Macros.En_mob_boss_BossAction.doUnserialize(__ctx);
        this.action = __e;
        __e = hxbit.enumSer.Macros.En_mob_boss_BossAction.doUnserialize(__ctx);
        this.lastAction = __e;
        var __e1: en.mob.boss.Phase = hxbit.enumSer.Macros.En_mob_boss_Phase.doUnserialize(__ctx);
        this.phaseName = __e1;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var7: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var41: Int = input2.get(inPos2);
        if (var41 == 128) {
            var41 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.phase = var41;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.walkPhase = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.isJumping = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var63: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var65: Int = input5.get(inPos5);
        if (var65 == 128) {
            var65 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shortRangeMax = var65;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var74: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var76: Int = input6.get(inPos6);
        if (var76 == 128) {
            var76 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.midRangeMin = var76;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var85: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var87: Int = input7.get(inPos7);
        if (var87 == 128) {
            var87 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.midRangeMax = var87;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var96: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var98: Int = input8.get(inPos8);
        if (var98 == 128) {
            var98 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rangeDash = var98;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var107: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var109: Int = input9.get(inPos9);
        if (var109 == 128) {
            var109 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.longRangeMin = var109;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxSpeed = float;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var123: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var125: Int = input10.get(inPos10);
        if (var125 == 128) {
            var125 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.currentNbLoop = var125;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var134: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var136: Int = input11.get(inPos11);
        if (var136 == 128) {
            var136 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.limitDistMushroom = var136;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curActionTimeF = float2;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var150: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var152: Int = input12.get(inPos12);
        if (var152 == 128) {
            var152 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.nbBounce = var152;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var161: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var163: Int = input13.get(inPos13);
        if (var163 == 128) {
            var163 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hoeLoop = var163;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var172: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var174: Int = input14.get(inPos14);
        if (var174 == 128) {
            var174 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.forkLoop = var174;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var183: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var185: Int = input15.get(inPos15);
        if (var185 == 128) {
            var185 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.sicklesLoop = var185;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var194: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var196: Int = input16.get(inPos16);
        if (var196 == 128) {
            var196 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shovelLoop = var196;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var205: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var207: Int = input17.get(inPos17);
        if (var207 == 128) {
            var207 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mainRoomCenterX = var207;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var216: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var218: Int = input18.get(inPos18);
        if (var218 == 128) {
            var218 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mainRoomLeftX = var218;
        var input19: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        var var227: Int = inPos19;
        __ctx.inPos = inPos19 + 1;
        var var229: Int = input19.get(inPos19);
        if (var229 == 128) {
            var229 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mainRoomRightX = var229;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos;
        var var238: Int = inPos20;
        __ctx.inPos = inPos20 + 1;
        var var240: Int = input20.get(inPos20);
        if (var240 == 128) {
            var240 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.roomOffsetX = var240;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        var var249: Int = inPos21;
        __ctx.inPos = inPos21 + 1;
        var var251: Int = input21.get(inPos21);
        if (var251 == 128) {
            var251 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.roomOffsetY = var251;
        var input22: haxe.io.Bytes = __ctx.input;
        var inPos22: Int = __ctx.inPos;
        var var260: Int = inPos22;
        __ctx.inPos = inPos22 + 1;
        var var262: Int = input22.get(inPos22);
        if (var262 == 128) {
            var262 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.roomFloorY = var262;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.phaseTimer = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.initialTimer = float4;
        var input23: haxe.io.Bytes = __ctx.input;
        var inPos23: Int = __ctx.inPos;
        var var281: Int = inPos23;
        __ctx.inPos = inPos23 + 1;
        var var283: Int = input23.get(inPos23);
        if (var283 == 128) {
            var283 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var283;
        if (var283 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var input24: haxe.io.Bytes = __ctx.input;
            var inPos24: Int = __ctx.inPos;
            __ctx.inPos = inPos24 + 1;
            var enabled: Bool = input24.get(inPos24) != 0;
            var input25: haxe.io.Bytes = __ctx.input;
            var inPos25: Int = __ctx.inPos;
            var var298: Int = inPos25;
            __ctx.inPos = inPos25 + 1;
            var moreSeeds: Int = input25.get(inPos25);
            if (moreSeeds == 128) {
                moreSeeds = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input26: haxe.io.Bytes = __ctx.input;
            var inPos26: Int = __ctx.inPos;
            __ctx.inPos = inPos26 + 1;
            var sicklesOnEveryAttack: Bool = input26.get(inPos26) != 0;
            var input27: haxe.io.Bytes = __ctx.input;
            var inPos27: Int = __ctx.inPos;
            __ctx.inPos = inPos27 + 1;
            var spawnPitcher: Bool = input27.get(inPos27) != 0;
            var input28: haxe.io.Bytes = __ctx.input;
            var inPos28: Int = __ctx.inPos;
            __ctx.inPos = inPos28 + 1;
            var spawnSpiker: Bool = input28.get(inPos28) != 0;
            this.bossRushModifiers = { enabled: enabled, moreSeeds: moreSeeds, sicklesOnEveryAttack: sicklesOnEveryAttack, spawnPitcher: spawnPitcher, spawnSpiker: spawnSpiker };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.GardenerBoss.__eclids;
    }

    public static function __anon_29482(e: Entity): Void {
    }

    public static function __anon_29483(): Void {
    }

    public static function __anon_29490(e: Entity): Void {
    }

    public static function __anon_29491(): Void {
    }

    public static function __anon_29492(): Void {
    }

    public static function __anon_29493(): Void {
    }

    public static function __anon_29505(): Void {
    }

    public static function __anon_29510(): Void {
    }

    public static function __anon_29538(gc: __ClosureCtx_14867): Void {
        (switch (gc) { case __ClosureCtx_14867.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14867.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_29540(gc: __ClosureCtx_14867): Void {
        (switch (gc) { case __ClosureCtx_14867.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14867.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_die.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_14867.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_14867.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_14867.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_14867.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_14867.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_29542(): Void {
    }
}
