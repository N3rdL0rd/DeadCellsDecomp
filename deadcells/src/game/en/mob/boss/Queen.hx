// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import cine.queen.EndQueenPreSmash;
import cine.queen.KillQueenCinem;
import cine.queen.QueenDefeated;
import level.LevelAudio;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Delayer;
import libs.MLib;
import libs.RandDeck;
import libs.RandList;
import libs.data.GetText;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.misc.Lib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_12071_Queen {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}

class Queen extends en.mob.Boss implements en.interfaces.BossRushEntity {
    @:generated public static var __eclids: Array<Int> = [53828, 44161, 32068, 38538];

    public var middlePoint: tool.CPoint;
    @:s public var attackDealtMemory: { var dodged: Int; var gotAway: Int; var hit: Int; var miss: Int; var parried: Int; var rolledAcross: Int; };
    @:s public var attackReceivedMemory: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
    @:s public var initialAttackDone: Bool;
    @:s public var nbQuickStrike: Int;
    @:s public var nbCombo: Int;
    @:s public var nbTeleport: Int;
    @:s public var comboEnderDone: Bool;
    @:s public var shieldAnnoyanceLevel: Int;
    public var attackChain: Array<tool.skill.OldMobSkill> = ([] : Array<tool.skill.OldMobSkill>);
    public var activeCutLines: Array<{ var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }>;
    public var shieldTaunts: Array<String>;
    public var comboStarterAttacks: Array<tool.skill.OldMobSkill>;
    public var comboStarterAttacksDeck: RandDeck;
    public var quickMeleeAttacks: Array<tool.skill.OldMobSkill>;
    public var quickMeleeAttacksDeck: RandDeck;
    public var comboEnderAttacks: Array<tool.skill.OldMobSkill>;
    public var comboEnderAttacksDeck: RandDeck;
    public var antiShieldAttacks: Array<tool.skill.OldMobSkill>;
    public var antiShieldAttacksDeck: RandDeck;
    public var gapCloserSkill: tool.skill.OldMobSkill;
    public var swapSkill: tool.skill.OldMobSkill;
    @:s public var preventFallingFromBump: Bool = false;
    public var firewaveAtk: tool.skill.OldMobSkill;
    public var lungeAttack: tool.skill.OldMobSkill;
    public var lungeAttackArea: tool.Area;
    public var comboAttack: tool.skill.OldMobSkill;
    public var overshieldAttack: tool.skill.OldMobSkill;
    public var grabAttack: tool.skill.OldMobSkill;
    public var throwHeroSkill: OldSkill;
    public var shockWaveAtk: tool.skill.OldMobSkill;
    public var tauntAtk: tool.skill.OldMobSkill;
    public var grabbedHero: en.Hero = null;
    public var backDashSkill: tool.skill.OldMobSkill;
    public var repelBulletSkill: tool.skill.OldMobSkill;
    public var repelBulletSkillInf: Rows.MobSkillRow;
    public var parrySkill: OldSkill;
    public var parrySkillInf: Rows.MobSkillRow;
    public var parryCounterAtk: tool.skill.OldMobSkill;
    public var disableGrenadeSkill: tool.skill.OldMobSkill;
    public var groundStompAnswerAtk: tool.skill.OldMobSkill;
    public var removeRootAtk: tool.skill.OldMobSkill;
    public var fallTpSkill: tool.skill.OldMobSkill;
    public var maxFallBeforeTp: Int;
    public var maxFallLeniency: Int;
    public var destroyTurretAttack: tool.skill.OldMobSkill;
    public var killPetSkill: tool.skill.OldMobSkill;
    public var dispellAOESkill: tool.skill.OldMobSkill;
    public var voronoi: h2d.col.Voronoi;
    public var jumpSpeed: Float = 1.0;
    public var lastCutReady: Bool;
    public var safeSpot: { var centerX: Float; var centerY: Float; };
    public var headPool: ParticlePool;
    public var headNormalSb: HSpriteBatch;
    public var headAddSb: HSpriteBatch;
    public var headBlack: Int;
    public var eye: HSprite;
    public var eyeLeft: HSprite;
    public var eyeRight: HSprite;
    @:s public var eyeDir: Float;
    public var lastHeadPos: tool.FPoint;
    public var eyeOffsetX: Float = 0.0;
    public var eyeOffsetY: Float = 0.0;
    @:s public var bossRushModifiers: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; };
    public var ambiantChannel: hxd.snd.Channel;
    public var registeredFx: Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }> = ([] : Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }>);
    @:s public var isAntiShieldCombo: Bool = false;
    @:s public var isInPlaceForCutScreen: Bool = false;
    @:s public var focusedActive: en.Active;
    @:s public var focusedGrenade: en.Grenade;
    @:s public var focusedPet: Entity;
    public var delayedBreachFrom: tool.atk.AttackData = null;
    public var sbQueenFx: HSpriteBatch;
    public var lastChargeRatio: Float = 0.0;
    public var lastHandX: Float = -1.0;
    public var lastHandY: Float = -1.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Queen", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 26.400000000000002;
        this.lootDropDelay = 1.0;
        this.bossLevel = 1;
        this.offsetCamY = -50;
        this.allowHitOverlapAnims = false;
        this.bossRushModifiers = { enabled: false, sliceOnEverySwordHit: false, slicePhaseCdMul: 1.0, sliceDamageMul: 0.5, invincibilityOnSlicePhase: false };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Queen {
        var e: en.mob.boss.Queen = new en.mob.boss.Queen(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_isInCutScreenPhase(): Bool {
        return (this.bossLevel : Int) % 2 == 0;
    }

    public function get_isInTutorialPhase(): Bool {
        return this.bossLevel <= 1 && pr.Game.ME.user.br_numActivated() <= 0;
    }

    public function get_headDir(): Int {
        return this.dir;
    }

    public function interpolate(step: Float, type: TType): Float {
        switch (type) {
            case TLinear:
                return step;
            case TLoop:
                var value: Float = 1.0 - step;
                return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.33 + 3.0 * (step * step) * (1.0 - step) * 1.33 + step * step * step * 0.0;
            case TLoopEaseIn:
                var value2: Float = 1.0 - step;
                return value2 * value2 * value2 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 2.25 + step * step * step * 0.0;
            case TLoopEaseOut:
                var value3: Float = 1.0 - step;
                return value3 * value3 * value3 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.25 + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step * 0.0;
            case TEase:
                var value4: Float = 1.0 - step;
                return value4 * value4 * value4 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) + step * step * step;
            case TEaseIn:
                var value5: Float = 1.0 - step;
                return value5 * value5 * value5 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 0.5 + step * step * step;
            case TEaseOut:
                var value6: Float = 1.0 - step;
                return value6 * value6 * value6 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.5 + 3.0 * (step * step) * (1.0 - step) + step * step * step;
            case TBurn:
                var value7: Float = 1.0 - step;
                return value7 * value7 * value7 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step;
            case TBurnIn:
                var value8: Float = 1.0 - step;
                return value8 * value8 * value8 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) + 3.0 * (step * step) * (1.0 - step) + step * step * step;
            case TBurnOut:
                var value9: Float = 1.0 - step;
                return value9 * value9 * value9 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step;
            case TZigZag:
                var value10: Float = 1.0 - step;
                return value10 * value10 * value10 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.5 + 3.0 * (step * step) * (1.0 - step) * -1.5 + step * step * step;
            case TRand:
                return step;
            case TShake:
                var value11: Float = 1.0 - step;
                return value11 * value11 * value11 * 0.5 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.22 + 3.0 * (step * step) * (1.0 - step) * 1.25 + step * step * step * 0.0;
            case TShakeBoth:
                var value12: Float = 1.0 - step;
                return value12 * value12 * value12 * 0.5 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.22 + 3.0 * (step * step) * (1.0 - step) * 1.25 + step * step * step * 0.0;
            case TJump:
                var value13: Float = 1.0 - step;
                return value13 * value13 * value13 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.0 + 3.0 * (step * step) * (1.0 - step) * 2.79 + step * step * step;
            case TElasticEnd:
                var value14: Float = 1.0 - step;
                return value14 * value14 * value14 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.7 + 3.0 * (step * step) * (1.0 - step) * 1.5 + step * step * step;
            case TElasticStart:
                var value15: Float = 1.0 - step;
                return value15 * value15 * value15 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * -0.5 + 3.0 * (step * step) * (1.0 - step) * 0.7 + step * step * step;
            case TElasticBoth:
                var value16: Float = 1.0 - step;
                return value16 * value16 * value16 * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * -0.62 + 3.0 * (step * step) * (1.0 - step) + step * step * step * 1.59;
            case TBackOut:
                var s: Float = 1.70158;
                step = step / 1.0 - 1.0;
                return step * step * ((s + 1.0) * step + s) + 1.0;
            default:
                return 0.0;
        }
    }

    public override function setReady(): Void {
        super.setReady();
        for (focus in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
            focus.isActive = true;
        }
        var lDispCd: Cooldown = this._level.lDisp.cd;
        lDispCd._setCd(423624704, 2.0 * this._level.lDisp.cd.baseFps, false, null);
        var lDispCd2: Cooldown = this._level.lDisp.cd;
        lDispCd2._setCd(260046848, 99999.0 * this._level.lDisp.cd.baseFps, false, null);
        if (this.nemesisTarget != null) {
            var nemesisTargetCd: tool.Cooldown = this.nemesisTarget.cd;
            nemesisTargetCd._setF(1063256064, 99999.0 * this.nemesisTarget.cd.baseFps, false);
        }
        this.switchToOffensive();
    }

    public override function init(): Void {
        this.resetAttackDealtMemory();
        this.resetAttackReceivedMemory();
        super.init();
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "Enough with this! || Queen shield fury announce 1", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "Stop hiding! || Queen shield fury announce 2", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "Try parrying this... || Queen shield fury announce 3", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "Fight for real now! || Queen shield fury announce 4", null);
        this.shieldTaunts = cast hl.types.ArrayObj.alloc(nativeArray);
        if (!super.isReady()) {
            for (focus in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
                focus.isActive = false;
            }
        }
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
        this.voronoi = new h2d.col.Voronoi(Const.VORONOI_EPSILON);
        this.cameraTrackingDisabled = true;
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.75, cond: null });
        this.levelUpSteps.push({ curLB: 3, lifeStep: 0.5, cond: null });
        this.levelUpSteps.push({ curLB: 5, lifeStep: 0.25, cond: null });
        this.middlePoint = this.bossRoom.getMarkerCenterByType("CustomSpot", "arenaCenter");
        this.ambiantChannel = this._level.lAudio.addAmbientLoop(tool.MusicManager.get(this._level.map.infos.props.droneMusic, null), 1.0);
    }

    public function initJumpSpeed(): Void {
        var bossLevel: Int = this.bossLevel;
        var jumpSpeed: Float = switch (bossLevel) {
            case 1, 2: 1.0;
            case 3, 4: 1.3;
            case 5, 6: 1.7;
            default: 2.0;
        }
        this.jumpSpeed = jumpSpeed;
    }

    public function idleToAnim(id: String): String {
        return 'idle${id.substr(0, 1).toUpperCase()}${id.substr(1, null)}';
    }

    public function animToIdle(id: String): String {
        return id + "Idle";
    }

    public function loadToAnim(id: String): String {
        return 'load${id.substr(0, 1).toUpperCase()}${id.substr(1, null)}';
    }

    public function initAffectResists(): Void {
        super.setAffectResist(15, (this.get_isInCutScreenPhase() ? 1.0 : 0.66));
        super.setAffectResist(23, (this.get_isInCutScreenPhase() ? 1.0 : 0.6));
        super.setAffectResist(46, (this.get_isInCutScreenPhase() ? 1.0 : 0.6));
        super.setAffectResist(133, 0.8);
        super.setAffectResist(8, 0.8);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.initJumpSpeed();
        this.initAffectResists();
        if (this.get_isInCutScreenPhase()) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("splitScreenTest");
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
            if (this.bossRushModifiers.enabled && this.bossRushModifiers.invincibilityOnSlicePhase) {
                super.setAffectS(28, 99999.0);
            }
            var difficultyMultiplier: Float = this.bossLevel / 2.0;
            var remainingAttack: Float = cast(inf.props.count, Int) * (this.bossLevel == 6 ? 6.0 : difficultyMultiplier);
        var angDeck: RandDeck = new RandDeck(null);
            var precision: Int = Std.int(cast(inf.props.tick, Float));
            this.activeCutLines = ([] : Array<{ var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }>);
            for (i in 0...precision) {
                angDeck.push(i);
            }
            angDeck.shuffle();
            var cooldown: Float = inf.coolDown;
            if (this.bossRushModifiers.enabled) {
                cooldown *= this.bossRushModifiers.slicePhaseCdMul;
            }
            switch (this.bossLevel) {
                case 2:
                case 4:
                    cooldown *= 0.5;
                case 6:
                    cooldown = 0.01;
            }
            atk.setTimers(0.0, cooldown, 0.0);
            var charge: Float = inf.charge;
            atk.addSurroundingCircle(100.0);
            atk.dynNeedFacing = () -> false;
            atk.canUse = () -> {
        var remainingAttack2: Float;
        if (this.isInPlaceForCutScreen) {
            remainingAttack2 = remainingAttack;
        } else {
            return false;
        }
        return remainingAttack2 > 0.0;
    };
            this.safeSpot = null;
            this.lastCutReady = false;
            var getCutLine: (Void -> { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; });
            if (this.bossLevel == 6) {
                getCutLine = () -> {
        var flag: Bool;
        var ret: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; } = null;
        while (true) {
            if (ret != null) {
                if (this.safeSpot != null) {
                    var safeSpotCenterX: Float = this.safeSpot.centerX;
                    var safeSpotCenterY: Float = this.safeSpot.centerY;
                    var retCenterX: Float = ret.centerX;
                    var retCenterY: Float = ret.centerY;
                    var retAngle: Float = ret.angle;
                    var value: Float = retCenterX + Math.cos(retAngle);
                    var value2: Float = retCenterY + Math.sin(retAngle);
                    var value3: Float = (safeSpotCenterX - retCenterX) * (value - retCenterX) + (safeSpotCenterY - retCenterY) * (value2 - retCenterY);
                    var value4: Float = retCenterX + ((safeSpotCenterX - retCenterX) * (value - retCenterX) + (safeSpotCenterY - retCenterY) * (value2 - retCenterY)) * (value - retCenterX);
                    flag = Math.sqrt((safeSpotCenterX - value4) * (safeSpotCenterX - value4) + (safeSpotCenterY - (retCenterY + value3 * (value2 - retCenterY))) * (safeSpotCenterY - (retCenterY + value3 * (value2 - retCenterY)))) <= this.nemesisTarget.radius * 2.0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
            if (!flag) {
                break;
            }
            var nemesisTarget3: Entity = this.nemesisTarget;
            var value5: Float = (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 + Math.random() * 360.0 * (Std.random(2) * 2 - 1);
            var nemesisTarget2: Entity = this.nemesisTarget;
            ret = { centerX: value5, centerY: (nemesisTarget2.cy + nemesisTarget2.yr) * 24.0 - nemesisTarget2.hei * 0.5 + (-168.0 + Math.random() * 216.0), angle: Math.PI * ((1 + (angDeck.pop() : Null<Int>)) / (precision + 2)), isActive: true };
        }
        return ret;
    };
            } else {
                getCutLine = () -> {
        var nemesisTarget2: Entity = this.nemesisTarget;
        var nemesisTarget3: Entity = this.nemesisTarget;
        return { centerX: (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0, centerY: (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5, angle: Math.PI * ((1 + (angDeck.pop() : Null<Int>)) / (precision + 1)), isActive: true };
    };
            }
            atk.dynOnExecute = function(value6: Float): Void {
                    if (this.bossLevel == 6 && this.safeSpot == null) {
                        var nemesisTarget2: Entity = this.nemesisTarget;
                        var value7: Float = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 + this.dir * 24 * 2 + (72.0 + Math.random() * 96.0) * (Std.random(2) * 2 - 1);
                        var nemesisTarget3: Entity = this.nemesisTarget;
                        this.safeSpot = { centerX: value7, centerY: (nemesisTarget3.cy + nemesisTarget3.yr) * 24.0 - nemesisTarget3.hei * 0.5 - Math.random() * 120.0 };
                    }
                    var cutLine: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; } = getCutLine();
                    var charged: Bool = false;
                    this._level.lAudio.playEventAt(atk.sfxCharge, cutLine.centerX, cutLine.centerY, null, null, null).holdWhile(() -> charged, false, atk.sfxCharge.getData().get_duration(), null);
                    this._level.fx.queenCutLine(cutLine);
                    remainingAttack -= 1.0;
                    var lastAttack: Bool = remainingAttack <= 0.0;
                    if (lastAttack) {
                        if (this.bossLevel == 6) {
                            this.lastCutReady = true;
                        }
                    }
                    if (this.bossLevel == 6) {
                        this.activeCutLines.push(cutLine);
                    }
                    if (this.bossLevel != 6 || lastAttack) {
                        this.delayer.addS("cutScreen", () -> {
                    if (this.cd.fastCheck.exists(1405091840)) {
                        cutLine.isActive = false;
                        return;
                    }
                    if (this.bossLevel == 6) {
                        this._level.lAudio.playEvent(atk.sfxRelease, null, null, null);
                    } else {
                        this._level.lAudio.playEventAt(atk.sfxRelease, cutLine.centerX, cutLine.centerY, null, null, null);
                    }
                    charged = true;
                    this.activeCutLines.push(cutLine);
                    for (activeCutLine in this.activeCutLines) {
                        this.doCutLineAttack(activeCutLine, cast(inf.props.width, Float), inf.power);
                    }
                    if (lastAttack) {
                        this.removeAllAffects(5);
                        this.removeAllAffects(28);
                        this.enableRepelling();
                        if (this.canLevelUp()) {
                            this.bossLevelUp();
                        }
                        for (cutLine_ in this.activeCutLines) {
                            cutLine_.isActive = false;
                        }
                        var activeCutLines = this.activeCutLines;
                        activeCutLines.splice(0, activeCutLines.length);
                    }
                    return;
                }, charge);
                    }
            };
        } else {
            this.initOffensiveSkills();
            this.initDefensiveSkills();
            super.removeAllAffects(28);
        }
    }

    public function doCutLineAttack(cutLine: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }, width: Float, power: Dynamic): Void {
        this.fxSplitScreen(cutLine);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var value: Float = (e1.cx + e1.xr) * 24.0;
            var value2: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var cutLineCenterX: Float = cutLine.centerX;
            var cutLineCenterY: Float = cutLine.centerY;
            var cutLineAngle: Float = cutLine.angle;
            var value3: Float = cutLineCenterX + Math.cos(cutLineAngle);
            var value4: Float = cutLineCenterY + Math.sin(cutLineAngle);
            var value5: Float = (value - cutLineCenterX) * (value3 - cutLineCenterX) + (value2 - cutLineCenterY) * (value4 - cutLineCenterY);
            var value6: Float = cutLineCenterX + ((value - cutLineCenterX) * (value3 - cutLineCenterX) + (value2 - cutLineCenterY) * (value4 - cutLineCenterY)) * (value3 - cutLineCenterX);
            var value7: Float;
            value7 = Math.sqrt((value - value6) * (value - value6) + (value2 - (cutLineCenterY + value5 * (value4 - cutLineCenterY))) * (value2 - (cutLineCenterY + value5 * (value4 - cutLineCenterY))));
            if (e1.radius + width * 24.0 * 0.5 >= value7) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
                a.addTag(7);
                a.addTag(22);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public function singleCutLineAttack(centerX: Float, centerY: Float, angle: Float): Void {
        var cutLine: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; } = { centerX: centerX, centerY: centerY, angle: angle, isActive: true };
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("splitScreenTest");
        this._level.fx.queenCutLine(cutLine);
        this.delayer.addS("cutScreen", () -> {
        var power3: Float;
        var value: Float;
        if (this.cd.fastCheck.exists(1405091840)) {
            cutLine.isActive = false;
            return;
        }
        var propsWidth: Null<Float> = inf.props.width;
        var power: Dynamic = inf.power;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (power == null) {
            power3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(power);
            switch (typeof) {
                case TInt, TFloat:
                    power3 = cast(power, Float);
                case TBool:
                    power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(var20):
                    if (!(var20 != hl.types.ArrayBase)) {
                        var power4: Array<Float> = power;
                        if (power4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var power5: Float = power4[0];
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float = power5 * value;
                                var value3: Float = (Type.typeof(power4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                power3 = value3;
                            } else {
                                power3 = power4[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                power3 = (power4[0] + power4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var power6: Float = power4[0];
                                    var rangeUpper: Float = power4[1];
                                    power3 = power6 + Math.random() * (rangeUpper - power6);
                                } else {
                                    var power7: Float = power4[0];
                                    var seed2: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    power3 = power7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (power4[1] - power7);
                                }
                            }
                        }
                    } else {
                        if (var20 != String) {
                            power3 = 0.0;
                        } else {
                            var power8: String = (power == null ? null : Std.string(power));
                            power3 = cast(Std.parseInt("0x" + power8.substr(1, 999)), Int);
                        }
                    }
                default:
                    power3 = 0.0;
            }
        }
        this.doCutLineAttack(cutLine, cast(propsWidth, Float), power3 * this.bossRushModifiers.sliceDamageMul);
        cutLine.isActive = false;
        return;
    }, inf.charge);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_queen8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function initOffensiveSkills(): Void {
        this.comboStarterAttacks = ([] : Array<tool.skill.OldMobSkill>);
        this.quickMeleeAttacks = ([] : Array<tool.skill.OldMobSkill>);
        this.comboEnderAttacks = ([] : Array<tool.skill.OldMobSkill>);
        this.antiShieldAttacks = ([] : Array<tool.skill.OldMobSkill>);
        this.quickMeleeAttacks.push(this.initMeleeAtk("ccQuickHigh", false, [22], (null:String)));
        this.quickMeleeAttacks.push(this.initMeleeAtk("ccQuickLow", false, [22], (null:String)));
        this.quickMeleeAttacks.push(this.initMeleeAtk("ccQuickFull", false, [22], (null:String)));
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("gapCloser");
        this.gapCloserSkill = super.createOldMobSkill(inf);
        this.gapCloserSkill.dynOnExecute = function(this_: Float): Void {
            if (this.nemesisTarget == null) {
                return;
            }
            var anim: AnimManager = this.spr.get_anim();
            var playDuration: Float = 60.0 * inf.lockAiAfter;
            if (playDuration > 0.0) {
                anim.play(inf.execAnim, null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = playDuration;
                }
            }
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            var nemesisTarget2: Entity = this.nemesisTarget;
            var dir = nemesisTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 ? -1 : 1);
            var newCx2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != newCx2) {
                this.onDirChange(newCx2);
            }
            @:bypassAccessor this.dir = newCx2;
            var targetDx: Float = this.nemesisTarget.dx;
            var nemesisTargetCx: Float = this.nemesisTarget.cx;
            var nemesisTargetDx = this.nemesisTarget.dx;
            var propsFrict: Float = cast(inf.props.frict, Float);
            var realCx: Float = nemesisTargetCx + nemesisTargetDx * propsFrict;
            var value2: Float = this.cx - realCx;
            var realDist: Float = (value2 < 0.0 ? -value2 : value2);
            var propsDistance: Float = cast(inf.props.distance, Float);
            var propsRange: Float = cast(inf.props.range, Int);
            var value3: Float = realDist - propsRange;
            var dashDistance: Float = (propsDistance < value3 ? propsDistance : value3);
            var n: Int = Std.int(this.dir * dashDistance);
            this.dash(n);
            this.get_mvWalk().onEndJump = function():Bool {
                this.bump((this.dir * 0.3 + this.nemesisTarget.dx) * cast(inf.props.bump, Float), 0.0, true);
                this.preventFallingFromBump = true;
                return true;
            };
            this.gapCloserSkill.playReleaseSfx(null, null);
            if (this.isAntiShieldCombo) {
                this.chainAntiShieldCombo(false);
            } else {
                this.chainComboAttack(false);
            }
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("swap");
        this.swapSkill = super.createOldMobSkill(inf1);
        this.swapSkill.dynOnExecute = function(inf: Float): Void {
            if (this.nemesisTarget == null) {
                return;
            }
            var nemesisTarget2: Entity = this.nemesisTarget;
            var nemesisTargetCx: Float = this.nemesisTarget.cx;
            var dir2:Int = nemesisTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 ? -1 : 1);
            var sign:Float=dir2; var propsDistance: Float = cast(inf1.props.distance, Float);
            var value12: Float = nemesisTargetCx + sign * propsDistance;
            var newCx: Int = Std.int(value12 + this.nemesisTarget.dx * cast(inf1.props.frict, Float));
            var targetDx: Float = this.nemesisTarget.dx;
            var targetPf: Platform = (this.get_pf() != null ? this.get_pf() : this.lastPf);
            var dir3: Int = targetPf.left + 2;
            var n54: Int = targetPf.left + targetPf.wid - 1 - 2;
            var newCx2: Int;
            if (newCx < dir3) {
                newCx2 = dir3;
            } else {
                if (n54 < newCx) {
                    newCx2 = n54;
                } else {
                    newCx2 = newCx;
                }
            }
            newCx = newCx2;
            var nemesisTarget3: Entity = this.nemesisTarget;
            var dir4 = nemesisTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1);
            if (dir4 == (newCx < this.nemesisTarget.cx ? -1 : 1)) {
                var anim: AnimManager = this.spr.get_anim();
                var playDuration2: Float = 60.0 * inf1.lockAiAfter;
                if (playDuration2 > 0.0) {
                    anim.play(inf1.execAnim, null, null).loop(null);
                    if (!anim.destroyed && anim.stack.length > 0) {
                        anim.stack[anim.stack.length - 1].playDuration = playDuration2;
                    }
                }
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
                }
                this.dashTo((newCx + 0.5) * 24.0);
                var nemesisTarget4: Entity = this.nemesisTarget;
                var dir5 = nemesisTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 ? -1 : 1);
                var dir6: Int = (-dir5 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir6) {
                    this.onDirChange(dir6);
                }
                @:bypassAccessor this.dir = dir6;
                this.get_mvWalk().onEndJump = function() {
                    if (this.nemesisTarget != null) {
                        this.bump((-this.dir * 0.3 + this.nemesisTarget.dx) * cast(inf1.props.bump, Float), 0.0, true);
                        this.preventFallingFromBump = true;
                    }
                };
                this.swapSkill.playReleaseSfx(null, null);
            }
            if (this.isAntiShieldCombo) {
                this.chainAntiShieldCombo(false);
            } else {
                this.chainComboAttack(false);
            }
        };
        var skillName: String;
        if (!this.get_isInTutorialPhase()) {
            skillName = "lungeAttack";
            var inf2: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            this.lungeAttack = super.createOldMobSkill(inf2);
            this.lungeAttack.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.distance, null, null);
            this.lungeAttackArea = new tool.Area(cast(inf2.props.width, Float) * 24.0, cast(inf2.props.height, Float) * 24.0);
            this.lungeAttackArea.setRelativePos(this, this.lungeAttackArea.widPx * 0.5 + 48.0, 24.0);
            this.lungeAttack.dynOnChargeStart = function(): Void {
                this.spr.get_anim().play(inf2.chargeAnim, null, null).stopOnLastFrame();
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var value4: Float;
                var flag2: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dist:Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    flag2 = (dist < 0.0 ? -dist : dist) > cast(sfxMaxDistanceCX, Float);
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    var event: Event = this._level.lAudio.playEventAt(this.lungeAttack.sfxCharge, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life: Int = this.life;
                        if (life > 0 && !this.destroyed) {
                            return this.lungeAttack.chargeF > 0.0;
                        }
                        return false;
                    }, false, 0.1, null);
                } else {
                    this.lungeAttack.playChargeSfx(null, null);
                }
                this.lookAt(this.nemesisTarget);
                this.get_mvWalk().cancelJump();
                this.cancelVelocities();
            };
            this.lungeAttack.dynOnExecute = (inf) -> {
                var value4: Bool;
                var newCx2: Int;
                var cdInst: tool.Cooldown.ToolCdInst;
                if (this._infos == null) {
                    var get3: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get3;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var value5: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    value4 = (value5 < 0.0 ? -value5 : value5) > cast(sfxMaxDistanceCX, Float);
                } else {
                    value4 = false;
                }
                if (value4) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    this._level.lAudio.playEventAt(this.lungeAttack.sfxRelease, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                } else {
                    this.lungeAttack.playReleaseSfx(null, null);
                }
                var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbQueenFx, DynamicLoadAtlas.FxQueen, "fxCollectorDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                this._level.fx.attachToEntity(p, this, null, null);
                var cd2: tool.Cooldown = this.cd;
                var frames: Float = Math.ffloor(cast(inf2.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(33554432);
                if (get2 != null && frames < get2.frames && false) {} else {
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
                            cdInst = new tool.Cooldown.ToolCdInst(33554432, frames);
                            cd2.fastCheck.set(33554432, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var cd3: tool.Cooldown = this.cd;
                var frames2: Float = Math.ffloor(cast(inf2.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                var get4: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(-1533018112);
                if (get4 != null && frames2 < get4.frames && false) {} else {
                    if (frames2 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = frames2;
                        } else {
                            var cdInst2: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-1533018112, frames2);
                            cd3.fastCheck.set(-1533018112, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                this.spr.get_anim().stopWithStateAnims();
                this.bump(this.dir * cast(inf2.props.speed, Float), 0.0, true);
                this.checkDashHit();
                var bossRushModifiers2: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = this.bossRushModifiers;
                if (bossRushModifiers2.enabled) {
                    var bossRushModifiers3: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = this.bossRushModifiers;
                    if (bossRushModifiers3.sliceOnEverySwordHit) {
                        this.singleCutLineAttack((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 12.0, 0.0);
                    }
                }
                return;
            };
            this.lungeAttack.dynOnInterrupt = function(r): Void { this.switchToDefensive(); };
            this.comboStarterAttacks.push(this.lungeAttack);
        }
        if (!this.get_isInTutorialPhase()) {
            var inf3: Rows.MobSkillRow = super.getOldSkillInfos("firewave");
            var minDist: Int = 0;
            var dist: Null<Float> = inf3.props.distance;
            this.firewaveAtk = super.createOldMobSkill(inf3);
            this.firewaveAtk.addFrontRect(cast(dist, Float), 3.0, (minDist : Float), null, null);
            this.firewaveAtk.dynOnChargeStart = function(): Void {
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var dir7: Bool;
                var value6: Float;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dist:Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    dir7 = (dist < 0.0 ? -dist : dist) > cast(sfxMaxDistanceCX, Float);
                } else {
                    dir7 = false;
                }
                if (dir7) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    var event: Event = this._level.lAudio.playEventAt(this.firewaveAtk.sfxCharge, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life: Int = this.life;
                        if (life > 0 && !this.destroyed) {
                            return this.firewaveAtk.chargeF > 0.0;
                        }
                        return false;
                    }, false, 0.1, null);
                } else {
                    this.firewaveAtk.playChargeSfx(null, null);
                }
                var play: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                play.stopOnLastFrame();
                if (inf3.fxId != null) {
                    var fxId: String = inf3.fxId;
                    var value7: Float = cast(inf3.chargeAnimSpd, Float) * this.firewaveAtk.getCastSpeed();
                    this.playFx(fxId, value7, this.firewaveAtk);
                }
                this.startHandSmokeS(inf3.charge + inf3.lockAiAfter * 0.5);
            };
            this.firewaveAtk.dynOnCharging = function(inf): Void { this.fxChargeHand(inf, inf3.charge); };
            this.firewaveAtk.dynOnAttackAnim = () -> {
                var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
                }
                return;
            };
            var shockDir:Int = 0;
            var firewaveHit: ((Float, Float) -> Void) = (inf, x) -> {
                var e: tool.Team.TeamIterator;
                var value13: Float;
                var n55: Float;
                var frames3: Float;
                var get2: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var n54: Bool;
                this._level.fx.behemothAttack(inf, x);
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    value13 = (e1.cx + e1.xr) * 24.0;
                    n55 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    if ((value13 - inf) * (value13 - inf) + (n55 - x) * (n55 - x) <= 2304.0) {
                        var e1Cd: tool.Cooldown = e1.cd;
                        var value12: Int = 1835008000 | (this.__uid & 2097151);
                        var value14: Float = 0.5 * e1.cd.baseFps;
                        var flag14: Bool;
                        if (e1Cd.fastCheck.exists(value12)) {
                            flag14 = true;
                        } else {
                            frames3 = Math.ffloor(value14 * 1000.0) / 1000.0;
                            get2 = e1Cd.fastCheck.get(value12);
                            if (get2 != null && frames3 < get2.frames && false) {} else {
                                if (frames3 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        e1Cd.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        e1Cd.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = frames3;
                                    } else {
                                        cdInst = new tool.Cooldown.ToolCdInst(value12, frames3);
                                        e1Cd.fastCheck.set(value12, cdInst);
                                        e1Cd.cdList.push(cdInst);
                                    }
                                }
                            }
                            flag14 = false;
                        }
                        n54 = !flag14;
                    } else {
                        n54 = false;
                    }
                    if (n54) {
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                        a.addTag(7);
                        a.addTag(9);
                        a.addTag(14);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
                return;
            };
            this.firewaveAtk.dynOnChargeComplete = () -> {
                var dir7: Bool;
                var n2: Int;
                var newCx2: Float;
                var cx: Int;
                var playDuration: LevelMap;
                var hasColl2: Bool;
                var this3: en.mob.boss.Queen;
                var dir2: ((Float, Float) -> Void);
                var grabAttack2: LevelMap;
                var grabAttack3: en.mob.boss.Queen;
                var firewaveHit2: ((Float, Float) -> Void);
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dist2: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    dir7 = (dist2 < 0.0 ? -dist2 : dist2) > cast(sfxMaxDistanceCX, Float);
                } else {
                    dir7 = false;
                }
                if (dir7) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    this._level.lAudio.playEventAt(this.firewaveAtk.sfxRelease, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                } else {
                    this.firewaveAtk.playReleaseSfx(null, null);
                }
                var this4: en.mob.boss.Queen = this;
                shockDir = this4.dir;
                this._level.fx.dispLine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (shockDir == 1 ? 0.85 : 2.29), 96.0);
                for (d in 0...Std.int(cast(dist, Float) + minDist)) {
                    cx = this.cx + d * shockDir;
                    if (this._level == null) {
                        playDuration = null;
                    } else {
                        playDuration = this._level.map;
                    }
                    var this5: en.mob.boss.Queen = this;
                    var cy2: Int = this5.cy;
                    var n3: Int = cy2 + 1;
                    if (playDuration.hasColl(cx, n3)) {
                        var levelMap2: LevelMap;
                        if (this._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = this._level.map;
                        }
                        var cy3: Int = this.cy;
                        hasColl2 = levelMap2.hasColl(cx, cy3);
                    } else {
                        hasColl2 = true;
                    }
                    if (hasColl2) {
                        break;
                    }
                    this3 = this;
                    var firewaveAtk2: tool.skill.OldMobSkill = this3.firewaveAtk;
                    var firewaveAtkDelayer: Delayer = firewaveAtk2.delayer;
                    dir2 = firewaveHit;
                    var cx2: Float = cx;
                    var this6: en.mob.boss.Queen = this;
                    var level2: pr.Level = this6._level;
                    var map2: LevelMap = level2.map;
                    var this7: en.mob.boss.Queen = this;
                    var cy4: Int = this7.cy;
                    var strikeX = (cx2 + 0.5) * 24.0;
                    var strikeY: Float = (map2.getGroundY(cx, cy4) + 1) * 24;
                    firewaveAtkDelayer.addS(null, function():Void { dir2(strikeX, strikeY); }, d * 0.05);
                }
                for (d in 0...Std.int(cast(dist, Float) + minDist)) {
                    cx = this.cx + -d * shockDir;
                    if (this._level == null) {
                        grabAttack2 = null;
                    } else {
                        grabAttack2 = this._level.map;
                    }
                    grabAttack3 = this;
                    var cy5: Int = grabAttack3.cy;
                    var n4: Int = cy5 + 1;
                    var hasColl: Bool;
                    if (grabAttack2.hasColl(cx, n4)) {
                        var levelMap3: LevelMap;
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        var cy6: Int = this.cy;
                        hasColl = levelMap3.hasColl(cx, cy6);
                    } else {
                        hasColl = true;
                    }
                    if (hasColl) {
                        break;
                    }
                    var this8: en.mob.boss.Queen = this;
                    var firewaveAtk3: tool.skill.OldMobSkill = this8.firewaveAtk;
                    var firewaveAtkDelayer2: Delayer = firewaveAtk3.delayer;
                    firewaveHit2 = firewaveHit;
                    var cx3: Float = cx;
                    var this9: en.mob.boss.Queen = this;
                    var level3: pr.Level = this9._level;
                    var map3: LevelMap = level3.map;
                    var this10: en.mob.boss.Queen = this;
                    var cy7: Int = this10.cy;
                    var strikeX = (cx3 + 0.5) * 24.0;
                    var strikeY: Float = (map3.getGroundY(cx, cy7) + 1) * 24;
                    firewaveAtkDelayer2.addS(null, function():Void { firewaveHit2(strikeX, strikeY); }, d * 0.05);
                }
                return;
            };
            this.firewaveAtk.dynOnInterrupt = function(r): Void { this.stopHandSmoke(); };
            this.comboEnderAttacks.push(this.firewaveAtk);
            this.antiShieldAttacks.push(this.firewaveAtk);
        }
        if (!this.get_isInTutorialPhase()) {
            var inf4: Rows.MobSkillRow = super.getOldSkillInfos("ccStrongOvershield");
            this.overshieldAttack = super.createOldMobSkill(inf4);
            this.overshieldAttack.addFrontRect(inf4.radius, cast(inf4.props.height, Float), inf4.props.x, inf4.props.y, null);
            this.overshieldAttack.dynNeedFacing = () -> false;
            this.overshieldAttack.dynOnChargeStart = () -> {
                var value15: Float;
                if (this.nemesisTarget != null) {
                    var nemesisTarget2: Entity = this.nemesisTarget;
                    var dir11: Int;
                    if (nemesisTarget2 == null) {
                        dir11 = this.dir;
                    } else {
                        value15 = this.cx + this.xr;
                        dir11 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < value15 * 24.0 ? -1 : 1);
                    }
                    var hasColl2: Int = (dir11 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != hasColl2) {
                        this.onDirChange(hasColl2);
                    }
                    @:bypassAccessor this.dir = hasColl2;
                }
                if (inf4.chargeAnim != null) {
                    var stopOnLastFrame: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).stopOnLastFrame();
                    if (!stopOnLastFrame.destroyed && stopOnLastFrame.stack.length > 0) {
                        stopOnLastFrame.stack[stopOnLastFrame.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
                    }
                }
                this.overshieldAttack.playChargeSfx(null, null);
                this.disableRepellingForS(inf4.charge, null);
                return;
            };
            this.overshieldAttack.dynOnAttackAnim = () -> {
                var dist2: Float;
                var frames3: Float;
                var left: Int;
                var n2: Float;
                if (inf4.execAnim != null) {
                    var play: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
                    }
                }
                var value9: Float = this.dir * cast(inf4.props.bump, Float);
                var life: Int = this.life;
                if (life > 0 && !this.destroyed) {
                    var n55: Int = (value9 > 0.0 ? 1 : -1);
                    var value10: Float = 0.5 + (this.dx + this.bdx + (value9 < 0.0 ? -value9 : value9)) * 5.0;
                    if (this.get_pf() == null) {
                        dist2 = 0.0;
                    } else {
                        frames3 = this.cx + this.xr;
                        if (n55 == -1) {
                            left = this.get_pf().left;
                        } else {
                            var pf: Platform = this.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var dist = frames3 - left;
                        dist2 = (dist < 0.0 ? -dist : dist);
                    }
                    if (value10 < dist2) {
                        this.bump(value9, 0.0, true);
                    }
                }
                return;
            };
            this.overshieldAttack.dynOnTouchEntity = (inf) -> {
                var tr0_var361_2: Bool;
                var dir8: Int;
                var n6: Int;
                var dir7: LevelMap;
                var flag3: Bool;
                var value13: Bool;
                var hasColl2: SpotFlags;
                var n7: Int;
                var team: LevelMap;
                var dir2: Bool;
                var langT2: LevelMap;
                var langT: Bool;
                var langT7: Int;
                var power3: Int;
                var n8: Int;
                var value10: Bool;
                var flag4: Bool;
                var dist2: ((Int, Int) -> Bool);
                var this2: Entity = this;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = inf.cx;
                    var tr0_eCy: Int = inf.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if ((this : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (this : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var tr0_var215: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (this : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (this : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var tr0_var322: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (this : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                if (!tr0_var361_2) {
                    return;
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
                a.setTag(7, true);
                tool.atk.AttackUtils.hit(a, inf);
                return;
            };
            this.overshieldAttack.dynOnChargeComplete = () -> {
                this.overshieldAttack.playReleaseSfx(null, null);
                if (inf4.fxId != null) {
                    var fxId: String = inf4.fxId;
                    var value3: Float = cast(inf4.chargeAnimSpd, Float) * this.overshieldAttack.getCastSpeed();
                    this.playFx(fxId, value3, this.overshieldAttack);
                }
                this.enableRepelling();
                var bossRushModifiers2: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = this.bossRushModifiers;
                if (bossRushModifiers2.enabled) {
                    var bossRushModifiers3: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = this.bossRushModifiers;
                    if (bossRushModifiers3.sliceOnEverySwordHit) {
                        this.singleCutLineAttack((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.PI / 2.0);
                    }
                }
                return;
            };
            this.overshieldAttack.dynOnInterrupt = function(r: Float) {
                this.enableRepelling();
                this.switchToDefensive();
            };
            this.comboEnderAttacks.push(this.overshieldAttack);
            this.antiShieldAttacks.push(this.overshieldAttack);
        }
        if (!this.get_isInTutorialPhase()) {
            this.comboAttack = this.initMeleeAtk("ccStrongComboA", true, [22], true, "ccStrongComboB");
            this.initMeleeAtk("ccStrongComboB", true, ([] : Array<Int>), (null:String));
            this.comboEnderAttacks.push(this.comboAttack);
        }
        if (!this.get_isInTutorialPhase()) {
            skillName = "grabHero";
            var inf5: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            var announced:Bool=false;
            this.grabAttack = super.createOldMobSkill(inf5);
            this.grabAttack.addFrontCircle(inf5.radius, false, null);
            this.grabAttack.canUseOn = (e) -> Std.is(e, en.Hero);
            this.grabAttack.dynOnChargeStart = () -> {
                announced = false;
                var play: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf5.chargeAnim), null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
                }
                play.play(inf5.chargeAnim, 1, true);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
                }
                play.stopOnLastFrame();
                this.grabAttack.playChargeSfx(null, null);
                this.startHandSmokeS(inf5.charge + inf5.lockAiAfter * 0.5);
                return;
            };
            this.grabAttack.dynOnCharging = (inf) -> {
                var dir7: Int;
                var this2: Bool = announced;
                if (!this2) {
                    var nemesisTarget2: Entity = this.nemesisTarget;
                    if (nemesisTarget2 == null) {
                        dir7 = this.dir;
                    } else {
                        var value8: Float = this.cx + this.xr;
                        dir7 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < value8 * 24.0 ? -1 : 1);
                    }
                    var dir8: Int = (dir7 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir8) {
                        this.onDirChange(dir8);
                    }
                    @:bypassAccessor this.dir = dir8;
                    this.fxChargeHand(inf * 1.5, inf5.charge);
                }
                return;
            };
            this.grabAttack.dynOnAnnounce = function(): Bool {
                announced = true;
                return true;
            };
            this.grabAttack.dynOnAttackAnim = () -> {
                var play: AnimManager = this.spr.get_anim().play(inf5.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);
                }
                return play;
            };
            this.grabAttack.dynOnExecute = (inf) -> {
                var grabbedHero2: en.Hero;
                var dir3: Int;
                var value11: Float;
                this.grabAttack.playReleaseSfx(null, null);
                if(this.nemesisTarget==null || !Std.is(this.nemesisTarget,en.Hero)) return;
                if(this.grabAttack.getTouchingAreaFor(this.nemesisTarget)==null || this.nemesisTarget.affects[3].length>0){
                    var play: AnimManager = this.spr.get_anim().play("grabMiss", null, null);         if (!play.destroyed && play.stack.length > 0) {             play.stack[play.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);         }         return;     }
                this.grabAttack.playHitSfx(null, null);
                var hero: en.Hero = (cast this.nemesisTarget : en.Hero);
                this.grabbedHero = hero;
                grabbedHero2 = this.grabbedHero;
                var grabbedHero3: en.Hero = this.grabbedHero;
                if (this == null) {
                    dir3 = grabbedHero3.dir;
                } else {
                    value11 = (grabbedHero3.cx + grabbedHero3.xr)*24.0;
                    dir3 = ((this.cx + this.xr) * 24.0 < value11 ? -1 : 1);
                }
                var dir9: Int = (dir3 >= 0 ? 1 : -1);
                if (grabbedHero2.onDirChange != null && grabbedHero2.dir != dir9) {
                    grabbedHero2.onDirChange(dir9);
                }
                @:bypassAccessor grabbedHero2.dir = dir9;
                this.grabbedHero.spr.get_anim().play("Choke", null, null).loop(null);
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN);
                this.setDepth(Const.DP_ROOM_MAIN);
                this.grabbedHero.lockControlsS(2.0);
                this.handGlintFx();
                this.stopHandSmoke();
                this.throwHeroSkill.prepare(null);
                return;
            };
            this.grabAttack.dynOnInterrupt = function(r): Void { this.stopHandSmoke(); };
            this.comboEnderAttacks.push(this.grabAttack);
            this.antiShieldAttacks.push(this.grabAttack);
        }
        skillName = "throwHero";
        var inf6: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
        this.throwHeroSkill = super.createOldSkill(skillName, null);
        var ticksDone:Int = 0;
        this.throwHeroSkill.useMobSkillInfos(inf6, 1.0);
        this.throwHeroSkill.dynOnChargeStart = () -> {
            ticksDone = 0;
            if (!this.cd.fastCheck.exists(-1755316224)) {
                var play: AnimManager = this.spr.get_anim().play(inf6.chargeAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf6.chargeAnimSpd, Float);
                }
                play.stopOnLastFrame();
            }
            return;
        };
        this.throwHeroSkill.dynOnCharging = (inf) -> {
            if (this.cd.fastCheck.exists(-1755316224)) {
                return;
            }
            var tickToDo: Int = Math.ceil(inf * cast(inf6.props.tick, Float));
            while(ticksDone < tickToDo){
                var power:Dynamic=inf6.power;
                var power3:Float;
                {
                    var rng:libs.Rand = null;
                    var fixed:Bool = false;
                    if(power==null) power3=0.0; else switch(Type.typeof(power)){
                        case TInt,TFloat:power3=cast(power,Float);
                        case TBool:power3=cast(power,Bool)==true ? 1.0 : 0.0;
                        case TClass(cl):
                            switch(cl){
                                case Array:
                                    var a:Array<Float> = power;
                                    if(a.length==1){
                                        if(fixed || Cdb.NO_RANDOM)power3=a[0];else {
                                            var base=a[0];
                                            var mult:Float;
                                            if(rng==null) mult=0.9+Math.random()*0.20000000000000007;
                                            else {
                                                var u=(rng.seed * 16807.0) % 2147483647.0;
                                                rng.seed=u;
                                                mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value = base*mult;
                                            var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value;
                                            power3=result;
                                        }
                                    }else if(fixed)power3=(a[0]+a[1])*0.5;else if(rng==null){
                                        var lo=a[0];var hi=a[1]; power3=lo + Math.random()*(hi-lo);
                                    }else{
                                        var lo=a[0];
                                        var seed=(rng.seed*16807.0)%2147483647.0;
                                        rng.seed=seed;
                                        power3=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo);
                                    }
                                case String: power3=cast(Std.parseInt("0x"+(power==null?null:Std.string(power)).substr(1,999)),Int);
                                default:power3=0.0;
                            }
                        default:power3=0.0;
                    }
                }
                var propsTick:Dynamic=inf6.props.tick;
                var propsTick2:Float;
                {
                    var rng:libs.Rand = null;
                    var fixed:Bool = false;
                    if(propsTick==null) propsTick2=0.0; else switch(Type.typeof(propsTick)){
                        case TInt,TFloat:propsTick2=cast(propsTick,Float);
                        case TBool:propsTick2=cast(propsTick,Bool)==true ? 1.0 : 0.0;
                        case TClass(cl):
                            switch(cl){
                                case Array:
                                    var a:Array<Float> = propsTick;
                                    if(a.length==1){
                                        if(fixed || Cdb.NO_RANDOM)propsTick2=a[0];else {
                                            var base=a[0];
                                            var mult:Float;
                                            if(rng==null) mult=0.9+Math.random()*0.20000000000000007;
                                            else {
                                                var u=(rng.seed * 16807.0) % 2147483647.0;
                                                rng.seed=u;
                                                mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value = base*mult;
                                            var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value;
                                            propsTick2=result;
                                        }
                                    }else if(fixed)propsTick2=(a[0]+a[1])*0.5;else if(rng==null){
                                        var lo=a[0];var hi=a[1]; propsTick2=lo + Math.random()*(hi-lo);
                                    }else{
                                        var lo=a[0];
                                        var seed=(rng.seed*16807.0)%2147483647.0;
                                        rng.seed=seed;
                                        propsTick2=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo);
                                    }
                                case String: propsTick2=cast(Std.parseInt("0x"+(propsTick==null?null:Std.string(propsTick)).substr(1,999)),Int);
                                default:propsTick2=0.0;
                            }
                        default:propsTick2=0.0;
                    }
                }
                var dmg: Float = power3 / propsTick2;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                a.addTag(7);
                a.addTag(8);
                tool.atk.AttackUtils.hit(a, this.grabbedHero);
                ticksDone++;
            }
            return;
        };
        this.throwHeroSkill.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf6.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf6.execAnimSpd, Float);
            }
            return play;
        };
        this.throwHeroSkill.dynOnChargeComplete = () -> {
            this.throwHeroSkill.playReleaseSfx(null, null);
            var bumpAng: Float = cast(inf6.props.ang, Float) * 0.017453292519943295;
            var bumpX: Float = this.dir * Math.cos(bumpAng) * cast(inf6.props.speed, Float);
            var bumpY: Float = -Math.sin(bumpAng) * cast(inf6.props.speed, Float);
            this.grabbedHero.spr.get_anim().stopWithStateAnims();
            this.grabbedHero.spr.get_anim().playOverlap("lethalFall", 0.5);
            this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
            this.grabbedHero.unlockControls();
            this.grabbedHero.setAffectS(8, cast(inf6.props.duration, Float));
            this.grabbedHero.bump(bumpX, bumpY, null);
            var grabbedHero2: en.Hero = this.grabbedHero;
            var dir10: Int = ((bumpX > 0.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (grabbedHero2.onDirChange != null && grabbedHero2.dir != dir10) {
                grabbedHero2.onDirChange(dir10);
            }
            @:bypassAccessor grabbedHero2.dir = dir10;
            var handX: Float = this.get_handX();
            var grabbedHeroDir: Int = this.grabbedHero.dir;
            var propsX: Float = cast(inf6.props.x, Float);
            var newPosX: Float = handX + grabbedHeroDir * propsX * 24.0;
            var newPosY: Float = this.get_handY() + cast(inf6.props.y, Float) * 24.0;
            this.grabbedHero.setPosPixel(newPosX, newPosY);
            this.grabbedHero = null;
            if (this.cd.fastCheck.exists(-1755316224)) {
                var cd2: tool.Cooldown = this.cd;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-1755316224);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            }
            return;
        };
        this.throwHeroSkill.dynOnInterrupt = function(r: Float) {
            this.releaseGrabbedHero();
            this.switchToDefensive();
        };
        if (!this.get_isInTutorialPhase()) {
            var inf7: Rows.MobSkillRow = super.getOldSkillInfos("shockWave");
            this.shockWaveAtk = super.createOldMobSkill(inf7);
            this.shockWaveAtk.addSurroundingCircle(inf7.radius, cast(inf7.props.x, Float) * 24.0, cast(inf7.props.y, Float) * 24.0);
            this.shockWaveAtk.dynNeedFacing = () -> false;
            this.shockWaveAtk.dynOnChargeStart = function(): Void {
                if (inf7.chargeAnim != null) {
                    var stopOnLastFrame: AnimManager = this.spr.get_anim().play(inf7.chargeAnim, null, null).stopOnLastFrame();
                    if (!stopOnLastFrame.destroyed && stopOnLastFrame.stack.length > 0) {
                        stopOnLastFrame.stack[stopOnLastFrame.stack.length - 1].speed = cast(inf7.chargeAnimSpd, Float);
                    }
                }
                var chargeAnimSpd: Float;
                if (inf7.fxId != null) {
                    var fxId: String = inf7.fxId;
                    chargeAnimSpd = cast(inf7.chargeAnimSpd, Float);
                    chargeAnimSpd *= this.shockWaveAtk.getCastSpeed();
                    this.playFx(fxId, chargeAnimSpd, this.shockWaveAtk);
                }
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var value15: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dist:Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    value15 = (dist < 0.0 ? -dist : dist) > cast(sfxMaxDistanceCX, Float);
                } else {
                    value15 = false;
                }
                if (value15) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    var event: Event = this._level.lAudio.playEventAt(this.shockWaveAtk.sfxCharge, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life: Int = this.life;
                        if (life > 0 && !this.destroyed) {
                            return this.shockWaveAtk.chargeF > 0.0;
                        }
                        return false;
                    }, false, 0.1, null);
                } else {
                    this.shockWaveAtk.playChargeSfx(null, null);
                }
            };
            this.shockWaveAtk.dynOnAttackAnim = () -> {
                if (inf7.execAnim != null) {
                    var play: AnimManager = this.spr.get_anim().play(inf7.execAnim, null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = cast(inf7.execAnimSpd, Float);
                    }
                }
                return;
            };
            this.shockWaveAtk.dynOnTouchEntity = (inf) -> {
                var flag: Bool;
                var flag: Bool;
                var levelMap: LevelMap;
                var levelMap: LevelMap;
                var tr0_var361_2: Bool;
                var n25: Int;
                var n25: Int;
                var dir8: Int;
                var n5: Int;
                var n5: Int;
                var n6: Int;
                var levelMap5: LevelMap;
                var levelMap5: LevelMap;
                var dir7: LevelMap;
                var flag3: Bool;
                var levelMap6: LevelMap;
                var levelMap6: LevelMap;
                var n26: Int;
                var n26: Int;
                var n9: Int;
                var n9: Int;
                var value13: Bool;
                var hasColl2: SpotFlags;
                var n7: Int;
                var levelMap7: LevelMap;
                var levelMap7: LevelMap;
                var team: LevelMap;
                var dir2: Bool;
                var langT2: LevelMap;
                var n27: Int;
                var n27: Int;
                var n28: Int;
                var n28: Int;
                var langT: Bool;
                var spotFlags: SpotFlags;
                var spotFlags: SpotFlags;
                var n10: Int;
                var n10: Int;
                var flag5: Bool;
                var flag5: Bool;
                var n29: Int;
                var n29: Int;
                var n11: Int;
                var n11: Int;
                var n30: Int;
                var n30: Int;
                var n12: Int;
                var n12: Int;
                var flag6: Bool;
                var flag6: Bool;
                var n14: Int;
                var n14: Int;
                var langT7: Int;
                var n15: Int;
                var n15: Int;
                var n31: Int;
                var n31: Int;
                var n32: Int;
                var n32: Int;
                var n33: Int;
                var n33: Int;
                var n13: Int;
                var n13: Int;
                var power3: Int;
                var flag8: Bool;
                var flag8: Bool;
                var n8: Int;
                var levelMap8: LevelMap;
                var levelMap8: LevelMap;
                var wid2: Int;
                var wid2: Int;
                var flag9: Bool;
                var flag9: Bool;
                var wid3: Int;
                var wid3: Int;
                var levelMap9: LevelMap;
                var levelMap9: LevelMap;
                var value10: Bool;
                var levelMap10: LevelMap;
                var levelMap10: LevelMap;
                var n34: Int;
                var n34: Int;
                var wid4: Int;
                var wid4: Int;
                var n35: Int;
                var n35: Int;
                var flag4: Bool;
                var spotFlags2: SpotFlags;
                var spotFlags2: SpotFlags;
                var n36: Int;
                var n36: Int;
                var n37: Int;
                var n37: Int;
                var n38: Int;
                var n38: Int;
                var levelMap11: LevelMap;
                var levelMap11: LevelMap;
                var wid5: Int;
                var wid5: Int;
                var flag10: Bool;
                var flag10: Bool;
                var wid6: Int;
                var wid6: Int;
                var levelMap12: LevelMap;
                var levelMap12: LevelMap;
                var flag11: Bool;
                var flag11: Bool;
                var levelMap4: LevelMap;
                var levelMap4: LevelMap;
                var n39: Int;
                var n39: Int;
                var wid7: Int;
                var wid7: Int;
                var n40: Int;
                var n40: Int;
                var flag12: Bool;
                var flag12: Bool;
                var spotFlags3: SpotFlags;
                var spotFlags3: SpotFlags;
                var n16: Int;
                var n16: Int;
                var n17: Int;
                var n17: Int;
                var n41: Int;
                var n41: Int;
                var n18: Int;
                var n18: Int;
                var n19: Int;
                var n19: Int;
                var n20: Int;
                var n20: Int;
                var dist2: ((Int, Int) -> Bool);
                var n42: Int;
                var n42: Int;
                var n21: Int;
                var n21: Int;
                var n43: Int;
                var n43: Int;
                var n22: Int;
                var n22: Int;
                var flag7: Bool;
                var flag7: Bool;
                var n23: Int;
                var n23: Int;
                var n24: Int;
                var n24: Int;
                var n44: Int;
                var n44: Int;
                var n45: Int;
                var n45: Int;
                var n46: Int;
                var n46: Int;
                var n47: Int;
                var n47: Int;
                var n48: Int;
                var n48: Int;
                var n49: Int;
                var n49: Int;
                var flag13: Bool;
                var flag13: Bool;
                var n50: Int;
                var n50: Int;
                var n51: Int;
                var n51: Int;
                var n52: Int;
                var n52: Int;
                var n53: Int;
                var n53: Int;
                var this2: Entity = this;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var tr1_var13: Bool;
                if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                    var tr1_var9: level.LevelMap;
                    if (this._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = this._level.map;
                    }
                    var tr1_eCx: Int = inf.cx;
                    var tr1_eCy: Int = inf.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = tr1_var95;
                        var tr1_var29: Int = tr1_var106;
                        var tr1_var30: Int = tr1_var115;
                        var tr1_var31: Int = tr1_var126;
                        var tr1_var129: level.LevelMap;
                        if ((this : Entity)._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = (this : Entity)._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var tr1_var16: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = (this : Entity)._level.map;
                                }
                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                            var tr1_rtIndex = tr1_var106 - 1;
                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                        } else {
                                            tr1_var37 = true;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = true;
                        }
                        var tr1_var40: Bool;
                        if (!tr1_var37) {
                            var tr1_var215: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = (this : Entity)._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var tr1_var231: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = (this : Entity)._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var35: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = (this : Entity)._level.map;
                                    }
                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                var tr1_rtIndex = tr1_var126 - 1;
                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                            } else {
                                                tr1_var44 = true;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = true;
                            }
                            var tr1_var45: Bool;
                            if (!tr1_var44) {
                                var tr1_var322: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = (this : Entity)._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                }
                            } else {
                                tr1_var45 = true;
                            }
                            tr1_var341 = !tr1_var45;
                        } else {
                            tr1_var341 = true;
                        }
                        if (tr1_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                            if (tr1_var350) {
                                tr1_var127 = tr1_var106;
                                tr1_var29 = tr1_var95;
                                tr1_var30 = tr1_var126;
                                tr1_var31 = tr1_var115;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var364: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var397: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var397 = null;
                                            } else {
                                                tr1_var397 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = true;
                                    }
                                    var tr1_var60: Bool;
                                    if (!tr1_var58) {
                                        var tr1_var451: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var451 = null;
                                        } else {
                                            tr1_var451 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var471;
                                    if (tr1_var471 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            } else {
                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var480: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var516: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var516 = null;
                                            } else {
                                                tr1_var516 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = true;
                                    }
                                    var tr1_var581: Bool;
                                    if (!tr1_var571) {
                                        var tr1_var573: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var573 = null;
                                        } else {
                                            tr1_var573 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var594;
                                    if (tr1_var594 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                            if (tr1_var611) {
                                tr1_var598 = tr1_var106;
                                tr1_var599 = tr1_var95;
                                tr1_var600 = tr1_var126;
                                tr1_var601 = tr1_var115;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                            var tr1_var619: Int = Math.floor(tr1_var619T);
                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var633;
                                    if (tr1_var633 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            } else {
                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var643;
                                    if (tr1_var643 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr1_var626;
                        }
                    }
                }
                if (!tr0_var361_2) {
                    return;
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf7.power, null);
                a.setTag(7, true);
                a.setTag(9, true);
                a.setTag(14, true);
                tool.atk.AttackUtils.hit(a, inf);
                return;
            };
            this.shockWaveAtk.dynOnChargeComplete = () -> {
                var dir7: Bool;
                var value14: Int;
                var dir: Float;
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var langT: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    dir7 = (langT < 0.0 ? -langT : langT) > cast(sfxMaxDistanceCX, Float);
                } else {
                    dir7 = false;
                }
                if (dir7) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2:Entity=this.nemesisTarget;
                    this._level.lAudio.playEventAt(this.shockWaveAtk.sfxRelease, (nemesisTarget4.cx + nemesisTarget4.xr)*24.0 + cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)), (this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                } else {
                    this.shockWaveAtk.playReleaseSfx(null, null);
                }
                this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf7.radius * 0.5 * 24.0, null, null);
                this._level.fx.shockwave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf7.radius * 24.0);
                return;
            };
            this.shockWaveAtk.dynOnInterrupt = function(r): Void { this.switchToDefensive(); };
            this.comboEnderAttacks.push(this.shockWaveAtk);
            this.antiShieldAttacks.push(this.shockWaveAtk);
        }
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(7);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "Is that all you got? || Queen taunt 1", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "Hey, you left your liver here. || Queen taunt 2", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "Pathetic... || Queen taunt 3", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "Run away. Now. || Queen taunt 4", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "Shall I send you back? || Queen taunt 5", null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = GetText.inlineL113(langT6, "GIT GUD || Queen taunt king only 1", null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = GetText.inlineL113(langT7, "GIT BETTER || Queen taunt king only 2", null);
        var taunts: Array<String> = cast hl.types.ArrayObj.alloc(nativeArray);
        var inf8: Rows.MobSkillRow = super.getOldSkillInfos("taunt");
        this.tauntAtk = super.createOldMobSkill(inf8);
        this.tauntAtk.dynOnChargeStart = () -> {
            var taunt: String;
            var n8: Int;
            var play: AnimManager = this.spr.get_anim().play(inf8.chargeAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf8.chargeAnimSpd, Float);
            }
            if (this.nemesisTarget!=null && (cast this.nemesisTarget : en.Hero).hasSkin("king", null)) {
                var random: Int = Std.random(taunts.length - 1 + 1);
                taunt = taunts[random];
            } else {
                var other=Std.random(taunts.length - 3 + 1);
                taunt = taunts[other];
            }
            this.say(taunt, 43695, 0, 0);
            return;
        };
        this.tauntAtk.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf8.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf8.execAnimSpd, Float);
            }
            play.play("idleIdleDefense", 1, true);
            return;
        };
        this.tauntAtk.dynOnChargeComplete = () -> {};
        this.tauntAtk.dynOnInterrupt = function(ratio): Void { this.switchToDefensive(); };
        this.comboEnderAttacks.push(this.tauntAtk);
        this.comboStarterAttacksDeck = new RandDeck(null);
        for (s in this.comboStarterAttacks) {
            this.comboStarterAttacksDeck.push(s);
        }
        this.comboStarterAttacksDeck.shuffle();
        this.quickMeleeAttacksDeck = new RandDeck(null);
        for (s in this.quickMeleeAttacks) {
            this.quickMeleeAttacksDeck.push(s);
        }
        this.quickMeleeAttacksDeck.shuffle();
        this.comboEnderAttacksDeck = new RandDeck(null);
        for (s in this.comboEnderAttacks) {
            this.comboEnderAttacksDeck.push(s);
        }
        this.comboEnderAttacksDeck.shuffle();
        this.antiShieldAttacksDeck = new RandDeck(null);
        for (s in this.antiShieldAttacks) {
            this.antiShieldAttacksDeck.push(s);
        }
        this.antiShieldAttacksDeck.shuffle();
    }

    public function releaseGrabbedHero(): Void {
        if (this.grabbedHero == null) {
            return;
        }
        this.grabbedHero.setAffectS(8, 0.1);
        this.grabbedHero.spr.get_anim().stopWithStateAnims();
        this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
        this.grabbedHero.unlockControls();
        this.grabbedHero.bump(this.dir, 0.0, null);
        this.grabbedHero = null;
    }

    public function initDefensiveSkills(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("backDash");
        this.backDashSkill = super.createOldMobSkill(inf);
        this.backDashSkill.dynOnExecute = (this_) -> {
            var n2: Bool;
            var newFootX2: Float;
            var dir: Int;
            this.move.stop();
            if (this.nemesisTarget != null) {
                var nemesisTarget5: Entity = this.nemesisTarget;
                var value: Float = (this.cx + this.xr) * 24.0 - (nemesisTarget5.cx + nemesisTarget5.xr) * 24.0;
                n2 = (value < 0.0 ? -value : value) > cast(inf.props.triggerDistance, Float) * 24.0;
            } else {
                n2 = true;
            }
            if (n2) {
                return;
            }
            var targetPf: Platform;
            if (this.get_pf() != null) {
                targetPf = this.get_pf();
            } else {
                targetPf = this.lastPf;
            }
            var nemesisTarget6: Entity = this.nemesisTarget;
            var nemesisTarget2: Entity = this.nemesisTarget;
            var value2: Float = (nemesisTarget6.cx + nemesisTarget6.xr) * 24.0;
            var dir3: Int;
            if (nemesisTarget2 == null) {
                dir3 = this.dir;
            } else {
                var dir4: Float = this.cx + this.xr;
                dir3 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < dir4 * 24.0 ? -1 : 1);
            }
            var propsDistance: Float = cast(inf.props.distance, Float);
            var newFootX: Float = value2 - dir3 * propsDistance * 24.0;
            var value4: Float = (targetPf.left + 1) * 24;
            var value5: Float = (targetPf.left + targetPf.wid - 1) * 24;
            if (newFootX < value4) {
                newFootX2 = value4;
            } else {
                if (value5 < newFootX) {
                    newFootX2 = value5;
                } else {
                    newFootX2 = newFootX;
                }
            }
            newFootX = newFootX2;
            var nemesisTarget3: Entity = this.nemesisTarget;
            var value6: Float = newFootX - (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0;
            if ((value6 < 0.0 ? -value6 : value6) < cast(inf.props.triggerDistance, Float) * 24.0) {
                var nemesisTarget4: Entity = this.nemesisTarget;
                var value7: Float = this.cx + this.xr;
                if (nemesisTarget4 == null) {
                    dir = this.dir;
                } else {
                    var value8: Float = this.cx + this.xr;
                    dir = ((nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 < value8 * 24.0 ? -1 : 1);
                }
                var propsDistance2: Float = cast(inf.props.distance, Float);
                newFootX = value7 * 24.0 + dir * propsDistance2 * 24.0;
            }
            this.dashTo(newFootX);
            var nemesisTarget7: Entity = this.nemesisTarget;
            var dir5: Int = (-(newFootX < (nemesisTarget7.cx + nemesisTarget7.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir5) {
                this.onDirChange(dir5);
            }
            @:bypassAccessor this.dir = dir5;
            this.spr.get_anim().stopWithStateAnims();
            this.backDashSkill.playReleaseSfx(null, null);
            if (!this.get_isInCutScreenPhase()) {
                if (!this.get_isInCutScreenPhase()) {
                    if (!this.cd.fastCheck.exists(35651584) && this.isAntiShieldCombo) {
                        this.chainAntiShieldCombo(false);
                    }
                } else {
                    if (this.isAntiShieldCombo) {
                        this.chainAntiShieldCombo(false);
                    }
                }
            }
            return;
        };
        var skillName: String;
        if (!this.get_isInTutorialPhase()) {
            skillName = "parry";
            var inf1: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            this.parrySkillInf = inf1;
            this.parrySkill = super.createOldSkill(skillName, null);
            this.parrySkill.useMobSkillInfos(inf1, 1.0);
            this.parrySkill.dynOnChargeStart = () -> {
                var value9: Float;
                var framesToSec: Float;
                if (inf1.chargeAnim != null) {
                    var play: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
                    }
                }
                this.parrySkill.playChargeSfx(null, null);
                this.attackReceivedMemory.melee = 0;
                Boot.ME.slowMo(0.25, 0.75, false, true);
                this._level.fx.shieldParryStart(this, 4480637, null);
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    value9 = 99999.0;
                } else {
                    var value11: Float;
                    if (nemesisTarget2 == null) {
                        value11 = 99999.0;
                    } else {
                        var factor:Float=0.020833333333333332;var value12:Float=this.cx+this.xr-(nemesisTarget2.cx+nemesisTarget2.xr);
                        var value4:Float = this.cy + this.yr - factor * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - factor * nemesisTarget2.hei);
                        value11 = value12 * value12 + value4 * value4;
                    }
                    value9 = Math.sqrt(value11);
                }
                if(value9 < cast(inf1.props.move,Float)) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var dir6: Int;
                    if (nemesisTarget3 == null) {
                        dir6 = this.dir;
                    } else {
                        dir6=((this.cx+this.xr)*24.0>(nemesisTarget3.cx+nemesisTarget3.xr)*24.0?-1:1);
                    }
                    var value7: Float = -dir6 * cast(inf1.props.move,Float);
                    var value13:Float;        var nemesisTarget4: Entity = this.nemesisTarget;
                    if (nemesisTarget4 == null) {
                        value13 = 99999.0;
                    } else {
                        var dist2:Float;            if (nemesisTarget4 == null) {
                            dist2 = 99999.0;
                        } else {
                            var factor:Float=0.020833333333333332;                var value14: Float = this.cx + this.xr - (nemesisTarget4.cx + nemesisTarget4.xr);
                            var value15: Float = this.cy + this.yr - factor * this.hei - (nemesisTarget4.cy + nemesisTarget4.yr - factor * nemesisTarget4.hei);
                            dist2 = value14 * value14 + value15 * value15;
                        }
                        value13 = Math.sqrt(dist2);
                    }
                    var n3: Int = Std.int(value7 - value13);
                    this.dash(n3);
                }
                var nemesisTarget5: Entity = this.nemesisTarget;
                var dir8: Int;
                if (nemesisTarget5 == null) {
                    dir8 = this.dir;
                } else {
                    dir8=((this.cx+this.xr)*24.0>(nemesisTarget5.cx+nemesisTarget5.xr)*24.0?-1:1);
                }
                var dir9: Int = (dir8 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir9) {
                    this.onDirChange(dir9);
                }
                @:bypassAccessor this.dir = dir9;
                var parrySkill: OldSkill = this.parrySkill;
                if (parrySkill.chargeF > 0.0) {
                    framesToSec = parrySkill.framesToSec(parrySkill.chargeF);
                } else {
                    framesToSec = 0.0;
                }
                this.setAffectS(100, framesToSec, this.__uid, null);
                return;
            };
            this.parrySkill.dynOnCharging = (inf) -> {
                var n2: Bool;
                var cdInst: tool.Cooldown.ToolCdInst;
                var cd2: tool.Cooldown = this.cd;
                var value16: Float = 0.03 * this.cd.baseFps;
                if (cd2.fastCheck.exists(1740636160)) {
                    n2 = true;
                } else {
                    var frames: Float = Math.ffloor(value16 * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1740636160);
                    if (get2 != null && frames < get2.frames && false) {} else {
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
                                cdInst = new tool.Cooldown.ToolCdInst(1740636160, frames);
                                cd2.fastCheck.set(1740636160, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    n2 = false;
                }
                if (!n2) {
                    this._level.fx.frontShield(this, cast(inf1.props.width, Float) * 24.0, 11184895);
                }
                return;
            };
            this.parrySkill.dynOnExecute = function(_arg): Void { this.removeAllAffects(100); };
            this.parrySkill.dynOnInterrupt = function(_arg: Float) {
                this.removeAllAffects(100);
                this.parrySkill.playHitSfx(null, null);
            };
        }
        if (!this.get_isInTutorialPhase()) {
            this.parryCounterAtk = this.initMeleeAtk("parryCounterAtk", true, ([] : Array<Int>), true, null);
            this.parryCounterAtk.dynOnChargeComplete = function() {
                this.parryCounterAtk.playReleaseSfx(null, null);
                this.switchToDefensive();
            };
            this.parryCounterAtk.dynOnInterrupt = (r) -> {};
        }
        if (!this.get_isInTutorialPhase()) {
            skillName = "repelBullets";
            var inf2: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            this.repelBulletSkillInf = inf2;
            var nbBullet:Int = 0;
            var capturedBullets:Array<en.Bullet>;
            var announced:Bool=false;
            var incomingBulletsConsidered:Array<en.Bullet> = [];
            this.repelBulletSkill = super.createOldMobSkill(inf2);
            this.repelBulletSkill.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.x, inf2.props.y, false);
            this.repelBulletSkill.dynOnChargeStart = () -> {
                var dir10: Int;
                var play: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf2.chargeAnim), null, null);
                play.play(inf2.chargeAnim, 99999, true);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
                }
                this.repelBulletSkill.playChargeSfx(null, null);
                capturedBullets=[];incomingBulletsConsidered=[];
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    dir10 = this.dir;
                } else {
                    var value17: Float = this.cx + this.xr;
                    dir10 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < value17 * 24.0 ? -1 : 1);
                }
                var dir11: Int = (dir10 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir11) {
                    this.onDirChange(dir11);
                }
                @:bypassAccessor this.dir = dir11;
                nbBullet = 0;
                announced = false;
                this.startHandSmokeS(inf2.charge + inf2.lockAiAfter * 0.5);
                return;
            };
            this.repelBulletSkill.dynOnCharging = (inf) -> {
                var list: Array<Dynamic>;
                var value10: Float;
                var framesToSec: Int;
                var bullet: en.Bullet;
                var cx2: Int;
                var queen: en.mob.boss.Queen;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var value18: Array<Int>;
                var x: Float;
                var y2: Float;
                var get2: tool.Cooldown.ToolCdInst;
                var value19: Bool;
                var cdInst2: tool.Cooldown.ToolCdInst;
                var p: HParticle;
                var pT: h2d.Tile;
                var width: Int;
                var height: Int;
                var value20: Float;
                var dir: Bool;
                var nemesisTarget4: Entity;
                var repelBulletSkill2: tool.skill.OldMobSkill = this.repelBulletSkill;
                if (!repelBulletSkill2.attackAnimDone) {
                    var newIncomingBullet: Bool = false;
                    for (b in this.getIncomingEnemyBullets()) {
                        var indexOf2: Int = incomingBulletsConsidered.indexOf(b, null);
                        if (indexOf2 == -1) {
                            incomingBulletsConsidered.push(b);
                            newIncomingBullet = true;
                        }
                    }
                    var maxCount:Float=cast(inf2.props.max,Int);
                    var ratio: Float = (capturedBullets.length - maxCount) / (0.0 - maxCount);
                    if (newIncomingBullet && ratio > 0.0) {
                        var animTime: Float = inf2.hitFrame / 60.0;
                        var newTime: Float = animTime + (inf2.charge - animTime) * ratio;
                        var repelBulletSkill3: tool.skill.OldMobSkill = this.repelBulletSkill;
                        var framesToSec2: Float;
                        if (repelBulletSkill3.chargeF > 0.0) {
                            framesToSec2 = repelBulletSkill3.framesToSec(repelBulletSkill3.chargeF);
                        } else {
                            framesToSec2 = 0.0;
                        }
                        if (framesToSec2 < newTime) {
                            this.repelBulletSkill.chargeF = 60.0 * newTime;
                        }
                        this.startHandSmokeS(newTime + inf2.lockAiAfter * 0.5);
                    }
                }
                this.fxChargeHand(inf,inf2.charge);
                var announced2: Bool = announced;
                var flag: Bool;
                if (!announced2) {
                    var nemesisTarget2: Entity = this.nemesisTarget;
                    var dir14: Int;
                    if (nemesisTarget2 == null) {
                        dir14 = this.dir;
                    } else {
                        dir14=((this.cx+this.xr)*24.0>(nemesisTarget2.cx+nemesisTarget2.xr)*24.0?-1:1);
                    }
                    flag = dir14 != this.dir;
                } else {
                    flag = false;
                }
                if (flag) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    if (nemesisTarget3 == null) {
                        framesToSec = this.dir;
                    } else {
                        framesToSec=((this.cx+this.xr)*24.0>(nemesisTarget3.cx+nemesisTarget3.xr)*24.0?-1:1);
                    }
                    var dir15: Int = (framesToSec >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir15) {
                        this.onDirChange(dir15);
                    }
                    @:bypassAccessor this.dir = dir15;
                    var n5: Int = 0;
                    while(n5 < capturedBullets.length){
                        bullet = capturedBullets[n5];
                        n5++;
                        var distX:Float=Math.abs((bullet.cx+bullet.xr)*24.0-(this.cx+this.xr)*24.0);bullet.setPosPixel((this.cx+this.xr)*24.0+this.dir*distX,(bullet.cy+bullet.yr)*24.0-bullet.hei*0.5);bullet.dx=-bullet.dx;
                    }
                }
                for(bullet in (cast pr.Level.inlineL41(this._level.entitiesByClass,1428):Array<en.Bullet>)){
                    if (bullet.parent.isOpponent(this) && this.repelBulletSkill.getTouchingAreaFor(bullet) != null) {
                        var indexOf3: Int = capturedBullets.indexOf(bullet, null);
                        if (indexOf3 == -1 && !this.isIgnoredBullet(bullet)) {
                            capturedBullets.push(bullet);
                            bullet.cd._setF(1402994688,99999.0*bullet.cd.baseFps,false);
                            bullet.maxDist = 2399976.0;
                            bullet.frict = 1.0;
                            bullet.hasEntityTouchChecks = false;
                            nbBullet++;
                        }
                    }
                }
                var nrelax: Int = 1;
                var length: Int = capturedBullets.length;
                if (length > 0) {
                    var area: tool.Area = this.repelBulletSkill.areas[0];
                    var bounds: h2d.col.Bounds = new h2d.col.Bounds();
                    {var value21:Float;        if (area.relativeTo == null) {
                            value21 = area.x;
                        } else {
                            var areaRelativeTo: Entity = area.relativeTo;
                            value21 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var left=value21-area.widPx*0.5;
                        var value22:Float;        if (area.relativeTo == null) {
                            value22 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo2: Entity = area.relativeTo;
                                value22 = (areaRelativeTo2.cy + areaRelativeTo2.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo3: Entity = area.relativeTo;
                                value22 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - areaRelativeTo3.hei * 0.5 + area.y;
                            }
                        }
                        var yMin: Float = value22 - area.heiPx * 0.5;
                        bounds.xMin = left;
                        bounds.yMin = yMin;
                        bounds.xMax = left + area.widPx;
                        bounds.yMax = yMin + area.heiPx;}
                    var points2: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
                    var idx=0;var segment=capturedBullets;while(idx<segment.length){var b=segment[idx];idx++;points2.push(new h2d.col.Point((b.cx+b.xr)*24.0,(b.cy+b.yr)*24.0));}
                    var points: Array<h2d.col.Point> = cast points2;
                    try {
                        if (points2.length > 1) {
                            var diag=this.voronoi.compute(points2,bounds);for(i in 0...points2.length) diag=tool.VoronoiExt.relax(this.voronoi,diag,bounds);points=[for(c in diag.cells) tool.VoronoiExt.cellCentroid(c)];
                        } else {
                            var point = points2[0];
                            if (area.relativeTo == null) {
                                x = area.x;
                            } else {
                                var areaRelativeTo4 = area.relativeTo;
                                x = (areaRelativeTo4.cx + areaRelativeTo4.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (area.relativeTo == null) {
                                y2 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo5 = area.relativeTo;
                                    y2 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6 = area.relativeTo;
                                    y2 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            point.x = x;
                            point.y = y2;
                        }
                    } catch (var12:Dynamic) {
                    }
                    for(i in 0...capturedBullets.length){var bullet=capturedBullets[i];
                        if (bullet==null || bullet.destroyed) continue;
                        var bulletCd2: tool.Cooldown = bullet.cd;
                        get2 = bulletCd2.fastCheck.get(702545920);
                        if (get2 != null) {
                            bulletCd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            bulletCd2.fastCheck.remove(get2.k);
                        }
                        var bulletCd3: tool.Cooldown = bullet.cd;
                        bulletCd3._unsetK(704643072);
                        var newCoords: h2d.col.Point = points[i];
                        if (newCoords == null) {
                            continue;
                        }
                        var value23: Float = (bullet.cx + bullet.xr) * 24.0;
                        var newPx: Float = value23 + (newCoords.x - value23) * 0.1;
                        var value24: Float = (bullet.cy + bullet.yr) * 24.0;
                        var newPy: Float = value24 + (newCoords.y - value24) * 0.1;
                        bullet.setPosPixel(newPx, newPy);
                        bullet.initOrigin(newPx, newPy);
                        bullet.dx = 0.0;
                        bullet.dy = 0.0;
                        var bulletCd4: tool.Cooldown = bullet.cd;
                        var value25: Float = 0.04 * bullet.cd.baseFps;
                        if (bulletCd4.fastCheck.exists(-1528823808)) {
                            value19 = true;
                        } else {
                            var frames2: Float = Math.ffloor(value25 * 1000.0) / 1000.0;
                            var get4: tool.Cooldown.ToolCdInst = bulletCd4.fastCheck.get(-1528823808);
                            if (get4 != null && frames2 < get4.frames && false) {} else {
                                if (frames2 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        bulletCd4.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        bulletCd4.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = frames2;
                                    } else {
                                        cdInst2 = new tool.Cooldown.ToolCdInst(-1528823808, frames2);
                                        bulletCd4.fastCheck.set(-1528823808, cdInst2);
                                        bulletCd4.cdList.push(cdInst2);
                                    }
                                }
                            }
                            value19 = false;
                        }
                        if (!value19) {
                            var wrap = MLib.fwrap;
                            var sqrt = Math.sqrt;
                            var sin = Math.sin;
                            var signMod = MLib.hMod;
                            var sign = MLib.sign;
                            var round = MLib.round;
                            var rnd = Lib.rnd;
                            var randRange = MLib.frandRange;
                            var rand = MLib.rand;
                            var rad = MLib.toRad;
                            var rpPower = Math.pow;
                            var mod = MLib.sMod;
                            var min = MLib.fmin;
                            var max = MLib.fmax;
                            var lerpColor = Color.interpolateInt;
                            var lerp = MLib.lerp;
                            var isNaN = Math.isNaN;
                            var isEven = MLib.isEven;
                            var irnd = Lib.irnd;
                            var int=(v:Int)->v;
                            var imin = MLib.min;
                            var floor = MLib.floor;
                            var distGx = MathEx.dist;
                            var distBetween = Lib.distance;
                            var dist = MLib.dist2Sq;
                            var deg = MLib.toDeg;
                            var cos = Math.cos;
                            var fx2 = this._level.fx;
                            var fxTile = Assets.fxTile;
                            var trackEntity = this._level.fx._trackEntity;var baseScale:Float=1.0;
                            var clamp = MLib.fclamp;
                            var ceil = MLib.ceil;
                            var brightnessInt = Color.brightnessInt;
                            var atan2 = Math.atan2;
                            var abs = MLib.fabs;
                            var PIHALF = 1.5707963267948966;
                            var PI2 = 6.283185307179586;
                            var PI = 3.141592653589793;
                            var GRID = 24;
                            var fx = fx2;
                            var followFunction = trackEntity;
                            var tracked=bullet;
                            var sizeScale=baseScale;
                            var colorHot = 11158783;
                            var colorCold = 8913117;
                            var GRID1=24;
                            var PI1=3.1416;
                            var n = 2;
                            for (index in 0...n){
                                var lifeS = 0.15;
                                var p = fx.allocBgNormal(fx.getTile("fxBlurrySmoke"), (tracked.cx + tracked.xr) * 24.0 + rnd(0.0, 5.0, true) * sizeScale, (tracked.cy + tracked.yr) * 24.0 - tracked.hei * 0.5 + rnd(0.0, 5.0, true) * sizeScale, (null : { var __alloc: Int; }));
                                pT = p.t;
                                pT.dx = -Std.int(0.5 * pT.width);
                                pT.dy = -Std.int(0.5 * pT.height);
                                p.animXr = 0.5;
                                p.animYr = 0.5;
                                var mix:Float=1.0;                        var value26: Float = 16777215 >>> 16;
                                var value27: Float = ((0 >>> 16) - value26) * mix;
                                var value28: Float = value26 + value27;
                                p.r = Std.int((value28 > 0.0 ? value28 + 0.5 : (value28 < 0.0 ? value28 - 0.5 : 0.0))) / 255.0;
                                var value29: Float = 16777215 >>> 8 & 255;
                                var value30: Float = value29 + ((0 >>> 8 & 255) - value29) * mix;
                                p.g = Std.int((value30 > 0.0 ? value30 + 0.5 : (value30 < 0.0 ? value30 - 0.5 : 0.0))) / 255.0;
                                var value32: Float = 16777215 & 255;
                                var value33:Float=value32 + ((0&255)-value32)*mix;
                                p.b = Std.int((value33 > 0.0 ? value33 + 0.5 : (value33 < 0.0 ? value33 - 0.5 : 0.0))) / 255.0;
                                p.rotation = rnd(0.0, PI1, true);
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
                        dir = announced;
                        if (dir) {
                            var bulletBulletRotation: Float = bullet.bulletRotation;
                            var nemesisTarget4=this.nemesisTarget;
                            var value34: Float;
                            if (nemesisTarget4 == null) {
                                value34 = 0.0;
                            } else {
                                value34 = Math.atan2((nemesisTarget4.cy + nemesisTarget4.yr) * 24.0 - nemesisTarget4.hei * 0.5 - ((bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5), (nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 - (bullet.cx + bullet.xr) * 24.0);
                            }
                            bullet.bulletRotation = bulletBulletRotation + (value34 - bulletBulletRotation) * 0.5;
                        } else {
                            bullet.bulletRotation = Math.PI * 2.0 * inf + Math.PI * 2.0 / nbBullet * i;
                        }
                    }
                }
                return;
            };
            this.repelBulletSkill.dynOnAttackAnim = function(): AnimManager {
                var play: AnimManager = this.spr.get_anim().play("loadThrowBullets", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
                }
                play.play(inf2.execAnim, 1, true);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
                }
                return play;
            };
            this.repelBulletSkill.dynOnAnnounce = function(): Int {
                var dir7: Int;
                announced = true;
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    dir7 = this.dir;
                } else {
                    var value21: Float = this.cx + this.xr;
                    dir7 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < value21 * 24.0 ? -1 : 1);
                }
                var dir16: Int = (dir7 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir16) {
                    this.onDirChange(dir16);
                }
                @:bypassAccessor this.dir = dir16;
                return dir16;
            };
            this.repelBulletSkill.dynOnExecute = (inf) -> {
                var i: Int = 0;
                this.repelBulletSkill.playReleaseSfx(null, null);
                var n2: Int = 0;
                while(n2 < capturedBullets.length){
                    var bullet: en.Bullet = capturedBullets[n2];
                    n2++;
                    if (bullet.destroyed) {
                        continue;
                    }
                    var createCounterBullet: en.Bullet = this.createCounterBullet(bullet);
                    var value18: Float = i * cast(inf2.props.delay, Float);
                    createCounterBullet.bulletDelayF = (value18 <= 0.0 ? 0.0 : 60.0 * value18);
                    i++;
                }
                this.switchToDefensive();
                return;
            };
            this.repelBulletSkill.dynOnInterrupt = function(rtLiftedArg: Float): Void {
                var n4: Int = 0;
                while(n4 < capturedBullets.length){
                    var bullet: en.Bullet = capturedBullets[n4];
                    n4++;
                    if (bullet.hasAmmoToRetrieve()) {
                        var e: en.loot.Ammo = bullet.createAmmoDrop();
                        e.fallFromEntity(null);
                        e.dx = (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
                        e.dy = (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
                    }
                    bullet.destroy();
                }
                this.switchToDefensive();
                this.stopHandSmoke();
            };
        }
        if (!this.get_isInTutorialPhase()) {
            skillName = "disableGrenade";
            var inf3: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            this.disableGrenadeSkill = super.createOldMobSkill(inf3);
            this.disableGrenadeSkill.addFrontRect(inf3.radius, cast(inf3.props.height, Float), inf3.props.x, inf3.props.y, true);
            this.disableGrenadeSkill.canUse = function(): Bool {
                if (this.focusedGrenade != null) {
                    return !this.focusedGrenade.destroyed;
                }
                return false;
            };
            var slowTimeF: Float = 60.0 * cast(inf3.props.delay, Float);
            this.disableGrenadeSkill.dynOnChargeStart = () -> {
                var cdInst: tool.Cooldown.ToolCdInst;
                var dir4: Int;
                var newFootX: Float;
                this.removeAllAffects(9);
                this.startDelayedBreach();
                Boot.ME.slowMo(0.5, 0.5, false, true);
                this.focusedGrenade.disableAllPhysics(true);
                this.focusedGrenade.hasGravity = true;
                var focusedGrenade2: en.Grenade = this.focusedGrenade;
                var cd2: tool.Cooldown = focusedGrenade2.cd;
                var frames3: Float = Math.ffloor(99999.0 * focusedGrenade2.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(369098752);
                if (get2 != null && frames3 < get2.frames && false) {} else {
                    if (frames3 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames3;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(369098752, frames3);
                            cd2.fastCheck.set(369098752, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var focusedGrenade3: en.Grenade = this.focusedGrenade;
                if (focusedGrenade3 == null) {
                    dir4 = this.dir;
                } else {
                    var value35: Float = this.cx + this.xr;
                    dir4 = ((focusedGrenade3.cx + focusedGrenade3.xr) * 24.0 < value35 * 24.0 ? -1 : 1);
                }
                var dir17: Int = (dir4 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir17) {
                    this.onDirChange(dir17);
                }
                @:bypassAccessor this.dir = dir17;
                this.disableGrenadeSkill.playChargeSfx(null, null);
                var play: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf3.chargeAnim), null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                play.play(inf3.chargeAnim, 99999, true);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
                }
                var focusedGrenade4: en.Grenade = this.focusedGrenade;
                var targetX: Float = (focusedGrenade4.cx + focusedGrenade4.xr) * 24.0 - this.dir * cast(inf3.props.distance, Float) * 24.0;
                if (this.get_pf() != null) {
                    var value36: Float = this.get_pf().left * 24;
                    var pf: Platform = this.get_pf();
                    var announced2: Float = (pf.left + pf.wid - 1 + 1) * 24;
                    if (targetX < value36) {
                        newFootX = value36;
                    } else {
                        if (announced2 < targetX) {
                            newFootX = announced2;
                        } else {
                            newFootX = targetX;
                        }
                    }
                    this.dashTo(newFootX);
                }
                return;
            };
            this.disableGrenadeSkill.dynOnCharging = function(rtLiftedArg: Float): Void {
                if (this.focusedGrenade != null) {
                    var focusedGrenade2: en.Grenade = this.focusedGrenade;
                    if (!focusedGrenade2.destroyed) {
                        var focusedGrenade3: en.Grenade = this.focusedGrenade;
                        var dir12: Int;
                        if (focusedGrenade3 == null) {
                            dir12 = this.dir;
                        } else {
                            var value37: Float = this.cx + this.xr;
                            dir12 = ((focusedGrenade3.cx + focusedGrenade3.xr) * 24.0 < value37 * 24.0 ? -1 : 1);
                        }
                        var dir18: Int = (dir12 >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != dir18) {
                            this.onDirChange(dir18);
                        }
                        @:bypassAccessor this.dir = dir18;
                        var disableGrenadeSkill: tool.skill.OldMobSkill = this.disableGrenadeSkill;
                        var dir: Float = disableGrenadeSkill.chargeMaxF - disableGrenadeSkill.chargeF;
                        var chargeMaxF2: Float = disableGrenadeSkill.chargeMaxF;
                        var chargeMaxF2_2: Float;
                        if (dir < 0.0) {
                            chargeMaxF2_2 = 0.0;
                        } else {
                            if (chargeMaxF2 < dir) {
                                chargeMaxF2_2 = chargeMaxF2;
                            } else {
                                chargeMaxF2_2 = dir;
                            }
                        }
                        var value38: Float = chargeMaxF2_2 / slowTimeF;
                        var slowRatio: Float = (value38 < 0.0 ? 0.0 : (value38 > 1.0 ? 1.0 : value38));
                        var focusedGrenade4: en.Grenade = this.focusedGrenade;
                        var focusedGrenadeDx: Float = this.focusedGrenade.dx;
                        focusedGrenade4.dx = (1.0 - slowRatio) * focusedGrenadeDx;
                        var focusedGrenade5: en.Grenade = this.focusedGrenade;
                        var focusedGrenadeDy: Float = this.focusedGrenade.dy;
                        focusedGrenade5.dy = (1.0 - slowRatio) * focusedGrenadeDy;
                        var focusedGrenade6: en.Grenade = this.focusedGrenade;
                        var focusedGrenadeGravity: Float = this.focusedGrenade.gravity;
                        focusedGrenade6.gravity = (1.0 - slowRatio) * focusedGrenadeGravity;
                        if (!this.focusedGrenade.cd._hasSetF(-1528823808, 0.04 * this.focusedGrenade.cd.baseFps, false)) {
                            var wrap: ((Float, Float, Float) -> Float);
                            wrap = MLib.fwrap;
                            var sqrt: ((Float) -> Float);
                            sqrt = Math.sqrt;
                            var sin: ((Float) -> Float);
                            sin = Math.sin;
                            var signMod: ((Float, Float) -> Float);
                            signMod = MLib.hMod;
                            var sign: ((Float) -> Int);
                            sign = MLib.sign;
                            var round: ((Float) -> Int);
                            round = MLib.round;
                            var rnd: ((Float, Float, ?Bool) -> Float);
                            rnd = Lib.rnd;
                            var randRange: ((Float, Float, (Void -> Float)) -> Float);
                            randRange = MLib.frandRange;
                            var rand: ((Null<Int>, (Void -> Float)) -> Int);
                            rand = MLib.rand;
                            var rad: ((Float) -> Float);
                            rad = MLib.toRad;
                            var mod: ((Float, Float) -> Float);
                            mod = MLib.sMod;
                            var min: ((Float, Float) -> Float);
                            min = MLib.fmin;
                            var max: ((Float, Float) -> Float);
                            max = MLib.fmax;
                            var lerpColor: ((Int, Int, Float) -> Int);
                            lerpColor = Color.interpolateInt;
                            var lerp: ((Float, Float, Float) -> Float);
                            lerp = MLib.lerp;
                            var isNaN: ((Float) -> Bool);
                            isNaN = Math.isNaN;
                            var isEven: ((Int) -> Bool);
                            isEven = MLib.isEven;
                            var irnd: ((Int, Int, ?Bool) -> Int);
                            irnd = Lib.irnd;
                            var int: ((Int) -> Int);
                            int = (v) -> v;
                            var imin: ((Int, Int) -> Int);
                            imin = MLib.min;
                            var floor: ((Float) -> Int);
                            floor = MLib.floor;
                            var distGx: ((Float, Float, Float, Float) -> Float);
                            var dist: ((Float, Float) -> Float);
                            distGx = MathEx.dist;
                            var distBetween: ((Float, Float, Float, Float) -> Float);
                            distBetween = Lib.distance;
                            dist = MLib.dist2Sq;
                            var deg: ((Float) -> Float);
                            deg = MLib.toDeg;
                            var cos: ((Float) -> Float);
                            cos = Math.cos;
                            var fx2: Fx;
                            var fx: Fx;
                            fx2 = this._level.fx;
                            var fxTile: tool.FxTileCache = Assets.fxTile;
                            var trackEntity2: ((HParticle) -> Void);
                            trackEntity2 = this._level.fx._trackEntity;
                            var focusedGrenade7: en.Grenade = this.focusedGrenade;
                            var clamp: ((Float, Float, Float) -> Float);
                            clamp = MLib.fclamp;
                            var ceil: ((Float) -> Int);
                            ceil = MLib.ceil;
                            var brightnessInt: ((Int, Float) -> Int);
                            brightnessInt = Color.brightnessInt;
                            var atan2: ((Float, Float) -> Float);
                            atan2 = Math.atan2;
                            var abs: ((Float) -> Float);
                            abs = MLib.fabs;
                            var PIHALF: Float = 1.5707963267948966;
                            var PI2: Float = 6.283185307179586;
                            var PI: Float = 3.141592653589793;
                            var GRID: Int = 24;
                            fx = fx2;
                            var followFunction: ((HParticle) -> Void);
                            followFunction = trackEntity2;
                            var tracked: en.Grenade = focusedGrenade7;
                            var sizeScale: Float = 1.5;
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
                                var width: Int = pT.width;
                                pT.dx = -Std.int(0.5 * pT.width);
                                var height: Int = pT.height;
                                pT.dy = -Std.int(0.5 * pT.height);
                                p.animXr = 0.5;
                                p.animYr = 0.5;
                                var value39: Float = 16777215 >>> 16;
                                var value40: Float = ((0 >>> 16) - value39) * 1.0;
                                var value41: Float = value39 + value40;
                                p.r = Std.int((value39 + value40 > 0.0 ? value41 + 0.5 : (value41 < 0.0 ? value41 - 0.5 : 0.0))) / 255.0;
                                var value42: Float = 16777215 >>> 8 & 255;
                                var value43: Float = value42 + ((0 >>> 8 & 255) - value42) * 1.0;
                                p.g = Std.int((value43 > 0.0 ? value43 + 0.5 : (value43 < 0.0 ? value43 - 0.5 : 0.0))) / 255.0;
                                var value44: Float = 16777215 & 255;
                                var value45: Float = ((0 & 255) - value44) * 1.0;
                                var value46: Float = value44 + value45;
                                p.b = Std.int((value44 + value45 > 0.0 ? value46 + 0.5 : (value46 < 0.0 ? value46 - 0.5 : 0.0))) / 255.0;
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
                        return;
                    }
                }
                this.disableGrenadeSkill.interrupt();
            };
            this.disableGrenadeSkill.dynOnAttackAnim = function(): AnimManager {
                var fxId: String = inf3.fxId;
                var frames: Float = cast(inf3.execAnimSpd, Float) * this.disableGrenadeSkill.getCastSpeed();
                this.playFx(fxId, frames, this.disableGrenadeSkill);
                var play: AnimManager = this.spr.get_anim().play(this.loadToAnim(inf3.execAnim), null, null);
                play.play(inf3.execAnim, 1, true);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
                }
                return play;
            };
            this.disableGrenadeSkill.dynOnExecute = function(_arg: Float) {
                this.disableGrenadeSkill.playReleaseSfx(null, null);
                if (this.focusedGrenade != null && !this.focusedGrenade.destroyed) {
                    this.cutGrenade(this.focusedGrenade);
                    this.focusedGrenade.destroy();
                }
                this.focusedGrenade = null;
                this.switchToDefensive();
                if (this.bossRushModifiers.enabled && this.bossRushModifiers.sliceOnEverySwordHit) {
                    var angle: Float = -Math.PI / 10.0;
                    if (this.dir == -1) {
                        angle = Math.PI - angle;
                    }
                    this.singleCutLineAttack((this.cx + this.xr) * 24.0 + this.dir * 4 * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 48.0, angle);
                }
            };
            this.disableGrenadeSkill.dynOnInterrupt = function(_arg: Float) {
                if (this.focusedGrenade != null) {
                    this.focusedGrenade.enableAllPhysics();
                    this.focusedGrenade.gravity = 0.065;
                    var arg0FocusedGrenade: Entity = this.focusedGrenade;
                    this.focusedGrenade.throwFree(-(arg0FocusedGrenade==null?this.dir:((this.cx+this.xr)*24.0>(arg0FocusedGrenade.cx+arg0FocusedGrenade.xr)*24.0?-1:1))*0.2,-0.2);
                    this.focusedGrenade = null;
                }
                this.switchToDefensive();
            };
        }
        if (!this.get_isInTutorialPhase()) {
            var inf4: Rows.MobSkillRow = super.getOldSkillInfos("removeRoot");
            this.removeRootAtk = this.initMeleeAtk("removeRoot", true, [14], false, null);
            this.removeRootAtk.removeAllAreas();
            this.removeRootAtk.addSurroundingCircle(inf4.radius, inf4.props.x, inf4.props.y);
            this.removeRootAtk.fxStartFrame = -Std.int(13.0 / cast(inf4.chargeAnimSpd, Float));
            this.removeRootAtk.dynOnChargeStart = () -> {
                this.startDelayedBreach();
                var play: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
                }
                play.stopOnLastFrame();
                this.removeRootAtk.playChargeSfx(null, null);
                this.startHandSmokeS(inf4.charge);
                return;
            };
            this.removeRootAtk.dynOnCharging = function(inf): Void { this.fxChargeHand(inf, inf4.charge); };
            this.removeRootAtk.dynOnChargeComplete = () -> {
                this.removeRootAtk.playReleaseSfx(null, null);
                this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, inf4.radius * 0.5 * 24.0, null, null);
                this._level.fx.shockwave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, inf4.radius * 24.0);
                this.removeAllAffects(15);
                this.setAffectResist(15, 1.0);
                this.delayer.addS(null, this.initAffectResists, cast(inf4.props.delay, Float));
                this.stopHandSmoke();
                return;
            };
            this.removeRootAtk.dynOnInterrupt = function(r: Float) {
                this.stopHandSmoke();
                this.switchToDefensive();
            };
            this.antiShieldAttacks.push(this.removeRootAtk);
            this.antiShieldAttacksDeck.push(this.removeRootAtk);
        }
        if (!this.get_isInTutorialPhase()) {
            var inf5: Rows.MobSkillRow = super.getOldSkillInfos("stompAnswer");
            this.groundStompAnswerAtk = super.createOldMobSkill(inf5);
            this.groundStompAnswerAtk.addFrontRect(inf5.radius, cast(inf5.props.height, Float), inf5.props.x, inf5.props.y, null);
            this.groundStompAnswerAtk.dynOnChargeStart = () -> {
                var dir2: Int;
                var nemesisTarget2: Entity = this.nemesisTarget;
                if (nemesisTarget2 == null) {
                    dir2 = this.dir;
                } else {
                    var value18: Float = this.cx + this.xr;
                    dir2 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < value18 * 24.0 ? -1 : 1);
                }
                var dir19: Int = (dir2 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir19) {
                    this.onDirChange(dir19);
                }
                @:bypassAccessor this.dir = dir19;
                var stopOnLastFrame: AnimManager = this.spr.get_anim().play(inf5.chargeAnim, null, null).stopOnLastFrame();
                if (!stopOnLastFrame.destroyed && stopOnLastFrame.stack.length > 0) {
                    stopOnLastFrame.stack[stopOnLastFrame.stack.length - 1].speed = cast(inf5.chargeAnimSpd, Float);
                }
                var fxId: String = inf5.fxId;
                var dir10: Float = cast(inf5.chargeAnimSpd, Float) * this.groundStompAnswerAtk.getCastSpeed();
                this.playFx(fxId, dir10, this.groundStompAnswerAtk);
                Boot.ME.slowMo(inf5.charge, 0.5, null, null);
                this.groundStompAnswerAtk.playChargeSfx(null, null);
                return;
            };
            this.groundStompAnswerAtk.dynOnAttackAnim = function(): AnimManager {
                var play: AnimManager = this.spr.get_anim().play(inf5.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);
                }
                return play;
            };
            this.groundStompAnswerAtk.dynOnChargeComplete = function(): Void { this.groundStompAnswerAtk.playReleaseSfx(null, null); };
            this.groundStompAnswerAtk.dynOnTouchEntity = (inf) -> {
                var flag3: Bool;
                var list: LevelMap;
                var n6: Int;
                var n8: Int;
                var disableGrenadeSkill: LevelMap;
                var levelMap: LevelMap;
                var value18: Bool;
                var levelMap3: LevelMap;
                var n9: Int;
                var n10: Int;
                var dir19: SpotFlags;
                var n11: Int;
                var levelMap4: LevelMap;
                var toolCdInst: LevelMap;
                var levelMap5: LevelMap;
                var n12: Int;
                var dispellAOESkill: Int;
                var spotFlags: SpotFlags;
                var n13: Int;
                var points2: Bool;
                var n14: Int;
                var n15: Int;
                var n16: Int;
                var n17: Int;
                var flag4: Bool;
                var n18: Int;
                var n19: Int;
                var n20: Int;
                var n21: Int;
                var n7: Int;
                var value57: Int;
                var frames3: Int;
                var levelMap6: LevelMap;
                var wid2: Int;
                var wid3: Int;
                var levelMap7: LevelMap;
                var trackEntity2: Bool;
                var levelMap8: LevelMap;
                var n22: Int;
                var wid4: Int;
                var n23: Int;
                var flag2: Bool;
                var spotFlags2: SpotFlags;
                var n24: Int;
                var n25: Int;
                var n26: Int;
                var levelMap9: LevelMap;
                var wid5: Int;
                var flag6: Bool;
                var wid6: Int;
                var levelMap10: LevelMap;
                var flag7: Bool;
                var levelMap11: LevelMap;
                var n27: Int;
                var wid7: Int;
                var n28: Int;
                var flag8: Bool;
                var spotFlags3: SpotFlags;
                var n29: Int;
                var n30: Int;
                var n31: Int;
                var n32: Int;
                var n33: Int;
                var n34: Int;
                var fn: ((Int, Int) -> Bool);
                var n35: Int;
                var value20: Int;
                var n36: Int;
                var n37: Int;
                var flag9: Bool;
                var n38: Int;
                var n39: Int;
                var n40: Int;
                var n41: Int;
                var n42: Int;
                var n43: Int;
                var n44: Int;
                var n45: Int;
                var flag10: Bool;
                var n46: Int;
                var n47: Int;
                var n48: Int;
                var n49: Int;
                var propsBump: Float;
                var propsBump2: Float;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = inf.cx;
                    var tr0_eCy: Int = inf.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                var tr0_var361_2: Bool;
                if (tr0_var13) {
                    tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var tr0_var215: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var tr0_var322: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                if (!tr0_var361_2) {
                    return;
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf5.power, null);
                tool.atk.AttackUtils.hit(a, inf);
                if (a.hitResult != HitResult.Miss) {
                    var props: Rows.MobSkillRowProps = inf5.props;
                    if (props.bump != null) {
                        propsBump = cast(inf5.props.bump, Float);
                        if (propsBump > 0.0) {
                            inf.bump((inf==null?this.dir:((this.cx+this.xr)*24.0>(inf.cx+inf.xr)*24.0?-1:1))*cast(inf5.props.bump,Float),-0.1*cast(inf5.props.bump,Float),null);
                        }
                    }
                }
                return;
            };
        }
        var tpReactions:Array<String>=[GetText.inlineL113(Lang.t, "Stop that! || Queen fall tp reaction 1", null), GetText.inlineL113(Lang.t, "You'll pay for that! || Queen fall tp reaction 2", null), GetText.inlineL113(Lang.t, "That was not pleasant. || Queen fall tp reaction 3", null), GetText.inlineL113(Lang.t, "What a clever use of your environment, you should be proud. || Queen fall tp reaction 4", null)];
        var inf6: Rows.MobSkillRow = super.getOldSkillInfos("fallTp");
        this.maxFallBeforeTp = cast(inf6.props.max, Int);
        this.maxFallLeniency = cast(inf6.props.count, Int);
        this.fallTpSkill = super.createOldMobSkill(inf6);
        this.fallTpSkill.dynOnExecute = function(rtLiftedArg: Float): Void {
            this.move.stop();
            var cx2: Int = this.cx;
            var tpDir: Int = (this.middlePoint.cx < cx2 ? -1 : 1);
            var tpDist: Int = Std.int(cast(inf6.props.distance, Float));
            var immunityTime: Null<Float> = inf6.props.duration;
            var waitTime: Null<Float> = inf6.props.duration2;
            if (this._infos == null) {
                var get3: Rows.MobRow = Data.mob.byId.get(this.type);
                this._infos = get3;
            }
            var color: Null<Int> = this._infos.props.color;
            var tpPoint: tool.CPoint = this.lastStablePt;
            var hasColl: Bool;
            if (this.nemesisTarget != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var nemesisTargetCx: Int = this.nemesisTarget.cx;
                var dir11: Int = this.middlePoint.cy + 1;
                hasColl = levelMap2.hasColl(nemesisTargetCx, dir11);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                var middlePointCy: Int = this.middlePoint.cy;
                tpPoint.cx = this.nemesisTarget.cx + tpDist * tpDir;
                tpPoint.cy = middlePointCy;
            } else {
                var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
                var tpPointCx: Int = tpPoint.cx;
                var tpPointCy: Int = tpPoint.cy;
                if (levelMap12.hasColl(tpPointCx, tpPointCy)) {
                    var middlePointCy2: Int = this.middlePoint.cy;
                    tpPoint.cx = this.middlePoint.cx;
                    tpPoint.cy = middlePointCy2;
                }
            }
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(264241152);
            this.ignoreGround = null;
            this.cancelVelocities();
            this.setAffectS(28, cast(immunityTime, Float));
            this.disableRepellingForS(cast(immunityTime, Float), true);
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (tpPoint.cx + 0.5) * 24.0, (tpPoint.cy + 0.5) * 24.0 - 24.0, cast(color, Int));
            this.setPosCase(tpPoint.cx,tpPoint.cy,(tpDir==-1?0.25:0.75),cast 1);
            this.lookAt(this.nemesisTarget);
            this.colorBlink(cast(color, Int), 0.9, cast(immunityTime, Float) * 0.25);
            this._level.fx.petSpawn(this, cast(color, Int));
            this.fallTpSkill.playReleaseSfx(null, null);
            if (this.cd.fastCheck.exists(-1524629504)) {
                var random: Int = Std.random(tpReactions.length - 1 + 1);
                var line: String = tpReactions[random];
                this.say(line, 16715828, 0, 0);
            }
            this.delayer.addS(null, function() {
                if (Std.random(2) == 0) {
                    this.chainComboAttack(true);
                } else {
                    this.chainComboEnder();
                }
            }, cast(waitTime, Float));
        };
        if (!this.get_isInTutorialPhase()) {
            skillName = "destroyTurret";
            var inf7: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            this.destroyTurretAttack = super.createOldMobSkill(inf7);
            this.destroyTurretAttack.addFrontRect(inf7.radius, 20.0, null, null, null);
            this.destroyTurretAttack.canUse = function(): Bool {
                if (this.focusedActive != null) {
                    return !this.focusedActive.destroyed;
                }
                return false;
            };
            this.destroyTurretAttack.dynOnChargeStart = function(): AnimManager {
                this.startDelayedBreach();
                var focusedActive: en.Active = this.focusedActive;
                var dir13: Int;
                if (focusedActive == null) {
                    dir13 = this.dir;
                } else {
                    var value47: Float = this.cx + this.xr;
                    dir13 = ((focusedActive.cx + focusedActive.xr) * 24.0 < value47 * 24.0 ? -1 : 1);
                }
                var dir20: Bool;
                var dir20: Int = (dir13 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir20) {
                    this.onDirChange(dir20);
                }
                @:bypassAccessor this.dir = dir20;
                this.destroyTurretAttack.playChargeSfx(null, null);
                var fxId: String = inf7.fxId;
                var value19: Float = cast(inf7.chargeAnimSpd, Float) * this.destroyTurretAttack.getCastSpeed();
                this.playFx(fxId, value19, this.destroyTurretAttack);
                var play: AnimManager = this.spr.get_anim().play(inf7.chargeAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf7.chargeAnimSpd, Float);
                }
                return play.stopOnLastFrame();
            };
            this.destroyTurretAttack.dynOnCharging = (inf) -> {
                var frames4: Int;
                var frames4: Float;
                var get2: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                if (this.focusedActive != null) {
                    var focusedActive: en.Active = this.focusedActive;
                    if (!focusedActive.destroyed) {
                        this.fxChargeEntity(this.focusedActive, inf, inf7.charge);
                        var focusedActiveCd: tool.Cooldown = this.focusedActive.cd;
                        frames4 = Math.ffloor(this.focusedActive.cd.baseFps * 1000.0) / 1000.0;
                        get2 = focusedActiveCd.fastCheck.get(1872756736);
                        if (get2 != null && frames4 < get2.frames && false) {} else {
                            if (frames4 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    focusedActiveCd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    focusedActiveCd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = frames4;
                                } else {
                                    cdInst = new tool.Cooldown.ToolCdInst(1872756736, frames4);
                                    focusedActiveCd.fastCheck.set(1872756736, cdInst);
                                    focusedActiveCd.cdList.push(cdInst);
                                }
                            }
                        }
                    }
                }
                return;
            };
            this.destroyTurretAttack.dynOnExecute = function(_arg: Float): en.Active {
                this.destroyTurretAttack.playReleaseSfx(null, null);
                if (this.focusedActive != null && !this.focusedActive.destroyed) {
                    if (this.bossRushModifiers.enabled && this.bossRushModifiers.sliceOnEverySwordHit) {
                        var arg0FocusedActive2: en.Active = this.focusedActive;
                        var arg0FocusedActive: en.Active = this.focusedActive;
                        this.singleCutLineAttack((arg0FocusedActive2.cx + arg0FocusedActive2.xr) * 24.0, (arg0FocusedActive.cy + arg0FocusedActive.yr) * 24.0 - arg0FocusedActive.hei * 0.5, Math.PI / 2.0);
                    }
                    if (Std.is(this.focusedActive, en.active.EtheralDoorSocle)) {
                        (cast this.focusedActive : en.active.EtheralDoorSocle).door.kill();
                    }
                    this.focusedActive.kill();
                }
                this.focusedActive = null;
                return null;
            };
            this.destroyTurretAttack.dynOnAttackAnim = function(): AnimManager {
                var play: AnimManager = this.spr.get_anim().play(inf7.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf7.execAnimSpd, Float);
                }
                return play;
            };
            this.destroyTurretAttack.dynOnInterrupt = function(_arg: Float): en.Active {
                this.focusedActive = null;
                return null;
            };
        }
        if (!this.get_isInTutorialPhase()) {
            skillName = "killPet";
            var inf8: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            var startX: Array<Float> = ([] : Array<Float>);
            var startY: Array<Float> = ([] : Array<Float>);
            var targetX: Array<Float> = ([] : Array<Float>);
            var targetY: Array<Float> = ([] : Array<Float>);
            var hadGravity:Bool=false;
            this.killPetSkill = super.createOldMobSkill(inf8);
            this.killPetSkill.canUse = function(): Bool {
                if (this.focusedPet != null && !this.focusedPet.destroyed) {
                    var arg0FocusedPet: Entity = this.focusedPet;
                    if (arg0FocusedPet.life > 0) {
                        return !arg0FocusedPet.destroyed;
                    }
                    return false;
                }
                return false;
            };
            this.killPetSkill.dynOnChargeStart = function(): Float {
                var dir7: AnimInstance;
                var value10: Float;
                var value9: AnimInstance;
                var value48: Float;
                var chargeMaxF2_2: Int;
                this.startDelayedBreach();
                if (inf8.chargeAnim != null) {
                    var play: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf8.chargeAnim), null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length-1].speed=(inf8.chargeAnimSpd!=null?cast(inf8.chargeAnimSpd,Float):1.0);
                    }
                    play.play(inf8.chargeAnim, 99999, true);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length-1].speed=(inf8.chargeAnimSpd!=null?cast(inf8.chargeAnimSpd,Float):1.0);
                    }
                }
                this.killPetSkill.playChargeSfx(null, null);
                this.startHandSmokeS(inf8.charge + inf8.lockAiAfter * 0.5);
                this.focusedPet.spr.get_anim().suspendForF(99999.0);
                hadGravity=this.focusedPet.hasGravity;
                this.focusedPet.hasGravity = false;
                var focusedPet4: Entity = this.focusedPet;
                var dir16: Array<Float> = startX;
                dir16[0] = (focusedPet4.cx + focusedPet4.xr) * 24.0;
                var focusedPet2: Entity = this.focusedPet;
                var startY2: Array<Float> = startY;
                startY2[0] = (focusedPet2.cy + focusedPet2.yr) * 24.0;
                var focusedPet3: Entity = this.focusedPet;
                if (focusedPet3 == null) {
                    chargeMaxF2_2 = this.dir;
                } else {
                    chargeMaxF2_2=((this.cx+this.xr)*24.0>(focusedPet3.cx+focusedPet3.xr)*24.0?-1:1);
                }
                var dir21: Int;
                var dir21: Int = (chargeMaxF2_2 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir21) {
                    this.onDirChange(dir21);
                }
                @:bypassAccessor this.dir = dir21;
                if (Std.is(this.focusedPet, en.Pet)) {
                    (cast this.focusedPet : en.Pet).lockAiS(99999.0);
                    (cast this.focusedPet : en.Pet).interruptSkills();
                } else {
                    if (Std.is(this.focusedPet, en.pet.PetMob)) {
                        (cast this.focusedPet : en.pet.PetMob).lockAiS(99999.0);
                        (cast this.focusedPet : en.pet.PetMob).interruptSkills();
                    }
                }
                var targetX2: Array<Float> = targetX;
                targetX2[0] = (this.cx + this.xr) * 24.0 + this.dir * cast(inf8.props.x, Float) * 24.0;
                return targetY[0]=(this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(inf8.props.y, Float) * 24.0;
            };
            this.killPetSkill.dynOnCharging = (inf) -> {
                var focusedPet3: Entity;
                var repelBulletSkill4: Bool;
                var value16: Bool;
                var cdInst: tool.Cooldown.ToolCdInst;
                var chargeMaxF2_3: Float;
                var value44: Bool;
                var value: Bool;
                var cdInst2: tool.Cooldown.ToolCdInst;
                var lifeS: Float;
                var p: HParticle;
                var pT: h2d.Tile;
                var width: Int;
                var height: Int;
                var n50: Int;
                var n50: Float;
                var n51: Int;
                var n51: Float;
                var flag11: Bool;
                var flag11: Float;
                var x: Float;
                var flag12: Bool;
                var flag12: Float;
                if (this.focusedPet != null) {
                    var focusedPet2: Entity = this.focusedPet;
                    if (!focusedPet2.destroyed) {
                        focusedPet3 = this.focusedPet;
                        repelBulletSkill4 = !(focusedPet3.life > 0 && !focusedPet3.destroyed);
                    } else {
                        repelBulletSkill4 = true;
                    }
                } else {
                    repelBulletSkill4 = true;
                }
                if (repelBulletSkill4) {
                    this.killPetSkill.interrupt();
                    return;
                }
                var focusedPet4: Entity = this.focusedPet;
                var dir22: Int;
                if (focusedPet4 == null) {
                    dir22 = this.dir;
                } else {
                    var value13: Float = this.cx + this.xr;
                    dir22 = ((focusedPet4.cx + focusedPet4.xr) * 24.0 < value13 * 24.0 ? -1 : 1);
                }
                var dir23: Int = (dir22 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir23) {
                    this.onDirChange(dir23);
                }
                @:bypassAccessor this.dir = dir23;
                var focusedPetCd: tool.Cooldown = this.focusedPet.cd;
                var propsTick: Float = cast(inf8.props.tick, Float);
                var value49: Float = (propsTick + (0.1 - propsTick) * inf) * this.focusedPet.cd.baseFps;
                if (focusedPetCd.fastCheck.exists(-1522532352)) {
                    value16 = true;
                } else {
                    focusedPetCd._setF(-1522532352, value49, false);
                    value16 = false;
                }
                if (!value16) {
                    this.focusedPet.colorBlink(16742144, null, null);
                }
                var killPetSkill2: tool.skill.OldMobSkill = this.killPetSkill;
                if (killPetSkill2.attackAnimDone) {
                    this.fxChargeHand(inf, inf8.charge);
                    if (this.focusedPet != null) {
                        this.fxChargeEntity(this.focusedPet, inf, inf8.charge);
                    }
                } else {
                    var killPetSkill3: tool.skill.OldMobSkill = this.killPetSkill;
                    var value50: Float = killPetSkill3.chargeMaxF - killPetSkill3.chargeF;
                    var chargeMaxF2: Float = killPetSkill3.chargeMaxF;
                    if (value50 < 0.0) {
                        chargeMaxF2_3 = 0.0;
                    } else {
                        if (chargeMaxF2 < value50) {
                            chargeMaxF2_3 = chargeMaxF2;
                        } else {
                            chargeMaxF2_3 = value50;
                        }
                    }
                    var n5: Float = chargeMaxF2_3 / ((this.killPetSkill.chargeMaxF - this.killPetSkill.hitFrame) * this.killPetSkill.chargeMul);
                    var recalRatio: Float = (n5 < 0.0 ? 0.0 : (n5 > 1.0 ? 1.0 : n5));
                    var recalEased: Float = this.interpolate(recalRatio, TType.TEase);
                    var newPosX: Float = startX[0] + (targetX[0] - startX[0]) * recalEased;
                    var newPosY: Float = startY[0] + (targetY[0] - startY[0]) * recalEased;
                    var newCx: Int = Std.int(newPosX / 24.0);
                    var newCy: Int = Std.int(newPosY / 24.0);
                    var map2: LevelMap = this._level.map;
                    if (newCx >= 0 && newCx < map2.wid && newCy >= 0 && newCy < map2.hei) {
                        value44 = map2.collisions[newCx + newCy * map2.wid] & 1 != 0;
                    } else {
                        value44 = true;
                    }
                    if (!value44) {
                        this.focusedPet.cx = newCx;
                        this.focusedPet.cy = newCy;
                        this.focusedPet.xr = (newPosX - this.focusedPet.cx * 24) / 24.0;
                        this.focusedPet.yr = (newPosY - this.focusedPet.cy * 24) / 24.0;
                    }
                }
                var focusedPetCd2: tool.Cooldown = this.focusedPet.cd;
                var value51: Float = 0.04 * this.focusedPet.cd.baseFps;
                if (focusedPetCd2.fastCheck.exists(-1528823808)) {
                    value = true;
                } else {
                    focusedPetCd2._setF(-1528823808, value51, false);
                    value = false;
                }
                if (!value) {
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
                    var rpPower2 = Math.pow;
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
                    var fx2: Fx = this._level.fx;
                    var fxTile: tool.FxTileCache = Assets.fxTile;
                    var trackEntity3: ((HParticle) -> Void) = this._level.fx._trackEntity;
                    var focusedPet5: Entity = this.focusedPet;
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
                    var followFunction: ((HParticle) -> Void) = trackEntity3;
                    var tracked: Entity = focusedPet5;
                    var sizeScale: Float = 2.0;
                    var colorHot: Int = 11158783;
                    var colorCold: Int = 8913117;
                    var GRID1: Int = 24;
                    PI = 3.1416;
                    var n: Int = 2;
                    var i: Int = 0;
                    while (i < n) {
                        i++;
                        lifeS = 0.15;
                        p = fx.allocBgNormal(fx.getTile("fxBlurrySmoke"), (tracked.cx + tracked.xr) * 24.0 + rnd(0.0, 5.0, true) * sizeScale, (tracked.cy + tracked.yr) * 24.0 - tracked.hei * 0.5 + rnd(0.0, 5.0, true) * sizeScale, (null : { var __alloc: Int; }));
                        pT = p.t;
                        width = pT.width;
                        pT.dx = -Std.int(0.5 * pT.width);
                        height = pT.height;
                        pT.dy = -Std.int(0.5 * pT.height);
                        p.animXr = 0.5;
                        p.animYr = 0.5;
                        n50 = 16777215 >>> 16;
                        n51 = ((0 >>> 16) - n50) * 1.0;
                        flag11 = n50 + n51;
                        p.r = Std.int((n50 + n51 > 0.0 ? flag11 + 0.5 : (flag11 < 0.0 ? flag11 - 0.5 : 0.0))) / 255.0;
                        x = 16777215 >>> 8 & 255;
                        flag12 = x + ((0 >>> 8 & 255) - x) * 1.0;
                        p.g = Std.int((flag12 > 0.0 ? flag12 + 0.5 : (flag12 < 0.0 ? flag12 - 0.5 : 0.0))) / 255.0;
                        var value52: Float = 16777215 & 255;
                        var value53: Float = ((0 & 255) - value52) * 1.0;
                        var value54: Float = value52 + value53;
                        p.b = Std.int((value52 + value53 > 0.0 ? value54 + 0.5 : (value54 < 0.0 ? value54 - 0.5 : 0.0))) / 255.0;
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
                return;
            };
            this.killPetSkill.dynOnAttackAnim = function(): AnimManager {
                var play: AnimManager = this.spr.get_anim().play(inf8.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf8.execAnimSpd, Float);
                }
                return play;
            };
            this.killPetSkill.dynOnExecute = (inf) -> {
                var focusedPet7: Entity;
                var flag5: Bool;
                var flag5: Bool;
                var pet: en.Pet;
                var item: tool.InventItem;
                var focusedPet2: Entity;
                var focusedPet3: Entity;
                var focusedPet4: Entity;
                var focusedPet5: Entity;
                if (this.focusedPet != null) {
                    var focusedPet6: Entity = this.focusedPet;
                    if (!focusedPet6.destroyed) {
                        focusedPet7 = this.focusedPet;
                        flag5 = !(focusedPet7.life > 0 && !focusedPet7.destroyed);
                    } else {
                        flag5 = true;
                    }
                } else {
                    flag5 = true;
                }
                if (flag5) {
                    return;
                }
                if (this.focusedPet != null) {
                    var focusedPet8: Entity = this.focusedPet;
                    if (!focusedPet8.destroyed) {
                        if (Std.is(this.focusedPet, en.Pet)) {
                            pet = (cast this.focusedPet : en.Pet);
                            pet.depop();
                            item = this._level.game.hero.inventory.getByPermanentId(pet.item.permanentId);
                            this._level.game.hero.startCooldownForItem(item, inf8.props.duration);
                        }
                        if (Std.is(this.focusedPet, en.pet.PetMob)) {
                            var pet1: en.pet.PetMob = (cast this.focusedPet : en.pet.PetMob);
                            pet1.depop();
                            item = this._level.game.hero.inventory.getByPermanentId(pet1.item.permanentId);
                            this._level.game.hero.startCooldownForItem(item, inf8.props.duration);
                        }
                        var focusedPet9: Entity = this.focusedPet;
                        focusedPet2 = this.focusedPet;
                        focusedPet3 = this.focusedPet;
                        focusedPet4 = this.focusedPet;
                        this._level.fx.trueLightningBolt((focusedPet9.cx + focusedPet9.xr) * 24.0, (focusedPet2.cy + focusedPet2.yr) * 24.0 - focusedPet2.hei * 0.5 - 240.0, (focusedPet3.cx + focusedPet3.xr) * 24.0, (focusedPet4.cy + focusedPet4.yr) * 24.0 - focusedPet4.hei * 0.5, 15);
                        this._level.fx.petSpawn(this.focusedPet, 8947967);
                        var focusedPet10: Entity = this.focusedPet;
                        focusedPet5 = this.focusedPet;
                        this._level.fx.radiusExplosion((focusedPet10.cx + focusedPet10.xr) * 24.0, (focusedPet5.cy + focusedPet5.yr) * 24.0 - focusedPet5.hei * 0.5, 30.0, 11184895);
                        this._level.viewport.bumpAng(Math.PI * 0.5, 1.0);
                    }
                }
                this.killPetSkill.playReleaseSfx(null, null);
                this.focusedPet = null;
                return;
            };
            this.killPetSkill.dynOnInterrupt = (inf) -> {
                var focusedPet4: Entity;
                var value12: Bool;
                var touchAttack: Bool;
                var touchAttack: Int;
                var value: Float;
                var dir4: Int;
                var value48: Float;
                if (this.focusedPet != null && !this.focusedPet.destroyed) {
                    focusedPet4 = this.focusedPet;
                    value12 = !(focusedPet4.life > 0 && !focusedPet4.destroyed);
                } else {
                    value12 = true;
                }
                if (value12) {
                    return;
                }
                var value47: Bool = hadGravity;
                if (value47) {
                    this.focusedPet.hasGravity = true;
                    var focusedPet5: Entity = this.focusedPet;
                    this.focusedPet.bump(-(this==null?focusedPet5.dir:((focusedPet5.cx+focusedPet5.xr)*24.0>(this.cx+this.xr)*24.0?-1:1))*cast(inf8.props.bump,Float),-cast(inf8.props.bump,Float),null);
                } else {
                    var focusedPet6: Entity = this.focusedPet;
                    this.focusedPet.bump(-(this==null?focusedPet6.dir:((focusedPet6.cx+focusedPet6.xr)*24.0>(this.cx+this.xr)*24.0?-1:1))*cast(inf8.props.bump,Float),0.0,null);
                }
                this.focusedPet._level.fx.wormGrenadeParry(this.focusedPet);
                this.focusedPet.colorBlink(16733610, null, null);
                this.focusedPet.spr.get_anim().unsuspend();
                if (Std.is(this.focusedPet, en.Pet)) {
                    (cast this.focusedPet : en.Pet).unlockAi();
                    (cast this.focusedPet : en.Pet).lockAiS(cast(inf8.props.lock, Float));
                    (cast this.focusedPet : en.Pet).playIdleAnim();
                } else {
                    if (Std.is(this.focusedPet, en.pet.PetMob)) {
                        (cast this.focusedPet : en.pet.PetMob).unlockAi();
                        (cast this.focusedPet : en.pet.PetMob).lockAiS(cast(inf8.props.lock, Float));
                        (cast this.focusedPet : en.pet.PetMob).playIdleAnim();
                    }
                }
                this.stopHandSmoke();
                return;
            };
        }
        if (!this.get_isInTutorialPhase()) {
            skillName = "dispelAOE";
            var inf9: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
            var attackAnimDone:Bool=false;
            this.dispellAOESkill = super.createOldMobSkill(inf9);
            this.dispellAOESkill.addSurroundingCircle(inf9.radius);
            this.dispellAOESkill.dynOnChargeStart = function(): Void {
                var nemesisTarget2: Entity = this.nemesisTarget;
                var dir2: Int;
                if (nemesisTarget2 == null) {
                    dir2 = this.dir;
                } else {
                    dir2=(this.cx+this.xr)*24.0>(nemesisTarget2.cx+nemesisTarget2.xr)*24.0?-1:1;
                }
                var dir24: Int = (dir2 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir24) {
                    this.onDirChange(dir24);
                }
                @:bypassAccessor this.dir = dir24;
                var play: AnimManager = this.spr.get_anim().play(inf9.chargeAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf9.chargeAnimSpd, Float);
                }
                play.stopOnLastFrame();
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var n6: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var value3:Float = nemesisTarget4.cx + nemesisTarget4.xr - (this.cx + this.xr);
                    n6 = (value3 < 0.0 ? -value3 : value3) > cast(sfxMaxDistanceCX, Float);
                } else {
                    n6 = false;
                }
                if (n6) {
                    var nemesisTarget5: Entity = this.nemesisTarget;
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var event:Event=this._level.lAudio.playEventAt(this.dispellAOESkill.sfxCharge, (nemesisTarget5.cx+nemesisTarget5.xr)*24.0+cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget3.dir : ((nemesisTarget3.cx+nemesisTarget3.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)),(this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                    event.holdWhile(function(): Bool {
                        var life: Int = this.life;
                        if (life > 0 && !this.destroyed) {
                            return this.dispellAOESkill.chargeF > 0.0;
                        }
                        return false;
                    }, false, 0.1, null);
                } else {
                    this.dispellAOESkill.playChargeSfx(null, null);
                }
                if (inf9.fxId != null) {
                    var fxId: String = inf9.fxId;
                    var value55: Float = cast(inf9.chargeAnimSpd, Float) * this.dispellAOESkill.getCastSpeed();
                    this.playFx(fxId, value55, this.dispellAOESkill);
                }
                attackAnimDone=false;
                this.startHandSmokeS(inf9.charge + inf9.lockAiAfter * 0.5);
            };
            this.dispellAOESkill.dynOnCharging = (inf) -> {
                var value3: Bool = attackAnimDone;
                if (!value3) {
                    this.fxChargeHand(inf, inf9.charge);
                }
                return;
            };
            this.dispellAOESkill.dynOnAttackAnim = function(): AnimManager {
                attackAnimDone=true;
                var anim: AnimManager = this.spr.get_anim();
                var playDuration: Float = 60.0 * inf9.lockAiAfter;
                if (playDuration > 0.0) {
                    anim.play(inf9.execAnim, null, null).loop(null);
                    if (!anim.destroyed && anim.stack.length > 0) {
                        anim.stack[anim.stack.length - 1].playDuration = playDuration;
                    }
                }
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = cast(inf9.execAnimSpd, Float);
                }
                return anim;
            };
            var clearAoeOnCx: ((Int) -> Bool) = function(cx: Int): Bool {
                var dir12: pr.Level;
                var clearedOne: Bool = false;
                for(y in this.cy-20...this.cy+2){
                    var level=this._level;var map=level.map;
                    var effect: tool.LevelAreaAffect;
                    if (cx >= 0 && cx < map.wid && y >= 0 && y < map.hei) {
                        effect = level.fastAoeAccess[cx + y * level.map.wid];
                    } else {
                        effect = null;
                    }
                    if (effect != null) {
                        clearedOne = true;
                        effect.setDurationS(0.0);
                        this._level.fx.dispellAoeSparks(effect);
                    }
                }
                return clearedOne;
            };
            this.dispellAOESkill.dynOnExecute = function(value56: Float): (Void -> tool.atk.AttackData) {
                if (this._infos == null) {
                    var get4: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get4;
                }
                var sfxMaxDistanceCX: Null<Float> = this._infos.props.sfxMaxDistance;
                var value10: Bool;
                if (this.nemesisTarget != null) {
                    var nemesisTarget3: Entity = this.nemesisTarget;
                    var value31: Float = nemesisTarget3.cx + nemesisTarget3.xr - (this.cx + this.xr);
                    value10 = (value31 < 0.0 ? -value31 : value31) > cast(sfxMaxDistanceCX, Float);
                } else {
                    value10 = false;
                }
                var levelMap: Float;
                if (value10) {
                    var nemesisTarget4: Entity = this.nemesisTarget;
                    var nemesisTarget2: Entity = this.nemesisTarget;
                    this._level.lAudio.playEventAt(this.dispellAOESkill.sfxRelease, (nemesisTarget4.cx+nemesisTarget4.xr)*24.0+cast(sfxMaxDistanceCX,Float)*(this==null ? nemesisTarget2.dir : ((nemesisTarget2.cx+nemesisTarget2.xr)*24.0>(this.cx+this.xr)*24.0?-1:1)),(this.cy+this.yr)*24.0-this.hei*0.5,null,null,null);
                } else {
                    this.dispellAOESkill.playReleaseSfx(null, null);
                }
                this.removeAllAffects(89);
                this.removeAllAffects(90);
                this.removeAllAffects(88);
                this.removeAllAffects(91);
                this.removeAllAffects(94);
                var dist: Int = Std.int(cast(inf9.props.distance, Float));
                var fireWall:en.FireWall=new en.FireWall(this,"dispelAOE",this.cx+this.dir*dist,this.cy,20,inf9.radius,this.dir*cast(inf9.props.speed,Float));
                fireWall.init();
                var fw: en.FireWall = fireWall;
                for(i in -2...dist+1) clearAoeOnCx(this.cx+this.dir*i);
                fw.destroyOnBlock = false;
                fw.destroyOnTouch = false;
                fw.playFx = () -> {
                    var get3: Rows.MobRow;
                    if (!fw.cd._hasSetF(-1589641216, 0.1 * fw.cd.baseFps, false)) {
                        var fx2: Fx = fw._level.fx;
                        var value57: Float = inf9.radius * 24.0 * 0.5;
                        var hei: Float = fw.hei;
                        if (this._infos == null) {
                            get3 = Data.mob.byId.get(this.type);
                            this._infos = get3;
                        }
                        fx2.fireWall(fw, value57, hei, this._infos.props.color, 5.0);
                    }
                    return;
                };
                fw.onFixedUpdate = () -> {
                    var up: Int = Std.int(fw.cy - fw.hei);
                    var clearedOne: Bool = clearAoeOnCx(fw.cx);
                    if (clearedOne) {
                        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_throw.wav", hxd.res.Sound); }) : hxd.res.Sound), fw.cx, this.cy - 2, null, null, null);
                    }
                    return;
                };
                var touchAttack: (Void -> tool.atk.AttackData) = function(): tool.atk.AttackData {
                    var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf9.power, null);
                    ad.addTag(14);
                    ad.addTag(7);
                    return ad;
                };
                fw.createTouchAttack = touchAttack;
                return touchAttack;
            };
            this.dispellAOESkill.dynOnInterrupt = function(r): Void { this.stopHandSmoke(); };
            this.antiShieldAttacks.push(this.dispellAOESkill);
            this.antiShieldAttacksDeck.push(this.dispellAOESkill);
        }
        this.antiShieldAttacksDeck.shuffle();
    }

    public function cutGrenade(gr: en.Grenade): Void {
        var spriteName: String = gr.spr.groupName;
        var assetsFx: SpriteLib = Assets.fx;
        var str: String = spriteName + "_right";
        var currentGroup: LibGroup = (str == null ? assetsFx.currentGroup : assetsFx.groups.get(str));
        var frame: FrameData = (currentGroup == null ? null : currentGroup.frames[0]);
        var flag: Bool;
        if (frame != null) {
            var assetsFx2: SpriteLib = Assets.fx;
            var str2: String = spriteName + "_left";
            var currentGroup2: LibGroup = (str2 == null ? assetsFx2.currentGroup : assetsFx2.groups.get(str2));
            frame = (currentGroup2 == null ? null : currentGroup2.frames[0]);
            flag = frame == null;
        } else {
            flag = true;
        }
        if (flag) {
            spriteName = "infantryGrenade";
        }
        var leftTileName: String = spriteName + "_left";
        var rightTileName: String = spriteName + "_right";
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var pow = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx: Fx = this._level.fx;
        var centerX: Float = (gr.cx + gr.xr) * 24.0;
        var centerY: Float = (gr.cy + gr.yr) * 24.0 - gr.hei * 0.5;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var leftTile = fx.getTile(leftTileName, 0.5, 0.5);
        var p: HParticle = fx.allocTopNormal(leftTile, centerX, centerY);
        p.dx = -rnd(5.0, 10.0);
        p.dy = -rnd(8.0, 12.0);
        p.scaleX = p.scaleY = 1.0;
        p.dr = rnd(0.0, 0.1, true);
        p.frictX = p.frictY = rnd(0.88, 0.95);
        p.gy = rnd(1.55, 1.65);
        p.setFadeS(1.0, 0.0, 1.75);
        p.set_lifeS(2.0);
        p.onUpdate = fx._physics;
        var rightTile = fx.getTile(rightTileName, 0.5, 0.5);
        p = fx.allocTopNormal(rightTile, centerX, centerY);
        p.dx = rnd(5.0, 10.0);
        p.dy = -rnd(8.0, 12.0);
        p.scaleX = p.scaleY = 1.0;
        p.dr = rnd(0.0, 0.1, true);
        p.frictX = p.frictY = rnd(0.88, 0.95);
        p.gy = rnd(1.55, 1.65);
        p.setFadeS(1.0, 0.0, 1.75);
        p.set_lifeS(2.0);
        p.onUpdate = fx._physics;
    }

    public function meleeCutLineAttack(skillName: String): Void {
        var cutX: Float = (this.cx + this.xr) * 24.0;
        var cutY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var angle: Float = 0.0;
        switch (skillName) {
            case "ccQuickFull", "ccStrongComboB":
                cutX = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
                cutY = this.get_headY() + 48.0;
                angle = Math.PI / 4.0;
            case "ccQuickHigh", "parryCounterAtk":
                cutY = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 9.600000000000001;
            case "ccQuickLow":
                cutX = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
                cutY = (this.cy + this.yr) * 24.0;
                angle = Math.PI / 12.0;
            default:
                return;
        }
        if (this.dir == -1) {
            angle = Math.PI - angle;
        }
        this.singleCutLineAttack(cutX, cutY, angle);
    }

    public function initMeleeAtk(skillName: String, comboEnder: Bool, attackTags: Array<Int>, fxOnStart: Bool = false, followUp: String): tool.skill.OldMobSkill {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos(skillName);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        if (inf.props.height != null) {
            atk.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.x, inf.props.y, null);
        } else {
            atk.addFrontCircle(inf.radius, false, inf.props.x);
        }
        atk.dynNeedFacing = () -> false;
        var fxStartFrame: Null<Int>;
        if (fxOnStart) {
            var value: Float = 60.0 * inf.charge;
            var n: Int;
            if (value > 0.0) {
                var n2: Int = Std.int(value + 0.5);
                n = (n2 < value ? n2 + 1 : n2);
            } else {
                if (value < 0.0) {
                    var n3: Int = Std.int(value - 0.5);
                    n = (n3 < value ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            fxStartFrame = -n;
        } else {
            fxStartFrame = 0;
        }
        atk.fxStartFrame = fxStartFrame;
        atk.dynOnChargeStart = () -> {
        var dir3: Int;
        var value: Float;
        var play2: AnimManager;
        if (!comboEnder) {
            var this2: en.mob.boss.Queen = this;
            this2.nbQuickStrike--;
            this.initialAttackDone = true;
        }
        if (this.nemesisTarget != null) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            if (nemesisTarget2 == null) {
                dir3 = this.dir;
            } else {
                value = this.cx + this.xr;
                dir3 = ((nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 < value * 24.0 ? -1 : 1);
            }
            var dir4: Int = (dir3 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
        }
        if (inf.chargeAnim != null) {
            if (comboEnder) {
                play2 = this.spr.get_anim().play(inf.chargeAnim, null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
                play2.stopOnLastFrame();
            } else {
                var play3: AnimManager = this.spr.get_anim().play(this.idleToAnim(inf.chargeAnim), null, null);
                if (!play3.destroyed && play3.stack.length > 0) {
                    play3.stack[play3.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
                }
                play3.play(inf.chargeAnim, 1, true);
                if (!play3.destroyed && play3.stack.length > 0) {
                    play3.stack[play3.stack.length - 1].speed = 0.75;
                }
                play3.stopOnLastFrame();
            }
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnFxFrame = () -> {
        if (inf.fxId != null) {
            var fxId: String = inf.fxId;
            var chargeAnimSpd: Null<Float>;
            if (fxOnStart) {
                chargeAnimSpd = inf.chargeAnimSpd;
            } else {
                chargeAnimSpd = inf.execAnimSpd;
            }
            var value2: Float = cast(chargeAnimSpd, Float) * atk.getCastSpeed();
            this.playFx(fxId, value2, atk);
        }
        return;
    };
        atk.dynOnAttackAnim = () -> {
        if (inf.execAnim != null) {
            var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            var toIdleAnim: String = this.animToIdle(inf.execAnim);
            var sprLib: SpriteLib = this.spr.lib;
            var currentGroup: LibGroup;
            if (toIdleAnim == null) {
                currentGroup = sprLib.currentGroup;
            } else {
                currentGroup = sprLib.groups.get(toIdleAnim);
            }
            if (currentGroup != null) {
                this.spr.get_anim().play(toIdleAnim, 1, true);
            }
        }
        return;
    };
        atk.dynOnChargeComplete = () -> {
        atk.playReleaseSfx(null, null);
        if (followUp != null) {
            var oldSkill: OldSkill = this.getOldSkill(followUp);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + followUp;
            }
            var followUpAtk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (followUpAtk != null) {
                this.queueAttack(followUpAtk, false, null);
            } else {
                this.chainComboAttack(true);
            }
        } else {
            this.chainComboAttack(true);
        }
        return;
    };
        atk.dynOnExecute = function(value3: Float): Void {
            if (this.nemesisTarget == null && atk.getTouchingAreaFor(this.nemesisTarget) == null) {
                this.attackDealtMemory.miss++;
                var nemesisTarget3: Entity = this.nemesisTarget;
                var dir: Int = this.dir;
                var dir5 = nemesisTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1);
                if (dir != dir5) {
                    this.attackDealtMemory.rolledAcross++;
                }
                var nemesisTarget2: Entity = this.nemesisTarget;
                var value4: Float;
                if (nemesisTarget2 == null) {
                    value4 = 99999.0;
                } else {
                    var value5: Float;
                    if (nemesisTarget2 == null) {
                        value5 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value6: Float = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                        var value7: Float = this.cy + this.yr - rpHalf * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - rpHalf * nemesisTarget2.hei);
                        value5 = value6 * value6 + value7 * value7;
                    }
                    value4 = Math.sqrt(value5);
                }
                if (this._infos == null) {
                    var get2: Rows.MobRow;
                    get2 = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var propsNear: Float = cast(this._infos.props.near, Float);
                if (value4 >= propsNear) {
                    this.attackDealtMemory.gotAway++;
                }
            }
            var bossRushModifiers2: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = this.bossRushModifiers;
            if (bossRushModifiers2.enabled) {
                var bossRushModifiers3: { var enabled: Bool; var invincibilityOnSlicePhase: Bool; var sliceDamageMul: Float; var sliceOnEverySwordHit: Bool; var slicePhaseCdMul: Float; } = this.bossRushModifiers;
                if (bossRushModifiers3.sliceOnEverySwordHit) {
                    this.meleeCutLineAttack(skillName);
                }
            }
        };
        atk.dynOnTouchEntity = function(value3: Entity): Void {
                    var flag: Bool;
            var tr0_var361_2: Bool;
            var tr0_var9: level.LevelMap;
            var tr0_var129: level.LevelMap;
            var tr0_var16: level.LevelMap;
            var tr0_var215: level.LevelMap;
            var tr0_var41: level.LevelTypes.SpotFlags;
            var tr0_var231: level.LevelMap;
            var tr0_var35: level.LevelMap;
            var tr0_var322: level.LevelMap;
            var tr0_var332: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var tr0_var364: level.LevelMap;
            var tr0_var397: level.LevelMap;
            var tr0_var451: level.LevelMap;
            var tr0_var461: level.LevelTypes.SpotFlags;
            var tr0_var480: level.LevelMap;
            var tr0_var516: level.LevelMap;
            var tr0_var573: level.LevelMap;
            var tr0_var584: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;
            var tr0_rtFlag0:Bool = false;
            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var tr0_var13: Bool;
            if (Std.is(value3, en.inter.Door) || Std.is(value3, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = value3.cx;
                var tr0_eCy: Int = value3.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                tr0_var361_2 = this.sightCheckCase(value3.cx - 1, value3.cy, (null : Null<Int>)) || this.sightCheckCase(value3.cx + 1, value3.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((value3.cx + value3.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((value3.cy + value3.yr) * 24.0 - value3.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    if (tr0_rtOwner0._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = tr0_rtOwner0._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = tr0_rtOwner0._level.map;
                            }
                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                        var tr0_rtIndex = tr0_var106 - 1;
                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                    } else {
                                        tr0_var37 = true;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = false;
                        }
                    } else {
                        tr0_var37 = true;
                    }
                    var tr0_var40: Bool;
                    if (!tr0_var37) {
                        if (tr0_rtOwner0._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if (tr0_rtOwner0._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                            var tr0_rtIndex = tr0_var126 - 1;
                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                        } else {
                                            tr0_var44 = true;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = false;
                            }
                        } else {
                            tr0_var44 = true;
                        }
                        var tr0_var45: Bool;
                        if (!tr0_var44) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                            }
                        } else {
                            tr0_var45 = true;
                        }
                        tr0_var341 = !tr0_var45;
                    } else {
                        tr0_var341 = true;
                    }
                    if (tr0_var341) {
                        tr0_var361_2 = false;
                    } else {
                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                        if (tr0_var350) {
                            tr0_var127 = tr0_var106;
                            tr0_var29 = tr0_var95;
                            tr0_var30 = tr0_var126;
                            tr0_var31 = tr0_var115;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                        var tr0_var356: Int = Math.floor(tr0_var356T);
                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var364 = null;
                                } else {
                                    tr0_var364 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var397 = null;
                                        } else {
                                            tr0_var397 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                } else {
                                                    tr0_var58 = true;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = false;
                                    }
                                } else {
                                    tr0_var58 = true;
                                }
                                var tr0_var60: Bool;
                                if (!tr0_var58) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var451 = null;
                                    } else {
                                        tr0_var451 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var471;
                                if (tr0_var471 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        } else {
                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var480 = null;
                                } else {
                                    tr0_var480 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var516 = null;
                                        } else {
                                            tr0_var516 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                } else {
                                                    tr0_var571 = true;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = false;
                                    }
                                } else {
                                    tr0_var571 = true;
                                }
                                var tr0_var581: Bool;
                                if (!tr0_var571) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var573 = null;
                                    } else {
                                        tr0_var573 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var594;
                                if (tr0_var594 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        tr0_var361_2 = false;
                    } else {
                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                        if (tr0_var611) {
                            tr0_var598 = tr0_var106;
                            tr0_var599 = tr0_var95;
                            tr0_var600 = tr0_var126;
                            tr0_var601 = tr0_var115;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                        var tr0_var619: Int = Math.floor(tr0_var619T);
                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var633;
                                if (tr0_var633 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        } else {
                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var643;
                                if (tr0_var643 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var626;
                    }
                }
            }
            if (!tr0_var361_2) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            for (tag in attackTags) {
                a.addTag(tag);
            }
            tool.atk.AttackUtils.hit(a, value3);
            if (a.hitResult != HitResult.Miss) {
                var props: Rows.MobSkillRowProps = inf.props;
                if (props.bump != null) {
                    var propsBump: Float = cast(inf.props.bump, Float);
                    if (propsBump > 0.0) {
        value3.bump((value3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (value3.cx + value3.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), -0.1 * cast(inf.props.bump, Float), null);
                    }
                }
            }
            if (a.isSuccess()) {
                this.attackDealtMemory.hit++;
                if (a.hitResult == HitResult.Partial) {
                    this.attackDealtMemory.parried++;
                }
            } else {
                if (a.hitResult == HitResult.Miss) {
                    this.attackDealtMemory.dodged++;
                    if (value3.affects[3].length > 0) {
                        var infDx: Float = value3.dx;
                        var n4: Int = (infDx > 0.0 ? 1 : (infDx < 0.0 ? -1 : 0));
                        var dir6 = this == null ? value3.dir : ((value3.cx + value3.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                        var flag2: Bool;
                        if (n4 == dir6) {
                            var value8: Float;
                            if (value3 == null) {
                                value8 = 99999.0;
                            } else {
                                var value9: Float;
                                if (value3 == null) {
                                    value9 = 99999.0;
                                } else {
                                    var rpHalf2 = 0.020833333333333332;
                                    var value10: Float = this.cx + this.xr - (value3.cx + value3.xr);
                                    var value11: Float = this.cy + this.yr - rpHalf2 * this.hei - (value3.cy + value3.yr - rpHalf2 * value3.hei);
                                    value9 = value10 * value10 + value11 * value11;
                                }
                                value8 = Math.sqrt(value9);
                            }
                            flag2 = value8 <= 3.0;
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            this.attackDealtMemory.rolledAcross++;
                        } else {
                            var value12: Float;
                            if (value3 == null) {
                                value12 = 99999.0;
                            } else {
                                var value13: Float;
                                if (value3 == null) {
                                    value13 = 99999.0;
                                } else {
                                    var rpHalf3 = 0.020833333333333332;
                                    var value14: Float = this.cx + this.xr - (value3.cx + value3.xr);
                                    var value15: Float = this.cy + this.yr - rpHalf3 * this.hei - (value3.cy + value3.yr - rpHalf3 * value3.hei);
                                    value13 = value14 * value14 + value15 * value15;
                                }
                                value12 = Math.sqrt(value13);
                            }
                            if (value12 + value3.dx > 3.0) {
                                this.attackDealtMemory.gotAway++;
                            }
                        }
                    }
                } else {
                    if (a.hitResult == HitResult.Block) {
                        this.attackDealtMemory.parried++;
                    }
                }
            }
        };
        atk.dynOnInterrupt = function(r): Void { this.switchToDefensive(); };
        return atk;
    }

    public function playFx(fxId: String, speed: Float = 1.0, skill: OldSkill): HParticle {
        if (this.registeredFx == null) {
            this.registeredFx = ([] : Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }>);
        }
        var fxQueen: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxQueen);
        var p: HParticle = null;
        if (fxQueen != null) {
            var tile: tool.FxTileCache.FxTile = this._level.fx.makeFxTile(fxQueen.getTileRandom(fxId, (null : Null<Float>), (null : Null<Float>), null, null), null);
            var p1: HParticle = this._level.fx.allocExternal(this.sbQueenFx, tile, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, true, null);
            p1.scaleX = this.dir;
            p1.playAnimAndKill(fxQueen, fxId, speed);
            p1.set_lifeS(3.0);
            p1.a = cast 1;
            var ret: { var p: HParticle; var skill: OldSkill; var speed: Float; } = { p: p1, skill: skill, speed: speed };
            p1.animSpd = speed * skill.getCastSpeed();
            this.registeredFx.push(ret);
            p1.onKill = () -> this.registeredFx.remove(ret);
        }
        return p;
    }

    public override function interruptSkills(): Void {
        var interruptedFx: Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }> = ([] : Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }>);
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                for (fx in this.registeredFx) {
                    if (fx.skill == s) {
                        interruptedFx.push(fx);
                    }
                }
                s.interrupt();
            }
        }
        for (fx in interruptedFx) {
            fx.p.kill();
        }
    }

    public function cleanRegisteredFx(): Void {
        var i: Int = 0;
        while (i < this.registeredFx.length) {
            var fx: { var p: HParticle; var skill: OldSkill; var speed: Float; };
            fx = this.registeredFx[i];
            var flag: Bool;
            if (fx.skill.chargeF > 0.0) {
                var fxSkill: OldSkill = fx.skill;
                var value: Float;
                if (fxSkill.chargeF <= 0.01) {
                    value = 1.0;
                } else {
                    var value2: Float;
                    value2 = 1.0 - fxSkill.chargeF / (fxSkill.chargeMaxF * fxSkill.chargeMul);
                    value = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
                }
                flag = value >= 1.0;
            } else {
                flag = true;
            }
            if (flag) {
                this.registeredFx.remove(fx);
            } else {
                i++;
            }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        this.cleanRegisteredFx();
        var interruptedFx: Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }> = cast this.registeredFx.copy();
        super.onAffectChange(x, isActive);
        var fx: { var p: HParticle; var skill: OldSkill; var speed: Float; };
        if (x == 133) {
            this.cleanRegisteredFx();
            var interruptedFx1: Array<{ var p: HParticle; var skill: OldSkill; var speed: Float; }> = cast this.registeredFx.copy();
            for (fx in interruptedFx1) {
                var fxSpeed: Float;
                fxSpeed = fx.speed;
                var castSpeed: Float;
                castSpeed = fx.skill.getCastSpeed();
                fx.p.animSpd = fxSpeed * castSpeed;
            }
        }
        if (x == 15 && isActive && !this.get_isInCutScreenPhase()) {
            super.lockAiS(0.5);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1520435200, 0.5 * this.cd.baseFps, false);
        }
        if (isActive && !this.get_isInCutScreenPhase() && (this.get_isInCutScreenPhase() || !this.cd.fastCheck.exists(35651584)) && (x == 8 || x == 23) && !this.get_isInCutScreenPhase()) {
            this.shieldAnnoyanceLevel += this.attackDealtMemory.parried + 1;
            this.shieldAnnoyanceLevel *= 2;
            this.switchToDefensive();
        }
        switch (x) {
            case 8, 23:
                if (isActive) {
                    var n: Int;
                    n = 0;
                    while (true) {
                        if (n >= interruptedFx.length) {
                            break;
                        }
                        fx = interruptedFx[n];
                        n++;
                        fx.p.kill();
                    }
                }
            case 9:
                if (isActive) {
                    var n2: Int;
                    n2 = 0;
                    while (true) {
                        if (n2 >= interruptedFx.length) {
                            break;
                        }
                        fx = interruptedFx[n2];
                        n2++;
                        fx.p.animSpd = 0.0;
                    }
                } else {
                    var n3: Int;
                    n3 = 0;
                    while (true) {
                        if (n3 >= interruptedFx.length) {
                            break;
                        }
                        fx = interruptedFx[n3];
                        n3++;
                        var fxSpeed2: Float;
                        fxSpeed2 = fx.speed;
                        var skillCastSpeed: Float;
                        skillCastSpeed = fx.skill.getCastSpeed();
                        fx.p.animSpd = fxSpeed2 * skillCastSpeed;
                    }
                }
            case 10:
                var n4: Int = 0;
                while (true) {
                    if (n4 >= interruptedFx.length) {
                        break;
                    }
                    fx = interruptedFx[n4];
                    n4++;
                    var fxSpeed3: Float;
                    fxSpeed3 = fx.speed;
                    var skillCastSpeed2: Float;
                    skillCastSpeed2 = fx.skill.getCastSpeed();
                    fx.p.animSpd = fxSpeed3 * skillCastSpeed2;
                }
        }
    }

    public function dash(dist: Int): Void {
        var dirToDash: Int = (dist > 0 ? 1 : (dist < 0 ? -1 : 0));
        if (super.get_pf() != null) {
            var n: Int = super.get_pf().left + 1 - this.cx;
            var pf: Platform = super.get_pf();
            var n2: Int = pf.left + pf.wid - 1 - 1 - this.cx;
            var n3: Int;
            if (dist < n) {
                n3 = n;
            } else {
                if (n2 < dist) {
                    n3 = n2;
                } else {
                    n3 = dist;
                }
            }
            dist = n3;
        }
        this._level.fx.dash(this, dirToDash, 7628951);
        super.get_mvWalk().hJumpWithoutChecks(dist, 0.0, this.jumpSpeed);
    }

    public function dashTo(targetX: Float): Void {
        var value: Float = (this.cx + this.xr) * 24.0 - targetX;
        var dirToDash: Int = (value > 0.0 ? 1 : (value < 0.0 ? -1 : 0));
        if (super.get_pf() != null) {
            var value2: Float = (super.get_pf().left + 0.5) * 24.0;
            var pf: Platform = super.get_pf();
            var value3: Float = (pf.left + pf.wid - 1 - 0.5) * 24.0;
            var value4: Float;
            if (targetX < value2) {
                value4 = value2;
            } else {
                if (value3 < targetX) {
                    value4 = value3;
                } else {
                    value4 = targetX;
                }
            }
            targetX = value4;
        }
        this._level.fx.dash(this, dirToDash, 7628951);
        super.get_mvWalk().hJumpTo(targetX, 0.0, this.jumpSpeed);
    }

    public override function canApplyRepelling(): Bool {
        if (super.canApplyRepelling()) {
            return super.get_mvWalk() == null || super.get_mvWalk().curJump == null;
        }
        return false;
    }

    public override function onStep(): Void {
        super.onStep();
        if (this.cd.fastCheck.exists(33554432)) {
            this.checkDashHit();
        }
    }

    public function checkDashHit(): Void {
        var o: tool.Team.TeamIterator;
        if (this._team == null) {
            o = null;
        } else {
            var team: tool.Team = this._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            if (o1.affects[3].length > 0) {
                continue;
            }
            var flag: Bool;
            if (this.cd.fastCheck.exists(-1533018112)) {
                var lungeAttackArea2: tool.Area = this.lungeAttackArea;
                if (o1.life > 0 && !o1.destroyed) {
                    if (o1.useRectHitbox) {
                        if (lungeAttackArea2.isCircle) {
                            var value: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                value = lungeAttackArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = lungeAttackArea2.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value2 = lungeAttackArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = lungeAttackArea2.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                                }
                                flag2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value3 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = lungeAttackArea2.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = lungeAttackArea2.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                flag3 = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value4 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = lungeAttackArea2.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = lungeAttackArea2.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                flag = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                value5 = lungeAttackArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = lungeAttackArea2.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - lungeAttackArea2.widPx * 0.5) {
                                var value6: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value6 = lungeAttackArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = lungeAttackArea2.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                                }
                                flag4 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + lungeAttackArea2.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value7: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value7 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = lungeAttackArea2.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = lungeAttackArea2.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                flag5 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - lungeAttackArea2.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value8: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value8 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = lungeAttackArea2.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = lungeAttackArea2.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                flag = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + lungeAttackArea2.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (lungeAttackArea2.isCircle) {
                            var value9: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                value9 = lungeAttackArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = lungeAttackArea2.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var value10: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                value10 = lungeAttackArea2.y;
                            } else {
                                if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = lungeAttackArea2.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = lungeAttackArea2.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + lungeAttackArea2.y;
                                }
                            }
                            var value11: Float;
                            value11 = (o1.cx + o1.xr) * 24.0;
                            var value12: Float;
                            value12 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (lungeAttackArea2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var value13: Float;
                            if (lungeAttackArea2.relativeTo == null) {
                                value13 = lungeAttackArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = lungeAttackArea2.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= value13 - lungeAttackArea2.widPx * 0.5 - o1.radius * 0.75) {
                                var value14: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value14 = lungeAttackArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = lungeAttackArea2.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + lungeAttackArea2.x * lungeAttackArea2.relativeTo.dir;
                                }
                                flag7 = (o1.cx + o1.xr) * 24.0 < value14 + lungeAttackArea2.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value15: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value15 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = lungeAttackArea2.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = lungeAttackArea2.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                flag8 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - lungeAttackArea2.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value16: Float;
                                if (lungeAttackArea2.relativeTo == null) {
                                    value16 = lungeAttackArea2.y;
                                } else {
                                    if (lungeAttackArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = lungeAttackArea2.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - lungeAttackArea2.relativeTo.hei * 0.5 + lungeAttackArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = lungeAttackArea2.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + lungeAttackArea2.y;
                                    }
                                }
                                flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + lungeAttackArea2.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag && !o1.cd._hasSetF(-1530920960, 0.5 * o1.cd.baseFps, false)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("lungeAttack").power, null);
                tool.atk.AttackUtils.hit(atk, o1);
                if (atk.hitResult != HitResult.Miss) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(591396864, 0.5 * this.cd.baseFps, false);
                    o1.cancelVelocities();
                    var dir: Float;
                    dir = this.dir;
                    var value17: Float;
                    value17 = (atk.isSuccess() ? 2.0 : 0.3);
                    o1.bump(dir * value17, -0.2, null);
                }
                if (atk.hitResult == HitResult.Block) {
                    this.stopDash();
                    this.bump(-this.dir, -0.2, true);
                }
            }
        }
        var flag9: Bool;
        if (super.get_pf() != null) {
            if (this.dir == -1) {
                var lungeAttackArea3: tool.Area;
                lungeAttackArea3 = this.lungeAttackArea;
                var value18: Float;
                if (lungeAttackArea3.relativeTo == null) {
                    value18 = lungeAttackArea3.x;
                } else {
                    var relativeTo23: Entity;
                    relativeTo23 = lungeAttackArea3.relativeTo;
                    value18 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + lungeAttackArea3.x * lungeAttackArea3.relativeTo.dir;
                }
                flag9 = value18 < super.get_pf().left * 24;
            } else {
                flag9 = false;
            }
        } else {
            flag9 = true;
        }
        var flag10: Bool;
        if (!flag9) {
            if (this.dir == 1) {
                var lungeAttackArea4: tool.Area;
                lungeAttackArea4 = this.lungeAttackArea;
                var value19: Float;
                if (lungeAttackArea4.relativeTo == null) {
                    value19 = lungeAttackArea4.x;
                } else {
                    var relativeTo24: Entity;
                    relativeTo24 = lungeAttackArea4.relativeTo;
                    value19 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + lungeAttackArea4.x * lungeAttackArea4.relativeTo.dir;
                }
                var pf: Platform;
                pf = super.get_pf();
                flag10 = value19 > (pf.left + pf.wid - 1 + 1) * 24;
            } else {
                flag10 = false;
            }
        } else {
            flag10 = true;
        }
        if (flag10) {
            this.stopDash();
            this._level.viewport.bumpDir(this.dir, 0.5);
            this.bump(this.dir * 0.05, 0.0, null);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var flag11: Bool;
            if (this._level.game.hero != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                flag11 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                flag11 = false;
            }
            var flag6: Bool;
            if (flag11) {
                var gameHero2: en.Hero;
                gameHero2 = this._level.game.hero;
                flag6 = gameHero2.collisionMode == CollisionMode.Ladder || gameHero2.collisionMode == CollisionMode.WallGrab;
            } else {
                flag6 = false;
            }
            if (flag6) {
                this._level.game.hero.stopClimbing();
                this._level.game.hero.setAffectS(8, 0.5);
            }
        }
    }

    public function stopDash(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("lungeAttack");
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(33554432);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(-1533018112);
        super.cancelVelocities();
        this.spr.get_anim().stopWithStateAnims();
        var anim: AnimManager = this.spr.get_anim();
        var playDuration: Float = 60.0 * inf.lockAiAfter;
        if (playDuration > 0.0) {
            anim.play(inf.execAnim, null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = playDuration;
            }
        }
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
    }

    public function createCounterBullet(cBullet: en.Bullet): en.Bullet {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.repelBulletSkillInf.power, null);
        var source: Entity = this.nemesisTarget;
        var dir: Int;
        var ang: Float = (source != null ? Math.atan2((source.cy + source.yr) * 24.0 - source.hei * 0.5 - ((cBullet.cy + cBullet.yr) * 24.0 - cBullet.hei * 0.5), (source.cx + source.xr) * 24.0 - (cBullet.cx + cBullet.xr) * 24.0) : (this.dir == 1 ? 0.0 : 3.14));
        var value: Float = (this.dir == 1 ? 0.0 : 3.14);
        var ang2: Float = ang;
        while (ang2 < -3.141592653589793) {
            ang2 += 6.283185307179586;
        }
        while (ang2 > 3.141592653589793) {
            ang2 -= 6.283185307179586;
        }
        var value2: Float = value;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var value3: Float = ang2 - value2;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        if (Math.PI * 0.4 < (value3 < 0.0 ? -value3 : value3)) {
            ang = (this.dir == 1 ? 0.0 : 3.14);
        }
        if (cBullet.isHeavy) {
            if (source != null) {
                dir = ((source.cx + source.xr) * 24.0 < (cBullet.cx + cBullet.xr) * 24.0 ? 1 : -1);
            } else {
                dir = (cBullet.dx > 0.0 ? 1 : -1);
            }
            ang += 0.3 * dir;
        }
        ang += Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        var speed: Float = (cBullet.isHeavy ? 1.5 : 1.0);
        var color: Int = 16711680;
        cBullet.dx = Math.cos(ang) * 0.9 * speed;
        cBullet.dy = Math.sin(ang) * 0.9 * speed;
        cBullet.tail = en.BulletTail.Line(color, 1.0, cast 1);
        cBullet.initOrigin((cBullet.cx + cBullet.xr) * 24.0, (cBullet.cy + cBullet.yr) * 24.0);
        var card: en.bu.Card = Std.downcast(cBullet, en.bu.Card);
        if (card != null) {
            card.setShootAngle(ang);
        }
        cBullet.atk = atk;
        cBullet.parent = this;
        cBullet.set_team(this._team);
        cBullet.hasEntityTouchChecks = true;
        cBullet.bulletRotation = 0.0;
        cBullet.hasGravity = false;
        var cBulletCd: tool.Cooldown = cBullet.cd;
        cBulletCd._setF(1512046592, 99999.0 * cBullet.cd.baseFps, false);
        var cBulletCd2: tool.Cooldown = cBullet.cd;
        cBulletCd2._unsetK(1402994688);
        if (cBullet.isHeavy) {
            cBullet.isHeavy = true;
            cBullet.enableDefaultGravity(null);
        }
        return cBullet;
    }

    public function canTpBehind(e: Entity): Bool {
        if (e == null) {
            return false;
        }
        var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var map2: LevelMap = this._level.map;
        var n: Int = e.cx + dir * 0;
        var eCy: Int = e.cy;
        if (map2.hasColl(n, eCy)) {
            return false;
        }
        var map3: LevelMap = this._level.map;
        var n2: Int = e.cx + dir;
        var eCy2: Int = e.cy;
        if (map3.hasColl(n2, eCy2)) {
            return false;
        }
        var map4: LevelMap = this._level.map;
        var n3: Int = e.cx + dir * 2;
        var eCy3: Int = e.cy;
        if (map4.hasColl(n3, eCy3)) {
            return false;
        }
        return true;
    }

    public function chainComboAttack(canQuickMove: Bool): Void {
        if (this.nbQuickStrike > 0) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("gapCloser");
            if (canQuickMove) {
                var random: Float;
                random = Math.random();
                if (this.nbTeleport / this.nbQuickStrike >= random && this.canTpBehind(this.nemesisTarget) && this.swapSkill != null) {
                    this.nbTeleport--;
                    super.queueAttack(this.swapSkill, false, null);
                } else {
                    var flag: Bool;
                    if (this.nemesisTarget != null) {
                        var nemesisTarget: Entity;
                        nemesisTarget = this.nemesisTarget;
                        var value: Float;
                        if (nemesisTarget == null) {
                            value = 99999.0;
                        } else {
                            var value2: Float;
                            if (nemesisTarget == null) {
                                value2 = 99999.0;
                            } else {
                                var value3: Float;
                                value3 = this.cx + this.xr - (nemesisTarget.cx + nemesisTarget.xr);
                                var value4: Float;
                                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget.cy + nemesisTarget.yr - 0.020833333333333332 * nemesisTarget.hei);
                                value2 = value3 * value3 + value4 * value4;
                            }
                            value = Math.sqrt(value2);
                        }
                        flag = value + this.nemesisTarget.dx * cast(inf.props.move, Float) > cast(inf.props.triggerDistance, Float);
                    } else {
                        flag = false;
                    }
                    if (flag && this.gapCloserSkill != null) {
                        super.queueAttack(this.gapCloserSkill, false, null);
                    } else {
                        this.chainComboAttack(false);
                    }
                }
            } else {
                super.queueAttack(this.quickMeleeAttacksDeck.pop(), false, null);
            }
        } else {
            if (!this.comboEnderDone) {
                this.chainComboEnder();
            } else {
                if (this.nbCombo > 0) {
                    this.startNextCombo();
                    this.chainComboAttack(true);
                } else {
                    this.switchToDefensive();
                }
            }
        }
    }

    public function needsCloseUp(atk: tool.skill.OldMobSkill): Bool {
        return atk == this.overshieldAttack || atk == this.grabAttack || atk == this.removeRootAtk;
    }

    public function chainAntiShieldCombo(canQuickMove: Bool): Void {
        if (this.nbQuickStrike > 0) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("gapCloser");
            var nextAtk: tool.skill.OldMobSkill = this.antiShieldAttacksDeck.peek();
            var isFar: Bool;
            if (this.nemesisTarget != null) {
                var nemesisTarget: Entity;
                nemesisTarget = this.nemesisTarget;
                var value: Float;
                if (nemesisTarget == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (nemesisTarget == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (nemesisTarget.cx + nemesisTarget.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget.cy + nemesisTarget.yr - 0.020833333333333332 * nemesisTarget.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                isFar = value + this.nemesisTarget.dx * cast(inf.props.move, Float) > cast(inf.props.triggerDistance, Float);
            } else {
                isFar = true;
            }
            var needClose: Bool = this.needsCloseUp(nextAtk);
            if (canQuickMove) {
                var random: Float;
                random = Math.random();
                var value5: Float;
                value5 = this.nbTeleport / this.nbQuickStrike;
                if (value5 >= random && this.canTpBehind(this.nemesisTarget)) {
                    this.nbTeleport--;
                    super.queueAttack(this.swapSkill, false, null);
                } else {
                    if (isFar && needClose) {
                        super.queueAttack(this.gapCloserSkill, false, null);
                    } else {
                        if (!isFar && !needClose) {
                            super.queueAttack(this.backDashSkill, false, null);
                        } else {
                            this.chainAntiShieldCombo(false);
                        }
                    }
                }
            } else {
                super.queueAttack(this.antiShieldAttacksDeck.pop(), false, null);
                this.nbQuickStrike--;
            }
        } else {
            if (this.nbCombo > 0) {
                this.startNextCombo();
                this.chainAntiShieldCombo(true);
            } else {
                this.switchToDefensive();
            }
        }
    }

    public function chainComboEnder(): Void {
        var nemesisTarget2: Entity = this.nemesisTarget;
        var nemesisTarget3: Entity = this.nemesisTarget;
        var realHeroX: Float = (nemesisTarget2.cx + nemesisTarget2.xr) * 24.0 + (nemesisTarget3.dx + nemesisTarget3.bdx);
        var realDist: Float = Math.abs((this.cx + this.xr) * 24.0 - realHeroX);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var isFar: Bool = realDist >= cast(this._infos.props.far, Float) * 24.0;
        this.shieldAnnoyanceLevel += this.attackDealtMemory.parried;
        var rl: RandList = new RandList(null, cast null);
        if (isFar) {
            rl.add(this.tauntAtk, this.attackDealtMemory.hit);
            if (!this.get_isInTutorialPhase()) {
                rl.add(this.dispellAOESkill, 1 + this.attackDealtMemory.parried);
                rl.add(this.firewaveAtk, 1 + this.attackDealtMemory.dodged + this.attackDealtMemory.parried);
            }
        } else {
            if (this.get_isInTutorialPhase()) {
                this.switchToDefensive();
                return;
            }
            rl.add(this.grabAttack, 1 + this.attackDealtMemory.hit + this.attackDealtMemory.parried);
            rl.add(this.comboAttack, 1 + this.attackDealtMemory.dodged - this.attackDealtMemory.parried);
            rl.add(this.shockWaveAtk, 1 + this.attackDealtMemory.rolledAcross + this.attackDealtMemory.parried);
            rl.add(this.overshieldAttack, this.attackDealtMemory.parried);
        }
        var chosenAttack: tool.skill.OldMobSkill = rl.draw(null);
        if (chosenAttack == null) {
            chosenAttack = this.tauntAtk;
        }
        super.queueAttack(chosenAttack, false, null);
        this.comboEnderDone = true;
    }

    public function resetAttackDealtMemory(): Void {
        this.attackDealtMemory = { hit: 0, rolledAcross: 0, gotAway: 0, miss: 0, dodged: 0, parried: 0 };
    }

    public function resetAttackReceivedMemory(): Void {
        this.attackReceivedMemory = { melee: 0, ranged: 0, turret: 0, pet: 0, grenade: 0, zone: 0, fall: 0, other: 0 };
    }

    public function switchToDefensive(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(35651584, 99999.0 * this.cd.baseFps, false);
        this.move.stop();
        super.checkForLevelUp();
        if (!this.get_isInCutScreenPhase() && this.backDashSkill != null) {
            super.queueAttack(this.backDashSkill, false, null);
        }
    }

    public function startNextCombo(): Void {
        this.nbQuickStrike = 3 + Std.random(this.bossLevel - 1 + 1);
        this.nbTeleport = 1 + Std.random(this.bossLevel - 1 + 1);
        this.nbCombo--;
        this.comboEnderDone = false;
        var shieldAnnoyanceLevel: Int = this.shieldAnnoyanceLevel;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var chanceOfShieldFury: Float = shieldAnnoyanceLevel / cast(this._infos.props.actionCost, Float);
        var alea: Float = Math.random();
        this.isAntiShieldCombo = alea < chanceOfShieldFury && !this.get_isInTutorialPhase();
        if (this.isAntiShieldCombo) {
            this.shieldAnnoyanceLevel = 0;
            this.tauntShieldFury();
        }
        this.antiShieldAttacksDeck.shuffle();
        this.quickMeleeAttacksDeck.shuffle();
        this.resetAttackDealtMemory();
    }

    public function tauntShieldFury(): Void {
        this._level.fx.attackAnnounce(this);
        super.say(this.shieldTaunts[Std.random(this.shieldTaunts.length - 1 + 1)], 16715828, 0, 0);
    }

    public function switchToOffensive(): Void {
        if (this.get_isInCutScreenPhase()) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(35651584);
        this.initialAttackDone = false;
        var bossLevel: Int = this.bossLevel;
        var nbCombo: Int = switch (bossLevel) {
            case 1: 1;
            case 3: 1 + Std.random(2);
            case 5: 2 + Std.random(2);
            case 7: 1 + Std.random(5);
            default: 1;
        }
        this.nbCombo = nbCombo;
        var starter: tool.skill.OldMobSkill = this.getComboStarter();
        if (starter != null) {
            super.queueAttack(starter, false, null);
        }
        this.startNextCombo();
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked() && !this.cd.fastCheck.exists(33554432)) {
            if (this.affects[23].length <= 0) {
                return this.affects[8].length > 0;
            }
        }
        return true;
    }

    public override function canLevelUp(): Bool {
        if (!super.canLevelUp()) {
            if (this.life > 0) {
                return this.get_isInCutScreenPhase();
            }
            return false;
        }
        return true;
    }

    public override function prepareLevelUp(): Void {
        super.removeAllAffects(23);
        super.removeAllAffects(133);
        super.removeAllAffects(8);
        super.removeAllAffects(15);
        super.cleanDOT();
        this.move.stop();
        if (this.activeCutLines != null) {
            for (line in this.activeCutLines) {
                line.isActive = false;
            }
            var activeCutLines: Array<{ var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }> = cast this.activeCutLines;
            activeCutLines.splice(0, activeCutLines.length);
        }
        super.disableRepellingForS(99999.0, null);
        super.setAffectS(43, 99999.0);
        super.setAffectS(80, 99999.0);
        super.setAffectS(42, 99999.0);
        super.bossLevelUp();
    }

    public override function onScream(): Void {
        if (this.bossLevel > 3 && this.nemesisTarget != null) {
            var nemesisTargetCd: tool.Cooldown = this.nemesisTarget.cd;
            nemesisTargetCd._unsetK(1063256064);
        }
        if (this.get_isInCutScreenPhase()) {
            this.interruptSkills();
            this.isInPlaceForCutScreen = false;
        } else {
            this.cancelCutScreenPhase();
        }
    }

    public function cancelCutScreenPhase(): Void {
        super.removeAllAffects(23);
        super.removeAllAffects(133);
        super.removeAllAffects(8);
        super.removeAllAffects(15);
        super.removeAllAffects(80);
        super.removeAllAffects(42);
        super.removeAllAffects(43);
        super.cleanDOT();
        this.move.stop();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(-1518338048);
        this.spr.get_anim().stopWithStateAnims();
        this.hasGravity = true;
        super.setAffectS(63, 1.0);
        super.uncolorize();
    }

    public function getComboStarter(): tool.skill.OldMobSkill {
        var bossLevel: Int = this.bossLevel;
        var chance: Float = switch (bossLevel) {
            case 1: 0.0;
            case 3: 0.33;
            case 5: 0.66;
            case 7: 1.0;
            default: 0.0;
        }
        if (this.get_isInTutorialPhase()) {
            chance = -1.0;
        }
        if (chance >= Math.random()) {
            return this.comboStarterAttacksDeck.pop();
        }
        return null;
    }

    public function isIgnoredBullet(bullet: en.Bullet): Bool {
        if (Std.downcast(bullet, en.bu.Orb) == null) {
            if (Std.downcast(bullet, en.bu.WreckingBallHero) == null) {
                return Std.downcast(bullet, en.bu.Homing) != null;
            }
        }
        return true;
    }

    public function getIncomingEnemyBullets(): Array<en.Bullet> {
        var q = this;
        var result: Array<en.Bullet> = ([] : Array<en.Bullet>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            if (item.parent == q.nemesisTarget && !q.isIgnoredBullet(item)) {
                var dir: Int = (q == null ? item.dir : (((q.cx + q.xr) * 24.0 < (item.cx + item.xr) * 24.0) ? -1 : 1));
                if (dir == item.dir && !item.atk.hasTag(12)) {
                    result.push(item);
                }
            }
        }
        return result;
    }

    public function detectedUrgentThreat(): Bool {
        var area: tool.Area;
        var area2: tool.Area;
        var hits: Bool;
        var flag: Bool;
        if (this.get_isInTutorialPhase()) {
            return false;
        }
        if (this.nemesisTarget != null && Std.is(this.nemesisTarget, en.Hero)) {
            var hero: en.Hero = (cast this.nemesisTarget : en.Hero);
            if (hero.life <= 0 || hero.destroyed) {
                return false;
            }
        }
        if (!(this.attackReceivedMemory.melee > cast(this.parrySkillInf.props.count, Int) && this._level.game.hero.weaponsManager.hasChargingWeapon() && this._level.game.hero.weaponsManager.findChargingWeapon().item.isGroup(4) && this._level.game.hero.weaponsManager.findChargingWeapon().isPlayingAttackAnim() && this.parrySkill.isReady())) {
            hits = false;
        } else {
            var findChargingWeapon3: tool.Cooldown.Weapon = this._level.game.hero.weaponsManager.findChargingWeapon();
            if (findChargingWeapon3.areas != null) {
                area = findChargingWeapon3.areas[findChargingWeapon3.get_cycle()];
            } else {
                area = null;
            }
            if (area != null) {
                var findChargingWeapon2: tool.Cooldown.Weapon = this._level.game.hero.weaponsManager.findChargingWeapon();
                if (findChargingWeapon2.areas != null) {
                    area2 = findChargingWeapon2.areas[findChargingWeapon2.get_cycle()];
                } else {
                    area2 = null;
                }
                hits = area2.hits(this);
            } else {
                hits = true;
            }
        }
        if (hits) {
            this.interruptSkills();
            this.parrySkill.prepare(null);
            return true;
        }
        if (this.repelBulletSkill.isReady() && this.attackReceivedMemory.ranged > cast(this.repelBulletSkillInf.props.count, Int) && this.getIncomingEnemyBullets().length > 0) {
            this.repelBulletSkill.prepare(null);
            return true;
        }
        if (this.attackReceivedMemory.grenade > 1) {
            for (grenade in (cast pr.Level.inlineL41(this._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                if (!grenade.isMinorGrenade) {
                    var grenadeDx: Float = grenade.dx;
                    flag = (grenadeDx > 0.0 ? 1 : (grenadeDx < 0.0 ? -1 : 0)) == ((grenade.cx + grenade.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                } else {
                    flag = false;
                }
                if (flag && this.disableGrenadeSkill.getTouchingAreaFor(grenade) != null) {
                    this.focusedGrenade = grenade;
                    this.disableGrenadeSkill.prepare(null);
                    return true;
                }
            }
        }
        return false;
    }

    public function choseDefensiveMove(): tool.skill.OldMobSkill {
        if (this.get_isInTutorialPhase()) {
            return null;
        }
        if (this.nemesisTarget != null && Std.is(this.nemesisTarget, en.Hero)) {
            var hero: en.Hero = (cast this.nemesisTarget : en.Hero);
            if (hero.life <= 0 || hero.destroyed) {
                return null;
            }
        }
        var flag: Bool;
        if (this.focusedPet != null) {
            var focusedPet: Entity = this.focusedPet;
            flag = !(focusedPet.life > 0 && !focusedPet.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            var inlineL41: Array<en.Pet> = pr.Level.inlineL41(this._level.entitiesByClass, 48197);
            var pet: en.Pet;
            if (inlineL41.length > 0) {
                pet = inlineL41[0];
                this.focusedPet = pet;
                return this.killPetSkill;
            }
            var inlineL41_2: Array<en.pet.PetMob> = pr.Level.inlineL41(this._level.entitiesByClass, 35936);
            if (inlineL41_2.length > 0) {
                var pet1: en.pet.PetMob;
                pet1 = inlineL41_2[0];
                this.focusedPet = pet1;
                return this.killPetSkill;
            }
        }
        if (this.destroyTurretAttack.isReady()) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("destroyTurret");
            for (turret in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30318) : Array<en.Active>)) {
                var nemesisTarget4: Entity;
                nemesisTarget4 = this.nemesisTarget;
                var dir: Int = (turret == null ? this.dir : ((turret.cx + turret.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var dir2: Int = (nemesisTarget4 == null ? this.dir : ((nemesisTarget4.cx + nemesisTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var flag2: Bool;
                if (dir == dir2) {
                    var value: Float;
                    if (turret == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (turret == null) {
                            value2 = 99999.0;
                        } else {
                            var value3: Float;
                            value3 = this.cx + this.xr - (turret.cx + turret.xr);
                            var value4: Float;
                            value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (turret.cy + turret.yr - 0.020833333333333332 * turret.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    var nemesisTarget2: Entity;
                    nemesisTarget2 = this.nemesisTarget;
                    var value5: Float;
                    if (nemesisTarget2 == null) {
                        value5 = 99999.0;
                    } else {
                        var value6: Float;
                        if (nemesisTarget2 == null) {
                            value6 = 99999.0;
                        } else {
                            var value7: Float;
                            value7 = this.cx + this.xr - (nemesisTarget2.cx + nemesisTarget2.xr);
                            var value8: Float;
                            value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (nemesisTarget2.cy + nemesisTarget2.yr - 0.020833333333333332 * nemesisTarget2.hei);
                            value6 = value7 * value7 + value8 * value8;
                        }
                        value5 = Math.sqrt(value6);
                    }
                    flag2 = value < value5;
                } else {
                    flag2 = true;
                }
                var flag3: Bool;
                if (!flag2) {
                    if (this.nemesisTarget != null) {
                        var nemesisTarget5: Entity;
                        nemesisTarget5 = this.nemesisTarget;
                        var value9: Float;
                        if (turret == null) {
                            value9 = 99999.0;
                        } else {
                            var value10: Float;
                            if (turret == null) {
                                value10 = 99999.0;
                            } else {
                                var value11: Float;
                                value11 = nemesisTarget5.cx + nemesisTarget5.xr - (turret.cx + turret.xr);
                                var value12: Float;
                                value12 = nemesisTarget5.cy + nemesisTarget5.yr - 0.020833333333333332 * nemesisTarget5.hei - (turret.cy + turret.yr - 0.020833333333333332 * turret.hei);
                                value10 = value11 * value11 + value12 * value12;
                            }
                            value9 = Math.sqrt(value10);
                        }
                        flag3 = value9 >= cast(inf.props.distance, Float);
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = true;
                }
                if (flag3) {
                    this.focusedActive = turret;
                    this._level.fx.secretHint((turret.cx + turret.xr) * 24.0, (turret.cy + turret.yr) * 24.0 - turret.hei * 0.5, 16755200, 1.0);
                    this._level.fx.attackAnnounceFree((turret.cx + turret.xr) * 24.0, (turret.cy + turret.yr) * 24.0 - turret.hei * 0.5, null);
                    turret.colorBlink(16750848, 1.0, 0.4);
                    turret.delayer.addS(null, function() {
        if (turret != null) {
            turret.colorBlink(16750848, 1.0, 0.1);
        }
    }, 0.4);
                    var flag4: Bool;
                    if (this.nemesisTarget != null) {
                        var nemesisTarget6: Entity;
                        nemesisTarget6 = this.nemesisTarget;
                        var nemesisTarget3: Entity;
                        nemesisTarget3 = this.nemesisTarget;
                        var n: Int;
                        n = ((this.cx + this.xr) * 24.0 < (nemesisTarget6.cx + nemesisTarget6.xr) * 24.0 ? -1 : 1);
                        var dir3: Int = (turret == null ? nemesisTarget3.dir : ((turret.cx + turret.xr) * 24.0 < (nemesisTarget3.cx + nemesisTarget3.xr) * 24.0 ? -1 : 1));
                        flag4 = n != dir3;
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
                        var dir4: Int = (turret == null ? this.dir : ((turret.cx + turret.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        var dir5: Int;
                        dir5 = (dir4 >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != dir5) {
                            this.onDirChange(dir5);
                        }
                        @:bypassAccessor this.dir = dir5;
                        this.dashTo((turret.cx + turret.xr) * 24.0 - this.dir * (cast(inf.props.range, Int) : Int) * 24);
                    }
                    return this.destroyTurretAttack;
                }
            }
        }
        if (this.attackReceivedMemory.zone >= 3 && this.dispellAOESkill.isReady()) {
            return this.dispellAOESkill;
        }
        return null;
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget == null) {
            return;
        }
        if (this.get_isInCutScreenPhase()) {
            if (this.isInPlaceForCutScreen) {
                return;
            }
            var n: Int = this.cx - this.middlePoint.cx;
            if ((n < 0 ? -n : n) > 1) {
                var targetPf: Platform = (super.get_pf() != null ? super.get_pf() : this.lastPf);
                if (targetPf != null) {
                    if (this.move.canGoto(this.middlePoint.cx, targetPf.walkY)) {
                        this.move.goto(this.middlePoint.cx, targetPf.walkY);
                    } else {
                        var doorSocle: en.active.EtheralDoorSocle;
                        doorSocle = super.getNearestEtheralDoor();
                        if (doorSocle != null) {
                            var value: Float;
                            value = doorSocle.cx + doorSocle.xr - (this.cx + this.xr);
                            if (((value < 0.0 ? -value : value)) > 1.0) {
                                this.move.goto(doorSocle.cx, this.cy);
                            } else {
                                doorSocle.door.kill();
                                return;
                            }
                        }
                    }
                }
            } else {
                this.isInPlaceForCutScreen = true;
                this.cd._setF(-1518338048, 99999.0 * this.cd.baseFps, false);
                var rtDirection = 1;
                if (this.onDirChange != null && this.dir != rtDirection) {
                    this.onDirChange(rtDirection);
                }
                @:bypassAccessor this.dir = rtDirection;
                this.move.stop();
                this.hasGravity = false;
                var loadDuration: Float;
                loadDuration = 1.0;
                super.lockAiS(loadDuration);
                var hoverRatio: Float = 0.0;
                this.tw.create_(function(): Dynamic { return hoverRatio; }, function(v: Dynamic): Void { hoverRatio = cast(v, Float); }, null, 1.0, TType.TEaseOut, loadDuration * 1000.0).onUpdate = function(): Void {
                    if (this.life <= 0 || this.destroyed) {
                        this.tw.terminate_(function(): Dynamic { return hoverRatio; }, function(v: Dynamic): Void { hoverRatio = cast(v, Float); }, false);
                    } else {
                        this.colorize(1118481, hoverRatio * 0.5);
                        this.dy = 0.3 * (this.middlePoint.cy - 4.5 - this.cy) / 24.0;
                    }
                };
                var rtPaired2309Obj = this._level.lAudio;
                var rtPaired2309Loader = hxd.Res.get_loader();
                rtPaired2309Obj.playEventOn((cast rtPaired2309Loader.loadCache("sfx/enm/enm_queen_split_anim.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            }
            return;
        }
        var chargingSkill: OldSkill = super.getChargingOldSkill();
        if (!this.get_isInCutScreenPhase() && (this.get_isInCutScreenPhase() || !this.cd.fastCheck.exists(35651584))) {
            super.setAttackTarget(this.nemesisTarget);
            if (!this.isAntiShieldCombo) {
                if ((chargingSkill == null || Std.is(chargingSkill, tool.skill.OldMobSkill) && this.quickMeleeAttacks.indexOf((cast chargingSkill : tool.skill.OldMobSkill), null) != -1) && this.detectedUrgentThreat()) {
                    return;
                }
                var flag: Bool;
                if (!this.initialAttackDone && this.nemesisTarget != null) {
                    var nemesisTarget: Entity;
                    nemesisTarget = this.nemesisTarget;
                    var value2: Float;
                    if (nemesisTarget == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        if (nemesisTarget == null) {
                            value3 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var value4: Float;
                            value4 = this.cx + this.xr - (nemesisTarget.cx + nemesisTarget.xr);
                            var value5: Float;
                            value5 = this.cy + this.yr - roundtripScale * this.hei - (nemesisTarget.cy + nemesisTarget.yr - roundtripScale * nemesisTarget.hei);
                            value3 = value4 * value4 + value5 * value5;
                        }
                        value2 = Math.sqrt(value3);
                    }
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    flag = value2 > cast(this._infos.props.near, Float);
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var flag3: Bool;
                    if (this.nemesisTarget.cy < this.cy) {
                        var dist: Float = Math.abs(this.nemesisTarget.cx - this.cx);
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        flag3 = dist < cast(this._infos.props.near, Float);
                    } else {
                        flag3 = false;
                    }
                    flag2 = !flag3;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.move.goto(this.nemesisTarget.cx, this.cy);
                } else {
                    if (chargingSkill == null && this.queuedOldSkill == null) {
                        this.chainComboAttack(this.initialAttackDone);
                    }
                }
            } else {
                if (chargingSkill == null && this.queuedOldSkill == null) {
                    this.chainAntiShieldCombo(true);
                }
            }
        } else {
            if (chargingSkill == null && this.queuedOldSkill == null) {
                var flag4: Bool;
                if (this.focusedActive != null) {
                    var focusedActive2: en.Active;
                    focusedActive2 = this.focusedActive;
                    flag4 = focusedActive2.life > 0 && !focusedActive2.destroyed;
                } else {
                    flag4 = false;
                }
                if (flag4 && this.destroyTurretAttack != null) {
                    if (this.destroyTurretAttack.getTouchingAreaFor(this.focusedActive) != null) {
                        super.queueAttack(this.destroyTurretAttack, false, null);
                        this.move.stop();
                    } else {
                        if (super.get_mvWalk().curJump == null) {
                            var focusedActive3: Entity;
                            focusedActive3 = this.focusedActive;
                            this.move.goto(this.focusedActive.cx - ((focusedActive3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (focusedActive3.cx + focusedActive3.xr) * 24.0 ? -1 : 1))) * 2, this.cy);
                            var flag5: Bool;
                            if (Math.abs(this.focusedActive.cx - this.cx) <= 2.0) {
                                var focusedActive4: en.Active;
                                focusedActive4 = this.focusedActive;
                                flag5 = this.dir != ((focusedActive4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (focusedActive4.cx + focusedActive4.xr) * 24.0 ? -1 : 1)));
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var focusedActive5: en.Active;
                                focusedActive5 = this.focusedActive;
                                var dir: Int;
                                dir = (((focusedActive5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (focusedActive5.cx + focusedActive5.xr) * 24.0 ? -1 : 1))) >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != dir) {
                                    this.onDirChange(dir);
                                }
                                @:bypassAccessor this.dir = dir;
                            }
                        }
                    }
                    return;
                }
                var defensiveMove: tool.skill.OldMobSkill;
                defensiveMove = this.choseDefensiveMove();
                if (defensiveMove == this.destroyTurretAttack && this.destroyTurretAttack != null) {
                    return;
                }
                if (defensiveMove != null) {
                    super.queueAttack(defensiveMove, false, null);
                } else {
                    if (!this.detectedUrgentThreat() && !this.cd.fastCheck.exists(-1516240896)) {
                        var cdRecv = this.cd;
                        var cdFps = this.cd;
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        cdRecv._setF(-1516240896, cast(this._infos.props.duration, Float) / ((this.bossLevel + 1) / 2.0) * cdFps.baseFps, false);
                    }
                }
            }
        }
    }

    public override function checkForBreach(a: tool.atk.AttackData): Void {
        if (super.hasSkillCharging()) {
            if (this.affects[42].length <= 0 && a.dmgType == DamageType.Physical && a.hasTag(17)) {
                if (this.cd.fastCheck.exists(-1526726656)) {
                    this.delayedBreachFrom = a;
                } else {
                    var s: OldSkill;
                    s = super.getChargingOldSkill();
                    var breachResistance: Float;
                    breachResistance = super.getOldSkillInfos(s.id).breachResistance;
                    if (breachResistance < 1.0) {
                        this.onBreach(a);
                    }
                }
            } else {
                super.checkForBreach(a);
            }
        } else {
            super.checkForBreach(a);
        }
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        var s: OldSkill = super.getChargingOldSkill();
        if (s != null) {
            s.startCooldown(null);
        }
        super.onBreach(a);
        super.setAffectS(8, 1.4 * 2.0);
    }

    public override function dispose(): Void {
        super.dispose();
        for (cfw in (cast pr.Level.inlineL41(this._level.entitiesByClass, 15413) : Array<en.FireWall>)) {
            cfw.destroy();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.source == null) {
            return;
        }
        if (Std.is(a.source, en.Hero)) {
            if (a.hasTag(17) && (a.carrier != null || a.hasTag(14))) {
                var attackReceivedMemory2: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
                attackReceivedMemory2 = this.attackReceivedMemory;
                attackReceivedMemory2.ranged++;
            } else {
                if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                    var attackReceivedMemory4: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
                    attackReceivedMemory4 = this.attackReceivedMemory;
                    attackReceivedMemory4.other++;
                } else {
                    var attackReceivedMemory3: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
                    attackReceivedMemory3 = this.attackReceivedMemory;
                    attackReceivedMemory3.melee++;
                }
            }
        } else {
            if (Std.is(a.source, en.Active)) {
                var attackReceivedMemory5: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
                attackReceivedMemory5 = this.attackReceivedMemory;
                attackReceivedMemory5.turret++;
            } else {
                if (!Std.is(a.source, en.Pet) && !Std.is(a.source, en.pet.PetMob)) {
                    if (Std.is(a.source, en.Grenade)) {
                        var attackReceivedMemory7: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
                        attackReceivedMemory7 = this.attackReceivedMemory;
                        attackReceivedMemory7.grenade++;
                    }
                } else {
                    var attackReceivedMemory6: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; };
                    attackReceivedMemory6 = this.attackReceivedMemory;
                    attackReceivedMemory6.pet++;
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (this.cd.fastCheck.exists(1405091840) && k != "fatalFallRepop") {
            return;
        }
        switch (k) {
            case "aoeApply":
                var attackReceivedMemory: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; } = this.attackReceivedMemory;
                attackReceivedMemory.zone++;
            case "cancelJump":
                super.get_mvWalk().cancelJump();
            case "defensiveStanceEnd":
                this.switchToOffensive();
            case "delayBreach":
                if (this.delayedBreachFrom != null) {
                    this.onBreach(this.delayedBreachFrom);
                }
            case "fatalFallRepop":
                this.respawnOnLastStable(1.0);
            case "lungeAttack":
                this.switchToDefensive();
            case "removeRoot":
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(-1512046592);
                super.get_mvWalk().cancelJump();
                if (!this.get_isInCutScreenPhase() && !this.get_isInTutorialPhase() && this.removeRootAtk.isReady() && super.getHighestAffectDurationS(15) >= super.getOldSkillInfos("removeRoot").charge) {
                    super.queueAttack(this.removeRootAtk, false, null);
                }
        }
    }

    public function startDelayedBreach(t: Float = -1.0): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1526726656, (t > 0.0 ? t : 0.5) * this.cd.baseFps, false);
        this.delayedBreachFrom = null;
    }

    public override function onFatalFallDamage(): Void {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var seed: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var value7: Float;
        var seed2: Float;
        this._level.fx.outOfScreenDeath(this, 13417215);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/queen_fall.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        super.removeAllAffects(22);
        var values: Array<Float> = [500.0];
        var rangeRng: libs.Rand = null;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value = values[0];
            } else {
                value2 = values[0];
                if (rangeRng == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                    rangeRng.seed = seed;
                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                value4 = value2 * value3;
                if (Type.typeof(values[0]) == Type.ValueType.TInt) {
                    value5 = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0)));
                } else {
                    value5 = value4;
                }
                value = value5;
            }
        } else {
            if (rangeRng == null) {
                value6 = values[0];
                var rangeUpper: Float = values[1];
                value = value6 + Math.random() * (rangeUpper - value6);
            } else {
                value7 = values[0];
                seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                rangeRng.seed = seed2;
                value = value7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value7);
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(null, value, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        a.dmgType = DamageType.Fall;
        a.addTag(3);
        a.addTag(7);
        a.addTag(9);
        tool.atk.AttackUtils.hit(a, this);
        if (this.life <= 0) {
            this._level.fx.outOfScreenDeath(this, 16711680);
        } else {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1753219072, 0.2 * this.cd.baseFps, false);
        }
    }

    public function respawnOnLastStable(immunityS: Float): Void {
        if (this.cd.fastCheck.exists(-1514143744)) {
            return;
        }
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var lastStablePtCx: Int = this.lastStablePt.cx;
        var lastStablePtCy: Int = this.lastStablePt.cy;
        if (levelMap.hasColl(lastStablePtCx, lastStablePtCy)) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            lastStablePt.cx = this.middlePoint.cx;
            lastStablePt.cy = this.middlePoint.cy;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(264241152);
        this.ignoreGround = null;
        super.cancelVelocities();
        super.setAffectS(8, immunityS);
        super.setAffectS(28, immunityS);
        super.disableRepellingForS(immunityS, true);
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.lastStablePt.cx + 0.5) * 24.0, (this.lastStablePt.cy + 0.5) * 24.0 - 24.0, 12298734);
        var lastStablePtCx2: Int = this.lastStablePt.cx;
        var lastStablePtCy2: Int = this.lastStablePt.cy;
        var value: Null<Float> = (this.dir == 1 ? 0.25 : 0.75);
        this.setPosCase(lastStablePtCx2, lastStablePtCy2, value, cast 1);
        super.colorBlink(13417215, 0.9, immunityS * 0.25);
        this._level.fx.petSpawn(this, 13417215);
        var attackReceivedMemoryFall: Int = this.attackReceivedMemory.fall;
        if (attackReceivedMemoryFall < this.maxFallBeforeTp) {
            var attackReceivedMemory: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; } = this.attackReceivedMemory;
            attackReceivedMemory.fall++;
        }
    }

    public function get_headTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Head");
        }
        return null;
    }

    public override function get_headX(): Float {
        if (this.spr == null) {
            return this.cx + this.xr;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_headTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public override function get_headY(): Float {
        if (this.spr == null) {
            return this.cy + this.yr;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_headTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Hand");
        }
        return null;
    }

    public function get_handX(): Float {
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_handY(): Float {
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function getBlendMode(): h2d.BlendMode {
        var n: Int = Std.int(cast 2);
        switch (n) {
            case 0:
                return h2d.BlendMode.None;
            case 1:
                return h2d.BlendMode.Alpha;
            case 2:
                return h2d.BlendMode.Add;
            case 3:
                return h2d.BlendMode.AlphaAdd;
            case 4:
                return h2d.BlendMode.SoftAdd;
            case 5:
                return h2d.BlendMode.Multiply;
            case 6:
                return h2d.BlendMode.Erase;
            case 7:
                return h2d.BlendMode.Screen;
            case 8:
                return h2d.BlendMode.Sub;
            case 9:
                return h2d.BlendMode.Max;
            case 10:
                return h2d.BlendMode.Min;
            default:
                return h2d.BlendMode.Alpha;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.sbQueenFx != null) {
            var sbQueenFx: HSpriteBatch = this.sbQueenFx;
            if (sbQueenFx != null && sbQueenFx.parent != null) {
                sbQueenFx.parent.removeChild(sbQueenFx);
            }
        }
        var fxQueen: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxQueen);
        if (fxQueen != null) {
            if (fxQueen.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbQueenFx = new HSpriteBatch(fxQueen.pages[0], null);
            this.sbQueenFx.blendMode = this.getBlendMode();
            this.sbQueenFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbQueenFx, Const.DP_FOREGROUND_FX);
        }
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Queen_tracks.json", hxd.res.Resource); }));
        var get2: SpriteLib = Assets.lib.get("atlas/Queen.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Queen0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("Queen", "default", null);
        this.spr.get_anim().registerStateAnim("massivecuts", 15, null, function(): Bool {
        if (this.get_isInCutScreenPhase()) {
            return this.isInPlaceForCutScreen;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        return !flag && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.dy > 0.2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("lunge", 4, null, () -> this.cd.fastCheck.exists(33554432));
        this.spr.get_anim().registerStateAnim("backDash", 3, null, function(): Bool {
        var value2: Float;
        var get2: Int;
        var n2: Int = -this.dir;
        if (this.get_mvWalk() != null && this.get_mvWalk().curJump != null) {
            var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
            if (mvWalk.curJump != null) {
                value2 = mvWalk.curJump.tx - mvWalk.curJump.fx;
                get2 = (value2 > 0.0 ? 1 : (value2 < 0.0 ? -1 : 0));
            } else {
                get2 = 1;
            }
        } else {
            return false;
        }
        return n2 == get2;
    });
        this.spr.get_anim().registerStateAnim("dash", 2, null, function(): Bool {
        var mvWalk: tool.mv.MobWalk;
        var value3: Float;
        var n3: Int;
        if (!this.isWalking()) {
            var arg0Dir: Int = this.dir;
            if (this.get_mvWalk() != null && this.get_mvWalk().curJump != null) {
                mvWalk = this.get_mvWalk();
                if (mvWalk.curJump != null) {
                    value3 = mvWalk.curJump.tx - mvWalk.curJump.fx;
                    n3 = (value3 > 0.0 ? 1 : (value3 < 0.0 ? -1 : 0));
                } else {
                    n3 = 1;
                }
            } else {
                return false;
            }
            return arg0Dir == n3;
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("idleDEFENSE", 1, null, function(): Bool {
        if (!this.get_isInCutScreenPhase() && this.cd.fastCheck.exists(35651584)) {
            return true;
        }
        return this.parrySkill != null && this.parrySkill.chargeF > 0.0;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("massivecuts", "idle", "massivecutsIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("lunge", "idle", "lungeIdle", null, null, null);
        this.spr.get_anim().registerTransition("dash", "idle", "dashIdle", null, null, null);
        this.spr.get_anim().registerTransition("backDash", "idle", "backDashIdle", null, null, null);
        this.spr.get_anim().registerTransition("idleDEFENSE", "idle", "idleDEFENSEIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "massivecuts", "idleMassivecuts", null, null, null);
        this.spr.get_anim().registerTransition("idle", "idleDEFENSE", "idleIdleDefense", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idleDEFENSE", "stunIdleDEFENSE", 0.75, null, null);
        this.spr.get_anim().registerTransition("dash", "idleDEFENSE", "dashIdleDEFENSE", 0.75, null, null);
        this.spr.get_anim().registerTransition("backDash", "idleDEFENSE", "backDashIdleDEFENSE", 0.75, null, null);
        this.initHeadFx();
        this.spr.get_anim().play("introLoop0", null, null).loop(null);
    }

    public function initHeadFx(): Void {
        var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
        var w2: Float = scrollerFogColor.w;
        var w2_2: Float = w2 < 0.0 ? 0.0 : (w2 > 1.0 ? 1.0 : w2);
        var n: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        var x2_2: Float = x2 < 0.0 ? 0.0 : (x2 > 1.0 ? 1.0 : x2);
        var n2: Int = n | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        var y2_2: Float = y2 < 0.0 ? 0.0 : (y2 > 1.0 ? 1.0 : y2);
        var n3: Int = n2 | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        var z2_2: Float = z2 < 0.0 ? 0.0 : (z2 > 1.0 ? 1.0 : z2);
        var n4: Int = (n3 | Std.int(z2_2 * 255.0 + 0.499)) & 16777215;
        var value: Float = (n4 >> 16 & 255) / 255.0;
        var value2: Float = (n4 >> 8 & 255) / 255.0;
        var value3: Float = (n4 & 255) / 255.0;
        var value4: Float;
        if (value2 >= value && value3 >= value) {
            value4 = value;
        } else {
            if (value3 >= value2) {
                value4 = value2;
            } else {
                value4 = value3;
            }
        }
        var value5: Float;
        if (value >= value2 && value >= value3) {
            value5 = value;
        } else {
            if (value2 >= value3) {
                value5 = value2;
            } else {
                value5 = value3;
            }
        }
        var value6: Float = value5 - value4;
        var value7: Float = 0.0;
        var value8: Float = 0.0;
        if (value6 != 0.0) {
            value8 = value6 / value5;
            var value9: Float = ((value5 - value) / 6.0 + value6 / 2.0) / value6;
            var value10: Float = ((value5 - value2) / 6.0 + value6 / 2.0) / value6;
            var value11: Float = ((value5 - value3) / 6.0 + value6 / 2.0) / value6;
            if (value == value5) {
                value7 = value11 - value10;
            } else {
                if (value2 == value5) {
                    value7 = 0.3333333333333333 + value9 - value11;
                } else {
                    if (value3 == value5) {
                        value7 = 0.6666666666666666 + value10 - value9;
                    }
                }
            }
            if (value7 < 0.0) {
                value7 += 1.0;
            }
            if (value7 > 1.0) {
                value7 -= 1.0;
            }
        }
        var n5: Int;
        var n6: Int;
        var n7: Int;
        var n8: Int;
        if (value8 == 0.0) {
            n5 = Math.round(0.1 * 255.0);
            n6 = n5;
            n7 = n5;
            n8 = n5;
        } else {
            var value12: Float = value7 * 6.0;
            n5 = Math.floor(value12);
            var value13: Float = 0.1 * (1.0 - value8);
            var value14: Float = 0.1 * (1.0 - value8 * (value12 - n5));
            var value15: Float = 0.1 * (1.0 - value8 * (1.0 - (value12 - n5)));
            var value16: Float;
            var value17: Float;
            var value18: Float;
            if (n5 == 0 || n5 == 6) {
                value16 = 0.1;
                value17 = value15;
                value18 = value13;
            } else if (n5 == 1) {
                value16 = value14;
                value17 = 0.1;
                value18 = value13;
            } else if (n5 == 2) {
                value16 = value13;
                value17 = 0.1;
                value18 = value15;
            } else if (n5 == 3) {
                value16 = value13;
                value17 = value14;
                value18 = 0.1;
            } else if (n5 == 4) {
                value16 = value15;
                value17 = value13;
                value18 = 0.1;
            } else {
                value16 = 0.1;
                value17 = value13;
                value18 = value14;
            }
            n8 = Math.round(value16 * 255.0);
            n7 = Math.round(value17 * 255.0);
            n6 = Math.round(value18 * 255.0);
        }
        this.headBlack = n8 << 16 | n7 << 8 | n6;
        if (this.headPool != null) {
            this.headPool.dispose();
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.headPool = new ParticlePool(assetsFx.pages[0], 100, 30);
        if (this.headNormalSb != null) {
            var headNormalSb: HSpriteBatch = this.headNormalSb;
            if (headNormalSb != null && headNormalSb.parent != null) {
                headNormalSb.parent.removeChild(headNormalSb);
            }
        }
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.headNormalSb = new HSpriteBatch(assetsFx2.pages[0], null);
        this.headNormalSb.hasRotationScale = true;
        this._level.scroller.addChildAt(this.headNormalSb, Const.DP_ROOM_MAIN_HERO);
        if (this.headAddSb != null) {
            var headAddSb: HSpriteBatch = this.headAddSb;
            if (headAddSb != null && headAddSb.parent != null) {
                headAddSb.parent.removeChild(headAddSb);
            }
        }
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.headAddSb = new HSpriteBatch(assetsFx3.pages[0], null);
        this.headAddSb.hasRotationScale = true;
        this.headAddSb.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.headAddSb, Const.DP_ROOM_MAIN_HERO);
        if (this.eye != null) {
            var eye3: HSprite = this.eye;
            if (eye3 != null && eye3.parent != null) {
                eye3.parent.removeChild(eye3);
            }
        }
        var n9: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smooth: Null<Bool> = null;
        var parent2: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n9 == null) {
            n9 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxLineWhiteSharp", n9);
        if (parent2 != null) {
            parent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth != null) {
            hSprite.smooth = smooth;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
        eye2.rotation = 1.57;
        this.eye.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.eye, Const.DP_ROOM_MAIN_HERO);
        if (this.eyeLeft != null) {
            var eyeLeft3: HSprite = this.eyeLeft;
            if (eyeLeft3 != null && eyeLeft3.parent != null) {
                eyeLeft3.parent.removeChild(eyeLeft3);
            }
        }
        var n10: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var smooth2: Null<Bool> = null;
        var parent3: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n10 == null) {
            n10 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "fxSmallStar", n10);
        if (parent3 != null) {
            parent3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.eyeLeft = hSprite2;
        var eyeLeft2: HSprite = this.eyeLeft;
        eyeLeft2.rotation = 1.57;
        this.eyeLeft.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.eyeLeft, Const.DP_ROOM_MAIN_HERO);
        if (this.eyeRight != null) {
            var eyeRight3: HSprite = this.eyeRight;
            if (eyeRight3 != null && eyeRight3.parent != null) {
                eyeRight3.parent.removeChild(eyeRight3);
            }
        }
        var n11: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        var smooth3: Null<Bool> = null;
        var parent4: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n11 == null) {
            n11 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.fx, "fxSmallStar", n11);
        if (parent4 != null) {
            parent4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (smooth3 != null) {
            hSprite3.smooth = smooth3;
        }
        this.eyeRight = hSprite3;
        var eyeRight2: HSprite = this.eyeRight;
        eyeRight2.rotation = 1.57;
        this.eyeRight.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.eyeRight, Const.DP_ROOM_MAIN_HERO);
        this.lastHeadPos = new tool.FPoint(0.0, 0.0);
    }

    public function _trackHand(p: HParticle): Void {
        var queen: en.mob.boss.Queen = p.userData;
        if (queen.destroyed) {
            p.kill();
            return;
        }
        var isNaN: Bool = Math.isNaN(p.data0);
        if (isNaN) {
            p.data0 = 1.0;
        }
        if (!Math.isNaN(p.data1)) {
            var x: Float = p.x + (queen.get_handX() - p.data1) * p.data0;
            var y: Float = p.y + (queen.get_handY() - p.data2) * p.data0;
            p.x = x;
            p.y = y;
        }
        p.data1 = queen.get_handX();
        p.data2 = queen.get_handY();
        if (queen.destroyed) {
            p.mulLife(0.0);
        }
    }

    public function fxChargeHand(ratio: Float, totalChargeDuration: Float): Void {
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
        var fx2: Fx = this._level.fx;
        var fxTile: tool.FxTileCache = Assets.fxTile;
        var handX2: Float = this.get_handX();
        var handY2: Float = this.get_handY();
        var lastRatio2: Float = this.lastChargeRatio;
        var followFunction2: ((HParticle) -> Void) = this._trackHand;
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
        var handX: Float = handX2;
        var handY: Float = handY2;
        var ratio1: Float = ratio;
        var lastRatio: Float = lastRatio2;
        var totalChargeDuration1: Float = totalChargeDuration;
        var followFunction: ((HParticle) -> Void) = followFunction2;
        var tracked: en.mob.boss.Queen = this;
        var color1: Int = 1114163;
        var color2: Int = 12299007;
        GRID = 24;
        PI = 3.1416;
        var nTotal: Int = 15;
        var nDone: Int = ceil(nTotal * lastRatio);
        var nDoneTotal: Int = ceil(nTotal * ratio);
        var n: Int = nDoneTotal - nDone;
        var dist1: Int = 50;
        var lifeS: Float = totalChargeDuration * 0.5;
        var i: Int = 0;
        var ang: Float;
        var p: HParticle;
        while (i < n) {
            i++;
            ang = rnd(0.0, 2.0 * PI);
            var tile: tool.FxTileCache.FxTile = fx.getTile("fxLineWhite");
            var value: Float = cos(ang);
            var value2: Float = handX + value * dist1;
            var value3: Float = sin(ang);
            p = fx.allocTop(tile, value2, handY + value3 * dist1, (null : { var __alloc: Int; }));
            p.rotation = ang;
            p.scaleX = 2.0;
            p.scaleY = 1.0;
            p.ds = 0.5;
            p.dsFrict = 0.95;
            p.scaleMul = 0.75;
            p.setFadeS(2.0, 0.0, lifeS);
            p.colorAnimS(color1, color2, totalChargeDuration1 * (1.0 - ratio1));
            var pY: Float = p.y;
            var value4: Float = handY - p.y;
            var pX: Float = p.x;
            var value5: Float = Math.atan2(value4, handX - p.x);
            var value6: Float = Math.cos(value5);
            p.dx = value6 * 6.0;
            var value7: Float = Math.sin(value5);
            p.dy = value7 * 6.0;
            p.frictX = p.frictY = lerp(0.95, 0.9, ratio1);
            p.data0 = 1.0;
            p.set_lifeS(lifeS);
            p.userData = tracked;
            p.onUpdate = followFunction;
        }
        nTotal = 25;
        nDone = ceil(nTotal * lastRatio);
        nDoneTotal = ceil(nTotal * ratio1);
        n = nDoneTotal - nDone;
        lifeS = totalChargeDuration1 * ratio1;
        i = 0;
        while (i < n) {
            i++;
            var dist2: Float = rnd(0.0, 5.0);
            ang = rnd(0.0, 2.0 * PI);
            var tile2: tool.FxTileCache.FxTile = fx.getTile("fxFireBase0");
            var value8: Float = cos(ang);
            var value9: Float = sin(ang);
            p = fx.allocTop(tile2, handX + value8 * dist2, handY + value9 * dist2, (null : { var __alloc: Int; }));
            p.rotation = ang;
            p.scaleX = p.scaleY = 0.0;
            p.ds = 0.3;
            p.dsFrict = 0.95;
            p.scaleMul = 0.85;
            p.setFadeS(1.0, 0.0, lifeS);
            p.colorAnimS(color2, color1, lifeS);
            p.data0 = 1.0;
            p.set_lifeS(lifeS);
            p.userData = tracked;
            p.onUpdate = followFunction;
        }
        this.lastChargeRatio = ratio;
    }

    public function fxChargeEntity(e: Entity, ratio: Float, totalChargeDuration: Float): Void {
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
        var fx2: Fx = this._level.fx;
        var fxTile: tool.FxTileCache = Assets.fxTile;
        var value: Float = (e.cx + e.xr) * 24.0;
        var value2: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        var lastRatioRaw: Float = this.lastChargeRatio;
        var trackEntity: ((HParticle) -> Void) = this._level.fx._trackEntity;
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
        var handX: Float = value;
        var handY: Float = value2;
        var ratio1: Float = ratio;
        var lastRatio: Float = lastRatioRaw;
        var totalChargeDuration1: Float = totalChargeDuration;
        var followFunction: ((HParticle) -> Void) = trackEntity;
        var tracked: Entity = e;
        var color1: Int = 1114163;
        var color2: Int = 12299007;
        GRID = 24;
        PI = 3.1416;
        var nTotal: Int = 15;
        var nDone: Int = ceil(nTotal * lastRatio);
        var nDoneTotal: Int = ceil(nTotal * ratio);
        var n: Int = nDoneTotal - nDone;
        var dist1: Int = 50;
        var lifeS: Float = totalChargeDuration * 0.5;
        var i: Int = 0;
        var ang: Float;
        var p: HParticle;
        while (i < n) {
            i++;
            ang = rnd(0.0, 2.0 * PI);
            var tile: tool.FxTileCache.FxTile = fx.getTile("fxLineWhite");
            var value3: Float = cos(ang);
            var value4: Float = handX + value3 * dist1;
            var value5: Float = sin(ang);
            p = fx.allocTop(tile, value4, handY + value5 * dist1, (null : { var __alloc: Int; }));
            p.rotation = ang;
            p.scaleX = 2.0;
            p.scaleY = 1.0;
            p.ds = 0.5;
            p.dsFrict = 0.95;
            p.scaleMul = 0.75;
            p.setFadeS(2.0, 0.0, lifeS);
            p.colorAnimS(color1, color2, totalChargeDuration1 * (1.0 - ratio1));
            var value6: Float = Math.atan2(handY - p.y, handX - p.x);
            var value7: Float = Math.cos(value6);
            p.dx = value7 * 6.0;
            var value8: Float = Math.sin(value6);
            p.dy = value8 * 6.0;
            p.frictX = p.frictY = lerp(0.95, 0.9, ratio1);
            p.data0 = 1.0;
            p.set_lifeS(lifeS);
            p.userData = tracked;
            p.onUpdate = followFunction;
        }
        nTotal = 25;
        nDone = ceil(nTotal * lastRatio);
        nDoneTotal = ceil(nTotal * ratio1);
        n = nDoneTotal - nDone;
        lifeS = totalChargeDuration1 * ratio1;
        i = 0;
        while (i < n) {
            i++;
            var dist2: Float = rnd(0.0, 5.0);
            ang = rnd(0.0, 2.0 * PI);
            var tile2: tool.FxTileCache.FxTile = fx.getTile("fxFireBase0");
            var value9: Float = cos(ang);
            var value10: Float = sin(ang);
            p = fx.allocTop(tile2, handX + value9 * dist2, handY + value10 * dist2, (null : { var __alloc: Int; }));
            p.rotation = ang;
            p.scaleX = p.scaleY = 0.0;
            p.ds = 0.3;
            p.dsFrict = 0.95;
            p.scaleMul = 0.85;
            p.setFadeS(1.0, 0.0, lifeS);
            p.colorAnimS(color2, color1, lifeS);
            p.data0 = 1.0;
            p.set_lifeS(lifeS);
            p.userData = tracked;
            p.onUpdate = followFunction;
        }
        this.lastChargeRatio = ratio;
    }

    public function handGlintFx(): Void {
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
        var pow: ((Float, Float) -> Float) = Math.pow;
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
        var fx: Fx = this._level.fx;
        var fxTile: tool.FxTileCache = Assets.fxTile;
        var handX: Float = this.get_handX();
        var handY: Float = this.get_handY();
        var followFunction: ((HParticle) -> Void) = this._trackHand;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var color1: Int = 1114163;
        var color2: Int = 12299007;
        GRID = 24;
        PI = 3.1416;
        var lifeS: Float = 0.5;
        var p: HParticle = fx.allocTop(fx.getTile("fxLineWhite"), handX, handY, (null : { var __alloc: Int; }));
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.5 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.5;
        p.setFadeS(1.0, 0.0, lifeS);
        p.colorAnimS(1114163, 12299007, lifeS * 0.5);
        p.rotation = 0.0 * PI * 0.5;
        p.dr = 0.3;
        p.scaleX = 0.0;
        p.dsX = 1.25;
        p.dsFrict = 0.9;
        p.set_lifeS(0.0);
        p.data0 = 1.0;
        p.userData = this;
        p.onUpdate = followFunction;
        lifeS = 0.5;
        p = fx.allocTop(fx.getTile("fxLineWhite"), handX, handY, (null : { var __alloc: Int; }));
        var pT2: h2d.Tile = p.t;
        pT2.dx = -Std.int(0.5 * pT2.width);
        pT2.dy = -Std.int(0.5 * pT2.height);
        p.animXr = 0.5;
        p.animYr = 0.5;
        p.setFadeS(1.0, 0.0, lifeS);
        p.colorAnimS(1114163, 12299007, lifeS * 0.5);
        p.rotation = PI * 0.5;
        p.dr = 0.3;
        p.scaleX = 0.0;
        p.dsX = 1.25;
        p.dsFrict = 0.9;
        p.set_lifeS(0.0);
        p.data0 = 1.0;
        p.userData = this;
        p.onUpdate = followFunction;
        lifeS = 0.5;
        p = fx.allocTop(fx.getTile("fxHalo"), handX, handY, (null : { var __alloc: Int; }));
        var pT3: h2d.Tile = p.t;
        pT3.dx = -Std.int(0.5 * pT3.width);
        pT3.dy = -Std.int(0.5 * pT3.height);
        p.animXr = 0.5;
        p.animYr = 0.5;
        p.setFadeS(0.8, 0.0, lifeS);
        p.colorAnimS(16777215, 1114163, lifeS);
        p.scaleX = p.scaleY = 0.0;
        p.ds = 0.15;
        p.dsFrict = 0.8;
        p.set_lifeS(0.0);
        p.data0 = 1.0;
        p.userData = this;
        p.onUpdate = followFunction;
    }

    public function startHandSmokeS(duration: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1757413376, duration * this.cd.baseFps, false);
        this.lastHandX = this.get_handX();
        this.lastHandY = this.get_handY();
    }

    public function stopHandSmoke(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1757413376, 0.04 * this.cd.baseFps, false);
    }

    public override function onDelayedVolteStart(): Void {
        var stack: AnimInstance = this.spr.get_anim().stack[0];
        if (stack != null) {
            var group: String = this.spr.get_anim().stack[0].group;
            if (group == "run") {
                var play: AnimManager;
                play = this.spr.get_anim().play("runVolte", null, null);
                var speed: Float;
                speed = this.spr.get_anim().getDurationS(60.0) / this.getVolteDelay();
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = speed;
                }
            }
        }
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (this.lastHeadPos != null) {
            var lastHeadPos: tool.FPoint = this.lastHeadPos;
            lastHeadPos.x = 0.0;
            lastHeadPos.y = 0.0;
        }
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.fallStartY = (this.cy + this.yr) * 24.0;
        if (this.lastHeadPos != null) {
            var lastHeadPos: tool.FPoint = this.lastHeadPos;
            lastHeadPos.x = 0.0;
            lastHeadPos.y = 0.0;
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var itemData: Rows.ItemRow2;
        super.tryToPreventDeath(a, prevLife);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1405091840, 99999.0 * this.cd.baseFps, false);
        var heroLife: Int = this._level.game.hero.life;
        if (heroLife <= 0) {
            this.life = 1;
            return false;
        }
        if (this.activeCutLines != null) {
            for (cutLine in this.activeCutLines) {
                cutLine.isActive = false;
            }
            var activeCutLines: Array<{ var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }> = cast this.activeCutLines;
            activeCutLines.splice(0, activeCutLines.length);
        }
        if (this.cd.fastCheck.exists(264241152)) {
            this.gravity = 0.0;
            this.dy = 0.0;
            this.visible = false;
            super.closeSay();
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-1514143744, 99999.0 * this.cd.baseFps, false);
        }
        this.cancelCutScreenPhase();
        this.life = 1;
        super.lockAiS(99999.0);
        this.interruptSkills();
        super.cancelVelocities();
        super.setAffectS(5, 99999.0);
        Boot.ME.slowMo(1.5, 0.3, true, null);
        var gameHero2: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero2 == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (gameHero2 == null) {
                value2 = 99999.0;
            } else {
                var rpHalf = 0.020833333333333332;
                var value3: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var value4: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero2.cy + gameHero2.yr - rpHalf * gameHero2.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value <= 5.0) {
            var gameHero: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            gameHero3.bump((gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)) * (1.0 + Math.random() * 0.19999999999999996), -(0.2 + Math.random() * 0.3), null);
        }
        Audio.ME.stopMusic(2.0);
        if (!this._level.game.isTraining() && !this._level.game.isBossRush()) {
            var bossCell: tool.InventItem = null;
            for (loot in this.loots) {
                switch ((loot : LootType)) {
                    case InvItem(item):
                        if (item._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var itemKind: tool.InventItemKind = item.kind;
                            var enumParam2: String;
                            switch (itemKind) {
                                case Weapon(enumParam252):
                                    enumParam2 = enumParam252;
                                case Active(enumParam253):
                                    enumParam2 = enumParam253;
                                case Talisman(enumParam254):
                                    enumParam2 = enumParam254;
                                case BagItem(enumParam255):
                                    enumParam2 = enumParam255;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam256):
                                    enumParam2 = enumParam256;
                                case PreciousLoot(enumParam257):
                                    enumParam2 = enumParam257;
                                case Meta(enumParam258):
                                    enumParam2 = enumParam258;
                                case Perk(enumParam259):
                                    enumParam2 = enumParam259;
                                case Skin(enumParam260):
                                    enumParam2 = enumParam260;
                                case Head(enumParam261):
                                    enumParam2 = enumParam261;
                                case Aspect(enumParam262):
                                    enumParam2 = enumParam262;
                                case BossRushStatueUnlock(enumParam263):
                                    enumParam2 = enumParam263;
                            }
                            item._itemData = dataItem.byId.get(enumParam2);
                        }
                        itemData = (cast item._itemData);
                        if (itemData.group == 9) {
                            if (itemData.id == "BossRune1" || itemData.id == "BossRune2" || itemData.id == "BossRune3" || itemData.id == "BossRune4" || itemData.id == "BossRune5") {
                                bossCell = item;
                                this.loots.remove(loot);
                                break;
                            }
                        }
                    default:
                }
            }
            this._level.viewport.track(this, null);
            var pickBossCellThenDo: (((Void -> Void)) -> Void);
            pickBossCellThenDo = function(fn: Void -> Void): Void {
                if (!this._level.game.hero.inventory.hasAspect() && bossCell != null) {
                    var gameCurLevel: pr.Level = this._level.game.curLevel;
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    var kind: tool.InventItemKind = bossCell.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam52):
                            enumParam = enumParam52;
                        case Active(enumParam53):
                            enumParam = enumParam53;
                        case Talisman(enumParam54):
                            enumParam = enumParam54;
                        case BagItem(enumParam55):
                            enumParam = enumParam55;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam56):
                            enumParam = enumParam56;
                        case PreciousLoot(enumParam57):
                            enumParam = enumParam57;
                        case Meta(enumParam58):
                            enumParam = enumParam58;
                        case Perk(enumParam59):
                            enumParam = enumParam59;
                        case Skin(enumParam60):
                            enumParam = enumParam60;
                        case Head(enumParam61):
                            enumParam = enumParam61;
                        case Aspect(enumParam62):
                            enumParam = enumParam62;
                        case BossRushStatueUnlock(enumParam63):
                            enumParam = enumParam63;
                    }
                    var bossCellEntity: en.loot.BossCell = new en.loot.BossCell(gameCurLevel, cx2, cy2, enumParam);
                    bossCellEntity.init();
                    bossCellEntity.hasGravity = false;
                    this._level.viewport.track(this._level.game.hero, null);
                    this._level.game.hero.pickItem(bossCellEntity, bossCell, (_arg) -> fn());
                } else {
                    fn();
                }
            };
            if (this.cd.fastCheck.exists(-1514143744)) {
                pickBossCellThenDo(this.kill);
            } else {
                new QueenDefeated(this, function(): Void {
                    pickBossCellThenDo(() -> new EndQueenPreSmash(this));
                });
            }
            this._level.game.endGameLoots = this.loots.copy();
        } else {
            super.kill();
        }
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onLeaveMap(): Void {
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        return ([] : Array<en.BodyPart>);
    }

    public override function onDie(): Void {
        super.onDie();
        if (this._level.game.isBossRush()) {
            this._level.fx.killAll();
            this._level.game.bossRush.onBossDeath(this);
        }
        this._level.fx.heavyMobDeath(this, 6785688);
        if (!this._level.game.isScoring()) {
            Boot.ME.slowMo(1.5, 0.35, true, null);
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd._setF(1809842176, this._level.game.hero.cd.baseFps, false);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                e.open();
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e1.openAndUnlock();
            }
            if (!this._level.game.isTraining() && !this._level.game.isBossRush()) {
                this._level.game.endGameAchievements.push(EAchievement.FIGHT_BEAT_QUEEN);
                if (this._level.game.hero.shouldGetFlawlessAchievement()) {
                    this._level.game.endGameAchievements.push(EAchievement.FIGHT_BEAT_QUEEN_NODAMAGE);
                }
                if (this._level.game.hero.hasSkin("beheadedQueenR5", null)) {
                    this._level.game.endGameAchievements.push(EAchievement.FIGHT_BEAT_QUEEN_COSTUME);
                }
                if (this.cd.fastCheck.exists(-1514143744)) {
                    this._level.game.endGameAchievements.push(EAchievement.FIGHT_BEAT_QUEEN_FALL);
                }
                if (this.cd.fastCheck.exists(1407188992)) {
                    this._level.game.endGameAchievements.push(EAchievement.FIGHT_BEAT_QUEEN_CARDS);
                }
            }
            this._level.game.hero.noDamageDuringBossBattle = null;
        } else {
            this._level.game.scoring.endScoring();
        }
        if (!this._level.game.isTraining() && !this._level.game.isBossRush()) {
            this._level.game.endGameLoots = this.loots.copy();
            this._level.game.data.stopGameTime = true;
            new KillQueenCinem();
        }
    }

    public override function dropLoot(): Void {
        if (this._level.game.isBossRush()) {
            super.dropLoot();
        }
    }

    public override function getVolteDelay(): Float {
        var bossLevel: Int = this.bossLevel;
        var delayMul: Null<Float>;
        switch (bossLevel) {
            case 2, 4, 6:
                delayMul = 0.1;
            case 3:
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                delayMul = this._infos.props.delay;
            case 5:
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsDelay: Null<Float> = this._infos.props.delay;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                delayMul = cast(propsDelay, Float) * cast(this._infos.props.delay, Float);
            default:
                delayMul = 1.0;
        }
        return super.getVolteDelay() * cast(delayMul, Float);
    }

    public override function getMoveSpeedMul(): Float {
        var bossLevel: Int = this.bossLevel;
        var speedMul: Null<Float>;
        switch (bossLevel) {
            case 2, 4, 6:
                speedMul = cast 3;
            case 3:
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                speedMul = this._infos.props.speed;
            case 5:
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsSpeed: Null<Float> = this._infos.props.speed;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                speedMul = cast(propsSpeed, Float) * cast(this._infos.props.speed, Float);
            default:
                speedMul = 1.0;
        }
        return super.getMoveSpeedMul() * cast(speedMul, Float);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbQueenFx != null) {
            var sbQueenFx: HSpriteBatch = this.sbQueenFx;
            if (sbQueenFx != null && sbQueenFx.parent != null) {
                sbQueenFx.parent.removeChild(sbQueenFx);
            }
        }
        this.headPool.dispose();
        this.headPool = null;
        var headNormalSb: HSpriteBatch = this.headNormalSb;
        if (headNormalSb != null && headNormalSb.parent != null) {
            headNormalSb.parent.removeChild(headNormalSb);
        }
        this.headNormalSb = null;
        var headAddSb: HSpriteBatch = this.headAddSb;
        if (headAddSb != null && headAddSb.parent != null) {
            headAddSb.parent.removeChild(headAddSb);
        }
        this.headAddSb = null;
        var eye: HSprite = this.eye;
        if (eye != null && eye.parent != null) {
            eye.parent.removeChild(eye);
        }
        this.eye = null;
        var eyeLeft: HSprite = this.eyeLeft;
        if (eyeLeft != null && eyeLeft.parent != null) {
            eyeLeft.parent.removeChild(eyeLeft);
        }
        this.eyeLeft = null;
        var eyeRight: HSprite = this.eyeRight;
        if (eyeRight != null && eyeRight.parent != null) {
            eyeRight.parent.removeChild(eyeRight);
        }
        this.eyeRight = null;
    }

    public override function beforeRender(): Void {
        super.beforeRender();
        this.updateHeadFx(pr.Game.ME.ftime);
    }

    public function updateHeadFx(ftime: Float): Void {
        var headNormalSb2: HSpriteBatch = this.headNormalSb;
        var headX: Float = this.get_headX();
        headNormalSb2.x = headX;
        var headNormalSb3: HSpriteBatch = this.headNormalSb;
        var y: Float = this.get_headY() - 5.0;
        headNormalSb3.y = y;
        var headAddSb: HSpriteBatch = this.headAddSb;
        headAddSb.x = this.headNormalSb.x;
        headAddSb.y = this.headNormalSb.y;
        var value: Float = this.dx + this.bdx;
        var isMoving1: Bool;
        if (!((value < 0.0 ? -value : value) >= 0.05)) {
            var value2: Float = this.dy + this.bdy;
            isMoving1 = (value2 < 0.0 ? -value2 : value2) >= 0.05;
        } else {
            isMoving1 = true;
        }
        this.eyeDir += (this.get_headDir()*(isMoving1?0.75:0.5)-this.eyeDir)*0.5;
        var eye2: HSprite = this.eye;
        var x: Float = Std.int(this.headNormalSb.x + 1.0 + this.eyeDir * 5.0 + this.eyeOffsetX);
        eye2.x = x;
        var eye3: HSprite = this.eye;
        var y2: Float = Std.int(this.headNormalSb.y - 1.0 + (this.dy + this.bdy < 0.0 ? -1 : (this.dy + this.bdy > 0.0 ? 1 : 0)) + this.eyeOffsetY);
        eye3.y = y2;
        var eye4: HSprite = this.eye;
        var value3: Float;
        if (this.dy + this.bdy != 0.0) {
            var headDir: Int = this.get_headDir();
            var value4: Float = this.dy + this.bdy;
            value3 = headDir * (value4 > 0.0 ? 1 : (value4 < 0.0 ? -1 : 0)) * 0.2;
        } else {
            value3 = 0.0;
        }
        eye4.rotation = 1.57 + value3;
        this.eye.set_visible(this.visible);
        var eyeColor2: h3d.Vector = this.eye.color;
        var value5: Null<Float> = 1.0;
        if (value5 == null) {
            value5 = 1.0;
        }
        var n: Int = Std.int(cast(value5, Float) * 255.0) << 24 | 11838936;
        eyeColor2.x = (n >> 16 & 255) / 255.0;
        eyeColor2.y = (n >> 8 & 255) / 255.0;
        eyeColor2.z = (n & 255) / 255.0;
        eyeColor2.w = (n >>> 24) / 255.0;
        var eye5: HSprite = this.eye;
        eye5.scaleX = 1.2;
        var eye6: HSprite = this.eye;
        eye6.scaleY = 1.0;
        if (this.eye.visible && !this.cd.fastCheck.exists(1558183936)) {
            var cd2=this.cd;cd2._setS(1558183936, (3.0 + Math.random() * 12.0), false);
            this.eyeShine(16760576);
        }
        var eyeLeft2: HSprite = this.eyeLeft;
        eyeLeft2.x = this.eye.x - (this.eyeDir > 0.0 ? 3 : 2);
        var eyeLeft3: HSprite = this.eyeLeft;
        eyeLeft3.y = this.eye.y;
        var eyeLeftColor: h3d.Vector = this.eyeLeft.color;
        var value6: Null<Float> = 1.0;
        if (value6 == null) {
            value6 = 1.0;
        }
        var n2: Int = Std.int(cast(value6, Float) * 255.0) << 24 | 11838936;
        eyeLeftColor.x = (n2 >> 16 & 255) / 255.0;
        eyeLeftColor.y = (n2 >> 8 & 255) / 255.0;
        eyeLeftColor.z = (n2 & 255) / 255.0;
        eyeLeftColor.w = (n2 >>> 24) / 255.0;
        var eyeLeft4: HSprite = this.eyeLeft;
        eyeLeft4.scaleX = cast 1;
        var eyeLeft5: HSprite = this.eyeLeft;
        eyeLeft5.scaleY = 1.0;
        var eyeRight2: HSprite = this.eyeRight;
        eyeRight2.x = this.eye.x + (this.eyeDir < 0.0 ? 3 : 2);
        var eyeRight3: HSprite = this.eyeRight;
        eyeRight3.y = this.eye.y;
        var eyeRightColor: h3d.Vector = this.eyeRight.color;
        var value7: Null<Float> = 1.0;
        if (value7 == null) {
            value7 = 1.0;
        }
        var n3: Int = Std.int(cast(value7, Float) * 255.0) << 24 | 11838936;
        eyeRightColor.x = (n3 >> 16 & 255) / 255.0;
        eyeRightColor.y = (n3 >> 8 & 255) / 255.0;
        eyeRightColor.z = (n3 & 255) / 255.0;
        eyeRightColor.w = (n3 >>> 24) / 255.0;
        var eyeRight4: HSprite = this.eyeRight;
        eyeRight4.scaleX = cast 1;
        var eyeRight5: HSprite = this.eyeRight;
        eyeRight5.scaleY = 1.0;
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
        var rpPower = Math.pow;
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
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxDirt: tool.FxTileCache.FxTile = assetsFxTile._fxDirt[Std.random(assetsFxTile._fxDirt.length)];
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var color: Int = 2050862;
        var host=this;
        var p: HParticle = host.headPool.alloc(host.headNormalSb, fxDirt, this.get_headDir() * ((rnd(-1.0, 1.0)) : Float), rnd(-1.0, 2.0), (null : { var __alloc: Int; }), null);
        var mixAmount=1.0;var white=16777215;    var value8: Float = (white >>> 16:UInt);
        var value9: Float = value8 + ((((color >>> 16 : UInt))) - value8) * mixAmount;
        p.r = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var value10: Float = (white >>> 8 & 255:UInt);
        var value11: Float = value10 + ((((color >>> 8 & 255 : UInt))) - value10) * mixAmount;
        p.g = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var value12: Float = (white & 255:UInt);
        var value13: Float = value12 + (((color & 255 : UInt)) - value12) * mixAmount;
        p.b = Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(1.0, 0.1, 0.3);
        p.scaleX = p.scaleY = rnd(0.8, 1.0);
        p.rotation = rnd(0.0, 6.28);
        p.set_lifeS(rnd(0.4, 0.6));
        p = host.headPool.alloc(host.headNormalSb, fxDirt, this.get_headDir() * ((rnd(-1.0, 1.0)) : Float), rnd(-1.0, 2.0), (null : { var __alloc: Int; }), null);
        var mixAmount=1.0;var white=16777215;    var value14: Float = (white >>> 16:UInt);
        var value15: Float = value14 + ((((color >>> 16 : UInt))) - value14) * mixAmount;
        p.r = Std.int((value15 > 0.0 ? value15 + 0.5 : (value15 < 0.0 ? value15 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var value16: Float = (white >>> 8 & 255:UInt);
        var value17: Float = value16 + ((((color >>> 8 & 255 : UInt))) - value16) * mixAmount;
        p.g = Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0))) / 255.0;
        var white=16777215;    var value18: Float = (white & 255:UInt);
        var value19: Float = value18 + (((color & 255 : UInt)) - value18) * mixAmount;
        p.b = Std.int((value19 > 0.0 ? value19 + 0.5 : (value19 < 0.0 ? value19 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(1.0, 0.1, 0.3);
        p.scaleX = p.scaleY = rnd(0.8, 1.0);
        p.rotation = rnd(0.0, 6.28);
        p.set_lifeS(rnd(0.4, 0.6));    var queen: en.mob.boss.Queen;    var fxDotWhite: tool.FxTileCache.FxTile;
        var cd3: tool.Cooldown = this.cd;
        var value20: Float = 0.04 * this.cd.baseFps;
        var remove: Bool;
        if (cd3.fastCheck.exists(1023410176)) {
            remove = true;
        } else {
            var frames: Float = Math.ffloor(value20 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(1023410176);
            if (get3 != null && frames < get3.frames && false) {} else {
                if (frames <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        remove = cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        remove = cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = frames;
                    } else {
                        var cdInst2: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1023410176, frames);
                        cd3.fastCheck.set(1023410176, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            remove = false;
        }
        if (!remove) {
            {{var wrap = MLib.fwrap;
                    var sqrt = Math.sqrt;
                    var sin = Math.sin;
                    var signMod = MLib.hMod;
                    var sign = MLib.sign;
                    var round = MLib.round;
                    var rnd = Lib.rnd;
                    var randRange = MLib.frandRange;
                    var rand = MLib.rand;
                    var rad = MLib.toRad;
                    var rpPower2 = Math.pow;
                    var mod = MLib.sMod;
                    var min = MLib.fmin;
                    var max = MLib.fmax;
                    var lerpColor = Color.interpolateInt;
                    var lerp = MLib.lerp;
                    var isNaN = Math.isNaN;
                    var isEven = MLib.isEven;
                    var irnd = Lib.irnd;
                    var int = (v:Int) -> v;
                    var imin = MLib.min;
                    var floor = MLib.floor;
                    var distGx = MathEx.dist;
                    var distBetween = Lib.distance;
                    var dist = MLib.dist2Sq;
                    var deg = MLib.toDeg;
                    var cos = Math.cos;
                    var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
                    var fxDotWhite2: tool.FxTileCache.FxTile = assetsFxTile3._fxDotWhite[Std.random(assetsFxTile3._fxDotWhite.length)];
                    var clamp = MLib.fclamp;
                    var ceil = MLib.ceil;
                    var brightnessInt = Color.brightnessInt;
                    var atan2 = Math.atan2;
                    var abs = MLib.fabs;
                    var PIHALF = 1.5707963267948966;
                    var PI2 = 6.283185307179586;
                    PI = 3.141592653589793;
                    GRID = 24;
                    queen = this;
                    fxDotWhite = fxDotWhite2;
                    var moving:Bool=isMoving1;var i = 0;
                    var n4: Int = (moving ? 7 : 4);
                    while (i < n4) {
                        i++;
                        p = queen.headPool.alloc(queen.headNormalSb, fxDotWhite, queen.get_headDir()*rnd(3.0,4.0), ((rnd(2.0, 4.0, true)) : Float), (null : { var __alloc: Int; }), null);
                        var queenHeadBlack: Int = queen.headBlack;
                        var mixAmount=1.0;var white=16777215;            var value21: Float = (white >>> 16:UInt);
                        var value22: Float = (queenHeadBlack >>> 16:UInt);
                        var value23: Float = value21 + (value22 - value21) * mixAmount;
                        p.r = Std.int((value23 > 0.0 ? value23 + 0.5 : (value23 < 0.0 ? value23 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;            var value24: Float = (white >>> 8 & 255:UInt);
                        var value25: Float = (queenHeadBlack >>> 8 & 255:UInt);
                        var value26: Float = value24 + (value25 - value24) * mixAmount;
                        p.g = Std.int((value26 > 0.0 ? value26 + 0.5 : (value26 < 0.0 ? value26 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;            var value27: Float = (white & 255:UInt);
                        var value28: Float = (queenHeadBlack & 255 : UInt);
                        var value29: Float = value27 + (value28 - value27) * mixAmount;
                        p.b = Std.int((value29 > 0.0 ? value29 + 0.5 : (value29 < 0.0 ? value29 - 0.5 : 0.0))) / 255.0;
                        var rnd2: Float = rnd(0.4, 0.7);
                        p.setFadeS(rnd2 * queen.spr.alpha, 0.1, 0.5);
                        p.scaleX = p.scaleY = rnd(1.5, 4.0);
                        var rnd3: Float = rnd(0.3, 0.4);
                        var value30: Float = 0.0 - p.y;
                        var value31: Float = Math.atan2(value30, 0.0 - p.x);
                        p.dx = ((Math.cos(value31)) : Float) * rnd3;
                        p.dy = ((Math.sin(value31)) : Float) * rnd3;
                        p.dr = ((rnd(0.0, 0.1, true)) : Float);
                        p.frictX = p.frictY = 0.9;
                        p.rotation = ((rnd(0.0, 6.28)) : Float);
                        p.scaleMul = 0.97;
                        p.set_lifeS(rnd(0.5, 1.0));
                    }
                }var eyeVisible:Bool;
                if((eyeVisible=this.eye.visible)){
                    var wrap = MLib.fwrap;
                    var sqrt = Math.sqrt;
                    var sin = Math.sin;
                    var signMod = MLib.hMod;
                    var sign = MLib.sign;
                    var round = MLib.round;
                    var rnd = Lib.rnd;
                    var randRange = MLib.frandRange;
                    var rand = MLib.rand;
                    var rad = MLib.toRad;
                    var rpPower3 = Math.pow;
                    var mod = MLib.sMod;
                    var min = MLib.fmin;
                    var max = MLib.fmax;
                    var lerpColor = Color.interpolateInt;
                    var lerp = MLib.lerp;
                    var isNaN = Math.isNaN;
                    var isEven = MLib.isEven;
                    var irnd = Lib.irnd;
                    var int = (v:Int) -> v;
                    var imin = MLib.min;
                    var floor = MLib.floor;
                    var distGx = MathEx.dist;
                    var distBetween = Lib.distance;
                    var dist = MLib.dist2Sq;
                    var deg = MLib.toDeg;
                    var cos = Math.cos;
                    var assetsFxTile4: tool.FxTileCache = Assets.fxTile;
                    var fxDotWhite4: tool.FxTileCache.FxTile = assetsFxTile4._fxDotWhite[Std.random(assetsFxTile4._fxDotWhite.length)];
                    var eyeBase=5311095;
                    var clamp = MLib.fclamp;
                    var ceil = MLib.ceil;
                    var brightnessInt = Color.brightnessInt;
                    var atan2 = Math.atan2;
                    var abs = MLib.fabs;
                    var PIHALF = 1.5707963267948966;
                    var PI2 = 6.283185307179586;
                    PI = 3.141592653589793;
                    GRID = 24;
                    queen = this;
                    fxDotWhite = fxDotWhite4;
                    var eyeColor: Int = eyeBase;
                    var isMoving: Bool = isMoving1;
                    var i = 0;
                    while (i < 3) {
                        i++;
                        p = queen.headPool.alloc(queen.headAddSb, fxDotWhite, rnd(0.0,1.7,true)+queen.eyeDir*4.0, 1.0 + ((rnd(0.0, 1.7, true)) : Float), (null : { var __alloc: Int; }), null);
                        var mixAmount=1.0;var white=16777215;                var value32: Float = (white >>> 16:UInt);
                        var value33: Float = (eyeColor >>> 16:UInt);
                        var value34: Float = value32 + (value33 - value32) * mixAmount;
                        p.r = Std.int((value34 > 0.0 ? value34 + 0.5 : (value34 < 0.0 ? value34 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                var value35: Float = (white >>> 8 & 255:UInt);
                        var value36: Float = (eyeColor >>> 8 & 255:UInt);
                        var value37: Float = value35 + (value36 - value35) * mixAmount;
                        p.g = Std.int((value37 > 0.0 ? value37 + 0.5 : (value37 < 0.0 ? value37 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                var value38: Float = (white & 255:UInt);
                        var value39: Float = (eyeColor & 255 : UInt);
                        var value40: Float = value38 + (value39 - value38) * mixAmount;
                        p.b = Std.int((value40 > 0.0 ? value40 + 0.5 : (value40 < 0.0 ? value40 - 0.5 : 0.0))) / 255.0;
                        var rnd4: Float = rnd(0.3, 0.5);
                        p.setFadeS(rnd4 * queen.spr.alpha, 0.1, 0.5);
                        p.scaleX = p.scaleY = rnd(1.0, 2.0);
                        p.gy = -((rnd(0.02, 0.08)) : Float);
                        p.dr = ((rnd(0.0, 0.1, true)) : Float);
                        p.frictX = p.frictY = 0.9;
                        p.rotation = ((rnd(0.0, 6.28)) : Float);
                        p.scaleMul = 0.97;
                        p.set_lifeS(((rnd(0.2, 0.5)) : Float));
                        if (isMoving) {
                            var pMaxAlpha: Float = p.maxAlpha;
                            var a: Float = pMaxAlpha * 0.75;
                            if (a < p.a) {
                                p.a = a;
                            }
                            p.maxAlpha = a;
                            p.gy = 0.0;
                            p.mulLife(0.5);
                        }
                    }
                }}
            var wrap = MLib.fwrap;
            var sqrt = Math.sqrt;
            var sin = Math.sin;
            var signMod = MLib.hMod;
            var sign = MLib.sign;
            var round = MLib.round;
            var rnd = Lib.rnd;
            var randRange = MLib.frandRange;
            var rand = MLib.rand;
            var rad = MLib.toRad;
            var rpPower4 = Math.pow;
            var mod = MLib.sMod;
            var min = MLib.fmin;
            var max = MLib.fmax;
            var lerpColor = Color.interpolateInt;
            var lerp = MLib.lerp;
            var isNaN = Math.isNaN;
            var isEven = MLib.isEven;
            var irnd = Lib.irnd;
            var int = (v:Int) -> v;
            var imin = MLib.min;
            var floor = MLib.floor;
            var distGx = MathEx.dist;
            var distBetween = Lib.distance;
            var dist = MLib.dist2Sq;
            var deg = MLib.toDeg;
            var cos = Math.cos;
            var assetsFxTile5: tool.FxTileCache = Assets.fxTile;
            var fxDotWhite1: tool.FxTileCache.FxTile = assetsFxTile5._fxDotWhite[Std.random(assetsFxTile5._fxDotWhite.length)];
            var clamp = MLib.fclamp;
            var ceil = MLib.ceil;
            var brightnessInt = Color.brightnessInt;
            var atan2 = Math.atan2;
            var abs = MLib.fabs;
            var PIHALF = 1.5707963267948966;
            var PI2 = 6.283185307179586;
            PI = 3.141592653589793;
            GRID = 24;
            p = host.headPool.alloc(host.headNormalSb, fxDotWhite1, rnd(0.0, 1.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
            var headBlack2: Int = host.headBlack;
            var mixAmount=1.0;var white=16777215;        var value41: Float = (white >>> 16:UInt);
            var value42: Float = value41 + ((((headBlack2 >>> 16 : UInt))) - value41) * mixAmount;
            p.r = Std.int((value42 > 0.0 ? value42 + 0.5 : (value42 < 0.0 ? value42 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var value43: Float = (white >>> 8 & 255:UInt);
            var value44: Float = value43 + ((((headBlack2 >>> 8 & 255 : UInt))) - value43) * mixAmount;
            p.g = Std.int((value44 > 0.0 ? value44 + 0.5 : (value44 < 0.0 ? value44 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var value45: Float = (white & 255:UInt);
            var value46: Float = value45 + (((headBlack2 & 255 : UInt)) - value45) * mixAmount;
            p.b = Std.int((value46 > 0.0 ? value46 + 0.5 : (value46 < 0.0 ? value46 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.3, 0.5) * host.spr.alpha, 0.1, 0.5);
            p.scaleX = p.scaleY = 2.5;
            var rnd5: Float = rnd(0.0, 0.4);
            var value47: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
            p.dx = -Math.cos(value47) * rnd5;
            p.dy = -Math.sin(value47) * rnd5;
            p.gy = -rnd(0.05, 0.08);
            p.dr = rnd(0.0, 0.1, true);
            p.frictX = p.frictY = 0.9;
            p.rotation = rnd(0.0, 6.28);
            p.scaleMul = 0.98;
            p.set_lifeS(rnd(0.2, 0.4));
            p.onUpdate = this._headPartUpdate;
            p = host.headPool.alloc(host.headNormalSb, fxDotWhite1, rnd(0.0, 1.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
            var headBlack3: Int = host.headBlack;
            var mixAmount=1.0;var white=16777215;        var value48: Float = (white >>> 16:UInt);
            var value49: Float = value48 + ((((headBlack3 >>> 16 : UInt))) - value48) * mixAmount;
            p.r = Std.int((value49 > 0.0 ? value49 + 0.5 : (value49 < 0.0 ? value49 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var value50: Float = (white >>> 8 & 255:UInt);
            var value51: Float = value50 + ((((headBlack3 >>> 8 & 255 : UInt))) - value50) * mixAmount;
            p.g = Std.int((value51 > 0.0 ? value51 + 0.5 : (value51 < 0.0 ? value51 - 0.5 : 0.0))) / 255.0;
            var white=16777215;        var value52: Float = (white & 255:UInt);
            var value53: Float = value52 + (((headBlack3 & 255 : UInt)) - value52) * mixAmount;
            p.b = Std.int((value53 > 0.0 ? value53 + 0.5 : (value53 < 0.0 ? value53 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(rnd(0.3, 0.5) * host.spr.alpha, 0.1, 0.5);
            p.scaleX = p.scaleY = 2.5;
            var rnd6: Float = rnd(0.0, 0.4);
            var value54: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
            p.dx = -Math.cos(value54) * rnd6;
            p.dy = -Math.sin(value54) * rnd6;
            p.gy = -rnd(0.05, 0.08);
            p.dr = rnd(0.0, 0.1, true);
            p.frictX = p.frictY = 0.9;
            p.rotation = rnd(0.0, 6.28);
            p.scaleMul = 0.98;
            p.set_lifeS(rnd(0.2, 0.4));
            p.onUpdate = this._headPartUpdate;
        }
        var cd4: tool.Cooldown = this.cd;
        var value55: Float = 0.02 * this.cd.baseFps;
        var remove2: Bool;
        if (cd4.fastCheck.exists(1029701632)) {
            remove2 = true;
        } else {
            var frames2: Float = Math.ffloor(value55 * 1000.0) / 1000.0;
            var get4: tool.Cooldown.ToolCdInst = cd4.fastCheck.get(1029701632);
            if (get4 != null && frames2 < get4.frames && false) {} else {
                if (frames2 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        remove2 = cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        remove2 = cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = frames2;
                    } else {
                        var cdInst3: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1029701632, frames2);
                        cd4.fastCheck.set(1029701632, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            remove2 = false;
        }
        if (!remove2) {
            var lastHeadPos2: tool.FPoint = this.lastHeadPos;
            if (lastHeadPos2.x != 0.0 || lastHeadPos2.y != 0.0) {
                remove2 = this.eye.visible;
                var fxClass: Fx;
                if (remove2) {
                    var wrap = MLib.fwrap;
                    var sqrt = Math.sqrt;
                    var sin = Math.sin;
                    var signMod = MLib.hMod;
                    var sign = MLib.sign;
                    var round = MLib.round;
                    var rnd = Lib.rnd;
                    var randRange = MLib.frandRange;
                    var rand = MLib.rand;
                    var rad = MLib.toRad;
                    var rpPower5 = Math.pow;
                    var mod = MLib.sMod;
                    var min = MLib.fmin;
                    var max = MLib.fmax;
                    var lerpColor = Color.interpolateInt;
                    var lerp = MLib.lerp;
                    var isNaN = Math.isNaN;
                    var isEven = MLib.isEven;
                    var irnd = Lib.irnd;
                    var int = (v:Int) -> v;
                    var imin = MLib.min;
                    var floor = MLib.floor;
                    var distGx = MathEx.dist;
                    var distBetween = Lib.distance;
                    var dist = MLib.dist2Sq;
                    var deg = MLib.toDeg;
                    var cos = Math.cos;
                    var assetsFxTile6: tool.FxTileCache = Assets.fxTile;
                    var fxLineWhite = assetsFxTile6._fxLineWhite[Std.random(assetsFxTile6._fxLineWhite.length)];
                    var fx = this.lastHeadPos.x;
                    var fy = this.lastHeadPos.y;
                    var tx = this.headNormalSb.x;
                    var ty = this.headNormalSb.y;
                    var c = 11838936;
                    var fxClass = this._level.fx;
                    var clamp = MLib.fclamp;
                    ceil = MLib.ceil;
                    brightnessInt = Color.brightnessInt;
                    atan2 = Math.atan2;
                    abs = MLib.fabs;
                    PIHALF = 1.5707963267948966;
                    PI2 = 6.283185307179586;
                    PI = 3.141592653589793;
                    GRID = 24;
                    var d = sqrt((fx - tx) * (fx - tx) + (fy - ty) * (fy - ty));
                    var ang = atan2(ty - fy, tx - fx);
                    if (d >= 1.0) {
                        p = fxClass.allocMid(fxLineWhite, fx + host.eyeDir * 4.0, fy, (null : { var __alloc: Int; }));
                        var pT: h2d.Tile = p.t;
                        pT.dx = -Std.int(0.0 * pT.width);
                        pT.dy = -Std.int(0.5 * pT.height);
                        p.animXr = 0.0;
                        p.animYr = 0.5;
                        var mixAmount=1.0;var white=16777215;                    var value56: Float = (white >>> 16:UInt);
                        var value57: Float = value56 + (((c >>> 16:UInt)) - value56) * mixAmount;
                        p.r = Std.int((value57 > 0.0 ? value57 + 0.5 : (value57 < 0.0 ? value57 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                    var value58: Float = (white >>> 8 & 255:UInt);
                        var value59: Float = value58 + (((c >>> 8 & 255:UInt)) - value58) * mixAmount;
                        p.g = Std.int((value59 > 0.0 ? value59 + 0.5 : (value59 < 0.0 ? value59 - 0.5 : 0.0))) / 255.0;
                        var white=16777215;                    var value60: Float = (white & 255:UInt);
                        var value61: Float = value60 + (((c & 255 : UInt)) - value60) * mixAmount;
                        p.b = Std.int((value61 > 0.0 ? value61 + 0.5 : (value61 < 0.0 ? value61 - 0.5 : 0.0))) / 255.0;
                        p.rotation = ang;
                        p.setFadeS(0.35, 0.0, 0.1);
                        p.scaleX = 1.8 * d / p.t.width;
                        p.scaleY = 1.0;
                        p.scaleYMul = 0.75;
                        p.set_lifeS(0.0);
                    }
                }
                var wrap = MLib.fwrap;
                var sqrt = Math.sqrt;
                var sin = Math.sin;
                var signMod = MLib.hMod;
                var sign = MLib.sign;
                var round = MLib.round;
                var rnd = Lib.rnd;
                var randRange = MLib.frandRange;
                var rand = MLib.rand;
                var rad = MLib.toRad;
                var rpPower6 = Math.pow;
                var mod = MLib.sMod;
                var min = MLib.fmin;
                var max = MLib.fmax;
                var lerpColor = Color.interpolateInt;
                var lerp = MLib.lerp;
                var isNaN = Math.isNaN;
                var isEven = MLib.isEven;
                var irnd = Lib.irnd;
                var int = (v:Int) -> v;
                var imin = MLib.min;
                var floor = MLib.floor;
                var distGx = MathEx.dist;
                var distBetween = Lib.distance;
                var dist = MLib.dist2Sq;
                var deg = MLib.toDeg;
                var cos = Math.cos;
                var assetsFxTile7: tool.FxTileCache = Assets.fxTile;
                var fxLineWhite = assetsFxTile7._fxLineWhite[Std.random(assetsFxTile7._fxLineWhite.length)];
                var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
                var fxDotWhite3: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
                var lastHeadPosX: Float = this.lastHeadPos.x;
                var lastHeadPosY: Float = this.lastHeadPos.y;
                var tx = this.headNormalSb.x;
                var ty = this.headNormalSb.y;
                var trailColor=0;
                var fx2: Fx = this._level.fx;
                clamp = MLib.fclamp;
                ceil = MLib.ceil;
                brightnessInt = Color.brightnessInt;
                atan2 = Math.atan2;
                abs = MLib.fabs;
                PIHALF = 1.5707963267948966;
                PI2 = 6.283185307179586;
                PI = 3.141592653589793;
                GRID = 24;
                queen = this;
                fxDotWhite = fxDotWhite3;
                var fx = lastHeadPosX;
                var fy = lastHeadPosY;
                var c=trailColor;
                fxClass = fx2;
                var d = sqrt((fx - tx) * (fx - tx) + (fy - ty) * (fy - ty));
                var ang = atan2(ty - fy, tx - fx);
                if (d >= 1.0) {
                    p = fx2.allocBgNormal(fxLineWhite, lastHeadPosX, lastHeadPosY - 3.0, (null : { var __alloc: Int; }));
                    var pT2: h2d.Tile = p.t;
                    pT2.dx = -Std.int(0.0 * pT2.width);
                    pT2.dy = -Std.int(0.5 * pT2.height);
                    p.animXr = 0.0;
                    p.animYr = 0.5;
                    var mixAmount=1.0;var white=16777215;                var value62: Float = (white >>> 16:UInt);
                    var value63: Float = value62 + ((c >>> 16:UInt) - value62) * mixAmount;
                    p.r = Std.int((value63 > 0.0 ? value63 + 0.5 : (value63 < 0.0 ? value63 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var value64: Float = (white >>> 8 & 255:UInt);
                    var value65: Float = value64 + ((c >>> 8 & 255:UInt) - value64) * mixAmount;
                    p.g = Std.int((value65 > 0.0 ? value65 + 0.5 : (value65 < 0.0 ? value65 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var value66: Float = (white & 255:UInt);
                    var value67: Float = value66 + ((c & 255:UInt) - value66) * mixAmount;
                    p.b = Std.int((value67 > 0.0 ? value67 + 0.5 : (value67 < 0.0 ? value67 - 0.5 : 0.0))) / 255.0;
                    p.rotation = ang;
                    p.setFadeS(0.6 * host.spr.alpha, 0.0, 0.3);
                    p.scaleX = 1.5 * d / p.t.width;
                    p.scaleY = 1.5;
                    p.scaleYMul = 0.95;
                    p.set_lifeS(0.0);
                }
                var n5: Int = 1 + ceil(d * 0.1);
                for (i in 0...n5) {
                    var d1: Float = d * i / n5;
                    p = fxClass.allocBgNormal(fxDotWhite, fx + cos(ang)*d1 + rnd(0.0,2.0,true), fy + sin(ang)*d1 - 3.0 + ((rnd(0.0, 2.0, true)) : Float), (null : { var __alloc: Int; }));
                    var mixAmount=1.0;var white=16777215;                var value68: Float = (white >>> 16:UInt);
                    var value69: Float = (c >>> 16:UInt);
                    var value70: Float = value68 + (value69 - value68) * mixAmount;
                    p.r = Std.int((value70 > 0.0 ? value70 + 0.5 : (value70 < 0.0 ? value70 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var value71: Float = (white >>> 8 & 255:UInt);
                    var value72: Float = (c >>> 8 & 255:UInt);
                    var value73: Float = value71 + (value72 - value71) * mixAmount;
                    p.g = Std.int((value73 > 0.0 ? value73 + 0.5 : (value73 < 0.0 ? value73 - 0.5 : 0.0))) / 255.0;
                    var white=16777215;                var value74: Float = (white & 255:UInt);
                    var value75: Float = (c & 255 : UInt);
                    var value76: Float = value74 + (value75 - value74) * mixAmount;
                    p.b = Std.int((value76 > 0.0 ? value76 + 0.5 : (value76 < 0.0 ? value76 - 0.5 : 0.0))) / 255.0;
                    var value77: Float = min(3.0, d1 * 0.7);
                    p.dx = ((Math.cos(ang)) : Float) * value77;
                    p.dy = ((Math.sin(ang)) : Float) * value77;
                    p.gy = -((rnd(0.05, 0.08)) : Float);
                    var rnd7: Float = rnd(0.3, 0.7);
                    p.a = rnd7 * queen.spr.alpha;
                    p.scaleX = p.scaleY = rnd(1.5, 2.5);
                    p.dr = ((rnd(0.0, 0.1, true)) : Float);
                    p.frictX = p.frictY = 0.97;
                    p.rotation = ((rnd(0.0, 6.28)) : Float);
                    p.scaleMul = 0.98;
                    p.set_lifeS(rnd(0.01, 0.05));
                }
            }
            var lastHeadPos3: tool.FPoint = this.lastHeadPos;
            lastHeadPos3.x = this.headNormalSb.x;
            lastHeadPos3.y = this.headNormalSb.y;
        }
    }

    public function eyeShine(c: Int): Void {
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd = Lib.rnd;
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
        var irnd = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxSmallStar: tool.FxTileCache.FxTile = assetsFxTile._fxSmallStar[Std.random(assetsFxTile._fxSmallStar.length)];
        var color: Int = 5311095;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var rtOwner = this;
        var p: HParticle = rtOwner.headPool.alloc(rtOwner.headAddSb, fxSmallStar, rtOwner.eye.x - rtOwner.headAddSb.x, rtOwner.eye.y - rtOwner.headAddSb.y, (null:{var __alloc:Int;}), null);
        var rtMix = 1.0;
        var rtWhitevar77 = 16777215;
        var value: Float = (rtWhitevar77 >>> 16 : UInt);
        var value2: Float = value + ((((color >>> 16 : UInt))) - value) * rtMix;
        p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar96 = 16777215;
        var value3: Float = (rtWhitevar96 >>> 8 & 255 : UInt);
        var value4: Float = value3 + ((((color >>> 8 & 255 : UInt))) - value3) * rtMix;
        p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar115 = 16777215;
        var value5: Float = (rtWhitevar115 & 255 : UInt);
        var value6: Float = value5 + (((color & 255 : UInt)) - value5) * rtMix;
        p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
        p.scaleX = p.scaleY = 0.3;
        p.dr = 0.3;
        p.ds = 0.5;
        p.dsFrict = 0.8;
        p.scaleMul = 0.9;
        p.set_lifeS(1.0);
        p = rtOwner.headPool.alloc(rtOwner.headAddSb, fxSmallStar, rtOwner.eye.x - rtOwner.headAddSb.x, rtOwner.eye.y - rtOwner.headAddSb.y, (null:{var __alloc:Int;}), null);
        var rtMix = 1.0;
        var rtWhitevar157 = 16777215;
        var value7: Float = (rtWhitevar157 >>> 16 : UInt);
        var value8: Float = value7 + ((((color >>> 16 : UInt))) - value7) * rtMix;
        p.r = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar178 = 16777215;
        var value9: Float = (rtWhitevar178 >>> 8 & 255 : UInt);
        var value10: Float = value9 + ((((color >>> 8 & 255 : UInt))) - value9) * rtMix;
        p.g = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar199 = 16777215;
        var value11: Float = (rtWhitevar199 & 255 : UInt);
        var value12: Float = value11 + (((color & 255 : UInt)) - value11) * rtMix;
        p.b = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
        p.scaleX = p.scaleY = 0.3;
        p.dr = -0.1;
        p.ds = 0.4;
        p.dsFrict = 0.8;
        p.scaleMul = 0.9;
        p.set_lifeS(1.0);
    }

    public function _headPartUpdate(p: HParticle): Void {
        var pDx: Float = p.dx;
        var value: Float = -this.dx * 0.4;
        p.dx = pDx + value * super.get_tmod();
        var pDy: Float = p.dy;
        var value2: Float = -this.dy * 0.4;
        p.dy = pDy + value2 * super.get_tmod();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.get_headTracks() != null && !this.cd.fastCheck.exists(-1509949440)) {
            this.headPool.update(super.get_tmod() * 0.5, null);
            var headAddSb: HSpriteBatch = this.headAddSb;
            headAddSb.alpha += (this.spr.alpha - this.headAddSb.alpha) * 0.35;
            var headNormalSb: HSpriteBatch = this.headNormalSb;
            headNormalSb.alpha += (this.spr.alpha - this.headNormalSb.alpha) * 0.35;
        }
        var isInCutScreenPhase: Bool = this.get_isInCutScreenPhase();
        var flag: Bool;
        if (isInCutScreenPhase && this.isInPlaceForCutScreen) {
            var cd2: tool.Cooldown = this.cd;
            var value = 0.12 * this.cd.baseFps;
            isInCutScreenPhase = cd2.fastCheck.exists(1858076672);
            var flag2: Bool;
            if (isInCutScreenPhase) {
                flag2 = true;
            } else {
                cd2._setF(1858076672, value, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            this._level.fx.khRaiseStones(this, (this.cx + this.xr) * 24.0, ((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) + 1) * 24, 100.0, 10197186);
        }
        var flag3: Bool;
        if (super.get_mvWalk().curJump != null || this.cd.fastCheck.exists(-1518338048)) {
            var cd3: tool.Cooldown = this.cd;
            var value = 0.01 * this.cd.baseFps;
            isInCutScreenPhase = cd3.fastCheck.exists(-1507852288);
            var flag4: Bool;
            if (isInCutScreenPhase) {
                flag4 = true;
            } else {
                cd3._setF(-1507852288, value, false);
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var os: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 7628951, 0.75, 0.3);
            isInCutScreenPhase = this.cd.fastCheck.exists(-1518338048);
            if (isInCutScreenPhase) {
                os.dy = 0.5;
            }
        }
        var x: Float;
        var y: Float;
        if (this.grabbedHero != null) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("grabHero");
            var offsetX: Float = cast(inf.props.x, Float) * 24.0;
            var offsetY: Float = cast(inf.props.y, Float) * 24.0;
            var grabbedHero: en.Hero = this.grabbedHero;
            var dir: Int = (-(this.get_handX() < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (grabbedHero.onDirChange != null && grabbedHero.dir != dir) {
                grabbedHero.onDirChange(dir);
            }
            @:bypassAccessor grabbedHero.dir = dir;
            var newPosX: Float = this.get_handX() + this.grabbedHero.dir * offsetX;
            var newPosY: Float = this.get_handY() + offsetY;
            var newCx: Int = Std.int(newPosX / 24.0);
            var newCy: Int = Std.int(newPosY / 24.0);
            var map: LevelMap = this._level.map;
            if (newCx >= 0 && newCx < map.wid && newCy >= 0 && newCy < map.hei) {
                isInCutScreenPhase = map.collisions[newCx + newCy * map.wid] & 1 != 0;
            } else {
                isInCutScreenPhase = true;
            }
            if (!isInCutScreenPhase) {
                this.grabbedHero.cx = newCx;
                this.grabbedHero.cy = newCy;
                this.grabbedHero.xr = (newPosX - this.grabbedHero.cx * 24) / 24.0;
                this.grabbedHero.yr = (newPosY - this.grabbedHero.cy * 24) / 24.0;
            }
        }
        if (this.cd.fastCheck.exists(-1757413376) && !this.cd._hasSetF(-1505755136, 0.04 * this.cd.baseFps, false)) {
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
            var rpPower = Math.pow;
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
            var fx3: Fx = this._level.fx;
            var fxTile: tool.FxTileCache = Assets.fxTile;
            var handX2: Float = this.get_handX();
            var handY2: Float = this.get_handY();
            var lastHandX: Float = this.lastHandX;
            var lastHandY: Float = this.lastHandY;
            var followFunction: ((HParticle) -> Void) = this._trackHand;
                    var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
            var ceil: ((Float) -> Int) = MLib.ceil;
            var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
            var atan2: ((Float, Float) -> Float) = Math.atan2;
            var abs: ((Float) -> Float) = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            var fx: Fx = fx3;
            var handX: Float = handX2;
            var handY: Float = handY2;
            var tracked: en.mob.boss.Queen = this;
            var colorHot: Int = 11158783;
            var colorCold: Int = 8913117;
            var GRID1: Int = 24;
            PI = 3.1416;
            var d: Float = sqrt((lastHandX - handX) * (lastHandX - handX) + (lastHandY - handY) * (lastHandY - handY));
            var ang: Float = atan2(handY - lastHandY, handX - lastHandX);
            var minDist: Int = 5;
            var n: Int = ceil(d / minDist);
            var step: Float = 1.0 / n;
            var realDist: Float = d / n;
            var rpCount = 2;
            var i: Int = 0;
            var lifeS: Float;
            var p: HParticle;
            while (i < rpCount) {
                i++;
                lifeS = 0.15;
                p = fx.allocTopNormal(fx.getTile("fxBlurrySmoke"), handX + rnd(0.0, 3.0, true), handY + rnd(0.0, 3.0, true), (null : { var __alloc: Int; }));
                var pT: h2d.Tile = p.t;
                pT.dx = -Std.int(0.5 * pT.width);
                pT.dy = -Std.int(0.5 * pT.height);
                p.animXr = 0.5;
                p.animYr = 0.5;
                var rtChannelWeight161: Float = 1.0;
                var value2: Float = (((16777215 : UInt) >>> 16) : UInt);
                var value3: Float = ((((0 : UInt) >>> 16) : UInt) - value2) * rtChannelWeight161;
                var value4: Float = value2 + value3;
                p.r = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
                var value5: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value6: Float = value5 + ((((0 : UInt) >>> 8 & 255) : UInt) - value5) * rtChannelWeight161;
                p.g = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
                var value7: Float = (((16777215 : UInt) & 255) : UInt);
                var value8: Float = ((((0 : UInt) & 255) : UInt) - value7) * rtChannelWeight161;
                var value9: Float = value7 + value8;
                p.b = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
                p.rotation = rnd(0.0, PI, true);
                p.setFadeS(1.0, 0.0, lifeS);
                p.scaleX = rnd(0.2, 0.3);
                p.scaleY = rnd(0.2, 0.3);
                p.scaleYMul = 0.98;
                p.set_lifeS(0.0);
                p.data0 = 1.0;
                p.set_lifeS(lifeS);
                p.userData = tracked;
                p.onUpdate = followFunction;
            }
            n = 1;
            i = 0;
            while (i < n) {
                i++;
                lifeS = 0.1;
                p = fx.allocTop(fx.getTile("fxGlowWhite"), handX, handY, (null : { var __alloc: Int; }));
                var pT2: h2d.Tile = p.t;
                pT2.dx = -Std.int(0.5 * pT2.width);
                pT2.dy = -Std.int(0.5 * pT2.height);
                p.animXr = 0.5;
                p.animYr = 0.5;
                var rtChannelWeight207: Float = 1.0;
                var value10: Float = (((16777215 : UInt) >>> 16) : UInt);
                var value11: Float = (((colorHot >>> 16) : UInt) - value10) * rtChannelWeight207;
                var value12: Float = value10 + value11;
                p.r = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
                var value13: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value14: Float = value13 + (((colorHot >>> 8 & 255) : UInt) - value13) * rtChannelWeight207;
                p.g = Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) / 255.0;
                var value15: Float = (((16777215 : UInt) & 255) : UInt);
                var value16: Float = (((colorHot & 255) : UInt) - value15) * rtChannelWeight207;
                var value17: Float = value15 + value16;
                p.b = Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(0.4, 0.0, lifeS);
                p.scaleX = p.scaleY = 0.1;
                p.scaleMul = 0.98;
                p.set_lifeS(0.0);
                p.data0 = 1.0;
                p.set_lifeS(lifeS);
                p.userData = tracked;
                p.onUpdate = followFunction;
            }
            n = 1;
            i = 0;
            while (i < n) {
                i++;
                lifeS = 0.1;
                p = fx.allocTop(fx.getTile("fxSmallStar"), handX, handY, (null : { var __alloc: Int; }));
                var pT3: h2d.Tile = p.t;
                pT3.dx = -Std.int(0.5 * pT3.width);
                pT3.dy = -Std.int(0.5 * pT3.height);
                p.animXr = 0.5;
                p.animYr = 0.5;
                var rtChannelWeight251: Float = 1.0;
                var value18: Float = (((16777215 : UInt) >>> 16) : UInt);
                var value19: Float = (((colorHot >>> 16) : UInt) - value18) * rtChannelWeight251;
                var value20: Float = value18 + value19;
                p.r = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) / 255.0;
                var value21: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value22: Float = value21 + (((colorHot >>> 8 & 255) : UInt) - value21) * rtChannelWeight251;
                p.g = Std.int((value22 > 0.0 ? value22 + 0.5 : (value22 < 0.0 ? value22 - 0.5 : 0.0))) / 255.0;
                var value23: Float = (((16777215 : UInt) & 255) : UInt);
                var value24: Float = (((colorHot & 255) : UInt) - value23) * rtChannelWeight251;
                var value25: Float = value23 + value24;
                p.b = Std.int((value25 > 0.0 ? value25 + 0.5 : (value25 < 0.0 ? value25 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(1.0, 0.0, lifeS);
                p.scaleX = p.scaleY = 1.0;
                p.scaleMul = 0.98;
                p.set_lifeS(0.0);
                p.data0 = 1.0;
                p.set_lifeS(lifeS);
                p.userData = tracked;
                p.onUpdate = followFunction;
            }
            if (d > 1.0) {
                minDist = 5;
                n = ceil(d / minDist);
                var value26: Float = 1.0 / n;
                realDist = d / n;
                for (i in 0...n) {
                    x = lerp(lastHandX, handX, value26 * i);
                    y = lerp(lastHandY, handY, value26 * i);
                    lifeS = 0.4 + 0.15 * i * value26;
                    p = fx.allocTopNormal(fx.getTile("fxBlurrySmoke"), x, y, (null : { var __alloc: Int; }));
                    var pT4: h2d.Tile = p.t;
                    pT4.dx = -Std.int(0.5 * pT4.width);
                    pT4.dy = -Std.int(0.5 * pT4.height);
                    p.animXr = 0.5;
                    p.animYr = 0.5;
                    var rtChannelWeight300: Float = 1.0;
                    var value27: Float = (((16777215 : UInt) >>> 16) : UInt);
                    var value28: Float = ((((0 : UInt) >>> 16) : UInt) - value27) * rtChannelWeight300;
                    var value29: Float = value27 + value28;
                    p.r = Std.int((value29 > 0.0 ? value29 + 0.5 : (value29 < 0.0 ? value29 - 0.5 : 0.0))) / 255.0;
                    var value30: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                    var value31: Float = value30 + ((((0 : UInt) >>> 8 & 255) : UInt) - value30) * rtChannelWeight300;
                    p.g = Std.int((value31 > 0.0 ? value31 + 0.5 : (value31 < 0.0 ? value31 - 0.5 : 0.0))) / 255.0;
                    var value32: Float = (((16777215 : UInt) & 255) : UInt);
                    var value33: Float = ((((0 : UInt) & 255) : UInt) - value32) * rtChannelWeight300;
                    var value34: Float = value32 + value33;
                    p.b = Std.int((value34 > 0.0 ? value34 + 0.5 : (value34 < 0.0 ? value34 - 0.5 : 0.0))) / 255.0;
                    p.rotation = rnd(0.0, PI, true);
                    p.setFadeS(1.0, 0.0, lifeS);
                    p.scaleX = 0.25;
                    p.scaleY = 0.25;
                    p.scaleYMul = 0.98;
                    p.set_lifeS(0.0);
                }
                n = ceil(d / (cast 10));
                step = 1.0 / n;
                realDist = d / n;
                for (i in 0...n) {
                    x = lerp(lastHandX, handX, step * i);
                    y = lerp(lastHandY, handY, step * i);
                    lifeS = 0.3 + 0.1 * i * step;
                    p = fx.allocTop(fx.getTile("fxLineWhite"), x, y, (null : { var __alloc: Int; }));
                    var pT5: h2d.Tile = p.t;
                    pT5.dx = -Std.int(0.0 * pT5.width);
                    pT5.dy = -Std.int(0.5 * pT5.height);
                    p.animXr = 0.0;
                    p.animYr = 0.5;
                    p.colorAnimS(colorHot, colorCold, lifeS * 2.0);
                    p.rotation = ang;
                    p.setFadeS(0.6, 0.0, lifeS);
                    var pT6: h2d.Tile = p.t;
                    p.scaleX = 1.55 * realDist / p.t.width;
                    p.scaleY = 1.0;
                    p.set_lifeS(0.0);
                }
            }
            this.lastHandX = this.get_handX();
            this.lastHandY = this.get_handY();
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        super.bump(dx, dy, ignoreResist);
        this.preventFallingFromBump = false;
    }

    public override function fixedUpdate(): Void {
        if (this.preventFallingFromBump && super.get_pf() != null && this.bdx != 0.0) {
            var accu: Float = this.dx + this.bdx;
            var futurX: Float = (this.cx + this.xr) * 24.0 + accu * 24.0;
            var xMin: Int = (super.get_pf().left + 1) * 24;
            var pf: Platform = super.get_pf();
            var xMax: Int = (pf.left + pf.wid - 1) * 24;
            if (xMin >= futurX) {
                this.bdx = 0.0;
            } else {
                if (futurX >= xMax) {
                    this.bdx = 0.0;
                }
            }
        }
        super.fixedUpdate();
        if (super.get_mvWalk().curJump != null) {
            if (this.affects[15].length > 0 && !this.cd.fastCheck.exists(-1512046592)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(-1512046592, 0.5 * this.cd.baseFps, false);
            }
        }
        if (!pr.Game.ME.hasCinematic() && this.grabbedHero != null && (this.throwHeroSkill == null || !(0.0 < this.throwHeroSkill.chargeF))) {
            this.releaseGrabbedHero();
        }
        var flag: Bool;
        if (this.get_isInCutScreenPhase() && this.lastCutReady && this.nemesisTarget != null) {
            var nemesisTarget: Entity = this.nemesisTarget;
            var safeSpotCenterX: Float = this.safeSpot.centerX;
            var safeSpotCenterY: Float = this.safeSpot.centerY;
            var value: Float = (nemesisTarget.cx + nemesisTarget.xr) * 24.0;
            var value2: Float = (nemesisTarget.cy + nemesisTarget.yr) * 24.0 - nemesisTarget.hei * 0.5;
            flag = Math.sqrt((value - safeSpotCenterX) * (value - safeSpotCenterX) + (value2 - safeSpotCenterY) * (value2 - safeSpotCenterY)) <= this.nemesisTarget.radius * 2.0;
        } else {
            flag = false;
        }
        if (flag) {
            this.lastCutReady = false;
            this.delayer.modifyDelayF("cutScreen", -this.delayer.getNextDelayF("cutScreen"));
        }
        if (super.getCurFallHeight() >= 1.0 && this.attackReceivedMemory.fall >= this.maxFallBeforeTp && !this.get_isInCutScreenPhase()) {
            var attackReceivedMemory: { var fall: Int; var grenade: Int; var melee: Int; var other: Int; var pet: Int; var ranged: Int; var turret: Int; var zone: Int; } = this.attackReceivedMemory;
            attackReceivedMemory.fall -= Std.random(this.maxFallLeniency + 1);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-1524629504, 1.0, false);
            this.fallTpSkill.prepare(null);
        }
    }

    public function fxSplitScreen(line: { var angle: Float; var centerX: Float; var centerY: Float; var isActive: Bool; }): Void {
        var fxQueen: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxQueen);
        if (fxQueen != null) {
            var wrap = MLib.fwrap;
            var sqrt = Math.sqrt;
            var sin = Math.sin;
            var signMod = MLib.hMod;
            var sign = MLib.sign;
            var round = MLib.round;
            var rnd = Lib.rnd;
            var randRange = MLib.frandRange;
            var rand = MLib.rand;
            var rad = MLib.toRad;
            var pow = Math.pow;
            var mod = MLib.sMod;
            var min = MLib.fmin;
            var max = MLib.fmax;
            var lerpColor = Color.interpolateInt;
            var lerp = MLib.lerp;
            var isNaN = Math.isNaN;
            var isEven = MLib.isEven;
            var irnd = Lib.irnd;
            var int: ((Int) -> Int) = (v) -> v;
            var imin = MLib.min;
            var floor = MLib.floor;
            var distGx = MathEx.dist;
            var distBetween = Lib.distance;
            var dist = MLib.dist2Sq;
            var deg = MLib.toDeg;
            var cos = Math.cos;
            var fx: Fx = this._level.fx;
            var fxTile: tool.FxTileCache = Assets.fxTile;
            var sbQueenFx: HSpriteBatch = this.sbQueenFx;
            var whitePixel: h2d.Tile = h2d.Tile.fromColor(16777215, 10, 10, cast 1, null);
            var x: Float = line.centerX;
            var y: Float = line.centerY;
            var angle: Float = line.angle;
            var clamp = MLib.fclamp;
            var ceil = MLib.ceil;
            var brightnessInt = Color.brightnessInt;
            var atan2 = Math.atan2;
            var abs = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            GRID = 24;
            var thickness: Int = 3;
            var colorLine: Int = 16753413;
            var alpha: Int = 1;
            var duration: Float = 0.5;
            var redValue: Float = cos(angle) * 0.5 + 0.5;
            var greenValue: Float = sin(angle) * 0.5 + 0.5;
            var p: HParticle = fx.allocExternal(fx.topDisplaceSb, fx.getDisplaceTile("whitePixel"), x, y, (null : { var __alloc: Int; }));
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 1.0;
            p.animYr = 0.5;
            p.rotation = angle + 1.5708;
            p.scaleX = 2000.0;
            p.scaleY = 2000.0;
            p.setFadeS(alpha, 0.05, duration - 0.15);
            p.r = redValue;
            p.g = greenValue;
            p.b = 0.5;
            p.set_lifeS(duration);
            p = fx.allocExternal(fx.topDisplaceSb, fx.getDisplaceTile("whitePixel"), x, y, (null : { var __alloc: Int; }));
            var pT2: h2d.Tile = p.t;
            pT2.dx = -Std.int(0.0 * pT2.width);
            pT2.dy = -Std.int(0.5 * pT2.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            p.rotation = angle + 1.5708;
            p.scaleX = 2000.0;
            p.scaleY = 2000.0;
            p.setFadeS(alpha, 0.05, duration - 0.15);
            p.r = 1.0 - redValue;
            p.g = 1.0 - greenValue;
            p.b = 0.5;
            p.set_lifeS(duration);
            var tile: tool.FxTileCache.FxTile = fx.makeFxTile(fxQueen.getTileRandom("fxMassiveCut", (null : Null<Float>), (null : Null<Float>), null, null), null);
            p = fx.allocExternal(sbQueenFx, tile, x, y, true, null);
            var pT3: h2d.Tile = p.t;
            pT3.dx = -Std.int(0.5 * pT3.width);
            pT3.dy = -Std.int(0.5 * pT3.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            p.rotation = angle;
            p.playAnimAndKill(fxQueen, "fxMassiveCut", 1.5);
            p.set_lifeS(3.0);
            p.a = 1.0;
        }
    }

    public override function applyAttackResult(atk: tool.atk.AttackData): Void {
        if (atk.hasTag(18) && !this.get_isInCutScreenPhase() && this.cd.fastCheck.exists(35651584) && !super.hasSkillCharging() && this.groundStompAnswerAtk != null) {
            super.queueAttack(this.groundStompAnswerAtk, false, null);
            return;
        }
        super.applyAttackResult(atk);
        var flag: Bool;
        if (atk.hitResult == HitResult.Block && super.isChargingSkill("parry") && !atk.hasTag(7) && (atk.hasTag(18) || atk.source != null && Std.is(atk.source, en.Hero) && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29))) {
            var atkSource: Entity = atk.source;
            flag = atkSource.life > 0 && !atkSource.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            super.popText(GetText.inlineL113(Lang.t, "Parade !", null), 65535);
#if deadcells_windows
            pr.ChromaEffectPlayer.instance().play(chroma.effects.ChromaEffectList.cellCollectEffect);
#end
            var hero: en.Hero;
            var setHeroStun: ((Float) -> Void) = (duration) -> this._level.game.hero.setAffectS(8, duration);
            var setStunFn: ((Float) -> Void) = setHeroStun;
            var onJumpEnd: (Void -> Void) = function() {
        var gameHero: en.Hero = this._level.game.hero;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        if (this.parryCounterAtk != null) {
            this.queueAttack(this.parryCounterAtk, false, null);
        }
    };
            var chainWithStrike: (Void -> Void) = () -> {
        var dir3: Int;
        var gameHero: en.Hero = this._level.game.hero;
        var gameHero2: Entity = this._level.game.hero;
        var value: Float = (gameHero.cx + gameHero.xr) * 24.0;
        if (gameHero2 == null) {
            dir3 = this.dir;
        } else {
            var value2: Float = this.cx + this.xr;
            dir3 = ((gameHero2.cx + gameHero2.xr) * 24.0 < value2 * 24.0 ? -1 : 1);
        }
        var propsDistance: Float = cast(this.getOldSkillInfos("parryCounterAtk").props.distance, Float);
        var targetX: Float = value + dir3 * propsDistance * 24.0;
        this.disableRepellingForS(0.5, null);
        this.dashTo(targetX);
        this.get_mvWalk().onEndJump = onJumpEnd;
        return;
    };
            var delayFn: (Void -> Void) = chainWithStrike;
            if (atk != null && this._level.game.hero != null && setHeroStun != null && chainWithStrike != null) {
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
                var rtParticlePow = Math.pow;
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
                hero = this._level.game.hero;
                var createOnion = tool.OnionSkin.fromEntity;
                var slowMo = Boot.ME.slowMo;
                var secToFrames: ((Float) -> Float) = Const.secToFrames;
                var framesToSec = Const.framesToSec;
                var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
                var ceil: ((Float) -> Int) = MLib.ceil;
                var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
                var atan2: ((Float, Float) -> Float) = Math.atan2;
                var abs: ((Float) -> Float) = MLib.fabs;
                var PIHALF: Float = 1.5707963267948966;
                var PI2: Float = 6.283185307179586;
                var PI: Float = 3.141592653589793;
                var GRID: Int = 24;
                var self: en.mob.boss.Queen = this;
                var inf: Rows.MobSkillRow;
                inf = self.parrySkillInf;
                var play: AnimManager;
                play = self.spr.get_anim().play("idleDEFENSEParry", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 0.75;
                }
                self.recoil(atk.dirSourceToTarget() * 7);
                self.parrySkill.playHitSfx(null, null);
                var dmgRatio: Null<Float>;
                dmgRatio = inf.props.frict;
                var heroController: tool.Controller.ControllerAccess;
                heroController = hero.controller;
                var clamp2: Float;
                clamp2 = clamp(cast(dmgRatio, Float) * 4.0, 0.2, 1.0);
                var value3: Float;
                value3 = max(cast(dmgRatio, Float) * 2.0, 0.15);
                if (heroController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && heroController.parent.gc != null) {
                    heroController.parent.gc.rumble(clamp2, value3);
                }
                self._level.fx.frontShieldHit(this, 6921449);
                self._level.fx.hitLines((self.cx + self.xr) * 24.0, (self.cy + self.yr) * 24.0 - self.hei * 0.5, self.dir, 16777215, null);
                var prctPerFrame: Float;
                prctPerFrame = 1.0 / hero.spr.group.frames.length;
                var stack: AnimInstance;
                stack = hero.spr.get_anim().setPlayRatio(hero.spr.get_anim().getPlayRatio() + prctPerFrame).stack[0];
                var frame: Int = stack.frames[(stack.reverse ? stack.frames.length - 1 - stack.animCursor : stack.animCursor)];
                if (stack.spr.get_anim().onEnterFrame != null && stack.lastFrame != frame) {
                    stack.spr.get_anim().onEnterFrame(frame);
                }
                if (stack.spr.groupName != stack.group) {
                    stack.spr.set(null, stack.group, frame);
                } else {
                    if (stack.spr.frame != frame) {
                        stack.spr.setFrame(frame);
                    }
                }
                stack.lastFrame = frame;
                hero.spr.get_anim().suspendForF(secToFrames(cast(inf.props.lock, Float) * 0.5));
                var dir4: Int = (hero == null ? self.dir : ((hero.cx + hero.xr) * 24.0 < (self.cx + self.xr) * 24.0 ? -1 : 1));
                hero.bump(dir4 * cast(inf.props.bump, Float), 0.0, null);
                hero.unlockControls();
                setHeroStun(cast(inf.props.lock, Float));
                self.parrySkill.interrupt();
                self.parryCounterAtk.prepareOnOwnerTarget(null, null);
            }
        }
    }

    public function setHeadPosition(direction: en.mob.boss.HeadPosition, duration: Float): Void {
        var _tween: Tween;
        switch (direction) {
            case Normal:
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetX;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetX = cast(_setV, Float);
                }, null, 0.0, duration * 1000.0);
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetY;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetY = cast(_setV, Float);
                }, null, 0.0, duration * 1000.0);
            case LookingUpRight:
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetX;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetX = cast(_setV, Float);
                }, null, 3.0, duration * 1000.0);
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetY;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetY = cast(_setV, Float);
                }, null, -2.0, duration * 1000.0);
            case LookingUpLeft:
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetX;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetX = cast(_setV, Float);
                }, null, -3.0, duration * 1000.0);
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetY;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetY = cast(_setV, Float);
                }, null, -3.0, duration * 1000.0);
            case LookingDownLeft:
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetX;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetX = cast(_setV, Float);
                }, null, -2.5, duration * 1000.0);
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                    return this.eyeOffsetY;
                }, function(_setV: Dynamic): Void {
                    this.eyeOffsetY = cast(_setV, Float);
                }, null, 2.5, duration * 1000.0);
        }
    }

    public override function getDiminishingFactor(key: Int, fullPowerUses: Int, absoluteMaxUses: Int, overrideResetTime: Null<Float>): Float {
        if (key == 62) {
            var n: Int = Std.int(fullPowerUses * 0.5);
            fullPowerUses = n;
            if (n == 0) {
                fullPowerUses = 1;
            }
            var n2: Int = Std.int(absoluteMaxUses * 0.5);
            absoluteMaxUses = n2;
            if (n2 == 0) {
                absoluteMaxUses = 1;
            }
        }
        return super.getDiminishingFactor(key, fullPowerUses, absoluteMaxUses, overrideResetTime);
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        this.bossRushModifiers.enabled = true;
        if (bossRushProps.extraAtk != null) {
            this.bossRushModifiers.sliceOnEverySwordHit = cast(bossRushProps.extraAtk, Bool);
        }
        if (bossRushProps.cd != null) {
            this.bossRushModifiers.slicePhaseCdMul = cast(bossRushProps.cd, Float);
        }
        if (bossRushProps.invincibility != null) {
            this.bossRushModifiers.invincibilityOnSlicePhase = cast(bossRushProps.invincibility, Bool);
        }
        if (bossRushProps.mul != null) {
            this.bossRushModifiers.sliceDamageMul = cast(bossRushProps.mul, Float);
        }
        super.initLife(this.maxLife * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        super.setColorMap("Queen", "bossRushHard", null);
    }

    public override function giveHeadFeedback(headItem: String): Void {
        var ii: tool.InventItem = tool.InventItem.fromItem(headItem, null);
        ii.affixes.push("BlueprintOnPick");
        this._level.game.endGameLoots.push(LootType.InvItem(ii));
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Queen.__eclids;
    }
}
