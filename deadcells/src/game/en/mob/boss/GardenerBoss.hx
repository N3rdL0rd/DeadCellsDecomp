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
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class GardenerBoss extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var actionDeck1: RandDeck<en.mob.boss.ActionDeck>;
    public static var actionDeck2: RandDeck<en.mob.boss.ActionDeck>;
    @:generated public static var __eclids: Array<Int> = [65130, 44161, 32068, 38538];

    @:s public var action: en.mob.boss.BossAction;
    @:s public var lastAction: en.mob.boss.BossAction;
    @:s public var phaseName: en.mob.boss.Phase;
    @:s public var phase: Int;
    @:s public var walkPhase: Bool = false;
    @:s public var isJumping: Bool = false;
    @:s public var shortRangeMax: Int = 4;
    @:s public var midRangeMin: Int = 0;
    @:s public var midRangeMax: Int = 4;
    @:s public var rangeDash: Int = 7;
    @:s public var longRangeMin: Int = 16;
    @:s public var maxSpeed: Float = 1.8;
    @:s public var currentNbLoop: Int = 3;
    @:s public var limitDistMushroom: Int = 3;
    @:s public var curActionTimeF: Float = 0.0;
    public var defaultZoom: Float;
    @:s public var nbBounce: Int = 0;
    public var newAction: en.mob.boss.ActionDeck;
    public var nbPitchFork: Int = 0;
    public var nbShovel: Int = 0;
    public var nbSickle: Int = 0;
    public var nbHoe: Int = 0;
    public var currentPhaseStep: Int;
    @:s public var hoeLoop: Int;
    @:s public var forkLoop: Int;
    @:s public var sicklesLoop: Int;
    @:s public var shovelLoop: Int;
    @:s public var mainRoomCenterX: Int;
    @:s public var mainRoomLeftX: Int;
    @:s public var mainRoomRightX: Int;
    @:s public var roomOffsetX: Int;
    @:s public var roomOffsetY: Int;
    @:s public var roomFloorY: Int;
    @:s public var phaseTimer: Float;
    @:s public var initialTimer: Float;
    @:s public var bossRushModifiers: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; };
    public var isBeaten: Bool = false;
    public var isBuried: Bool = false;
    public var plantAMush: Bool = true;
    public var looped: Bool;
    public var tryToPreventDeathBool: Bool;
    public var leftCarn: Bool = false;
    public var rightCarn: Bool = false;
    public var spawnCarn: Bool = false;
    public var leftLigamentAttacked: Bool = false;
    public var rightLigamentAttacked: Bool = false;
    public var upLigamentFromSource: Bool = false;
    public var duringVineLaunch: Bool = false;
    public var ligamentSb: HSpriteBatch;
    public var ligamentsLeft1: Array<tool.BrambleLigament>;
    public var ligamentsRight1: Array<tool.BrambleLigament>;
    public var ligamentsLeft2: Array<tool.BrambleLigament>;
    public var ligamentsRight2: Array<tool.BrambleLigament>;
    public var ligamentsLeft3: Array<tool.BrambleLigament>;
    public var ligamentsRight3: Array<tool.BrambleLigament>;
    public var isDashing: Bool = false;
    public var onCeiling: Bool = false;
    public var onCeilingPitchFork: Bool = false;
    public var newStepCreation: Bool = false;
    public var isNextStepANewPhase: Bool = false;
    public var currentLifeQuarter: Int = 4;
    public var totalLifeQuarter: Int = 4;
    public var extraOffsetY: Int = 100;
    public var sicklesFloatingAround: Bool = false;
    public var isLigamentRemoval: Bool = false;
    public var counter: Int = 0;
    public var currentSpeed: Float = 1.0;
    public var currentHoeNbHit: Int = 0;
    public var timeLockBetweenPhase: Float;
    public var atkHoe: tool.skill.OldMobSkill;
    public var ligamentTargetPos: Array<Int> = new Array<Int>();
    public var mushes: Array<en.mob.boss.gardener.Mushroom> = new Array();
    public var mushesCx: Array<Int> = new Array<Int>();
    public var mushesSide: Array<en.mob.boss.gardener.Mushroom> = new Array();
    public var mobs: Array<en.Mob> = new Array();
    public var sicklesAr: Array<en.mob.boss.gardener.Sickle> = new Array();
    public var seeds: Array<en.mob.boss.gardener.GardenerSeed> = new Array();
    public var butterflyColors: Array<Int> = new Array<Int>();
    public var roomLeftPointX: Int;
    public var roomRightPointX: Int;
    public var roomTopPointY: Int;
    public var tw_roomLeftPointX: Int;
    public var tw_roomRightPointX: Int;
    public var tw_roomTopLeftPointY: Int;
    public var tw_roomTopRightPointY: Int;
    public var waterColorLight: Int;
    public var waterPoisonColorLight: Int;
    public var isHittable(default, set): Bool = true;
    public var isWateringIntroAnim: Bool = false;
    public var isAngryIntroAnim: Bool = false;
    public var tmp: SpriteLib = Assets.lib.get("atlas/mushroom.atlas");

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "GardenerBoss", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 26.400000000000002;
        this.multGlobalCD = 2.0;
        var user: User = (this._level == null ? null : this._level.game.user);
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("metGardener") ? story.counters.get("metGardener") : 0);
        if (counter != 1) {
            var user2: User = (this._level == null ? null : this._level.game.user);
            user2.story.counters.set("metGardener", 1);
        }
        this.isWateringIntroAnim = true;
        this.bossRushModifiers = { enabled: false, sicklesOnEveryAttack: false, spawnPitcher: false, moreSeeds: 0, spawnSpiker: false };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.GardenerBoss {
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
            var n: Int;
            if (e._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom: Int = (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei ? levelMap.cellToRoom[eCx + eCy * levelMap.wid] : -1);
                n = cellToRoom;
            }
            var n2: Int;
            if (this._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1);
                n2 = cellToRoom2;
            }
            if (n == n2) {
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
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Gardener.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Gardener0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("Gardener", "default", null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var list: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        if (!this.isBuried) {
            if (this._level != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    list = this.cy + 1;
                    if ((levelMap2.hasColl(arg0Cx, list)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[cx + cy * levelMap4.wid] & 512 != 0;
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
        } else {
            flag = false;
        }
        return flag && this.action != en.mob.boss.BossAction.Shovel;
    });
        this.spr.get_anim().registerStateAnim("run", 12, null, function(): Bool {
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap7: LevelMap;
        var levelMap8: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var collision: Int;
        if (this.action == en.mob.boss.BossAction.Run) {
            if (this._level != null) {
                if (this._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = this._level.map;
                }
                if (levelMap5 != null) {
                    if (this._level == null) {
                        levelMap6 = null;
                    } else {
                        levelMap6 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    n = this.cy + 1;
                    if (levelMap6.hasColl(arg0Cx, n)) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = this._level.map;
                        }
                        if (arg0Yr >= levelMap7.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap8 = null;
                        } else {
                            levelMap8 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < levelMap8.wid && arg0Cy >= 0 && arg0Cy < levelMap8.hei) {
                        collision = levelMap8.collisions[arg0Cx2 + arg0Cy * levelMap8.wid];
                    } else {
                        return false;
                    }
                    return collision & 512 != 0;
                }
            }
            return false;
        }
        return false;
    });
        var anim: AnimManager = this.spr.get_anim();
        var value = ["standUp"];
        var list: Array<String> = ["idle"];
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "standUpIdle", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var value2 = ["standUp"];
        var list2: Array<String> = ["walk"];
        for (item3 in value2) {
            for (item4 in list2) {
                anim2.registerTransition(item3, item4, "standUpWalk", 1.0, false, null);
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
                    var value3: Float;
                    value3 = this.maxLife * 0.75;
                    this.maxLife = Std.int(value3);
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
                            var value4: Float;
                            value4 = this.maxLife * 0.75;
                            this.maxLife = Std.int(value4);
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
        switch (this.phase) {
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
            var rtDirection = 1;
            if (this.onDirChange != null && this.dir != rtDirection) {
                this.onDirChange(rtDirection);
            }
            @:bypassAccessor this.dir = rtDirection;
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("hoe");
        this.atkHoe = super.createOldMobSkill(inf);
        this.atkHoe.addFrontCircle(inf.radius, false, 0.5);
        this.atkHoe.dynOnChargeStart = () -> {
        this.action = en.mob.boss.BossAction.Hoe;
        var atkHoe: tool.skill.OldMobSkill = this.atkHoe;
        var secToFrames: Float = atkHoe.secToFrames(this.getOldSkillInfos("hoe").coolDown);
        atkHoe.coolDownF = secToFrames;
        atkHoe.onSetCooldown(secToFrames);
        this.atkHoe.playChargeSfx(null, null);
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
        var frames: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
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
                    frames = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = arg0Cd.fastCheck.get(1979711488);
                    if (get2 == null || !(frames < get2.frames) || !false) {
                        if (frames <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                arg0Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                arg0Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(1979711488, frames);
                                arg0Cd.fastCheck.set(1979711488, cdInst);
                                arg0Cd.cdList.push(cdInst);
                            }
                        }
                    }
                }
            }
        }
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_gardener_hoe_release.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.stoneExplosion((this.cx + 3 * this.dir) * 24, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
    };
        this.atkHoe.dynOnChargeComplete = function() {
        var p: HParticle = this._level.fx.playEnmAnim("fxGardenerAtkHoe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.currentSpeed * this.atkHoe.getCastSpeed(), true, 0.7);
        this._level.fx.attachToEntity(p, this, null, null);
    };
        this.atkHoe.dynOnTouchEntity = (this_) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var frames: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var frames3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var power: Dynamic = inf.power;
        var trR0_var2: libs.Rand = null;
        var trR0_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR0_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR0_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR0_var15: Array<Float>;
                    trR0_var15 = power;
                    if (trR0_var15.length == 1) {
                        if (trR0_var3 || Cdb.NO_RANDOM) {
                            power3 = trR0_var15[0];
                        } else {
                            var trR0_var41: Float = trR0_var15[0];
                            var trR0_var19: Float;
                            if (trR0_var2 == null) {
                                trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var51;
                                trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR0_var63: Float = trR0_var41 * trR0_var19;
                            power3 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                        }
                    } else {
                        if (trR0_var3) {
                            power3 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                        } else {
                            if (trR0_var2 == null) {
                                var trR0_var94: Float = trR0_var15[0];
                                var trR0_var100: Float = trR0_var15[1];
                                power3 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                            } else {
                                var trR0_var110: Float = trR0_var15[0];
                                var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var118;
                                power3 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, power3, null, this_);
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("pitchForkAtk");
        var atkPitchFork: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atkPitchFork.addBelowRect(2.0, 8.0, 0.5, null, false);
        atkPitchFork.dynOnChargeStart = () -> {
        atkPitchFork.playChargeSfx(null, null);
        this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float) * this.currentSpeed;
        }
        this._level.fx.lineFork((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        return;
    };
        atkPitchFork.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        this.spr.get_anim().play(inf1.execAnim, null, null).stopOnLastFrame();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        this.onCeilingPitchFork = false;
        var value7: Float = this.cx + this.xr;
        var value3: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
        var value8: Float = this.cx + 0.5;
        var value9: Float = this.roomFloorY - 1 + 0.5;
        var distY: Float = Math.sqrt((value7 - value8) * (value7 - value8) + (value3 - value9) * (value3 - value9));
        var min: Float = Math.min(8.0, distY * 1.35);
        this.bump(0.0, min, null);
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1981808640);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var frames6: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(1981808640);
        if (get3 == null || !(frames6 < get3.frames) || !false) {
            if (frames6 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = frames6;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1981808640, frames6);
                    cd3.fastCheck.set(1981808640, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(1983905792);
        var cd5: tool.Cooldown = this.cd;
        var frames7: Float = Math.ffloor(0.8 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get5: tool.Cooldown.ToolCdInst = cd5.fastCheck.get(1983905792);
        if (get5 == null || !(frames7 < get5.frames) || !false) {
            if (frames7 <= 0.0 && get5 != null) {
                if (get5 != null) {
                    cd5.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd5.fastCheck.remove(get5.k);
                }
            } else {
                if (get5 != null) {
                    get5.frames = frames7;
                } else {
                    cdInst2 = new tool.Cooldown.ToolCdInst(1983905792, frames7);
                    cd5.fastCheck.set(1983905792, cdInst2);
                    cd5.cdList.push(cdInst2);
                }
            }
        }
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/enm/enm_gardener_pitchfork.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkPitchFork.dynOnChargeComplete = () -> {
        atkPitchFork.playReleaseSfx(null, null);
        var p: HParticle = this._level.fx.playEnmAnim("fxGardenerAtkFork", (this.cx + this.xr) * 24.0 + 12.0 * this.dir, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.currentSpeed * atkPitchFork.getCastSpeed(), true, 0.7);
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        atkPitchFork.dynOnTouchEntity = (inf) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var frames: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var frames3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var power: Dynamic = inf1.power;
        var trR1_var2: libs.Rand = null;
        var trR1_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR1_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR1_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR1_var15: Array<Float>;
                    trR1_var15 = power;
                    if (trR1_var15.length == 1) {
                        if (trR1_var3 || Cdb.NO_RANDOM) {
                            power3 = trR1_var15[0];
                        } else {
                            var trR1_var41: Float = trR1_var15[0];
                            var trR1_var19: Float;
                            if (trR1_var2 == null) {
                                trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                trR1_var2.seed = trR1_var51;
                                trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR1_var63: Float = trR1_var41 * trR1_var19;
                            power3 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                        }
                    } else {
                        if (trR1_var3) {
                            power3 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                        } else {
                            if (trR1_var2 == null) {
                                var trR1_var94: Float = trR1_var15[0];
                                var trR1_var100: Float = trR1_var15[1];
                                power3 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                            } else {
                                var trR1_var110: Float = trR1_var15[0];
                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                trR1_var2.seed = trR1_var118;
                                power3 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power3, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("sickleAtkA");
        var atkSickle: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atkSickle.addFrontRect(3.0, 2.0, cast 0, cast 0, true);
        atkSickle.dynOnChargeStart = () -> {
        atkSickle.playChargeSfx(null, null);
        this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventAt((cast loaderTmp3.loadCache("sfx/enm/enm_gardener_sickleAtk.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var audioTmp4 = this._level.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/enm/enm_gardener_weapon_sickles.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkSickle.dynOnChargeComplete = function(): Void { atkSickle.playReleaseSfx(null, null); };
        atkSickle.dynOnTouchEntity = (inf) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var frames: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var frames3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var power: Dynamic = inf2.power;
        var trR2_var2: libs.Rand = null;
        var trR2_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR2_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR2_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR2_var15: Array<Float>;
                    trR2_var15 = power;
                    if (trR2_var15.length == 1) {
                        if (trR2_var3 || Cdb.NO_RANDOM) {
                            power3 = trR2_var15[0];
                        } else {
                            var trR2_var41: Float = trR2_var15[0];
                            var trR2_var19: Float;
                            if (trR2_var2 == null) {
                                trR2_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR2_var51: Float = (trR2_var2.seed * 16807.0) % 2147483647.0;
                                trR2_var2.seed = trR2_var51;
                                trR2_var19 = 0.9 + ((Std.int(trR2_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR2_var63: Float = trR2_var41 * trR2_var19;
                            power3 = (Type.typeof(trR2_var15[0]) == Type.ValueType.TInt ? Std.int((trR2_var63 > 0.0 ? trR2_var63 + 0.5 : (trR2_var63 < 0.0 ? trR2_var63 - 0.5 : 0.0))) : trR2_var63);
                        }
                    } else {
                        if (trR2_var3) {
                            power3 = (trR2_var15[0] + trR2_var15[1]) * 0.5;
                        } else {
                            if (trR2_var2 == null) {
                                var trR2_var94: Float = trR2_var15[0];
                                var trR2_var100: Float = trR2_var15[1];
                                power3 = trR2_var94 + Math.random() * (trR2_var100 - trR2_var94);
                            } else {
                                var trR2_var110: Float = trR2_var15[0];
                                var trR2_var118: Float = (trR2_var2.seed * 16807.0) % 2147483647.0;
                                trR2_var2.seed = trR2_var118;
                                power3 = trR2_var110 + ((Std.int(trR2_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR2_var15[1] - trR2_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, power3, null, inf);
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("sickleAtkB");
        var atkSickle1: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atkSickle1.addFrontRect(3.0, 2.0, cast 0, cast 0, true);
        atkSickle1.dynOnChargeStart = () -> {
        atkSickle1.playChargeSfx(null, null);
        this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        var audioTmp5 = this._level.lAudio;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.playEventAt((cast loaderTmp5.loadCache("sfx/enm/enm_gardener_sickleAtk.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var audioTmp6 = this._level.lAudio;
        var loaderTmp6 = hxd.Res.get_loader();
        audioTmp6.playEventAt((cast loaderTmp6.loadCache("sfx/enm/enm_gardener_weapon_sickles.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkSickle1.dynOnChargeComplete = function(): Void { atkSickle1.playReleaseSfx(null, null); };
        atkSickle1.dynOnTouchEntity = (inf) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var frames: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var frames3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var power: Dynamic = inf3.power;
        var trR3_var2: libs.Rand = null;
        var trR3_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR3_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR3_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR3_var15: Array<Float>;
                    trR3_var15 = power;
                    if (trR3_var15.length == 1) {
                        if (trR3_var3 || Cdb.NO_RANDOM) {
                            power3 = trR3_var15[0];
                        } else {
                            var trR3_var41: Float = trR3_var15[0];
                            var trR3_var19: Float;
                            if (trR3_var2 == null) {
                                trR3_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR3_var51: Float = (trR3_var2.seed * 16807.0) % 2147483647.0;
                                trR3_var2.seed = trR3_var51;
                                trR3_var19 = 0.9 + ((Std.int(trR3_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR3_var63: Float = trR3_var41 * trR3_var19;
                            power3 = (Type.typeof(trR3_var15[0]) == Type.ValueType.TInt ? Std.int((trR3_var63 > 0.0 ? trR3_var63 + 0.5 : (trR3_var63 < 0.0 ? trR3_var63 - 0.5 : 0.0))) : trR3_var63);
                        }
                    } else {
                        if (trR3_var3) {
                            power3 = (trR3_var15[0] + trR3_var15[1]) * 0.5;
                        } else {
                            if (trR3_var2 == null) {
                                var trR3_var94: Float = trR3_var15[0];
                                var trR3_var100: Float = trR3_var15[1];
                                power3 = trR3_var94 + Math.random() * (trR3_var100 - trR3_var94);
                            } else {
                                var trR3_var110: Float = trR3_var15[0];
                                var trR3_var118: Float = (trR3_var2.seed * 16807.0) % 2147483647.0;
                                trR3_var2.seed = trR3_var118;
                                power3 = trR3_var110 + ((Std.int(trR3_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR3_var15[1] - trR3_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, power3, null, inf);
        return;
    };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("shovel");
        var atkShovel: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atkShovel.addFrontRect(7.0, 2.0, cast 0, cast 0, false);
        atkShovel.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.setAffectResist(15, 1.0);
        this.setAffectResist(23, 1.0);
        this.setAffectResist(46, 1.0);
        this.setAffectResist(133, 1.0);
        this.setAffectResist(93, 1.0);
        this.setAffectResist(9, 1.0);
        var cd2: tool.Cooldown = this.cd;
        var frames5: Float = Math.ffloor(inf4.charge * 2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1977614336);
        if (get2 == null || !(frames5 < get2.frames) || !false) {
            if (frames5 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames5;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1977614336, frames5);
                    cd2.fastCheck.set(1977614336, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atkShovel.playChargeSfx(null, null);
        this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.currentSpeed;
        }
        var audioTmp7 = this._level.lAudio;
        var loaderTmp7 = hxd.Res.get_loader();
        audioTmp7.playEventAt((cast loaderTmp7.loadCache("sfx/enm/enm_gardener_shovelAtk.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkShovel.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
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
        var frames8: Float = Math.ffloor(inf4.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1992294400);
        if (get2 == null || !(frames8 < get2.frames) || !false) {
            if (frames8 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames8;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1992294400, frames8);
                    cd2.fastCheck.set(1992294400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atkShovel.dynOnChargeComplete = () -> {
        atkShovel.playReleaseSfx(null, null);
        var p: HParticle = this._level.fx.playEnmAnim("fxGardenerAtkShovel", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, this.currentSpeed * atkShovel.getCastSpeed(), true, 0.7);
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        atkShovel.dynOnTouchEntity = (inf) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var value2: Float;
        var value: Float;
        var value10: Float;
        var value11: Float;
        var value12: Float;
        var frames6: Float;
        var value13: Float;
        var value14: Float;
        var power: Dynamic = inf4.power;
        var trR4_var2: libs.Rand = null;
        var trR4_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR4_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR4_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR4_var15: Array<Float>;
                    trR4_var15 = power;
                    if (trR4_var15.length == 1) {
                        if (trR4_var3 || Cdb.NO_RANDOM) {
                            power3 = trR4_var15[0];
                        } else {
                            var trR4_var41: Float = trR4_var15[0];
                            var trR4_var19: Float;
                            if (trR4_var2 == null) {
                                trR4_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR4_var51: Float = (trR4_var2.seed * 16807.0) % 2147483647.0;
                                trR4_var2.seed = trR4_var51;
                                trR4_var19 = 0.9 + ((Std.int(trR4_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR4_var63: Float = trR4_var41 * trR4_var19;
                            power3 = (Type.typeof(trR4_var15[0]) == Type.ValueType.TInt ? Std.int((trR4_var63 > 0.0 ? trR4_var63 + 0.5 : (trR4_var63 < 0.0 ? trR4_var63 - 0.5 : 0.0))) : trR4_var63);
                        }
                    } else {
                        if (trR4_var3) {
                            power3 = (trR4_var15[0] + trR4_var15[1]) * 0.5;
                        } else {
                            if (trR4_var2 == null) {
                                var trR4_var94: Float = trR4_var15[0];
                                var trR4_var100: Float = trR4_var15[1];
                                power3 = trR4_var94 + Math.random() * (trR4_var100 - trR4_var94);
                            } else {
                                var trR4_var110: Float = trR4_var15[0];
                                var trR4_var118: Float = (trR4_var2.seed * 16807.0) % 2147483647.0;
                                trR4_var2.seed = trR4_var118;
                                power3 = trR4_var110 + ((Std.int(trR4_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR4_var15[1] - trR4_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, power3, null, inf);
        if (a.isSuccess() && Std.is(inf, en.Hero)) {
            var audioTmp8 = this._level.lAudio;
            var loaderTmp8 = hxd.Res.get_loader();
            audioTmp8.playEventAt((cast loaderTmp8.loadCache("sfx/weapon/weapon_shovel_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        return;
    };
        atkShovel.dynOnInterrupt = (inf) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.setAffectResist(15, 0.75);
        this.setAffectResist(23, 0.75);
        this.setAffectResist(46, 0.75);
        this.setAffectResist(133, 0.75);
        this.setAffectResist(93, 0.75);
        this.setAffectResist(9, 0.75);
        this.action = en.mob.boss.BossAction.ShovelAtk;
        var cd2: tool.Cooldown = this.cd;
        var frames4: Float = Math.ffloor(inf4.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1992294400);
        if (get2 == null || !(frames4 < get2.frames) || !false) {
            if (frames4 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames4;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1992294400, frames4);
                    cd2.fastCheck.set(1992294400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("shovelUp");
        var atkShovelUp: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        atkShovelUp.addAboveRect(3.0, 6.0, cast 0, null);
        atkShovelUp.dynOnChargeStart = function(): Void { this.spr.get_anim().stopWithStateAnims(); };
        atkShovelUp.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cd2: tool.Cooldown = this.cd;
        var frames4: Float = Math.ffloor(inf5.coolDown / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1994391552);
        if (get2 == null || !(frames4 < get2.frames) || !false) {
            if (frames4 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames4;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1994391552, frames4);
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
        atkShovelUp.dynOnChargeComplete = function(): Void { atkShovelUp.playReleaseSfx(null, null); };
        atkShovelUp.dynOnTouchEntity = (inf) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var frames: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var frames3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var power: Dynamic = inf5.power;
        var trR5_var2: libs.Rand = null;
        var trR5_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR5_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR5_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR5_var15: Array<Float>;
                    trR5_var15 = power;
                    if (trR5_var15.length == 1) {
                        if (trR5_var3 || Cdb.NO_RANDOM) {
                            power3 = trR5_var15[0];
                        } else {
                            var trR5_var41: Float = trR5_var15[0];
                            var trR5_var19: Float;
                            if (trR5_var2 == null) {
                                trR5_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR5_var51: Float = (trR5_var2.seed * 16807.0) % 2147483647.0;
                                trR5_var2.seed = trR5_var51;
                                trR5_var19 = 0.9 + ((Std.int(trR5_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR5_var63: Float = trR5_var41 * trR5_var19;
                            power3 = (Type.typeof(trR5_var15[0]) == Type.ValueType.TInt ? Std.int((trR5_var63 > 0.0 ? trR5_var63 + 0.5 : (trR5_var63 < 0.0 ? trR5_var63 - 0.5 : 0.0))) : trR5_var63);
                        }
                    } else {
                        if (trR5_var3) {
                            power3 = (trR5_var15[0] + trR5_var15[1]) * 0.5;
                        } else {
                            if (trR5_var2 == null) {
                                var trR5_var94: Float = trR5_var15[0];
                                var trR5_var100: Float = trR5_var15[1];
                                power3 = trR5_var94 + Math.random() * (trR5_var100 - trR5_var94);
                            } else {
                                var trR5_var110: Float = trR5_var15[0];
                                var trR5_var118: Float = (trR5_var2.seed * 16807.0) % 2147483647.0;
                                trR5_var2.seed = trR5_var118;
                                power3 = trR5_var110 + ((Std.int(trR5_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR5_var15[1] - trR5_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, power3, null, inf);
        return;
    };
        var inf6: Rows.MobSkillRow = super.getOldSkillInfos("vineAtk");
        var atkVine: tool.skill.OldMobSkill = super.createOldMobSkill(inf6);
        atkVine.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play(inf6.chargeAnim, null, null).loop(null);
};
        atkVine.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        this.spr.get_anim().play(inf6.execAnim, null, null);
        this.gravity = 0.0;
        this.hasGravity = false;
        this.bump(0.0, -0.5, true);
        this.action = en.mob.boss.BossAction.Vine;
        this.duringVineLaunch = true;
        this.onCeiling = true;
        var cd2: tool.Cooldown = this.cd;
        var frames9: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1996488704);
        if (get2 == null || !(frames9 < get2.frames) || !false) {
            if (frames9 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames9;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1996488704, frames9);
                    cd2.fastCheck.set(1996488704, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var frames3: Float = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(1998585856);
        if (get3 == null || !(frames3 < get3.frames) || !false) {
            if (frames3 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = frames3;
                } else {
                    cdInst2 = new tool.Cooldown.ToolCdInst(1998585856, frames3);
                    cd3.fastCheck.set(1998585856, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.spr.get_anim().onEnd(this.vineEnd);
        var audioTmp9 = this._level.lAudio;
        var loaderTmp9 = hxd.Res.get_loader();
        audioTmp9.playEventAt((cast loaderTmp9.loadCache("sfx/enm/enm_gardener_ligaments.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        return;
    };
        atkVine.dynOnChargeComplete = () -> {
        var inf: Rows.MobSkillRow;
        var infPower: Dynamic;
        var infPower2: Float;
        var typeof: Type.ValueType;
        var str: String;
        var values2: Array<Float>;
        var value15: Float;
        var frames2: Float;
        var value16: Float;
        var value17: Float;
        var value18: Float;
        var value19: Float;
        var value20: Float;
        var value21: Float;
        var atk: tool.atk.AttackData;
        var sickle: en.mob.boss.gardener.Sickle;
        var sickleCd: tool.Cooldown;
        var value22: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var sickleCd2: tool.Cooldown;
        var value23: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        atkVine.playReleaseSfx(null, null);
        var bossRushModifiers2: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
            if (bossRushModifiers3.sicklesOnEveryAttack) {
                inf = this.getOldSkillInfos("sickle");
                infPower = inf.power;
                var trR6_var2: libs.Rand = null;
                var trR6_var3: Bool = false;
                if (infPower == null) {
                    infPower2 = 0.0;
                } else {
                    var trR6_typeof2: Type.ValueType = Type.typeof(infPower);
                    switch (trR6_typeof2) {
                        case TInt, TFloat:
                            infPower2 = cast(infPower, Float);
                        case TBool:
                            infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR6_var15: Array<Float>;
                            trR6_var15 = infPower;
                            if (trR6_var15.length == 1) {
                                if (trR6_var3 || Cdb.NO_RANDOM) {
                                    infPower2 = trR6_var15[0];
                                } else {
                                    var trR6_var41: Float = trR6_var15[0];
                                    var trR6_var19: Float;
                                    if (trR6_var2 == null) {
                                        trR6_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR6_var51: Float = (trR6_var2.seed * 16807.0) % 2147483647.0;
                                        trR6_var2.seed = trR6_var51;
                                        trR6_var19 = 0.9 + ((Std.int(trR6_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR6_var63: Float = trR6_var41 * trR6_var19;
                                    infPower2 = (Type.typeof(trR6_var15[0]) == Type.ValueType.TInt ? Std.int((trR6_var63 > 0.0 ? trR6_var63 + 0.5 : (trR6_var63 < 0.0 ? trR6_var63 - 0.5 : 0.0))) : trR6_var63);
                                }
                            } else {
                                if (trR6_var3) {
                                    infPower2 = (trR6_var15[0] + trR6_var15[1]) * 0.5;
                                } else {
                                    if (trR6_var2 == null) {
                                        var trR6_var94: Float = trR6_var15[0];
                                        var trR6_var100: Float = trR6_var15[1];
                                        infPower2 = trR6_var94 + Math.random() * (trR6_var100 - trR6_var94);
                                    } else {
                                        var trR6_var110: Float = trR6_var15[0];
                                        var trR6_var118: Float = (trR6_var2.seed * 16807.0) % 2147483647.0;
                                        trR6_var2.seed = trR6_var118;
                                        infPower2 = trR6_var110 + ((Std.int(trR6_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR6_var15[1] - trR6_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            infPower2 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                        default:
                            infPower2 = 0.0;
                    }
                }
                atk = tool.atk.AttackUtils.createFromMob(this, infPower2, null);
                sickle = this.doThrowSickle(atk, Math.PI * 5.0 / 4.0, cast(inf.props.speed, Float));
                sickle.cd._setF(1971322880, 0.1 * sickle.cd.baseFps, false);
                sickle = this.doThrowSickle(atk, Math.PI * 7.0 / 4.0, cast(inf.props.speed, Float));
                sickle.cd._setF(1971322880, 0.1 * sickle.cd.baseFps, false);
            }
        }
        return;
    };
        atkVine.dynOnTouchEntity = (e) -> {};
        var inf7: Rows.MobSkillRow = super.getOldSkillInfos("wateringCan");
        var atkRoots: tool.skill.OldMobSkill = super.createOldMobSkill(inf7);
        atkRoots.dynOnChargeStart = () -> {};
        atkRoots.dynOnAttackAnim = function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.gravity = 0.0;
        this.hasGravity = false;
        this.set_isHittable(false);
        var arg0Cd: tool.Cooldown = this.cd;
        var frames10: Float = Math.ffloor(0.5 / this.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1998585856);
        if (get2 == null || !(frames10 < get2.frames) || !false) {
            if (frames10 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames10;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1998585856, frames10);
                    arg0Cd.fastCheck.set(1998585856, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.action = en.mob.boss.BossAction.Vine;
    };
        atkRoots.dynOnChargeComplete = function(): Void { atkRoots.playReleaseSfx(null, null); };
        atkRoots.dynOnTouchEntity = (inf) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var frames: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var frames3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var power: Dynamic = inf7.power;
        var trR7_var2: libs.Rand = null;
        var trR7_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR7_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR7_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR7_var15: Array<Float>;
                    trR7_var15 = power;
                    if (trR7_var15.length == 1) {
                        if (trR7_var3 || Cdb.NO_RANDOM) {
                            power3 = trR7_var15[0];
                        } else {
                            var trR7_var41: Float = trR7_var15[0];
                            var trR7_var19: Float;
                            if (trR7_var2 == null) {
                                trR7_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR7_var51: Float = (trR7_var2.seed * 16807.0) % 2147483647.0;
                                trR7_var2.seed = trR7_var51;
                                trR7_var19 = 0.9 + ((Std.int(trR7_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR7_var63: Float = trR7_var41 * trR7_var19;
                            power3 = (Type.typeof(trR7_var15[0]) == Type.ValueType.TInt ? Std.int((trR7_var63 > 0.0 ? trR7_var63 + 0.5 : (trR7_var63 < 0.0 ? trR7_var63 - 0.5 : 0.0))) : trR7_var63);
                        }
                    } else {
                        if (trR7_var3) {
                            power3 = (trR7_var15[0] + trR7_var15[1]) * 0.5;
                        } else {
                            if (trR7_var2 == null) {
                                var trR7_var94: Float = trR7_var15[0];
                                var trR7_var100: Float = trR7_var15[1];
                                power3 = trR7_var94 + Math.random() * (trR7_var100 - trR7_var94);
                            } else {
                                var trR7_var110: Float = trR7_var15[0];
                                var trR7_var118: Float = (trR7_var2.seed * 16807.0) % 2147483647.0;
                                trR7_var2.seed = trR7_var118;
                                power3 = trR7_var110 + ((Std.int(trR7_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR7_var15[1] - trR7_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power3, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf8: Rows.MobSkillRow = super.getOldSkillInfos("sporeAtk");
        var atkSpore: tool.skill.OldMobSkill = super.createOldMobSkill(inf8);
        atkSpore.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play(inf8.chargeAnim, null, null).loop(null);
};
        atkSpore.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.spr.get_anim().play(inf8.execAnim, null, null);
        this.action = en.mob.boss.BossAction.Spore;
        var cd2: tool.Cooldown = this.cd;
        var frames2: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(2000683008);
        if (get2 == null || !(frames2 < get2.frames) || !false) {
            if (frames2 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames2;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(2000683008, frames2);
                    cd2.fastCheck.set(2000683008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atkSpore.dynOnChargeComplete = () -> {
        var inf: Rows.MobSkillRow;
        var infPower: Dynamic;
        var infPower2: Float;
        var typeof: Type.ValueType;
        var str: String;
        var values2: Array<Float>;
        var value15: Float;
        var frames2: Float;
        var value16: Float;
        var value17: Float;
        var value18: Float;
        var value19: Float;
        var value20: Float;
        var value21: Float;
        var atk: tool.atk.AttackData;
        var sickle: en.mob.boss.gardener.Sickle;
        var sickleCd: tool.Cooldown;
        var value22: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var sickleCd2: tool.Cooldown;
        var value23: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst2: tool.Cooldown.ToolCdInst;
        atkSpore.playReleaseSfx(null, null);
        var bossRushModifiers2: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var moreSeeds: Int; var sicklesOnEveryAttack: Bool; var spawnPitcher: Bool; var spawnSpiker: Bool; } = this.bossRushModifiers;
            if (bossRushModifiers3.sicklesOnEveryAttack) {
                inf = this.getOldSkillInfos("sickle");
                infPower = inf.power;
                var trR8_var2: libs.Rand = null;
                var trR8_var3: Bool = false;
                if (infPower == null) {
                    infPower2 = 0.0;
                } else {
                    var trR8_typeof2: Type.ValueType = Type.typeof(infPower);
                    switch (trR8_typeof2) {
                        case TInt, TFloat:
                            infPower2 = cast(infPower, Float);
                        case TBool:
                            infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR8_var15: Array<Float>;
                            trR8_var15 = infPower;
                            if (trR8_var15.length == 1) {
                                if (trR8_var3 || Cdb.NO_RANDOM) {
                                    infPower2 = trR8_var15[0];
                                } else {
                                    var trR8_var41: Float = trR8_var15[0];
                                    var trR8_var19: Float;
                                    if (trR8_var2 == null) {
                                        trR8_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR8_var51: Float = (trR8_var2.seed * 16807.0) % 2147483647.0;
                                        trR8_var2.seed = trR8_var51;
                                        trR8_var19 = 0.9 + ((Std.int(trR8_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR8_var63: Float = trR8_var41 * trR8_var19;
                                    infPower2 = (Type.typeof(trR8_var15[0]) == Type.ValueType.TInt ? Std.int((trR8_var63 > 0.0 ? trR8_var63 + 0.5 : (trR8_var63 < 0.0 ? trR8_var63 - 0.5 : 0.0))) : trR8_var63);
                                }
                            } else {
                                if (trR8_var3) {
                                    infPower2 = (trR8_var15[0] + trR8_var15[1]) * 0.5;
                                } else {
                                    if (trR8_var2 == null) {
                                        var trR8_var94: Float = trR8_var15[0];
                                        var trR8_var100: Float = trR8_var15[1];
                                        infPower2 = trR8_var94 + Math.random() * (trR8_var100 - trR8_var94);
                                    } else {
                                        var trR8_var110: Float = trR8_var15[0];
                                        var trR8_var118: Float = (trR8_var2.seed * 16807.0) % 2147483647.0;
                                        trR8_var2.seed = trR8_var118;
                                        infPower2 = trR8_var110 + ((Std.int(trR8_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR8_var15[1] - trR8_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            infPower2 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                        default:
                            infPower2 = 0.0;
                    }
                }
                atk = tool.atk.AttackUtils.createFromMob(this, infPower2, null);
                sickle = this.doThrowSickle(atk, Math.PI * 5.0 / 4.0, cast(inf.props.speed, Float));
                sickle.cd._setF(1971322880, 0.1 * sickle.cd.baseFps, false);
                sickle = this.doThrowSickle(atk, Math.PI * 7.0 / 4.0, cast(inf.props.speed, Float));
                sickle.cd._setF(1971322880, 0.1 * sickle.cd.baseFps, false);
            }
        }
        return;
    };
        atkSpore.dynOnTouchEntity = (e) -> {};
        var inf9: Rows.MobSkillRow = super.getOldSkillInfos("stomp");
        var atkStomp: tool.skill.OldMobSkill = super.createOldMobSkill(inf9);
        atkStomp.addBelowRect(5.0, 3.0, cast 0, null, false);
        atkStomp.dynOnChargeStart = () -> {};
        atkStomp.dynOnAttackAnim = () -> {};
        atkStomp.dynOnChargeComplete = () -> {};
        atkStomp.dynOnTouchEntity = (inf) -> {
        var power3: Float;
        var frames2: String;
        var values: Array<Float>;
        var frames: Float;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var frames3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var power: Dynamic = inf9.power;
        var trR9_var2: libs.Rand = null;
        var trR9_var3: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var trR9_typeof2: Type.ValueType = Type.typeof(power);
            switch (trR9_typeof2) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR9_var15: Array<Float>;
                    trR9_var15 = power;
                    if (trR9_var15.length == 1) {
                        if (trR9_var3 || Cdb.NO_RANDOM) {
                            power3 = trR9_var15[0];
                        } else {
                            var trR9_var41: Float = trR9_var15[0];
                            var trR9_var19: Float;
                            if (trR9_var2 == null) {
                                trR9_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR9_var51: Float = (trR9_var2.seed * 16807.0) % 2147483647.0;
                                trR9_var2.seed = trR9_var51;
                                trR9_var19 = 0.9 + ((Std.int(trR9_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR9_var63: Float = trR9_var41 * trR9_var19;
                            power3 = (Type.typeof(trR9_var15[0]) == Type.ValueType.TInt ? Std.int((trR9_var63 > 0.0 ? trR9_var63 + 0.5 : (trR9_var63 < 0.0 ? trR9_var63 - 0.5 : 0.0))) : trR9_var63);
                        }
                    } else {
                        if (trR9_var3) {
                            power3 = (trR9_var15[0] + trR9_var15[1]) * 0.5;
                        } else {
                            if (trR9_var2 == null) {
                                var trR9_var94: Float = trR9_var15[0];
                                var trR9_var100: Float = trR9_var15[1];
                                power3 = trR9_var94 + Math.random() * (trR9_var100 - trR9_var94);
                            } else {
                                var trR9_var110: Float = trR9_var15[0];
                                var trR9_var118: Float = (trR9_var2.seed * 16807.0) % 2147483647.0;
                                trR9_var2.seed = trR9_var118;
                                power3 = trR9_var110 + ((Std.int(trR9_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR9_var15[1] - trR9_var110);
                            }
                        }
                    }
                case TClass(String):
                    power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power3, null);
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
                cd2._unsetK(1996488704);
            case "comeBackCeiling":
                this.spr.get_anim().resumeCurrentAnim();
                this.onCeiling = true;
                if (this.action == en.mob.boss.BossAction.PitchFork) {
                    this.spr.get_anim().play("atkPitchforkRemoval", null, null).stopOnLastFrame();
                }
                this.bounceBackToCeiling();
                var cd3: tool.Cooldown = this.cd;
                cd3._unsetK(1983905792);
                this.createMushMob();
            case "endLanding":
                var cd4: tool.Cooldown = this.cd;
                cd4._unsetK(2017460224);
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
                cd5._unsetK(1981808640);
            case "hoeEnd":
                if (this.currentHoeNbHit > 0) {
                    this.spr.get_anim().stopWithStateAnims();
                    this.atkHoe.resume();
                    var atkHoe: tool.skill.OldMobSkill = this.atkHoe;
                    var secToFrames: Float = atkHoe.secToFrames(0.0);
                    atkHoe.coolDownF = secToFrames;
                    atkHoe.onSetCooldown(secToFrames);
                    this.atkHoe.prepareOnOwnerTarget(null, null);
                    this.atkHoe.speedMod = this.currentSpeed * 1.5;
                }
            case "isAngryIntroAnimEnd":
                this.isAngryIntroAnim = false;
            case "isAngryLoopEnd":
                this.spr.get_anim().play("introAngry", null, null);
                var cd6: tool.Cooldown = this.cd;
                cd6._setF(2002780160, this.cd.baseFps, false);
                var audioTmp10 = this._level.lAudio;
                var loaderTmp10 = hxd.Res.get_loader();
                audioTmp10.playEvent(loaderTmp10.loadCache("sfx/enm/enm_gardener_shout.wav", hxd.res.Sound), 1.0, 1.0, null);
                var gameHero: en.Hero = this._level.game.hero;
                var dir: Int;
                if (gameHero == null) {
                    dir = this.dir;
                } else {
                    dir = ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
                }
                var dir2: Int = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
            case "isHittableTimer":
                this.set_isHittable(true);
                this.duringVineLaunch = false;
                var cd7: tool.Cooldown = this.cd;
                cd7._unsetK(1998585856);
            case "jump":
                this.onCeiling = true;
                var cd8: tool.Cooldown = this.cd;
                cd8._unsetK(140509184);
            case "shovelAppear":
                this.shovelAttack();
                var cd9: tool.Cooldown = this.cd;
                cd9._unsetK(2011168768);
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
                cd10._unsetK(2015363072);
            case "throwSpores":
                var audioTmp11 = this._level.lAudio;
                var loaderTmp11 = hxd.Res.get_loader();
                audioTmp11.playEventAt(loaderTmp11.loadCache("sfx/weapon/weapon_throwtorch_release.wav", hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                this.createSpores();
                var i: Int = 0;
                var n: Int = 5 + Std.random(6);
                while (i < n) {
                    i++;
                    this._level.fx.swampButterFly((this.cx + this.xr) * 24.0 - 1.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 72.0, this.butterflyColors[Std.random(6)]);
                }
            case "turnBackLookAtHero":
                var gameHero2: en.Hero = this._level.game.hero;
                var dir3: Int;
                if (gameHero2 == null) {
                    dir3 = this.dir;
                } else {
                    dir3 = ((this.cx + this.xr) * 24.0 > (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1);
                }
                var dir4: Int = (dir3 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir4) {
                    this.onDirChange(dir4);
                }
                @:bypassAccessor this.dir = dir4;
                this.spr.get_anim().play("introAngryLoop", null, null).loop(null);
                Audio.ME.playSpeechEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_gardener_hoe_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null);
            case "wateringAnticipation":
                var audioTmp12 = this._level.lAudio;
                var loaderTmp12 = hxd.Res.get_loader();
                var e: Event = audioTmp12.playEvent(loaderTmp12.loadCache("sfx/enm/enm_gardener_wateringCan.wav", hxd.res.Sound), 0.08, null, null);
                e.holdWhile(function(): Bool {
        var flag: Bool;
        var flag2: Bool;
        if (!this.onCeiling) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var arg0Cx: Int = this.cx;
                var n2: Int = this.cy + 1;
                if (!(levelMap.hasColl(arg0Cx, n2) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            flag2 = !flag;
        } else {
            flag2 = true;
        }
        if (flag2) {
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
                cd11._unsetK(2009071616);
                this.nextStep(null);
        }
    }

    public override function bump(_dx: Float, _dy: Float, ignoreResist: Null<Bool> = false): Void {
        if (this.action == en.mob.boss.BossAction.Vine) {
            return;
        }
        if ((this.isBuried || this.action == en.mob.boss.BossAction.Shovel) && _dy < 0.0) {
            return;
        }
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx: Int;
        var n: Int;
        var value: Float;
        var levelMap3: LevelMap;
        var value2: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx2: Int;
        var cy: Int;
        if (this.affects[15].length > 0 || this.affects[23].length > 0) {
            if (this._level != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    cx = this.cx;
                    n = this.cy + 1;
                    if ((levelMap2.hasColl(cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            cx2 = this.cx;
                            cy = this.cy;
                            flag = cx2 >= 0 && cx2 < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[cx2 + cy * levelMap4.wid] & 512 != 0;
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
        } else {
            flag = false;
        }
        if (flag && ignoreResist == false) {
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
        var xr: Float;
        if (super.aiLocked() || this.isWateringIntroAnim || this.isAngryIntroAnim) {
            var gameHero: en.Hero = this._level.game.hero;
            var flag: Bool;
            flag = gameHero._level != null && (gameHero._level == null ? null : gameHero._level.map) != null && ((gameHero._level == null ? null : gameHero._level.map).hasColl(gameHero.cx, gameHero.cy + 1) && gameHero.yr >= (gameHero._level == null ? null : gameHero._level.map).getGroundYr(gameHero.cx, gameHero.cy, gameHero.xr, gameHero.yr) && gameHero.dy == 0.0 || !gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1 && ({ var slopeMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map); var slopeX: Int = gameHero.cx; var slopeY: Int = gameHero.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag == true && this.isWateringIntroAnim) {
                this.isWateringIntroAnim = false;
                this.isAngryIntroAnim = true;
                var i: Int;
                i = 0;
                var n: Int;
                n = 20 + Std.random(11);
                while (i < n) {
                    i++;
                    var gameHero2: en.Hero;
                    gameHero2 = this._level.game.hero;
                    var gameHero3: en.Hero;
                    gameHero3 = this._level.game.hero;
                    var fx2: Fx;
                    fx2 = this._level.fx;
                    var cx3: Int;
                    cx3 = gameHero2.cx;
                    var cx4: Float;
                    cx4 = gameHero2.cx;
                    xr = gameHero2.xr;
                    var value: Float;
                    value = cx4 + xr;
                    var cy2: Int;
                    cy2 = gameHero3.cy;
                    xr = gameHero3.cy;
                    var yr3: Float;
                    yr3 = gameHero3.yr;
                    xr += gameHero3.yr;
                    xr *= 24.0;
                    fx2.swampRosesPetals(value * 24.0, xr, 8661076, cast -3);
                }
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(2023751680, 1.5 * this.cd.baseFps, false);
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(2025848832, 2.75 * this.cd.baseFps, false);
                for (mush in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6950) : Array<en.mob.boss.gardener.Mushroom>)) {
                    if (mush.gardenerBoss == null) {
                        mush.gardenerBoss = this;
                    }
                }
            }
            return;
        }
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
                        var doorSocle: en.active.EtheralDoorSocle;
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
        var flag2: Bool;
        flag2 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag2) {
            this.fallFloorStun(true);
        }
        return;
    }

    public function doActionAi(): Void {
        var enumIndex: Int = Type.enumIndex(this.phaseName);
        switch (enumIndex) {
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
        super.postUpdate();
        this.curActionTimeF += super.get_tmod();
        var offsetX: Int;
        var offsetY: Int;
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
                var n: Int;
                n = this.tw_roomLeftPointX + offsetX;
                var n2: Int;
                n2 = this.tw_roomTopLeftPointY + offsetY;
                var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                var value2: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                var value3: Float;
                value3 = value2 - this.hei / 2.0;
                var eOffX: Float;
                eOffX = e.offX;
                var eOffY: Float;
                eOffY = e.offY;
                var value4: Float;
                value4 = (this.cx + this.xr) * 24.0;
                var value5: Float;
                value5 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value6: Float;
                value6 = Math.sqrt((value4 - eOffX) * (value4 - eOffX) + (value5 - eOffY) * (value5 - eOffY));
                var value7: Float;
                value7 = value6 / ((cast 18) * 24.0);
                var value8: Float;
                value8 = n;
                var value9: Float;
                value9 = n2;
                e.render(value8, value9, value - 20.0, value3, (value7 < 0.0 ? 0.0 : (value7 > 1.0 ? 1.0 : value7)));
                var visible2: Bool;
                visible2 = this.visible;
                e.visible = visible2;
                for (part in (cast e.parts : Array<HSpriteBE>)) {
                    part.visible = visible2;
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
                var n3: Int;
                n3 = this.tw_roomLeftPointX + offsetX;
                var n4: Int;
                n4 = this.tw_roomTopLeftPointY + offsetY;
                var value10: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                var value11: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                var value12: Float;
                value12 = value11 - this.hei / 2.0;
                var eOffX2: Float;
                eOffX2 = e.offX;
                var eOffY2: Float;
                eOffY2 = e.offY;
                var value13: Float;
                value13 = (this.cx + this.xr) * 24.0;
                var value14: Float;
                value14 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value15: Float;
                value15 = Math.sqrt((value13 - eOffX2) * (value13 - eOffX2) + (value14 - eOffY2) * (value14 - eOffY2));
                var value16: Float;
                value16 = value15 / ((cast 18) * 24.0);
                var value17: Float;
                value17 = n3;
                var value18: Float;
                value18 = n4;
                e.render(value17, value18, value10 - 20.0, value12, (value16 < 0.0 ? 0.0 : (value16 > 1.0 ? 1.0 : value16)));
                var visible3: Bool;
                visible3 = this.visible;
                e.visible = visible3;
                for (part2 in (cast e.parts : Array<HSpriteBE>)) {
                    part2.visible = visible3;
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
                var n5: Int;
                n5 = this.tw_roomLeftPointX + offsetX;
                var n6: Int;
                n6 = this.tw_roomTopLeftPointY + offsetY;
                var value19: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                var value20: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                var value21: Float;
                value21 = value20 - this.hei / 2.0;
                var eOffX3: Float;
                eOffX3 = e.offX;
                var eOffY3: Float;
                eOffY3 = e.offY;
                var value22: Float;
                value22 = (this.cx + this.xr) * 24.0;
                var value23: Float;
                value23 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value24: Float;
                value24 = Math.sqrt((value22 - eOffX3) * (value22 - eOffX3) + (value23 - eOffY3) * (value23 - eOffY3));
                var value25: Float;
                value25 = value24 / ((cast 18) / 2.0 * 24.0);
                var value26: Float;
                value26 = n5;
                var value27: Float;
                value27 = n6;
                e.render(value26, value27, value19 - 20.0, value21, (value25 < 0.0 ? 0.0 : (value25 > 1.0 ? 1.0 : value25)));
                var visible4: Bool;
                visible4 = this.visible;
                e.visible = visible4;
                for (part3 in (cast e.parts : Array<HSpriteBE>)) {
                    part3.visible = visible4;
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
                var n7: Int;
                n7 = this.tw_roomRightPointX - offsetX;
                var n8: Int;
                n8 = this.tw_roomTopRightPointY + offsetY;
                var value28: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                var value29: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                var value30: Float;
                value30 = value29 - this.hei / 2.0;
                var eOffX4: Float;
                eOffX4 = e.offX;
                var eOffY4: Float;
                eOffY4 = e.offY;
                var value31: Float;
                value31 = (this.cx + this.xr) * 24.0;
                var value32: Float;
                value32 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value33: Float;
                value33 = Math.sqrt((value31 - eOffX4) * (value31 - eOffX4) + (value32 - eOffY4) * (value32 - eOffY4));
                var value34: Float;
                value34 = value33 / ((cast 18) / 2.0 * 24.0);
                var value35: Float;
                value35 = n7;
                var value36: Float;
                value36 = n8;
                e.render(value35, value36, value28 + 20.0, value30, (value34 < 0.0 ? 0.0 : (value34 > 1.0 ? 1.0 : value34)));
                var visible5: Bool;
                visible5 = this.visible;
                e.visible = visible5;
                for (part4 in (cast e.parts : Array<HSpriteBE>)) {
                    part4.visible = visible5;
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
                var n9: Int;
                n9 = this.tw_roomRightPointX - offsetX;
                var n10: Int;
                n10 = this.tw_roomTopRightPointY + offsetY;
                var value37: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                var value38: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                var value39: Float;
                value39 = value38 - this.hei / 2.0;
                var eOffX5: Float;
                eOffX5 = e.offX;
                var eOffY5: Float;
                eOffY5 = e.offY;
                var value40: Float;
                value40 = (this.cx + this.xr) * 24.0;
                var value41: Float;
                value41 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value42: Float;
                value42 = Math.sqrt((value40 - eOffX5) * (value40 - eOffX5) + (value41 - eOffY5) * (value41 - eOffY5));
                var value43: Float;
                value43 = value42 / ((cast 18) * 24.0);
                var value44: Float;
                value44 = n9;
                var value45: Float;
                value45 = n10;
                e.render(value44, value45, value37 + 20.0, value39, (value43 < 0.0 ? 0.0 : (value43 > 1.0 ? 1.0 : value43)));
                var visible6: Bool;
                visible6 = this.visible;
                e.visible = visible6;
                for (part5 in (cast e.parts : Array<HSpriteBE>)) {
                    part5.visible = visible6;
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
                var n11: Int;
                n11 = this.tw_roomRightPointX + offsetX;
                var n12: Int;
                n12 = this.tw_roomTopRightPointY + offsetY;
                var value46: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                var value47: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                var value48: Float;
                value48 = value47 - this.hei / 2.0;
                var value49: Float;
                if (this.isLigamentComingBack()) {
                    value49 = 1.0;
                } else {
                    var eOffX6: Float;
                    eOffX6 = e.offX;
                    var eOffY6: Float;
                    eOffY6 = e.offY;
                    var value50: Float;
                    value50 = (this.cx + this.xr) * 24.0;
                    var value51: Float;
                    value51 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value52: Float;
                    value52 = Math.sqrt((value50 - eOffX6) * (value50 - eOffX6) + (value51 - eOffY6) * (value51 - eOffY6)) / ((cast 18) * 24.0);
                    value49 = (value52 < 0.0 ? 0.0 : (value52 > 1.0 ? 1.0 : value52));
                }
                var value53: Float;
                value53 = n11;
                var value54: Float;
                value54 = n12;
                e.render(value53, value54, value46 + 20.0, value48, value49);
                var visible7: Bool;
                visible7 = this.visible;
                e.visible = visible7;
                for (part6 in (cast e.parts : Array<HSpriteBE>)) {
                    part6.visible = visible7;
                }
                i++;
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.counter++;
        var value: Float = this.cy + this.yr;
        if (value < this.roomOffsetY + 7) {
            this.cy = this.roomOffsetY + 7;
            this.yr = 0.0;
            this.dy = 0.0;
        }
        if (this.cd.fastCheck.exists(1990197248) && !this.cd._hasSetS(597688320, 0.03, false)) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
        }
        var flag: Bool;
        if (!this._level.game.hero.isChargingSkill()) {
            var gameHero: en.Hero = this._level.game.hero;
            flag = !(gameHero.collisionMode == CollisionMode.Ladder || gameHero.collisionMode == CollisionMode.WallGrab);
        } else {
            flag = false;
        }
        if (!flag && !this.isBeaten) {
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
        var hasSetS:Bool = this.cd._hasSetS(2057306112, 0.2, false);
        var flag2: Bool;
        if (!hasSetS) {
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            flag3 = group == "run";
        } else {
            flag3 = false;
        }
        if (flag3) {
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_gardener_run.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap4.getRoomAt(this.cx, this.cy);
        }
        var flag4: Bool;
        if (roomAt != null && this.battleZone != null) {
            var battleZone: Marker = this.battleZone;
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap5.getRoomAt(this.cx, this.cy);
            }
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            flag4 = !(cx3 >= roomAt2.x + battleZone.cx && cx3 < roomAt2.x + battleZone.cx + battleZone.width && cy2 >= roomAt2.y + battleZone.cy && cy2 < roomAt2.y + battleZone.cy + battleZone.height);
        } else {
            flag4 = false;
        }
        if (flag4) {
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
        var pointToCheckX: Int = this.cx + distDir * this.dir;
        for (mush in this.mushes) {
            var dist: Float;
            dist = Math.abs(pointToCheckX + this.xr - (mush.cx + mush.xr));
            if (dist < this.limitDistMushroom) {
                mush.willExplode();
            }
        }
    }

    public function initMushroomSide(): Void {
        var roomSide: Int;
        var plantCx: Int;
        if (this.leftCarn == false) {
            roomSide = 1;
            plantCx = this.mainRoomLeftX + 1;
        } else {
            roomSide = -1;
            plantCx = this.mainRoomRightX - 1;
        }
        var level2: pr.Level = this._level;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var groundY: Int = levelMap.getGroundY(this.cx, this.cy);
        var roomSide2: Null<Int> = roomSide;
        if (roomSide2 == null) {
            roomSide2 = 0;
        }
        var mush: en.mob.boss.gardener.Mushroom = new en.mob.boss.gardener.Mushroom(level2, plantCx, groundY, this, roomSide2);
        mush.init();
        this.mushesSide.push(mush);
        mush.sprScaleX = 0.0;
        mush.sprScaleY = 0.0;
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return mush.sprScaleX;
        }, function(_setV: Dynamic): Void {
            mush.sprScaleX = cast(_setV, Float);
        }, null, 1.0 * roomSide, TType.TElasticEnd, 400.0);
        _tween = this.tw.create_(function(): Dynamic {
            return mush.sprScaleY;
        }, function(_setV: Dynamic): Void {
            mush.sprScaleY = cast(_setV, Float);
        }, null, 1.0, TType.TElasticEnd, 400.0);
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
        var isLastSeed: Bool = (pr.Level.inlineL41(this._level.entitiesByClass, 14796) : Array<en.mob.boss.gardener.GardenerSeed>).length == 1;
        var hasSpiker: Bool = (pr.Level.inlineL41(this._level.entitiesByClass, 43653) : Array<en.mob.Spiker>).length > 0;
        if (this.bossRushModifiers.enabled && this.bossRushModifiers.spawnSpiker && isLastSeed && !hasSpiker && !this.cd._hasSetF(1973420032, 15.0 * this.cd.baseFps, false)) {
            var level2: pr.Level = this._level;
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var mob: en.mob.Spiker = new en.mob.Spiker(level2, posX, levelMap.getGroundY(this.cx, this.cy), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.trueLifeTier);
            mob.init();
            this.mobs.push(mob);
        } else {
            var mushroom: en.mob.boss.gardener.Mushroom = new en.mob.boss.gardener.Mushroom(this._level, posX, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy), this, 0);
            mushroom.init();
            this.mushes.push(mushroom);
        }
    }

    public function attackOnLigaments(): Void {
        var gameHero: en.Hero = this._level.game.hero;
        var side: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var _tween: Tween;
        if (side == -1) {
            var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            var n: Int = Std.int(value - 15.0);
            var tEaseOut: TType = TType.TEaseOut;
            _tween = this.tw.create_(function(): Dynamic {
                return this.tw_roomLeftPointX;
            }, function(_setV: Dynamic): Void {
                this.tw_roomLeftPointX = cast(_setV, Int);
            }, null, n, tEaseOut, 300.0);
            var value2: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var value3: Float = value2 - this.hei / 4.0;
            var value4: Int = Std.int(value3);
            var tEaseOut2: TType = TType.TEaseOut;
            _tween = this.tw.create_(function(): Dynamic {
                return this.tw_roomTopLeftPointY;
            }, function(_setV: Dynamic): Void {
                this.tw_roomTopLeftPointY = cast(_setV, Int);
            }, null, value4, tEaseOut2, 300.0);
            _tween.end(function(): Void {
            });
            this.upLigamentFromSource = true;
            if (this.rightLigamentAttacked || this.leftLigamentAttacked) {
                this.removeLigaments();
            }
            this.leftLigamentAttacked = true;
        } else {
            var value5: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            var n2: Int = Std.int(value5 + 15.0);
            var tEaseOut3: TType = TType.TEaseOut;
            _tween = this.tw.create_(function(): Dynamic {
                return this.tw_roomRightPointX;
            }, function(_setV: Dynamic): Void {
                this.tw_roomRightPointX = cast(_setV, Int);
            }, null, n2, tEaseOut3, 300.0);
            var value6: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var value7: Float = value6 - this.hei / 4.0;
            var value8: Int = Std.int(value7);
            var tEaseOut4: TType = TType.TEaseOut;
            _tween = this.tw.create_(function(): Dynamic {
                return this.tw_roomTopRightPointY;
            }, function(_setV: Dynamic): Void {
                this.tw_roomTopRightPointY = cast(_setV, Int);
            }, null, value8, tEaseOut4, 300.0);
            _tween.end(function(): Void {
            });
            this.upLigamentFromSource = true;
            if (this.rightLigamentAttacked || this.leftLigamentAttacked) {
                this.removeLigaments();
            }
            this.rightLigamentAttacked = true;
        }
    }

    public function removeLigaments(): Void {
        this.isLigamentRemoval = true;
        this.rightLigamentAttacked = true;
        this.leftLigamentAttacked = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1996488704);
        var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        var n: Int = Std.int(value - 15.0);
        var tEaseOut: TType = TType.TEaseOut;
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.tw_roomLeftPointX;
        }, function(_setV: Dynamic): Void {
            this.tw_roomLeftPointX = cast(_setV, Int);
        }, null, n, tEaseOut, 200.0);
        var value2: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        var n2: Int = Std.int(value2 + 15.0);
        var tEaseOut2: TType = TType.TEaseOut;
        _tween = this.tw.create_(function(): Dynamic {
            return this.tw_roomRightPointX;
        }, function(_setV: Dynamic): Void {
            this.tw_roomRightPointX = cast(_setV, Int);
        }, null, n2, tEaseOut2, 200.0);
        var value3: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var value4: Float = value3 - this.hei / 4.0;
        var value5: Int = Std.int(value4);
        var tEaseOut3: TType = TType.TEaseOut;
        _tween = this.tw.create_(function(): Dynamic {
            return this.tw_roomTopLeftPointY;
        }, function(_setV: Dynamic): Void {
            this.tw_roomTopLeftPointY = cast(_setV, Int);
        }, null, value5, tEaseOut3, 200.0);
        var value6: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var value7: Float = value6 - this.hei / 4.0;
        var value8: Int = Std.int(value7);
        var tEaseOut4: TType = TType.TEaseOut;
        _tween = this.tw.create_(function(): Dynamic {
            return this.tw_roomTopRightPointY;
        }, function(_setV: Dynamic): Void {
            this.tw_roomTopRightPointY = cast(_setV, Int);
        }, null, value8, tEaseOut4, 200.0);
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
            var ligamentSb: HSpriteBatch = this.ligamentSb;
            if (ligamentSb != null && ligamentSb.parent != null) {
                ligamentSb.parent.removeChild(ligamentSb);
            }
            this.ligamentSb = null;
            this.ligamentsLeft1 = null;
            this.ligamentsRight1 = null;
            this.ligamentsLeft2 = null;
            this.ligamentsRight2 = null;
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (!this.isLigamentRemoval && this.upLigamentFromSource) {
            if (this.leftLigamentAttacked) {
                var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                this.tw_roomLeftPointX = Std.int(value - 5.0);
                var value2: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                this.tw_roomTopLeftPointY = Std.int(value2 - this.hei / 4.0);
            } else {
                if (this.rightLigamentAttacked) {
                    var value3: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
                    this.tw_roomRightPointX = Std.int(value3 + 5.0);
                    var value4: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
                    this.tw_roomTopRightPointY = Std.int(value4 - this.hei / 4.0);
                }
            }
        }
    }

    public function addLigament(): Void {
        this.leftLigamentAttacked = false;
        this.rightLigamentAttacked = false;
        this.upLigamentFromSource = false;
        this.isLigamentRemoval = false;
        this.roomLeftPointX = Std.int(this.roomOffsetX * 24);
        var roomOffsetX2: Float = this.roomOffsetX;
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        this.roomRightPointX = Std.int((roomOffsetX2 + roomAt.wid / 1.75) * 24.0);
        this.roomTopPointY = Std.int((this.roomOffsetY + 1) * 24);
        var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        this.tw_roomLeftPointX = Std.int(value - 15.0);
        var value2: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        this.tw_roomRightPointX = Std.int(value2 + 15.0);
        var value3: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        this.tw_roomTopLeftPointY = Std.int(value3 - this.hei);
        var value4: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        this.tw_roomTopRightPointY = Std.int(value4 - this.hei);
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.tw_roomLeftPointX;
        }, function(_setV: Dynamic): Void {
            this.tw_roomLeftPointX = cast(_setV, Int);
        }, null, this.roomLeftPointX, TType.TEaseOut, 400.0);
        this.tw.create_(function(): Dynamic {
            return this.tw_roomRightPointX;
        }, function(_setV: Dynamic): Void {
            this.tw_roomRightPointX = cast(_setV, Int);
        }, null, this.roomRightPointX, TType.TEaseOut, 400.0);
        this.tw.create_(function(): Dynamic {
            return this.tw_roomTopLeftPointY;
        }, function(_setV: Dynamic): Void {
            this.tw_roomTopLeftPointY = cast(_setV, Int);
        }, null, this.roomTopPointY, TType.TEaseOut, 400.0);
        this.tw.create_(function(): Dynamic {
            return this.tw_roomTopRightPointY;
        }, function(_setV: Dynamic): Void {
            this.tw_roomTopRightPointY = cast(_setV, Int);
        }, null, this.roomTopPointY, TType.TEaseOut, 400.0);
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
            {
                var n: Int = 4;
                for (i in 0...n) {
                    var e = new tool.BrambleLigament(this.ligamentSb, 14 + i, 0.8 + Math.random() * 0.19999999999999996, 1);
                    e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                    e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                    e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                    this.ligamentsLeft1.push(e);
                }
            }
            {
                var n: Int = 4;
                for (i in 0...n) {
                    var e = new tool.BrambleLigament(this.ligamentSb, 10 + i, 0.8 + Math.random() * 0.19999999999999996, 2);
                    e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                    e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                    e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                    this.ligamentsLeft2.push(e);
                }
            }
            {
                var n: Int = 4;
                for (i in 0...n) {
                    var e = new tool.BrambleLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, 3);
                    e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                    e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                    e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                    this.ligamentsLeft3.push(e);
                }
            }
            this.ligamentsRight1 = ([] : Array<tool.BrambleLigament>);
            this.ligamentsRight2 = ([] : Array<tool.BrambleLigament>);
            this.ligamentsRight3 = ([] : Array<tool.BrambleLigament>);
            {
                var n: Int = 4;
                for (i in 0...n) {
                    var e = new tool.BrambleLigament(this.ligamentSb, 14 + i, 0.8 + Math.random() * 0.19999999999999996, 1);
                    e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                    e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                    e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                    this.ligamentsRight1.push(e);
                }
            }
            {
                var n: Int = 4;
                for (i in 0...n) {
                    var e = new tool.BrambleLigament(this.ligamentSb, 10 + i, 0.8 + Math.random() * 0.19999999999999996, 2);
                    e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                    e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                    e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                    this.ligamentsRight2.push(e);
                }
            }
            {
                var n: Int = 4;
                for (i in 0...n) {
                    var e = new tool.BrambleLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, 3);
                    e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                    e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                    e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                    this.ligamentsRight3.push(e);
                }
            }
        }
    }

    public function hoe(nbLoop: Int, speed: Float): Void {
        var maxSpeed: Float = (this.looped ? this.maxSpeed : speed);
        this.currentSpeed = maxSpeed;
        this.currentNbLoop = nbLoop;
        var aTarget: Entity = this.aTarget;
        var distC: Float;
        var value: Float;
        if (aTarget == null) {
            distC = 99999.0;
        } else {
            var value2: Float;
            if (aTarget == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                value = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                value2 = value3 * value3 + value * value;
            }
            distC = Math.sqrt(value2);
        }
        var flag: Bool;
        if (!this.onCeiling) {
            var flag2: Bool;
            flag2 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag = !flag2 && !this.isDashing;
        } else {
            flag = true;
        }
        if (flag) {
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
                    this.dx -= {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    cast(this._infos.props.speed, Float) * Math.max(1.0, this.currentSpeed / 4.0);
                    };
                }
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                @:bypassAccessor this.dir = -1;
            }
            if (this.cx < this.aTarget.cx) {
                if (this.dx < 0.6 * this.currentSpeed) {
                    this.dx += {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    cast(this._infos.props.speed, Float) * Math.max(1.0, this.currentSpeed / 4.0);
                    };
                }
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                @:bypassAccessor this.dir = 1;
            }
            this.action = en.mob.boss.BossAction.Run;
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (group != "run") {
                this.spr.get_anim().play("run", null, null).loop(null);
            }
        }
        var flag3: Bool;
        flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag3 && this.aTarget != null && this.aTarget.life > 0 && !super.hasSkillCharging() && !this.isDashing && this.midRangeMax >= distC) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = this.dir;
            var dir3: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            if (dir != dir3 && !this.spawnCarn) {
                var dir4: Int;
                dir4 = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir4) {
                    this.onDirChange(dir4);
                }
                @:bypassAccessor this.dir = dir4;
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
        this.set_isHittable(false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1998585856, 0.15 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(2027945984, 1.25 * this.cd.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(1981808640);
        var cd5: tool.Cooldown = this.cd;
        cd5._unsetK(1983905792);
        this.interruptSkills();
        this.cancelCeilingWalk();
        var anim: AnimManager = this.spr.get_anim();
        var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        if (group != "fall") {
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
        cd2._unsetK(2004877312);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(2006974464);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(2009071616);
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
        var oldSkill: OldSkill;
        if (this.tryToPreventDeathBool) {
            var anim: AnimManager = this.spr.get_anim();
            if ((!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null) != "death") {
                this.spr.get_anim().play("death", null, null).stopOnLastFrame();
            }
            return;
        }
        super.onTouchGround();
        if (this.isDashing || this.action == en.mob.boss.BossAction.Dashing) {
            this.bump(this.dir * -1 * 3.5, 0.0, null);
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("jumpLoad", null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2017460224, 0.3 * this.cd.baseFps, false);
            this.action = en.mob.boss.BossAction.Run;
            this.isDashing = false;
            return;
        }
        if (!(this.affects[8].length <= 0 && this.action != en.mob.boss.BossAction.Stun) && this.cd.fastCheck.exists(2027945984)) {
            this.cd._unsetK(2027945984);
            this.stunForS(1.5);
            var gameHero: en.Hero = this._level.game.hero;
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1000, Std.int((gameHero.brutalityTier + gameHero.survivalTier + gameHero.tacticTier) / 3.0), this);
            this.spr.get_anim().play("stunIdle", null, null);
            this.onCeiling = false;
            this.onCeilingPitchFork = false;
            this.nextStep(null);
            var audioTmp15 = this._level.lAudio;
            var loaderTmp15 = hxd.Res.get_loader();
            audioTmp15.playEventAt((cast loaderTmp15.loadCache("sfx/enm/enm_gardener_stomp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            return;
        }
        if (this.action == en.mob.boss.BossAction.Sickles && this.cd.fastCheck.exists(1990197248)) {
            oldSkill = super.getOldSkill("stomp");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "stomp";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            this.lockAiS(super.getOldSkillInfos("stomp").coolDown);
            this.cd._unsetK(1990197248);
            var audioTmp14 = this._level.lAudio;
            var loaderTmp14 = hxd.Res.get_loader();
            audioTmp14.playEventAt((cast loaderTmp14.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            this.spr.get_anim().play("stompLand", null, null).stopOnLastFrame();
            this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, null, null);
            this.onCeiling = false;
            this.onCeilingPitchFork = false;
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
            return;
        }
        if (this.action == en.mob.boss.BossAction.Sickles && !this.cd.fastCheck.exists(1988100096) && !this.sicklesFloatingAround) {
            this.set_isHittable(true);
            this.cd._setF(1988100096, 1.0 / this.currentSpeed * this.cd.baseFps, false);
            this._level.fx.mushroomAnnounce(this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0);
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 8206400, 5188388, cast 1);
            this.spr.get_anim().stopWithStateAnims();
            this.onCeiling = false;
            this.onCeilingPitchFork = false;
            oldSkill = super.getOldSkill("sickleAtkA");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "sickleAtkA";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            this.nbSickle++;
        }
        if (super.aiLocked() && !this.isBuried && this.action != en.mob.boss.BossAction.Shovel && this.action != en.mob.boss.BossAction.Sickles) {
            this.set_isHittable(true);
            this.onCeiling = false;
            this.spr.get_anim().play("stunIdle", null, null);
        }
    }

    public function bounceBackToCeiling(): Void {
        this.gravity = 0.0;
        this.hasGravity = false;
        this.onCeilingPitchFork = true;
        this.bump(0.0, -0.35, true);
        this.offsetCamY = -72;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(2004877312);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(140509184);
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(140509184, 0.5 / this.currentSpeed * this.cd.baseFps, false);
        this.spr.get_anim().play("atkPitchforkRemoval", null, null).onEnd(this.atkPitchForkLoad);
    }

    public function atkPitchForkLoad(): Void {
        this.spr.get_anim().play("loadAtkPitchfork", null, null).loop(null);
    }

    public function jumpToCeiling(speed: Float): Void {
        var maxSpeed: Float = (this.looped ? this.maxSpeed : speed);
        this.currentSpeed = maxSpeed;
        var flag: Bool;
        if (!this.onCeiling) {
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            flag = group != "jumpLoad";
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && this.action != en.mob.boss.BossAction.Jump && this.action != en.mob.boss.BossAction.Vine) {
            flag2 = true;
        } else {
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        }
        if (flag2) {
            this.offsetCamY = -72;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2032140288, 0.5 / this.currentSpeed * this.cd.baseFps, false);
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
        if (!zoom) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic {
                return viewport2.zoom;
            }, function(obj: Dynamic): Void {
                viewport2.set_zoom(cast(obj, Float));
            }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
            this.extraOffsetY = 0;
        } else {
            var viewport3: Viewport = this._level.viewport;
            var defaultZoom: Float = this.defaultZoom;
            var tw3: Tweenie = viewport3.tw;
            tw3.create_(function(): Dynamic {
                return viewport3.zoom;
            }, function(obj: Dynamic): Void {
                viewport3.set_zoom(cast(obj, Float));
            }, null, defaultZoom, null, 500.0).update(viewport3.updateSizes);
            this.extraOffsetY = 100;
        }
    }

    public function wateringCan(nbLoop: Int, speed: Float): Void {
        var maxSpeed: Float = (this.looped ? this.maxSpeed : speed);
        this.currentSpeed = maxSpeed;
        this.currentNbLoop = nbLoop;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("wateringCan");
        if (!this.onCeiling && this.action != en.mob.boss.BossAction.Vine && !this.cd.fastCheck.exists(2006974464) && !this.cd.fastCheck.exists(2027945984)) {
            if (!this.cd._hasSetF(2051014656, 2.0 * this.cd.baseFps, false)) {
                this.toggleVisibility(true);
            }
            this.cd._setF(2006974464, 1.0 / this.currentSpeed * this.cd.baseFps, false);
            this.jumpToCeiling(speed);
            return;
        }
        if (this.onCeiling && !this.cd.fastCheck.exists(2027945984) && this.aTarget != null) {
            if (!this.cd.fastCheck.exists(2009071616)) {
                this.cd._setF(2009071616, cast(inf.props.duration, Float) / this.currentSpeed * this.cd.baseFps, false);
                this.cd._setF(2053111808, 0.5 * this.cd.baseFps, false);
            }
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (group != super.getOldSkillInfos("wateringCan").execAnim) {
                this.spr.get_anim().play(super.getOldSkillInfos("wateringCan").execAnim, null, null).loop(null);
            }
            this.gravity = 0.0;
            this.dy = 0.0;
            if (!this.cd.fastCheck.exists(2053111808)) {
                this._level.fx.waterShower((this.cx + this.xr) * 24.0 + this.dir * 20, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 55.0, 30.0, 10.0, this.waterPoisonColorLight);
                this._level.fx.waterSpout((this.cx + this.xr) * 24.0 + this.dir * 15 + 25.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 65.0, 1, this.waterPoisonColorLight);
                this._level.fx.waterSpout((this.cx + this.xr) * 24.0 + this.dir * 15 - 15.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 65.0, -1, this.waterPoisonColorLight);
                if (this.cd._hasSetF(2055208960, 0.5 * this.cd.baseFps, false)) {
                    this._level.fx.mushSpores((this.cx + this.xr) * 24.0, ((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) + 1) * 24, -0.5 + Math.random(), 0, 0.2);
                    var oldSkill: OldSkill = super.getOldSkill("wateringCan");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "wateringCan";
                    }
                    var atkRoots: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                    atkRoots.removeAllAreas();
                    atkRoots.addBelowRect(3.0, 10.0, cast 0, cast 1, false);
                    var oldSkill2: OldSkill = super.getOldSkill("wateringCan");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "wateringCan";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    this.spr.get_anim().play(super.getOldSkillInfos("wateringCan").execAnim, null, null).loop(null);
                }
                var gameHero: en.Hero = this._level.game.hero;
                var value: Float = gameHero.cx + gameHero.xr - (this.cx + this.xr);
                var flag: Bool;
                if ((value < 0.0 ? -value : value) < 2.0) {
                    var gameHero2: en.Hero = this._level.game.hero;
                    flag = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
                } else {
                    flag = false;
                }
                if (flag) {
                    this._level.game.hero.stopClimbing();
                }
            }
            if (this.aTarget.cx < this.cx) {
                if (-0.6 * this.currentSpeed < this.dx) {
                    this.dx -= cast(inf.props.speed, Float) * (1.0 + (this.currentSpeed - 1.0) / 2.0);
                }
                var spr2: HSprite = this.spr;
                spr2.scaleX = -1.0;
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                @:bypassAccessor this.dir = -1;
            }
            if (this.cx < this.aTarget.cx) {
                var spr3: HSprite = this.spr;
                spr3.scaleX = 1.0;
                if (this.dx < 0.6 * this.currentSpeed) {
                    this.dx += cast(inf.props.speed, Float) * (1.0 + (this.currentSpeed - 1.0) / 2.0);
                }
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                @:bypassAccessor this.dir = 1;
            }
        }
    }

    public function pitchFork(nbLoop: Int, speed: Float): Void {
        var maxSpeed: Float = (this.looped ? this.maxSpeed : speed);
        this.currentSpeed = maxSpeed;
        this.currentNbLoop = nbLoop;
        var flag: Bool;
        if (this.onCeiling) {
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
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
        } else {
            flag = true;
        }
        if (flag && this.action != en.mob.boss.BossAction.Vine) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2004877312, 1.5 / this.currentSpeed * this.cd.baseFps, false);
            this.jumpToCeiling(speed);
            this.onCeilingPitchFork = true;
            return;
        }
        if (this.onCeilingPitchFork && !this.cd.fastCheck.exists(2027945984) && this.aTarget != null) {
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            var flag2: Bool;
            if (group != "loadAtkPitchfork") {
                var anim2: AnimManager;
                anim2 = this.spr.get_anim();
                var group2: String = (!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[0].group : null);
                flag2 = group2 != "atkPitchforkRemoval";
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.spr.get_anim().play("loadAtkPitchfork", null, null).loop(null);
            }
            this.gravity = 0.0;
            var aTarget: Entity = this.aTarget;
            var value: Float = aTarget.cx + aTarget.xr - (this.cx + this.xr);
            if ((value < 0.0 ? -value : value) > 1.3) {
                this.dy = 0.0;
                if (this.aTarget.cx < this.cx) {
                    var dx2: Float;
                    dx2 = this.dx;
                    if (-0.6 * this.currentSpeed < dx2) {
                        this.dx -= 0.15 * this.currentSpeed;
                    }
                    var spr2: HSprite;
                    spr2 = this.spr;
                    spr2.scaleX = -1.0;
                    var rtBatchDir = -1;
                    if (this.onDirChange != null && this.dir != rtBatchDir) {
                        this.onDirChange(rtBatchDir);
                    }
                    @:bypassAccessor this.dir = rtBatchDir;
                }
                if (this.cx < this.aTarget.cx) {
                    var spr3: HSprite;
                    spr3 = this.spr;
                    spr3.scaleX = 1.0;
                    var dx3: Float;
                    dx3 = this.dx;
                    if (dx3 < 0.6 * this.currentSpeed) {
                        this.dx += 0.15 * this.currentSpeed;
                    }
                    var rtDirection = 1;
                    if (this.onDirChange != null && this.dir != rtDirection) {
                        this.onDirChange(rtDirection);
                    }
                    @:bypassAccessor this.dir = rtDirection;
                }
            } else {
                if (!this.cd.fastCheck.exists(2004877312)) {
                    if (this.nbPitchFork >= nbLoop) {
                        this.cancelCeilingWalk();
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        cd3._unsetK(2004877312);
                        this.nextStep(null);
                        this.nbPitchFork = 0;
                        return;
                    }
                    var oldSkill: OldSkill;
                    oldSkill = super.getOldSkill("pitchForkAtk");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "pitchForkAtk";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    var oldSkill2: OldSkill;
                    oldSkill2 = super.getOldSkill("pitchForkAtk");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "pitchForkAtk";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).speedMod = this.currentSpeed;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(2004877312, 0.8 / this.currentSpeed * this.cd.baseFps, false);
                    this.action = en.mob.boss.BossAction.PitchFork;
                    this.nbPitchFork++;
                }
            }
        }
    }

    public function createMushMob(): Void {
        var e: en.Mob;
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
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return e.sprScaleX;
        }, function(_setV: Dynamic): Void {
            e.sprScaleX = cast(_setV, Float);
        }, null, 1.0, TType.TElasticEnd, 400.0);
        _tween = this.tw.create_(function(): Dynamic {
            return e.sprScaleY;
        }, function(_setV: Dynamic): Void {
            e.sprScaleY = cast(_setV, Float);
        }, null, 1.0, TType.TElasticEnd, 400.0);
        this._level.fx.chargeSemiCircle(e.cx, e.cy, 1.0, 1.0, 11218261);
    }

    public function sickles(nbLoop: Int, speed: Float): Void {
        var flag: Bool;
        if (this.nbSickle >= nbLoop) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        if (flag) {
            this.nbSickle = 0;
            this.nextStep(false);
            return;
        }
        var maxSpeed: Float = (this.looped ? this.maxSpeed : speed);
        this.currentSpeed = maxSpeed;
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
                var spr2: HSprite = this.spr;
                spr2.scaleX = -1.0;
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                @:bypassAccessor this.dir = -1;
            }
            if (this.cx < this.mainRoomCenterX + this.roomOffsetX) {
                var spr3: HSprite = this.spr;
                spr3.scaleX = 1.0;
                if (this.dx < 0.6 * this.currentSpeed) {
                    this.dx += 0.15 * this.currentSpeed;
                }
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                @:bypassAccessor this.dir = 1;
            }
            this.action = en.mob.boss.BossAction.Sickles;
            var flag2: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag3: Bool;
            if (flag2) {
                var anim: AnimManager = this.spr.get_anim();
                var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
                flag3 = group != "run";
            } else {
                flag3 = false;
            }
            if (flag3) {
                this.cy = this.roomFloorY;
                this.spr.get_anim().play("run", null, null).loop(null);
            } else {
                var flag4: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var flag5: Bool;
                if (flag4 == false) {
                    var anim2: AnimManager = this.spr.get_anim();
                    var group2: String = (!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[0].group : null);
                    flag5 = group2 != "fall";
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    this.spr.get_anim().play("fall", null, null).loop(null);
                }
            }
        } else {
            var flag6: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag6) {
                var ffloor: Float;
                if (!this.cd.fastCheck.exists(2040528896) && !this.sicklesFloatingAround) {
                    var cd2: tool.Cooldown = this.cd;
                    ffloor = Math.ffloor(1.0 / this.currentSpeed * this.cd.baseFps * 1000.0);
                    ffloor /= 1000.0;
                    var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(2040528896);
                    if (get2 == null || !(ffloor < get2.frames) || !false) {
                        if (ffloor <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = ffloor;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(2040528896, ffloor);
                                cd2.fastCheck.set(2040528896, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    this.spr.get_anim().play("jumpLoad", null, null).loop(null);
                }
                var anim3: AnimManager = this.spr.get_anim();
                var group3: String = (!anim3.destroyed && anim3.stack.length > 0 ? anim3.stack[0].group : null);
                if (group3 == "jumpLoad" && !this.cd.fastCheck.exists(2044723200) && !this.sicklesFloatingAround) {
                    var cd3: tool.Cooldown = this.cd;
                    ffloor = Math.ffloor(0.4 / this.currentSpeed * this.cd.baseFps * 1000.0);
                    ffloor /= 1000.0;
                    var get3: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(2044723200);
                    if (get3 == null || !(ffloor < get3.frames) || !false) {
                        if (ffloor <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = ffloor;
                            } else {
                                var cdInst2: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(2044723200, ffloor);
                                cd3.fastCheck.set(2044723200, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var cd4: tool.Cooldown = this.cd;
                    ffloor = Math.ffloor(0.7 / this.currentSpeed * this.cd.baseFps * 1000.0);
                    ffloor /= 1000.0;
                    var get4: tool.Cooldown.ToolCdInst = cd4.fastCheck.get(2046820352);
                    if (get4 == null || !(ffloor < get4.frames) || !false) {
                        if (ffloor <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = ffloor;
                            } else {
                                var cdInst3: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(2046820352, ffloor);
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
                var flag7: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag7 == false && !this.cd.fastCheck.exists(2048917504) && !this.cd.fastCheck.exists(2044723200) && !this.sicklesFloatingAround) {
                    this.cd._setS(2048917504, 1.0 / this.currentSpeed, false);
                    var cd6: tool.Cooldown = this.cd;
                    cd6._unsetK(2046820352);
                    this.spr.get_anim().stopWithStateAnims();
                    var oldSkill: OldSkill = super.getOldSkill("sickleAtkB");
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
        var infPower2: Float;
        var flag: Bool;
        if (!this.cd.fastCheck.exists(1986002944)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1988100096);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1986002944, 1.0 / this.currentSpeed * this.cd.baseFps, false);
            this.action = en.mob.boss.BossAction.Attack;
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("sickle");
            var infPower: Dynamic = inf.power;
            var trR0_var2: libs.Rand = null;
            var trR0_var3: Bool = false;
            if (infPower == null) {
                infPower2 = 0.0;
            } else {
                var trR0_typeof2: Type.ValueType = Type.typeof(infPower);
                switch (trR0_typeof2) {
                    case TInt, TFloat:
                        infPower2 = cast(infPower, Float);
                    case TBool:
                        infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var trR0_var15: Array<Float>;
                        trR0_var15 = infPower;
                        if (trR0_var15.length == 1) {
                            if (trR0_var3 || Cdb.NO_RANDOM) {
                                infPower2 = trR0_var15[0];
                            } else {
                                var trR0_var41: Float = trR0_var15[0];
                                var trR0_var19: Float;
                                if (trR0_var2 == null) {
                                    trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                    trR0_var2.seed = trR0_var51;
                                    trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var trR0_var63: Float = trR0_var41 * trR0_var19;
                                infPower2 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                            }
                        } else {
                            if (trR0_var3) {
                                infPower2 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                            } else {
                                if (trR0_var2 == null) {
                                    var trR0_var94: Float = trR0_var15[0];
                                    var trR0_var100: Float = trR0_var15[1];
                                    infPower2 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                } else {
                                    var trR0_var110: Float = trR0_var15[0];
                                    var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                    trR0_var2.seed = trR0_var118;
                                    infPower2 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                }
                            }
                        }
                    case TClass(String):
                        infPower2 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                    default:
                        infPower2 = 0.0;
                }
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, infPower2, null);
            {
                var angle: Float = Math.PI / 4.0;
                if (!airSickle) {
                    angle += Math.PI / 8.0;
                }
                var sickle: en.mob.boss.gardener.Sickle = this.doThrowSickle(a, angle, cast(inf.props.speed, Float));
                this.sicklesAr.push(sickle);
            }
            {
                var angle = Math.PI * 3.0 / 4.0;
                if (!airSickle) {
                    angle = angle - Math.PI / 8.0;
                }
                var sickle2: en.mob.boss.gardener.Sickle = this.doThrowSickle(a, angle, cast(inf.props.speed, Float));
                this.sicklesAr.push(sickle2);
            }
            if (this.bossRushModifiers.enabled && this.bossRushModifiers.sicklesOnEveryAttack) {
                this.doThrowSickle(a, Math.PI * 5.0 / 4.0, cast(inf.props.speed, Float) * 0.8);
                this.doThrowSickle(a, Math.PI * 7.0 / 4.0, cast(inf.props.speed, Float) * 0.8);
            }
            this.sicklesFloatingAround = true;
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag) {
                this.lockAiS(1.0);
            }
        }
    }

    public function endAirSickle(): Void {
        this.action = en.mob.boss.BossAction.Sickles;
        this.gravity = 0.065 * 3 * this.currentSpeed;
        this.hasGravity = true;
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 100.0, null);
        this.spr.get_anim().play("stomp", null, null).loop(null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1990197248, 1.25 * this.cd.baseFps, false);
        var ox: Int = 3;
        this._level.fx.diveAttack((this.cx + this.xr) * 24.0 + ox * 24, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = 2;
        this._level.fx.diveAttack((this.cx + this.xr) * 24.0 + ox * 24, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = 1;
        this._level.fx.diveAttack((this.cx + this.xr) * 24.0 + ox * 24, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = 0;
        this._level.fx.diveAttack((this.cx + this.xr) * 24.0 + ox * 24, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = -1;
        this._level.fx.diveAttack((this.cx + this.xr) * 24.0 + ox * 24, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
        ox = -2;
        this._level.fx.diveAttack((this.cx + this.xr) * 24.0 + ox * 24, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24, 16724787, 0.7);
    }

    public function atkSickleReverse(s: en.mob.boss.gardener.Sickle): Void {
        this.sicklesAr.remove(s);
        if (this.sicklesAr.length == 0) {
            this.sicklesFloatingAround = false;
        }
    }

    public function sporeAtk(nbLoop: Int, speed: Float): Void {
        var maxSpeed: Float = (this.looped ? this.maxSpeed : speed);
        this.currentSpeed = maxSpeed;
        this.currentNbLoop = nbLoop;
        var flag: Bool;
        if (!this.onCeiling) {
            var flag2: Bool;
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag) {
            this.cancelCeilingWalk();
        }
        if (this.isBuried) {
            this.unBuried();
            return;
        }
        var flag3: Bool;
        if (!this.isBuried && !this.cd.fastCheck.exists(2015363072)) {
            if (this._level != null) {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap4 != null) {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int;
                    cx3 = this.cx;
                    var n2: Int;
                    n2 = this.cy + 1;
                    var levelMap6: LevelMap;
                    var cx4: Int;
                    var cy2: Int;
                    if ((levelMap5.hasColl(cx3, n2)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag3 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = this._level.map;
                            }
                            cx4 = this.cx;
                            cy2 = this.cy;
                            flag3 = cx4 >= 0 && cx4 < levelMap6.wid && cy2 >= 0 && cy2 < levelMap6.hei && levelMap6.collisions[cx4 + cy2 * levelMap6.wid] & 512 != 0;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        if (flag3 && this.mushes.length == 0) {
            this.action = en.mob.boss.BossAction.Spore;
            this.spr.get_anim().stopWithStateAnims();
            var oldSkill: OldSkill = super.getOldSkill("sporeAtk");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "sporeAtk";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            this.spr.get_anim().stack[0].speed = this.currentSpeed;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2015363072, 1.0 / this.currentSpeed * this.cd.baseFps, false);
        } else {
            if (this.mushes.length != 0) {
                this.nextStep(null);
            }
        }
    }

    public function getRandFloorCx(): Int {
        var n: Int = this.mainRoomLeftX + 3;
        return n + Std.random(this.mainRoomRightX - 3 - n + 1);
    }

    public function createSpores(): Void {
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
                    var indexOf: Int;
                    indexOf = this.mushesCx.indexOf(pickedCx - 1, null);
                    if (indexOf == -1 || this.mushesCx.indexOf(pickedCx + 1, null) == -1) {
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
        var maxSpeed: Float = (this.looped ? this.maxSpeed : speed);
        this.currentSpeed = maxSpeed;
        this.currentNbLoop = nbLoop;
        if (!this.isBuried && !this.cd.fastCheck.exists(2034237440) && !this.cd.fastCheck.exists(1994391552) && this.action != en.mob.boss.BossAction.ShovelAtk && this.action != en.mob.boss.BossAction.ShovelUp && this.action != en.mob.boss.BossAction.ShovelAppear) {
            this.action = en.mob.boss.BossAction.Shovel;
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("shovelBurry", null, null).stopOnLastFrame();
            this.spr.get_anim().stack[0].speed = cast(super.getOldSkillInfos("shovelBurry").chargeAnimSpd, Float) * this.currentSpeed;
            var rpCd = this.cd;
            var rpBase = this.cd;
            rpCd._setF(2034237440, cast(super.getOldSkillInfos("shovelBurry").execAnimSpd, Float) / this.currentSpeed * rpBase.baseFps, false);
            return;
        }
        if (!this.isBuried && this.cd.fastCheck.exists(2034237440) && !this.cd.fastCheck.exists(1992294400)) {
            this.spr.get_anim().resumeCurrentAnim();
            if (!this.cd._hasSetF(2036334592, 0.75 * this.cd.baseFps, false)) {
                this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
                var audioTmp16 = this._level.lAudio;
                var loaderTmp16 = hxd.Res.get_loader();
                audioTmp16.playEventAt((cast loaderTmp16.loadCache("sfx/enm/enm_gardener_burry.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(2034237440);
            var frames: Float = (get4 == null ? 0.0 : get4.frames);
            if (frames / this.cd.baseFps < 1.0 / this.currentSpeed && this.mushes.length > 0) {
                var mushe: en.mob.boss.gardener.Mushroom = this.mushes[0];
                var distXFirstMush: Float = ((mushe.cx + mushe.xr) * 24.0 - (this.cx + this.xr) * 24.0) / 100.0;
                this.dx = distXFirstMush;
                if (!this.cd._hasSetF(2038431744, 0.25 * this.cd.baseFps, false)) {
                    var audioTmp17 = this._level.lAudio;
                    var loaderTmp17 = hxd.Res.get_loader();
                    audioTmp17.playEventAt((cast loaderTmp17.loadCache("sfx/enm/enm_gardener_shovelDig.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                }
            }
            var get6: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(2034237440);
            var frames2: Float = (get6 == null ? 0.0 : get6.frames);
            if (frames2 / this.cd.baseFps < 0.3 / this.currentSpeed) {
                this.isBuried = true;
                this.set_isHittable(false);
            }
        } else {
            if (this.isBuried) {
                var spr: HSprite;
                var spr2: HSprite;
                if (this.mushes.length > 0 && !this.mushes[0].willBeThrown && !this.cd.fastCheck.exists(1994391552)) {
                        this.action = en.mob.boss.BossAction.ShovelUp;
                        this.spr.get_anim().stopWithStateAnims();
                        this.mushes[0].willBeThrown = true;
                        var audioTmp18 = this._level.lAudio;
                        var loaderTmp18 = hxd.Res.get_loader();
                        audioTmp18.playEventAt((cast loaderTmp18.loadCache("sfx/enm/enm_gardener_digUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        var oldSkill: OldSkill = super.getOldSkill("shovelUp");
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
            var rpCd = this.cd;
            var rpBase = this.cd;
                            rpCd._setF(2011168768, super.getOldSkillInfos("shovelAppear").coolDown / this.currentSpeed * rpBase.baseFps, false);
                            var value = this._level.game.hero.cx - this.roomOffsetX + this.xr;
                            if (this.mainRoomCenterX < value) {
                                this.cx = this._level.game.hero.cx - 4;
                    var rpDir = 1;
                                if (this.onDirChange != null && this.dir != rpDir) {
                                    this.onDirChange(rpDir);
                                }
                                @:bypassAccessor this.dir = rpDir;
                                spr = this.spr;
                                spr.scaleX = 1.0;
                                this.xr = 0.5;
                            } else {
                                this.cx = this._level.game.hero.cx + 4;
                    var rpDir = -1;
                                if (this.onDirChange != null && this.dir != rpDir) {
                                    this.onDirChange(rpDir);
                                }
                                @:bypassAccessor this.dir = rpDir;
                                spr2 = this.spr;
                                spr2.scaleX = -1.0;
                                this.xr = 0.5;
                            }
                            this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
                            this.spr.get_anim().stopWithStateAnims();
                            this.spr.get_anim().play("shovelAppear", null, null);
                            this.spr.get_anim().stack[0].speed = this.currentSpeed;
                            var audioTmp19 = this._level.lAudio;
                            var loaderTmp19 = hxd.Res.get_loader();
                            audioTmp19.playEventAt((cast loaderTmp19.loadCache("sfx/enm/enm_gardener_rise.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        }
                    }
            }
        }
    }

    public function shovelAttack(): Void {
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
        cd2._unsetK(2011168768);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(2013265920, super.getOldSkillInfos("shovel").coolDown / this.currentSpeed * cd3.baseFps, false);
        this.action = en.mob.boss.BossAction.ShovelAtk;
    }

    public function shovelDisappear(): Void {
        if (this.isBuried && !this.cd.fastCheck.exists(2019557376) && this.action == en.mob.boss.BossAction.ShovelAtk) {
            this.action = en.mob.boss.BossAction.ShovelDisappear;
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("shovelDisappear", null, null);
            this.spr.get_anim().stack[0].speed = this.currentSpeed;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2019557376, super.getOldSkillInfos("shovelDisappear").coolDown / this.currentSpeed * cd2.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(2021654528, super.getOldSkillInfos("shovelDisappear").coolDown / 2.0 / this.currentSpeed * cd3.baseFps, false);
            this.spr.get_anim().onEnd(this.shovelDisappear_end);
            this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, false, null);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_gardener_hide.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        if (this.isBuried && !this.cd.fastCheck.exists(2030043136)) {
            this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1.0, 5388842, null, null);
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("shovelEndAppear", null, null);
            this.spr.get_anim().stack[0].speed = this.currentSpeed;
            this.set_isHittable(true);
            var cd2: tool.Cooldown = this.cd;
            this.cd._setF(2030043136, super.getOldSkillInfos("shovelAppear").coolDown / this.currentSpeed * cd2.baseFps, false);
            this.spr.get_anim().onEnd(this.shovelEndAppear_end);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_gardener_rise.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        cd2._unsetK(1994391552);
        this.isBuried = true;
    }

    public function createAlly(k: String, markerId: String, elite: Null<Bool>): en.Mob {
        if (elite == null) {
            false;
        }
        var level2: pr.Level = this._level;
        var cx2: Int = this.cx;
        var roomFloorY2: Int = this.roomFloorY;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var e: en.Mob = en.Mob.create(k, level2, cx2, roomFloorY2, levelMap.mobDmgTier);
        e.setAffectS(35, 99999.0);
        e.setAffectS(63, 3.0);
        e.setNemesisTarget(this.aTarget);
        var i: Int = 0;
        var countAffect: Int = super.countAffect(115);
        while (i < countAffect) {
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
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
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
        if (!flag) {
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
        if (!this.cd.fastCheck.exists(1977614336)) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
            if (get2 == null || !(frames < get2.frames)) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(54525952, frames);
                        cd2.fastCheck.set(54525952, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function lockAiF(frames: Float): Void {
        if (!this.cd.fastCheck.exists(1977614336)) {
            var cd2: tool.Cooldown = this.cd;
            var frames2: Float = Math.ffloor(frames * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
            if (get2 == null || !(frames2 < get2.frames)) {
                if (frames2 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames2;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(54525952, frames2);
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
        var lifePercent2: Float = lifePercent;
        var value: Float = 100.0 / this.totalLifeQuarter;
        var value2: Float = this.currentLifeQuarter - 1;
        if (lifePercent2 < value * value2 && this.isNextStepANewPhase == false) {
            this.currentLifeQuarter--;
            this.isNextStepANewPhase = true;
        }
    }

    public override function onDie(): Void {
        if (this.isBeaten) {
            return;
        }
        var flag: Bool;
        if (this.ligamentsLeft1 == null && !this.onCeiling) {
            var flag2: Bool;
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag) {
            this.cancelCeilingWalk();
        }
        this.isBeaten = true;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        var rtPaired2131Obj = Audio.ME;
        var rtPaired2131Loader = hxd.Res.get_loader();
        rtPaired2131Obj.playUIEvent(rtPaired2131Loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound), null);
        this.removeLigaments();
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 1.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 1.0, null, null, null, null, null, null);
        for (i in 0...(this.mushesSide.length)) {
            if (this.mushesSide[i] != null) {
                this.mushesSide[i].kill();
            }
        }
        for (i in 0...(this.mushes.length)) {
            if (this.mushes[i] != null) {
                this.mushes[i].kill();
            }
        }
        for (i in 0...(this.mobs.length)) {
            if (this.mobs[i] != null) {
                this.mobs[i].kill();
            }
        }
        for (i in 0...(this.sicklesAr.length)) {
            if (this.sicklesAr[i] != null) {
                this.sicklesAr[i].kill();
            }
        }
        for (i in 0...(this.seeds.length)) {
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
        cd2._unsetK(2009071616);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1981808640);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(2011168768);
        var cd5: tool.Cooldown = this.cd;
        cd5._unsetK(2015363072);
        var cd6: tool.Cooldown = this.cd;
        cd6._unsetK(2059403264);
        var cd7: tool.Cooldown = this.cd;
        cd7._unsetK(1983905792);
        var cd8: tool.Cooldown = this.cd;
        cd8._unsetK(2017460224);
        var cd9: tool.Cooldown = this.cd;
        cd9._unsetK(2030043136);
        var cd10: tool.Cooldown = this.cd;
        cd10._unsetK(1979711488);
        var cd11: tool.Cooldown = this.cd;
        cd11._unsetK(1996488704);
        var cd12: tool.Cooldown = this.cd;
        cd12._unsetK(1992294400);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        this._level.game.hero.gravity = 0.065;
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        heroCd._setF(1809842176, this._level.game.hero.cd.baseFps, false);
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
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent(loaderTmp.loadCache("sfx/enm/enm_gardener_die.wav", hxd.res.Sound), 1.0, 1.0, null);
        var anim: AnimManager = this.spr.get_anim();
        var group: String;
        if (!anim.destroyed && anim.stack.length > 0) {
            group = anim.stack[0].group;
        } else {
            group = null;
        }
        if (group != "death") {
            this.spr.get_anim().play("death", null, null).stopOnLastFrame();
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        this.tryToPreventDeathBool = true;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        this.lockAiS(99999.0);
        this.interruptSkills();
        super.cancelVelocities();
        var flag: Bool;
        if (this.ligamentsLeft1 == null && !this.onCeiling) {
            var flag2: Bool;
            if ((this._level != null) && (((this._level == null ? null : this._level.map)) != null)) {
                var levelMap: LevelMap;
                flag2 = ((this._level == null ? null : this._level.map)).hasColl(this.cx, (this.cy + 1)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag) {
            this.cancelCeilingWalk();
        }
        super.setAffectS(5, 99999.0);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (gameHero == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var value5: Float;
        if (value <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            this._level.game.hero.bump((gameHero2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1)) * (1.0 + Math.random() * 0.19999999999999996), -(0.2 + Math.random() * 0.3), null);
        }
        if (!this._level.game.isTraining()) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            var flag3: Bool;
            if ((this._level != null) && (((this._level == null ? null : this._level.map)) != null)) {
                var levelMap2: LevelMap;
                var n: Int;
                var n2: Int;
                flag3 = ((this._level == null ? null : this._level.map)).hasColl(this.cx, (this.cy + 1)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (!flag3) {
                var anim: AnimManager = this.spr.get_anim();
                flag4 = ((!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null)) != "fall";
            } else {
                flag4 = false;
            }
            if (flag4) {
                gc.cm.__add(function(): Void { this.spr.get_anim().play("fall", null, null).loop(null); }, 0, null);
            } else {
                var anim2: AnimManager = this.spr.get_anim();
                if (((!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[0].group : null)) != "death") {
                    gc.cm.__add(function(): Void { this.spr.get_anim().play("death", null, null).stopOnLastFrame(); }, 0, null);
                }
            }
            gc.cm.__add(function(): Void {
                gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
            }, 0, null);
            gc.cm.__add(function(): Void {
                gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_gardener_die.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
            }, 0, null);
            gc.cm.__add(function(): Void {
            }, 2000, null);
            gc.cm.__add(() -> this.kill(), 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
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

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.GardenerBoss.__eclids;
    }
}
