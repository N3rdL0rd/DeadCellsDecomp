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
        var var13: Room;
        var var14: LevelMap;
        var var60: Room;
        var var62: LevelMap;
        var var70: Room;
        var var72: LevelMap;
        var var131: Room;
        var var133: LevelMap;
        var cdInst: tool.Cooldown.CdInst;
        var var164: Room;
        var var166: LevelMap;
        var var175: Room;
        var var177: LevelMap;
        this.speedMultiplier = 0.75;
        super.init();
        if (this.manager == null) {
            this.manager = (pr.Level.inlineL41(this._level.entitiesByClass, 23126) : Array<Dynamic>)[0];
        }
        this._level.fx.gravityFactor = 1.0;
        if (this._level == null) {
            var13 = null;
        } else {
            if (this._level == null) {
                var14 = null;
            } else {
                var14 = this._level.map;
            }
            var13 = var14.getRoomAt(this.cx, this.cy);
        }
        var middleM: Marker = var13.getMarker("CustomSpot", "middle", false);
        if (middleM != null) {
            if (this._level == null) {
                var60 = null;
            } else {
                if (this._level == null) {
                    var62 = null;
                } else {
                    var62 = this._level.map;
                }
                var60 = var62.getRoomAt(this.cx, this.cy);
            }
            var var68: Int = var60.x + middleM.cx;
            if (this._level == null) {
                var70 = null;
            } else {
                if (this._level == null) {
                    var72 = null;
                } else {
                    var72 = this._level.map;
                }
                var70 = var72.getRoomAt(this.cx, this.cy);
            }
            this.roomMiddle = new tool.CPoint(var68, var70.y + middleM.cy);
        }
        this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.8, cond: null });
        this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.45, cond: null });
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
        if (this._level == null) {
            var131 = null;
        } else {
            if (this._level == null) {
                var133 = null;
            } else {
                var133 = this._level.map;
            }
            var131 = var133.getRoomAt(this.cx, this.cy);
        }
        var battleZone: Marker = var131.getMarker("CustomSpot", "battleZone", false);
        if (battleZone != null) {
            var cd2: tool.Cooldown = this.cd;
            var var145: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(180355072);
            if (get2 == null || var145 >= get2.frames || !false) {
                if (var145 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var145;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(180355072, var145);
                        cd2.fastCheck.set(180355072, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.battleZoneWid = battleZone.width;
            if (this._level == null) {
                var164 = null;
            } else {
                if (this._level == null) {
                    var166 = null;
                } else {
                    var166 = this._level.map;
                }
                var164 = var166.getRoomAt(this.cx, this.cy);
            }
            this.battleZoneLeftX = (var164.x + battleZone.cx : Float);
            if (this._level == null) {
                var175 = null;
            } else {
                if (this._level == null) {
                    var177 = null;
                } else {
                    var177 = this._level.map;
                }
                var175 = var177.getRoomAt(this.cx, this.cy);
            }
            this.battleZoneGroundY = (var175.y + battleZone.cy + battleZone.height - 1 : Float);
        }
        var var192: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        var192[0] = GetText.inlineL113(langT, "DLCP_DOOKU_TAUNT_BOURVIL_1 || Dooku phase Up taunt vs Bourvil 1", null);
        var langT2: GetText = Lang.t;
        var192[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_TAUNT_BOURVIL_2 || Dooku phase Up taunt vs Bourvil 2", null);
        var langT3: GetText = Lang.t;
        var192[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_TAUNT_BOURVIL_3 || Dooku phase Up taunt vs Bourvil 3", null);
        var langT4: GetText = Lang.t;
        var192[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_TAUNT_BOURVIL_4 || Dooku phase Up taunt vs Bourvil 4", null);
        var langT5: GetText = Lang.t;
        var192[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_TAUNT_BOURVIL_5 || Dooku phase Up taunt vs Bourvil 5", null);
        this.levelUptauntsBourvil = cast hl.types.ArrayObj.alloc(var192);
        var var224: hl.NativeArray<String> = new hl.NativeArray<String>(2);
        var langT6: GetText = Lang.t;
        var224[0] = GetText.inlineL113(langT6, "DLCP_DOOKU_TAUNT_DOOKU_1 || Dooku phase Up taunt vs Dooku 1", null);
        var langT7: GetText = Lang.t;
        var224[1] = GetText.inlineL113(langT7, "DLCP_DOOKU_TAUNT_DOOKU_2 || Dooku phase Up taunt vs Dooku 2", null);
        this.levelUptauntsDooku = cast hl.types.ArrayObj.alloc(var224);
        var var240: hl.NativeArray<String> = new hl.NativeArray<String>(6);
        var langT8: GetText = Lang.t;
        var240[0] = GetText.inlineL113(langT8, "DLCP_DOOKU_TAUNT_1 || Dooku taunt 1", null);
        var langT9: GetText = Lang.t;
        var240[1] = GetText.inlineL113(langT9, "DLCP_DOOKU_TAUNT_2 || Dooku taunt 2", null);
        var langT10: GetText = Lang.t;
        var240[2] = GetText.inlineL113(langT10, "DLCP_DOOKU_TAUNT_3 || Dooku taunt 3", null);
        var langT11: GetText = Lang.t;
        var240[3] = GetText.inlineL113(langT11, "DLCP_DOOKU_TAUNT_4 || Dooku taunt 4", null);
        var langT12: GetText = Lang.t;
        var240[4] = GetText.inlineL113(langT12, "DLCP_DOOKU_TAUNT_5 || Dooku taunt 5", null);
        var langT13: GetText = Lang.t;
        var240[5] = GetText.inlineL113(langT13, "DLCP_DOOKU_TAUNT_6 || Dooku taunt 6", null);
        this.levelUptaunts = cast hl.types.ArrayObj.alloc(var240);
        var var280: hl.NativeArray<String> = new hl.NativeArray<String>(6);
        var langT14: GetText = Lang.t;
        var280[0] = GetText.inlineL113(langT14, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_1 || Dooku vs bourvil in combat taunt 1", null);
        var langT15: GetText = Lang.t;
        var280[1] = GetText.inlineL113(langT15, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_2 || Dooku vs bourvil in combat taunt 2", null);
        var langT16: GetText = Lang.t;
        var280[2] = GetText.inlineL113(langT16, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_3 || Dooku vs bourvil in combat taunt 3", null);
        var langT17: GetText = Lang.t;
        var280[3] = GetText.inlineL113(langT17, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_4 || Dooku vs bourvil in combat taunt 4", null);
        var langT18: GetText = Lang.t;
        var280[4] = GetText.inlineL113(langT18, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_5 || Dooku vs bourvil in combat taunt 5", null);
        var langT19: GetText = Lang.t;
        var280[5] = GetText.inlineL113(langT19, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_6 || Dooku vs bourvil in combat taunt 6", null);
        this.inCombatTauntsBourvil = cast hl.types.ArrayObj.alloc(var280);
        var var320: hl.NativeArray<String> = new hl.NativeArray<String>(6);
        var langT20: GetText = Lang.t;
        var320[0] = GetText.inlineL113(langT20, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_1 || Dooku vs Dooku in combat taunt 1", null);
        var langT21: GetText = Lang.t;
        var320[1] = GetText.inlineL113(langT21, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_2 || Dooku vs Dooku in combat taunt 2", null);
        var langT22: GetText = Lang.t;
        var320[2] = GetText.inlineL113(langT22, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_3 || Dooku vs Dooku in combat taunt 3", null);
        var langT23: GetText = Lang.t;
        var320[3] = GetText.inlineL113(langT23, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_4 || Dooku vs Dooku in combat taunt 4", null);
        var langT24: GetText = Lang.t;
        var320[4] = GetText.inlineL113(langT24, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_5 || Dooku vs Dooku in combat taunt 5", null);
        var langT25: GetText = Lang.t;
        var320[5] = GetText.inlineL113(langT25, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_6 || Dooku vs Dooku in combat taunt 6", null);
        this.inCombatTauntsDooku = cast hl.types.ArrayObj.alloc(var320);
        var var360: hl.NativeArray<String> = new hl.NativeArray<String>(6);
        var langT26: GetText = Lang.t;
        var360[0] = GetText.inlineL113(langT26, "DLCP_DOOKU_COMBAT_TAUNT_1 || Dooku vs any in combat taunt 1", null);
        var langT27: GetText = Lang.t;
        var360[1] = GetText.inlineL113(langT27, "DLCP_DOOKU_COMBAT_TAUNT_2 || Dooku vs any in combat taunt 2", null);
        var langT28: GetText = Lang.t;
        var360[2] = GetText.inlineL113(langT28, "DLCP_DOOKU_COMBAT_TAUNT_3 || Dooku vs any in combat taunt 3", null);
        var langT29: GetText = Lang.t;
        var360[3] = GetText.inlineL113(langT29, "DLCP_DOOKU_COMBAT_TAUNT_4 || Dooku vs any in combat taunt 4", null);
        var langT30: GetText = Lang.t;
        var360[4] = GetText.inlineL113(langT30, "DLCP_DOOKU_COMBAT_TAUNT_5 || Dooku vs any in combat taunt 5", null);
        var langT31: GetText = Lang.t;
        var360[5] = GetText.inlineL113(langT31, "DLCP_DOOKU_COMBAT_TAUNT_6 || Dooku vs any in combat taunt 6", null);
        this.inCombatTaunts = cast hl.types.ArrayObj.alloc(var360);
        var var400: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT32: GetText = Lang.t;
        var400[0] = GetText.inlineL113(langT32, "DLCP_DOOKU_HIT_CAT_1 || Dooku hit by cat reaction 1", null);
        var langT33: GetText = Lang.t;
        var400[1] = GetText.inlineL113(langT33, "DLCP_DOOKU_HIT_CAT_2 || Dooku hit by cat reaction 2", null);
        var langT34: GetText = Lang.t;
        var400[2] = GetText.inlineL113(langT34, "DLCP_DOOKU_HIT_CAT_3 || Dooku hit by cat reaction 3", null);
        var langT35: GetText = Lang.t;
        var400[3] = GetText.inlineL113(langT35, "DLCP_DOOKU_HIT_CAT_4 || Dooku hit by cat reaction 4", null);
        this.hitByCatTaunts = cast hl.types.ArrayObj.alloc(var400);
        var var428: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT36: GetText = Lang.t;
        var428[0] = GetText.inlineL113(langT36, "DLCP_DOOKU_HERO_USE_BAT_1 || Dooku vs hero use bat volley 1", null);
        var langT37: GetText = Lang.t;
        var428[1] = GetText.inlineL113(langT37, "DLCP_DOOKU_HERO_USE_BAT_2 || Dooku vs hero use bat volley 2", null);
        var langT38: GetText = Lang.t;
        var428[2] = GetText.inlineL113(langT38, "DLCP_DOOKU_HERO_USE_BAT_3 || Dooku vs hero use bat volley 3", null);
        var langT39: GetText = Lang.t;
        var428[3] = GetText.inlineL113(langT39, "DLCP_DOOKU_HERO_USE_BAT_4 || Dooku vs hero use bat volley 4", null);
        this.playerUseBatVolleyTaunts = cast hl.types.ArrayObj.alloc(var428);
        var var456: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT40: GetText = Lang.t;
        var456[0] = GetText.inlineL113(langT40, "DLCP_DOOKU_HIT_VK_BOURVIL_1 || Dooku hit by vampire killer as bourvil 1", null);
        var langT41: GetText = Lang.t;
        var456[1] = GetText.inlineL113(langT41, "DLCP_DOOKU_HIT_VK_BOURVIL_2 || Dooku hit by vampire killer as bourvil 2", null);
        var langT42: GetText = Lang.t;
        var456[2] = GetText.inlineL113(langT42, "DLCP_DOOKU_HIT_VK_BOURVIL_3 || Dooku hit by vampire killer as bourvil 3", null);
        var langT43: GetText = Lang.t;
        var456[3] = GetText.inlineL113(langT43, "DLCP_DOOKU_HIT_VK_BOURVIL_4 || Dooku hit by vampire killer as bourvil 4", null);
        this.hitVampireKillerAsBourvilTaunts = cast hl.types.ArrayObj.alloc(var456);
        var var484: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT44: GetText = Lang.t;
        var484[0] = GetText.inlineL113(langT44, "DLCP_DOOKU_HIT_VK_1 || Dooku hit by vampire killer as any 1", null);
        var langT45: GetText = Lang.t;
        var484[1] = GetText.inlineL113(langT45, "DLCP_DOOKU_HIT_VK_2 || Dooku hit by vampire killer as any 2", null);
        var langT46: GetText = Lang.t;
        var484[2] = GetText.inlineL113(langT46, "DLCP_DOOKU_HIT_VK_3 || Dooku hit by vampire killer as any 3", null);
        var langT47: GetText = Lang.t;
        var484[3] = GetText.inlineL113(langT47, "DLCP_DOOKU_HIT_VK_4 || Dooku hit by vampire killer as any 4", null);
        this.hitVampireKillerAsAnyTaunts = cast hl.types.ArrayObj.alloc(var484);
        var var512: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT48: GetText = Lang.t;
        var512[0] = GetText.inlineL113(langT48, "DLCP_DOOKU_BOURVIL_DEATH_1 || Dooku kill bourvil 1", null);
        var langT49: GetText = Lang.t;
        var512[1] = GetText.inlineL113(langT49, "DLCP_DOOKU_BOURVIL_DEATH_2 || Dooku kill bourvil 2", null);
        var langT50: GetText = Lang.t;
        var512[2] = GetText.inlineL113(langT50, "DLCP_DOOKU_BOURVIL_DEATH_3 || Dooku kill bourvil 3", null);
        var langT51: GetText = Lang.t;
        var512[3] = GetText.inlineL113(langT51, "DLCP_DOOKU_BOURVIL_DEATH_4 || Dooku kill bourvil 4", null);
        this.deathTauntsBourvil = cast hl.types.ArrayObj.alloc(var512);
        var var540: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT52: GetText = Lang.t;
        var540[0] = GetText.inlineL113(langT52, "DLCP_DOOKU_ALUCARD_DEATH_1 || Dooku kill ALUCARD 1", null);
        var langT53: GetText = Lang.t;
        var540[1] = GetText.inlineL113(langT53, "DLCP_DOOKU_ALUCARD_DEATH_2 || Dooku kill ALUCARD 2", null);
        var langT54: GetText = Lang.t;
        var540[2] = GetText.inlineL113(langT54, "DLCP_DOOKU_ALUCARD_DEATH_3 || Dooku kill ALUCARD 3", null);
        var langT55: GetText = Lang.t;
        var540[3] = GetText.inlineL113(langT55, "DLCP_DOOKU_ALUCARD_DEATH_4 || Dooku kill ALUCARD 4", null);
        this.deathTauntsAlucard = cast hl.types.ArrayObj.alloc(var540);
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
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_001.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_002.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_003.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_004.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_005.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_006.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_007.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_008.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_009.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_010.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_011.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_012.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_013.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_014.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_015.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_016.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_017.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_018.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Dracula_text_019.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DookuHumanoid.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DookuHumanoid0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("DookuHumanoid", "default", null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> true, true, null);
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
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/DookuHumanoid_tracks.json", hxd.res.Resource));
        this.initScarf();
        if (!this.started) {
            this.visible = false;
            this.spr.set_visible(false);
            this.setAffectS(21, 99999.0, 0.0, null);
            this.setAffectS(18, 99999.0, 0.0, null);
            this.setAffectS(5, 99999.0, 0.0, null);
            this.ignoreDetection = true;
        }
    }

    public function initScarf(): Void {
        var segSpr: HSpriteBE;
        var pivot2: SpritePivot;
        if (this.scarf != null) {
            this.scarf.dispose();
        }
        this.scarf = tool.ScarfSegment.ScarfManager.create(this, "DookuScarf");
        for (s in this.scarf.scarfs) {
            for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                segSpr = seg.spr;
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
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(180355072);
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
                    cdInst = new tool.Cooldown.CdInst(180355072, var21);
                    cd2.fastCheck.set(180355072, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var cdInst: tool.Cooldown.CdInst;
        var var19: (Void -> Float);
        var var21: ((Float) -> Void);
        var cdInst2: tool.Cooldown.CdInst;
        var var143: Float;
        var var145: Float;
        var var152: Float;
        var var165: Float;
        var var177: Int;
        var cd2: tool.Cooldown = this.cd;
        var var60: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1629487104);
        if (get2 == null || var60 >= get2.frames || !false) {
            if (var60 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var60;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1629487104, var60);
                    cd2.fastCheck.set(1629487104, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.tryToPreventDeath(a, prevLife);
        var tw2: Tweenie = this.tw;
        var var18: (Void -> Dynamic) = () -> this.spr.alpha;
        if (var18 == null) {
            var19 = null;
        } else {
            var19 = () -> cast(var18(), Float);
        }
        var var20: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
        var21 = var20;
        tw2.terminate_(var19, var21, false);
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
        var var91: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(180355072);
        if (get3 == null || var91 >= get3.frames || !false) {
            if (var91 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var91;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(180355072, var91);
                    cd3.fastCheck.set(180355072, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.delayer.cancelById("onLevelUp");
        this.delayer.cancelById("shootExploBall");
        var var114: Int = (cast(this.shootAngInf.props.count, Int) : Int) * 2;
        for (i in 0...var114) {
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
        this.setAffectS(5, 99999.0, 0.0, null);
        var gameHero2: en.Hero = this._level.game.hero;
        if (gameHero2 == null) {
            var143 = 99999.0;
        } else {
            if (gameHero2 == null) {
                var145 = 99999.0;
            } else {
                var152 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var165 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                var145 = var152 * var152 + var165 * var165;
            }
            var143 = Math.sqrt(var145);
        }
        if (var143 <= 5.0) {
            var gameHero: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var177 = this.dir;
            } else {
                var177 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var194: Float = Math.random() * 0.19999999999999996;
            gameHero3.bump(var177 * (1.0 + var194), -(0.2 + Math.random() * 0.3), null);
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> Audio.ME.stopMusic(1.5), 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_dracula_death.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null), 0, null);
        gc.cm.__add((__anon_29174).bind(__ClosureCtx_14596.Ctx(this, gc)), 0, null);
        gc.cm.__add(__anon_29176, 0, "next1");
        gc.cm.__add(() -> FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16777215, 432.0, cast 4, cast 1, null), 0, null);
        gc.cm.__add(() -> this._level.fx.playDookuAnim(this.sbDookuFx, "fxDookuDeath", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 400.79999999999995, this.dir, false, 1.0, cast 1), 0, null);
        gc.cm.__add((__anon_29179).bind(__ClosureCtx_14596.Ctx(this, gc)), 0, null);
        gc.cm.__add(__anon_29183, 0, "next2");
        gc.cm.__add(() -> this.spr.alpha = 0.0, 0, null);
        gc.cm.__add(() -> this.spr.set_visible(false), 0, null);
        gc.cm.__add(() -> this.visible = false, 0, null);
        gc.cm.__add(__anon_29187, 1000, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        var var42: Int;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                if (e == null) {
                    var42 = this.dir;
                } else {
                    var42 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                e.openAndUnlock(-var42);
            }
        } else {
            var managerCd: tool.Cooldown = this.manager.cd;
            var var61: Float = Math.ffloor(14.5 * this.manager.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = managerCd.fastCheck.get(1671430144);
            if (get2 == null || var61 >= get2.frames || !false) {
                if (var61 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        managerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        managerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var61;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1671430144, var61);
                        managerCd.fastCheck.set(1671430144, cdInst);
                        managerCd.cdList.push(cdInst);
                    }
                }
            }
            var managerCd2: tool.Cooldown = this.manager.cd;
            var var90: Float = Math.ffloor(9.3 * this.manager.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = managerCd2.fastCheck.get(1673527296);
            if (get3 == null || var90 >= get3.frames || !false) {
                if (var90 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        managerCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        managerCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var90;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1673527296, var90);
                        managerCd2.fastCheck.set(1673527296, cdInst2);
                        managerCd2.cdList.push(cdInst2);
                    }
                }
            }
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
                taunt = this.levelUptauntsDooku[Std.random(this.levelUptauntsDooku.length - 1 + 1)];
            } else {
                taunt = this.levelUptaunts[Std.random(this.levelUptaunts.length - 1 + 1)];
            }
        } else {
            taunt = this.levelUptauntsBourvil[Std.random(this.levelUptauntsBourvil.length - 1 + 1)];
        }
        this.sayTaunt(taunt, 5, 8);
    }

    public function sayCombatTaunt(): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var taunt: String;
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = 18.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1675624448)) {
            var10 = true;
        } else {
            var var34: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1675624448);
            if (get2 == null || var34 >= get2.frames || !false) {
                if (var34 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var34;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1675624448, var34);
                        cd2.fastCheck.set(1675624448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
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
        var var22: Bool;
        var var69: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var sourceItemKind: tool.InventItemKind;
        var var14: String = "";
        var var32: String;
        var sourceItemKind2: tool.InventItemKind;
        var var113: Bool;
        var cd3: tool.Cooldown;
        var var125: Float;
        var var36: Bool;
        var var132: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onDamage(a);
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.VampireKiller)) {
            if (!this._level.game.hero.hasSkin(null, "RichterROB") && !this._level.game.hero.hasSkin(null, "Simon") && !this._level.game.hero.hasSkin(null, "Trevor")) {
                taunt = this.hitVampireKillerAsAnyTaunts[Std.random(this.hitVampireKillerAsAnyTaunts.length - 1 + 1)];
            } else {
                taunt = this.hitVampireKillerAsBourvilTaunts[Std.random(this.hitVampireKillerAsBourvilTaunts.length - 1 + 1)];
            }
            var cd2: tool.Cooldown = this.cd;
            var var64: Float = 31.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1677721600)) {
                var22 = true;
            } else {
                var69 = Math.ffloor(var64 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1677721600);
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
                            cdInst = new tool.Cooldown.CdInst(1677721600, var69);
                            cd2.fastCheck.set(1677721600, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var22 = false;
            }
            if (!var22) {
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
                taunt = this.hitByCatTaunts[Std.random(this.hitByCatTaunts.length - 1 + 1)];
                cd3 = this.cd;
                var125 = 31.0 * this.cd.baseFps;
                if (cd3.fastCheck.exists(1679818752)) {
                    var36 = true;
                } else {
                    var132 = Math.ffloor(var125 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(1679818752);
                    if (get3 == null || var132 >= get3.frames || !false) {
                        if (var132 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var132;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1679818752, var132);
                                cd3.fastCheck.set(1679818752, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var36 = false;
                }
                if (!var36) {
                    this.sayTaunt(taunt, 5, 10);
                }
            }
        }
    }

    public function onHeroUseSkill(item: String): Void {
        var var17: Bool;
        var var34: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (item == "BatVolley") {
            var taunt: String = this.playerUseBatVolleyTaunts[Std.random(this.playerUseBatVolleyTaunts.length - 1 + 1)];
            var cd2: tool.Cooldown = this.cd;
            var var29: Float = 31.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1681915904)) {
                var17 = true;
            } else {
                var34 = Math.ffloor(var29 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1681915904);
                if (get2 == null || var34 >= get2.frames || !false) {
                    if (var34 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var34;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1681915904, var34);
                            cd2.fastCheck.set(1681915904, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            if (!var17) {
                this.sayTaunt(taunt, 5, 10);
            }
        }
    }

    public function sayTaunt(str: String, minWaitTime: Int = 8, maxWaitTime: Int = 16): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = Math.ffloor((minWaitTime + Std.random(maxWaitTime - minWaitTime + 1)) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1031798784);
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
                    cdInst = new tool.Cooldown.CdInst(1031798784, var30);
                    cd2.fastCheck.set(1031798784, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.closeSay();
        super.say(str, 0, 0, 0);
    }

    public override function initSkills(): Void {
        var var197: (Void -> Void);
        var var203: ((Float) -> Void);
        super.initSkills();
        this.initCCAttack("cc", "cc1", ["atkALoad", "atkAEnd"], ["fxAtkAload", "fxAtkAEnd"], true);
        this.initCCAttack("cc1", "cc2", ["atkBLoad", "atkBEnd"], ["fxAtkBLoad", "fxAtkBEnd"]);
        this.initCCAttack("cc2", null, ["atkCLoad", "atkCEnd"], ["fxAtkCLoad", "fxAtkCEnd"], true);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shootGrid");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        var var15: Int;
        atk.playChargeSfx(null, null, false, 0.0, null);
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
        atk.dynOnExecute = (__anon_29193).bind(__ClosureCtx_14610.Ctx(inf, atk, this), _);
        atk.dynOnInterrupt = (_arg) -> this.delayer.cancelById("shootBall");
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("magmaBall");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, null, null);
        atk1.dynOnChargeStart = () -> {
        var var15: Int;
        atk1.playChargeSfx(null, null, false, 0.0, null);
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
        var shootAng: Float;
        var spawnSpeed: Null<Float>;
        var anyBullet: Bool;
        var magmaBallHei2: Int;
        var magmaBall2: Array<Dynamic>;
        var var65: en.mob.boss.Dooku;
        var magmaBallWid2: Int;
        var var68: en.mob.boss.Dooku;
        var magmaBallWid4: Int;
        var delay: Float;
        this.spr.get_anim().play("atkCoatLoop", null, null).loop(null);
        var var45: Int = (this.lockedDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var45) {
            this.onDirChange(var45);
        }
        this.dir = var45;
        var dir2: Int = this.dir;
        if (dir2 == -1) {
            shootAng = Math.PI;
        } else {
            shootAng = 0.0;
        }
        var speed: Null<Float> = inf1.props.speed;
        var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (bossRushModifiers2.enabled) {
            spawnSpeed = this.bossRushModifiers.magmaBallDelay;
        } else {
            spawnSpeed = inf1.props.delay;
        }
        var delayQ: Null<Float> = spawnSpeed;
        var maxDelay: Float = 0.0;
        var magmaBallWid3: Int = this.magmaBallWid;
        for (sx in 0...magmaBallWid3) {
            anyBullet = false;
            magmaBallHei2 = this.magmaBallHei;
            for (sy in 0...magmaBallHei2) {
                magmaBall2 = this.magmaBall;
                var65 = this;
                magmaBallWid2 = var65.magmaBallWid;
                if (magmaBall2[sx + sy * var65.magmaBallWid]) {
                    anyBullet = true;
                    break;
                }
            }
            if (!anyBullet) {
                continue;
            }
            var68 = this;
            magmaBallWid4 = var68.magmaBallWid;
            delay = (var68.magmaBallWid - 1 - sx) * cast(spawnSpeed, Float);
            if (maxDelay < delay) {
                maxDelay = delay;
            }
            this.delayer.addS("shootMagmaBall", (__anon_29199).bind(__ClosureCtx_14616.Ctx(this, inf1, atk1, shootAng, speed, sx)), delay);
        }
        var waitTime: Float = inf1.lockAiAfter;
        var bossRushModifiers3: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (bossRushModifiers3.enabled) {
            var bossRushModifiersMagmaBallCd: Float = this.bossRushModifiers.magmaBallCd;
            if (bossRushModifiersMagmaBallCd > 0.0) {
                waitTime = this.bossRushModifiers.magmaBallCd;
            }
        }
        this.delayer.addS("shootMagmaBall", (__anon_29202).bind(__ClosureCtx_14619.Ctx(this, waitTime)), maxDelay);
        return;
    };
        atk1.dynOnInterrupt = (_arg) -> this.delayer.cancelById("shootMagmaBall");
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("batVolley");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, null, null);
        var propsCount2: Int = cast(inf2.props.count, Int);
        var var27: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            var27[propsCount2 - 1] = cast(null, Int);
        }
        var spawnOrder: Array<Int> = var27;
        var propsCount3: Null<Int> = inf2.props.count;
        for (i in 0...cast(propsCount3, Int)) {
            spawnOrder[i] = i;
        }
        atk2.dynOnChargeStart = () -> {
        atk2.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("atkBatVolleyLoad", null, null).play("atkBatVolleyLoop", 99999, true);
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        return;
    };
        atk2.dynOnExecute = (__anon_29205).bind(__ClosureCtx_14625.Ctx(this, inf2, atk2, spawnOrder), _);
        atk2.dynOnInterrupt = (_arg) -> this.delayer.cancelById("shootBat");
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shadowStep");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addSurroundingCircle(inf3.radius);
        atk3.canUse = () -> this.cd.fastCheck.exists(39845888);
        if (this.bossLevel >= 3) {
            atk3.chargeMul = this.speedMultiplier;
        }
        atk3.dynOnChargeStart = (__anon_29211).bind(__ClosureCtx_14621.Ctx(this, inf3, atk3));
        atk3.dynOnExecute = (__anon_29214).bind(__ClosureCtx_14621.Ctx(this, inf3, atk3), _);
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
        atk4.dynOnChargeStart = (__anon_29219).bind(__ClosureCtx_14621.Ctx(this, inf4, atk4));
        atk4.dynOnExecute = (inf) -> {
        var var40: Int;
        var var4: Float;
        this.spr.alpha = 1.0;
        this.setPosCase(this.tcx, this.tcy, null, null);
        atk4.playReleaseSfx(null, null, false, 0.0, null);
        var nextAnticipatedAttack2: en.mob.boss.DookuAction = this.nextAnticipatedAttack;
        if (nextAnticipatedAttack2 == en.mob.boss.DookuAction.BatVolley) {
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
        } else {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var40 = this.dir;
            } else {
                var4 = this.cx;
                var4 += this.xr;
                var4 *= 24.0;
                var40 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var4 ? -1 : 1);
            }
            var var51: Int = (var40 >= 0 ? 1 : -1);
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
        atk5.dynOnChargeStart = () -> this.sayCombatTaunt();
        atk5.dynOnCharging = __anon_29225;
        atk5.dynOnAttackAnim = __anon_29226;
        atk5.dynOnExecute = (__anon_29227).bind(__ClosureCtx_14614.Ctx(this, atk5), _);
        atk5.dynOnInterrupt = function(r: Float) {
        var propsCount: Null<Int> = this.shootAngInf.props.count;
        for (i in 0...cast(propsCount, Int)) {
            this.delayer.cancelById("shootExploBall" + i);
        }
    };
        inf = super.getOldSkillInfos("pillar");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk6.addFrontCircle(inf.radius, false, null);
        atk6.dynOnChargeStart = () -> this.sayCombatTaunt();
        atk6.dynOnCharging = __anon_29232;
        atk6.dynOnAttackAnim = __anon_29233;
        atk6.dynOnExecute = (__anon_29234).bind(__ClosureCtx_14621.Ctx(this, inf, atk6), _);
        atk6.dynOnInterrupt = __anon_29236;
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grab");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        atk7.addFrontCircle(inf5.radius, false, cast(inf5.props.distance, Float) * this.dir);
        atk7.canUseOn = (e) -> Std.is(e, en.Hero);
        atk7.dynOnChargeStart = () -> {
        var var41: Float;
        var cdInst: tool.Cooldown.CdInst;
        var play2: AnimManager = this.spr.get_anim().play("atkSoulDrainCharge", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            var var14: AnimInstance = play2.stack[play2.stack.length - 1];
            var chargeAnimSpd2: Float = cast(inf5.chargeAnimSpd, Float);
            var bossLevel2: Int = this.bossLevel;
            if (bossLevel2 >= 3) {
                var41 = 1.0 + (1.0 - this.speedMultiplier);
            } else {
                var41 = 1.0;
            }
            var14.speed = chargeAnimSpd2 * var41;
        }
        play2.stopOnLastFrame();
        this.setAffectS(5, inf5.charge * 1.2, 0.0, null);
        this.setAffectS(80, inf5.charge * 1.2, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var70: Float = Math.ffloor(inf5.charge * 1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1669332992);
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
                    cdInst = new tool.Cooldown.CdInst(1669332992, var70);
                    cd2.fastCheck.set(1669332992, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atk7.dynOnExecute = (inf) -> {
        var hero: en.Hero;
        var grabbedHero2: en.Hero;
        var grabbedHero3: en.Hero;
        var var114: Int;
        var var117: Float;
        var var18: Float;
        var var124: Int;
        var lockTime: Float;
        var var86: Float;
        atk7.playReleaseSfx(null, null, false, 0.0, null);
        if (this.nemesisTarget != null && Std.is(this.nemesisTarget, en.Hero)) {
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
            if (areaTouch && attackData.hitResult != HitResult.Miss) {
                this.spr.get_anim().play("atkSoulDrainGrab", null, null).play("atkSoulDrainGrabLoop", 99999, true);
                atk7.playHitSfx(null, null, false, 0.0, null);
                hero = (cast this.nemesisTarget : en.Hero);
                this.grabbedHero = hero;
                grabbedHero2 = this.grabbedHero;
                grabbedHero3 = this.grabbedHero;
                if (this == null) {
                    var114 = grabbedHero3.dir;
                } else {
                    var117 = grabbedHero3.cx + grabbedHero3.xr;
                    var18 = this.cx;
                    var18 += this.xr;
                    var18 *= 24.0;
                    var114 = (var18 < var117 * 24.0 ? -1 : 1);
                }
                var124 = (var114 >= 0 ? 1 : -1);
                if (grabbedHero2.onDirChange != null && grabbedHero2.dir != var124) {
                    grabbedHero2.onDirChange(var124);
                }
                grabbedHero2.dir = var124;
                this.grabbedHero.spr.get_anim().play("Choke", null, null).loop(null);
                lockTime = this.getOldSkillInfos("soulEater").charge + inf5.lockAiAfter + 0.1;
                this.grabbedHero.lockControlsS(lockTime);
                this.grabbedHero.setAffectS(80, lockTime, 0.0, null);
                this.setDepth(Const.DP_ROOM_MAIN);
                this.forcedNextAttack = en.mob.boss.DookuAction.SoulEater;
                this.resetAndWait(inf5.lockAiAfter);
                return;
            }
            this.spr.get_anim().play("atkSoulDrainMissed", null, null).play("idle", 99999, true);
            var var82: en.mob.boss.Dooku = this;
            var var16: Float = inf5.lockAiAfter;
            var bossLevel2: Int = this.bossLevel;
            if (bossLevel2 >= 3) {
                var86 = this.speedMultiplier;
            } else {
                var86 = 1.0;
            }
            var16 *= var86;
            var82.resetAndWait(var16);
            return;
        }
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
            var var29: en.mob.boss.Dooku = this;
            var var10: Float = inf5.lockAiAfter;
            var bossLevel2: Int = this.bossLevel;
            if (bossLevel2 >= 3) {
                var12 = this.speedMultiplier;
            } else {
                var12 = 1.0;
            }
            var10 *= var12;
            var29.resetAndWait(var10);
        }
        return;
    };
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("soulEater");
        var atk8: tool.skill.OldMobSkill = super.createOldMobSkill(inf6);
        var ticksDone: Array<Int> = [0];
        var var44: (Void -> Int) = (__anon_29241).bind(__ClosureCtx_14637.Ctx(this, atk8, ticksDone));
        var197 = var44;
        atk8.dynOnChargeStart = var197;
        atk8.dynOnCharging = (inf) -> {
        var dmg: Float;
        var var39: String;
        var var28: Array<Float>;
        var var84: Float;
        var var31: Float;
        var var94: Float;
        var var106: Float;
        var var119: Float;
        var var137: Float;
        var var153: Float;
        var var161: Float;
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
        while (true) {
            var var55: Int = ticksDone[0];
            if (var55 >= tickToDo) {
                break;
            }
            var var66: Int = Std.int(this.maxLife * cast(inf6.props.life, Float));
            this.heal(var66);
            var power2: Dynamic = inf6.power;
            if (power2 == null) {
                dmg = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(power2);
                switch (typeof2) {
                    case TInt, TFloat:
                        dmg = cast(power2, Float);
                    case TBool:
                        dmg = (cast(power2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var25):
                        if (var25 != hl.types.ArrayBase) {
                            if (var25 != String) {
                                dmg = 0.0;
                            } else {
                                if (power2 == null) {
                                    var39 = null;
                                } else {
                                    var39 = Std.string(power2);
                                }
                                dmg = cast(Std.parseInt("0x" + var39.substr(1, 999)), Int);
                            }
                        } else {
                            var28 = power2;
                            if (var28.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var84 = var28[0];
                                    if (null == null) {
                                        var31 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var94 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var94;
                                        var31 = 0.9 + ((Std.int(var94) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var106 = var84 * var31;
                                    if (Type.typeof(var28[0]) == Type.ValueType.TInt) {
                                        var119 = Std.int((var106 > 0.0 ? var106 + 0.5 : (var106 < 0.0 ? var106 - 0.5 : 0.0)));
                                    } else {
                                        var119 = var106;
                                    }
                                    dmg = var119;
                                } else {
                                    dmg = var28[0];
                                }
                            } else {
                                if (false) {
                                    dmg = (var28[0] + var28[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var137 = var28[0];
                                        dmg = var137 + Math.random() * (var28[1] - var137);
                                    } else {
                                        var153 = var28[0];
                                        var161 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var161;
                                        dmg = var153 + ((Std.int(var161) & 1073741823) : Int) % 10007 / 10007.0 * (var28[1] - var153);
                                    }
                                }
                            }
                        }
                    default:
                        dmg = 0.0;
                }
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
            a.addTag(7);
            tool.atk.AttackUtils.hit(a, this.grabbedHero);
            var var192: Array<Int> = ticksDone;
            var192[0]++;
        }
        return;
    };
        atk8.dynOnAttackAnim = __anon_29245;
        atk8.dynOnChargeComplete = (__anon_29246).bind(__ClosureCtx_14621.Ctx(this, inf6, atk8));
        var var46: ((Float) -> Int) = (this_) -> {
        var var6: Float;
        var var3: en.mob.boss.Dooku = this;
        var var4: Float = inf6.lockAiAfter;
        var bossLevel2: Int = this.bossLevel;
        if (bossLevel2 >= 3) {
            var6 = this.speedMultiplier;
        } else {
            var6 = 1.0;
        }
        var4 *= var6;
        var3.resetAndWait(var4);
        if (this.grabbedHero != null) {
            this.grabbedHero.unlockControls();
            this.grabbedHero.spr.get_anim().stopWithStateAnims();
            this.grabbedHero.removeAllAffects(80);
            this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
        }
        this.grabbedHero = null;
        var var16: Array<Int> = ticksDone;
        var16[0] = 1000;
        return 1000;
    };
        var203 = var46;
        atk8.dynOnInterrupt = var203;
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        var var4: Float;
        var var25: Float;
        var var29: Float;
        var var33: Float;
        this.bossRushModifiers.enabled = true;
        var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (bossRushProps.cd != null) {
            var4 = cast(bossRushProps.cd, Float);
        } else {
            var4 = 0.0;
        }
        bossRushModifiers2.magmaBallCd = var4;
        var bossRushModifiers3: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (bossRushProps.delay != null) {
            var25 = cast(bossRushProps.delay, Float);
        } else {
            var25 = 0.0;
        }
        bossRushModifiers3.magmaBallDelay = var25;
        var bossRushModifiers4: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (bossRushProps.speed != null) {
            var29 = cast(bossRushProps.speed, Float);
        } else {
            var29 = 0.0;
        }
        bossRushModifiers4.magmaBallSpeed = var29;
        var bossRushModifiers5: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (bossRushProps.lock != null) {
            var33 = cast(bossRushProps.lock, Float);
        } else {
            var33 = 0.0;
        }
        bossRushModifiers5.fireBallAdditionalDelay = var33;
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
        var var41: String;
        var var17: Int;
        var var21: hl.Ref<Int>;
        var var22: hl.Bytes;
        var var43: String;
        var image: hxd.res.Image;
        var pixels: hxd.Pixels;
        var width: Int;
        var height: Int;
        var var52: hl.NativeArray<Dynamic>;
        var pattern: en.mob.boss.Dooku.Pattern;
        var pixel: Int;
        var pixelCol: Int;
        var b: Bool;
        var dirPath: String = "textures/dookuPatterns";
        if (this.bossRushModifiers.enabled == true) {
            dirPath = dirPath + "/bossRush";
        }
        var elements: Array<hxd.res.Any> = ([] : Array<hxd.res.Any>);
        for (i in 0...count) {
            var41 = dirPath + "/" + name;
            var17 = i + 1;
            var21 = new hl.Ref(var17);
            var22 = Native.n6267_itos(var17, var21);
            var43 = var41 + (@:privateAccess String.__alloc__(var22, var17));
            var17 = elements.push(hxd.Res.load(var43 + ".png"));
        }
        for (element in elements) {
            if (!StringTools.startsWith(element.entry.name, name)) {
                continue;
            }
            image = element.toImage();
            pixels = image.getPixels(hxd.PixelFormat.RGBA, null);
            width = pixels.width;
            height = pixels.height;
            var17 = 0;
            var52 = new hl.NativeArray<Dynamic>(var17);
            pattern = new en.mob.boss.Dooku.Pattern(cast hl.types.ArrayObj.alloc(var52), width, height);
            for (y in 0...height) {
                for (x in 0...width) {
                    pixel = pixels.getPixel(x, y);
                    pixelCol = 16777216 + pixel;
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
        atk.playChargeSfx(null, null, false, 0.0, null);
        if (animAtk != null) {
            this.spr.get_anim().play(animAtk[0], null, null).stopOnLastFrame();
        }
        if (fxAtk != null) {
            var fx2: Fx = this._level.fx;
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            var var65: String = fxAtk[0];
            var var73: Float = this.cx + this.xr;
            var var81: Float = this.cy + this.yr;
            var dir2: Int = this.dir;
            var castSpeed: Float = atk.getCastSpeed();
            this.atkFx = fx2.playDookuAnim(sbDookuFx2, var65, var73 * 24.0, var81 * 24.0, dir2, false, 90, 1.0, castSpeed);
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
            var fx2: Fx = this._level.fx;
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            var var40: String = fxAtk[1];
            var var46: Float = this.cx + this.xr;
            var var53: Float = this.cy + this.yr;
            var dir2: Int = this.dir;
            var castSpeed: Float = atk.getCastSpeed();
            this.atkFx = fx2.playDookuAnim(sbDookuFx2, var40, var46 * 24.0, var53 * 24.0, dir2, false, 90, 1.0, castSpeed);
            this._level.fx.attachToEntity(this.atkFx, this, null, null);
        }
        return;
    };
        atk.dynOnChargeComplete = () -> atk.playReleaseSfx(null, null, false, 0.0, null);
        atk.dynOnExecute = (__anon_29256).bind(__ClosureCtx_14651.Ctx(comboAttack, inf, this), _);
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        atk.dynOnInterrupt = (__anon_29258).bind(__ClosureCtx_14653.Ctx(inf, this), _);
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
        var var56: Int;
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.tcx = x;
        this.tcy = y;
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
        s.playReleaseSfx(null, null, false, 0.0, null);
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
        var f: Float;
        if (this.curAction != en.mob.boss.DookuAction.Teleport && this.curAction != en.mob.boss.DookuAction.ShadowStep && !this.cd.fastCheck.exists(1629487104)) {
            if (this.grabbedHero != null || super.isChargingSkill("shadowStep") || super.isChargingSkill("grab") || this.cd.fastCheck.exists(1669332992)) {
                return;
            }
            if (x != 8 && x != 15 && x != 23) {
                super.setAffectS(x, sec, val, ignoreResist);
            } else {
                f = super.getDiminishingFactor(72, 2, 5, (cast 5) * 2.0);
                super.setAffectS(x, sec * f, val, ignoreResist);
            }
            return;
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        var var23: (Void -> Float);
        var var25: ((Float) -> Void);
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
            var tw2: Tweenie = this.tw;
            var var22: (Void -> Dynamic) = () -> this.spr.alpha;
            if (var22 == null) {
                var23 = null;
            } else {
                var23 = () -> cast(var22(), Float);
            }
            var var24: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
            var25 = var24;
            tw2.terminate_(var23, var25, false);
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
        var cdInst: tool.Cooldown.CdInst;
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
        var var22: Float = Math.ffloor(waitTime * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(180355072);
        if (get2 == null || var22 >= get2.frames || !false) {
            if (var22 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var22;
                } else {
                    cdInst = new tool.Cooldown.CdInst(180355072, var22);
                    cd2.fastCheck.set(180355072, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var actionNeedATp2: Bool;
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
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(180355072);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        if (!this.startAction(newAction)) {
            this.resetAndWait(cast 1);
        }
    }

    public function startAction(action: en.mob.boss.DookuAction): Bool {
        var pattern: en.mob.boss.Dooku.Pattern;
        var oldSkill7: OldSkill;
        var var125: Bool;
        var oldSkill8: OldSkill;
        var var135: Bool;
        var oldSkill9: OldSkill;
        var var145: Bool;
        var oldSkill10: OldSkill;
        var var156: Bool;
        var teleportDist: en.mob.boss.TeleportDistance;
        var avoidDirToBorder: Bool;
        var nextAnticipatedAttack2: en.mob.boss.DookuAction;
        var best: { var x: Int; var y: Int; };
        this.move.stop();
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
                if (super.canTeleportNow()) {
                    oldSkill7 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    var125 = Std.downcast(oldSkill7, tool.skill.OldMobSkill).isReady();
                } else {
                    var125 = false;
                }
                if (var125) {
                    oldSkill8 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    var135 = Std.downcast(oldSkill8, tool.skill.OldMobSkill).canUse();
                } else {
                    var135 = false;
                }
                if (var135) {
                    oldSkill9 = super.getOldSkill("shadowStep");
                    if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "shadowStep";
                    }
                    var145 = Std.downcast(oldSkill9, tool.skill.OldMobSkill).isReady();
                } else {
                    var145 = false;
                }
                if (var145) {
                    oldSkill10 = super.getOldSkill("shadowStep");
                    if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "shadowStep";
                    }
                    var156 = Std.downcast(oldSkill10, tool.skill.OldMobSkill).canUse();
                } else {
                    var156 = false;
                }
                if (var156 && this.aTarget != null && !super.moveBlocked() && !this._level.game.hasCinematic()) {
                    teleportDist = en.mob.boss.TeleportDistance.FarFromTarget;
                    avoidDirToBorder = true;
                    nextAnticipatedAttack2 = this.nextAnticipatedAttack;
                    if (nextAnticipatedAttack2 != null) {
                        switch (nextAnticipatedAttack2) {
                            case Cc, Grab:
                                teleportDist = en.mob.boss.TeleportDistance.CloseToTarget;
                                avoidDirToBorder = false;
                                best = this.pickBestTeleportPoint(teleportDist, avoidDirToBorder, true);
                                if (best != null) {
                                    if (this.bossLevel < 2) {
                                        return this.teleportTo(best.x, best.y);
                                    }
                                    return this.shadowStepTo(best.x, best.y);
                                }
                                return false;
                            case BatVolley:
                                if (this.roomMiddle != null) {
                                    this.shadowStepTo(this.roomMiddle.cx, this.roomMiddle.cy);
                                }
                                return true;
                            default:
                                best = this.pickBestTeleportPoint(teleportDist, avoidDirToBorder, true);
                                if (best != null) {
                                    if (this.bossLevel < 2) {
                                        return this.teleportTo(best.x, best.y);
                                    }
                                    return this.shadowStepTo(best.x, best.y);
                                }
                                return false;
                        }
                    }
                    best = this.pickBestTeleportPoint(teleportDist, avoidDirToBorder, true);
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

    public function pickBestTeleportPoint(teleportDistance: en.mob.boss.TeleportDistance, avoidDirToBorder: Bool = true, addRandom: Bool = true): { var x: Int; var y: Int; } {
        var item2: h2d.col.IPoint;
        var var26: LevelMap;
        var x2: Int;
        var y2: Int;
        var var30: LevelMap;
        var x3: Int;
        var var81: Int;
        var var96: Bool;
        var item3: h2d.col.IPoint;
        var var120: LevelMap;
        var roomAt: Room;
        var var128: Bool;
        var item4: h2d.col.IPoint;
        var var152: Float;
        var var158: Float;
        var var162: Float;
        var var165: Float;
        var var173: Bool;
        var var198: tool.DecisionHelper.DecisionElement;
        var hElementsCount5: Int;
        var item5: h2d.col.IPoint;
        var aTarget2: Entity;
        var var239: Bool;
        var hElementsCount6: Int;
        var item6: h2d.col.IPoint;
        var aTarget3: Entity;
        var var283: Bool;
        var hElementsCount7: Int;
        var item7: h2d.col.IPoint;
        var aTarget4: Entity;
        var var324: Bool;
        var hElementsCount8: Int;
        var item8: h2d.col.IPoint;
        var aTarget5: Entity;
        var var368: Bool;
        var var387: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item9: h2d.col.IPoint;
        var x4: Float;
        var y3: Float;
        var aTargetCx: Float;
        var aTargetCy: Float;
        var var413: Float;
        var var415: Float;
        var var432: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var item10: h2d.col.IPoint;
        var x5: Float;
        var y4: Float;
        var aTargetCx2: Float;
        var aTargetCy2: Float;
        var var460: Float;
        var var462: Float;
        var var480: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var item11: h2d.col.IPoint;
        var x6: Float;
        var y5: Float;
        var aTargetCx3: Float;
        var aTargetCy3: Float;
        var var508: Float;
        var var510: Float;
        if (teleportDistance == null) {
            teleportDistance = en.mob.boss.TeleportDistance.MidDistance;
        }
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var h: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, Std.int(inf.radius)) : Array<Dynamic>));
        var hElementsCount: Int = h.elementsCount;
        for (var54 in 0...hElementsCount) {
            if (!h.all[var54].out) {
                item2 = h.all[var54].item;
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                x2 = item2.x;
                y2 = item2.y;
                if (!(x2 < 0 || x2 >= var26.wid || y2 < 0 || y2 >= var26.hei || var26.collisions[x2 + y2 * var26.wid] & 1 != 0)) {
                    if (this._level == null) {
                        var30 = null;
                    } else {
                        var30 = this._level.map;
                    }
                    x3 = item2.x;
                    var81 = item2.y + 1;
                    var96 = !(x3 < 0 || x3 >= var30.wid || var81 < 0 || var81 >= var30.hei || var30.collisions[x3 + var81 * var30.wid] & 1 != 0);
                } else {
                    var96 = true;
                }
            } else {
                var96 = false;
            }
            if (var96) {
                h.all[var54].out = true;
            }
        }
        var hElementsCount2: Int = h.elementsCount;
        for (var105 in 0...hElementsCount2) {
            if (!h.all[var105].out) {
                item3 = h.all[var105].item;
                if (this._level == null) {
                    var120 = null;
                } else {
                    var120 = this._level.map;
                }
                roomAt = var120.getRoomAt(item3.x, item3.y);
                var128 = roomAt == null || !roomAt.hasMarkerAt("CustomSpot", item3.x, item3.y);
            } else {
                var128 = false;
            }
            if (var128) {
                h.all[var105].out = true;
            }
        }
        var hElementsCount3: Int = h.elementsCount;
        for (var137 in 0...hElementsCount3) {
            if (!h.all[var137].out) {
                item4 = h.all[var137].item;
                var152 = this.cx + this.xr;
                var158 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var162 = item4.x + 0.5;
                var165 = item4.y + 0.5;
                var173 = Math.sqrt((var152 - var162) * (var152 - var162) + (var158 - var165) * (var158 - var165)) < 3.0;
            } else {
                var173 = false;
            }
            if (var173) {
                h.all[var137].out = true;
            }
        }
        if (addRandom) {
            var hElementsCount4: Int = h.elementsCount;
            for (var182 in 0...hElementsCount4) {
                if (!h.all[var182].out) {
                    h.all[var182].item;
                    var198 = h.all[var182];
                    var198.score += Std.random(11);
                }
            }
        }
        if (this.battleZoneLeftX != null) {
            if (avoidDirToBorder) {
                hElementsCount5 = h.elementsCount;
                for (var208 in 0...hElementsCount5) {
                    if (!h.all[var208].out) {
                        item5 = h.all[var208].item;
                        if (Math.abs(cast(this.battleZoneLeftX, Float) - item5.x) < 7.0) {
                            aTarget2 = this.aTarget;
                            var239 = ((aTarget2.cx + aTarget2.xr) * 24.0 < item5.x ? 1 : -1) == -1;
                        } else {
                            var239 = false;
                        }
                    } else {
                        var239 = false;
                    }
                    if (var239) {
                        h.all[var208].out = true;
                    }
                }
                hElementsCount6 = h.elementsCount;
                for (var248 in 0...hElementsCount6) {
                    if (!h.all[var248].out) {
                        item6 = h.all[var248].item;
                        if (Math.abs(cast(this.battleZoneLeftX, Float) + this.battleZoneWid - item6.x) < 7.0) {
                            aTarget3 = this.aTarget;
                            var283 = ((aTarget3.cx + aTarget3.xr) * 24.0 < item6.x ? 1 : -1) == 1;
                        } else {
                            var283 = false;
                        }
                    } else {
                        var283 = false;
                    }
                    if (var283) {
                        h.all[var248].out = true;
                    }
                }
            }
            if (teleportDistance == en.mob.boss.TeleportDistance.FarFromTarget) {
                hElementsCount7 = h.elementsCount;
                for (var292 in 0...hElementsCount7) {
                    if (!h.all[var292].out) {
                        item7 = h.all[var292].item;
                        if (Math.abs(cast(this.battleZoneLeftX, Float) - item7.x) < 8.0) {
                            aTarget4 = this.aTarget;
                            var324 = ((aTarget4.cx + aTarget4.xr) * 24.0 < item7.x ? 1 : -1) == -1;
                        } else {
                            var324 = false;
                        }
                    } else {
                        var324 = false;
                    }
                    if (var324) {
                        h.all[var292].out = true;
                    }
                }
                hElementsCount8 = h.elementsCount;
                for (var333 in 0...hElementsCount8) {
                    if (!h.all[var333].out) {
                        item8 = h.all[var333].item;
                        if (Math.abs(cast(this.battleZoneLeftX, Float) + this.battleZoneWid - item8.x) < 8.0) {
                            aTarget5 = this.aTarget;
                            var368 = ((aTarget5.cx + aTarget5.xr) * 24.0 < item8.x ? 1 : -1) == 1;
                        } else {
                            var368 = false;
                        }
                    } else {
                        var368 = false;
                    }
                    if (var368) {
                        h.all[var333].out = true;
                    }
                }
            }
        }
        switch (teleportDistance) {
            case CloseToTarget:
                var hElementsCount9: Int = h.elementsCount;
                for (var378 in 0...hElementsCount9) {
                    if (!h.all[var378].out) {
                        var387 = h.all[var378];
                        score2 = var387.score;
                        item9 = h.all[var378].item;
                        x4 = item9.x;
                        y3 = item9.y;
                        aTargetCx = this.aTarget.cx;
                        aTargetCy = this.aTarget.cy;
                        var413 = Math.sqrt((x4 - aTargetCx) * (x4 - aTargetCx) + (y3 - aTargetCy) * (y3 - aTargetCy));
                        var415 = (var413 < 0.0 ? -var413 : var413);
                        var387.score = score2 + -(var415 < 0.0 ? 0.0 : (var415 > 15.0 ? 15.0 : var415)) * 5.0;
                    }
                }
            case FarFromTarget:
                var hElementsCount10: Int = h.elementsCount;
                for (var423 in 0...hElementsCount10) {
                    if (!h.all[var423].out) {
                        var432 = h.all[var423];
                        score3 = var432.score;
                        item10 = h.all[var423].item;
                        x5 = item10.x;
                        y4 = item10.y;
                        aTargetCx2 = this.aTarget.cx;
                        aTargetCy2 = this.aTarget.cy;
                        var460 = Math.sqrt((x5 - aTargetCx2) * (x5 - aTargetCx2) + (y4 - aTargetCy2) * (y4 - aTargetCy2));
                        var462 = (var460 < 0.0 ? -var460 : var460);
                        var432.score = score3 + (var462 < 0.0 ? 0.0 : (var462 > 13.0 ? 13.0 : var462)) * 0.7;
                    }
                }
            case MidDistance:
                var hElementsCount11: Int = h.elementsCount;
                for (var471 in 0...hElementsCount11) {
                    if (!h.all[var471].out) {
                        var480 = h.all[var471];
                        score4 = var480.score;
                        item11 = h.all[var471].item;
                        x6 = item11.x;
                        y5 = item11.y;
                        aTargetCx3 = this.aTarget.cx;
                        aTargetCy3 = this.aTarget.cy;
                        var508 = Math.sqrt((x6 - aTargetCx3) * (x6 - aTargetCx3) + (y5 - aTargetCy3) * (y5 - aTargetCy3));
                        var510 = (var508 < 0.0 ? -var508 : var508);
                        var480.score = score4 + (var510 < 0.0 ? 0.0 : (var510 > 12.0 ? 12.0 : var510)) * 0.1;
                    }
                }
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
        var var26: Bool;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var65: Bool;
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
        if (var19 > 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var19 = 0.08 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1688207360)) {
                var26 = true;
            } else {
                var49 = Math.ffloor(var19 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1688207360);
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
                            cdInst = new tool.Cooldown.CdInst(1688207360, var49);
                            cd2.fastCheck.set(1688207360, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var26 = false;
            }
            var65 = !var26;
        } else {
            var65 = false;
        }
        if (var65) {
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
            if (!(newCx < 0 || newCx >= map2.wid || newCy < 0 || newCy >= map2.hei || map2.collisions[newCx + newCy * map2.wid] & 1 != 0)) {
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
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.spr.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
        var6 = var5;
        tw2.terminate_(var4, var6, false);
        if (this.grabFxAlpha != null) {
            this.grabFxAlpha.endWithoutCallbacks();
        }
        super.destroy();
    }

    public override function getCLID(): Int {
        return en.mob.boss.Dooku.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out15: haxe.io.BytesBuffer;
        var var166: Int;
        var out16: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        var out33: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out34: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out35: haxe.io.BytesBuffer;
        var var406: Int;
        var out36: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var out44: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var out45: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out46: haxe.io.BytesBuffer;
        var bytesAlignBuffer3: hl.Bytes;
        var bytesAlignBuffer4: hl.Bytes;
        var bytesAlignBuffer5: hl.Bytes;
        var bytesAlignBuffer6: hl.Bytes;
        var bytesAlignBuffer7: hl.Bytes;
        var bytesAlignBuffer8: hl.Bytes;
        var vProjectileTags: Array<Int>;
        var out54: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var var708: Int;
        var out55: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var out56: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var out57: haxe.io.BytesBuffer;
        var out58: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var out59: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var out60: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.started ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var tcx2: Int = this.tcx;
        if (tcx2 >= 0 && tcx2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = tcx2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), tcx2);
            @:privateAccess out5.pos += 4;
        }
        var tcy2: Int = this.tcy;
        if (tcy2 >= 0 && tcy2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = tcy2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), tcy2);
            @:privateAccess out8.pos += 4;
        }
        var lockedDir2: Int = this.lockedDir;
        if (lockedDir2 >= 0 && lockedDir2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = lockedDir2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), lockedDir2);
            @:privateAccess out11.pos += 4;
        }
        var shootGrid2: Array<Null<Bool>> = cast this.shootGrid;
        if (shootGrid2 == null) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out12.b);
            var pos9: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var var131: Int = shootGrid2.length + 1;
            if (var131 >= 0 && var131 < 128) {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b10 = (@:privateAccess out13.b);
                pos10 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos10 + 1;
                b10[pos10] = var131;
            } else {
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b11 = (@:privateAccess out14.b);
                pos11 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos11 + 1;
                b11[pos11] = 128;
                out15 = __ctx.out;
                if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                    (@:privateAccess out15.__expand(0));
                }
                (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), var131);
                @:privateAccess out15.pos += 4;
            }
            for (var165 in shootGrid2) {
                var166 = (var165 ? 1 : 0);
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b12 = (@:privateAccess out16.b);
                pos12 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos12 + 1;
                b12[pos12] = var166;
            }
        }
        var shootGridWid2: Int = this.shootGridWid;
        if (shootGridWid2 >= 0 && shootGridWid2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out17.b);
            var pos13: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos13 + 1;
            b13[pos13] = shootGridWid2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out18.b);
            var pos14: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos14 + 1;
            b14[pos14] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), shootGridWid2);
            @:privateAccess out19.pos += 4;
        }
        var shootGridHei2: Int = this.shootGridHei;
        if (shootGridHei2 >= 0 && shootGridHei2 < 128) {
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                (@:privateAccess out20.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out20.b);
            var pos15: Int = (@:privateAccess out20.pos);
            @:privateAccess out20.pos = pos15 + 1;
            b15[pos15] = shootGridHei2;
        } else {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out21.b);
            var pos16: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos16 + 1;
            b16[pos16] = 128;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), shootGridHei2);
            @:privateAccess out22.pos += 4;
        }
        var battleZoneWid2: Int = this.battleZoneWid;
        if (battleZoneWid2 >= 0 && battleZoneWid2 < 128) {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out23.b);
            var pos17: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos17 + 1;
            b17[pos17] = battleZoneWid2;
        } else {
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                (@:privateAccess out24.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out24.b);
            var pos18: Int = (@:privateAccess out24.pos);
            @:privateAccess out24.pos = pos18 + 1;
            b18[pos18] = 128;
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
                (@:privateAccess out25.__expand(0));
            }
            (@:privateAccess out25.b).setI32((@:privateAccess out25.pos), battleZoneWid2);
            @:privateAccess out25.pos += 4;
        }
        if (this.battleZoneLeftX == null) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out26.b);
            var pos19: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos19 + 1;
            b19[pos19] = 0;
        } else {
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                (@:privateAccess out27.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out27.b);
            var pos20: Int = (@:privateAccess out27.pos);
            @:privateAccess out27.pos = pos20 + 1;
            b20[pos20] = 1;
            var battleZoneLeftX2: Float = cast(this.battleZoneLeftX, Float);
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                (@:privateAccess out28.__expand(0));
            }
            if ((@:privateAccess out28.pos) & 3 == 0) {
                (@:privateAccess out28.b).setF32((@:privateAccess out28.pos), battleZoneLeftX2);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, battleZoneLeftX2);
                ((@:privateAccess out28.b)).blit((@:privateAccess out28.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out28.pos += 4;
        }
        if (this.battleZoneGroundY == null) {
            var out29: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                (@:privateAccess out29.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out29.b);
            var pos21: Int = (@:privateAccess out29.pos);
            @:privateAccess out29.pos = pos21 + 1;
            b21[pos21] = 0;
        } else {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out30.b);
            var pos22: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos22 + 1;
            b22[pos22] = 1;
            var battleZoneGroundY2: Float = cast(this.battleZoneGroundY, Float);
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                (@:privateAccess out31.__expand(0));
            }
            if ((@:privateAccess out31.pos) & 3 == 0) {
                (@:privateAccess out31.b).setF32((@:privateAccess out31.pos), battleZoneGroundY2);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, battleZoneGroundY2);
                ((@:privateAccess out31.b)).blit((@:privateAccess out31.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out31.pos += 4;
        }
        var magmaBall2: Array<Null<Bool>> = cast this.magmaBall;
        if (magmaBall2 == null) {
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out32.b);
            var pos23: Int = (@:privateAccess out32.pos);
            @:privateAccess out32.pos = pos23 + 1;
            b23[pos23] = 0;
        } else {
            var var369: Int = magmaBall2.length + 1;
            if (var369 >= 0 && var369 < 128) {
                out33 = __ctx.out;
                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                    (@:privateAccess out33.__expand(0));
                }
                b24 = (@:privateAccess out33.b);
                pos24 = (@:privateAccess out33.pos);
                @:privateAccess out33.pos = pos24 + 1;
                b24[pos24] = var369;
            } else {
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                b25 = (@:privateAccess out34.b);
                pos25 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos25 + 1;
                b25[pos25] = 128;
                out35 = __ctx.out;
                if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                    (@:privateAccess out35.__expand(0));
                }
                (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), var369);
                @:privateAccess out35.pos += 4;
            }
            for (var403 in magmaBall2) {
                var406 = (var403 ? 1 : 0);
                out36 = __ctx.out;
                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                    (@:privateAccess out36.__expand(0));
                }
                b26 = (@:privateAccess out36.b);
                pos26 = (@:privateAccess out36.pos);
                @:privateAccess out36.pos = pos26 + 1;
                b26[pos26] = var406;
            }
        }
        var magmaBallWid2: Int = this.magmaBallWid;
        if (magmaBallWid2 >= 0 && magmaBallWid2 < 128) {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out37.b);
            var pos27: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos27 + 1;
            b27[pos27] = magmaBallWid2;
        } else {
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                (@:privateAccess out38.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out38.b);
            var pos28: Int = (@:privateAccess out38.pos);
            @:privateAccess out38.pos = pos28 + 1;
            b28[pos28] = 128;
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                (@:privateAccess out39.__expand(0));
            }
            (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), magmaBallWid2);
            @:privateAccess out39.pos += 4;
        }
        var magmaBallHei2: Int = this.magmaBallHei;
        if (magmaBallHei2 >= 0 && magmaBallHei2 < 128) {
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                (@:privateAccess out40.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out40.b);
            var pos29: Int = (@:privateAccess out40.pos);
            @:privateAccess out40.pos = pos29 + 1;
            b29[pos29] = magmaBallHei2;
        } else {
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                (@:privateAccess out41.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out41.b);
            var pos30: Int = (@:privateAccess out41.pos);
            @:privateAccess out41.pos = pos30 + 1;
            b30[pos30] = 128;
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                (@:privateAccess out42.__expand(0));
            }
            (@:privateAccess out42.b).setI32((@:privateAccess out42.pos), magmaBallHei2);
            @:privateAccess out42.pos += 4;
        }
        hxbit.enumSer.Macros.En_mob_boss_DookuAction.doSerialize(__ctx, this.curAction);
        hxbit.enumSer.Macros.En_mob_boss_DookuAction.doSerialize(__ctx, this.nextAnticipatedAttack);
        hxbit.enumSer.Macros.En_mob_boss_DookuAction.doSerialize(__ctx, this.forcedNextAttack);
        var v: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
        if (v == null) {
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            var b31: hl.Bytes = (@:privateAccess out43.b);
            var pos31: Int = (@:privateAccess out43.pos);
            @:privateAccess out43.pos = pos31 + 1;
            b31[pos31] = 0;
        } else {
            var fbits: Int = 0;
            if (v.projectileTags != null) {
                fbits = fbits | 1;
            }
            var var491: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out44 = __ctx.out;
                if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                    (@:privateAccess out44.__expand(0));
                }
                b32 = (@:privateAccess out44.b);
                pos32 = (@:privateAccess out44.pos);
                @:privateAccess out44.pos = pos32 + 1;
                b32[pos32] = var491;
            } else {
                out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                b33 = (@:privateAccess out45.b);
                pos33 = (@:privateAccess out45.pos);
                @:privateAccess out45.pos = pos33 + 1;
                b33[pos33] = 128;
                out46 = __ctx.out;
                if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                    (@:privateAccess out46.__expand(0));
                }
                (@:privateAccess out46.b).setI32((@:privateAccess out46.pos), var491);
                @:privateAccess out46.pos += 4;
            }
            var vBatSpeedMul: Float = v.batSpeedMul;
            var out47: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                (@:privateAccess out47.__expand(0));
            }
            if ((@:privateAccess out47.pos) & 3 == 0) {
                (@:privateAccess out47.b).setF32((@:privateAccess out47.pos), vBatSpeedMul);
            } else {
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, vBatSpeedMul);
                ((@:privateAccess out47.b)).blit((@:privateAccess out47.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out47.pos += 4;
            var var549: Int = (v.enabled ? 1 : 0);
            var out48: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            var b34: hl.Bytes = (@:privateAccess out48.b);
            var pos34: Int = (@:privateAccess out48.pos);
            @:privateAccess out48.pos = pos34 + 1;
            b34[pos34] = var549;
            var vFireBallAdditionalDelay: Float = v.fireBallAdditionalDelay;
            var out49: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out49.size) < (@:privateAccess out49.pos) + 4) {
                (@:privateAccess out49.__expand(0));
            }
            if ((@:privateAccess out49.pos) & 3 == 0) {
                (@:privateAccess out49.b).setF32((@:privateAccess out49.pos), vFireBallAdditionalDelay);
            } else {
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vFireBallAdditionalDelay);
                ((@:privateAccess out49.b)).blit((@:privateAccess out49.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out49.pos += 4;
            var vLockMul: Float = v.lockMul;
            var out50: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
                (@:privateAccess out50.__expand(0));
            }
            if ((@:privateAccess out50.pos) & 3 == 0) {
                (@:privateAccess out50.b).setF32((@:privateAccess out50.pos), vLockMul);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, vLockMul);
                ((@:privateAccess out50.b)).blit((@:privateAccess out50.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out50.pos += 4;
            var vMagmaBallCd: Float = v.magmaBallCd;
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                (@:privateAccess out51.__expand(0));
            }
            if ((@:privateAccess out51.pos) & 3 == 0) {
                (@:privateAccess out51.b).setF32((@:privateAccess out51.pos), vMagmaBallCd);
            } else {
                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer6.setF32(0, vMagmaBallCd);
                ((@:privateAccess out51.b)).blit((@:privateAccess out51.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out51.pos += 4;
            var vMagmaBallDelay: Float = v.magmaBallDelay;
            var out52: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out52.size) < (@:privateAccess out52.pos) + 4) {
                (@:privateAccess out52.__expand(0));
            }
            if ((@:privateAccess out52.pos) & 3 == 0) {
                (@:privateAccess out52.b).setF32((@:privateAccess out52.pos), vMagmaBallDelay);
            } else {
                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer7.setF32(0, vMagmaBallDelay);
                ((@:privateAccess out52.b)).blit((@:privateAccess out52.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out52.pos += 4;
            var vMagmaBallSpeed: Float = v.magmaBallSpeed;
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                (@:privateAccess out53.__expand(0));
            }
            if ((@:privateAccess out53.pos) & 3 == 0) {
                (@:privateAccess out53.b).setF32((@:privateAccess out53.pos), vMagmaBallSpeed);
            } else {
                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer8.setF32(0, vMagmaBallSpeed);
                ((@:privateAccess out53.b)).blit((@:privateAccess out53.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out53.pos += 4;
            if (fbits & 1 != 0) {
                vProjectileTags = v.projectileTags;
                if (vProjectileTags == null) {
                    out54 = __ctx.out;
                    if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                        (@:privateAccess out54.__expand(0));
                    }
                    b35 = (@:privateAccess out54.b);
                    pos35 = (@:privateAccess out54.pos);
                    @:privateAccess out54.pos = pos35 + 1;
                    b35[pos35] = 0;
                } else {
                    var708 = vProjectileTags.length + 1;
                    if (var708 >= 0 && var708 < 128) {
                        out55 = __ctx.out;
                        if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                            (@:privateAccess out55.__expand(0));
                        }
                        b36 = (@:privateAccess out55.b);
                        pos36 = (@:privateAccess out55.pos);
                        @:privateAccess out55.pos = pos36 + 1;
                        b36[pos36] = var708;
                    } else {
                        out56 = __ctx.out;
                        if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                            (@:privateAccess out56.__expand(0));
                        }
                        b37 = (@:privateAccess out56.b);
                        pos37 = (@:privateAccess out56.pos);
                        @:privateAccess out56.pos = pos37 + 1;
                        b37[pos37] = 128;
                        out57 = __ctx.out;
                        if ((@:privateAccess out57.size) < (@:privateAccess out57.pos) + 4) {
                            (@:privateAccess out57.__expand(0));
                        }
                        (@:privateAccess out57.b).setI32((@:privateAccess out57.pos), var708);
                        @:privateAccess out57.pos += 4;
                    }
                    for (var742 in vProjectileTags) {
                        if (var742 >= 0 && var742 < 128) {
                            out58 = __ctx.out;
                            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                                (@:privateAccess out58.__expand(0));
                            }
                            b38 = (@:privateAccess out58.b);
                            pos38 = (@:privateAccess out58.pos);
                            @:privateAccess out58.pos = pos38 + 1;
                            b38[pos38] = var742;
                        } else {
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            b39 = (@:privateAccess out59.b);
                            pos39 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos39 + 1;
                            b39[pos39] = 128;
                            out60 = __ctx.out;
                            if ((@:privateAccess out60.size) < (@:privateAccess out60.pos) + 4) {
                                (@:privateAccess out60.__expand(0));
                            }
                            (@:privateAccess out60.b).setI32((@:privateAccess out60.pos), var742);
                            @:privateAccess out60.pos += 4;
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
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(8);
        var7[0] = cast { name: "batSpeedMul", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "fireBallAdditionalDelay", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "lockMul", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[4] = cast { name: "magmaBallCd", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[5] = cast { name: "magmaBallDelay", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[6] = cast { name: "magmaBallSpeed", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[7] = cast { name: "projectileTags", opt: false, type: hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)) };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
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
        var var12: Array<Null<Bool>>;
        var input7: haxe.io.Bytes;
        var inPos3: Int;
        var e0: Bool;
        var var181: Array<Null<Bool>>;
        var input14: haxe.io.Bytes;
        var inPos4: Int;
        var input19: haxe.io.Bytes;
        var inPos20: Int;
        var var274: Int;
        var var276: Int;
        var var40: Array<Int>;
        var var290: Int;
        var input20: haxe.io.Bytes;
        var inPos5: Int;
        var var44: Int;
        var var293: Int;
        var e1: Int;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.started = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var52: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var54: Int = input3.get(inPos6);
        if (var54 == 128) {
            var54 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var54;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var63: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var65: Int = input4.get(inPos7);
        if (var65 == 128) {
            var65 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var65;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var74: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var76: Int = input5.get(inPos8);
        if (var76 == 128) {
            var76 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lockedDir = var76;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var85: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var87: Int = input6.get(inPos9);
        if (var87 == 128) {
            var87 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var87 == 0) {
            var12 = null;
        } else {
            var12 = [];
            var var98: Int = var87 - 1;
            for (var15 in 0...var98) {
                input7 = __ctx.input;
                inPos3 = __ctx.inPos;
                __ctx.inPos = inPos3 + 1;
                e0 = input7.get(inPos3) != 0;
                var12[var15] = e0;
            }
        }
        this.shootGrid = var12;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var107: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var109: Int = input8.get(inPos10);
        if (var109 == 128) {
            var109 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shootGridWid = var109;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var119: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var121: Int = input9.get(inPos11);
        if (var121 == 128) {
            var121 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shootGridHei = var121;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        var var131: Int = inPos12;
        __ctx.inPos = inPos12 + 1;
        var var133: Int = input10.get(inPos12);
        if (var133 == 128) {
            var133 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.battleZoneWid = var133;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var143: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        if (input11.get(inPos13) == 0) {
            this.battleZoneLeftX = null;
        } else {
            var float: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.battleZoneLeftX = float;
        }
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var155: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        if (input12.get(inPos14) == 0) {
            this.battleZoneGroundY = null;
        } else {
            var float7: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.battleZoneGroundY = float7;
        }
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var169: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var171: Int = input13.get(inPos15);
        if (var171 == 128) {
            var171 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var171 == 0) {
            var181 = null;
        } else {
            var181 = [];
            var var187: Int = var171 - 1;
            for (var23 in 0...var187) {
                input14 = __ctx.input;
                inPos4 = __ctx.inPos;
                __ctx.inPos = inPos4 + 1;
                e0 = input14.get(inPos4) != 0;
                var181[var23] = e0;
            }
        }
        this.magmaBall = var181;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var197: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var199: Int = input15.get(inPos16);
        if (var199 == 128) {
            var199 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.magmaBallWid = var199;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var209: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var211: Int = input16.get(inPos17);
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
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var221: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var223: Int = input17.get(inPos18);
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
            var float8: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var batSpeedMul: Float = float8;
            var input18: haxe.io.Bytes = __ctx.input;
            var inPos19: Int = __ctx.inPos;
            __ctx.inPos = inPos19 + 1;
            var enabled: Bool = input18.get(inPos19) != 0;
            var float2: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var fireBallAdditionalDelay: Float = float2;
            var float3: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var lockMul: Float = float3;
            var float4: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var magmaBallCd: Float = float4;
            var float5: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var magmaBallDelay: Float = float5;
            var float6: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var magmaBallSpeed: Float = float6;
            if (fbits & 1 != 0) {
                input19 = __ctx.input;
                inPos20 = __ctx.inPos;
                var274 = inPos20;
                __ctx.inPos = inPos20 + 1;
                var276 = input19.get(inPos20);
                if (var276 == 128) {
                    var276 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var276 == 0) {
                    var40 = null;
                } else {
                    var40 = ([] : Array<Int>);
                    var290 = var276 - 1;
                    for (var42 in 0...var290) {
                        input20 = __ctx.input;
                        inPos5 = __ctx.inPos;
                        var44 = inPos5;
                        __ctx.inPos = inPos5 + 1;
                        var293 = input20.get(inPos5);
                        if (var293 == 128) {
                            var293 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        e1 = var293;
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
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14596.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_14596.Ctx(__param, _): __param; }).spr.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (gc) -> (switch (arg0) { case __ClosureCtx_14596.Ctx(__param, _): __param; }).spr.alpha = cast(gc, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 1, 0.0, 800.0);
        _tween.end(() -> (switch (arg0) { case __ClosureCtx_14596.Ctx(_, __param): __param; }).cm.signal("next2"));
    }

    public static function __anon_29183(): Void {
    }

    public static function __anon_29187(): Void {
    }

    public static function __anon_29193(inf: __ClosureCtx_14610, atk: Float): Void {
        var shootAng: Float;
        var anyBullet: Bool;
        var shootGridHei2: Int;
        var shootGrid2: Array<Dynamic>;
        var var60: en.mob.boss.Dooku;
        var shootGridWid2: Int;
        var var63: en.mob.boss.Dooku;
        var shootGridWid4: Int;
        var delay: Float;
        var var79: Float;
        var var39: Int = ((switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).lockedDir >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).dir != var39) {
            (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).onDirChange(var39);
        }
        (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).dir = var39;
        (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).spr.get_anim().play("atkCoatLoop", null, null).loop(null);
        var dir2: Int = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).dir;
        if (dir2 == -1) {
            shootAng = Math.PI;
        } else {
            shootAng = 0.0;
        }
        var speed: Null<Float> = (switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }).props.speed;
        var spawnSpeed: Null<Float> = (switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }).props.delay;
        var delayQ: Null<Float> = spawnSpeed;
        var maxDelay: Float = 0.0;
        var shootGridWid3: Int = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).shootGridWid;
        for (sx in 0...shootGridWid3) {
            anyBullet = false;
            shootGridHei2 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).shootGridHei;
            for (sy in 0...shootGridHei2) {
                shootGrid2 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).shootGrid;
                var60 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; });
                shootGridWid2 = var60.shootGridWid;
                if (shootGrid2[sx + sy * var60.shootGridWid]) {
                    anyBullet = true;
                    break;
                }
            }
            if (!anyBullet) {
                continue;
            }
            var63 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; });
            shootGridWid4 = var63.shootGridWid;
            delay = (var63.shootGridWid - 1 - sx) * cast(spawnSpeed, Float);
            if (maxDelay < delay) {
                maxDelay = delay;
            }
            (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).delayer.addS("shootBall", (__anon_29194).bind(__ClosureCtx_14608.Ctx((switch (inf) { case __ClosureCtx_14610.Ctx(__param, _, _): __param; }), (switch (inf) { case __ClosureCtx_14610.Ctx(_, __param, _): __param; }), (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }), shootAng, speed, sx)), delay);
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
        if (bossRushModifiers2.enabled) {
            var79 = (switch (inf) { case __ClosureCtx_14610.Ctx(_, _, __param): __param; }).bossRushModifiers.fireBallAdditionalDelay;
        } else {
            var79 = 0.0;
        }
        delayer2.addS("shootBall", var75, maxDelay + var79);
    }

    public static function __anon_29194(inf: __ClosureCtx_14608): Void {
        var shootGrid2: Array<Dynamic>;
        var var13: Int;
        var var57: en.mob.boss.Dooku;
        var shootGridWid2: Int;
        var gameController: tool.Controller.ControllerAccess;
        var a: tool.atk.AttackData;
        var color: Int;
        var b: en.bu.DookuFireBall;
        var bSpr: HSprite;
        var var46: Int = ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).lockedDir >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir != var46) {
            (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).onDirChange(var46);
        }
        (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir = var46;
        (switch (inf) { case __ClosureCtx_14608.Ctx(_, __param, _, _, _, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var shootGridHei2: Int = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).shootGridHei;
        for (sy in 0...shootGridHei2) {
            shootGrid2 = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).shootGrid;
            var13 = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, _, _, __param): __param; });
            var57 = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; });
            shootGridWid2 = var57.shootGridWid;
            if (shootGrid2[var13 + sy * var57.shootGridWid]) {
                gameController = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; })._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.1, 0.1);
                }
                a = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }), (switch (inf) { case __ClosureCtx_14608.Ctx(__param, _, _, _, _, _): __param; }).power, null);
                (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).addBossRushProjectileAttackTags(a);
                color = ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).bossRushModifiers.enabled ? 4482815 : 16737860);
                b = new en.bu.DookuFireBall((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }), a, (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, __param, _, _): __param; }), cast((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, _, __param, _): __param; }), Float), color, (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).bossRushModifiers.enabled);
                b.init();
                b.dx = (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir * (cast((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, _, _, __param, _): __param; }), Float) / 30.0);
                b.dy = 0.0;
                b.initOrigin(((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).cx + (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).xr) * 24.0 + (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir * cast((switch (inf) { case __ClosureCtx_14608.Ctx(__param, _, _, _, _, _): __param; }).props.x, Float), ((switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).cy - (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).shootGridHei + sy + 1.3) * 24.0);
                (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; })._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, (switch (inf) { case __ClosureCtx_14608.Ctx(_, _, __param, _, _, _): __param; }).dir, null, null, null);
                b.maxDist = 840.0;
                b.tail = en.BulletTail.Line(color, 1.0, null);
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
        var magmaBall2: Array<Dynamic>;
        var var13: Int;
        var var65: en.mob.boss.Dooku;
        var magmaBallWid2: Int;
        var a: tool.atk.AttackData;
        var b: en.bu.DookuMagmaBall;
        var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };
        var gameController: tool.Controller.ControllerAccess;
        var baseDx: Float;
        var tw2: Tweenie;
        var var49: (Void -> Dynamic);
        var var50: (Void -> Float);
        var var51: ((Dynamic) -> Void);
        var var52: ((Float) -> Void);
        var var158: Null<Float>;
        var bossRushModifiers3: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };
        var var165: Null<Float>;
        var propsMax: Null<Int>;
        var _tween: Tween;
        var var54: Int = ((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).lockedDir >= 0 ? 1 : -1);
        if ((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).dir != var54) {
            (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).onDirChange(var54);
        }
        (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).dir = var54;
        (switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, __param, _, _, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var magmaBallHei2: Int = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).magmaBallHei;
        for (sy in 0...magmaBallHei2) {
            magmaBall2 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).magmaBall;
            var13 = (switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, _, _, _, __param): __param; });
            var65 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; });
            magmaBallWid2 = var65.magmaBallWid;
            if (magmaBall2[var13 + sy * var65.magmaBallWid]) {
                a = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }), (switch (arg0) { case __ClosureCtx_14616.Ctx(_, __param, _, _, _, _): __param; }).power, null);
                a.addTag(9);
                (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).addBossRushProjectileAttackTags(a);
                b = new en.bu.DookuMagmaBall((switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }), a, (switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, _, __param, _, _): __param; }), cast((switch (arg0) { case __ClosureCtx_14616.Ctx(_, _, _, _, __param, _): __param; }), Float), 14880512);
                b.init();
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
                gameController = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; })._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.2, 0.2);
                }
                b.ignoreWalls = true;
                baseDx = b.dx;
                tw2 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).tw;
                var49 = () -> b.dx;
                if (var49 == null) {
                    var50 = null;
                } else {
                    var50 = () -> cast(var49(), Float);
                }
                var51 = (_setV) -> b.dx = cast(_setV, Float);
                var52 = var51;
                var158 = baseDx;
                bossRushModifiers3 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).bossRushModifiers;
                if (bossRushModifiers3.enabled) {
                    var165 = (switch (arg0) { case __ClosureCtx_14616.Ctx(__param, _, _, _, _, _): __param; }).bossRushModifiers.magmaBallSpeed;
                } else {
                    propsMax = (switch (arg0) { case __ClosureCtx_14616.Ctx(_, __param, _, _, _, _): __param; }).props.max;
                    if (propsMax != null) {
                        var165 = (cast(propsMax, Int) : Float);
                    } else {
                        var165 = null;
                    }
                }
                _tween = Tweenie.inlineL357(tw2, var50, var52, var158, cast(var165, Float) * (baseDx > 0.0 ? 1 : (baseDx < 0.0 ? -1 : 0)), cast((switch (arg0) { case __ClosureCtx_14616.Ctx(_, __param, _, _, _, _): __param; }).props.duration, Float) * 1000.0);
                b.speedTween = _tween;
            }
        }
    }

    public static function __anon_29202(arg0: __ClosureCtx_14619): Void {
        var var9: Float;
        (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).lockAiS((switch (arg0) { case __ClosureCtx_14619.Ctx(_, __param): __param; }));
        (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).spr.get_anim().play("atkCoatEnd", null, null);
        var var17: en.mob.boss.Dooku = (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; });
        var var3: Float = (switch (arg0) { case __ClosureCtx_14619.Ctx(_, __param): __param; });
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).bossLevel;
        if (bossLevel2 >= 3) {
            var9 = (switch (arg0) { case __ClosureCtx_14619.Ctx(__param, _): __param; }).speedMultiplier;
        } else {
            var9 = 1.0;
        }
        var3 *= var9;
        var17.resetAndWait(var3);
    }

    public static function __anon_29205(arg0: __ClosureCtx_14625, inf: Float): Void {
        var var42: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var speed: Null<Float>;
        var var44: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var delay: Float;
        if ((switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).onDirChange != null && (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).dir != 1) {
            (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).onDirChange(1);
        }
        (switch (arg0) { case __ClosureCtx_14625.Ctx(__param, _, _, _): __param; }).dir = 1;
        Lib.shuffleVector((cast ((switch (arg0) { case __ClosureCtx_14625.Ctx(_, _, _, __param): __param; })) : Array<Dynamic>), Std.random);
        var spawnSpeed: Null<Float> = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.delay;
        var delayQ: Null<Float> = spawnSpeed;
        var maxDelay: Float = 0.0;
        var waveFrequencyTween: Null<Float> = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.width;
        var yOffset: Float = 14.399999999999999;
        var propsCount: Int = Std.int(cast((switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; }).props.count, Int));
        for (sx in 0...propsCount) {
            var42 = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; });
            props2 = var42.props;
            speed = var42.props.speed;
            var44 = (switch (arg0) { case __ClosureCtx_14625.Ctx(_, __param, _, _): __param; });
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
        (switch (arg0) { case __ClosureCtx_14625.Ctx(_, _, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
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
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playChargeSfx(null, null, false, 0.0, null);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        var var11: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha = cast(inf, Float);
        var14 = var13;
        var _tween: Tween = Tweenie.inlineL357(tw2, var12, var14, cast 1, 0.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul * 1000.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).setAffectS(5, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul + 1.0, 0.0, null);
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().play("atkSoulDrainLoad", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).chargeAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).bump(cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.bump, Float) * (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).dir, 0.0, true);
    }

    public static function __anon_29214(arg0: __ClosureCtx_14621, inf: Float): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var var48: Int;
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        var var5: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha = cast(inf, Float);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, cast 0, 1.0, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul * 1000.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).setPosCase((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tcx, (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tcy, null, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).resetAction();
        var aTarget2: Entity = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).aTarget;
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
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).setAffectS(5, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).chargeMul * 0.4, 0.0, null);
    }

    public static function __anon_29219(arg0: __ClosureCtx_14621): Void {
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playChargeSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().play("tpLoad", null, null).play("tpLoop", 1, true);
        FlashLight.create((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; })._level, ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).hei * 0.5, 16777215, 432.0, cast 4, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge, null);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        var var28: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha;
        if (var28 == null) {
            var29 = null;
        } else {
            var29 = () -> cast(var28(), Float);
        }
        var var30: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.alpha = cast(inf, Float);
        var31 = var30;
        var _tween: Tween = Tweenie.inlineL357(tw2, var29, var31, cast 1, 0.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).charge * 1000.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; })._level.fx.playDookuAnim((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).sbDookuFx, "fxDookuTp", ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).yr) * 24.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).dir, false, 90, 1.0, (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).getCastSpeed());
    }

    public static function __anon_29225(r: Float): Void {
    }

    public static function __anon_29226(): Void {
    }

    public static function __anon_29227(arg0: __ClosureCtx_14614, atk: Float): Void {
        var delayer2: Delayer;
        var var50: String;
        var var31: (Void -> Void);
        var var52: en.mob.boss.Dooku;
        var shootAngInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var shootAngInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var delay2: Null<Float>;
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).spr.get_anim().play("atkFireRays", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.execAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_14614.Ctx(_, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var propsCount: Null<Int> = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.count;
        for (i in 0...cast(propsCount, Int)) {
            delayer2 = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).delayer;
            var50 = "shootExploBall" + i;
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
            var52 = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; });
            shootAngInf2 = var52.shootAngInf;
            shootAngInfProps = var52.shootAngInf.props;
            delay2 = shootAngInfProps.delay;
            delayer2.addS(var50, var31, cast(shootAngInfProps.delay, Float) * (i + 1));
        }
        (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).delayer.addS("shootExploBall", function() {
        var var6: Float;
        var var2: en.mob.boss.Dooku = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; });
        var var3: Float = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.lockAiAfter;
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).bossLevel;
        if (bossLevel2 >= 3) {
            var6 = (switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).speedMultiplier;
        } else {
            var6 = 1.0;
        }
        var3 *= var6;
        var2.resetAndWait(var3);
    }, cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.delay, Float) * (cast((switch (arg0) { case __ClosureCtx_14614.Ctx(__param, _): __param; }).shootAngInf.props.count, Int) + 3));
    }

    public static function __anon_29232(r: Float): Void {
    }

    public static function __anon_29233(): Void {
    }

    public static function __anon_29234(arg0: __ClosureCtx_14621, inf: Float): Void {
        var var20: Float;
        var var44: Int;
        var var55: Int;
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
            if ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneLeftX != null) {
                var20 = cast((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneLeftX, Float);
                var20 += baseWidPos;
                var44 = Std.int(var20);
            } else {
                var20 = cast((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneLeftX, Float);
                var20 += (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cx;
                var44 = Std.int(var20);
            }
            if ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneGroundY != null) {
                var55 = Std.int(cast((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).battleZoneGroundY, Float));
            } else {
                var55 = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).cy;
            }
            (new en.DookuGroundPillar((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }), "pillar", var44, var55, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.height, Float), cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.width, Float), cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.delay, Float))).init();
            baseWidPos += cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.distance, Float);
        }
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).delayer.addS("shake", function() {
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; })._level.viewport.shakeS(1.0, 1.0, 0.5);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }, cast((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).props.delay, Float));
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).resetAndWait((switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).lockAiAfter);
    }

    public static function __anon_29236(r: Float): Void {
    }

    public static function __anon_29241(arg0: __ClosureCtx_14637): Int {
        var var28: (Void -> Float);
        var var30: ((Float) -> Void);
        (switch (arg0) { case __ClosureCtx_14637.Ctx(_, __param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14637.Ctx(_, __param, _): __param; }).playHitSfx(null, null, false, 0.0, null);
        var fx2: Fx = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; })._level.fx;
        var sbDookuFx2: HSpriteBatch = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).sbDookuFx;
        var var45: Float = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).xr;
        var var52: Float = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).yr;
        var dir2: Int = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).dir;
        var castSpeed: Float = (switch (arg0) { case __ClosureCtx_14637.Ctx(_, __param, _): __param; }).getCastSpeed();
        (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabAtkFx = fx2.playDookuAnim(sbDookuFx2, "fxAtkSoulDrain", var45 * 24.0, var52 * 24.0, dir2, true, 1000, 1.0, castSpeed);
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).tw;
        var var27: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabAtkFx.a;
        if (var27 == null) {
            var28 = null;
        } else {
            var28 = () -> cast(var27(), Float);
        }
        var var29: ((Dynamic) -> Void) = (atk) -> (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabAtkFx.a = cast(atk, Float);
        var30 = var29;
        var _tween: Tween = Tweenie.inlineL357(tw2, var28, var30, cast 0, 1.0, 500.0);
        (switch (arg0) { case __ClosureCtx_14637.Ctx(__param, _, _): __param; }).grabFxAlpha = _tween;
        var var32: Array<Int> = (switch (arg0) { case __ClosureCtx_14637.Ctx(_, _, __param): __param; });
        var32[0] = 0;
        return 0;
    }

    public static function __anon_29245(): Void {
    }

    public static function __anon_29246(arg0: __ClosureCtx_14621): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var var63: Float;
        if ((switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero == null) {
            (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).interrupt();
            return;
        }
        var tw2: Tweenie = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).tw;
        var var7: (Void -> Dynamic) = () -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabAtkFx.a;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (inf) -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabAtkFx.a = cast(inf, Float);
        var10 = var9;
        var _tween: Tween = Tweenie.inlineL357(tw2, var8, var10, cast 1, 0.0, 300.0);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabFxAlpha = _tween;
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabFxAlpha.onEnd = () -> (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabAtkFx.kill();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.unlockControls();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).spr.get_anim().play("atkSoulDrainEnd", null, null).play("idle", 99999, true);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.spr.get_anim().stopWithStateAnims();
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero.removeAllAffects(80);
        (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).grabbedHero = null;
        var var60: en.mob.boss.Dooku = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; });
        var var12: Float = (switch (arg0) { case __ClosureCtx_14621.Ctx(_, __param, _): __param; }).lockAiAfter;
        var bossLevel2: Int = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).bossLevel;
        if (bossLevel2 >= 3) {
            var63 = (switch (arg0) { case __ClosureCtx_14621.Ctx(__param, _, _): __param; }).speedMultiplier;
        } else {
            var63 = 1.0;
        }
        var12 *= var63;
        var60.resetAndWait(var12);
    }

    public static function __anon_29256(comboAttack: __ClosureCtx_14651, inf: Float): Void {
        var var7: Float;
        var var10: Float;
        var gameHero: en.Hero;
        var var52: Float;
        var var68: Float;
        var var24: Bool;
        var play2: AnimManager;
        var var106: Float;
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, __param, _): __param; }).props;
        if (props2.bump != null) {
            var var6: en.mob.boss.Dooku = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; });
            var7 = cast((switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, __param, _): __param; }).props.bump, Float);
            var7 *= (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).dir;
            var10 = 0.0;
            var6.bump(var7, 0.0, true);
        }
        if ((switch (comboAttack) { case __ClosureCtx_14651.Ctx(__param, _, _): __param; }) != null) {
            if ((switch (comboAttack) { case __ClosureCtx_14651.Ctx(__param, _, _): __param; }) == "cc2") {
                gameHero = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; })._level.game.hero;
                if (gameHero == null) {
                    var7 = 99999.0;
                } else {
                    if (gameHero == null) {
                        var10 = 99999.0;
                    } else {
                        var52 = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).cx + (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).xr - (gameHero.cx + gameHero.xr);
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
            if (bossLevel2 >= 3) {
                var106 = (switch (comboAttack) { case __ClosureCtx_14651.Ctx(_, _, __param): __param; }).speedMultiplier;
            } else {
                var106 = 1.0;
            }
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
