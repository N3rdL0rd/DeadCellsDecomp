// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Delayer;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_14596 {
    Ctx(arg0: en.mob.boss.Dooku, arg1: GameCinematic);
}

enum __ClosureCtx_14608 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.boss.Dooku, arg3: Float, arg4: Null<Float>, arg5: Int);
}

enum __ClosureCtx_14610 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.boss.Dooku);
}

enum __ClosureCtx_14614 {
    Ctx(arg0: en.mob.boss.Dooku, arg1: tool.skill.OldMobSkill);
}

enum __ClosureCtx_14616 {
    Ctx(arg0: en.mob.boss.Dooku, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill, arg3: Float, arg4: Null<Float>, arg5: Int);
}

enum __ClosureCtx_14619 {
    Ctx(arg0: en.mob.boss.Dooku, arg1: Float);
}

enum __ClosureCtx_14621 {
    Ctx(arg0: en.mob.boss.Dooku, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_14625 {
    Ctx(arg0: en.mob.boss.Dooku, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill, arg3: Array<Int>);
}

enum __ClosureCtx_14637 {
    Ctx(arg0: en.mob.boss.Dooku, arg1: tool.skill.OldMobSkill, arg2: Array<Int>);
}

enum __ClosureCtx_14651 {
    Ctx(arg0: String, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: en.mob.boss.Dooku);
}

enum __ClosureCtx_14653 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.boss.Dooku);
}

class Dooku extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.Dooku);
    public static var __eclids: Array<Int> = [35699, 44161, 32068, 38538];

    public var manager: en.DookuManager;
    public var started: Bool;
    public var tcx: Int;
    public var tcy: Int;
    public var roomMiddle: tool.CPoint;
    public var lockedDir: Int;
    public var shootGrid: Array<Null<Bool>>;
    public var shootGridWid: Int;
    public var shootGridHei: Int;
    public var shootGridPatterns: RandDeck;
    public var startWithOffset: Bool;
    public var battleZoneWid: Int;
    public var battleZoneLeftX: Null<Float>;
    public var battleZoneGroundY: Null<Float>;
    public var magmaBall: Array<Null<Bool>>;
    public var magmaBallWid: Int;
    public var magmaBallHei: Int;
    public var magmaBallPatterns: RandDeck;
    public var grabbedHero: en.Hero;
    public var grabAtkFx: HParticle;
    public var shootAngInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var curAction: en.mob.boss.DookuAction;
    public var nextAnticipatedAttack: en.mob.boss.DookuAction;
    public var forcedNextAttack: en.mob.boss.DookuAction;
    public var phaseActions: Array<RandDeck>;
    public var lastAction: en.mob.boss.DookuAction;
    public var speedMultiplier: Float;
    public var levelUptauntsBourvil: Array<String>;
    public var levelUptauntsDooku: Array<String>;
    public var levelUptaunts: Array<String>;
    public var inCombatTauntsBourvil: Array<String>;
    public var inCombatTauntsDooku: Array<String>;
    public var inCombatTaunts: Array<String>;
    public var hitByCatTaunts: Array<String>;
    public var playerUseBatVolleyTaunts: Array<String>;
    public var hitVampireKillerAsBourvilTaunts: Array<String>;
    public var hitVampireKillerAsAnyTaunts: Array<String>;
    public var deathTauntsBourvil: Array<String>;
    public var deathTauntsAlucard: Array<String>;
    public var scarf: tool.ScarfSegment.ScarfManager;
    public var sbDookuFx: HSpriteBatch;
    public var sbDookuFxAdd: HSpriteBatch;
    public var atkFx: HParticle;
    public var grabFxAlpha: Tween;
    public var bossRushModifiers: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.atkFx = null;
        this.curAction = en.mob.boss.DookuAction.Idle;
        this.grabAtkFx = null;
        this.grabbedHero = null;
        this.startWithOffset = false;
        this.started = false;
        if (lvl.game.isBossRush()) {
            dmgTier = Cdb.getMobTier("TopClockTower", lvl.game.user.br_numActivated());
            lifeTier = Cdb.getMobTier("TopClockTower", lvl.game.user.br_numActivated(), true);
        }
        super(lvl, x, y, "Dooku", dmgTier, lifeTier);
        this.hei = 111.60000000000001;
        this.radius = 36.0;
        super.setAffectResist(15, 0.66);
        super.setAffectResist(23, 0.7);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 0.8);
        super.setAffectResist(89, 0.45);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.25);
        super.setAffectResist(91, 0.35);
        super.setAffectResist(9, 1.0);
        this.lootDropDelay = 0.8;
        this.bossLevel = 1;
        this.tcx = this.tcy = -1;
        this.offsetCamY = -96;
        this.useRectHitbox = true;
        this.allowHitOverlapAnims = false;
        this.disableDeathSplatter = true;
        this.bossRushModifiers = { enabled: false, lockMul: 0.0, batSpeedMul: 3.0, projectileTags: [7], magmaBallCd: 0.0, magmaBallSpeed: 0.0, magmaBallDelay: 0.0, fireBallAdditionalDelay: 0.4 };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Dooku {
        var e: en.mob.boss.Dooku = new en.mob.boss.Dooku(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.speedMultiplier = 0.75;
        super.init();
        if (this.manager == null) {
            this.manager = (pr.Level.inlineL41(this._level.entitiesByClass, 23126) : Array<en.DookuManager>)[0];
        }
        this._level.fx.gravityFactor = 1.0;
        var var13: Room;
        if (this._level == null) {
            var13 = null;
        } else {
            var var14: LevelMap = (this._level == null ? null : this._level.map);
            var13 = var14.getRoomAt(this.cx, this.cy);
        }
        var middleM: Marker = var13.getMarker("CustomSpot", "middle", false);
        if (middleM != null) {
            this.roomMiddle = new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + middleM.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + middleM.cy);
        }
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.8, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.45, cond: null });
        if (this.phaseActions == null) {
            this.phaseActions = ([] : Array<RandDeck>);
            var phase1Action: RandDeck = new RandDeck(null);
            phase1Action.push(en.mob.boss.DookuAction.ShootGrid);
            phase1Action.push(en.mob.boss.DookuAction.MagmaBall);
            phase1Action.push(en.mob.boss.DookuAction.Cc);
            phase1Action.shuffle();
            this.phaseActions.push(phase1Action);
            var phase2Action: RandDeck = new RandDeck(null);
            phase2Action.push(en.mob.boss.DookuAction.MagmaBall);
            phase2Action.push(en.mob.boss.DookuAction.Cc);
            phase2Action.push(en.mob.boss.DookuAction.Grab);
            phase2Action.push(en.mob.boss.DookuAction.ShootAng);
            phase2Action.shuffle();
            this.phaseActions.push(phase2Action);
            var phase3Action: RandDeck = new RandDeck(null);
            phase3Action.push(en.mob.boss.DookuAction.MagmaBall);
            phase3Action.push(en.mob.boss.DookuAction.Cc);
            phase3Action.push(en.mob.boss.DookuAction.Grab);
            phase3Action.push(en.mob.boss.DookuAction.ShootAng);
            phase3Action.push(en.mob.boss.DookuAction.GroundPillar);
            phase3Action.shuffle();
            this.phaseActions.push(phase3Action);
        }
        this.resetPatterns();
        this.initPatterns("shootGrid", 2, this.shootGridPatterns);
        this.initPatterns("magmaBall", 1, this.magmaBallPatterns);
        var var131: Room;
        if (this._level == null) {
            var131 = null;
        } else {
            var var133: LevelMap = (this._level == null ? null : this._level.map);
            var131 = var133.getRoomAt(this.cx, this.cy);
        }
        var battleZone: Marker = var131.getMarker("CustomSpot", "battleZone", false);
        if (battleZone != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(180355072, 99999.0 * this.cd.baseFps, false);
            this.battleZoneWid = battleZone.width;
            var var164: Room;
            if (this._level == null) {
                var164 = null;
            } else {
                var var166: LevelMap = (this._level == null ? null : this._level.map);
                var164 = var166.getRoomAt(this.cx, this.cy);
            }
            this.battleZoneLeftX = (var164.x + battleZone.cx : Float);
            var var175: Room;
            if (this._level == null) {
                var175 = null;
            } else {
                var var177: LevelMap = (this._level == null ? null : this._level.map);
                var175 = var177.getRoomAt(this.cx, this.cy);
            }
            this.battleZoneGroundY = (var175.y + battleZone.cy + battleZone.height - 1 : Float);
        }
        this.levelUptauntsBourvil = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_1 || Dooku phase Up taunt vs Bourvil 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_2 || Dooku phase Up taunt vs Bourvil 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_3 || Dooku phase Up taunt vs Bourvil 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_4 || Dooku phase Up taunt vs Bourvil 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_5 || Dooku phase Up taunt vs Bourvil 5", null)];
        this.levelUptauntsDooku = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_DOOKU_1 || Dooku phase Up taunt vs Dooku 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_DOOKU_2 || Dooku phase Up taunt vs Dooku 2", null)];
        this.levelUptaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_1 || Dooku taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_2 || Dooku taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_3 || Dooku taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_4 || Dooku taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_5 || Dooku taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_6 || Dooku taunt 6", null)];
        this.inCombatTauntsBourvil = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_1 || Dooku vs bourvil in combat taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_2 || Dooku vs bourvil in combat taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_3 || Dooku vs bourvil in combat taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_4 || Dooku vs bourvil in combat taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_5 || Dooku vs bourvil in combat taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_6 || Dooku vs bourvil in combat taunt 6", null)];
        this.inCombatTauntsDooku = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_1 || Dooku vs Dooku in combat taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_2 || Dooku vs Dooku in combat taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_3 || Dooku vs Dooku in combat taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_4 || Dooku vs Dooku in combat taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_5 || Dooku vs Dooku in combat taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_6 || Dooku vs Dooku in combat taunt 6", null)];
        this.inCombatTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_1 || Dooku vs any in combat taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_2 || Dooku vs any in combat taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_3 || Dooku vs any in combat taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_4 || Dooku vs any in combat taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_5 || Dooku vs any in combat taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_6 || Dooku vs any in combat taunt 6", null)];
        this.hitByCatTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_1 || Dooku hit by cat reaction 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_2 || Dooku hit by cat reaction 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_3 || Dooku hit by cat reaction 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_4 || Dooku hit by cat reaction 4", null)];
        this.playerUseBatVolleyTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_1 || Dooku vs hero use bat volley 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_2 || Dooku vs hero use bat volley 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_3 || Dooku vs hero use bat volley 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_4 || Dooku vs hero use bat volley 4", null)];
        this.hitVampireKillerAsBourvilTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_1 || Dooku hit by vampire killer as bourvil 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_2 || Dooku hit by vampire killer as bourvil 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_3 || Dooku hit by vampire killer as bourvil 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_4 || Dooku hit by vampire killer as bourvil 4", null)];
        this.hitVampireKillerAsAnyTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_1 || Dooku hit by vampire killer as any 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_2 || Dooku hit by vampire killer as any 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_3 || Dooku hit by vampire killer as any 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_4 || Dooku hit by vampire killer as any 4", null)];
        this.deathTauntsBourvil = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_1 || Dooku kill bourvil 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_2 || Dooku kill bourvil 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_3 || Dooku kill bourvil 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_4 || Dooku kill bourvil 4", null)];
        this.deathTauntsAlucard = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_1 || Dooku kill ALUCARD 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_2 || Dooku kill ALUCARD 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_3 || Dooku kill ALUCARD 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_4 || Dooku kill ALUCARD 4", null)];
        this.lastAction = en.mob.boss.DookuAction.Teleport;
        this.nextAnticipatedAttack = en.mob.boss.DookuAction.ShootGrid;
        this.defeatAchievement = EAchievement.FIGHT_BEAT_DOOKU;
        if (this._level.game.isBossRush()) {
            var id2: String = (this._level.game.bossRush.currentBossRushData.bossData : Data.BossRush_bosses).boss.id;
            if (id2 == "DookuBeast") {
                this.destroy();
            } else {
                this._level.game.bossRush.registerBoss(this);
            }
        }
    }


    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_016.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_017.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_018.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_019.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DookuHumanoid.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DookuHumanoid0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("DookuHumanoid", "default", null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> true);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        if (this.sbDookuFx != null) {
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            if (sbDookuFx2 != null && sbDookuFx2.parent != null) {
                sbDookuFx2.parent.removeChild(sbDookuFx2);
            }
        }
        if (this.sbDookuFxAdd != null) {
            var sbDookuFxAdd2: HSpriteBatch = this.sbDookuFxAdd;
            if (sbDookuFxAdd2 != null && sbDookuFxAdd2.parent != null) {
                sbDookuFxAdd2.parent.removeChild(sbDookuFxAdd2);
            }
        }
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        if (fxDooku != null) {
            if (fxDooku.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbDookuFx = new HSpriteBatch(fxDooku.pages[0], null);
            this.sbDookuFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbDookuFx, Const.DP_FOREGROUND_FX);
            if (fxDooku.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbDookuFxAdd = new HSpriteBatch(fxDooku.pages[0], null);
            this.sbDookuFxAdd.hasRotationScale = true;
            this.sbDookuFxAdd.blendMode = h2d.BlendMode.Add;
            this._level.scroller.addChildAt(this.sbDookuFxAdd, Const.DP_FOREGROUND_FX);
        }
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/DookuHumanoid_tracks.json", hxd.res.Resource); }));
        this.initScarf();
        if (!this.started) {
            this.visible = false;
            this.spr.set_visible(false);
            this.setAffectS(21, 99999.0);
            this.setAffectS(18, 99999.0);
            this.setAffectS(5, 99999.0);
            this.ignoreDetection = true;
        }
    }

    public function initScarf(): Void {
        if (this.scarf != null) {
            this.scarf.dispose();
        }
        this.scarf = tool.ScarfSegment.ScarfManager.create(this, "DookuScarf");
        for (s in this.scarf.scarfs) {
            for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                var segSpr: HSpriteBE;
                segSpr = seg.spr;
                var pivot2: SpritePivot;
                pivot2 = segSpr.pivot;
                pivot2.centerFactorX = 0.2;
                pivot2.centerFactorY = 0.5;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                segSpr.updateTile();
            }
        }
    }

    public override function setReady(): Void {
        super.setReady();
        this.started = true;
    }

    public override function onBossLevelUp(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(180355072, 2.0 * this.cd.baseFps, false);
        this.interruptSkills();
        this.levelUptaunt();
        this.delayer.addS("onLevelUp", function() {
        if (this.curAction != en.mob.boss.DookuAction.BatVolley) {
            this.forcedNextAttack = en.mob.boss.DookuAction.Teleport;
            this.nextAnticipatedAttack = en.mob.boss.DookuAction.BatVolley;
        }
        this.resetAction();
    }, 1.1);
    }

    public override function postDeserialize(): Void {
        super.postDeserialize();
        if (!this.started) {
            return;
        }
        this.forcedNextAttack = null;
        this.nextAnticipatedAttack = null;
        this.interruptSkills();
        this.resetAction();
    }

    public override function getDamageReduction(ad: tool.atk.AttackData): Float {
        var var17: Bool;
        if (this.curAction != en.mob.boss.DookuAction.BatVolley) {
            var oldSkill: OldSkill = super.getOldSkill("batVolley");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "batVolley";
            }
            var17 = Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0;
        } else {
            var17 = true;
        }
        if (!var17 && !this.delayer.hasId("shootBat")) {
            return super.getDamageReduction(ad);
        }
        return 0.2;
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1629487104, 99999.0 * this.cd.baseFps, false);
        super.tryToPreventDeath(a, prevLife);
        this.tw.terminate_(function(): Dynamic {
            return this.spr.alpha;
        }, function(_setV: Dynamic): Void {
            this.spr.alpha = cast(_setV, Float);
        }, false);
        this.life = 1;
        this._level.viewport.track(this, null);
        if (this.manager != null) {
            this.manager.noDamage = this._level.game.hero.shouldGetFlawlessAchievement();
        }
        if (this.grabFxAlpha != null) {
            this.grabFxAlpha.endWithoutCallbacks();
        }
        if (this.grabAtkFx != null) {
            this.grabAtkFx.kill();
        }
        super.lockAiS(99999.0);
        super.closeSay();
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(180355072, 99999.0 * this.cd.baseFps, false);
        this.delayer.cancelById("onLevelUp");
        this.delayer.cancelById("shootExploBall");
        for (i in 0...((cast(this.shootAngInf.props.count, Int) : Int) * 2)) {
            this.delayer.cancelById("shootExploBall" + i);
        }
        this.spr.get_anim().stopWithoutStateAnims(null, null);
        if (this.grabbedHero != null) {
            this.grabbedHero.unlockControls();
            this.grabbedHero.removeAllAffects(80);
            this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
            this.grabbedHero = null;
        }
        this.delayer.cancelEverything();
        this.cd.cdList = new Array();
        this.forcedNextAttack = null;
        this.nextAnticipatedAttack = null;
        super.cleanDOT();
        super.cancelVelocities();
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.removeAllAffects(10);
        super.removeAllAffects(133);
        this.setAffectS(5, 99999.0);
        var gameHero2: en.Hero = this._level.game.hero;
        var var143: Float;
        if (gameHero2 == null) {
            var143 = 99999.0;
        } else {
            var var145: Float;
            if (gameHero2 == null) {
                var145 = 99999.0;
            } else {
                var rpHalf = 0.020833333333333332;
                var var152: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var var165: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero2.cy + gameHero2.yr - rpHalf * gameHero2.hei);
                var145 = var152 * var152 + var165 * var165;
            }
            var143 = Math.sqrt(var145);
        }
        if (var143 <= 5.0) {
            var gameHero: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            gameHero3.bump((gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)) * (1.0 + Math.random() * 0.19999999999999996), -(0.2 + Math.random() * 0.3), null);
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void { Audio.ME.stopMusic(1.5); }, 0, null);
        gc.cm.__add(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_dracula_death.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 0, null);
        gc.cm.__add(function(): Void {
            this.spr.get_anim().play("death", null, null).stopOnLastFrame().onEnd(() -> gc.cm.signal("next1"));
        }, 0, null);
        gc.cm.__add(__anon_29176, 0, "next1");
        gc.cm.__add(function(): Void { FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16777215, 432.0, cast 4, cast 1, null); }, 0, null);
        gc.cm.__add(function(): Void { this._level.fx.playDookuAnim(this.sbDookuFx, "fxDookuDeath", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 400.79999999999995, this.dir, false, 1.0, cast 1); }, 0, null);
        gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.spr.alpha; }, function(rpValue: Dynamic): Void { this.spr.alpha = cast(rpValue, Float); }, cast 1, 0.0, null, 800.0);
            _tween.end(() -> gc.cm.signal("next2"));
        }, 0, null);
        gc.cm.__add(__anon_29183, 0, "next2");
        gc.cm.__add(function(): Void { this.spr.alpha = 0.0; }, 0, null);
        gc.cm.__add(function(): Void { this.spr.set_visible(false); }, 0, null);
        gc.cm.__add(function(): Void { this.visible = false; }, 0, null);
        gc.cm.__add(__anon_29187, 1000, null);
        gc.cm.__add(function(): Void { this.kill(); }, 0, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e.openAndUnlock(-(e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)));
            }
        } else {
            var managerCd: tool.Cooldown = this.manager.cd;
            managerCd._setF(1671430144, 14.5 * this.manager.cd.baseFps, false);
            var managerCd2: tool.Cooldown = this.manager.cd;
            managerCd2._setF(1673527296, 9.3 * this.manager.cd.baseFps, false);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this._level.game.delayer.addS(null, function() {
        if (this._level.viewport.tracked != this._level.game.hero) {
            this._level.viewport.track(this._level.game.hero, null);
        }
    }, 1.0);
        super.giveAchievements();
    }

    public override function get_headX(): Float {
        return super.get_headX();
    }

    public override function get_headY(): Float {
        return super.get_headY();
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("thumb3Left");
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

    public function levelUptaunt(): Void {
        var taunt: String;
        if (!this._level.game.hero.hasSkin(null, "RichterROB") && !this._level.game.hero.hasSkin(null, "Simon") && !this._level.game.hero.hasSkin(null, "Trevor")) {
            if (this._level.game.hero.hasSkin("beheadedDooku", null)) {
                var rtMotionLast291 = this.levelUptauntsDooku.length - 1;
                taunt = this.levelUptauntsDooku[Std.random(rtMotionLast291 + 1)];
            } else {
                var rtMotionLast405 = this.levelUptaunts.length - 1;
                taunt = this.levelUptaunts[Std.random(rtMotionLast405 + 1)];
            }
        } else {
            var rtMotionLast515 = this.levelUptauntsBourvil.length - 1;
            taunt = this.levelUptauntsBourvil[Std.random(rtMotionLast515 + 1)];
        }
        this.sayTaunt(taunt, 5, 8);
    }

    public function sayCombatTaunt(): Void {
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (!this.cd._hasSetF(1675624448, 18.0 * this.cd.baseFps, false)) {
            var taunt: String;
            if (!this._level.game.hero.hasSkin(null, "RichterROB") && !this._level.game.hero.hasSkin(null, "Simon") && !this._level.game.hero.hasSkin(null, "Trevor")) {
                if (this._level.game.hero.hasSkin("beheadedDooku", null)) {
                    taunt = this.inCombatTauntsDooku[Std.random(this.inCombatTauntsDooku.length - 1 + 1)];
                } else {
                    taunt = this.inCombatTaunts[Std.random(this.inCombatTaunts.length - 1 + 1)];
                }
            } else {
                taunt = this.inCombatTauntsBourvil[Std.random(this.inCombatTauntsBourvil.length - 1 + 1)];
            }
            this.sayTaunt(taunt);
        }
    }

    public function deathTaunt(): Void {
        var taunt: String = null;
        if (this._level.game.hero.hasSkin(null, "RichterROB") || this._level.game.hero.hasSkin(null, "Simon") || this._level.game.hero.hasSkin(null, "Trevor")) {
            taunt = this.deathTauntsBourvil[Std.random(this.deathTauntsBourvil.length - 1 + 1)];
        }
        if (this._level.game.hero.hasSkin(null, "Alucard")) {
            taunt = this.deathTauntsAlucard[Std.random(this.deathTauntsAlucard.length - 1 + 1)];
        }
        if (taunt != null) {
            this.sayTaunt(taunt);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var taunt: String;
        var sourceItemKind: tool.InventItemKind;
        var var14: String;
        var var32: String;
        var sourceItemKind2: tool.InventItemKind;
        var var113: Bool;
        super.onDamage(a);
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.VampireKiller)) {
            if (!this._level.game.hero.hasSkin(null, "RichterROB") && !this._level.game.hero.hasSkin(null, "Simon") && !this._level.game.hero.hasSkin(null, "Trevor")) {
                var rtMotionLast591 = this.hitVampireKillerAsAnyTaunts.length - 1;
                taunt = this.hitVampireKillerAsAnyTaunts[Std.random(rtMotionLast591 + 1)];
            } else {
                var rtMotionLast723 = this.hitVampireKillerAsBourvilTaunts.length - 1;
                taunt = this.hitVampireKillerAsBourvilTaunts[Std.random(rtMotionLast723 + 1)];
            }
            if (!this.cd._hasSetF(1677721600, 31.0 * this.cd.baseFps, false)) {
                this.sayTaunt(taunt, 5, 10);
            }
        } else {
            if (a.sourceItem != null) {
                sourceItemKind = a.sourceItem.kind;
                switch (sourceItemKind) {
                    case Weapon(enumParam152):
                        var14 = enumParam152;
                    case Active(enumParam153):
                        var14 = enumParam153;
                    case Talisman(enumParam154):
                        var14 = enumParam154;
                    case BagItem(enumParam155):
                        var14 = enumParam155;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam156):
                        var14 = enumParam156;
                    case PreciousLoot(enumParam157):
                        var14 = enumParam157;
                    case Meta(enumParam158):
                        var14 = enumParam158;
                    case Perk(enumParam159):
                        var14 = enumParam159;
                    case Skin(enumParam160):
                        var14 = enumParam160;
                    case Head(enumParam161):
                        var14 = enumParam161;
                    case Aspect(enumParam162):
                        var14 = enumParam162;
                    case BossRushStatueUnlock(enumParam163):
                        var14 = enumParam163;
                }
                var32 = "SpawnCat";
                if (var14 != "SpawnCat") {
                    sourceItemKind2 = a.sourceItem.kind;
                    switch (sourceItemKind2) {
                        case Weapon(enumParam164):
                            var32 = enumParam164;
                        case Active(enumParam165):
                            var32 = enumParam165;
                        case Talisman(enumParam166):
                            var32 = enumParam166;
                        case BagItem(enumParam167):
                            var32 = enumParam167;
                        case __D_Passive:
                            var32 = null;
                        case Consumable(enumParam168):
                            var32 = enumParam168;
                        case PreciousLoot(enumParam169):
                            var32 = enumParam169;
                        case Meta(enumParam170):
                            var32 = enumParam170;
                        case Perk(enumParam171):
                            var32 = enumParam171;
                        case Skin(enumParam172):
                            var32 = enumParam172;
                        case Head(enumParam173):
                            var32 = enumParam173;
                        case Aspect(enumParam174):
                            var32 = enumParam174;
                        case BossRushStatueUnlock(enumParam175):
                            var32 = enumParam175;
                    }
                    var113 = var32 == "CatAttack";
                } else {
                    var113 = true;
                }
            } else {
                var113 = false;
            }
            if (var113) {
                var rtMotionLast3825 = this.hitByCatTaunts.length - 1;
                taunt = this.hitByCatTaunts[Std.random(rtMotionLast3825 + 1)];
                if (!this.cd._hasSetF(1679818752, 31.0 * this.cd.baseFps, false)) {
                    this.sayTaunt(taunt, 5, 10);
                }
            }
        }
    }

    public function onHeroUseSkill(item: String): Void {
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (item == "BatVolley") {
            var rtMotionLast154 = this.playerUseBatVolleyTaunts.length - 1;
            var taunt: String = this.playerUseBatVolleyTaunts[Std.random(rtMotionLast154 + 1)];
            if (!this.cd._hasSetF(1681915904, 31.0 * this.cd.baseFps, false)) {
                this.sayTaunt(taunt, 5, 10);
            }
        }
    }

    public function sayTaunt(str: String, minWaitTime: Int = 8, maxWaitTime: Int = 16): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1031798784, (minWaitTime + Std.random(maxWaitTime - minWaitTime + 1)) * cd2.baseFps, false);
        super.closeSay();
        super.say(str, 0, 0, 0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.initCCAttack("cc", "cc1", ["atkALoad", "atkAEnd"], ["fxAtkAload", "fxAtkAEnd"], true);
        this.initCCAttack("cc1", "cc2", ["atkBLoad", "atkBEnd"], ["fxAtkBLoad", "fxAtkBEnd"]);
        this.initCCAttack("cc2", null, ["atkCLoad", "atkCEnd"], ["fxAtkCLoad", "fxAtkCEnd"], true);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shootGrid");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
            var var15: Int;
            atk.playChargeSfx(null, null);
            this.spr.get_anim().play("atkCoatLoad", null, null).stopOnLastFrame();
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var15 = this.dir;
            } else {
                var var30: Float = this.cx + this.xr;
                var15 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var30 * 24.0 ? -1 : 1);
            }
            var var38: Int = (var15 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var38) {
                this.onDirChange(var38);
            }
            this.dir = var38;
            this.lockedDir = this.dir;
            this.sayCombatTaunt();
            return;
        };
        atk.dynOnExecute = function(rtLiftedArg0: Float): Void {
            var var39: Int = (this.lockedDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var39) {
                this.onDirChange(var39);
            }
            this.dir = var39;
            this.spr.get_anim().play("atkCoatLoop", null, null).loop(null);
            var dir2: Int = this.dir;
            var shootAng: Float = (dir2 == -1 ? Math.PI : 0.0);
            var speed: Null<Float> = inf.props.speed;
            var spawnSpeed: Null<Float> = inf.props.delay;
            var delayQ: Null<Float> = spawnSpeed;
            var maxDelay: Float = 0.0;
            for (sx in 0...this.shootGridWid) {
                var anyBullet: Bool = false;
                for (sy in 0...this.shootGridHei) {
                    if((cast this.shootGrid:Array<Bool>)[sx+sy*this.shootGridWid]){
                        anyBullet = true;
                        break;
                    }
                }
                if (!anyBullet) {
                    continue;
                }
                var var63: en.mob.boss.Dooku = this;
                var shootGridWid4: Int = var63.shootGridWid;
                var delay:Float = (shootGridWid4 - 1 - sx) * cast(delayQ, Float);
                if (maxDelay < delay) {
                    maxDelay = delay;
                }
                this.delayer.addS("shootBall", function(): Void {
                    var var46: Int = (this.lockedDir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var46) {
                        this.onDirChange(var46);
                    }
                    this.dir = var46;
                    atk.playReleaseSfx(null, null);
                    for(sy in 0...this.shootGridHei){ if((cast this.shootGrid:Array<Bool>)[sx+sy*this.shootGridWid]){
                            var gameController: tool.Controller.ControllerAccess;
                            gameController = this._level.game.controller;
                            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                                gameController.parent.gc.rumble(0.1, 0.1);
                            }
                            var a: tool.atk.AttackData;
                            a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                            this.addBossRushProjectileAttackTags(a);
                            var color: Int;
                            color = (this.bossRushModifiers.enabled ? 4482815 : 16737860);
                            var b: en.bu.DookuFireBall;
                            b = new en.bu.DookuFireBall(this, a, shootAng, cast(speed, Float), color, this.bossRushModifiers.enabled);
                            b.init();
                            b.dx = this.dir * (cast(speed, Float) / 30.0);
                            b.dy = 0.0;
                            b.initOrigin((this.cx + this.xr) * 24.0 + this.dir * cast(inf.props.x, Float), (this.cy - this.shootGridHei + sy + 1.3) * 24.0);
                            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                            b.maxDist = 840.0;
                            b.tail = en.BulletTail.Line(color, 1.0, null);
                            var bSpr: HSprite;
                            bSpr = b.spr;
                            bSpr.posChanged = true;
                            bSpr.scaleX = 1.0;
                            bSpr.posChanged = true;
                            bSpr.scaleY = 1.0;
                            b.ignoreWalls = true;
                        }
                    }
                }, delay);
            }
            this.delayer.addS("shootBall", function(){
                var var10: Float;
                this.lockAiS(inf.lockAiAfter);
                this.spr.get_anim().play("atkCoatEnd", null, null);
                this.resetAndWait(inf.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, maxDelay + (this.bossRushModifiers.enabled ? this.bossRushModifiers.fireBallAdditionalDelay : 0.0));
        };
        atk.dynOnInterrupt = function(_arg): Void { this.delayer.cancelById("shootBall"); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("magmaBall");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, null, null);
        atk1.dynOnChargeStart = () -> {
            var var15: Int;
            atk1.playChargeSfx(null, null);
            this.spr.get_anim().play("atkCoatLoad", null, null).stopOnLastFrame();
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var15 = this.dir;
            } else {
                var var30: Float = this.cx + this.xr;
                var15 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var30 * 24.0 ? -1 : 1);
            }
            var var38: Int = (var15 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var38) {
                this.onDirChange(var38);
            }
            this.dir = var38;
            this.lockedDir = this.dir;
            this.sayCombatTaunt();
            return;
        };
        atk1.dynOnExecute = (inf) -> {
            this.spr.get_anim().play("atkCoatLoop", null, null).loop(null);
            var var45: Int = (this.lockedDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var45) {
                this.onDirChange(var45);
            }
            this.dir = var45;
            var dir2: Int = this.dir;
            var shootAng:Float = dir2 == -1 ? Math.PI : 0.0;
            var speed: Null<Float> = inf1.props.speed;
            var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
            var spawnSpeed:Null<Float> = bossRushModifiers2.enabled?this.bossRushModifiers.magmaBallDelay:inf1.props.delay;
            var delayQ:Null<Float> = spawnSpeed;
            var maxDelay: Float = 0.0;
            for (sx in 0...this.magmaBallWid) {
                var anyBullet:Bool=false;
                for(sy in 0...this.magmaBallHei){ if((cast this.magmaBall:Array<Bool>)[sx+sy*this.magmaBallWid]){
                        anyBullet = true;
                        break;
                    }
                }
                if (!anyBullet) {
                    continue;
                }
                var var68: en.mob.boss.Dooku = this;
                var magmaBallWid4: Int = var68.magmaBallWid;
                var delay:Float = (magmaBallWid4 - 1 - sx) * cast(delayQ, Float);
                if (maxDelay < delay) {
                    maxDelay = delay;
                }
                this.delayer.addS("shootMagmaBall", function(): Void {
                    var var54: Int = (this.lockedDir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var54) {
                        this.onDirChange(var54);
                    }
                    this.dir = var54;
                    atk1.playReleaseSfx(null, null);
                    for (sy in 0...this.magmaBallHei) {
                        if((cast this.magmaBall:Array<Bool>)[sx+sy*this.magmaBallWid]){
                            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
                            a.addTag(9);
                            this.addBossRushProjectileAttackTags(a);
                            var b: en.bu.DookuMagmaBall = new en.bu.DookuMagmaBall(this, a, shootAng, cast(speed, Float), 14880512);
                            b.init();
                            var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };
                            bossRushModifiers2 = this.bossRushModifiers;
                            if (bossRushModifiers2.enabled) {
                                b.spr.adjustColor(cast { hue: (-1.7:Null<Float>) });
                            }
                            b.dx = this.dir * (cast(speed, Float) / 30.0);
                            b.dy = 0.0;
                            b.initOrigin((this.cx + this.xr) * 24.0 + this.dir * cast(inf1.props.x, Float), (this.cy - this.magmaBallHei + sy + 0.8) * 24.0);
                            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                            b.maxDist = 840.0;
                            b.tail = en.BulletTail.Line(16737860, 1.0, null);
                            var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                                gameController.parent.gc.rumble(0.2, 0.2);
                            }
                            b.ignoreWalls = true;
                            var baseDx: Float = b.dx;
                            var _tween:Tween=this.tw.create_(function():Dynamic{return b.dx;}, function(_setV:Dynamic):Void{b.dx=cast(_setV,Float);},baseDx,cast(this.bossRushModifiers.enabled ? this.bossRushModifiers.magmaBallSpeed : ((inf1.props.max:Null<Float>)),Float)*(baseDx>0?1:baseDx<0?-1:0),null,cast(inf1.props.duration,Float)*1000.0);
                            b.speedTween = _tween;
                        }
                    }
                }, delay);
            }
            var waitTime: Float = inf1.lockAiAfter;
            var bossRushModifiers3: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
            if (bossRushModifiers3.enabled) {
                var bossRushModifiersMagmaBallCd: Float = this.bossRushModifiers.magmaBallCd;
                if (bossRushModifiersMagmaBallCd > 0.0) {
                    waitTime = this.bossRushModifiers.magmaBallCd;
                }
            }
            this.delayer.addS("shootMagmaBall", function(): Void {
                this.lockAiS(waitTime);
                this.spr.get_anim().play("atkCoatEnd", null, null);
                this.resetAndWait(waitTime*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, maxDelay);
            return;
        };
        atk1.dynOnInterrupt = function(_arg): Void { this.delayer.cancelById("shootMagmaBall"); };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("batVolley");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, null, null);
        var propsCount2: Int = cast(inf2.props.count, Int);
        var var27: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            var27[propsCount2 - 1] = cast(null, Int);
        }
        var spawnOrder: Array<Int> = var27;
        var i:Int=0; var propsCount=inf2.props.count;
        while(i<cast(propsCount,Int)){var j=i++;
            spawnOrder[j]=j;
        }
        atk2.dynOnChargeStart = () -> {
            atk2.playChargeSfx(null, null);
            this.spr.get_anim().play("atkBatVolleyLoad", null, null).play("atkBatVolleyLoop", 99999, true);
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
            return;
        };
        atk2.dynOnExecute = function(inf: Float): Void {
            var positive:Int=1;if(this.onDirChange!=null && this.dir!=positive) this.onDirChange(positive);this.dir=positive;
            Lib.shuffleVector((cast (spawnOrder) : Array<Dynamic>), Std.random);
            var spawnSpeed: Null<Float> = inf2.props.delay;
            var delayQ: Null<Float> = spawnSpeed;
            var maxDelay: Float = 0.0;
            var waveFrequencyTween: Null<Float> = inf2.props.width;
            var yOffset: Float = 14.399999999999999;
            for (sx in 0...Std.int(cast(inf2.props.count, Int))) {
                var var42: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                var42 = inf2;
                var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                props2 = var42.props;
                var speed: Null<Float> = props2.speed;
                var var44: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                var44 = inf2;
                var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                props3 = var44.props;
                var delay:Float = ((Std.int(cast(props3.count, Int)) : Int) - 1 - sx) * cast(spawnSpeed, Float);
                if (maxDelay < delay) {
                    maxDelay = delay;
                }
                this.delayer.addS("shootBat", () -> {
                    if (this.onDirChange != null && this.dir != 1) {
                        this.onDirChange(1);
                    }
                    this.dir = 1;
                    atk2.playReleaseSfx(null, null);
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
                    var b: en.bu.DookuBatBullet = this.manager.dookuBatManager.createBat(this, a, 0.0, cast(speed, Float), 1, inf2.props.height, inf2.props.width);
                    var bBack: en.bu.DookuBatBullet = this.manager.dookuBatManager.createBat(this, a, Math.PI, cast(speed, Float), -1, inf2.props.height, inf2.props.width);
                    var diffHeight: Float = (cast(inf2.props.range, Int) - spawnOrder[sx] * (cast(inf2.props.range, Int) / cast(inf2.props.count, Int)) - cast(inf2.props.y, Float)) * 24.0;
                    bBack.sprite.scaleX = -1.0 * cast(inf2.props.distance, Float);
                    bBack.sprite.scaleY = cast(inf2.props.distance, Float);
                    b.sprite.scaleX = cast(inf2.props.distance, Float);
                    b.sprite.scaleY = cast(inf2.props.distance, Float);
                    var var124: Float = 24.0 * cast(inf2.props.x, Float);
                    b.setPosPixel((b.cx + b.xr) * 24.0 + 12.0 + Std.random(Std.int(var124)), (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight + yOffset);
                    var var153: Float = 24.0 * cast(inf2.props.x, Float);
                    bBack.setPosPixel((bBack.cx + bBack.xr) * 24.0 + (cast -48) + Std.random(Std.int(var153)), (bBack.cy + bBack.yr) * 24.0 - bBack.hei * 0.5 + diffHeight + yOffset);
                    return;
                }, delay);
            }
            this.delayer.addS("shootBat", function() {
                var var10: Float;
                this.lockAiS(inf2.lockAiAfter);
                this.spr.get_anim().play("atkBatVolleyEnd", null, null);
                this.resetAndWait(inf2.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, maxDelay);
        };
        atk2.dynOnInterrupt = function(_arg): Void { this.delayer.cancelById("shootBat"); };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shadowStep");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addSurroundingCircle(inf3.radius);
        atk3.canUse = () -> this.cd.fastCheck.exists(39845888);
        if (this.bossLevel >= 3) {
            atk3.chargeMul = this.speedMultiplier;
        }
        atk3.dynOnChargeStart = function(): Void {
            atk3.playChargeSfx(null, null);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.spr.alpha; }, function(inf: Dynamic): Void { this.spr.alpha = cast(inf, Float); }, cast 1, 0.0, null, inf3.charge * atk3.chargeMul * 1000.0);
            this.setAffectS(5, inf3.charge * atk3.chargeMul + 1.0);
            var play2: AnimManager = this.spr.get_anim().play("atkSoulDrainLoad", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
            }
            this.bump(cast(inf3.props.bump, Float) * this.dir, 0.0, true);
        };
        atk3.dynOnExecute = function(inf: Float): Void {
            var tw2: Tweenie = this.tw;
            var var5: (Void -> Dynamic) = function(): Dynamic { return this.spr.alpha; };
            var var6: (Void -> Float) = var5;
            var _tween: Tween = Tweenie.inlineL357(tw2, var6, function(inf: Dynamic): Void { this.spr.alpha = cast(inf, Float); }, cast 0, 1.0, cast(inf3.props.duration, Float) * atk3.chargeMul * 1000.0);
            this.spr.get_anim().stopWithStateAnims();
            this.setPosCase(this.tcx, this.tcy, null, null);
            atk3.playReleaseSfx(null, null);
            this.resetAction();
            var aTarget2: Entity = this.aTarget;
            var var48 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
            var var64: Int = (var48 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var64) {
                this.onDirChange(var64);
            }
            this.dir = var64;
            this.removeAllAffects(5);
            this.setAffectS(5, cast(inf3.props.duration, Float) * atk3.chargeMul * 0.4);
        };
        atk3.dynOnInterrupt = function(_arg: Float) {
            this.removeAllAffects(5);
            if (this.curAction != en.mob.boss.DookuAction.Idle) {
                this.resetAndWait(cast 1);
            }
        };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.addSurroundingCircle(inf4.radius);
        atk4.canUse = () -> this.cd.fastCheck.exists(39845888);
        atk4.dynOnChargeStart = function(): Void {
            atk4.playChargeSfx(null, null);
            this.spr.get_anim().play("tpLoad", null, null).play("tpLoop", 1, true);
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16777215, 432.0, cast 4, inf4.charge, null);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.spr.alpha; }, function(inf: Dynamic): Void { this.spr.alpha = cast(inf, Float); }, cast 1, 0.0, null, inf4.charge * 1000.0);
            this._level.fx.playDookuAnim(this.sbDookuFx, "fxDookuTp", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk4.getCastSpeed());
        };
        atk4.dynOnExecute = (inf) -> {
            this.spr.alpha = 1.0;
            this.setPosCase(this.tcx, this.tcy, null, null);
            atk4.playReleaseSfx(null, null);
            if(this.nextAnticipatedAttack == en.mob.boss.DookuAction.BatVolley){
                var positive:Int=1;if(this.onDirChange!=null && this.dir!=positive) this.onDirChange(positive);this.dir=positive;
            } else {
                var aTarget2:Entity=this.aTarget; var var51:Int=((aTarget2==null ? this.dir:((this.cx+this.xr)*24.0>(aTarget2.cx+aTarget2.xr)*24.0?-1:1))>=0 ? 1:-1);
                if (this.onDirChange != null && this.dir != var51) {
                    this.onDirChange(var51);
                }
                this.dir = var51;
            }
            this.spr.get_anim().play("tpEnd", null, null);
            this.resetAndWait(inf4.lockAiAfter);
            return;
        };
        atk4.dynOnInterrupt = function(_arg: Float) {
            if (this.curAction != en.mob.boss.DookuAction.Idle) {
                this.resetAndWait(cast 1);
            }
        };
        this.shootAngInf = super.getOldSkillInfos("shoot");
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(this.shootAngInf);
        atk5.addFrontCircle(this.shootAngInf.radius, false, null);
        atk5.dynOnChargeStart = function(): Void { this.sayCombatTaunt(); };
        atk5.dynOnCharging = (r) -> {};
        atk5.dynOnAttackAnim = () -> {};
        atk5.dynOnExecute = function(atk: Float): Void {
            var play2: AnimManager = this.spr.get_anim().play("atkFireRays", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(this.shootAngInf.execAnimSpd, Float);
            }
            atk5.playReleaseSfx(null, null);
            for (i in 0...cast(this.shootAngInf.props.count, Int)) {
                this.delayer.addS("shootExploBall"+i, function(){
                    var shootAng: Float;
                    var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                    if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                        gameController.parent.gc.rumble(0.05, 0.05);
                    }
                    var bulletAng: Float = i / cast(this.shootAngInf.props.count, Int) * (cast(this.shootAngInf.props.ang, Float) * 0.01745329238);
                    var dir2: Int = this.dir;
                    if (dir2 == -1) {
                        shootAng = 3.0 * Math.PI / 4.0 + bulletAng;
                    } else {
                        shootAng = Math.PI / 4.0 - bulletAng;
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.shootAngInf.power, null);
                    var b: en.bu.DookuExplosiveFireBall = new en.bu.DookuExplosiveFireBall(this, a, shootAng, cast(this.shootAngInf.props.speed, Float), cast(this.shootAngInf.props.duration, Float), 10027008, cast(this.shootAngInf.props.width, Float));
                    b.init();
                    b.initOrigin((this.cx + this.xr) * 24.0 + this.dir * cast(this.shootAngInf.props.x, Float), (this.cy - 2) * 24);
                    var shootFx: HParticle = this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                    var var144: Float = 16777215 >>> 16;
                    var var151: Float = var144 + ((16711680 >>> 16) - var144) * 1.0;
                    shootFx.r = Std.int((var151 > 0.0 ? var151 + 0.5 : (var151 < 0.0 ? var151 - 0.5 : 0.0))) / 255.0;
                    var var165: Float = 16777215 >>> 8 & 255;
                    var var173: Float = var165 + ((16711680 >>> 8 & 255) - var165) * 1.0;
                    shootFx.g = Std.int((var173 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0))) / 255.0;
                    var var185: Float = 16777215 & 255;
                    var var191: Float = var185 + ((16711680 & 255) - var185) * 1.0;
                    shootFx.b = Std.int((var191 > 0.0 ? var191 + 0.5 : (var191 < 0.0 ? var191 - 0.5 : 0.0))) / 255.0;
                    b.maxDist = 840.0;
                    b.tail = en.BulletTail.Line(16737860, 1.0, null);
                    var bSpr: HSprite = b.spr;
                    bSpr.posChanged = true;
                    bSpr.scaleX = 1.0;
                    bSpr.posChanged = true;
                    bSpr.scaleY = 1.0;
                    b.ignoreWalls = true;
                    return;
                }, cast(this.shootAngInf.props.delay, Float)*(i+1));
            }
            this.delayer.addS("shootExploBall", function() {
                this.resetAndWait(this.shootAngInf.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, cast(this.shootAngInf.props.delay, Float) * (cast(this.shootAngInf.props.count, Int) + 3));
        };
        atk5.dynOnInterrupt = function(r: Float) {
            var propsCount: Null<Int> = this.shootAngInf.props.count;
            for (i in 0...cast(propsCount, Int)) {
                this.delayer.cancelById("shootExploBall" + i);
            }
        };
        var inf = super.getOldSkillInfos("pillar");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk6.addFrontCircle(inf.radius, false, null);
        atk6.dynOnChargeStart = function(): Void { this.sayCombatTaunt(); };
        atk6.dynOnCharging = (r) -> {};
        atk6.dynOnAttackAnim = () -> {};
        atk6.dynOnExecute = function(rtLiftedArg0: Float): Void {
            this.sayCombatTaunt();
            var play2: AnimManager = this.spr.get_anim().play("hitGround", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            var baseWidPos: Float = 0.0;
            while(baseWidPos < this.battleZoneWid){
                var var44: Int;
                var var20: Float;
                if (this.battleZoneLeftX != null) {
                    var20 = cast(this.battleZoneLeftX, Float);
                    var20 += baseWidPos;
                    var44 = Std.int(var20);
                } else {
                    var20 = cast(this.battleZoneLeftX, Float);
                    var20 += this.cx;
                    var44 = Std.int(var20);
                }
                var var55: Int = (this.battleZoneGroundY != null ? Std.int(cast(this.battleZoneGroundY, Float)) : this.cy);
                (new en.DookuGroundPillar(this, "pillar", var44, var55, cast(inf.props.height, Float), cast(inf.props.width, Float), cast(inf.props.delay, Float))).init();
                baseWidPos += cast(inf.props.distance, Float);
            }
            this.delayer.addS("shake", function() {
                this._level.viewport.shakeS(1.0, 1.0, 0.5);
                atk6.playReleaseSfx(null, null);
            }, cast(inf.props.delay, Float));
            this.resetAndWait(inf.lockAiAfter);
        };
        atk6.dynOnInterrupt = (r) -> {};
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grab");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        atk7.addFrontCircle(inf5.radius, false, cast(inf5.props.distance, Float) * this.dir);
        atk7.canUseOn = (e) -> Std.is(e, en.Hero);
        atk7.dynOnChargeStart = () -> {
            var play2: AnimManager = this.spr.get_anim().play("atkSoulDrainCharge", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length-1].speed = cast(inf5.chargeAnimSpd, Float)*(this.bossLevel>=3 ? 1.0+(1.0-this.speedMultiplier):1.0);
            }
            play2.stopOnLastFrame();
            this.setAffectS(5, inf5.charge * 1.2);
            this.setAffectS(80, inf5.charge * 1.2);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1669332992, inf5.charge * 1.5 * this.cd.baseFps, false);
            return;
        };
        atk7.dynOnExecute = (inf) -> {
            var var18: Float;
            var var124: Int;
            atk7.playReleaseSfx(null, null);
            if(this.nemesisTarget==null || !Std.is(this.nemesisTarget,en.Hero))return;
            this._level.viewport.shakeS(0.3, 1.0, 0.5);
            var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                gameController.parent.gc.rumble(0.3, 0.2);
            }
            var areaTouch: Bool = atk7.getTouchingAreaFor(this.nemesisTarget) != null;
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, 0, null);
            attackData.addTag(7);
            if (areaTouch) {
                tool.atk.AttackUtils.hit(attackData, this.nemesisTarget);
            }
            if(!areaTouch || attackData.hitResult==HitResult.Miss){        this.spr.get_anim().play("atkSoulDrainMissed", null, null).play("idle", 99999, true); this.resetAndWait(inf5.lockAiAfter*(this.bossLevel>=3?this.speedMultiplier:1.0));return;}
            this.spr.get_anim().play("atkSoulDrainGrab", null, null).play("atkSoulDrainGrabLoop", 99999, true);
            atk7.playHitSfx(null, null);
            var hero: en.Hero = (cast this.nemesisTarget : en.Hero);
            this.grabbedHero = hero;
            var grabbedHero2: en.Hero = this.grabbedHero;
            var grabbedHero3: en.Hero = this.grabbedHero;
            var var114 = this==null?grabbedHero3.dir: ((grabbedHero3.cx+grabbedHero3.xr)*24.0 > (this.cx+this.xr)*24.0?-1:1);
            var124 = (var114 >= 0 ? 1 : -1);
            if (grabbedHero2.onDirChange != null && grabbedHero2.dir != var124) {
                grabbedHero2.onDirChange(var124);
            }
            grabbedHero2.dir = var124;
            this.grabbedHero.spr.get_anim().play("Choke", null, null).loop(null);
            var lockTime: Float = this.getOldSkillInfos("soulEater").charge + inf5.lockAiAfter + 0.1;
            this.grabbedHero.lockControlsS(lockTime);
            this.grabbedHero.setAffectS(80, lockTime);
            this.setDepth(Const.DP_ROOM_MAIN);
            this.forcedNextAttack = en.mob.boss.DookuAction.SoulEater;
            this.resetAndWait(inf5.lockAiAfter);
            return;
        };
        atk7.dynOnInterrupt = (inf) -> {
            var var12: Float;
            if (this.grabbedHero != null) {
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero.unlockControls();
                this.forcedNextAttack = null;
                this.grabbedHero.spr.get_anim().stopWithStateAnims();
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
                this.grabbedHero = null;
                this.resetAndWait(inf5.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }
            return;
        };
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("soulEater");
        var atk8: tool.skill.OldMobSkill = super.createOldMobSkill(inf6);
        var ticksDone:Int=0;
        atk8.dynOnChargeStart=function():Int{
            atk8.playChargeSfx(null, null);
            atk8.playHitSfx(null, null);
            var fx2: Fx = this._level.fx;
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            var var45: Float = this.cx + this.xr;
            var var52: Float = this.cy + this.yr;
            var dir2: Int = this.dir;
            var castSpeed: Float = atk8.getCastSpeed();
            this.grabAtkFx = fx2.playDookuAnim(sbDookuFx2, "fxAtkSoulDrain", var45 * 24.0, var52 * 24.0, dir2, true, 1000, 1.0, castSpeed);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.grabAtkFx.a; }, function(atk: Dynamic): Void { this.grabAtkFx.a = cast(atk, Float); }, cast 0, 1.0, null, 500.0);
            this.grabFxAlpha = _tween;
            ticksDone = 0;
            return 0;
        };
        atk8.dynOnCharging = (inf) -> {
            var var39: String;
            var var31: Float;
            var var153: Float;
            if (this.grabbedHero == null) {
                atk8.interrupt();
                return;
            }
            this.sayCombatTaunt();
            this.grabbedHero.dx = 0.0;
            this.grabbedHero.dy = 0.0;
            this.grabbedHero.bdx = 0.0;
            this.grabbedHero.bdy = 0.0;
            var tickToDo: Int = Math.ceil(inf * cast(inf6.props.tick, Float));
            while(ticksDone < tickToDo){
                var var66: Int = Std.int(this.maxLife * cast(inf6.props.life, Float));
                this.heal(var66);
                var power2: Dynamic = inf6.power;
                var dmg:Float;
                {
                    var rng:libs.Rand = null;
                    var fixed:Bool = false;
                    if(power2==null) dmg=0.0; else switch(Type.typeof(power2)){
                        case TInt,TFloat:dmg=cast(power2,Float);
                        case TBool:dmg=cast(power2,Bool)==true ? 1.0 : 0.0;
                        case TClass(cl):
                            switch(cl){
                                case Array:
                                    var a:Array<Float> = power2;
                                    if(a.length==1){
                                        if(fixed || Cdb.NO_RANDOM)dmg=a[0];else {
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
                                            dmg=result;
                                        }
                                    }else if(fixed)dmg=(a[0]+a[1])*0.5;else if(rng==null){
                                        var lo=a[0];var hi=a[1]; dmg=lo + Math.random()*(hi-lo);
                                    }else{
                                        var lo=a[0];
                                        var seed=(rng.seed*16807.0)%2147483647.0;
                                        rng.seed=seed;
                                        dmg=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo);
                                    }
                                case String: dmg=cast(Std.parseInt("0x"+(power2==null?null:Std.string(power2)).substr(1,999)),Int);
                                default:dmg=0.0;
                            }
                        default:dmg=0.0;
                    }
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, this.grabbedHero);
                ticksDone++;
            }
            return;
        };
        atk8.dynOnAttackAnim = () -> {};
        atk8.dynOnChargeComplete = function(): Void {
            if (this.grabbedHero == null) {
                atk8.interrupt();
                return;
            }
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.grabAtkFx.a; }, function(inf: Dynamic): Void { this.grabAtkFx.a = cast(inf, Float); }, cast 1, 0.0, null, 300.0);
            this.grabFxAlpha = _tween;
            this.grabFxAlpha.onEnd = function(): Void { this.grabAtkFx.kill(); };
            atk8.playReleaseSfx(null, null);
            this.grabbedHero.unlockControls();
            this.spr.get_anim().play("atkSoulDrainEnd", null, null).play("idle", 99999, true);
            this.grabbedHero.spr.get_anim().stopWithStateAnims();
            this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
            this.grabbedHero.removeAllAffects(80);
            this.grabbedHero = null;
            this.resetAndWait(inf6.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
        };
        var var46: ((Float) -> Int) = (this_) -> {
            this.resetAndWait(inf6.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            if (this.grabbedHero != null) {
                this.grabbedHero.unlockControls();
                this.grabbedHero.spr.get_anim().stopWithStateAnims();
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
            }
            this.grabbedHero = null;
            return ticksDone=1000;
        };
        var var203: ((Float) -> Void);
        var203 = var46;
        atk8.dynOnInterrupt = var203;
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        this.bossRushModifiers.magmaBallCd = bossRushProps.cd != null ? cast(bossRushProps.cd, Float) : 0.0;
        this.bossRushModifiers.magmaBallDelay = bossRushProps.delay != null ? cast(bossRushProps.delay, Float) : 0.0;
        this.bossRushModifiers.magmaBallSpeed = bossRushProps.speed != null ? cast(bossRushProps.speed, Float) : 0.0;
        this.bossRushModifiers.fireBallAdditionalDelay = bossRushProps.lock != null ? cast(bossRushProps.lock, Float) : 0.0;
        super.setColorMap("DookuHumanoid", "bossRushHard", null);
        this.phaseActions[1].remove(en.mob.boss.DookuAction.ShootAng);
        this.phaseActions[1].push(en.mob.boss.DookuAction.ShootGrid);
        this.phaseActions[2].remove(en.mob.boss.DookuAction.ShootAng);
        this.phaseActions[2].push(en.mob.boss.DookuAction.ShootGrid);
        for (skill in this.oldSkills) {
            skill.lockControlsAfterUseS = this.adaptLockDuration(skill.lockControlsAfterUseS);
        }
        this.resetPatterns();
        this.initPatterns("shootGrid", 4, this.shootGridPatterns);
        this.initPatterns("magmaBall", 2, this.magmaBallPatterns);
        this.speedMultiplier = 1.0;
    }

    public function adaptLockDuration(duration: Float): Float {
        if (this.bossRushModifiers.enabled) {
            return duration * this.bossRushModifiers.lockMul;
        }
        return duration;
    }

    public function addBossRushProjectileAttackTags(atk: tool.atk.AttackData): Void {
        if (!this.bossRushModifiers.enabled) {
            return;
        }
        for (tag in this.bossRushModifiers.projectileTags) {
            atk.addTag(tag);
        }
    }

    public function resetPatterns(): Void {
        this.shootGridPatterns = new RandDeck(null);
        this.magmaBallPatterns = new RandDeck(null);
    }

    public function initPatterns(name: String, count: Int, deck: RandDeck): Void {
        var dirPath: String = "textures/dookuPatterns";
        if (this.bossRushModifiers.enabled == true) {
            dirPath = dirPath + "/bossRush";
        }
        var elements: Array<hxd.res.Any> = [];
        for (i in 0...count) {
            elements.push(hxd.Res.load(dirPath + "/" + name + (i + 1) + ".png"));
        }
        for (element in elements) {
            if (!StringTools.startsWith(element.entry.name, name)) {
                continue;
            }
            var image: hxd.res.Image;
            image = element.toImage();
            var pixels: hxd.Pixels;
            pixels = image.getPixels(hxd.PixelFormat.RGBA, null);
            var width: Int;
            width = pixels.width;
            var height: Int;
            height = pixels.height;
            var pattern: en.mob.boss.Dooku.Pattern;
            pattern = new en.mob.boss.Dooku.Pattern(cast ([] : Array<Bool>), width, height);
            for (y in 0...height) {
                for (x in 0...width) {
                    var pixel: Int;
                    pixel = pixels.getPixel(x, y);
                    var pixelCol: Int;
                    pixelCol = 16777216 + pixel;
                    var b: Bool;
                    b = false;
                    if (pixelCol == 0) {
                        b = true;
                    }
                    pattern.grid.push(b);
                }
            }
            deck.push(pattern);
            pixels.dispose();
        }
        deck.shuffle();
    }

    public function initCCAttack(ccAtk: String, comboAttack: String, animAtk: Array<String>, fxAtk: Array<String>, dirToHero: Bool = false): tool.skill.OldMobSkill {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(ccAtk);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.dynNeedFacing = () -> false;
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        var var5: Int;
        var var37: Float;
        if (dirToHero) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var5 = this.dir;
            } else {
                var37 = this.cx + this.xr;
                var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var37 * 24.0 ? -1 : 1);
            }
            var var45: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var45) {
                this.onDirChange(var45);
            }
            this.dir = var45;
        }
        atk.playChargeSfx(null, null);
        if (animAtk != null) {
            this.spr.get_anim().play(animAtk[0], null, null).stopOnLastFrame();
        }
        if (fxAtk != null) {
            this.atkFx = this._level.fx.playDookuAnim(this.sbDookuFx, fxAtk[0], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk.getCastSpeed());
            this._level.fx.attachToEntity(this.atkFx, this, null, null);
        }
        this.sayCombatTaunt();
        return;
    };
        atk.dynOnAttackAnim = () -> {
        if (animAtk != null) {
            this.spr.get_anim().play(animAtk[1], null, null);
        }
        if (this.atkFx != null) {
            this.atkFx.kill();
        }
        if (fxAtk != null) {
            this.atkFx = this._level.fx.playDookuAnim(this.sbDookuFx, fxAtk[1], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk.getCastSpeed());
            this._level.fx.attachToEntity(this.atkFx, this, null, null);
        }
        return;
    };
        atk.dynOnChargeComplete = function(): Void { atk.playReleaseSfx(null, null); };
        atk.dynOnExecute = function(__lam0: Float): Void {
            var var7: Float;
            var var10: Float;
            if (inf.props.bump != null) {
                this.bump(cast(inf.props.bump, Float) * this.dir, 0.0, true);
            }
            if (comboAttack != null) {
                var var24: Bool;
                if (comboAttack == "cc2") {
                    var gameHero: en.Hero;
                    gameHero = this._level.game.hero;
                    var heroDist: Float;
                    if (gameHero == null) {
                        heroDist = 99999.0;
                    } else {
                        var heroSq: Float;
                        if (gameHero == null) {
                            heroSq = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var var52: Float;
                            var52 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                            var var68: Float;
                            var68 = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                            heroSq = var52 * var52 + var68 * var68;
                        }
                        heroDist = Math.sqrt(heroSq);
                    }
                    var24 = heroDist > inf.radius * 3.5;
                } else {
                    var24 = false;
                }
                if (var24) {
                    this.resetAndWait(1.3);
                    var play2: AnimManager;
                    play2 = this.spr.get_anim().play("atkBEndIdle", null, null);
                    if (!play2.destroyed && play2.stack.length > 0) {
                        play2.stack[play2.stack.length - 1].speed = 0.75;
                    }
                    return;
                }
                this.queueAttack({
                    var oldSkill: OldSkill = this.getOldSkill(comboAttack);
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + comboAttack;
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill);
                }, false, null);
            } else {
                this.resetAndWait(inf.lockAiAfter * (this.bossLevel >= 3 ? this.speedMultiplier : 1.0), true);
            }
        };
        atk.dynOnTouchEntity = function(this_: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        atk.dynOnInterrupt = function(__lam0: Float): Void {
            this.resetAndWait(inf.lockAiAfter);
        };
        return atk;
    }

    public override function interruptSkills(): Void {
        this.curAction = en.mob.boss.DookuAction.Idle;
        super.interruptSkills();
        super.resetQueuedOldSkill();
        if (this.started) {
            super.removeAllAffects(5);
        }
        this.delayer.cancelById("resetAction");
        this.delayer.cancelById("shootBall");
        this.delayer.cancelById("resetAction");
        this.delayer.cancelById("shootMagmaBall");
        this.delayer.cancelById("shootBat");
        if (this.atkFx != null) {
            this.atkFx.kill();
        }
    }

    public function teleportTo(x: Int, y: Int, force: Bool = false): Bool {
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.tcx = x;
        this.tcy = y;
        var var56: Int;
        if (force) {
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
            if (this.cx < this.tcx) {
                var56 = 1;
            } else {
                if (this.tcx < this.cx) {
                    var56 = -1;
                } else {
                    var56 = this.dir;
                }
            }
        } else {
            return this.startATpAction(s);
        }
        var var60: Int = (var56 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var60) {
            this.onDirChange(var60);
        }
        this.dir = var60;
        super.setPosCase(this.tcx, this.tcy, null, null);
        s.playReleaseSfx(null, null);
        this.resetAction();
        return true;
    }

    public function shadowStepTo(x: Int, y: Int): Bool {
        var oldSkill: OldSkill = super.getOldSkill("shadowStep");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shadowStep";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.tcx = x;
        this.tcy = y;
        return this.startATpAction(s);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (this.curAction != en.mob.boss.DookuAction.Teleport && this.curAction != en.mob.boss.DookuAction.ShadowStep && !this.cd.fastCheck.exists(1629487104)) {
            if (this.grabbedHero != null || super.isChargingSkill("shadowStep") || super.isChargingSkill("grab") || this.cd.fastCheck.exists(1669332992)) {
                return;
            }
            if (x != 8 && x != 15 && x != 23) {
                super.setAffectS(x, sec, val, ignoreResist);
            } else {
                var f: Float;
                f = super.getDiminishingFactor(72, 2, 5, (cast 5) * 2.0);
                super.setAffectS(x, sec * f, val, ignoreResist);
            }
            return;
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8 || x == 15 || x == 23) {
            var propsCount: Null<Int> = this.shootAngInf.props.count;
            for (i in 0...cast(propsCount, Int)) {
                this.delayer.cancelById("shootExploBall" + i);
            }
            this.spr.get_anim().stopWithStateAnims();
            if (this.grabbedHero != null) {
                this.grabbedHero.unlockControls();
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
                this.grabbedHero = null;
            }
            this.tw.terminate_(function(): Dynamic {
                return this.spr.alpha;
            }, function(_setV: Dynamic): Void {
                this.spr.alpha = cast(_setV, Float);
            }, false);
            var waitTime: Float = 0.5;
            if (this.bossLevel >= 3) {
                waitTime *= 0.8;
            }
            this.resetAndWait(waitTime);
        }
    }

    public function startATpAction(s: tool.skill.OldMobSkill): Bool {
        if (s.isReady() && !super.isUnconscious()) {
            this.move.stop();
            return s.prepare(null);
        }
        this.resetAction();
        return false;
    }

    public function resetAndWait(waitTime: Float = 2.0, ignoreCancelVel: Bool = false): Void {
        if (this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        if (!ignoreCancelVel) {
            super.cancelVelocities();
        }
        this.interruptSkills();
        super.unlockAi();
        super.checkForLevelUp();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(180355072, waitTime * this.cd.baseFps, false);
    }

    public function resetAction(): Void {
        if (this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        super.cancelVelocities();
        this.interruptSkills();
        super.unlockAi();
        this.pickNextAction();
    }

    public function isLastATpAction(): Bool {
        return this.lastAction == en.mob.boss.DookuAction.Teleport || this.lastAction == en.mob.boss.DookuAction.ShadowStep;
    }

    public function pickNewTeleportAction(): en.mob.boss.DookuAction {
        if (this.bossLevel < 2) {
            return en.mob.boss.DookuAction.Teleport;
        }
        return en.mob.boss.DookuAction.ShadowStep;
    }

    public function actionNeedATp(action: en.mob.boss.DookuAction): Bool {
        return action == en.mob.boss.DookuAction.Cc || action == en.mob.boss.DookuAction.Grab || action == en.mob.boss.DookuAction.BatVolley;
    }

    public function pickNextAction(): Void {
        if (this.curAction != en.mob.boss.DookuAction.Idle || this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        var newAction: en.mob.boss.DookuAction = en.mob.boss.DookuAction.Idle;
        if (this.forcedNextAttack != null) {
            newAction = this.forcedNextAttack;
            this.forcedNextAttack = null;
        } else {
            var phaseDeck: RandDeck = this.phaseActions[this.bossLevel - 1];
            if (this.lastAction != null && !this.isLastATpAction()) {
                newAction = this.pickNewTeleportAction();
            } else {
                if (this.nextAnticipatedAttack != null) {
                    newAction = this.nextAnticipatedAttack;
                } else {
                    newAction = phaseDeck.pop();
                }
                var actionNeedATp2: Bool;
                actionNeedATp2 = this.actionNeedATp(newAction);
                if (actionNeedATp2 && !this.isLastATpAction()) {
                    newAction = this.pickNewTeleportAction();
                }
            }
            this.nextAnticipatedAttack = phaseDeck.pop();
            if (this.isLastATpAction() && newAction != null) {
                while (this.nextAnticipatedAttack == newAction) {
                    this.nextAnticipatedAttack = phaseDeck.pop();
                }
            }
        }
        this.lastAction = newAction;
        this.setAction(newAction);
    }

    public function setAction(newAction: en.mob.boss.DookuAction): Void {
        this.curAction = newAction;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(180355072);
        if (!this.startAction(newAction)) {
            this.resetAndWait(cast 1);
        }
    }

    public function startAction(action: en.mob.boss.DookuAction): Bool {
        this.move.stop();
        var pattern: en.mob.boss.Dooku.Pattern;
        switch (action) {
            case Idle:
                return false;
            case Cc:
                var oldSkill: OldSkill = super.getOldSkill("cc");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "cc";
                }
                return Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(true, null);
            case ShootGrid:
                pattern = this.shootGridPatterns.pop();
                this.shootGrid = pattern.grid;
                this.shootGridWid = pattern.wid;
                this.shootGridHei = pattern.hei;
                var oldSkill2: OldSkill = super.getOldSkill("shootGrid");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shootGrid";
                }
                return Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case ShootAng:
                var oldSkill3: OldSkill = super.getOldSkill("shoot");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                return Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case GroundPillar:
                var oldSkill4: OldSkill = super.getOldSkill("pillar");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "pillar";
                }
                return Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case MagmaBall:
                pattern = this.magmaBallPatterns.pop();
                this.magmaBall = pattern.grid;
                this.magmaBallWid = pattern.wid;
                this.magmaBallHei = pattern.hei;
                var oldSkill5: OldSkill = super.getOldSkill("magmaBall");
                if (!Std.is(oldSkill5, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "magmaBall";
                }
                return Std.downcast(oldSkill5, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case BatVolley:
                var oldSkill6: OldSkill = super.getOldSkill("batVolley");
                if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "batVolley";
                }
                return Std.downcast(oldSkill6, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case ShadowStep, Teleport:
                var var125: Bool;
                var var135: Bool;
                var var145: Bool;
                var var156: Bool;
                if (super.canTeleportNow()) {
                    var oldSkill7: OldSkill;
                    oldSkill7 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    var125 = Std.downcast(oldSkill7, tool.skill.OldMobSkill).isReady();
                } else {
                    var125 = false;
                }
                if (var125) {
                    var oldSkill8: OldSkill;
                    oldSkill8 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    var135 = Std.downcast(oldSkill8, tool.skill.OldMobSkill).canUse();
                } else {
                    var135 = false;
                }
                if (var135) {
                    var oldSkill9: OldSkill;
                    oldSkill9 = super.getOldSkill("shadowStep");
                    if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "shadowStep";
                    }
                    var145 = Std.downcast(oldSkill9, tool.skill.OldMobSkill).isReady();
                } else {
                    var145 = false;
                }
                if (var145) {
                    var oldSkill10: OldSkill;
                    oldSkill10 = super.getOldSkill("shadowStep");
                    if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "shadowStep";
                    }
                    var156 = Std.downcast(oldSkill10, tool.skill.OldMobSkill).canUse();
                } else {
                    var156 = false;
                }
                if (var156 && this.aTarget != null && !super.moveBlocked() && !this._level.game.hasCinematic()) {
                    var teleportDist: en.mob.boss.TeleportDistance = en.mob.boss.TeleportDistance.FarFromTarget;
                    var avoidDirToBorder: Bool = true;
                    var nextAnticipatedAttack2: en.mob.boss.DookuAction = this.nextAnticipatedAttack;
                    if (nextAnticipatedAttack2 != null) {
                        switch (nextAnticipatedAttack2) {
                            case BatVolley:
                                if (this.roomMiddle != null) {
                                    this.shadowStepTo(this.roomMiddle.cx, this.roomMiddle.cy);
                                }
                                return true;
                            case Cc, Grab:
                                teleportDist = en.mob.boss.TeleportDistance.CloseToTarget;
                                avoidDirToBorder = false;
                            default:
                        }
                    }
                    var best: { var x: Int; var y: Int; } = this.pickBestTeleportPoint(teleportDist, avoidDirToBorder, true);
                    if (best != null) {
                        if (this.bossLevel < 2) {
                            return this.teleportTo(best.x, best.y);
                        }
                        return this.shadowStepTo(best.x, best.y);
                    }
                    return false;
                }
                return false;
            case Grab:
                var oldSkill11: OldSkill = super.getOldSkill("grab");
                if (!Std.is(oldSkill11, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grab";
                }
                return Std.downcast(oldSkill11, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case SoulEater:
                var oldSkill12: OldSkill = super.getOldSkill("soulEater");
                if (!Std.is(oldSkill12, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "soulEater";
                }
                return Std.downcast(oldSkill12, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            default:
                return false;
        }
    }

    public function pickBestTeleportPoint(teleportDistance: en.mob.boss.TeleportDistance = en.mob.boss.TeleportDistance.MidDistance, avoidDirToBorder: Bool = true, addRandom: Bool = true): { var x: Int; var y: Int; } {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var h: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, Std.int(inf.radius)) : Array<h2d.col.IPoint>));
        h.remove(function(element1) {
            var var26: LevelMap;
            if (this._level == null) {
                var26 = null;
            } else {
                var26 = this._level.map;
            }
            var x2: Int;
            x2 = element1.x;
            var y2: Int;
            y2 = element1.y;
            return !(var26.hasColl(x2, y2)) ? {
                var var30: LevelMap;
                if (this._level == null) {
                    var30 = null;
                } else {
                    var30 = this._level.map;
                }
                var x3: Int;
                x3 = element1.x;
                var var81: Int;
                var81 = element1.y + 1;
                !(var30.hasColl(x3, var81));
            } : true;
        });
        h.remove(function(element2) {
            var var120: LevelMap;
            if (this._level == null) {
                var120 = null;
            } else {
                var120 = this._level.map;
            }
            var roomAt: Room;
            roomAt = var120.getRoomAt(element2.x, element2.y);
            return roomAt != null ? !roomAt.hasMarkerAt("CustomSpot", element2.x, element2.y) : true;
        });
        h.remove(function(element3) {
            var var152: Float;
            var152 = this.cx + this.xr;
            var var158: Float;
            var158 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var162: Float;
            var162 = element3.x + 0.5;
            var var165: Float;
            var165 = element3.y + 0.5;
            return Math.sqrt((var152 - var162) * (var152 - var162) + (var158 - var165) * (var158 - var165)) < 3.0;
        });
        if (addRandom) {
            h.score(function(element4) {
                element4;
                return Std.random(11);
            });
        }
        if (this.battleZoneLeftX != null) {
            if (avoidDirToBorder) {
                h.remove(function(element5) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) - element5.x) < 7.0 ? {
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        (element5.x > (aTarget2.cx + aTarget2.xr) * 24.0 ? 1 : -1) == -1;
                    } : false;
                });
                h.remove(function(element6) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) + this.battleZoneWid - element6.x) < 7.0 ? {
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        (element6.x > (aTarget3.cx + aTarget3.xr) * 24.0 ? 1 : -1) == 1;
                    } : false;
                });
            }
            if (teleportDistance == en.mob.boss.TeleportDistance.FarFromTarget) {
                h.remove(function(element7) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) - element7.x) < 8.0 ? {
                        var aTarget4: Entity;
                        aTarget4 = this.aTarget;
                        (element7.x > (aTarget4.cx + aTarget4.xr) * 24.0 ? 1 : -1) == -1;
                    } : false;
                });
                h.remove(function(element8) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) + this.battleZoneWid - element8.x) < 8.0 ? {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        (element8.x > (aTarget5.cx + aTarget5.xr) * 24.0 ? 1 : -1) == 1;
                    } : false;
                });
            }
        }
        switch (teleportDistance) {
            case CloseToTarget:
                h.score(function(element9) {
                    var x4: Float;
                    x4 = element9.x;
                    var y3: Float;
                    y3 = element9.y;
                    var aTargetCx: Float;
                    aTargetCx = this.aTarget.cx;
                    var aTargetCy: Float;
                    aTargetCy = this.aTarget.cy;
                    var var413: Float;
                    var413 = Math.sqrt((x4 - aTargetCx) * (x4 - aTargetCx) + (y3 - aTargetCy) * (y3 - aTargetCy));
                    var var415: Float;
                    var415 = (var413 < 0.0 ? -var413 : var413);
                    return -(var415 < 0.0 ? 0.0 : (var415 > 15.0 ? 15.0 : var415)) * 5.0;
                });
            case FarFromTarget:
                h.score(function(element10) {
                    var x5: Float;
                    x5 = element10.x;
                    var y4: Float;
                    y4 = element10.y;
                    var aTargetCx2: Float;
                    aTargetCx2 = this.aTarget.cx;
                    var aTargetCy2: Float;
                    aTargetCy2 = this.aTarget.cy;
                    var var460: Float;
                    var460 = Math.sqrt((x5 - aTargetCx2) * (x5 - aTargetCx2) + (y4 - aTargetCy2) * (y4 - aTargetCy2));
                    var var462: Float;
                    var462 = (var460 < 0.0 ? -var460 : var460);
                    return (var462 < 0.0 ? 0.0 : (var462 > 13.0 ? 13.0 : var462)) * 0.7;
                });
            case MidDistance:
                h.score(function(element11) {
                    var x6: Float;
                    x6 = element11.x;
                    var y5: Float;
                    y5 = element11.y;
                    var aTargetCx3: Float;
                    aTargetCx3 = this.aTarget.cx;
                    var aTargetCy3: Float;
                    aTargetCy3 = this.aTarget.cy;
                    var var508: Float;
                    var508 = Math.sqrt((x6 - aTargetCx3) * (x6 - aTargetCx3) + (y5 - aTargetCy3) * (y5 - aTargetCy3));
                    var var510: Float;
                    var510 = (var508 < 0.0 ? -var508 : var508);
                    return (var510 < 0.0 ? 0.0 : (var510 > 12.0 ? 12.0 : var510)) * 0.1;
                });
        }
        return cast h.getBest();
    }

    public override function canLevelUp(): Bool {
        return super.canLevelUp();
    }

    public override function bossLevelUp(): Void {
        super.bossLevelUp();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
    }

    public override function onHorizontalStep(): Void {
        super.onHorizontalStep();
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        if (this.curAction != en.mob.boss.DookuAction.Idle || this.cd.fastCheck.exists(180355072) || this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        if (this.curAction == en.mob.boss.DookuAction.Idle && this.life > 0 && !this.destroyed) {
            this.pickNextAction();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._level.game.hero.isBehind(this) && (this.delayer.hasId("shootMagmaBall") || this.delayer.hasId("shootBall"))) {
            this.spr.get_anim().play("atkCoatEnd", null, null);
            this.resetAndWait(0.5);
        }
        var oldSkill: OldSkill = super.getOldSkill("shadowStep");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shadowStep";
        }
        var var19: Float = Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF;
        if (var19 > 0.0 && !this.cd._hasSetF(1688207360, 0.08 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, this.getShadowStepColor(), 0.8, false);
        }
    }

    public function getShadowStepColor(): Int {
        var nextAnticipatedAttack2: en.mob.boss.DookuAction = this.nextAnticipatedAttack;
        if (nextAnticipatedAttack2 == null) {
            return 16763;
        }
        switch (nextAnticipatedAttack2) {
            case BatVolley:
                return 11862016;
            case Grab:
                return 5702817;
            default:
                return 16763;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.grabbedHero != null) {
            if (this.get_handTracks() == null) {
                this.grabbedHero.unlockControls();
                this.grabbedHero.spr.get_anim().stopWithStateAnims();
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero = null;
                return;
            }
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grab");
            var offsetX: Float = cast(inf.props.x, Float) * 24.0;
            var offsetY: Float = cast(inf.props.y, Float) * 24.0;
            var grabbedHero2: en.Hero = this.grabbedHero;
            var var45: Int = (-(this.get_handX() < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (grabbedHero2.onDirChange != null && grabbedHero2.dir != var45) {
                grabbedHero2.onDirChange(var45);
            }
            grabbedHero2.dir = var45;
            var newPosX: Float = this.get_handX() + this.grabbedHero.dir * offsetX;
            var newPosY: Float = this.get_handY() + offsetY;
            var newCx: Int = Std.int(newPosX / 24.0);
            var newCy: Int = Std.int(newPosY / 24.0);
            var map2: LevelMap = this._level.map;
            if (!(map2.hasColl(newCx, newCy))) {
                this.grabbedHero.cx = newCx;
                this.grabbedHero.cy = newCy;
                this.grabbedHero.xr = (newPosX - this.grabbedHero.cx * 24) / 24.0;
                this.grabbedHero.yr = (newPosY - this.grabbedHero.cy * 24) / 24.0;
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbDookuFx != null) {
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            if (sbDookuFx2 != null && sbDookuFx2.parent != null) {
                sbDookuFx2.parent.removeChild(sbDookuFx2);
            }
        }
        if (this.sbDookuFxAdd != null) {
            var sbDookuFxAdd2: HSpriteBatch = this.sbDookuFxAdd;
            if (sbDookuFxAdd2 != null && sbDookuFxAdd2.parent != null) {
                sbDookuFxAdd2.parent.removeChild(sbDookuFxAdd2);
            }
        }
    }

    public override function destroy(): Void {
        this.tw.terminate_(function(): Dynamic {
            return this.spr.alpha;
        }, function(_setV: Dynamic): Void {
            this.spr.alpha = cast(_setV, Float);
        }, false);
        if (this.grabFxAlpha != null) {
            this.grabFxAlpha.endWithoutCallbacks();
        }
        super.destroy();
    }

    public override function getCLID(): Int {
        return en.mob.boss.Dooku.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.started ? 1 : 0);
        __ctx.out.addByte(var3);
        var tcx2: Int = this.tcx;
        if (tcx2 >= 0 && tcx2 < 128) {
            __ctx.out.addByte(tcx2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(tcx2);
        }
        var tcy2: Int = this.tcy;
        if (tcy2 >= 0 && tcy2 < 128) {
            __ctx.out.addByte(tcy2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(tcy2);
        }
        var lockedDir2: Int = this.lockedDir;
        if (lockedDir2 >= 0 && lockedDir2 < 128) {
            __ctx.out.addByte(lockedDir2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(lockedDir2);
        }
        var shootGrid2: Array<Bool> = cast this.shootGrid;
        if (shootGrid2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var131: Int = shootGrid2.length + 1;
            if (var131 >= 0 && var131 < 128) {
                __ctx.out.addByte(var131);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var131);
            }
            for (var165 in shootGrid2) {
                var var166: Int;
                var166 = (var165 ? 1 : 0);
                __ctx.out.addByte(var166);
            }
        }
        var shootGridWid2: Int = this.shootGridWid;
        if (shootGridWid2 >= 0 && shootGridWid2 < 128) {
            __ctx.out.addByte(shootGridWid2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(shootGridWid2);
        }
        var shootGridHei2: Int = this.shootGridHei;
        if (shootGridHei2 >= 0 && shootGridHei2 < 128) {
            __ctx.out.addByte(shootGridHei2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(shootGridHei2);
        }
        var battleZoneWid2: Int = this.battleZoneWid;
        if (battleZoneWid2 >= 0 && battleZoneWid2 < 128) {
            __ctx.out.addByte(battleZoneWid2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(battleZoneWid2);
        }
        if (this.battleZoneLeftX == null) {
            __ctx.out.addByte(0);
        } else {
            __ctx.out.addByte(1);
            var battleZoneLeftX2: Float = cast(this.battleZoneLeftX, Float);
            __ctx.out.addFloat(battleZoneLeftX2);
        }
        if (this.battleZoneGroundY == null) {
            __ctx.out.addByte(0);
        } else {
            __ctx.out.addByte(1);
            var battleZoneGroundY2: Float = cast(this.battleZoneGroundY, Float);
            __ctx.out.addFloat(battleZoneGroundY2);
        }
        var magmaBall2: Array<Bool> = cast this.magmaBall;
        if (magmaBall2 == null) {
            __ctx.out.addByte(0);
        } else {
            var var369: Int = magmaBall2.length + 1;
            if (var369 >= 0 && var369 < 128) {
                __ctx.out.addByte(var369);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var369);
            }
            for (var403 in magmaBall2) {
                var var406: Int;
                var406 = (var403 ? 1 : 0);
                __ctx.out.addByte(var406);
            }
        }
        var magmaBallWid2: Int = this.magmaBallWid;
        if (magmaBallWid2 >= 0 && magmaBallWid2 < 128) {
            __ctx.out.addByte(magmaBallWid2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(magmaBallWid2);
        }
        var magmaBallHei2: Int = this.magmaBallHei;
        if (magmaBallHei2 >= 0 && magmaBallHei2 < 128) {
            __ctx.out.addByte(magmaBallHei2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(magmaBallHei2);
        }
        hxbit.enumSer.Macros.En_mob_boss_DookuAction.doSerialize(__ctx, this.curAction);
        hxbit.enumSer.Macros.En_mob_boss_DookuAction.doSerialize(__ctx, this.nextAnticipatedAttack);
        hxbit.enumSer.Macros.En_mob_boss_DookuAction.doSerialize(__ctx, this.forcedNextAttack);
        var v: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (v == null) {
            __ctx.out.addByte(0);
        } else {
            var fbits: Int = 0;
            if (v.projectileTags != null) {
                fbits = fbits | 1;
            }
            var var491: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                __ctx.out.addByte(var491);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(var491);
            }
            var vBatSpeedMul: Float = v.batSpeedMul;
            __ctx.out.addFloat(vBatSpeedMul);
            var var549: Int = (v.enabled ? 1 : 0);
            __ctx.out.addByte(var549);
            var vFireBallAdditionalDelay: Float = v.fireBallAdditionalDelay;
            __ctx.out.addFloat(vFireBallAdditionalDelay);
            var vLockMul: Float = v.lockMul;
            __ctx.out.addFloat(vLockMul);
            var vMagmaBallCd: Float = v.magmaBallCd;
            __ctx.out.addFloat(vMagmaBallCd);
            var vMagmaBallDelay: Float = v.magmaBallDelay;
            __ctx.out.addFloat(vMagmaBallDelay);
            var vMagmaBallSpeed: Float = v.magmaBallSpeed;
            __ctx.out.addFloat(vMagmaBallSpeed);
            if (fbits & 1 != 0) {
                var vProjectileTags: Array<Int>;
                vProjectileTags = v.projectileTags;
                if (vProjectileTags == null) {
                    __ctx.out.addByte(0);
                } else {
                    var var708: Int;
                    var708 = vProjectileTags.length + 1;
                    if (var708 >= 0 && var708 < 128) {
                        __ctx.out.addByte(var708);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(var708);
                    }
                    for (var742 in vProjectileTags) {
                        if (var742 >= 0 && var742 < 128) {
                            __ctx.out.addByte(var742);
                        } else {
                            __ctx.out.addByte(128);
                            __ctx.out.addInt32(var742);
                        }
                    }
                }
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("started");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("tcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tcy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lockedDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("shootGrid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("shootGridWid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("shootGridHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("battleZoneWid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("battleZoneLeftX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("battleZoneGroundY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("magmaBall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("magmaBallWid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("magmaBallHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("curAction");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.DookuAction"));
        schema.fieldsNames.push("nextAnticipatedAttack");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.DookuAction"));
        schema.fieldsNames.push("forcedNextAttack");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.DookuAction"));
        schema.fieldsNames.push("bossRushModifiers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "batSpeedMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "fireBallAdditionalDelay", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "lockMul", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "magmaBallCd", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "magmaBallDelay", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "magmaBallSpeed", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "projectileTags", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)) }]));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.Dooku.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.started = false;
        this.startWithOffset = false;
        this.grabbedHero = null;
        this.grabAtkFx = null;
        this.curAction = en.mob.boss.DookuAction.Idle;
        this.atkFx = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.started = __ctx.input.get(__ctx.inPos++) != 0;
        var var54: Int = __ctx.input.get(__ctx.inPos++);
        if (var54 == 128) {
            var54 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var54;
        var var65: Int = __ctx.input.get(__ctx.inPos++);
        if (var65 == 128) {
            var65 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var65;
        var var76: Int = __ctx.input.get(__ctx.inPos++);
        if (var76 == 128) {
            var76 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lockedDir = var76;
        var var87: Int = __ctx.input.get(__ctx.inPos++);
        if (var87 == 128) {
            var87 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var12: Array<Bool>;
        var e0: Bool;
        if (var87 == 0) {
            var12 = null;
        } else {
            var var98: Int = var87;
            var98--;
            var12 = [];
            for (var15 in 0...var98) {
                e0 = __ctx.input.get(__ctx.inPos++) != 0;
                var12[var15] = e0;
            }
        }
        this.shootGrid = var12;
        var var109: Int = __ctx.input.get(__ctx.inPos++);
        if (var109 == 128) {
            var109 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shootGridWid = var109;
        var var121: Int = __ctx.input.get(__ctx.inPos++);
        if (var121 == 128) {
            var121 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shootGridHei = var121;
        var var133: Int = __ctx.input.get(__ctx.inPos++);
        if (var133 == 128) {
            var133 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.battleZoneWid = var133;
        if (__ctx.input.get(__ctx.inPos++) == 0) {
            this.battleZoneLeftX = null;
        } else {
            var float: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.battleZoneLeftX = float;
        }
        if (__ctx.input.get(__ctx.inPos++) == 0) {
            this.battleZoneGroundY = null;
        } else {
            var float7: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.battleZoneGroundY = float7;
        }
        var var171: Int = __ctx.input.get(__ctx.inPos++);
        if (var171 == 128) {
            var171 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var181: Array<Bool>;
        if (var171 == 0) {
            var181 = null;
        } else {
            var var187: Int = var171;
            var187--;
            var181 = [];
            for (var23 in 0...var187) {
                e0 = __ctx.input.get(__ctx.inPos++) != 0;
                var181[var23] = e0;
            }
        }
        this.magmaBall = var181;
        var var199: Int = __ctx.input.get(__ctx.inPos++);
        if (var199 == 128) {
            var199 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.magmaBallWid = var199;
        var var211: Int = __ctx.input.get(__ctx.inPos++);
        if (var211 == 128) {
            var211 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.magmaBallHei = var211;
        var __e: en.mob.boss.DookuAction = hxbit.enumSer.Macros.En_mob_boss_DookuAction.doUnserialize(__ctx);
        this.curAction = __e;
        __e = hxbit.enumSer.Macros.En_mob_boss_DookuAction.doUnserialize(__ctx);
        this.nextAnticipatedAttack = __e;
        __e = hxbit.enumSer.Macros.En_mob_boss_DookuAction.doUnserialize(__ctx);
        this.forcedNextAttack = __e;
        var var223: Int = __ctx.input.get(__ctx.inPos++);
        if (var223 == 128) {
            var223 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var223;
        if (var223 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var projectileTags: Array<Int> = null;
            var batSpeedMul: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var enabled: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var fireBallAdditionalDelay: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var lockMul: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var magmaBallCd: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var magmaBallDelay: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var magmaBallSpeed: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 1 != 0) {
                var var276: Int = __ctx.input.get(__ctx.inPos++);
                if (var276 == 128) {
                    var276 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var40: Array<Int>;
                if (var276 == 0) {
                    var40 = null;
                } else {
                    var var290: Int = var276;
                    var290--;
                    var40 = [];
                    for (var42 in 0...var290) {
                        var var293: Int = __ctx.input.get(__ctx.inPos++);
                        if (var293 == 128) {
                            var293 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var e1: Int = var293;
                        var40[var42] = e1;
                    }
                }
                projectileTags = var40;
            }
            this.bossRushModifiers = { batSpeedMul: batSpeedMul, enabled: enabled, fireBallAdditionalDelay: fireBallAdditionalDelay, lockMul: lockMul, magmaBallCd: magmaBallCd, magmaBallDelay: magmaBallDelay, magmaBallSpeed: magmaBallSpeed, projectileTags: projectileTags };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Dooku.__eclids;
    }

    public static function __anon_29174(arg0: __ClosureCtx_14596): Void {
        (switch (arg0) { case __ClosureCtx_14596.Ctx(__param, _): __param; }).spr.get_anim().play("death", null, null).stopOnLastFrame().onEnd(() -> (switch (arg0) { case __ClosureCtx_14596.Ctx(_, __param): __param; }).cm.signal("next1"));
    }

    public static function __anon_29176(): Void {
    }

    public static function __anon_29179(arg0: __ClosureCtx_14596): Void {
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14596.Ctx(__param, _): __param; }).tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return (switch (arg0) { case __ClosureCtx_14596.Ctx(__param, _): __param; }).spr.alpha; }, function(gc: Dynamic): Void { (switch (arg0) { case __ClosureCtx_14596.Ctx(__param, _): __param; }).spr.alpha = cast(gc, Float); }, cast 1, 0.0, 800.0);
        _tween.end(() -> (switch (arg0) { case __ClosureCtx_14596.Ctx(_, __param): __param; }).cm.signal("next2"));
    }

    public static function __anon_29183(): Void {
    }

    public static function __anon_29187(): Void {
    }

    public static function __anon_29193(inf: __ClosureCtx_14610, atk: Float): Void {
        var var39: Int = ((switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).lockedDir >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).dir != var39) {
            (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).onDirChange(var39);
        }
        (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).dir = var39;
        (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).spr.get_anim().play("atkCoatLoop", null, null).loop(null);
        var dir2: Int = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).dir;
        var shootAng: Float = (dir2 == -1 ? Math.PI : 0.0);
        var speed: Null<Float> = (switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }).props.speed;
        var delay: Float;
        var spawnSpeed: Null<Float> = (switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }).props.delay;
        var delayQ: Null<Float> = spawnSpeed;
        var maxDelay: Float = 0.0;
        var shootGridWid3: Int = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).shootGridWid;
        for (sx in 0...shootGridWid3) {
            var anyBullet: Bool;
            anyBullet = false;
            var shootGridHei2: Int;
            shootGridHei2 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).shootGridHei;
            for (sy in 0...shootGridHei2) {
                var shootGrid2: Array<Dynamic>;
                shootGrid2 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).shootGrid;
                var var60: en.mob.boss.Dooku;
                var60 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; });
                var shootGridWid2: Int;
                shootGridWid2 = var60.shootGridWid;
                if (shootGrid2[sx + sy * var60.shootGridWid]) {
                    anyBullet = true;
                    break;
                }
            }
            if (!anyBullet) {
                continue;
            }
            var var63: en.mob.boss.Dooku;
            var63 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; });
            var shootGridWid4: Int;
            shootGridWid4 = var63.shootGridWid;
            delay = (var63.shootGridWid - 1 - sx) * cast(spawnSpeed, Float);
            if (maxDelay < delay) {
                maxDelay = delay;
            }
            (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).delayer.addS("shootBall", () -> __anon_29194(__ClosureCtx_14608.Ctx((switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }), (switch (inf) { case __ClosureCtx_14610.Ctx(_, __param, _): __param; }), (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }), shootAng, speed, sx)), delay);
        }
        var delayer2: Delayer = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).delayer;
        var var75: (Void -> Void) = function() {
        var var10: Float;
        (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).lockAiS((switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }).lockAiAfter);
        (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).spr.get_anim().play("atkCoatEnd", null, null);
        var var18: en.mob.boss.Dooku = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; });
        var var3: Float = (switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }).lockAiAfter;
        var bossLevel2: Int = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).bossLevel;
        if (bossLevel2 >= 3) {
            var10 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).speedMultiplier;
        } else {
            var10 = 1.0;
        }
        var3 *= var10;
        var18.resetAndWait(var3);
    };
        var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).bossRushModifiers;
        var var79: Float = (bossRushModifiers2.enabled ? (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).bossRushModifiers.fireBallAdditionalDelay : 0.0);
        delayer2.addS("shootBall", var75, maxDelay + var79);
    }

    public static function __anon_29194(inf: __ClosureCtx_14608): Void {
        var var46: Int = ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).lockedDir >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir != var46) {
            (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).onDirChange(var46);
        }
        (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir = var46;
        (switch (inf) { case __ClosureCtx_14608.Ctx(_, __param, _, _, _, _): __param; }).playReleaseSfx(null, null);
        var shootGridHei2: Int = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).shootGridHei;
        for (sy in 0...shootGridHei2) {
            var shootGrid2: Array<Dynamic>;
            shootGrid2 = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).shootGrid;
            var var13: Int;
            var13 = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, _, _, __param): __param; });
            var var57: en.mob.boss.Dooku;
            var57 = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; });
            var shootGridWid2: Int;
            shootGridWid2 = var57.shootGridWid;
            if (shootGrid2[var13 + sy * var57.shootGridWid]) {
                var gameController: tool.Controller.ControllerAccess;
                gameController = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; })._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.1, 0.1);
                }
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }), (switch (inf) { case __ClosureCtx_14608.Ctx(__param, _, _, _, _, _): __param; }).power, null);
                (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).addBossRushProjectileAttackTags(a);
                var color: Int;
                color = ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).bossRushModifiers.enabled ? 4482815 : 16737860);
                var b: en.bu.DookuFireBall;
                b = new en.bu.DookuFireBall((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }), a, (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, __param, _, _): __param; }), cast((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, _, __param, _): __param; }), Float), color, (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).bossRushModifiers.enabled);
                b.init();
                b.dx = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir * (cast((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, _, __param, _): __param; }), Float) / 30.0);
                b.dy = 0.0;
                b.initOrigin(((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).cx + (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).xr) * 24.0 + (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir * cast((switch (inf) { case __ClosureCtx_14608.Ctx(__param, _, _, _, _, _): __param; }).props.x, Float), ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).cy - (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).shootGridHei + sy + 1.3) * 24.0);
                (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; })._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir, null, null, null);
                b.maxDist = 840.0;
                b.tail = en.BulletTail.Line(color, 1.0, null);
                var bSpr: HSprite;
                bSpr = b.spr;
                bSpr.posChanged = true;
                bSpr.scaleX = 1.0;
                bSpr.posChanged = true;
                bSpr.scaleY = 1.0;
                b.ignoreWalls = true;
            }
        }
    }

    public static function __anon_29199(arg0: __ClosureCtx_14616): Void {
        var var54: Int = ((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).lockedDir >= 0 ? 1 : -1);
        if ((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).dir != var54) {
            (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).onDirChange(var54);
        }
        (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).dir = var54;
        (switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, __param, _, _, _): __param; }).playReleaseSfx(null, null);
        var magmaBallHei2: Int = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).magmaBallHei;
        for (sy in 0...magmaBallHei2) {
            var magmaBall2: Array<Dynamic>;
            magmaBall2 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).magmaBall;
            var var13: Int;
            var13 = (switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, _, _, _, __param): __param; });
            var var65: en.mob.boss.Dooku;
            var65 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; });
            var magmaBallWid2: Int;
            magmaBallWid2 = var65.magmaBallWid;
            if (magmaBall2[var13 + sy * var65.magmaBallWid]) {
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_14616.Ctx(_, __param, _, _, _, _): __param; }).power, null);
                a.addTag(9);
                (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).addBossRushProjectileAttackTags(a);
                var b: en.bu.DookuMagmaBall;
                b = new en.bu.DookuMagmaBall((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }), a, (switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, _, __param, _, _): __param; }), cast((switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, _, _, __param, _): __param; }), Float), 14880512);
                b.init();
                var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };
                bossRushModifiers2 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).bossRushModifiers;
                if (bossRushModifiers2.enabled) {
                    b.spr.adjustColor(cast { hue: -1.7 });
                }
                b.dx = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).dir * (cast((switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, _, _, __param, _): __param; }), Float) / 30.0);
                b.dy = 0.0;
                b.initOrigin(((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_14616.Ctx(_, __param, _, _, _, _): __param; }).props.x, Float), ((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).cy - (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).magmaBallHei + sy + 0.8) * 24.0);
                (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; })._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).dir, null, null, null);
                b.maxDist = 840.0;
                b.tail = en.BulletTail.Line(16737860, 1.0, null);
                var gameController: tool.Controller.ControllerAccess;
                gameController = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; })._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.2, 0.2);
                }
                b.ignoreWalls = true;
                var baseDx: Float;
                baseDx = b.dx;
                var tw2: Tweenie;
                tw2 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).tw;
                

                
                

                

                var var158: Null<Float>;
                var158 = baseDx;
                var bossRushModifiers3: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };
                bossRushModifiers3 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).bossRushModifiers;
                var var165: Null<Float>;
                if (bossRushModifiers3.enabled) {
                    var165 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).bossRushModifiers.magmaBallSpeed;
                } else {
                    var propsMax: Null<Int>;
                    propsMax = (switch (arg0) { case __ClosureCtx_14616.Ctx(_, __param, _, _, _, _): __param; }).props.max;
                    if (propsMax != null) {
                        var165 = (cast(propsMax, Int) : Float);
                    } else {
                        var165 = null;
                    }
                }
                var _tween: Tween;
                _tween = Tweenie.inlineL357(tw2, function(): Dynamic { return b.dx; }, function(_setV: Dynamic): Void { b.dx = cast(_setV, Float); }, var158, cast(var165, Float) * (baseDx > 0.0 ? 1 : (baseDx < 0.0 ? -1 : 0)), cast((switch (arg0) { case __ClosureCtx_14616.Ctx(_, __param, _, _, _, _): __param; }).props.duration, Float) * 1000.0);
                b.speedTween = _tween;
            }
        }
    }

    public static function __anon_29202(arg0: __ClosureCtx_14619): Void {
        (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_14619.Ctx(_, __param): __param; }));
        (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).spr.get_anim().play("atkCoatEnd", null, null);
        var var17: en.mob.boss.Dooku = (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; });
        var var3: Float = (switch (arg0) { case __ClosureCtx_14619.Ctx(_, __param): __param; });
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).bossLevel;
        var var9: Float = (bossLevel2 >= 3 ? (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).speedMultiplier : 1.0);
        var3 *= var9;
        var17.resetAndWait(var3);
    }

    public static function __anon_29205(arg0: __ClosureCtx_14625, inf: Float): Void {
        if ((switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).dir != 1) {
            (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).onDirChange(1);
        }
        (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).dir = 1;
        Lib.shuffleVector((cast ((switch (arg0) { case __ClosureCtx_14625.Ctx(_, _, _, __param): __param; })) : Array<Dynamic>), Std.random);
        var delay: Float;
        var spawnSpeed: Null<Float> = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.delay;
        var delayQ: Null<Float> = spawnSpeed;
        var maxDelay: Float = 0.0;
        var waveFrequencyTween: Null<Float> = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.width;
        var yOffset: Float = 14.399999999999999;
        var propsCount: Int = Std.int(cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.count, Int));
        for (sx in 0...propsCount) {
            var var42: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var42 = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; });
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props2 = var42.props;
            var speed: Null<Float>;
            speed = var42.props.speed;
            var var44: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var44 = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; });
            var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props3 = var44.props;
            delay = ((Std.int(cast(var44.props.count, Int)) : Int) - 1 - sx) * cast(spawnSpeed, Float);
            if (maxDelay < delay) {
                maxDelay = delay;
            }
            (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).delayer.addS("shootBat", () -> {
        if ((switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).dir != 1) {
            (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).onDirChange(1);
        }
        (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).dir = 1;
        (switch (arg0) { case __ClosureCtx_14625.Ctx(_, _, __param, _): __param; }).playReleaseSfx(null, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).power, null);
        var b: en.bu.DookuBatBullet = (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).manager.dookuBatManager.createBat((switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }), a, 0.0, cast(speed, Float), 1, (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.height, (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.width);
        var bBack: en.bu.DookuBatBullet = (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).manager.dookuBatManager.createBat((switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }), a, Math.PI, cast(speed, Float), -1, (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.height, (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.width);
        var diffHeight: Float = (cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.range, Int) - (switch (arg0) { case __ClosureCtx_14625.Ctx(_, _, _, __param): __param; })[sx] * (cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.range, Int) / cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.count, Int)) - cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.y, Float)) * 24.0;
        bBack.sprite.scaleX = -1.0 * cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.distance, Float);
        bBack.sprite.scaleY = cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.distance, Float);
        b.sprite.scaleX = cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.distance, Float);
        b.sprite.scaleY = cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.distance, Float);
        var var124: Float = 24.0 * cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.x, Float);
        b.setPosPixel((b.cx + b.xr) * 24.0 + 12.0 + Std.random(Std.int(var124)), (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight + yOffset);
        var var153: Float = 24.0 * cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.x, Float);
        bBack.setPosPixel((bBack.cx + bBack.xr) * 24.0 + (cast -48) + Std.random(Std.int(var153)), (bBack.cy + bBack.yr) * 24.0 - bBack.hei * 0.5 + diffHeight + yOffset);
        return;
    }, delay);
        }
        (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).delayer.addS("shootBat", function() {
        var var10: Float;
        (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).lockAiAfter);
        (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).spr.get_anim().play("atkBatVolleyEnd", null, null);
        var var18: en.mob.boss.Dooku = (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; });
        var var3: Float = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).lockAiAfter;
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).bossLevel;
        if (bossLevel2 >= 3) {
            var10 = (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).speedMultiplier;
        } else {
            var10 = 1.0;
        }
        var3 *= var10;
        var18.resetAndWait(var3);
    }, maxDelay);
    }

    public static function __anon_29211(arg0: __ClosureCtx_14621): Void {
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playChargeSfx(null, null);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha = cast(inf, Float); }, cast 1, 0.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul * 1000.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).setAffectS(5, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul + 1.0);
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().play("atkSoulDrainLoad", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).chargeAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).bump(cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.bump, Float) * (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).dir, 0.0, true);
    }

    public static function __anon_29214(arg0: __ClosureCtx_14621, inf: Float): Void {
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        var var5: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha;
        var var6: (Void -> Float) = (var5 == null ? null : () -> cast(var5(), Float));
        
        

        var _tween: Tween = Tweenie.inlineL357(tw2, var6, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha = cast(inf, Float); }, cast 0, 1.0, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul * 1000.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).setPosCase((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tcx, (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tcy, null, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).resetAction();
        var aTarget2: Entity = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).aTarget;
        var var48: Int;
        if (aTarget2 == null) {
            var48 = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).dir;
        } else {
            var var54: Float = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).xr;
            var48 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var54 * 24.0 ? -1 : 1);
        }
        var var64: Int = (var48 >= 0 ? 1 : -1);
        if ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).dir != var64) {
            (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).onDirChange(var64);
        }
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).dir = var64;
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).removeAllAffects(5);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).setAffectS(5, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul * 0.4);
    }

    public static function __anon_29219(arg0: __ClosureCtx_14621): Void {
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playChargeSfx(null, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().play("tpLoad", null, null).play("tpLoop", 1, true);
        FlashLight.create((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; })._level, ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).hei * 0.5, 16777215, 432.0, cast 4, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge, null);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha = cast(inf, Float); }, cast 1, 0.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge * 1000.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; })._level.fx.playDookuAnim((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).sbDookuFx, "fxDookuTp", ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).yr) * 24.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).dir, false, 90, 1.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).getCastSpeed());
    }

    public static function __anon_29227(arg0: __ClosureCtx_14614, atk: Float): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).spr.get_anim().play("atkFireRays", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.execAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_14614.Ctx(_, __param): __param; }).playReleaseSfx(null, null);
        var propsCount: Null<Int> = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.count;
        for (i in 0...cast(propsCount, Int)) {
            var delayer2: Delayer;
            delayer2 = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).delayer;
            var var50: String;
            var50 = "shootExploBall" + i;
            var var31: (Void -> Void);
            var31 = () -> {
        var shootAng: Float;
        var gameController: tool.Controller.ControllerAccess = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; })._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.05, 0.05);
        }
        var bulletAng: Float = i / cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.count, Int) * (cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.ang, Float) * 0.01745329238);
        var dir2: Int = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).dir;
        if (dir2 == -1) {
            shootAng = 3.0 * Math.PI / 4.0 + bulletAng;
        } else {
            shootAng = Math.PI / 4.0 - bulletAng;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }), (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.power, null);
        var b: en.bu.DookuExplosiveFireBall = new en.bu.DookuExplosiveFireBall((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }), a, shootAng, cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.speed, Float), cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.duration, Float), 10027008, cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.width, Float));
        b.init();
        b.initOrigin(((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.x, Float), ((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).cy - 2) * 24);
        var shootFx: HParticle = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; })._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).dir, null, null, null);
        var var144: Float = 16777215 >>> 16;
        var var151: Float = var144 + ((16711680 >>> 16) - var144) * 1.0;
        shootFx.r = Std.int((var151 > 0.0 ? var151 + 0.5 : (var151 < 0.0 ? var151 - 0.5 : 0.0))) / 255.0;
        var var165: Float = 16777215 >>> 8 & 255;
        var var173: Float = var165 + ((16711680 >>> 8 & 255) - var165) * 1.0;
        shootFx.g = Std.int((var173 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0))) / 255.0;
        var var185: Float = 16777215 & 255;
        var var191: Float = var185 + ((16711680 & 255) - var185) * 1.0;
        shootFx.b = Std.int((var191 > 0.0 ? var191 + 0.5 : (var191 < 0.0 ? var191 - 0.5 : 0.0))) / 255.0;
        b.maxDist = 840.0;
        b.tail = en.BulletTail.Line(16737860, 1.0, null);
        var bSpr: HSprite = b.spr;
        bSpr.posChanged = true;
        bSpr.scaleX = 1.0;
        bSpr.posChanged = true;
        bSpr.scaleY = 1.0;
        b.ignoreWalls = true;
        return;
    };
            var var52: en.mob.boss.Dooku;
            var52 = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; });
            var shootAngInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            shootAngInf2 = var52.shootAngInf;
            var shootAngInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            shootAngInfProps = var52.shootAngInf.props;
            var delay2: Null<Float>;
            delay2 = shootAngInfProps.delay;
            delayer2.addS(var50, var31, cast(shootAngInfProps.delay, Float) * (i + 1));
        }
        (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).delayer.addS("shootExploBall", function() {
        var var2: en.mob.boss.Dooku = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; });
        var var3: Float = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.lockAiAfter;
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).bossLevel;
        var var6: Float = (bossLevel2 >= 3 ? (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).speedMultiplier : 1.0);
        var3 *= var6;
        var2.resetAndWait(var3);
    }, cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.delay, Float) * (cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.count, Int) + 3));
    }

    public static function __anon_29234(arg0: __ClosureCtx_14621, inf: Float): Void {
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).sayCombatTaunt();
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().play("hitGround", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).execAnimSpd, Float);
        }
        var baseWidPos: Float = 0.0;
        while (true) {
            var battleZoneWid2: Float = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneWid;
            if (!(baseWidPos < battleZoneWid2)) {
                break;
            }
            var var20: Float;
            var var44: Int;
            if ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneLeftX != null) {
                var20 = cast((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneLeftX, Float);
                var20 += baseWidPos;
                var44 = Std.int(var20);
            } else {
                var20 = cast((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneLeftX, Float);
                var20 += (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cx;
                var44 = Std.int(var20);
            }
            var var55: Int = ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneGroundY != null ? Std.int(cast((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneGroundY, Float)) : (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cy);
            (new en.DookuGroundPillar((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }), "pillar", var44, var55, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.height, Float), cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.width, Float), cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.delay, Float))).init();
            baseWidPos += cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.distance, Float);
        }
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).delayer.addS("shake", function() {
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; })._level.viewport.shakeS(1.0, 1.0, 0.5);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
    }, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.delay, Float));
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).lockAiAfter);
    }

    public static function __anon_29241(arg0: __ClosureCtx_14637): Int {
        (switch (arg0) { case __ClosureCtx_14637.Ctx(_, __param, _): __param; }).playChargeSfx(null, null);
        (switch (arg0) { case __ClosureCtx_14637.Ctx(_, __param, _): __param; }).playHitSfx(null, null);
        var fx2: Fx = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; })._level.fx;
        var sbDookuFx2: HSpriteBatch = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).sbDookuFx;
        var var45: Float = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).xr;
        var var52: Float = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).yr;
        var dir2: Int = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).dir;
        var castSpeed: Float = (switch (arg0) { case __ClosureCtx_14637.Ctx(_, __param, _): __param; }).getCastSpeed();
        (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabAtkFx = fx2.playDookuAnim(sbDookuFx2, "fxAtkSoulDrain", var45 * 24.0, var52 * 24.0, dir2, true, 1000, 1.0, castSpeed);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabAtkFx.a; }, function(atk: Dynamic): Void { (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabAtkFx.a = cast(atk, Float); }, cast 0, 1.0, 500.0);
        (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabFxAlpha = _tween;
        var var32: Array<Int> = (switch (arg0) { case __ClosureCtx_14637.Ctx(_, _, __param): __param; });
        var32[0] = 0;
        return 0;
    }

    public static function __anon_29246(arg0: __ClosureCtx_14621): Void {
        if ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero == null) {
            (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).interrupt();
            return;
        }
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        
        
        
        

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabAtkFx.a; }, function(inf: Dynamic): Void { (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabAtkFx.a = cast(inf, Float); }, cast 1, 0.0, 300.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabFxAlpha = _tween;
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabFxAlpha.onEnd = () -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabAtkFx.kill();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.unlockControls();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().play("atkSoulDrainEnd", null, null).play("idle", 99999, true);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.removeAllAffects(80);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero = null;
        var var60: en.mob.boss.Dooku = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; });
        var var12: Float = (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).lockAiAfter;
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).bossLevel;
        var var63: Float = (bossLevel2 >= 3 ? (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).speedMultiplier : 1.0);
        var12 *= var63;
        var60.resetAndWait(var12);
    }

    public static function __anon_29256(comboAttack: __ClosureCtx_14651, inf: Float): Void {
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, __param, _): __param; }).props;
        var var7: Float;
        var var10: Float;
        if (props2.bump != null) {
            var var6: en.mob.boss.Dooku = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; });
            var7 = cast((switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, __param, _): __param; }).props.bump, Float);
            var7 *= (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).dir;
            var10 = 0.0;
            var6.bump(var7, 0.0, true);
        }
        if ((switch (comboAttack) { case __ClosureCtx_14651.Ctx(__param, _, _): __param; }) != null) {
            var var24: Bool;
            if ((switch (comboAttack) { case __ClosureCtx_14651.Ctx(__param, _, _): __param; }) == "cc2") {
                var gameHero: en.Hero;
                gameHero = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; })._level.game.hero;
                if (gameHero == null) {
                    var7 = 99999.0;
                } else {
                    if (gameHero == null) {
                        var10 = 99999.0;
                    } else {
                        var var52: Float;
                        var52 = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).cx + (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).xr - (gameHero.cx + gameHero.xr);
                        var var68: Float;
                        var68 = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).cy + (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).yr - 0.020833333333333332 * (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                        var10 = var52 * var52 + var68 * var68;
                    }
                    var7 = Math.sqrt(var10);
                }
                var24 = var7 > (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, __param, _): __param; }).radius * 3.5;
            } else {
                var24 = false;
            }
            if (var24) {
                (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).resetAndWait(1.3);
                var play2: AnimManager;
                play2 = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).spr.get_anim().play("atkBEndIdle", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.75;
                }
                return;
            }
            var oldSkill: OldSkill = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).getOldSkill((switch (comboAttack) { case __ClosureCtx_14651.Ctx(__param, _, _): __param; }));
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + (switch (comboAttack) { case __ClosureCtx_14651.Ctx(__param, _, _): __param; });
            }
            var var38: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).queueAttack(var38, false, null);
        } else {
            var var100: en.mob.boss.Dooku = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; });
            var10 = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, __param, _): __param; }).lockAiAfter;
            var bossLevel2: Int = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).bossLevel;
            var var106: Float = (bossLevel2 >= 3 ? (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).speedMultiplier : 1.0);
            var10 *= var106;
            var100.resetAndWait(var10, true);
        }
    }

    public static function __anon_29258(_arg: __ClosureCtx_14653, inf: Float): Void {
        (switch (_arg) { case __ClosureCtx_14653.Ctx(_, __param): __param; }).resetAndWait((switch (_arg) { case __ClosureCtx_14653.Ctx(__param, _): __param; }).lockAiAfter);
    }
}

class Pattern {
    public var grid: Array<Null<Bool>>;
    public var wid: Int;
    public var hei: Int;

    public function new(grid: Array<Null<Bool>>, wid: Int, hei: Int) {
        this.grid = grid;
        this.wid = wid;
        this.hei = hei;
    }
}
